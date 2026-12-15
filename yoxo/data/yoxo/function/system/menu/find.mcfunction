#UUIDでプレイヤーを特定
#実行者 -> Interaction
#実行結果 -> #FoundID PlayerIDとFoundタグ付与

#UUIDをスコアに代入
  execute if data entity @s attack store result score @s UUID run data get entity @s attack.player[0] 1
  execute if data entity @s interaction store result score @s UUID run data get entity @s interaction.player[0] 1
  execute as @a store result score @s UUID run data get entity @s UUID[0] 1

#プレイヤーの特定
  scoreboard players operation #FindUUID UUID = @s UUID
  execute as @a if score @s UUID = #FindUUID UUID run tag @s add Found
  scoreboard players operation #FoundID PlayerID = @p[tag=Found] PlayerID
