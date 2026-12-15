# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at 5f1fd72)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The folder has no `Suggested.lean`, although at least two of its headline theorems (the integral criterion for semisimplicity and the Larson–Radford trace criterion, both for ordinary Hopf algebras) can be stated against the pinned libraries today; and the step "a projective tensor unit forces semisimplicity", on which §§2.3, 4.1 and 4.2 all rest, is stated by no section of this roadmap or of a cited supplier. The mathematics that is stated agrees with the source at every locator checked and with the Taft, Sweedler and `k[C_p]` computations. There are six small corrections and three format notes, none blocking, one question for the author, and one point for a human to decide.

## R01 (P2) — The folder has no `Suggested.lean`, while two headline theorems of §2.3 are statable at the pins

A roadmap is accepted against its Lean file: without it nothing fixes the carriers, the handedness of the integral or the form of the semisimplicity statement, and an implementer has no statement to prove. The folder holds only `README.md` and `metadata.toml`.

The pinned Tau Ceti has the carriers for the Hopf-algebra headlines: `TauCeti.leftIntegral` and `TauCeti.IsUnimodular` in `TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`, and Mathlib has `HopfAlgebra.antipode`, `LinearMap.trace` and `IsSemisimpleRing`. Both of the following elaborate at the pins with `sorry` as the only warning (imports `Mathlib.RingTheory.HopfAlgebra.Basic`, `Mathlib.RingTheory.SimpleModule.Basic`, `Mathlib.LinearAlgebra.Trace`, `Mathlib.LinearAlgebra.FiniteDimensional.Defs`, `TauCeti.Algebra.HopfAlgebra.Integral.Basic`):

```lean
open TauCeti in
theorem isSemisimpleRing_iff_counit_ne_zero {k H : Type*} [Field k] [Ring H] [HopfAlgebra k H]
    [FiniteDimensional k H] {Λ : H} (hΛ : Λ ∈ leftIntegral k H) (h0 : Λ ≠ 0) :
    IsSemisimpleRing H ↔ Coalgebra.counit (R := k) Λ ≠ 0 := sorry

theorem isSemisimpleRing_of_trace_antipode_sq_ne_zero {k H : Type*} [Field k] [Ring H]
    [HopfAlgebra k H] [FiniteDimensional k H]
    (h : LinearMap.trace k H ((HopfAlgebra.antipode k : H →ₗ[k] H) ∘ₗ HopfAlgebra.antipode k) ≠ 0) :
    IsSemisimpleRing H := sorry
```

The smallest change: add `Suggested.lean` with these (or the author's preferred forms of them), and a module docstring that names the headlines not statable at the pins and what each lacks: the quasi-Hopf statements of Layer 2 (no quasi-bialgebra carrier in Mathlib or Tau Ceti), and the Radford isomorphism, the canonical Frobenius algebra and Cartan degeneracy (no finite-tensor-category carrier, Deligne product or projective-cover multiplicity). If the author prefers to state a categorical headline through a small finiteness predicate, as FiniteTensorAndExactModuleCategories does in its own file, the corollary "some common power of the two double-dual functors is monoidally isomorphic" (§3.2) is the natural candidate, since `TauCeti.doubleRightDualFunctor` and `TauCeti.doubleLeftDualFunctor` with their monoidal instances exist at the pin.

## R02 (P2) — "A projective tensor unit forces semisimplicity" is used in §§2.3, 4.1 and 4.2 and no cited section states it

Three routes end with the same step, and an implementer who reaches it finds no owner. In §2.3 it is the implication from `ε(Λ) ≠ 0` to semisimplicity (the trivial module is a summand of `H`, so the unit is projective); in §4.1 it is the contradiction that makes every projective have trace-dimension zero; in §4.2 it is the last line of "nonzero trace implies semisimple". The source uses its Corollary 4.2.13 at each of the three places (EGNO, proofs of Proposition 6.5.6, Theorem 6.6.1 and Proposition 7.18.9). The `*Needs:*` lines say only "linear traces and projectivity of the tensor unit" (§2.3), "finite-dimensional traces, projective multiplicities and linear algebra" (§4.1) and "native left double-dual trace" (§4.2). No section of this README states the implication, and neither do the cited sections: FiniteTensorAndExactModuleCategories §0.2 states that a projective tensored with any object is projective, which gives the step in one line, but §0.2 is not on any of the three `*Needs:*` lines, and HopfologicalAlgebra §§1.1–1.3 do not mention semisimplicity.

The smallest change: state it once here, for example at the end of §0.1 ("in a finite tensor category, if `𝟙` is projective then every object is projective, so the category is semisimple; EGNO Corollary 4.2.13"), with *Needs:* FiniteTensorAndExactModuleCategories §0.2, and cite that statement from §§2.3, 4.1 and 4.2.

## C01 — The locator "Propositions 7.20.1–7.20.2" in §3.3 names an exercise

EGNO 7.20.2 is the exercise that asks the reader to prove Proposition 7.20.1; the proposition's own proof is one sentence referring to the classical case. So the source gives the statement and no argument, and the Frobenius-algebra conclusion that §3.3 is named for is Definition 7.20.3 with Corollary 7.20.4; the rescaling rule is Remark 7.20.5. The source line would be right as "EGNO Proposition 7.20.1, Definition 7.20.3, Corollary 7.20.4 and Remark 7.20.5; the proof is a target here".

## C02 — The Hopf twisted-integral identity of §4.2 and the Hopf integral facts behind §2.2 are already in the pinned Tau Ceti and are not cited

§4.2 asks to "prove the twisted integral identities", and the supplier contracts speak only of "HopfologicalAlgebra integral lines and winding automorphisms". At the pin, `TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean` proves `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (`φ(xy) = Σ α(y₁) φ(S²(y₂) x)` for a nonzero right cointegral, the mirror of EGNO Proposition 7.18.12) and `nakayamaAut_symm_eq_winding`, and `TauCeti/Algebra/HopfAlgebra/Frobenius.lean` proves `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective`; `TauCeti.HopfAlgebra.modularCharacterAlgHom` is the character `α` with the convention `Λh = α(h)Λ` used here. A reader cannot tell which of §4.2's identities remain to be proved. Name these declarations in the supplier contracts and say in §4.2 which form is new (the left-integral form and the dual coproduct formula of EGNO Proposition 7.18.14).

## C03 — §1.1 asks to "compare the Nakayama functor with tensoring and double duality" without saying which comparison

Four formulas fit the sentence (`ρ` or `L(ρ)`, `L²` or `R²`) and they are different functors. The socle formula of the same section fixes it: `ν(P_i)` is the injective hull of `S_i`, which is the `P_j` with `soc(P_j) ≅ S_i`, so `S_j ≅ ρ ⊗ L²(S_i) ≅ R²(S_i) ⊗ ρ`, and the comparison is `ν ≅ ρ ⊗ L²(−) ≅ R²(−) ⊗ ρ`. On the Taft algebra of dimension 9 (`gx = q xg`), `P_j` has head `χ_j` and socle `χ_{j−1}`, so `ν(P_j) = P_{j+1} = χ_1 ⊗ P_j`, and `ρ = χ_1`; the variant with `L(ρ)` gives `P_{j−1}`. Write the formula in §1.1.

## C04 — The Check of §1.2 holds by definition

"The distinguished object of a nonunimodular Taft category is a nontrivial one-dimensional representation" restates what nonunimodular means, so it cannot fail. A version that tests the conventions: in the Taft algebra with `g³ = 1`, `x³ = 0`, `gx = q xg`, the left integral `Λ = (1 + g + g²)x²` has `Λg = qΛ`, so `ρ = α` is the character `g ↦ q` (not `q⁻¹`), and `soc(P_j) = χ_{j−1} = L²(χ_j) ⊗ L(ρ)`. This agrees with the Taft Check of HopfologicalAlgebra §1.3 and separates `α` from `α⁻¹`, which Sweedler's algebra cannot.

## C05 — The source cited for the trace criterion in §2.3 proves it through §4.2, which needs §2.3

EGNO states Corollary 7.18.10 (`Tr(S²) ≠ 0` implies semisimple and cosemisimple) as a consequence of Proposition 7.18.9, with no further argument; Proposition 7.18.9 is this roadmap's §4.2, whose `*Needs:*` line lists §2.3. An implementer who follows the locator is sent in a circle. The route §2.3 describes in words ("the trace pairing and dual-algebra comparison") is the classical one, which in the source is Exercise 7.10.10 (the formula for the trace of an operator through an integral and a cointegral). Either cite Exercise 7.10.10 (or the Larson–Radford paper) as the route in §2.3, or move the trace criterion to §4.2 and keep Corollary 7.18.10 as its locator.

## C06 — The `*Needs:*` line of §4.1 lists §§3.1–3.2, which Cartan degeneracy does not use

The proof at the cited locator (EGNO Theorem 6.6.1) uses the left categorical trace of `u`, additivity on exact sequences, projectivity of `P ⊗ L(P)` and the step of R02; it uses neither Hopf bimodules nor the Radford isomorphism. As written, an implementer of §4.1 waits for all of Layer 3. The line would be right as "§0.1; FiniteTensorAndExactModuleCategories §0.2; the statement of R02; the double-dual trace of Tau Ceti".

## N01 — Library inputs are named in words
"Rigid tensor adjunctions", "Tau Ceti Frobenius functional APIs" and "native left double-dual trace" are, at the pin, `LinearMap.IsFrobeniusFunctional` (`TauCeti/Algebra/Algebra/Frobenius/Basic.lean`) and `doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`); the two paragraphs of the supplier contracts name no section of any supplier. Naming the declarations and repeating the section numbers there would let a reader check them.

## N02 — Two readings of notation
`ρ` is the distinguished object in the Conventions and the isomorphism `ρ_V : F_l(V) ≅ F_r(V)` in §3.1. In §3.2, "some positive powers of the left and right double-dual functors" should say the same power `N` of both (EGNO Corollary 7.19.2).

## N03 — Three references are cited by no target
Etingof–Nikshych–Ostrik (2004), Hausser–Nill and Shimizu appear only in the reference list, without locators. Either cite them where they are used (Hausser–Nill for the quasi-Hopf integral theory of §§2.1–2.2 would give Layer 2 a second source) or say what they are listed for.

## Questions for the author

- §3.3 asks to "include finite multitensor categories by … specifying the corresponding unimodularity condition" but does not say what the condition is. Is it that every diagonal block `C_ii` is unimodular, or a condition on the socle of the projective cover of each `𝟙_i` inside `C`? EGNO §7.20 assumes a "unimodular multitensor category" and refers to a definition given only for finite tensor categories, so the source does not decide it, and I could not verify either reading.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: `L(X)` with `L(X)⊗X→𝟙`, `D = L(ρ)` | EGNO Thm 7.18.7 | source: `D ≅ X_ρ*`, `X*` has `ev: X*⊗X→1`; README `L = (−)*` | agree | none |
| 0.1 Nakayama permutation, functor | Taft dim 9 | `P_j`: head `χ_j`, socle `χ_{j−1}`; `ν(P_j)=P_{j+1}`; ArtinAlgebras §2.3 `ν = D Hom_A(−,A)` | consistent | C03 |
| 1.1 `soc(P_i) ≅ L(ρ)⊗R²(S_i) ≅ L²(S_i)⊗L(ρ)` | derived from Lemma 6.4.2; Taft; `i = 0` | derivation gives `X_j**⊗X_ρ*`; Taft `χ_j·χ_1⁻¹ = χ_{j−1}` both sides; `i=0`: `L(ρ)` | true | none |
| 1.2 unimodular ⇔ `ρ≅𝟙` ⇔ `D≅𝟙`; fusion unimodular | `Vec`, Taft | `Vec`: `ρ=𝟙`; Taft: `ρ=χ_1≠𝟙`; EGNO Def 6.5.7, Rem 6.5.9 | true | C04 |
| 2.1 `H ≅ H*`, action `(h·f)(x)=f(xh)` | action law | `(h·(h'·f))(x)=f(xhh')=((hh')·f)(x)`: a left action | true; EGNO Cor 6.4.5 | none |
| 2.2 integral lines, `α`, `ρ = α` | Sweedler `H₄`, Taft dim 9, `k[G]` | `H₄`: `Λ=(1+g)x`, `Λg=−Λ`; Taft: `Λg=qΛ`, `ρ=χ_1` from socles; `k[G]`: `α=ε` | `ρ=α`, not `α⁻¹` | none |
| 2.3 `Λ²=ε(Λ)Λ`; semisimple ⇔ `ε(Λ)≠0` | `k[C_p]` char p and char 0 | char p: `ε(Λ)=p=0`, `Λ²=0`, not semisimple; char 0: `ε(Λ)=p≠0`, `Λ/p` idempotent | true; EGNO Prop 6.5.6 | R01, R02, C05 |
| 2.3 `Tr(S²)≠0` ⇒ semisimple and cosemisimple | `k[C_p]` char p; `H₄` | `Tr(S²)=p=0`, no conclusion, consistent; `H₄`: `S²=diag(1,1,−1,−1)`, trace 0, not semisimple | true; EGNO Cor 7.18.10 | C05 |
| 3.1 `A`, `𝓗`, `F_l`, `F_r`, `ρ_V` | EGNO Def 7.18.1, Prop 7.18.5 | source: both functors tensor equivalences `C→𝓗`, `ρ_V` tensor iso (7.55) | agree | N02 |
| 3.2 `(D⊠𝟙)⊗A ≅ L(A)`; `δ_X: L²(X) ≅ D⊗R²(X)⊗D⁻¹` | EGNO (7.59), Thm 7.19.1; against 1.1 | Radford gives `L²(S)⊗D ≅ D⊗R²(S)`; 1.1 gives `L²(S)⊗L(ρ) ≅ L(ρ)⊗R²(S)` | same identity | none |
| 3.3 canonical Frobenius algebra | EGNO (7.66)–(7.68), Prop 7.20.1 | `Δ=(φ⊗φ)∘m*∘φ⁻¹`, `ε=e*∘φ⁻¹`; `φ` unique up to `Aut(𝟙)` | agree | C01, question |
| 4.1 Cartan degeneracy over `k` | `k[C_p]` char p; Taft dim n², char 0 | `k[C_p]`: matrix `(p)`, 0 in `k`, integer det `p≠0`; Taft: all-ones `n×n`, det 0 | true; "mod p does not give integer 0" confirmed | R02, C06 |
| 4.2 trace of `f: A→L²(A)`; double of semisimple cosemisimple `H` | EGNO Props 7.18.9, 7.18.12, 7.18.14, 7.18.15 | source statements match; Tau Ceti has the right-cointegral mirror of 7.18.12 | agree | R02, C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FiniteTensorAndExactModuleCategories §§0.1–0.3 | yes | yes | covers and envelopes via the finite algebra model |
| 0.1 | ArtinAlgebras §2.3 | yes | yes | Nakayama functor, injective hulls |
| 1.1 | FiniteTensorAndExactModuleCategories §0.2 | yes | yes | duality on projectives |
| 1.2 | FiniteTensorAndExactModuleCategories §0.4 | yes | yes | simples and covers of a Deligne product |
| 1.2 | PivotalSpherical §6.6 | yes | yes | fusion case `D ≅ 𝟙` |
| 2.1 | QuasiHopfAlgebrasAndTwists §§0.1–0.2, 1.1–1.2, 2.1 | yes | yes | representation category, rigidity, twists |
| 2.2 | QuasiHopfAlgebrasAndTwists §§1.1–1.2 | yes | yes | bijective antipode |
| 2.2 | HopfologicalAlgebra §§1.1, 1.3–1.4 | yes | yes | same convention `Λh = α(h)Λ` |
| 2.3 | HopfologicalAlgebra §§1.1–1.3 | yes | in part | no semisimplicity step: R02 |
| 3.1 | FiniteTensorAndExactModuleCategories §§0.3–0.4, 2.1, 3.1–3.2 | yes | yes | Eilenberg–Watts, internal end, reconstruction |
| 3.1 | TensorMoritaAndCentres §§0.1–0.2 | yes | yes | right-module comparison |
| 3.1 | PivotalSpherical §6.5 | yes | yes | fusion comparison only |
| 3.2 | HopfologicalAlgebra §1.3 | yes | yes | winding automorphism |
| 3.2 | PivotalSpherical §§6.6–6.7 | yes | yes | fusion Radford isomorphism |
| 3.3 | FiniteTensorAndExactModuleCategories §0.6 | yes, added by this pull request | yes | unit blocks |
| 3.3 | TensorMoritaAndCentres §3.1 | yes | yes | canonical central algebra |
| 4.2 | HopfBraidingAndDoubles §§3.1–3.2 | yes | yes | the double and its modules; semisimplicity not stated there |

- Source locators checked against the text: 21 in EGNO (§6.4 with 6.4.1–6.4.5, 6.5.1, 6.5.3, 6.5.5–6.5.7, 6.5.9, 6.6.1, 7.18.1, 7.18.5, 7.18.7, 7.18.9–7.18.15, 7.19.1–7.19.3, 7.20.1–7.20.5, (7.59), (7.64)–(7.68), Exercise 7.10.10, Corollary 4.2.13).
- Library declarations opened at the pin: `TauCeti.leftIntegral`, `TauCeti.IsUnimodular`, `TauCeti.HopfAlgebra.modularCharacter`, `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter`, `TauCeti.finrank_leftIntegral`, `LinearMap.IsFrobeniusFunctional`, `doubleDualTrace`, `TauCeti.doubleRightDualFunctor`, `TauCeti.doubleLeftDualFunctor`.
- Cross-roadmap citations resolved: 17, all on main (one section added by this pull request).
- Dependency check: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: there is no `Suggested.lean` to elaborate; the two statements of R01 elaborate at the pins with `sorry` as the only warning.
- Downstream use: Radford isomorphism `δ_X : L²(X) ≅ D⊗R²(X)⊗D⁻¹` (§3.2, which FusionArithmeticAndLifting cites), 5 clauses: finite tensor category → FiniteTensorAndExactModuleCategories §§0.1–0.2; double-dual functors monoidal → Tau Ceti `doubleRightDualFunctor`, `doubleLeftDualFunctor`; `D` invertible, `D = L(ρ)` → §§1.1, 3.2; module reconstruction → §3.1; naturality and monoidality → §3.2.
- Downstream use: semisimplicity criterion for a finite-dimensional quasi-Hopf algebra (cited by FusionArithmeticAndLifting), 4 clauses: quasi-Hopf `H` → QuasiHopfAlgebrasAndTwists §§0.1, 1.1; nonzero left integral → §2.2; `ε(Λ) ≠ 0` ⇔ semisimple → §2.3; projective unit ⇒ semisimple → no provider (R02).
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, PivotalSpherical; the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case and declines the general one; this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4. DrinfeldAssociatorsAndQuantization was not read.

Source independence: 16 passages compared with 1 source (EGNO), none shared beyond formulas; largest share EGNO, 11 of 11 source lines; contents compared with EGNO §§6.4–6.6, 7.18–7.20: independent (§6.6 is placed after §§7.18–7.20, §7.18 is divided among §§2.3, 3.1, 3.2 and 4.2, unimodularity precedes the quasi-Hopf layer).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004) as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of Hausser–Nill; rests on the README's references and EGNO's bibliographical notes to Chapter 6.

## Not verifiable

- Etingof–Nikshych–Ostrik (2004), Hausser–Nill and Shimizu (2017): listed in the references with no locator, so there was nothing to check against their texts; the arXiv number given for Hausser–Nill was not opened.
- Ownership against the open pull request DrinfeldAssociatorsAndQuantization was not checked beyond its name.

## Source issues

- **Gap** in EGNO at §7.20 (opening paragraph and Proposition 7.20.1, p. 178): the source assumes a unimodular multitensor category and refers to Definition 6.5.7, which defines unimodularity for finite tensor categories only; it should define the multitensor notion or restrict to tensor categories; affects a stated result.
- **Misprint** in EGNO at Remark 7.18.16, p. 176: the source refers to "Theorem 7.18.15"; it should be Proposition 7.18.15; affects nothing.

## For the human reviewers

- Scope and credit: the README's "Scope and ownership" section carries a line with the contributor's personal e-mail address and the names of the AI tools used (`TauCetiRoadmap/DistinguishedObjectsAndQuasiHopfIntegrals/README.md`, line 130). Whether that belongs in a published roadmap is for a human.
- Sources: every locator in the README is to one book (EGNO); the three other references carry no locator.
