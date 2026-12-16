# iriscdc examples

Ready-to-run setups for [`caretdev/iriscdc`](https://hub.docker.com/r/caretdev/iriscdc),
change data capture for InterSystems IRIS straight from the mirror journal stream.

| example | what it shows |
|---|---|
| [kafka-postgres](kafka-postgres/) | IRIS failover mirror, changes published to Kafka and written to PostgreSQL by the Debezium JDBC sink |

The examples use the image tag `0.1.0-dev` (alpha). Override it with `IRISCDC_VERSION`.
Without a license key `iriscdc` is a trial and delivers the first 10,000 change events.

## License

The examples, configurations, scripts, and sample source code in this repository are licensed under the [Apache License, Version 2.0](LICENSE).

**IRIS CDC Engine** is proprietary software developed by CaretDev and distributed separately as a Docker image (`caretdev/iriscdc`). It is not covered by the Apache License 2.0 applicable to this repository.

The engine is available for evaluation under its own licensing terms. See the [Docker Hub repository](https://hub.docker.com/r/caretdev/iriscdc) for more information.

InterSystems IRIS and other third-party components are subject to their respective licenses.

Copyright © 2026 CaretDev. All rights reserved.
