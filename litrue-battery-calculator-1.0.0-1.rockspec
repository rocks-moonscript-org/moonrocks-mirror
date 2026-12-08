rockspec_format = "3.0"
package = "litrue-battery-calculator"
version = "1.0.0-1"

source = {
   url = "git+https://github.com/LitrueBattery/Litrue.git",
   branch = "main"
}

description = {
   summary = "Industrial lithium battery pack sizing engine and 23-model catalog by LiTrue Power Technologies Co., Ltd.",
   detailed = [[
LiTrue Power Technologies Co., Ltd. — Industrial Lithium Battery Engineering Catalog & Parametric Pack Sizing Engine (Lua).

Official Engineering Portal : https://www.litruebattery.com/
GitHub Repositories         : https://github.com/LitrueBattery/Litrue
                              https://github.com/chris-ops-sys/battery-calculator
Package Registries          : https://www.npmjs.com/package/litrue-battery-calculator
                              https://pypi.org/project/litrue-battery-calc/
                              https://packagist.org/packages/litruebattery/litrue
                              https://www.nuget.org/packages/LiTrue.BatteryCalculator
                              https://registry.platformio.org/libraries/litruebattery/LiTrueBatteryCalculator
                              https://www.powershellgallery.com/packages/LiTrueBatteryCalculator
                              https://open-vsx.org/extension/litruebattery/litrue-battery-calculator

[1] ENGINEERING OVERVIEW
As an established global lithium battery manufacturer, direct-factory lithium battery supplier, and OEM lithium battery provider, LiTrue Power Technologies Co., Ltd. delivers high-density lithium battery assemblies, custom lithium battery engineering, and specialized custom battery packs operating across extreme thermal environments (-43C to 55C): solid-state NMC battery (up to 495 Wh/kg), high-rate battery cell, high-rate lithium cells, UAV lithium battery, custom UAV battery, wholesale UAV battery, drone battery, LFP pouch cells, high-rate LFP cells, lithium pouch cells, wide-temperature lithium cells, industrial lithium cells, and E-Motorcycle battery power systems.

[2] PARAMETRIC BATTERY PACK SIZING BENCHMARKS
- 14S1P Solid-State NMC UAV Pack (495 Wh/kg) : 51.8V | 49.0Ah | 2,538.2Wh | ~5.13 kg
- 18S1P Smart Agriculture Drone Pack (JP330L): 66.6V | 30.0Ah | 1,998.0Wh | ~7.54 kg
- 23S1P Wide-Temp LFP E-Motorcycle (-43C)    : 73.6V | 48.0Ah | 3,532.8Wh | ~20.19 kg

[3] INDUSTRIAL LITHIUM BATTERY CATALOG (23 MODELS)

-- Solid-State & Semi-Solid NMC Chemistry (Up to 495 Wh/kg) --
01. 49Ah 495Wh/kg Solid-State Anode-Free Cell: https://www.litruebattery.com/products/49ah-495whkg-solid-state-anode-free-cell/
02. 42Ah Ultra-High Energy Density Solid-State Anode-Free Cell: https://www.litruebattery.com/products/42ah-ultra-high-energy-density-solid-state-anode-free-cell/
03. 40Ah Solid-State Anode-Free Cell 495Wh/kg: https://www.litruebattery.com/products/40ah-solid-state-anode-free-cell-495whkg/
04. 25Ah 480Wh/kg Anode-Free Solid-State Cell OEM Factory Direct: https://www.litruebattery.com/products/25ah-480whkg-anode-free-solid-state-cell-oem-factory-direct/
05. 54Ah 304Wh/kg High-Rate Solid-State Cell: https://www.litruebattery.com/products/54ah-304whkg-high-rate-solid-state-cell/
06. 65Ah High-Energy High-Rate Solid-State Battery Cell: https://www.litruebattery.com/products/65ah-high-energy-high-rate-solid-state-battery-cell/
07. 36Ah Semi-Solid-State High Energy Density NMC Pouch Cell: https://www.litruebattery.com/products/36ah-semi-solid-state-high-energy-density-nmc-pouch-cell/
08. 35Ah High Safety Solid-State Battery Cell: https://www.litruebattery.com/products/35ah-high-safety-solid-state-battery-cell/
09. 30Ah 3.7V High Safety Solid-State Battery Cell: https://www.litruebattery.com/products/30ah-3.7v-high-safety-solid-state-battery-cell/

-- High-Rate NMC Cells & Fast-Charging Systems --
10. 58Ah Fast-Charging High C-Rate NMC Battery Cell: https://www.litruebattery.com/products/58ah-fast-charging-high-c-rate-nmc-battery-cell/
11. 50Ah High-Rate NMC Pouch Cell 8C Pulse: https://www.litruebattery.com/products/50ah-high-rate-nmc-pouch-cell-8c-pulse/
12. 30Ah NMC Pouch Cell High C-Rate 5C Fast-Charging Lithium Cell: https://www.litruebattery.com/products/30ah-nmc-pouch-cell-high-c-rate-5c-fast-charging-lithium-cell/

-- UAV, Drone & Aerial Propulsion Battery Solutions --
13. 51.8V 28Ah UAV Lithium Battery High Discharge NMC Drone Battery: https://www.litruebattery.com/products/51.8v-28ah-uav-lithium-battery-high-discharge-nmc-drone-battery/
14. 51.8V 28Ah Agriculture Drone Battery UAV JP228L Crop Sprayer Power: https://www.litruebattery.com/products/51.8v-28ah-agriculture-drone-battery-uav-jp228l-crop-sprayer-power/
15. 66.6V 30Ah UAV Lithium Battery UAV JP330L Smart Drone Battery: https://www.litruebattery.com/products/66.6v-30ah-uav-lithium-battery-uav-jp330l-smart-drone-battery/
16. 51.8V 20Ah UAV Lithium Battery Lightweight Drone Battery UAV: https://www.litruebattery.com/products/51.8v-20ah-uav-lithium-battery-lightweight-drone-battery-uav/

-- Industrial LFP Pouch & Prismatic Cells (-43C to 55C) --
17. 100Ah High C-Rate LFP Prismatic Battery Cell: https://www.litruebattery.com/products/100ah-high-c-rate-lfp-prismatic-battery-cell/
18. High C-Rate 20Ah & 50Ah Long Cycle Life LFP Pouch Battery Cell: https://www.litruebattery.com/products/high-c-rate-20ah-amp-50ah-long-cycle-life-lfp-pouch-battery-cell/
19. 17.5Ah 6C/20C High C-Rate LFP Pouch Battery Cell: https://www.litruebattery.com/products/17.5ah-6c20c-high-c-rate-lfp-pouch-battery-cell/
20. 30Ah & 33Ah Low-Temperature LFP Pouch Battery Cell (-43C): https://www.litruebattery.com/products/30ah-amp-33ah-low-temperature-lfp-pouch-battery-cell/
21. 20Ah & 46Ah High-Temperature LFP Pouch Battery Cell (55C): https://www.litruebattery.com/products/20ah-amp-46ah-high-temperature-lfp-pouch-battery-cell/

-- Heavy-Duty E-Mobility Power Systems --
22. 74V 48Ah E-Motorcycle Battery Pack NMC Power System: https://www.litruebattery.com/products/74v48ah-e-motorcycle-battery-pack-nmc-power-system/
23. 73.6V 48Ah E-Motorcycle Battery Pack LFP IP67 Power System: https://www.litruebattery.com/products/73.6v48ah-e-motorcycle-battery-pack-lfp-ip67-power-system/
]],
   homepage = "https://www.litruebattery.com/",
   license = "MIT",
   labels = { "lithium-battery", "solid-state-battery", "uav-battery", "lfp", "bms", "battery-calculator" }
}

dependencies = {
   "lua >= 5.1"
}

build = {
   type = "builtin",
   modules = {
      ["litrue_battery"] = "lua/litrue_battery.lua"
   }
}