module coordination.prohelp_gate;

import prohelp.config : InterceptConfig;
import prohelp.intercept : intercept, interceptHelp, InterceptResult;

public import prohelp.intercept : InterceptResult;

enum helpSchema = import("agent-coordinator.kdl");

/// Handle a help invocation. The caller exits with `exitCode` when `consumed`.
/// Help usage errors (`---help`, bad help modes) exit 2 (CD-8).
InterceptResult showProhelp(string[] args)
{
    auto cfg = InterceptConfig.fromContent(helpSchema, "agent-coordinator.kdl");
    if (args.length < 2)
        return interceptHelp(["agent-coordinator", "-help"], cfg);
    return interceptHelp(args, cfg);
}

bool showProhelpPath(string section)
{
    auto cfg = InterceptConfig.fromContent(helpSchema, "agent-coordinator.kdl");
    return intercept(["agent-coordinator", "help", section], cfg);
}
