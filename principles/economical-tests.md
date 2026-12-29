---
key: economical-tests
name: Economical tests
type: principle
level: architecture
---

# Economical tests

A test costs time on every run. It is kept while the faults it would catch are worth more than that
time, and the suite is judged as a whole: tests that were each added for a good reason can together
prove the same few things many times over. What could cost a person something they can't get back is
tested in depth. Everything else is tested once. A small project with a few hundred quick tests needs
little more than the list below and a test that is seen to fail.

## What must never fail is written down

A repository keeps a short list of the failures that would cost a person something they can't get
back, such as lost work, a message sent twice, an action approved that nobody approved, or a secret
shown on a screen. Beside each, the list names the tests that guard it, and says what no test guards
yet. When tests are cut to save time, the list shows what the cut would give up.
[spike-rust-clients' list](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/docs/critical-bases.md)
is an example.

## A behavior is tested once, where it is decided

A rule that belongs to a button is tested on the button, not again on every screen that has one. A
layer above tests only what it adds. Repetition shows when something breaks: in one client a single
fault made 111 of 158 stress tests fail with the same message
([the measurement](https://github.com/JaimeStill/spike-rust-clients/blob/1c754aee/docs/decisions/0019-economical-tests.md)).

## Before a merge, what the change can affect

In a repository of several modules, CI works out from the dependencies which modules a change can
affect, and tests those. A module that nothing in the change reaches gives the same answer as it did
before. Tests of load, scale, endurance, and speed are kept apart from the suite, because they take
long and need a quiet machine. One that also proves a behavior is split, and the behavior stays in the
suite at a small size.

## The whole check runs once, in CI

A person or an agent who changes something runs the tests that the change could break, and pushes when
they pass. The whole check then runs in CI, before the merge, and isn't run beforehand to find out
whether CI will pass: that spends the same minutes twice, on a machine that someone is working on.

The check stays one command, so that anyone can run it where CI can't answer: in a repository without
CI, to reproduce a failure, or for a suite that needs a machine CI doesn't have.

## A new test is seen to fail

A test that passes whatever the code does proves nothing, and nobody notices. So the author breaks the
code on purpose, sees the test fail, and puts the code back. Several such faults can share one build.
It finds weak tests that a careful reading misses: in the client above, one round of 28 planted faults
found four.
