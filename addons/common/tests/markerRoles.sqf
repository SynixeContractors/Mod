#include "..\script_component.hpp"

["parses roles", {
    [["Brett (SL)", "Brett"] call FUNC(markerRoles), ["sl"]] call hemtt_fnc_assertEq;
    [["Brett (SL, Medic, UAV)", "Brett"] call FUNC(markerRoles), ["sl", "medic", "uav"]] call hemtt_fnc_assertEq;
    [["Brett (sl,medic)", "Brett"] call FUNC(markerRoles), ["sl", "medic"]] call hemtt_fnc_assertEq;
    [["Brett ( SL ,  Medic )", "Brett"] call FUNC(markerRoles), ["sl", "medic"], "whitespace is trimmed"] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["allows a prefix", {
    [["Alpha 1 Brett (SL)", "Brett"] call FUNC(markerRoles), ["sl"]] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["only matches the whole name", {
    [["Joann (Medic)", "Ann"] call FUNC(markerRoles), []] call hemtt_fnc_assertEq;
    [["Brett (SL)", "brett"] call FUNC(markerRoles), [], "names are case sensitive"] call hemtt_fnc_assertEq;
    [["Brett", "Brett"] call FUNC(markerRoles), [], "no roles"] call hemtt_fnc_assertEq;
    [["Brett ()", "Brett"] call FUNC(markerRoles), [], "empty roles"] call hemtt_fnc_assertEq;
    [["Brett (SL", "Brett"] call FUNC(markerRoles), [], "unclosed"] call hemtt_fnc_assertEq;
    [["Brett (SL)", ""] call FUNC(markerRoles), [], "no name"] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;

["names with special characters", {
    [["[SC] Tester (Medic)", "[SC] Tester"] call FUNC(markerRoles), ["medic"]] call hemtt_fnc_assertEq;
    [["J. Doe (FTL)", "J. Doe"] call FUNC(markerRoles), ["ftl"]] call hemtt_fnc_assertEq;
    [["JX Doe (FTL)", "J. Doe"] call FUNC(markerRoles), []] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;
