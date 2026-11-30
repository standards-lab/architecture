---
key: service-client-module
name: A service's client module
type: principle
level: architecture
---

# A service's client module

A service ships everything that crosses its boundary in one client module: the client that calls
its API, the types its requests, responses, and events carry, the names of its event types and
event attributes, and the errors it refuses with. A caller imports the client module without the
service's dependencies. The service imports the client module and keeps no copy of what it holds,
so the service and its callers compile against one definition of the protocol.

## How the module is laid out

- The client module is nested in the service's repository and releases on its own tags, as
  [Independent, artifact-keyed releases](independent-releases.md) requires.
- The client module never requires the service's module. The repository's check builds the client
  module on its own, so an import of the service fails the check.
- A computation a caller has to repeat exactly as the service does, such as the totals the
  service's events add up to, lives in the client module beside the types it reads.

[Bunrei's `client` module](https://github.com/JaimeStill/capstone-bunrei/tree/client/v0.4.0/client)
is an example.
