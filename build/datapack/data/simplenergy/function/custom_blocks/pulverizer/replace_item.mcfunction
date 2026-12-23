
#> simplenergy:custom_blocks/pulverizer/replace_item
#
# @executed	as @e[type=item,tag=simplenergy.drop,distance=..16]
#
# @within	simplenergy:custom_blocks/pulverizer/destroy [ as @e[type=item,tag=simplenergy.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove simplenergy.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage simplenergy:items all.pulverizer.id
data modify entity @s Item.components set from storage simplenergy:items all.pulverizer.components

# Save slots to the item components
execute if data storage simplenergy:temp slots run data modify entity @s Item.components."minecraft:custom_data".simplenergy.pulverizer_slots set from storage simplenergy:temp slots
execute if data storage simplenergy:temp slots run data modify entity @s Item.components."minecraft:lore" prepend value {"translate":"simplenergy.unlocked_slots_saved","fallback":"Unlocked slots saved.","color":"dark_gray","italic":false}

