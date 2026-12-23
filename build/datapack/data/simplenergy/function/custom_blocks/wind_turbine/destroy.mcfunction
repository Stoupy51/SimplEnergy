
#> simplenergy:custom_blocks/wind_turbine/destroy
#
# @executed	as @e[type=item_display,tag=...,predicate=!simplenergy:check_vanilla_blocks] & at @s
#
# @within	simplenergy:custom_blocks/_groups/minecraft_iron_trapdoor
#

# Datapack Energy
function energy:v1/api/break_machine


# Replace the item with the custom one
function simplenergy:custom_blocks/_drop/find {host:"minecraft:iron_trapdoor"}
execute as @e[type=item,tag=simplenergy.drop,distance=..16] run function simplenergy:custom_blocks/wind_turbine/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks simplenergy.data 1
scoreboard players remove #total_vanilla_iron_trapdoor simplenergy.data 1
scoreboard players remove #total_wind_turbine simplenergy.data 1

# Kill the custom block entity
kill @s

# Decrease the number of entities with second tag
scoreboard players remove #second_entities simplenergy.data 1

