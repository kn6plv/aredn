import * as lqm from "aredn.lqm";
import * as network from "aredn.network";
import * as babel from "aredn.babel";
import * as units from "aredn.units";

const land = loadfile(`${srv.config.application}/partial/local-and-neighbor-devices.ut`, { raw_mode: false });

srv.bus.listener("aredn.manager.lqm", (name, event) => {
    if (event.updated) {
        lqm.reset();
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
