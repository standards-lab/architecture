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
yet. A test on the list is never the one removed to save time.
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

An author runs the tests of what they touched and leaves the whole check to CI, so that it doesn't run
twice for one change.

## A new test is seen to fail

A test that passes whatever the code does proves nothing, and nobody notices. So the author breaks the
code on purpose, sees the test fail, and puts the code back. Several such faults can share one build.
It finds weak tests that a careful reading misses: in the client above, one round of 28 planted faults
found four.
