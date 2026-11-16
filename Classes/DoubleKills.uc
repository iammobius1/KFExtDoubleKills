// Server-local mutator. No ServerPackages entry or native extension dependency.
class DoubleKills extends Mutator;

static function FillPlayInfo(PlayInfo PI)
{
    Super.FillPlayInfo(PI);
    class'Rules'.static.FillPlayInfo(PI);
    PI.PopClass();
}

function PostBeginPlay()
{
    local Rules R;
    Super.PostBeginPlay();
    foreach DynamicActors(class'Rules',R) break;
    if(R==None)
    {
        R=Spawn(class'Rules');
        if(Level.Game.GameRulesModifiers==None) Level.Game.GameRulesModifiers=R;
        else Level.Game.GameRulesModifiers.AddGameRules(R);
    }
}
defaultproperties
{
    RemoteRole=ROLE_None
    bAlwaysRelevant=False
    FriendlyName="Double kill credit"
    Description="Configurable lifetime kill credit. Server-only; stock progression checks still apply."
}
