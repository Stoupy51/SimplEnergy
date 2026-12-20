
# @template simplenergy_test:room
# @environment simplenergy_test:reload
# @timeout 100
await score #simplenergy.loaded load.status matches 1

# The forceloaded chunk is shared. Only this UUID belongs to simplenergy:pulverizer_recipe.
assert entity 88c74f57-e693-5c1c-b41f-8b268af30ed5
execute positioned -30000000 0 1600 store result score #before simplenergy_test.data if entity @e[type=item_display,distance=..1]

scoreboard players reset #simplenergy.loaded load.status
function #simplenergy:load
await score #simplenergy.loaded load.status matches 1
assert entity 88c74f57-e693-5c1c-b41f-8b268af30ed5
execute positioned -30000000 0 1600 store result score #after simplenergy_test.data if entity @e[type=item_display,distance=..1]
assert score #after simplenergy_test.data = #before simplenergy_test.data
