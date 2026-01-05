rule = {
	matches = {
		{ { "device.name", "matches", "bluez_card.*" } },
	},
	apply_properties = {
		["bluez5.enable-a2dp"] = true,
		["bluez5.enable-headset-profile"] = true,
		["bluez5.enable-aac"] = true,
	},
}
