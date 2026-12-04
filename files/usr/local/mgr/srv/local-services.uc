const fs = this.fs;
const uci = this.uci;
const uloop = this.uloop;
const configuration = this.configuration;

function update()
{
    const localservices = loadfile(`${srv.config.application}/partial/local-services.ut`, { raw_mode: false });
    srv.sendcontent("#u-local-services", render(call, localservices, null, {
        fs: fs,
        configuration: configuration,
        uciMesh: uci.cursor("/etc/config.mesh"),
        auth: { isAdmin: true }
    }));
}

srv.bus.listener("aredn.manager.lan_monitor", (name, event) => {
    if (event.updated === "services") {
        update();
    }
});

srv.bus.subscriber(
    notify => {
        if (index(notify.type, "dhcp.") === 0 && notify.data.interface === "br-lan") {
            uloop.timer(1000, update);
        }
    },
    remove => {},
    [ "dnsmasq", "dnsmasq.*" ]
);

return null;
