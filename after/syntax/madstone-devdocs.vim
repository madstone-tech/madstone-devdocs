" Syntax highlighting for madstone_devdocs output
if exists("b:current_syntax")
  finish
endif

" Headers and titles
syntax match madstone_devdocsHeader /^[A-Z][A-Za-z0-9 ]*$/
syntax match madstone_devdocsSubHeader /^[A-Z][A-Za-z0-9 ]*:$/
syntax match madstone_devdocsTitle /^#\+ .*/

" Code blocks
syntax region madstone_devdocsCodeBlock start=/^\s*```/ end=/^\s*```/ contains=madstone_devdocsCodeDelimiter
syntax match madstone_devdocsCodeDelimiter /```/ contained

" Inline code
syntax region madstone_devdocsInlineCode start=/`/ end=/`/ oneline

" Links and references
syntax match madstone_devdocsLink /\[.*\](.*)/ contains=madstone_devdocsLinkText,madstone_devdocsLinkURL
syntax match madstone_devdocsLinkText /\[.\{-}\]/ contained
syntax match madstone_devdocsLinkURL /(.\{-})/ contained

" Bold and italic
syntax region madstone_devdocsBold start=/\*\*/ end=/\*\*/ oneline
syntax region madstone_devdocsItalic start=/\*/ end=/\*/ oneline

" Lists
syntax match madstone_devdocsListMarker /^\s*[-*+]\s/
syntax match madstone_devdocsOrderedList /^\s*\d\+\.\s/

" Parameters and types
syntax match madstone_devdocsParameter /\<[a-z_][a-z0-9_]*\>/ contained
syntax match madstone_devdocsType /\<[A-Z][A-Za-z0-9]*\>/

" Sections
syntax match madstone_devdocsSection /^[A-Z][A-Z ]*$/

" Special keywords
syntax keyword madstone_devdocsKeyword Returns Example Note Warning Parameters Arguments
syntax keyword madstone_devdocsKeyword See Also Related Syntax Usage Description

" Highlight groups
highlight default link madstone_devdocsHeader Title
highlight default link madstone_devdocsSubHeader Special
highlight default link madstone_devdocsTitle Identifier
highlight default link madstone_devdocsCodeBlock String
highlight default link madstone_devdocsCodeDelimiter Comment
highlight default link madstone_devdocsInlineCode Constant
highlight default link madstone_devdocsLink Underlined
highlight default link madstone_devdocsLinkText String
highlight default link madstone_devdocsLinkURL Comment
highlight default link madstone_devdocsBold Bold
highlight default link madstone_devdocsItalic Italic
highlight default link madstone_devdocsListMarker Operator
highlight default link madstone_devdocsOrderedList Operator
highlight default link madstone_devdocsType Type
highlight default link madstone_devdocsSection Title
highlight default link madstone_devdocsKeyword Keyword

let b:current_syntax = "madstone_devdocs"
