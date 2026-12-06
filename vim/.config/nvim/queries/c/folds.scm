; Replaces nvim-treesitter's fold query: fold only functions and type
; definitions, so zM leaves control flow, comments and include guards open.
[
  (function_definition)
  (struct_specifier)
  (union_specifier)
  (enum_specifier)
] @fold
