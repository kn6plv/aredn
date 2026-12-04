/*
 * Part of AREDN® -- Used for creating Amateur Radio Emergency Data Networks
 * Copyright (C) 2026 Tim Wilkinson
 * See Contributors file for additional contributors
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation version 3 of the License.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 *
 * Additional Terms:
 *
 * Additional use restrictions exist on the AREDN® trademark and logo.
 * See AREDNLicense.txt for more info.
 *
 * Attributions to the AREDN® Project must be retained in the source code.
 * If importing this code into a new or existing project attribution
 * to the AREDN® project must be added to the source code.
 *
 * You must not misrepresent the origin of the material contained within.
 *
 * Modified versions must be modified to attribute to the original source
 * and be marked in reasonable ways as differentiate it from the original
 * version
 */

const fs = this.fs;
const uci = this.uci;
const uloop = this.uloop;
const configuration = this.configuration;

function update()
{
    const localservices = loadfile(`${srv.config.application}/partial/local-services.ut`, { raw_mode: false });
    srv.sendcontent("#u-local-services", render(call, localservices, null, {
        fs: fs,
        configuration: configuration,
        uciMesh: uci.cursor("/etc/config.mesh"),
        auth: { isAdmin: true }
    }));
}

srv.bus.listener("aredn.manager.lan_monitor", (name, event) => {
    if (event.updated === "services") {
        update();
    }
});

srv.bus.subscriber(
    notify => {
        if (index(notify.type, "dhcp.") === 0 && notify.data.interface === "br-lan") {
            uloop.timer(1000, update);
        }
    },
    remove => {},
    [ "dnsmasq", "dnsmasq.*" ]
);

return null;
