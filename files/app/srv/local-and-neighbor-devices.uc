import * as lqm from "aredn.lqm";
import * as network from "aredn.network";
import * as babel from "aredn.babel";
import * as units from "aredn.units";

const land = loadfile("/app/partial/local-and-neighbor-devices.ut", { raw_mode: false });

srv.bus.listener("aredn.manager.lqm", (name, event) => {
    if (event.updated) {
        srv.send({
            target: "#u-local-and-neighbor-devices",
            content: render(call, land, null, {
                lqm: lqm,
                network: network,
                babel: babel,
                units: units,
                request: {}
            })
        });
    }
});

return null;
