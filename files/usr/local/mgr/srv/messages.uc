import * as fs from "fs";
import * as uci from "uci";
import * as messages from "aredn.messages";

const messages = loadfile(`${srv.config.application}/partial/messages.ut`, { raw_mode: false });

function update()
{
    const inner = {
        msgs: messages.getMessages(),
        todos: messages.getToDos(),
        alerts: messages.getAlerts()
    }
    if (length(inner.msgs) || length(inner.todos) || length(inner.alerts)) {
        srv.sendcontent("#u-messages", render(call, messages, null, {
            fs: fs,
            uciMesh: uci.cursor("/etc/config.mesh"),
            auth: { isAdmin: true },
            inner: inner
        }));
    }
    else {
        srv.sendcontent("#u-messages", "");
    }
}

srv.bus.listener("aredn.package", (name, event) => {
    if (event.reinstalled || event.changed) {
        update();
    }
});
srv.bus.listener("aredn.message", (name, event) => {
    if (event.updated) {
        update();
    }
});
srv.bus.listener("aredn.configuration", (name, event) => {
    switch (event.change) {
        case "aredn.@location[0].lat":
        case "aredn.@location[0].lon":
        case "aredn.@location[0].azimuth":
        case "aredn.@location[0].antenna":
            update();
            break;
        default:
            break;
    }
});

return null;
