define i32 @add(i32 %a, i32 %b) {
entry:
  %sum = add i32 %a, %b
  %same = add i32 %sum, 0
  ret i32 %same
}
