name = "Blunderbuss with Ammo Slot"
author = "K"
version = "2.3.4"
description = "version: "..version
api_version = 10

icon_atlas = "modicon.xml"
icon = "modicon.tex"

dst_compatible = true
all_clients_require_mod = true

configuration_options =
{
   	{
		name = "lan",
		label = "Language/语言设置",
		hover = "",
		options =	
		{
			{description = "English", data = "en"},
			{description = "中文", data = "cn"},
		},
		default = "en",
	},
	{
		name = "ammo_slot",
		label = "Ammo slot/子弹槽",
		hover = "turn on/off the ammo slot\n开启/关闭子弹槽",
		options = 
		{
			{description = "Off/关闭", data = false},
			{description = "On/开启", data = true},
		},
		default = false,
	}
}