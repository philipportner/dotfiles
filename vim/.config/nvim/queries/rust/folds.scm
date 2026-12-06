; Replaces nvim-treesitter's fold query: fold only functions and type
; definitions, so zM leaves mod and impl blocks, control flow and use lists
; open.
[
  (function_item)
  (struct_item)
  (enum_item)
  (union_item)
  (trait_item)
  (macro_definition)
] @fold
