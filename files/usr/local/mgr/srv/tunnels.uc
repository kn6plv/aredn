import * as fs from "fs";
import * as uci from "uci";
import * as uloop from "uloop";

const REFRESH = 120 * 1000;

const tunnels = loadfile(`${srv.config.application}/partial/tunnels.ut`, { raw_mode: false });

function update()
{
    srv.sendcontent("#u-tunnels", render(call, tunnels, null, {
        fs: fs,
        uciMesh: uci.cursor("/etc/config.mesh")
    }));
}

srv.bus.listener("network.interface", (name, event) => {
    if (event.action === "ifup" || event.action === "ifdown") {
        update();
    }
});

let timer;
timer = uloop.timer(0, _ => {
    update();
    timer.set(REFRESH);
});

return null;
