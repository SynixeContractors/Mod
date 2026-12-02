#include "..\script_component.hpp"

["counts friendlies and armed hostiles", {
    private _west = createGroup [west, true];
    private _east = createGroup [east, true];
    private _units = [];
    for "_i" from 1 to 2 do { _units pushBack (_west createUnit ["B_Soldier_F", [1000, 1000, 0], [], 5, "NONE"]); };
    for "_i" from 1 to 3 do { _units pushBack (_east createUnit ["O_Soldier_F", [1010, 1000, 0], [], 5, "NONE"]); };
    // an unarmed hostile is not a threat
    private _unarmed = _east createUnit ["O_Soldier_F", [1010, 1000, 0], [], 5, "NONE"];
    removeAllWeapons _unarmed;
    _units pushBack _unarmed;
    // a captive friendly does not fight
    private _captive = _west createUnit ["B_Soldier_F", [1000, 1000, 0], [], 5, "NONE"];
    _captive setCaptive true;
    _units pushBack _captive;

    [[_west] call FUNC(nearbyForces), [2, 3]] call hemtt_fnc_assertEq;
    [[_east] call FUNC(nearbyForces), [4, 2]] call hemtt_fnc_assertEq;

    { deleteVehicle _x } forEach _units;
}] call hemtt_fnc_test;

["respects range", {
    private _west = createGroup [west, true];
    private _east = createGroup [east, true];
    private _a = _west createUnit ["B_Soldier_F", [2000, 2000, 0], [], 0, "NONE"];
    private _b = _east createUnit ["O_Soldier_F", [2200, 2000, 0], [], 0, "NONE"];
    [[_west] call FUNC(nearbyForces), [1, 0]] call hemtt_fnc_assertEq;
    [[_west, 300] call FUNC(nearbyForces), [1, 1]] call hemtt_fnc_assertEq;
    deleteVehicle _a;
    deleteVehicle _b;
}] call hemtt_fnc_test;
