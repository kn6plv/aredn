const fs = this.fs;
const uci = this.uci;
const uloop = this.uloop;
const configuraton = this.configuration;
const hardware = this.hardware;

const METRICS_TIMEOUT = (3600 + 10) * 1000; // Just over an hour

function update()
{
    const internalservices = loadfile(`${srv.config.application}/partial/internal-services.ut`, { raw_mode: false });
    srv.sendcontent("#u-internal-services", render(call, internalservices, null, {
        fs: fs,
        configuration: configuration,
        hardware: hardware,
        uci: uci.cursor()
    }));
}

const timer = uloop.timer(-1, _ => {
    fs.unlink("/tmp/metrics-ran");
    update();
});

srv.bus.listener("aredn.metrics", (name, event) => {
    if (event.fetched) {
        timer.set(METRICS_TIMEOUT);
        update();
    }
});

return null;
