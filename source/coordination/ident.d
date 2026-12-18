module coordination.ident;

enum coordinationVersion = "0.1.0";
enum coordinationBuild = "dev";

string coordinationBanner()
{
    return "interagent-coordinator " ~ coordinationVersion ~ " (" ~ coordinationBuild ~ ")";
}
