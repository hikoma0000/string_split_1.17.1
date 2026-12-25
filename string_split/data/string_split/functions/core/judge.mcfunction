# 1. 最初（0 250 0）と最後（9 250 0）の help list の出力を比べて時刻ズレを確認
data modify storage string_split:_ tmp set from block 0 250 0 LastOutput
execute store success score $time_diff string_split run data modify storage string_split:_ tmp set from block 9 250 0 LastOutput

# 2. 本物（7 250 0）とフェイク（8 250 0）が一致するか調べる（候補 <= 対象 なら $le = 1）
scoreboard players set $le string_split 0
data modify storage string_split:_ tmp set from block 7 250 0 LastOutput
execute store success score $ne string_split run data modify storage string_split:_ tmp set from block 8 250 0 LastOutput
execute if score $ne string_split matches 0 run scoreboard players set $le string_split 1
execute if score $diff string_split matches 0 run scoreboard players set $le string_split 1

# 時刻ズレが起きていたら（$time_diff == 1）、何も進めず同じ文字をやり直す
execute if score $time_diff string_split matches 1 run function string_split:core/try

# 時刻が同じで、かつ 候補 <= 対象（$le == 1）なら、この文字を覚えて次の文字へ
execute if score $time_diff string_split matches 0 if score $le string_split matches 1 run data modify storage string_split:_ last_char set from storage string_split:_ char
execute if score $time_diff string_split matches 0 if score $le string_split matches 1 run data remove storage string_split:_ rest[0]
execute if score $time_diff string_split matches 0 if score $le string_split matches 1 run function string_split:core/try

# 時刻が同じで、かつ 候補 > 対象（$le == 0）なら、1つ前の文字（last_char）で確定
execute if score $time_diff string_split matches 0 if score $le string_split matches 0 run function string_split:core/fix
