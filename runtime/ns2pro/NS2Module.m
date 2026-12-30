#import <CoreBluetooth/CoreBluetooth.h>
#include "NS2Module.h"

static int authorization_denied(void) {
    return CBManager.authorization == CBManagerAuthorizationDenied ||
           CBManager.authorization == CBManagerAuthorizationRestricted;
}

__attribute__((visibility("default")))
const ns2_api *ns2_module_api(void) {
    static const ns2_api api = {
        .abi_version = NS2_MODULE_ABI_VERSION,
        .struct_size = sizeof(ns2_api),
        .start_with_motion = ns2_start_with_motion,
        .rescan = ns2_rescan,
        .suspend = ns2_suspend,
        .resume = ns2_resume,
        .shutdown = ns2_shutdown,
        .get_info = ns2_get_info,
        .set_motion_enabled = ns2_set_motion_enabled,
        .send_pair_lease = ns2_send_pair_lease,
        .send_lease = ns2_send_lease,
        .stop_rumble = ns2_stop_rumble,
        .get_motion = ns2_get_motion,
        .authorization_denied = authorization_denied,
        .set_player_callback = ns2_set_player_callback,
        .set_joycon_split = ns2_set_joycon_split,
        .get_joycon_split = ns2_get_joycon_split,
        .get_output_kind = ns2_get_output_kind,
        .get_motion_left = ns2_get_motion_left,
        .get_partner_motion = ns2_get_partner_motion,
        .set_joycon_raw = ns2_set_joycon_raw,
        .joycon_raw_to_sideways = ns2_joycon_raw_to_sideways,
        .set_auto_split = ns2_set_auto_split,
    };
    return &api;
}
