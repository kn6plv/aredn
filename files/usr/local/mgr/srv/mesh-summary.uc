import * as mesh from "aredn.mesh";

const meshsummary = loadfile(`${srv.config.application}/partial/mesh-summary.ut`, { raw_mode: false });

srv.bus.listener("aredn.arednlink.resource", (name, event) => {
    if (event.updated || event.removed) {
        srv.sendcontent("#u-mesh-summary", render(call, meshsummary, null, {
            mesh: mesh
        }));
    }
});

return null;
