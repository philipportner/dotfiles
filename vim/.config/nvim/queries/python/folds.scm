; Replaces nvim-treesitter's fold query: fold only functions and classes, so
; zM leaves control flow, imports and literals open.
[
  (function_definition)
  (class_definition)
] @fold
