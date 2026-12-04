const fs = this.fs;
const uci = this.uci;
const configuraton = this.configuration;
const hardware = this.hardware;
const radios = this.radios;

srv.bus.listener("aredn.manager.lqm", (name, event) => {
    if (event.updated) {
        const radant = loadfile(`${srv.config.application}/partial/radio-and-antenna.ut`, { raw_mode: false });
        srv.sendcontent("#u-radio-and-antenna", render(call, radant, null, {
            fs: fs,
            radios: radios,
            hardware: hardware,
            configuration: configuration,
            uci: uci.cursor()
        }));
    }
});

return null;
