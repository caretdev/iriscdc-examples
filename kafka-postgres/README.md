# IRIS → Kafka → PostgreSQL

```
IRIS mirror (data-a / data-b, arbiter) ──journal stream──▶ iriscdc ──▶ Kafka ──▶ Debezium JDBC sink ──▶ PostgreSQL
```

`iriscdc` joins the mirror `TEST` as an asynchronous reporting member (it is not an IRIS
instance), receives the journals live and publishes every change of the class
`Demo.Data` as a Debezium-style message to the topic `iris.demo_data`. Kafka Connect
with the Debezium JDBC sink writes the topic into a Postgres table `demo_data`: inserts
and updates become upserts, kills become deletes. Changes of a transaction are published
only when it commits; rolled-back changes are never published.

## Requirements

* Docker with Compose
* an IRIS license key that allows mirroring, saved as `iris.key` here (or `IRIS_KEY_FILE=/path/to/iris.key`)
* `docker login containers.intersystems.com` for the IRIS and arbiter images

## Run

```bash
docker compose up -d
```

The mirror takes a minute to form; `iriscdc` retries until the primary is ready
(`docker compose logs -f iriscdc` ends in `streaming journals`). Then load the demo
class into the mirrored `DEMO` database and add some rows:

```bash
./load-demo.sh 5
```

Look at the result in PostgreSQL (`cdc`/`cdc`, port 5433):

```bash
docker compose exec postgres psql -U cdc cdc -c 'select * from demo_data order by id'
```

and in the Kafka UI at http://localhost:8088 (topic `iris.demo_data`).

Change data in IRIS and watch it arrive:

```bash
printf 'set p=##class(Demo.Data).%%OpenId(1) set p.City="Oslo" do p.%%Save()\nkill ^Demo.DataD(2)\nhalt\n' |
  docker compose exec -T data-a iris session IRIS -U DEMO     # use data-b if it is the primary
```

(`./load-demo.sh` prints which member is the primary.)

## What is in here

| file | purpose |
|---|---|
| `docker-compose.yml` | the whole stack |
| `init.cpf` | creates the mirror `TEST` and the mirrored database `DEMO` |
| `map.yaml` | which global becomes which topic, key and fields |
| `jdbc-sink.json` | the Debezium JDBC sink connector |
| `src/Demo/Data.cls` | the demo class |
| `load-demo.sh` | loads the class and adds rows on the current primary |

## Notes

* Failover works: stop the primary (`docker compose stop data-a`) and `iriscdc` finds the
  new primary and continues.
* Journals and the position are kept in the `journals` volume; after a restart the sink
  continues without gaps or duplicates beyond the last unacknowledged batch.
* Settings are environment variables of the `iriscdc` service (`CDC_*`) or options of its
  `command`. `IRISCDC_LICENSE` takes a license key; without one, the trial delivers the first
  10,000 change events and then stops delivering (journals are still stored).
* Clean up with `docker compose down -v`.
