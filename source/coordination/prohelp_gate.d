module coordination.prohelp_gate;

import prohelp.config : InterceptConfig;
import prohelp.intercept : intercept, interceptHelp, InterceptResult;

public import prohelp.intercept : InterceptResult;

enum helpSchema = import("interagent-coordinator.kdl");

/// Handle a help invocation. The caller exits with `exitCode` when `consumed`.
/// Help usage errors (`---help`, bad help modes) exit 2 (CD-8).
InterceptResult showProhelp(string[] args)
{
    auto cfg = InterceptConfig.fromContent(helpSchema, "interagent-coordinator.kdl");
    return interceptHelp(args, cfg);
}

bool showProhelpPath(string section)
{
    auto cfg = InterceptConfig.fromContent(helpSchema, "interagent-coordinator.kdl");
    return intercept(["interagent-coordinator", "help", section], cfg);
}
