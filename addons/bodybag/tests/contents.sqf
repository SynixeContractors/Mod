#include "..\script_component.hpp"

["sums every cargo type", {
    private _box = "Box_NATO_Ammo_F" createVehicle [0, 0, 0];
    clearItemCargo _box;
    clearMagazineCargo _box;
    clearWeaponCargo _box;
    clearBackpackCargo _box;
    _box addItemCargo ["FirstAidKit", 3];
    _box addMagazineCargo ["30Rnd_65x39_caseless_mag", 2];
    _box addWeaponCargo ["arifle_MX_F", 1];
    _box addBackpackCargo ["B_AssaultPack_rgr", 1];

    private _contents = [_box] call FUNC(contents);
    [_contents getOrDefault ["FirstAidKit", 0], 3] call hemtt_fnc_assertEq;
    [_contents getOrDefault ["30Rnd_65x39_caseless_mag", 0], 2] call hemtt_fnc_assertEq;
    [_contents getOrDefault ["arifle_MX_F", 0], 1] call hemtt_fnc_assertEq;
    [_contents getOrDefault ["B_AssaultPack_rgr", 0], 1] call hemtt_fnc_assertEq;
    [count _contents, 4] call hemtt_fnc_assertEq;
    deleteVehicle _box;
}] call hemtt_fnc_test;

["empty box", {
    private _box = "Box_NATO_Ammo_F" createVehicle [0, 0, 0];
    clearItemCargo _box;
    clearMagazineCargo _box;
    clearWeaponCargo _box;
    clearBackpackCargo _box;
    [count ([_box] call FUNC(contents)), 0] call hemtt_fnc_assertEq;
    deleteVehicle _box;
}] call hemtt_fnc_test;
