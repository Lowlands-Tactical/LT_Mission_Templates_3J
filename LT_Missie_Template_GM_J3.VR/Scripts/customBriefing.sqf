/*

File: customBriefing.sqf
Author: Brainless_Ben

Description:
Makes sure the briefing is loaded on dedicated servers.
Contains:
- Situation
- Mission
- Meteo
- Checklist

*/

if !(hasInterface) exitWith {};

// =============================================================================================================
// SITUATION
// =============================================================================================================

//Aanleiding:
_sitRepA1 = "[MISSIEMAKER INVULLEN]"; // Aanleiding 6

//Vijand:
_sitRepV1 = "[MISSIEMAKER INVULLEN]"; // Wie 7
_sitRepV2 = "[MISSIEMAKER INVULLEN]"; // Aantal 8
_sitRepV3 = "[MISSIEMAKER INVULLEN]"; // Uitrusting 9
_sitRepV4 = "[MISSIEMAKER INVULLEN]"; // Voertuigen 10
_sitRepV5 = "[MISSIEMAKER INVULLEN]"; // Aandachtspunten 11

// Eigen Troepen:
_sitRepE1 = "[MISSIEMAKER INVULLEN]"; // Voertuigen 12
_sitRepE2 = "[MISSIEMAKER INVULLEN]"; // Aandachtspunten 13

_sitRepB1 = "[MISSIEMAKER INVULLEN]"; // Burgers 14

// Logistiek:
_sitRepL1 = "[MISSIEMAKER INVULLEN]"; // Bevoorrading 15
_sitRepL2 = "[MISSIEMAKER INVULLEN]"; // Transport 16
_sitRepL3 = "[MISSIEMAKER INVULLEN]"; // Ondersteuning 17

// Bijzonderheden Meteo:
_sitRepM1 = "[MISSIEMAKER INVULLEN]"; // Meteo 17

// =============================================================================================================
// MISSION
// =============================================================================================================

_misRepP = "[MISSIEMAKER INVULLEN]"; // Primaire doelen
_misRepS = "[MISSIEMAKER INVULLEN]"; // Secundaire doelen

// =============================================================================================================
// END OF BRIEFING MISSIONMAKER
// DONT EDIT BELOW
// =============================================================================================================

//Gear/Weapon sets
_side = switch (side player) do
{
    case west:{"blue"};
    case east:{"red"};
    case resistance:{"green"};
};
_camo = "lt_gear_camo_"+_side;
_weap = "lt_gear_weapon_"+_side;

_briefSitrep = format['
    <br/><font color="#FFBA26" size="16">SITUATIE</font>

    <br/><br/><font color="#FFBA26">Aanleiding:</font>
    <br/>- %6

    <br/><br/><font color="#FFBA26">Vijandelijke groepen:</font>
    <br/><font color="#D7DBD5">• Wie: </font> %7
    <br/><font color="#D7DBD5">• Aantal: </font> %8
    <br/><font color="#D7DBD5">• Uitrusting: </font> %9
    <br/><font color="#D7DBD5">• Voertuigen: </font> %10
    <br/><font color="#D7DBD5">• Aandachtspunten:</font>
    <br/>- %11

    <br/><br/><font color="#FFBA26">Eigen troepen:</font>
    <br/><font color="#D7DBD5">• Camo en Weapons: </font> %1 / %2
    <br/><font color="#D7DBD5">• Voertuigen: </font> %12
    <br/><font color="#D7DBD5">• Aandachtspunten: </font>
    <br/>- %13

    <br/><br/><font color="#FFBA26">Burgers:</font>
    <br/>• %14

    <br/><br/><font color="#FFBA26">Logistiek:</font>
    <br/><font color="#D7DBD5">• Bevoorrading: </font> %15
    <br/><font color="#D7DBD5">• Transport: </font> %16
    <br/><font color="#D7DBD5">• Ondersteuning: </font> %17

    <br/><br/><font color="#FFBA26">Radios:</font>
    <br/><font color="#D7DBD5">• AN-PRC343 (shortrange): </font> %3
    <br/><font color="#D7DBD5">• AN-PRC152 (longrange): </font> %4

    <br/><br/><font color="#FFBA26">Bijzonderheden Meteo:</font>
    <br/>- %18

    <br/><br/><font color="#FFBA26">Missiegebied:</font> %5
    <br/>
',
    ((getArray (missionConfigFile >> "Params" >> _camo >> "texts")) select (_camo call bis_fnc_getParamValue)),
    ((getArray (missionConfigFile >> "Params" >> _weap >> "texts")) select (_weap call bis_fnc_getParamValue)),
    (if (("lt_gear_SR" call bis_fnc_getParamValue) == 0) then {"Nobody"} else {"Everyone"}),
    (if (("lt_gear_radiopack" call bis_fnc_getParamValue) == 0) then {"Nobody"} else {"Role Specific"}),
    (getText (configFile >> "CfgWorlds" >> worldName >> "description")),
    _sitRepA1,_sitRepV1,_sitRepV2,_sitRepV3,_sitRepV4,_sitRepV5,_sitRepE1,_sitRepE2,_sitRepB1,_sitRepL1,_sitRepL2,_sitRepL3,_sitRepM1
];

_briefMission = format['
    <br/><font color="#FFBA26" size="16">MISSIE</font>

    <br/><br/><font color="#FFBA26">Primaire doelen:</font>
    <br/>- %1

    <br/><br/><font color="#FFBA26">Secundaire doelen:</font>
    <br/>- %2
',
    _misRepP,_misRepS    
];

player createDiarySubject ["LT Briefing", "LT Briefing"];
uiSleep .5;
player createDiaryRecord ["LT Briefing", ["Mission", _briefMission]];
uiSleep .5;
player createDiaryRecord ["LT Briefing", ["Situatie", _briefSitrep]];
