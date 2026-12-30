# Pulsar messaging configuration

This library renders Spring Pulsar configuration into a Java service's server module. Java service
archetypes compose it when a service selects Pulsar messaging. It renders two files:

- `server/messaging/PulsarConfig.java`, which turns on `@EnablePulsar`.
- `application-messaging.yaml`, which sets the `spring.pulsar.*` properties from the platform's
  messaging environment variables.

The calling archetype adds `org.springframework.boot:spring-boot-starter-pulsar` to the server
module's pom. The Spring Boot BOM manages its version (Spring Boot 3.4 in the Java archetypes), and
its auto-configuration binds the properties below through Boot's `PulsarProperties`.

The proof renders the library standalone (`archetype.lua`) and reads the rendered YAML.

<!-- claim: subscription-name-bound -->
The consumer's subscription name is set at `spring.pulsar.consumer.subscription.name`, the key
Spring Boot binds (`PulsarProperties.Consumer.Subscription.name`). It reads
`MESSAGING_SUBSCRIPTION_NAME` and falls back to `<project-name>-sub`. The rendered YAML doesn't set
`spring.pulsar.consumer.subscription-name`: Boot has no such property and ignores it without a
warning, so a service configured that way subscribes under a name it didn't choose.
