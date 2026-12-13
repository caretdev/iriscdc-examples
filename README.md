# iriscdc examples

Ready-to-run setups for [`caretdev/iriscdc`](https://hub.docker.com/r/caretdev/iriscdc),
change data capture for InterSystems IRIS straight from the mirror journal stream.

| example | what it shows |
|---|---|
| [kafka-postgres](kafka-postgres/) | IRIS failover mirror, changes published to Kafka and written to PostgreSQL by the Debezium JDBC sink |

The examples use the image tag `0.1.0-dev` (alpha). Override it with `IRISCDC_VERSION`.
Without a license key `iriscdc` is a trial and delivers the first 10,000 change events.
