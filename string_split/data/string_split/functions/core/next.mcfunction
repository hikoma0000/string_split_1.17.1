# 次の1文字を、テーブルの先頭から1文字ずつ試す
data modify storage string_split:_ rest set from storage string_split:_ chars
data remove storage string_split:_ last_char

function string_split:core/try
