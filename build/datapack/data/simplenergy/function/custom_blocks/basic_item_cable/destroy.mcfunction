
#> simplenergy:custom_blocks/basic_item_cable/destroy
#
# @executed	as @e[type=item_display,tag=...,predicate=!simplenergy:check_vanilla_blocks] & at @s
#
# @within	simplenergy:custom_blocks/_groups/minecraft_conduit
#

# Replace the item with the custom one
function simplenergy:custom_blocks/_drop/find {host:"minecraft:conduit"}
execute as @e[type=item,tag=simplenergy.drop,distance=..16] run function simplenergy:custom_blocks/basic_item_cable/replace_item

# Decrease count scores
scoreboard players remove #total_custom_blocks simplenergy.data 1
scoreboard players remove #total_vanilla_conduit simplenergy.data 1
scoreboard players remove #total_basic_item_cable simplenergy.data 1

# Kill the custom block entity
kill @s

# Item cable destruction cleanup
function #itemio:calls/cables/destroy

