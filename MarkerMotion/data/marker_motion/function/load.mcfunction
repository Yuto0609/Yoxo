#> marker_motion:load
#
# ロード時に読まれるコマンド
#
# @within tag/function minecraft:load

# スコアオブジェクト作成
    scoreboard objectives add neac_value dummy

    scoreboard objectives add 1000 dummy

    kill 0-0-0-0-0
    summon marker 0 0 0 {UUID:[I; 0,0,0,0]}

    scoreboard players set #global 1000 1000