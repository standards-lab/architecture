---
key: limits
name: Limits on what is read
type: principle
level: rust-elemental
---

# Limits on what is read

Everything read from outside the process has a limit in bytes and in time. The limit is set where the
reading is done, its reason stands beside it, and a test goes past it. This holds for a service that the
same team wrote: a fault there, or something else answering in its place, sends what nobody planned.

- **A network client** limits the whole request, a stream's silence, the size of an answer, the size of a
  refusal, and the size of one event. A refusal's body is limited apart, since it is read when something
  has already gone wrong.
  [`Options` in `native-http`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-http/src/client.rs)
  is an example.
- **A silent stream is timed across cancelled reads.** A reader that gives up and asks again would
  otherwise start the time anew on each try, and never see that the stream is dead.
- **A picture** is refused by the size that its header gives, before memory is taken for its pixels.

## A process of its own

A decoder that can be neither stopped nor held to a memory from within runs in a process of its own,
started for one piece of work and ended with it. The process gives up all rights that its work doesn't
need before it reads the file, and where the system can't hold it to that, the crate says so in its
documentation. A file made to do harm then costs that process, and not the one a person works in.
[`native-pdf`](https://github.com/JaimeStill/spike-rust-clients/blob/spike-end/native/native-pdf/src/lib.rs)
is an example, with a table of its limits and what a person meets past each.

## Another program's messages

Two faults that a review found and the tests hadn't, both in files that come from outside the client:

- A file dialog's answer was checked by the request that it named, and not by who sent it. Any program on the
  session's bus could have handed over files that the person never chose. The tests forge the sender now.
- A list of files dropped from a browser was refused because its last line had no ending. The specification
  asks for one, and the browser leaves it out. The tests use what the browser writes now.
