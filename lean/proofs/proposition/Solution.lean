-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Arith.DirichletInverse.OeisA322026DirichletInverseIdentity

open D5.S3.Arith.DirichletInverse.OeisA322026DirichletInverseIdentity

theorem wishpool_solution : wishpool_target_prop := by
  intro n _
  have rank_eq : A322026.a = a := rfl
  have inverse_eq : A322026.b = b := by
    unfold A322026.b b
    apply congrArg (ArithmeticFunction.dirichletInverse A322026.a)
    exact Subsingleton.elim _ _
  rw [rank_eq, inverse_eq]
  exact result n
