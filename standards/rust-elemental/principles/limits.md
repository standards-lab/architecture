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
  [`Options` in `native-http`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-http/src/client.rs)
  is an example.
- **A silent stream is timed across cancelled reads.** A reader that gives up and asks again would
  otherwise start the time anew on each try, and never see that the stream is dead.
- **A picture** is refused by the size that its header gives, before memory is taken for its pixels.

## A process of its own

A decoder that can be neither stopped nor held to a memory from within runs in a process of its own,
started for one piece of work and ended with it. The process gives up all rights that its work doesn't
need before it reads the file, and where the system can't hold it to that, the crate says so in its
documentation. A file made to do harm then costs that process, and not the one a person works in.
[`native-pdf`](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/native/native-pdf/src/lib.rs)
is an example, with a table of its limits and what a person meets past each.

## Another program's messages

A message from another program is believed only from the sender that was asked, and for the request that
was made. A test forges the sender. What reads another program's format is tested on what that program
writes, and not on the format's specification alone: a drop from a browser was refused because its list
had no last line ending, which the specification asks for and the browser leaves out.
