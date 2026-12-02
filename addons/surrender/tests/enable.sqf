#include "..\script_component.hpp"

["disables and enables groups", {
    private _group = createGroup [east, true];
    [[_group], false] call FUNC(enable);
    [_group getVariable [QGVAR(disable), false], "group is disabled"] call hemtt_fnc_assert;
    [[_group]] call FUNC(enable);
    [!(_group getVariable [QGVAR(disable), true]), "group is enabled"] call hemtt_fnc_assert;
    deleteGroup _group;
}] call hemtt_fnc_test;
