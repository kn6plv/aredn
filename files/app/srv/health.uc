import * as uloop from "uloop";
import * as fs from "fs";
import * as uci from "uci";

const health = loadfile("/app/partial/health.ut", { raw_mode: false });

let timer;
timer = uloop.timer(0, _ => {
    srv.send({
        target: "#health",
        content: render(call, health, null, {
            fs: fs,
            uci: uci.cursor()
        })
    });
    timer.set((60 - (time() % 60)) * 1000);
});

return null;
