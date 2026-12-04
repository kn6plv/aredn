const lqm = this.lqm;
const network = this.network;
const babel = this.babel;
const units = this.units;

srv.bus.listener("aredn.manager.lqm", (name, event) => {
    if (event.updated) {
        lqm.reset();
        const land = loadfile(`${srv.config.application}/partial/local-and-neighbor-devices.ut`, { raw_mode: false });
        srv.sendcontent("#u-local-and-neighbor-devices", render(call, land, null, {
            lqm: lqm,
            network: network,
            babel: babel,
            units: units,
            request: {}
        }));
    }
});

return null;
