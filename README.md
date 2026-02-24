Repro for https://github.com/bazelbuild/bazel/issues/28286.

```sh
bazelisk build //:myrule \
  --remote_instance_name=<some_instance> \
  --remote_executor=<some_executor> # we use grpcs://remotebuildexecution.googleapis.com
```

Output (on Bazel 8.4.0 the same command succeeds):

```sh
ERROR: ~/.cache/bazel/_bazel_faximan/1ea944290f7d094537770310bc226503/external/gazelle++go_deps+org_golang_x_text/cases/BUILD.bazel:3:11: GoCompilePkg external/gazelle++go_deps+org_golang_x_text/cases/cases.a [for tool] failed: (Exit 34): mandatory output external/gazelle++go_deps+org_golang_x_text/cases/cases_/cases.a.cgo was not created
Target //:myrule failed to build
Use --verbose_failures to see the command lines of failed build steps.
```
