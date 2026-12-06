; Replaces nvim-treesitter's fold query: fold only functions and type
; definitions, so zM leaves namespaces, control flow, comments and include
; guards open.
[
  (function_definition)
  (class_specifier)
  (struct_specifier)
  (union_specifier)
  (enum_specifier)
] @fold
