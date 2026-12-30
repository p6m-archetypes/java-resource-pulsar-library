# java-resource-pulsar-library

Spring Pulsar configuration for Java service archetypes. When a service selects Pulsar messaging,
the archetype composes this library, which renders `PulsarConfig.java` and
`application-messaging.yaml` into the server module. The archetype adds
`org.springframework.boot:spring-boot-starter-pulsar` to the server pom.

What the library guarantees is in [docs/design](docs/design/messaging.md). Run the proofs with
`prova` from the repository root.

Changes land on `main` through a reviewed pull request (SOC 2 change management).
