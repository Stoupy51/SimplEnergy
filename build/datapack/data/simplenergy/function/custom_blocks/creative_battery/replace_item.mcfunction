
#> simplenergy:custom_blocks/creative_battery/replace_item
#
# @executed	as @e[type=item,tag=simplenergy.drop,distance=..16]
#
# @within	simplenergy:custom_blocks/creative_battery/destroy [ as @e[type=item,tag=simplenergy.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove simplenergy.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage simplenergy:items all.creative_battery.id
data modify entity @s Item.components set from storage simplenergy:items all.creative_battery.components

# Keep energy
function simplenergy:utils/keep_energy

