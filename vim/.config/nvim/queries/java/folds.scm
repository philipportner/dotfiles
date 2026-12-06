; Replaces nvim-treesitter's fold query: fold only method and constructor
; bodies and nested types, so zM leaves the top-level class (the whole file)
; and control flow open.
(method_declaration
  body: (block) @fold)

(constructor_declaration
  body: (constructor_body) @fold)

(compact_constructor_declaration
  body: (block) @fold)

(class_body
  [
    (class_declaration)
    (interface_declaration)
    (enum_declaration)
    (record_declaration)
  ] @fold)

(interface_body
  [
    (class_declaration)
    (interface_declaration)
    (enum_declaration)
    (record_declaration)
  ] @fold)

(enum_body_declarations
  [
    (class_declaration)
    (interface_declaration)
    (enum_declaration)
    (record_declaration)
  ] @fold)
