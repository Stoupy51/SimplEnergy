
#> simplenergy:custom_blocks/_drop/find
#
# @executed	as @e[type=item_display,tag=...,predicate=!simplenergy:check_vanilla_blocks] & at @s
#
# @within	simplenergy:custom_blocks/simplunium_block/destroy {host:"minecraft:iron_block"}
#			simplenergy:custom_blocks/raw_simplunium_block/destroy {host:"minecraft:raw_iron_block"}
#			simplenergy:custom_blocks/machine_block/destroy {host:"minecraft:iron_block"}
#			simplenergy:custom_blocks/simple_battery/destroy {host:"minecraft:gold_block"}
#			simplenergy:custom_blocks/advanced_battery/destroy {host:"minecraft:gold_block"}
#			simplenergy:custom_blocks/elite_battery/destroy {host:"minecraft:iron_block"}
#			simplenergy:custom_blocks/creative_battery/destroy {host:"minecraft:iron_block"}
#			simplenergy:custom_blocks/cauldron_generator/destroy {host:"minecraft:cauldron"}
#			simplenergy:custom_blocks/furnace_generator/destroy {host:"minecraft:furnace"}
#			simplenergy:custom_blocks/redstone_generator/destroy {host:"minecraft:furnace"}
#			simplenergy:custom_blocks/heat_generator/destroy {host:"minecraft:iron_block"}
#			simplenergy:custom_blocks/wind_turbine/destroy {host:"minecraft:iron_trapdoor"}
#			simplenergy:custom_blocks/solar_panel/destroy {host:"minecraft:daylight_detector"}
#			simplenergy:custom_blocks/electric_furnace/destroy {host:"minecraft:furnace"}
#			simplenergy:custom_blocks/electric_smelter/destroy {host:"minecraft:furnace"}
#			simplenergy:custom_blocks/electric_brewing_stand/destroy {host:"minecraft:brewing_stand"}
#			simplenergy:custom_blocks/pulverizer/destroy {host:"minecraft:barrel"}
#			simplenergy:custom_blocks/elevator/destroy {host:"minecraft:iron_block"}
#			simplenergy:custom_blocks/simple_cable/destroy {host:"minecraft:player_head"}
#			simplenergy:custom_blocks/advanced_cable/destroy {host:"minecraft:player_head"}
#			simplenergy:custom_blocks/elite_cable/destroy {host:"minecraft:player_head"}
#			simplenergy:custom_blocks/basic_item_cable/destroy {host:"minecraft:conduit"}
#
# @args		host (string)
#

# The nearest item of the host, else the stack of an explosion since the last check, 2 ticks ago
$execute as @n[type=item,nbt={Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..1] run return run function simplenergy:custom_blocks/_drop/take_one
$execute as @n[type=item,nbt={Age:0s,Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..16] run return run function simplenergy:custom_blocks/_drop/take_one
$execute as @n[type=item,nbt={Age:1s,Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..16] run return run function simplenergy:custom_blocks/_drop/take_one

