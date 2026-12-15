#実行プレイヤーを特定
  function yoxo:system/menu/find

#InteractionのUUIDを削除
  execute as @e[type=interaction,tag=menu_interaction] run data remove entity @s attack
  execute as @e[type=interaction,tag=menu_interaction] run data remove entity @s interaction

#演出
  particle minecraft:firework ~ ~0.5 ~ 0 0 0 0.1 10 normal
  playsound entity.experience_orb.pickup master @a[x=0] ~ ~ ~
  execute if score @s MenuIndex matches -1 run playsound block.beacon.deactivate master @a[x=0] ~ ~ ~ 1 2

#終了/開始
  execute if score @s MenuIndex matches -1 run function yoxo:system/menu/close
  execute if score @s MenuIndex matches 0.. run scoreboard players operation @p[tag=Found] WeaponID = @s MenuIndex
  execute if score @s MenuIndex matches 0.. as @p[tag=Found] run function yoxo:system/start

#タグ外し
  tag @a[tag=Found] remove Found