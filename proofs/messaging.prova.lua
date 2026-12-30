--- The rendered messaging configuration sets the properties Spring Boot binds.
---
--- The library renders configuration, not code a compiler checks, so a key Spring Boot doesn't know
--- is silently ignored at runtime. The proof renders the library standalone (archetype.lua) and
--- reads the rendered application-messaging.yaml: no docker, no JDK.

local ANSWERS = { prefix_name = "example", suffix_name = "service", group_id = "acme.platform" }
local PROJECT = "example-service"

prova.group("application-messaging.yaml", function(g)
  g:test("the consumer's subscription name is set at the key Spring Boot binds", {
    covers = "docs/design/messaging.md#subscription-name-bound",
  }, function(t)
    local out = archetect.render{ source = ".", answers = ANSWERS, destination = t:tempdir("render") }
    local file = out:file(PROJECT .. "-server/src/main/resources/application-messaging.yaml")
    t:expect(file):exists()
    t:expect(out):is_fully_rendered()

    local consumer = yaml.decode(file:read()).spring.pulsar.consumer
    t:expect_all(function()
      -- Boot binds spring.pulsar.consumer.subscription.name (PulsarProperties.Consumer.Subscription).
      t:expect(consumer.subscription and consumer.subscription.name, "spring.pulsar.consumer.subscription.name")
        :equals("${MESSAGING_SUBSCRIPTION_NAME:" .. PROJECT .. "-sub}")
      -- Boot has no spring.pulsar.consumer.subscription-name; set there, the name is ignored.
      t:expect(consumer["subscription-name"], "spring.pulsar.consumer.subscription-name"):is_nil()
    end)
  end)
end)
