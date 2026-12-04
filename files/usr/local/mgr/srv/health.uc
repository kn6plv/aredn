const fs = this.fs;
const uci = this.uci;

let timer;
timer = uloop.timer(0, _ => {
    const health = loadfile(`${srv.config.application}/partial/health.ut`, { raw_mode: false });
    srv.sendcontent("#u-health", render(call, health, null, {
        fs: fs,
        uci: uci.cursor()
    }));
    timer.set((60 - (time() % 60)) * 1000);
});

return null;
