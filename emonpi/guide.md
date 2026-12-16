---
title: "OpenEnergyMonitor emonPi3"
author: "Quick Start & Setup Guide | V0.1 BETA" 
---

*Simple step-by-step quick start guide for installing, connecting, and configuring your OpenEnergyMonitor emonPi3 6-channel home energy monitor with local Emoncms.*

🌐 Web: [OpenEnergyMonitor.org](https://openenergymonitor.org) | 📖 Docs: [docs.openenergymonitor.org/emonpi3](https://docs.openenergymonitor.org/emonpi3/)  
💬 Community Forum: [community.openenergymonitor.org](https://community.openenergymonitor.org) | ✉️ Shop Support: support@openenergymonitor.zendesk.com  
☎️ Phone / **WhatsApp**: +44(0)1286 800870

# 📦 What's in the Box (Parts List)

* 🖥️ **emonPi3 Energy Monitor:** 6-channel CT energy monitor with built-in Raspberry Pi (running local Emoncms), OLED status display, push button, and 433 MHz RF receiver.
* ⚡ **emonVs Voltage Sensor & Power Supply:** Precision AC voltage reference and 5V DC power supply for the emonPi3.
* 🔌 **RJ45 Cable:** Connects the emonVs voltage sensor to the emonPi3.
* 🧲 **Clip-on CT Current Sensors (up to 6x):** Non-invasive 333 mV voltage-output split-core current clamps with 3.5 mm jack plugs (e.g. 20 A, 50 A, 100 A, or 200 A).
* 📡 **433 MHz RF Antenna:** Receives wireless data from optional OpenEnergyMonitor sensors (such as emonTH temperature/humidity sensors or extra emonTx6 units).
* 🔩 **Wall-Mounting Brackets:** For mounting the emonPi3 enclosure neatly near your consumer unit.
* ➕ **Optional Accessories:** Shielded Ethernet cable (recommended for Raspberry Pi 4 variant), DS18B20 temperature sensors, or optical pulse sensor.

<div class="page-break"></div>

![Fig 1: emonPi3 complete home energy monitoring system overview](images/system-overview.png){width=96%}

![Fig 2: emonPi3 complete kit showing emonVs voltage sensor, CT clamps, and accessories](images/emonPi3_complete_kit.jpg){width=74%}

<div class="page-break"></div>

# 🛠️ Step 1: Hardware Installation

> ⚠️ **SAFETY FIRST — Instructions for Safe Use:**
>
> * Clip-on CT sensors are non-invasive and must **never** make direct contact with exposed AC mains conductors. As a precaution, **isolate (switch off) all relevant circuits** before clipping on sensors. If in any doubt, seek assistance from a qualified electrician.
> * **Indoor use only.** Do not expose to water, moisture, or temperatures outside rated operating limits.
> * Do not connect unapproved accessories.

## 🧲 1.1 Clip On the CT Current Sensors

Current Transformer (CT) sensors measure alternating current (AC) flowing through a cable without cutting any wires.

* 🔌 **One Cable Only:** Clip each CT sensor around **either the Live OR the Neutral** cable of the circuit you want to monitor — **never around both cables together** (such as a grey twin-and-earth or 3-core flex cable), otherwise the currents cancel out and read `0 W`.
* ➡️ **Check the Direction Arrow (`K → L`):** Look for the arrow printed on the CT casing (`K → L`, where **L** stands for **Load**):
    * On the **Live** conductor: point **`K → L` towards the load** (e.g. towards the house / consumer unit).
    * On the **Neutral** conductor: point **`K → L` away from the load**.
* 📏 **Match CT Rating to Circuit:** For highest accuracy, use a CT sized close to the circuit's rating (e.g. **100 A** for whole-house grid supply, **50 A** for 32 A EV charger or solar PV, **20 A** for 16–20 A circuits).
* 🛡️ **Safe to Clip First:** Standard emonPi3 333 mV CT sensors have built-in burden resistors, so they are safe to clip onto cables before plugging them into the emonPi3.
* 👌 **Clean Fit:** Make sure the clip clicks firmly shut and avoid squashing or twisting the sensor sideways, which can affect accuracy.
* 🏷️ **Label Your Channels:** Jot down which circuit is plugged into `CT1` through `CT6` (e.g. `CT1 = Grid`, `CT2 = Solar PV`) — you will need this when setting up Emoncms.

> 💡 **Tip:** Excess CT cables can quickly become tangled. A short length of plastic electrical trunking next to the emonPi3 keeps everything neat and tidy.

![Fig 3: Correct vs incorrect CT sensor installation and K → L orientation](images/ct-installation.png){width=94%}

## ⚡ 1.2 Install the emonVs Voltage Sensing Power Supply

The **emonVs** does two jobs at once: it measures the exact AC mains voltage waveform (so the emonPi3 can calculate true real power and import/export direction) and supplies power to the emonPi3 over a single RJ45 cable.

Choose one of two installation methods:

* 🔌 **Option A — Standard Wall Socket (Quickest):** Plug the supplied mains plug on the emonVs directly into a nearby domestic wall socket.
* 🔧 **Option B — Hardwired Installation (Neatest):** A suitably competent person can hardwire the emonVs into a **3 A fused spur** or a **6 A (or lower) circuit breaker** in the consumer unit (the supplied mains cable is 1.0 mm²). This prevents accidental unplugging and keeps uptime high.
* 🔩 **Wall Mounting:** Mount the emonVs enclosure neatly to the wall using its integrated mounting brackets.

## 🔌 1.3 Connect & Power Up the emonPi3

1. 🔩 **Mount the emonPi3:** Mount the enclosure using the supplied wall-mounting kit. Mounting it horizontally (with the aluminium side plates on top and bottom) helps protect the sockets from dust and makes CT cable routing easier.
2. 🧲 **Plug in CT Sensors:** Insert the 3.5 mm jack plugs of your CT sensors firmly into sockets **`CT1`–`CT6`**.
3. 📡 **Attach Antenna:** Screw the 433 MHz antenna onto the brass SMA connector (opposite side from the CTs).
4. 🌐 **Optional — Connect Ethernet (Pi 4 variant):** If using wired Ethernet (recommended), plug a shielded Ethernet cable into the Raspberry Pi Ethernet port located **on the same side as the CT sensor inputs**.
5. ⚡ **Connect emonVs RJ45 Cable:** Plug the RJ45 cable from the emonVs into the **emonVs RJ45 socket** on the **opposite side** of the emonPi3 from the CT sensor sockets.
6. 🟢 **Switch On Power:** Turn on the wall socket (or spur) supplying the emonVs.

![Fig 4: emonPi3 connections, port layout, and RJ45 socket warning](images/emonpi3-connections.png){width=98%}

> ⚠️ **IMPORTANT (Raspberry Pi 4 Variant):** Both the **emonVs power/voltage sensor** and **Ethernet LAN** use 8-pin RJ45 connectors! **Never plug the emonVs cable into the Raspberry Pi Ethernet port (or vice versa).** Ethernet is on the **CT side**; emonVs is on the **opposite side**.

## 👀 1.4 Verify Healthy Startup

* 🔴➡️🟢 **Status LED:** The indicator LED on the emonPi3 briefly lights **Red**, then turns **Green after ~1 second** once the measurement board initializes.
* 📺 **OLED Display:** The front screen displays `emonPi3 v1.x.x` while the Raspberry Pi boots (~40 seconds), then shows the `emonSD` software version and hardware serial number.
* 🔘 **Front Push Button:** Press briefly to cycle through the status pages on the LCD:
    1. `emonSD` version & serial number
    2. Date, time & uptime
    3. **Ethernet status & IP address**
    4. **Wi-Fi status & IP address**
    5. **Wi-Fi Access Point (AP) status** (`192.168.42.1`)
    6. Enable / Disable Wi-Fi AP *(press & hold 5 seconds)*
    7. Enable / Disable SSH *(press & hold 5 seconds)*
    8. **Shutdown gracefully** *(press & hold 5 seconds — always use before unplugging power!)*

<div class="page-break"></div>

# 🌐 Step 2: Initial Network Setup & Emoncms Login

To view your energy data, connect the emonPi3 to your home network using **Ethernet** (easiest and most reliable) or **Wi-Fi**.

## 🔌 Option A: Connecting via Wired Ethernet (Recommended)

If you have the Raspberry Pi 4 variant and a router or network switch nearby, wired Ethernet is plug-and-play and avoids dropouts when routers or Wi-Fi passwords change.

1. 🌐 Plug a shielded Ethernet cable from your home router into the **Ethernet port** next to the CT sockets on the emonPi3.
2. 📺 Press the front button to scroll to **Page 3** on the OLED display and note down the assigned **Ethernet IP address** (e.g. `192.168.1.50`).
3. ➡️ Skip straight to **Section 2.1: Logging in to Local Emoncms** below!

## 📶 Option B: Connecting via Wi-Fi (Captive Portal)

When powered on, the emonPi3 automatically creates its own temporary Wi-Fi Access Point (AP) for **10 minutes** so you can connect it to your home router.

> 💡 **Missed the 10-minute window?** Press the front push button repeatedly until the screen shows **"Enable WiFi AP"**, then **press and hold for 5 seconds** to turn the Access Point back on.

1. 📱 **Join the `emonPi` Hotspot:** On your smartphone, tablet, or laptop, open Wi-Fi settings and connect to the network named **`emonPi`** using the password **`emonpi2016`**.
2. 🗺️ **Open the Wi-Fi Setup Page:** A **"Sign in to network"** captive portal window should pop up automatically.
    * *No popup?* Open your web browser and type **`http://192.168.42.1`** into the address bar.
3. 🔍 **Choose Your Home Wi-Fi:** Tap **"Connect to WiFi network"** to scan nearby networks, then tap your home Wi-Fi name.

![Fig 5: Captive portal Wi-Fi setup screen on a smartphone](images/captive-portal.png){width=54%}

4. 🔑 **Enter Your Wi-Fi Password:** Type your home router's Wi-Fi passkey and tap **Connect**. Wait about **20 seconds** for the connection status and new IP address to appear.

![Fig 6: Entering Wi-Fi password and confirming the assigned IP address](images/wifi_ap_setup21.png){width=54%}

> 💡 **Pi Zero 2W Note:** On the Pi Zero 2W variant, the `emonPi` hotspot briefly disconnects after clicking **Connect**. Check **Page 4** of the OLED screen (Fig 7) for your new Wi-Fi IP address, or reconnect to `emonPi` to view the status.

5. 📺 **Confirm on the LCD:** Scroll to **Page 4** on the emonPi3 OLED display to see your Wi-Fi signal strength and local IP address:

![Fig 7: Checking Wi-Fi signal and IP address on the emonPi3 OLED display](images/emonPi2_WiFi_IP1.JPG){width=38%}

## 🔐 2.1 Logging in to Local Emoncms

Your emonPi3 runs **Emoncms** locally on its SD card — your energy history stays private in your home with no monthly subscription fees.

1. 💻 **Reconnect to Your Home Network:** Make sure your phone, tablet, or computer is back on your normal home Wi-Fi or Ethernet network.
2. 🌐 **Open Local Emoncms:** In a web browser, visit **`http://emonpi.local`** — or type the IP address shown on the OLED display (e.g. `http://192.168.1.50`).
3. 🔑 **Sign In:** Log in using the default local account credentials:
    * **Username:** `emonsd`
    * **Password:** `emonsd`
    * *(If a **Register** button is shown on a fresh image instead, you can create your own username and password directly.)*
4. 🔒 **Secure Your Account:** Once logged in, click the **user profile icon** (top right) → **My Account** and change the default password.

![Fig 8: Local Emoncms login screen](images/intro-rpi-1-login.png){width=60%}

<div class="page-break"></div>

# ⚙️ Step 3: Basic Configuration in Local Emoncms

## 🔧 Optional Quick Check: CT Sensor Calibration

If you ordered your emonPi3 and CT sensors together from the OpenEnergyMonitor shop, CT ratings are usually pre-configured for you. If you swapped CT sizes or plugged them into different sockets, double-check their calibration first:

1. Go to **Setup > Admin > Serial Config** and click **Stop EmonHub**.
2. Select serial port **`/dev/ttyS0`** and click **Connect** (type `l` and click **Send** if settings don't appear after a few seconds).
3. Match each channel's CT rating (`20 A`, `50 A`, `100 A`, etc.) to the physical CT sensor plugged into it, then click **Save Changes**.
4. Click **Stop Serial**, then **Start EmonHub** to resume data logging.

## 🔄 How Emoncms Organises Your Data

Before creating your first charts, it helps to understand the simple four-step data flow inside Emoncms:

![Fig 9: How data flows from emonPi3 sensors through Inputs and Feeds to Graphs, Dashboards, and Apps](images/emoncms-dataflow.png){width=98%}

* 📥 **Inputs** only show the **latest live reading** — nothing is saved to history yet.
* ⚙️ **Input Processing** applies rules to each incoming reading (such as logging power or converting Watts into kWh).
* 💾 **Feeds** store your **time-series history** permanently on the SD card (enough space for many years of data).
* 📊 **Graphs, Dashboards & Apps** visualise your saved feeds.

<div class="page-break"></div>

## 📥 3.1 Input Processing: Logging Inputs to Feeds & Creating Energy (kWh) Feeds

Navigate to **Setup > Inputs**. Your emonPi3 appears automatically under the **`emonPi3`** node showing live power (`P1`–`P6` in Watts), cumulative energy (`E1`–`E6` in Wh), voltage (`Vrms`), and any temperature or pulse channels.

### ⚡ Quickest Method: One-Click Device Template

If you want to start recording all channels straight away (you can delete unused feeds later):

1. On **Setup > Inputs**, click the **cog icon (⚙️)** in the top-right corner of the `emonPi3` node.
2. In the **Configure Device** window, scroll down and select **`emonPi3 Standard`**.
3. Click **Save**, then click **Initialize**.
4. Navigate to **Setup > Feeds** — real power (`W`), cumulative energy (`kWh`), `Vrms`, and auxiliary feeds are now created and logging automatically!

### 🛠️ Manual Method: Logging Power & Creating Energy (kWh) Feeds

To log specific circuits with clean custom names (ideal for Emoncms Apps):

1. On **Setup > Inputs**, click the **spanner icon (🔧)** on the power input you want to record (for example, `P1` for whole-house consumption).
2. **Log Power (Watts) to a Feed:**
    * Under **Add process**, select **`Log to feed`**.
    * Set **Feed** to **`CREATE NEW:`** and type a standard name such as **`use`** (or **`grid`**, **`solar`**, **`heatpump_elec`**).
    * Leave **Engine** as **`Emoncms Fixed Interval TimeSeries` (`PHPFina`)** and set the interval to **`10s`**.
    * Click **Add**.
3. **Create a Cumulative Energy (kWh) Feed from Power:**
    * Under **Add process**, select **`Power to kWh`**.
    * Set **Feed** to **`CREATE NEW:`** and name it **`use_kwh`** (using the same **`PHPFina`** engine and **`10s`** interval).
    * Click **Add**.
    * *Note:* The emonPi3 also calculates cumulative energy directly on-board (`E1`–`E6` in Wh, preserved across reboots). You can alternatively log those channels (with a `× 0.001` scale process to convert Wh → kWh) in place of `Power to kWh`.
4. Click the green/amber **Changed, press to save** button, then click **Close**.
5. Repeat for your other CT channels (e.g. `P2` → `solar` and `solar_kwh`).

![Fig 10: Input process list setup showing Log to feed and Power to kWh](images/inputs-2-log-to-feed.png){width=72%}

> 💡 **Pro Tip — Use Standard Feed Names!** Naming your feeds **`use`**, **`grid`**, **`solar`**, **`battery_power`**, and **`heatpump_elec`** lets Emoncms Apps auto-detect and link them automatically without manual setup.

## 📈 3.2 Basic Graphing

Once feeds are logging, give your emonPi3 a few minutes to collect data, then explore it using the built-in **Graph** tool:

1. Go to **Setup > Feeds** and click any feed name to open it in the graph viewer (or tick multiple feeds and click **Graph view** in the toolbar).
2. ⏱️ **Time Window & Zoom:** Pick a preset from **`1 hour`** to **`5 Years`**, or **click and drag** across the chart to zoom into an appliance spike (like a kettle or EV charger).
3. 📊 **Compare Two Units:** In the left sidebar, each feed has **two checkboxes** — the first plots on the **left Y-axis** and the second plots on the **right Y-axis** (great for comparing Power in Watts against Temperature in °C).
4. 📅 **Daily kWh Bar Charts:** Select a cumulative `kWh` feed, change **Type** at the bottom to **Daily**, and tick **Delta** (with style set to **Bars**) under **Feed Config** to see daily energy totals.
5. 💾 **Stats, Save & Export:** Scroll down to view **Feed Stats** (Min, Max, Mean, and total Wh), export data to **CSV**, or save favourite views under **My Graphs**.

![Fig 11: Emoncms Graph view comparing two feeds on left and right axes](images/graphs-1-view.png){width=70%}

## 🧩 3.3 Creating a Custom Dashboard

Want a personalised live display for a wall tablet or browser bookmark? Build your own layout in **Dashboards**:

1. Click **Dashboards** in the top navigation bar, click **+ New**, and click the **Edit (pencil)** icon to open the editor.
2. 🎛️ **Add Widgets & Charts:** Use the floating **Toolbox** on the right to drop in **Dials**, **Feed Value** counters, **LED indicators**, **Text labels**, and **Charts** (including your saved graphs or live `realtime` charts).
3. 🔗 **Link Your Feeds:** Click any widget, press the **Configure (cog)** icon in the toolbox, and choose which feed it displays (e.g. `use` in Watts on a dial).
4. 💾 **Save & Publish:** Click **Save**, then click the **eye icon** to view your finished dashboard. Open **Configuration** to name it or set it as your main dashboard.

![Fig 12: Building a custom dashboard with dials, readouts, and charts in Emoncms](images/dashboards-3-edit.png){width=70%}

## 📱 3.4 Ready-Made Emoncms Apps — Introducing My Electric Flow

**Emoncms Apps** are pre-built, zero-configuration dashboards tailored for common home energy setups. They automatically compute daily totals, solar self-consumption, and tariff costs from just a few feeds.

### ⚡ My Electric Flow (Home Energy, Solar & Battery)

**My Electric Flow** *(also commonly referred to as MyEnergyFlow)* is Emoncms's modern flagship energy-flow app — replacing the older My Electric, My Solar, and My Solar Battery apps in one clean interface. It works whether you monitor **consumption only** or a full **solar PV + battery** system!

**What it shows:**

* ⚡ **Live Power Flow:** Real-time consumption (`use`), grid import/export (`grid`), solar generation (`solar`), and battery charge/discharge & State of Charge.
* 📊 **Power & Daily kWh Graphs:** Switch effortlessly between high-resolution live power and daily kWh bar charts.
* 🔀 **Energy Flow Breakdown:** Visualises exactly where your energy went (Solar → Home, Solar → Battery, Solar → Grid, Grid → Home) with **Self-Consumption %** and **Self-Sufficiency %**.
* 💷 **Tariff Explorer:** Estimate real costs across UK time-of-use tariffs (such as Octopus Agile) directly from your logged flows.

**How to set up My Electric Flow:**

1. Click **Apps > New** in the top menu and select **My Electric Flow**.
2. Enter a name (e.g. `Home Energy`) and click **Create**.
3. Tick **Has solar PV** and/or **Has battery** if applicable.
4. Confirm your power feeds (`use`, `grid`, `solar`, `battery_power` — auto-selected if you used standard names! For a simple consumption-only setup, you only need `use` or `grid`).
5. Click **Launch app**! *(Click the spanner icon top-right anytime to tweak settings or select your tariff.)*

![Fig 13: My Electric Flow app displaying live power, stacked flow graph, and energy flow breakdown](images/apps-1-myelectricflow.png){width=74%}

> 💡 **Other Popular Apps & Integrations:**
>
> * 🔥 **My Heatpump:** Tracks heat pump electricity input, heat output, flow/return temperatures, and real-time COP / SCOP.
> * ☁️ **Remote Logging & Smart Home:** Your emonPi3 can also mirror data to **[emoncms.org](https://emoncms.org)** (via `Setup > EmonHub` or the **Sync** module) or publish live values over **MQTT** for **Home Assistant**.

<div class="page-break"></div>

# ✅ Quick Commissioning Checklist

Before wrapping up your installation, run through this quick check:

| Step | Check | Expected Result | Done? |
|:---:|---|---|---|
| 1 | **CT sensors clipped** on single Live or Neutral wire (`K → L` oriented) | Latch firmly shut, channel labels noted | ☐ |
| 2 | **emonVs RJ45** plugged into power/voltage side (not Pi Ethernet port) | Status LED turns **Green** (~1 s after power-on) | ☐ |
| 3 | **Network connected** (Ethernet recommended, or Wi-Fi via `emonPi` AP) | Valid IP shown on OLED Page 3 (Eth) or Page 4 (Wi-Fi) | ☐ |
| 4 | **Logged into Local Emoncms** (`http://emonpi.local` or IP) | Logged in (`emonsd` / `emonsd`) & password updated | ☐ |
| 5 | **Inputs & Feeds active** (`Setup > Inputs` & `Setup > Feeds`) | `emonPi3` values updating every 10s; reasonable Watt & Volt readings | ☐ |
| 6 | **Visualisation ready** (Graph, Dashboard, or **My Electric Flow** app) | Live power graph and energy flows displaying smoothly | ☐ |

# 🔍 Troubleshooting

| Symptom | Likely Cause | Quick Fix |
|---|---|---|
| **Power reads `0 W`** | CT clipped around both Live & Neutral, or 3.5 mm plug not seated | Ensure CT is clipped around **one conductor only** (Live or Neutral) and push 3.5 mm jack firmly home. |
| **Power reads negative (e.g. `-450 W`)** | CT sensor clipped on backwards | Unclip and reverse the CT so **`K → L`** points towards the load (on Live) or away from load (on Neutral). |
| **Power reading is scaled wrong** | CT rating mismatch in firmware config | Check **Setup > Admin > Serial Config** and verify each channel's CT rating (`20 A`, `50 A`, `100 A`, etc.). |
| **Can't see `emonPi` Wi-Fi network** | Wi-Fi AP turns off automatically after 10 minutes | Press the front button to **"Enable WiFi AP"**, then **press & hold for 5 seconds**. |
| **Captive portal doesn't pop up** | Device/browser didn't trigger auto-redirect | While connected to `emonPi` Wi-Fi, open your browser and go manually to **`http://192.168.42.1`**. |
| **`http://emonpi.local` won't load** | mDNS not supported on device, or wrong Wi-Fi network | Ensure your phone/PC is on your **home Wi-Fi** (not `emonPi` AP) and type the **IP address** from OLED Page 3 or 4. |
| **No inputs in `Setup > Inputs`** | emonVs/Ethernet swapped, or `emonHub` stopped | Confirm Status LED is **Green**, verify RJ45 ports, and inspect **Setup > EmonHub** log for errors. |
| **Need to unplug or move emonPi3** | Pulling power directly risks SD card corruption | Always **shut down gracefully** first: hold front button for 5s on **"Shutdown gracefully"**, or use **Setup > Admin > Shutdown**. |

# 🤝 Where to Go for Help

Need a hand, want inspiration for dashboards, or have a technical question? The OpenEnergyMonitor community and team are here to help!

* 💬 **OpenEnergyMonitor Community Forum (Best First Stop):** [https://community.openenergymonitor.org](https://community.openenergymonitor.org) — Active, friendly community of users and developers, troubleshooting FAQs, and Emoncms dashboard showcases.
* 📖 **Full Online Documentation:** [https://docs.openenergymonitor.org/emonpi3/](https://docs.openenergymonitor.org/emonpi3/) — Detailed calibration, 3-phase/split-phase setup, temperature & pulse sensors, firmware, and Home Assistant guides.
* 🛒 **Shop & Hardware Support:** Email **support@openenergymonitor.zendesk.com** or Phone/WhatsApp **+44(0)1286 800870** for order or hardware queries.
* 🐛 **Report a Software/Firmware Bug:** Open an issue on GitHub at [https://github.com/openenergymonitor](https://github.com/openenergymonitor).

> 💡 **Tip When Asking for Support:** To get the fastest answer, include your **hardware version** (emonPi3), **emonSD & Emoncms versions** (found on `Setup > Admin`), your **shop order number** (for hardware queries), and a brief description of what you've already tried.
