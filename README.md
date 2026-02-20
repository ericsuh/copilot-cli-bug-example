# Github Copilot CLI bug demo

This is a minimal reproducible example for a bug in which Copilot CLI fails when trying to use the Bash/Shell command line. As of 2026-02-20, for Copilot CLI v0.0.413, this is 100% reproducible.

## Symptoms

When the CLI agent tries to run any shell commands, it will not be able to read the outputs:

```
Invalid shell ID: 0. Please supply a valid shell ID to read output from.

<no active shell sessions>
```
