load("@io_bazel_rules_go//go:def.bzl", "go_binary")
load("//:rule.bzl", "myrule")

go_binary(
    name = "gobin",
    srcs = ["gobin.go"],
    importpath = "intrinsic/faxmian/mandatory-output-repro/gobin",
    deps = [
        "@org_golang_x_text//cases:go_default_library",
        "@org_golang_x_text//language:go_default_library",
    ],
)

myrule(
    name = "myrule",
)
