#include "..\script_component.hpp"

params ["_unit"];

private _name = name _unit;
private _ret = [];

{
    private _roles = [markerText _x, _name] call FUNC(markerRoles);
    if (_roles isNotEqualTo []) then {
        _ret = _roles;
    };
} forEach allMapMarkers;

_ret
