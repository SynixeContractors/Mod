#include "..\script_component.hpp"

["listed weapons can be slung", {
    [["hgun_esd_01_F"] call FUNC(canSling), "listed weapon"] call hemtt_fnc_assert;
    [["HGUN_ESD_01_F"] call FUNC(canSling), "listed weapon in a different case"] call hemtt_fnc_assert;
}] call hemtt_fnc_test;

["other weapons can not be slung", {
    [!(["hgun_P07_F"] call FUNC(canSling)), "pistol"] call hemtt_fnc_assert;
    [!([""] call FUNC(canSling)), "no weapon"] call hemtt_fnc_assert;
}] call hemtt_fnc_test;
