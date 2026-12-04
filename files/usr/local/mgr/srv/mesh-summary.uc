const mesh = this.mesh;

srv.bus.listener("aredn.arednlink.resource", (name, event) => {
    if (event.updated || event.removed) {
        const meshsummary = loadfile(`${srv.config.application}/partial/mesh-summary.ut`, { raw_mode: false });
        srv.sendcontent("#u-mesh-summary", render(call, meshsummary, null, {
            mesh: mesh
        }));
    }
});

return null;
