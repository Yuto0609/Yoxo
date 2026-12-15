#スポナー座標に発光スライムを召喚
  execute at @e[type=marker,tag=target_spawner] run summon minecraft:slime ~ ~ ~ {NoAI:1b,Tags:["spawner_view"],Glowing:1b}