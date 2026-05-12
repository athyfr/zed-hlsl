[
  "break"
  "case"
  "class"
  "const"
  "continue"
  "extern"
  "for"
  "if"
  "in"
  "inline"
  "inout"
  "namespace"
  "out"
  "return"
  "struct"
  "switch"
  "typedef"
  "uniform"
  "while"
] @keyword

"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"{" @punctuation.bracket
"}" @punctuation.bracket

(comment) @comment
(type_identifier) @type
(primitive_type) @type
(identifier) @variable

; ((identifier) @variable (#eq? @variable "pass")) @keyword

(true) @boolean
(false) @boolean
(number_literal) @number
(string_literal) @string


(field_expression
    field: (field_identifier) @property)

(call_expression
    function: (field_expression
        field: (field_identifier) @function
    )
)
(call_expression
    function: (identifier) @function
    )
(function_definition
    declarator: (
        function_declarator
            declarator: (identifier) @function
    )
)

(bitfield_clause (identifier) @type)
(semantics (identifier) @type)
