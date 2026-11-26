#include-once
; NewLili: distribution catalog (catalog/distributions.json on GitHub), SHA-256 check of downloaded ISOs.
; ponytail: regex parser, only valid for the flat objects of schema 1 (no nested braces in a distribution).

Global Const $CATALOG_URL = "https://raw.githubusercontent.com/Zelkya/NewLiliUsbCreator/main/catalog/distributions.json"
Global Const $CATALOG_PREFIX = "[Catalog] "
Global Const $CALG_SHA256 = 0x0000800C
Global $catalog_items[1][5] ; name, url, size, sha256, homepage
Global $catalog_count = 0
Global $expected_sha256 = ""

Func Catalog_Parse($json)
	Local $objs = StringRegExp($json, '\{[^{}]*"id"[^{}]*\}', 3)
	If @error Then Return 0
	Local $n = 0, $keys[5] = ["name", "url", "size", "sha256", "homepage"]
	ReDim $catalog_items[UBound($objs)][5]
	For $o In $objs
		Local $row[5]
		For $k = 0 To 4
			Local $m = StringRegExp($o, '"' & $keys[$k] & '"\s*:\s*"?([^",}]*)', 1)
			If @error Then ContinueLoop 2
			$row[$k] = $m[0]
		Next
		If StringLeft($row[1], 8) <> "https://" Or StringLen($row[3]) <> 64 Then ContinueLoop
		For $k = 0 To 4
			$catalog_items[$n][$k] = $row[$k]
		Next
		$n += 1
	Next
	$catalog_count = $n
	Return $n
EndFunc   ;==>Catalog_Parse

; Returns the number of entries loaded (0 = offline or invalid catalog)
Func Catalog_Load()
	Local $data = InetRead($CATALOG_URL, 1)
	If @error Or $data = "" Then Return 0
	Return Catalog_Parse(BinaryToString($data, 4))
EndFunc   ;==>Catalog_Load

; Combo list text: "[Catalog] name|[Catalog] name2"
Func Catalog_ComboList()
	Local $s = ""
	For $i = 0 To $catalog_count - 1
		$s &= $CATALOG_PREFIX & $catalog_items[$i][0] & "|"
	Next
	Return $s
EndFunc   ;==>Catalog_ComboList

; Index of the entry matching a combo text, -1 if it is not a catalog entry
Func Catalog_Find($combo_text)
	If StringLeft($combo_text, StringLen($CATALOG_PREFIX)) <> $CATALOG_PREFIX Then Return -1
	Local $name = StringTrimLeft($combo_text, StringLen($CATALOG_PREFIX))
	For $i = 0 To $catalog_count - 1
		If $catalog_items[$i][0] = $name Then Return $i
	Next
	Return -1
EndFunc   ;==>Catalog_Find

; True if the file's SHA-256 equals $expected (case-insensitive)
Func Sha256_Matches($file, $expected)
	_Crypt_Startup()
	Local $h = _Crypt_HashFile($file, $CALG_SHA256)
	If @error Then Return False
	Return StringLower(StringReplace($h, "0x", "", 1)) = StringLower($expected)
EndFunc   ;==>Sha256_Matches