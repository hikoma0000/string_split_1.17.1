# 本物の出力の後ろに、enchantの失敗メッセージの残りを付ける
# こうするとfake側（時刻 + enchantの失敗メッセージ）と同じ形になる
data modify block 0 250 2 Text1 set value '[{"nbt":"LastOutput","block":"4 250 0","interpret":true},{"translate":"commands.enchant.failed.itemless","with":[""]}]'
data modify entity @e[type=bat,tag=string_split.real,limit=1] CustomName set from block 0 250 2 Text1

data modify entity @e[type=bat,tag=string_split.fake,limit=1] CustomName set from block 5 250 0 LastOutput
