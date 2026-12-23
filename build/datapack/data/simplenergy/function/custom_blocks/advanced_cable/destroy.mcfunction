
#> simplenergy:custom_blocks/advanced_cable/destroy
#
# @executed	as @e[type=item_display,tag=...,predicate=!simplenergy:check_vanilla_blocks] & at @s
#
# @within	simplenergy:custom_blocks/_groups/minecraft_player_head
#

# Datapack Energy
function energy:v1/api/break_cable


# Replace the item with the custom one
function simplenergy:custom_blocks/_drop/find {host:"minecraft:player_head"}
execute as @e[type=item,tag=simplenergy.drop,distance=..16] run function simplenergy:custom_blocks/advanced_cable/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks simplenergy.data 1
scoreboard players remove #total_vanilla_player_head simplenergy.data 1
scoreboard players remove #total_advanced_cable simplenergy.data 1

# Kill the custom block entity
kill @s

