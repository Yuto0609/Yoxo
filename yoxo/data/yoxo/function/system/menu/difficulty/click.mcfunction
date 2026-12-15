#実行プレイヤーを特定
  function yoxo:system/menu/find

#InteractionのUUIDを削除
  data remove entity @s attack
  data remove entity @s interaction

#MenuIndex
  scoreboard players operation # MenuIndex = @s MenuIndex

#Difficultyを設定
  execute if score @s MenuIndex matches 1..5 as @p[tag=Found] run scoreboard players operation @s Difficulty = # MenuIndex

#演出
  particle minecraft:firework ~ ~0.5 ~ 0 0 0 0.1 10 normal
  playsound entity.experience_orb.pickup master @a[x=0] ~ ~ ~
  execute if score @s MenuIndex matches -1 run playsound block.beacon.deactivate master @a[x=0] ~ ~ ~ 1 2
  execute if score @s MenuIndex matches 1 run playsound entity.cat.ambient master @a[x=0] ~ ~ ~ 1 2
  execute if score @s MenuIndex matches 2 run playsound entity.villager.ambient master @a[x=0] ~ ~ ~ 1 2
  execute if score @s MenuIndex matches 3 run playsound entity.enderman.teleport master @a[x=0] ~ ~ ~ 1 2
  execute if score @s MenuIndex matches 4 run playsound entity.wither.ambient master @a[x=0] ~ ~ ~ 1 2
  execute if score @s MenuIndex matches 5 run playsound entity.donkey.jump master @a[x=0] ~ ~ ~ 1 2

#メニュー切替
  function yoxo:system/menu/close
  execute if score # MenuIndex matches 1..4 run function yoxo:system/menu/weapon/summon

#Demoメニュー切替
  execute if score # MenuIndex matches 5 as @p[tag=Found] run function yoxo:system/start_demo

#タグ外し
  tag @a[tag=Found] remove Found