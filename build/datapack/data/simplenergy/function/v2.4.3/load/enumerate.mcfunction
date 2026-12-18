
#> simplenergy:v2.4.3/load/enumerate
#
# @within	#simplenergy:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #simplenergy.major load.status matches 2.. run scoreboard players set #simplenergy.patch load.status 3
execute unless score #simplenergy.major load.status matches 2.. run scoreboard players set #simplenergy.minor load.status 4
execute unless score #simplenergy.major load.status matches 2.. run scoreboard players set #simplenergy.major load.status 2

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #simplenergy.major load.status matches 2 unless score #simplenergy.minor load.status matches 4.. run scoreboard players set #simplenergy.patch load.status 3
execute if score #simplenergy.major load.status matches 2 unless score #simplenergy.minor load.status matches 4.. run scoreboard players set #simplenergy.minor load.status 4

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #simplenergy.major load.status matches 2 if score #simplenergy.minor load.status matches 4 unless score #simplenergy.patch load.status matches 3.. run scoreboard players set #simplenergy.patch load.status 3

