import * as uloop from "uloop";
import * as fs from "fs";
import * as uci from "uci";
import * as configuration from "aredn.configuration";

const dhcp = loadfile(`${srv.config.application}/partial/dhcp.ut`, { raw_mode: false });

srv.bus.subscriber(
    notify => {
        if (index(notify.type, "dhcp.") === 0 && notify.data.interface === "br-lan") {
            uloop.timer(1000, _ => {
                srv.sendcontent("#u-dhcp", render(call, dhcp, null, {
                    fs: fs,
                    configuration: configuration,
                    uciMesh: uci.cursor("/etc/config.mesh")
                }));
            });
        }
    },
    remove => {},
    [ "dnsmasq", "dnsmasq.*" ]
);

return null;
