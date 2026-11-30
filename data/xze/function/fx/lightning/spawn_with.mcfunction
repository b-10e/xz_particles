$data modify storage xze:temp cmd set value "$(cmd)"

# should be run as the entity to draw the lightning to, at a different location
execute facing entity @s feet run function xze:internal/lightning/make_bolt/main