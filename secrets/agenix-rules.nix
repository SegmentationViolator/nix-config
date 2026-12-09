let
    ale = builtins.readFile ./ale.pub;
in 
{
    "wakatime.age".publicKeys = [ ale ];
}
