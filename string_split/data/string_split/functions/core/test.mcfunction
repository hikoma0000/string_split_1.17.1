# rest の先頭から候補の1文字を取り出す
data modify storage string_split:_ char set from storage string_split:_ rest[0]

# 確定済みの文字列 + char を看板で作り、候補のコウモリの名前にする
data modify block 0 250 2 Text1 set value '[{"nbt":"name","storage":"string_split:_","interpret":true},{"nbt":"char","storage":"string_split:_"}]'
data modify entity @e[type=bat,tag=string_split.cand,limit=1] CustomName set from block 0 250 2 Text1

# autoを付け直すと、次のtickでコマンドブロックが動く
data merge block 0 250 0 {auto:0b}
data merge block 0 250 0 {auto:1b}
