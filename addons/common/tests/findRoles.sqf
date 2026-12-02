#include "..\script_component.hpp"

// Creates a named unit and a map marker with the given text, runs findRoles, and cleans up
synixe_test_fnc_roles = {
    params ["_name", "_markerText"];
    private _group = createGroup [west, true];
    private _unit = _group createUnit ["B_Soldier_F", [0, 0, 0], [], 0, "NONE"];
    _unit setName _name;
    private _marker = createMarkerLocal [format ["test_findRoles_%1", diag_tickTime], [0, 0, 0]];
    _marker setMarkerTextLocal _markerText;
    private _roles = [_unit] call FUNC(findRoles);
    deleteMarkerLocal _marker;
    deleteVehicle _unit;
    _roles
};

["single role", {
    [["Test Person", "Test Person (SL)"] call synixe_test_fnc_roles, ["sl"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["two roles", {
    [["Test Person", "Test Person (SL, Medic)"] call synixe_test_fnc_roles, ["sl", "medic"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["three roles", {
    [["Test Person", "Test Person (FTL, Medic, UAV)"] call synixe_test_fnc_roles, ["ftl", "medic", "uav"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["no marker", {
    [["Test Person", "Somebody Else (SL)"] call synixe_test_fnc_roles, []] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["name inside another name", {
    [["Ann", "Joann (Medic)"] call synixe_test_fnc_roles, [], "Ann should not get Joann's roles"] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["name with regex characters", {
    [["[SC] Tester", "[SC] Tester (Medic)"] call synixe_test_fnc_roles, ["medic"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["last marker wins", {
    private _group = createGroup [west, true];
    private _unit = _group createUnit ["B_Soldier_F", [0, 0, 0], [], 0, "NONE"];
    _unit setName "Test Person";
    private _a = createMarkerLocal ["test_findRoles_a", [0, 0, 0]];
    _a setMarkerTextLocal "Somebody (SL)";
    private _b = createMarkerLocal ["test_findRoles_b", [0, 0, 0]];
    _b setMarkerTextLocal "Test Person (Medic)";
    private _roles = [_unit] call FUNC(findRoles);
    deleteMarkerLocal _a;
    deleteMarkerLocal _b;
    deleteVehicle _unit;
    [_roles, ["medic"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;
