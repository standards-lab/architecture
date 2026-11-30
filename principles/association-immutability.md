---
key: association-immutability
name: Data becomes immutable once an association uses it
type: principle
level: architecture
---

# Data becomes immutable once an association uses it

Stored data that other records come to depend on stays editable until a record first associates
with it, and is immutable from then on. Before the first association, an update or a delete
changes nothing another record relies on, so the data's owner corrects it freely. After it, a
change would alter what the associated record says it used, so updates and deletes are refused.
Freezing the data earlier, at creation or at activation, refuses corrections that would change
nothing another record relies on.

## How a service holds the rule

- The transaction that makes the first association marks the data used, and nothing clears the
  mark.
- Update and Delete read the mark under the same lock as the change, and refuse used data with an
  error the caller can match, in a web service a 409 with its own problem type.
- Activation, where the data has it, is its own action, not an edit, and stays allowed once the
  data is used. An edit that moves active data to another scope leaves it inactive, so the move
  never changes what the new scope uses without an activation there.

[Bunrei's prompt overrides](https://github.com/JaimeStill/capstone-bunrei/tree/b14c351f92116997c89451b15d03ab7b079194cb/domain/prompts),
which a job attempt marks used when it starts on one, are an example.
