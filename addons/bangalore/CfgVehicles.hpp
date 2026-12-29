class CfgVehicles {
    class ACE_Explosives_Place;
    class ACE_Explosives_Place_SatchelCharge: ACE_Explosives_Place {
        class ACE_Actions;
    };
    class GVAR(Bangalore_Place): ACE_Explosives_Place_SatchelCharge {
        author = "kolmipilot";
        displayName = "Bangalore Torpedo";
        model = QPATHTOF(data\Bangalore.p3d);
        icon = QPATHTOF(data\bangalore_ico.paa);

        class ACE_Actions: ACE_Actions {
            class GVAR(Rear) {
                displayName = CSTRING(point_rear);
                selection = POINT_REAR;
                distance = 2.5;
                condition = QUOTE([ARR_3(_player,_target,'connect_rear')] call FUNC(canLink));
                statement = "";
                exceptions[] = {"isNotSwimming"};
                class GVAR(Push) {
                    displayName = CSTRING(action_push);
                    condition = QUOTE([ARR_4(_player,_target,'connect_rear',true)] call FUNC(canLink));
                    statement = QUOTE([ARR_5(_player,_target,'connect_rear',0,true)] call FUNC(linkAction));
                    exceptions[] = {"isNotSwimming"};
                };
                class GVAR(Extend) {
                    displayName = CSTRING(action_extend);
                    condition = "true";
                    statement = QUOTE([ARR_4(_player,_target,'connect_rear',0)] call FUNC(linkAction));
                    exceptions[] = {"isNotSwimming"};
                };
            };
            class GVAR(Front) {
                displayName = CSTRING(point_front);
                selection = POINT_FRONT;
                distance = 2.5;
                condition = QUOTE([ARR_3(_player,_target,'connect_front')] call FUNC(canLink));
                statement = "";
                exceptions[] = {"isNotSwimming"};
                class GVAR(VLeft) {
                    displayName = CSTRING(action_v_left);
                    condition = "true";
                    statement = QUOTE([ARR_4(_player,_target,'connect_front',1)] call FUNC(linkAction));
                    exceptions[] = {"isNotSwimming"};
                };
                class GVAR(VRight): GVAR(VLeft) {
                    displayName = CSTRING(action_v_right);
                    statement = QUOTE([ARR_4(_player,_target,'connect_front',-1)] call FUNC(linkAction));
                };
            };
        };
    };

    // Local helpers, attached to the connectors of armed charges while the interaction menu is open (CfgAmmo has no ACE_Actions)
    class Items_base_F;
    class GVAR(Helper_Rear): Items_base_F {
        author = "kolmipilot";
        displayName = "Bangalore Rear Connector";
        model = "\A3\Weapons_f\dummyweapon.p3d";
        scope = 1;
        class ACE_Actions {
            class GVAR(Rear) {
                displayName = CSTRING(point_rear);
                distance = 2.5;
                condition = QUOTE([ARR_3(_player,_target,'connect_rear')] call FUNC(canLink));
                statement = "";
                exceptions[] = {"isNotSwimming"};
                class GVAR(Push) {
                    displayName = CSTRING(action_push);
                    condition = QUOTE([ARR_4(_player,_target,'connect_rear',true)] call FUNC(canLink));
                    statement = QUOTE([ARR_5(_player,_target,'connect_rear',0,true)] call FUNC(linkAction));
                    exceptions[] = {"isNotSwimming"};
                };
                class GVAR(Extend) {
                    displayName = CSTRING(action_extend);
                    condition = "true";
                    statement = QUOTE([ARR_4(_player,_target,'connect_rear',0)] call FUNC(linkAction));
                    exceptions[] = {"isNotSwimming"};
                };
            };
        };
    };
    class GVAR(Helper_Front): Items_base_F {
        author = "kolmipilot";
        displayName = "Bangalore Front Connector";
        model = "\A3\Weapons_f\dummyweapon.p3d";
        scope = 1;
        class ACE_Actions {
            class GVAR(Front) {
                displayName = CSTRING(point_front);
                distance = 2.5;
                condition = QUOTE([ARR_3(_player,_target,'connect_front')] call FUNC(canLink));
                statement = "";
                exceptions[] = {"isNotSwimming"};
                class GVAR(VLeft) {
                    displayName = CSTRING(action_v_left);
                    condition = "true";
                    statement = QUOTE([ARR_4(_player,_target,'connect_front',1)] call FUNC(linkAction));
                    exceptions[] = {"isNotSwimming"};
                };
                class GVAR(VRight): GVAR(VLeft) {
                    displayName = CSTRING(action_v_right);
                    statement = QUOTE([ARR_4(_player,_target,'connect_front',-1)] call FUNC(linkAction));
                };
            };
        };
    };
};
