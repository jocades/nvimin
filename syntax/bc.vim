if exists("b:current_syntax")
  finish
endif

" Keywords
syn keyword bcKeyword   fn struct enum impl trait contract let return extern pub import as in
syn keyword bcConditional if else match
syn keyword bcRepeat    while for break continue
syn keyword bcBoolean   true false nil
syn keyword bcSelf      self Self

" Primitive Types & Custom Types (PascalCase identifiers like `Point`, `Vec`)
syn keyword bcType      i8 i16 i32 i64 isize u8 u16 u32 u64 usize f32 f64 bool str void never c_char int
syn match   bcType      "\<[A-Z][A-Za-z0-9_]*\>"

" Builtin Intrinsics (`panic`, `assert`, `print`, `println`) & Compiler Directives (`#sizeof`, `#file`)
syn keyword bcBuiltin   panic assert print println
syn match   bcDirective "#[a-zA-Z_][a-zA-Z0-9_]*"

" Function Definitions & Calls
syn match   bcFunction  "\<fn\s\+\zs[a-zA-Z_][a-zA-Z0-9_]*"
syn match   bcFunction  "\<[a-zA-Z_][a-zA-Z0-9_]*\ze\s*("

" Strings & Escapes
syn region  bcString    start=+"+ skip=+\\\\\|\\"+ end=+"+

" Numbers (decimal, hex, binary, floats, and suffixes like `0usize`, `10f32`)
syn match   bcNumber    "\<\d\+\(\.\d\+\)\?\([iu]\(8\|16\|32\|64\|size\)\|f\(32\|64\)\)\?\>"
syn match   bcNumber    "\<0x[0-9a-fA-F_]\+\>"
syn match   bcNumber    "\<0b[01_]\+\>"

syntax match bcOperator "[+\-*/=<>]"

" Comments (`//` and `/* ... */`)
syn match   bcComment   "//.*$"
syn region  bcComment   start="/\*" end="\*/"

syntax match bcBrace "[{}]"
syntax match bcParen "[()]"
syntax match bcBracket "[\[\]]"
syntax match bcSemi ";"
syntax match bcComma ","

" Link to standard Neovim highlight groups (adapts to any colorscheme automatically)
hi def link bcComment     Comment
hi def link bcKeyword     Keyword
hi def link bcConditional Conditional
hi def link bcRepeat      Repeat
hi def link bcBoolean     Boolean
hi def link bcSelf        Special
hi def link bcType        Type
hi def link bcBuiltin     Special
hi def link bcDirective   PreProc
hi def link bcFunction    Function
hi def link bcString      String
hi def link bcNumber      Number
highlight link bcOperator Operator
highlight link bcBrace Delimiter
highlight link bcParen Delimiter
highlight link bcBracket Delimiter
highlight link bcSemi Delimiter
highlight link bcComma Delimiter

let b:current_syntax = "bc"
