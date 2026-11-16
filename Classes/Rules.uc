class Rules extends GameRules config(KFExtDoubleKills);

var int MatchedKills, BonusKills;
var config bool bEnabled;
var config int KillMultiplier;

static function FillPlayInfo(PlayInfo PI)
{
    Super.FillPlayInfo(PI);
    PI.AddSetting("Double kill credit","bEnabled","Enabled",0,0,"Check");
    PI.AddSetting("Double kill credit","KillMultiplier","Kill multiplier",0,1,"Text","3;1:100");
}

static event string GetDescriptionText(string PropName)
{
    switch(PropName)
    {
        case "bEnabled": return "Enable bonus lifetime kill credit. Changes apply to subsequent kills after saving; existing stats are unchanged.";
        case "KillMultiplier": return "Total lifetime kill credit per qualifying death (1-100). Does not multiply scoreboard kills, money or every perk statistic. Changes apply to subsequent kills after saving.";
    }
    return Super.GetDescriptionText(PropName);
}

function ScoreKill(Controller Killer, Controller Killed)
{
    local KFSteamStatsAndAchievements S;
    local int Multiplier;
    local bool Enabled;
    Enabled=default.bEnabled;
    Multiplier=Clamp(default.KillMultiplier,1,100);
    if(Killed!=None && KFMonster(Killed.Pawn)!=None &&
       PlayerController(Killer)!=None && Killer!=Killed)
    {
        MatchedKills++;
        S=KFSteamStatsAndAchievements(PlayerController(Killer).SteamStatsAndAchievements);
        if(Enabled && Multiplier>1 && S!=None && S.bInitialized)
        {
            // One additional lifetime kill, not another scoreboard kill,
            // cash award or weapon-specific achievement. Stock stat guards
            // remain in control when this runs without the native extension.
            S.SetStatInt(S.KillsStat,S.KillsStat.Value+Multiplier-1);
            S.FlushStatsToClient();
            BonusKills++;
            Log("KFEXT_MOD BONUS victim=" $ Killed.Pawn.Name $ " killer=" $ Killer.Name $ " total=" $ S.KillsStat.Value);
        }
    }
    Super.ScoreKill(Killer,Killed);
}
defaultproperties
{
    RemoteRole=ROLE_None
    bEnabled=True
    KillMultiplier=2
}
