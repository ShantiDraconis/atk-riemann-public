import Main
import ATK.Exact
import ATK.RHBridge
import ATK.RHExplosion

/-!
# ATK — certificado de RH a partir da prova externa (Levent Alpöge, com Claude)

**Autoria.** A prova da Hipótese de Riemann é de **Levent Alpöge, com Claude** (anunciada em
20/11/2026, <https://alpo.ge/remark.pdf>). O texto Lean usado aqui é a edição compacta escrita por
Claude para a Anthropic: `lsernau/grh-lean` @ `72fead102f663d5c7a407964a13dc0cf9d977207`, pasta
`grh-compact` (Apache 2.0, © Anthropic, PBC). A Lean FRO e a Mathlib Initiative certificaram em
21/11/2026 o enunciado e a prova. **Nada disto é autoria ATK.**

Este arquivo é compilado DENTRO desse projeto externo (Lean v4.35.0, Mathlib `56a00585`), junto
com os módulos ATK `Exact`, `RHBridge` e `RHExplosion`, copiados sem mudança do projeto
`audit/lean`. Ele só faz a ponte de importação:

* o alvo ATK `ATK.Exact.RH` (definido em `ATK.Exact`, que importa só a Mathlib) recebe o termo
  `riemannHypothesis` do projeto externo. O kernel só aceita se os dois tipos forem o MESMO
  `RiemannHypothesis` da Mathlib;
* a hipótese da ponte ATK (`NoZerosRightOfHalf`) deixa de ser hipótese;
* a linha de explosão ATK fica vazia: não existe zero fora da reta (`IsEmpty OffLineZero`).
-/

namespace ATK.RHExternal

/-- **RH fechada** (prova externa de Alpöge): o alvo ATK `RH` é exatamente `RiemannHypothesis`. -/
theorem atk_rh_certified : ATK.Exact.RH := riemannHypothesis

/-- O mesmo, escrito com o nome da Mathlib. -/
theorem atk_rh_mathlib : RiemannHypothesis := riemannHypothesis

/-- Forma explícita: todo zero não trivial `s ≠ 1` tem parte real `1/2`. -/
theorem atk_rh_explicit : ∀ s : ℂ, riemannZeta s = 0 → (¬∃ n : ℕ, s = -2 * (n + 1)) → s ≠ 1 →
    s.re = 1 / 2 :=
  ATK.Exact.RH_iff.mp atk_rh_certified

/-- A hipótese da ponte ATK passa a ser teorema. -/
theorem atk_noZerosRightOfHalf : ATK.RHBridge.NoZerosRightOfHalf :=
  ATK.RHBridge.noZerosRightOfHalf_of_rh atk_rh_mathlib

/-- A linha de explosão ATK é vazia: não há testemunha de zero fora da reta. -/
theorem atk_no_offLineZero : IsEmpty ATK.RHExplosion.OffLineZero :=
  ATK.RHExplosion.rh_iff_no_explosion.mp atk_rh_mathlib

/-- A negação de RH é refutada. -/
theorem atk_not_not_rh : ¬ ¬ RiemannHypothesis := fun h => h atk_rh_mathlib

end ATK.RHExternal

#print axioms riemannHypothesis
#print axioms ATK.RHExternal.atk_rh_certified
#print axioms ATK.RHExternal.atk_rh_mathlib
#print axioms ATK.RHExternal.atk_rh_explicit
#print axioms ATK.RHExternal.atk_noZerosRightOfHalf
#print axioms ATK.RHExternal.atk_no_offLineZero
#print axioms ATK.RHExternal.atk_not_not_rh
