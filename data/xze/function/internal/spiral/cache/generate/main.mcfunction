# create empty lut
data modify storage xze:temp spiral set value {lut:[]}
data modify storage xze:temp spiral.cw set from storage xze:temp cw
data modify storage xze:temp spiral.offset set from storage xze:temp offset
data modify storage xze:temp spiral.period set from storage xze:temp period

# set iter count
scoreboard players set #xze.spiral.iter_count xze.int 0

# clockwise modifier
scoreboard players set #xze.spiral.angle_multiplier xze.int 1
execute if data storage xze:temp {cw:0} run scoreboard players set #xze.spiral.angle_multiplier xze.int -1

# populate lut
function xze:internal/spiral/cache/generate/loop

# push lut to cache
data modify storage xze:cache spirals prepend from storage xze:temp spiral
data remove storage xze:cache spirals[8]

