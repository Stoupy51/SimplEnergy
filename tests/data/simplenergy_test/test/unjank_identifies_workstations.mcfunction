
# @template simplenergy_test:room
# @environment simplenergy_test:loaded
# @dummy ~ ~ ~
# @timeout 200
await score #simplenergy.loaded load.status matches 1
await block -30000000 14 1610 minecraft:yellow_shulker_box

loot replace entity @s weapon.mainhand loot smithed.crafter:blocks/table
dummy @s use block ~1 ~-1 ~2
await block ~1 ~ ~2 minecraft:barrel

loot replace entity @s weapon.mainhand loot simplenergy:i/pulverizer
item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:2}
dummy @s use block ~2 ~-1 ~2
await block ~2 ~ ~2 minecraft:barrel
assert data block ~2 ~ ~2 components."minecraft:custom_data".unjank{container_id:"simplenergy:pulverizer"}

item replace entity @s weapon.mainhand with minecraft:furnace
dummy @s use block ~3 ~-1 ~2
await data block ~3 ~ ~2 components."minecraft:custom_data".unjank{container_id:"furnace_nbt_recipes:smelting"}

item replace entity @s weapon.mainhand with minecraft:blast_furnace
dummy @s use block ~2 ~-1 ~1
await data block ~2 ~ ~1 components."minecraft:custom_data".unjank{container_id:"furnace_nbt_recipes:blasting"}

item replace entity @s weapon.mainhand with minecraft:barrel
dummy @s use block ~1 ~-1 ~1
assert block ~1 ~ ~1 minecraft:barrel
assert not data block ~1 ~ ~1 components."minecraft:custom_data".unjank
assert data block ~1 ~ ~2 components."minecraft:custom_data".unjank{container_id:"smithed.crafter:crafter"}

