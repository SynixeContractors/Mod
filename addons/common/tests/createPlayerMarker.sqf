#include "..\script_component.hpp"

["channel by name", {
    private _marker = [[100, 100, 0], "group"] call FUNC(createPlayerMarker);
    [_marker != "", "marker was created"] call hemtt_fnc_assert;
    [(_marker splitString "/") select 2, "3"] call hemtt_fnc_assertEq;
    deleteMarker _marker;
}] call hemtt_fnc_test;

["ids are unique", {
    private _a = [[100, 100, 0], 1] call FUNC(createPlayerMarker);
    private _b = [[100, 100, 0], 1] call FUNC(createPlayerMarker);
    [_a, _b] call hemtt_fnc_assertNotEq;
    [_b != "", "second marker was created"] call hemtt_fnc_assert;
    deleteMarker _a;
    deleteMarker _b;
}] call hemtt_fnc_test;

["unknown channel", {
    [[[0, 0, 0], "nope"] call FUNC(createPlayerMarker), ""] call hemtt_fnc_assertEq;
    [[[0, 0, 0], 6] call FUNC(createPlayerMarker), ""] call hemtt_fnc_assertEq;
}] call hemtt_fnc_test;
