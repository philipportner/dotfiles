; nvim-treesitter ships no fold query for MLIR: fold only function bodies
; (func.func and llvm.func), so zM leaves the enclosing module open.
(func_dialect
  (region)) @fold

(llvm_dialect
  (region)) @fold
