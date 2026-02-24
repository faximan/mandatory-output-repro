def _myrule_imp(ctx):
    output = ctx.actions.declare_file(ctx.label.name + ".output")

    args = ctx.actions.args().add(output.path)
    ctx.actions.run(
        inputs = [],
        outputs = [output],
        mnemonic = "ToolBin",
        executable = ctx.executable._binary,
        arguments = [args],
    )
    return [DefaultInfo(files = depset([output]))]

myrule = rule(
    implementation = _myrule_imp,
    attrs = {
        "_binary": attr.label(
            default = Label("//:gobin"),
            cfg = "exec",
            executable = True,
        ),
    },
)
