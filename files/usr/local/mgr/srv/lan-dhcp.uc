const fs = this.fs;
const uci = this.uci;
const uloop = this.uloop;
const configuration = this.configuration;

srv.bus.subscriber(
    notify => {
        if (index(notify.type, "dhcp.") === 0 && notify.data.interface === "br-lan") {
            uloop.timer(1000, _ => {
                const dhcp = loadfile(`${srv.config.application}/partial/dhcp.ut`, { raw_mode: false });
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
