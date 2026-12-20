
# @template simplenergy_test:room
# @environment simplenergy_test:loaded
# @dummy ~ ~ ~
# @timeout 200
await score #simplenergy.loaded load.status matches 1

clear @s
advancement revoke @s only simplenergy:technical/first_join
scoreboard players set #simplenergy.loaded load.status 0
advancement grant @s only simplenergy:technical/first_join
scoreboard players set #simplenergy.loaded load.status 1
assert entity @s[advancements={simplenergy:technical/first_join=false}]
assert not items entity @s container.* minecraft:written_book
await entity @s[advancements={simplenergy:technical/first_join=true}]
assert result 1 run clear @s minecraft:written_book 0

