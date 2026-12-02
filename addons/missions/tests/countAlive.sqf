#include "..\script_component.hpp"

["counts alive units across groups", {
    private _groupA = createGroup [west, true];
    private _groupB = createGroup [west, true];
    private _units = [];
    for "_i" from 1 to 3 do { _units pushBack (_groupA createUnit ["B_Soldier_F", [0, 0, 0], [], 0, "NONE"]); };
    for "_i" from 1 to 2 do { _units pushBack (_groupB createUnit ["B_Soldier_F", [0, 0, 0], [], 0, "NONE"]); };
    (_units select 0) setDamage 1;

    [[[_groupA, _groupB]] call FUNC(countAlive), 4] call hemtt_fnc_assertEq;

    { deleteVehicle _x } forEach _units;
}] call hemtt_fnc_test;

["no groups is zero alive", {
    [[[]] call FUNC(countAlive), 0] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["rejects units", {
    private _group = createGroup [west, true];
    private _unit = _group createUnit ["B_Soldier_F", [0, 0, 0], [], 0, "NONE"];
    [isNil { [[_unit]] call FUNC(countAlive) }, "units are not counted"] call hemtt_fnc_assert;
    deleteVehicle _unit;
}] call hemtt_fnc_test;
