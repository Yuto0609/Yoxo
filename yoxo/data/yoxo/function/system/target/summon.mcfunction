#的の数をカウント
  execute store result score # TargetCount if entity @e[tag=target,distance=..128]

#的の数が8以下の場合召喚
  execute if score # TargetCount matches ..8 as @n[type=marker,tag=target_spawner,tag=type_creeper,sort=random] at @s run function yoxo:system/target/creeper/
  execute if score # TargetCount matches ..8 as @n[type=marker,tag=target_spawner,tag=type_ghast,sort=random] at @s run function yoxo:system/target/ghast/