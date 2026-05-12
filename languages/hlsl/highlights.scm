[
  "allow_uav_condition"
  "branch"
  "break"
  "call"
  "case"
  "centroid"
  "class"
  "column_major"
  "const"
  "continue"
  "do"
  "else"
  "enum"
  "extern"
  "fastopt"
  "flatten"
  "for"
  "forcecase"
  "groupshared"
  "if"
  "in"
  "inline"
  "inout"
  "linear"
  "loop"
  "namespace"
  "nointerpolation"
  "noperspective"
  "out"
  "precise"
  "return"
  "row_major"
  "sample"
  "shared"
  "sizeof"
  "static"
  "struct"
  "switch"
  "typedef"
  "uniform"
  "uniform"
  "unroll"
  "volatile"
  "while"
  "#define"
  "#elif"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#include"
  (preproc_directive)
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
