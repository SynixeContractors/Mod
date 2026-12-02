#include "..\script_component.hpp"

// A unit with the given loadout, with the arsenal's item cache filled like handleLoadout does
// Items from other Synixe mods are added to the cache directly, they aren't loaded by `hemtt test`
synixe_test_fnc_unit = {
    params ["_loadout", ["_extra", ["synixe_bodyBag_yellow"]]];
    private _group = createGroup [west, true];
    private _unit = _group createUnit ["B_Soldier_F", [3000, 3000, 0], [], 0, "NONE"];
    _unit setUnitLoadout _loadout;
    GVAR(itemCache) = (items _unit) + (magazines _unit) + (assignedItems _unit) + _extra;
    _unit
};

synixe_test_rifleman = [
    ["arifle_MX_F", "", "", "", ["30Rnd_65x39_caseless_mag", 30], [], ""],
    [],
    [],
    ["U_B_CombatUniform_mcam", [["ACE_fieldDressing", 15], ["ACE_splint", 1], ["ACE_painkillers", 1, 10], ["ACE_tourniquet", 2], ["ACE_SpraypaintGreen", 1]]],
    ["V_PlateCarrier1_rgr", [["30Rnd_65x39_caseless_mag", 4, 30], ["SmokeShell", 2, 1]]],
    ["B_AssaultPack_rgr", [["ACE_CableTie", 10]]],
    "", "",
    [],
    ["ItemMap", "ItemGPS", "", "ItemCompass", "ItemWatch", ""]
];

["count item", {
    GVAR(itemCache) = ["a", "a", "b"];
    private _missing = [];
    [["a"], 2, "A", _missing] call FUNC(countItem);
    [["a", "b"], 3, "A or B", _missing] call FUNC(countItem);
    [_missing, []] call hemtt_fnc_assertEq;
    [["a"], 5, "A", _missing] call FUNC(countItem);
    [["c"], 1, "C", _missing] call FUNC(countItem);
    [_missing, ["3 A", "1 C"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["complete rifleman is missing nothing", {
    private _unit = [synixe_test_rifleman] call synixe_test_fnc_unit;
    private _old = GVAR(requireRadio);
    GVAR(requireRadio) = false;
    private _missing = [_unit] call FUNC(getMissingGear);
    GVAR(requireRadio) = _old;
    deleteVehicle _unit;
    [_missing, []] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["naked unit is missing everything", {
    private _unit = [[[], [], [], [], [], [], "", "", [], ["", "", "", "", "", ""]], []] call synixe_test_fnc_unit;
    private _missing = [_unit] call FUNC(getMissingGear);
    deleteVehicle _unit;
    {
        [_x in _missing, format ["%1 should be missing", _x]] call hemtt_fnc_assert;
    } forEach ["A Uniform", "A Vest", "A Rifle", "A Map", "A GPS", "A Compass", "A Watch", "15 Bandages"];
}] call hemtt_fnc_test;

["counts primary rounds", {
    private _loadout = +synixe_test_rifleman;
    // 5 mags of 30
    private _unit = [_loadout] call synixe_test_fnc_unit;
    private _old = GVAR(requirePrimaryAmmo);
    GVAR(requirePrimaryAmmo) = 200;
    private _missing = [_unit] call FUNC(getMissingGear);
    GVAR(requirePrimaryAmmo) = _old;
    deleteVehicle _unit;
    ["50 Primary Rounds" in _missing, str _missing] call hemtt_fnc_assert;
}] call hemtt_fnc_test;

["suppressors are restricted when not allowed", {
    private _loadout = +synixe_test_rifleman;
    (_loadout select 0) set [1, "muzzle_snds_H"];
    private _unit = [_loadout] call synixe_test_fnc_unit;
    crate_client_gear_suppressors_allowed = false;
    private _restricted = [_unit] call FUNC(getRestrictedGear);
    crate_client_gear_suppressors_allowed = true;
    deleteVehicle _unit;
    [_restricted, ["Primary Weapon Suppressor"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["flash hiders are not suppressors", {
    private _loadout = +synixe_test_rifleman;
    (_loadout select 0) set [1, "ACE_muzzle_mzls_H"];
    private _unit = [_loadout] call synixe_test_fnc_unit;
    crate_client_gear_suppressors_allowed = false;
    private _restricted = [_unit] call FUNC(getRestrictedGear);
    crate_client_gear_suppressors_allowed = true;
    deleteVehicle _unit;
    [_restricted, []] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["suppressors don't hide other restrictions", {
    private _loadout = +synixe_test_rifleman;
    (_loadout select 0) set [1, "muzzle_snds_H"];
    private _unit = [_loadout] call synixe_test_fnc_unit;
    _unit addBackpack "B_FieldPack_khk";
    crate_client_gear_suppressors_allowed = false;
    private _restricted = [_unit] call FUNC(getRestrictedGear);
    crate_client_gear_suppressors_allowed = true;
    deleteVehicle _unit;
    [_restricted, ["Primary Weapon Suppressor", "Field Pack"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["field packs are restricted to ammo bearers", {
    crate_client_gear_suppressors_allowed = true;
    private _unit = [synixe_test_rifleman] call synixe_test_fnc_unit;
    _unit addBackpack "B_FieldPack_khk";
    private _restricted = [_unit] call FUNC(getRestrictedGear);
    deleteVehicle _unit;
    [_restricted, ["Field Pack"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;
