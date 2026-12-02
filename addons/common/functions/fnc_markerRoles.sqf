#include "..\script_component.hpp"
/*
 * Author: Brett
 * Reads the roles from a person marker, in the form "Name (Role, Role)".
 * The name must be the whole name, it can only be preceded by a space or the start of the text.
 *
 * Arguments:
 * 0: Marker text <STRING>
 * 1: Name <STRING>
 *
 * Return Value:
 * Roles in lower case, empty if the marker is not for the name <ARRAY>
 *
 * Example:
 * ["Brett (SL, Medic)", "Brett"] call synixe_common_fnc_markerRoles // ["sl", "medic"]
 *
 * Public: No
 */

params [["_text", "", [""]], ["_name", "", [""]]];

if (_name isEqualTo "") exitWith { [] };

private _prefix = _name + " (";
private _start = _text find _prefix;
if (_start == -1) exitWith { [] };
if (_start > 0 && {_text select [_start - 1, 1] != " "}) exitWith { [] };

private _inner = _text select [_start + count _prefix];
private _end = _inner find ")";
if (_end == -1) exitWith { [] };

private _roles = [];
{
    private _role = toLower trim _x;
    if (_role isNotEqualTo "") then {
        _roles pushBackUnique _role;
    };
} forEach ((_inner select [0, _end]) splitString ",");

_roles
