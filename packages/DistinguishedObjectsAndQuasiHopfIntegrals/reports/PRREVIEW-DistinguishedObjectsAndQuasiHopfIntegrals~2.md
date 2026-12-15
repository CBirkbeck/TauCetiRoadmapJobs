# Review of DistinguishedObjectsAndQuasiHopfIntegrals (pull request #6418 at 44006b4)

**Verdict:** needs changes

**Summary.** Changes are still needed: the folder is unchanged since the head read by the previous review (`5f1fd72`), so both of its findings stand. The folder has no `Suggested.lean` although two headline theorems of §2.3 are statable at the pins, and the step "a projective tensor unit forces semisimplicity", used in §§2.3, 4.1 and 4.2, is stated by no section here or in a cited supplier. The six small corrections and three format notes of the previous review also stand, none blocking; one question for the author and one point for a human remain.

## R01 (P2) — The folder has no `Suggested.lean`, while two headline theorems of §2.3 are statable at the pins

A roadmap is accepted against its Lean file: without it nothing fixes the carriers, the handedness of the integral or the form of the semisimplicity statement. The folder still holds only `README.md` and `metadata.toml`.

The pinned Tau Ceti has `TauCeti.leftIntegral` (`TauCeti/Algebra/HopfAlgebra/Integral/Basic.lean`) and Mathlib has `HopfAlgebra.antipode`, `LinearMap.trace` and `IsSemisimpleRing`. The following two statements were elaborated again at this head's pins, with `sorry` as the only warning (imports `Mathlib.RingTheory.HopfAlgebra.Basic`, `Mathlib.RingTheory.SimpleModule.Basic`, `Mathlib.LinearAlgebra.Trace`, `Mathlib.LinearAlgebra.FiniteDimensional.Defs`, `TauCeti.Algebra.HopfAlgebra.Integral.Basic`):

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

The smallest change: add `Suggested.lean` with these (or the author's preferred forms), under `namespace TauCetiRoadmap.DistinguishedObjectsAndQuasiHopfIntegrals`, with a module docstring naming the headlines not statable at the pins and what each lacks: the quasi-Hopf statements of Layer 2 (no quasi-bialgebra carrier in Mathlib or Tau Ceti), and the Radford isomorphism, the canonical Frobenius algebra and Cartan degeneracy (no finite-tensor-category carrier, Deligne product or projective-cover multiplicity).

## R02 (P2) — "A projective tensor unit forces semisimplicity" is used in §§2.3, 4.1 and 4.2 and no cited section states it

Three routes end with the same step and an implementer who reaches it finds no owner. In §2.3 it is the implication from `ε(Λ) ≠ 0` to semisimplicity; in §4.1 it is the contradiction that gives every projective trace-dimension zero; in §4.2 it is the last line of "nonzero trace implies semisimple" (the README itself says "Give the projective-unit argument"). The source uses its Corollary 4.2.13 at each place (EGNO, proofs of Proposition 6.5.6, Theorem 6.6.1 and Proposition 7.18.9). The `*Needs:*` lines still read "linear traces and projectivity of the tensor unit" (§2.3, line 72), "finite-dimensional traces, projective multiplicities and linear algebra" (§4.1, line 116) and "native left double-dual trace" (§4.2, line 124). FiniteTensorAndExactModuleCategories §0.2 states that a projective tensored with any object is projective, which gives the step in one line, but §0.2 is on none of the three lines and does not itself draw the conclusion; HopfologicalAlgebra §§1.1–1.3 do not mention semisimplicity.

The smallest change: state it once here, for example at the end of §0.1 ("in a finite tensor category, if `𝟙` is projective then every object `X ≅ 𝟙 ⊗ X` is projective, so the category is semisimple; EGNO Corollary 4.2.13"), with *Needs:* FiniteTensorAndExactModuleCategories §0.2, and cite that statement from §§2.3, 4.1 and 4.2.

## C01 — The locator "Propositions 7.20.1–7.20.2" in §3.3 names an exercise

EGNO 7.20.2 is the exercise asking the reader to prove Proposition 7.20.1; the Frobenius-algebra conclusion is Definition 7.20.3 with Corollary 7.20.4, and the rescaling rule is Remark 7.20.5. The source line (line 104) would be right as "EGNO Proposition 7.20.1, Definition 7.20.3, Corollary 7.20.4 and Remark 7.20.5; the proof is a target here".

## C02 — The Hopf twisted-integral identity of §4.2 and the Hopf integral facts behind §2.2 are in the pinned Tau Ceti and are not cited

At the pin, `TauCeti/Algebra/HopfAlgebra/Integral/Modular.lean` proves `LinearMap.IsRightInvariantIntegral.apply_mul_eq_sum_modularCharacter` (the mirror of EGNO Proposition 7.18.12) and `TauCeti/Algebra/HopfAlgebra/Frobenius.lean` proves `TauCeti.finrank_leftIntegral` and `TauCeti.antipode_bijective`. A reader cannot tell which identities of §4.2 remain. Name these in the supplier contracts and say in §4.2 which form is new (the left-integral form and the dual coproduct formula of EGNO Proposition 7.18.14).

## C03 — §1.1 asks to "compare the Nakayama functor with tensoring and double duality" without saying which comparison

Four formulas fit (`ρ` or `L(ρ)`, `L²` or `R²`) and they are different functors. The socle formula of the same section forces `ν ≅ ρ ⊗ L²(−) ≅ R²(−) ⊗ ρ`: on the Taft algebra of dimension 9 (`gx = q xg`), `P_j` has head `χ_j` and socle `χ_{j−1}`, so `ν(P_j) = P_{j+1} = χ_1 ⊗ P_j`, while the variant with `L(ρ)` gives `P_{j−1}`. Write the formula in §1.1.

## C04 — The Check of §1.2 holds by definition

"The distinguished object of a nonunimodular Taft category is a nontrivial one-dimensional representation" restates nonunimodularity. A version that tests the convention: in the Taft algebra with `g³ = 1`, `x³ = 0`, `gx = q xg`, the left integral `Λ = (1 + g + g²)x²` has `Λg = qΛ`, so `ρ = α` is the character `g ↦ q` (not `q⁻¹`), and `soc(P_j) = χ_{j−1}`.

## C05 — The source cited for the trace criterion in §2.3 proves it through §4.2, which needs §2.3

EGNO Corollary 7.18.10 is a consequence of Proposition 7.18.9, which is this roadmap's §4.2, whose `*Needs:*` line lists §2.3. The route §2.3 describes in words is the classical one (EGNO Exercise 7.10.10). Either cite that exercise or the Larson–Radford paper as the route in §2.3, or move the trace criterion to §4.2 and keep Corollary 7.18.10 as its locator.

## C06 — The `*Needs:*` line of §4.1 lists §§3.1–3.2, which Cartan degeneracy does not use

The proof at EGNO Theorem 6.6.1 uses the trace of `u`, additivity on exact sequences, projectivity of `P ⊗ L(P)` and the step of R02; it uses neither Hopf bimodules nor the Radford isomorphism. As written an implementer of §4.1 waits for all of Layer 3. The line would be right as "§0.1; FiniteTensorAndExactModuleCategories §0.2; the statement of R02; the double-dual trace of Tau Ceti".

## N01 — Library inputs are named in words
"Rigid tensor adjunctions", "Tau Ceti Frobenius functional APIs" and "native left double-dual trace" are, at the pin, `LinearMap.IsFrobeniusFunctional` (`TauCeti/Algebra/Algebra/Frobenius/Basic.lean`) and `doubleDualTrace` (`TauCeti/CategoryTheory/Monoidal/Pivotal/SquaredNorm.lean`); the two paragraphs of the supplier contracts name no section of any supplier.

## N02 — Two readings of notation
`ρ` is the distinguished object in the Conventions and the isomorphism `ρ_V : F_l(V) ≅ F_r(V)` in §3.1. In §3.2, "some positive powers of the left and right double-dual functors" should say the same power `N` of both (EGNO Corollary 7.19.2).

## N03 — Three references are cited by no target
Etingof–Nikshych–Ostrik (2004), Hausser–Nill and Shimizu appear only in the reference list, without locators. Cite them where they are used or say what they are listed for.

## Questions for the author

- §3.3 asks to "include finite multitensor categories by … specifying the corresponding unimodularity condition" but does not say what the condition is. Is it that every diagonal block `C_ii` is unimodular, or a condition on the socle of the projective cover of each `𝟙_i` inside `C`? EGNO §7.20 refers to a definition given only for finite tensor categories, so the source does not decide it.

## Previous findings

- R01 — not repaired: the folder at this head holds `README.md` and `metadata.toml` only; no `Suggested.lean`.
- R02 — not repaired: §2.3 "*Needs:* §2.2; HopfologicalAlgebra §§1.1–1.3; linear traces and projectivity of the tensor unit"; §4.1 and §4.2 `*Needs:*` lines unchanged; no section states the implication.

The small corrections C01–C06, the format notes N01–N03 and the question of the previous review refer to passages that are word for word the same at this head; they are written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3 `Λ²=ε(Λ)Λ`; semisimple ⇔ `ε(Λ)≠0` (touched by R01, R02; cited by FusionArithmeticAndLifting) | `k[C_2]` char 2; Sweedler `H₄`; `k[C_2]` char 0 | char 2: `Λ=1+g`, `Λ²=2+2g=0`, `ε(Λ)=2=0`, not semisimple. `H₄`: `Λ=(1+g)x`, `Λ²=(1+g)(1−g)x²=0`, `ε(Λ)=0`. Char 0: `ε(Λ)=2`, `Λ/2` idempotent | true | R01, R02 |
| 2.3 `Tr(S²)≠0` ⇒ semisimple and cosemisimple (R01) | `H₄` on basis `1,g,x,gx`; `k[C_2]` char 2 | `H₄`: `S²=diag(1,1,−1,−1)`, trace 0, not semisimple: consistent. `k[C_2]`: `Tr(S²)=2=0`: no conclusion | true | R01 |
| 4.1 Cartan matrix singular over `k` (R02) | `H₄`, `u` from `S²=Ad(g)`; `k[C_2]` char 2 | `H₄`: both `P_±` have factors `χ_+,χ_−`; matrix all ones 2×2, det 0. `k[C_2]`: matrix `(2)`, 0 in `k`, integer det 2 | true | R02 |
| 4.2 nonzero trace of `f:A→L²(A)` ⇒ semisimple (R02) | `Vec`; `Rep(H₄)` | `Vec`: `A=𝟙`, `f=id`, trace 1≠0, semisimple: consistent. `H₄`: Hopf-side value `Tr(S²)=0`, no conclusion, not semisimple: consistent | true; closing step unowned | R02 |
| step of R02: `𝟙` projective ⇒ semisimple | `k[C_2]` char 2; `Vec` | char 2: `𝟙` not projective (`P₀=k[C_2]`, length 2), not semisimple; `Vec`: `𝟙` projective, semisimple | true | R02 |

The rows of the previous review for the untouched statements (Conventions, 0.1, 1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 3.3) stand as in the previous review, of `5f1fd72`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | HopfologicalAlgebra §§1.1–1.3 | yes | in part | no semisimplicity step: R02 |
| 4.1 | (no roadmap cited; needs FiniteTensorAndExactModuleCategories §0.2) | yes | §0.2 gives projective ⊗ any is projective, not the conclusion | R02, C06 |
| 4.2 | HopfBraidingAndDoubles §§3.1–3.2 | yes | yes | the double; semisimplicity not stated there |

No section of this folder changed; the other citation rows stand as in the previous review.

- The folder's diff since `5f1fd72` is empty (0 lines); the two files changed elsewhere in the pull request (`TauCetiRoadmap/BraidedFusionWittAndCores/README.md`, `TauCetiRoadmap/FusionArithmeticAndLifting/README.md`) are the pull request's own folders; the one line there citing this roadmap (§§2.1–2.3, 3.2, 4.2) cites sections that exist.
- Library declarations opened at the pin: `TauCeti.leftIntegral`, `HopfAlgebra.antipode`, `LinearMap.trace`, `IsSemisimpleRing` (through elaboration of the two statements of R01, `sorry` the only warning). The pins did not change since `5f1fd72`.
- Supplier text reread: FiniteTensorAndExactModuleCategories §0.2 at this head (projectives preserved by tensoring; no statement that a projective unit gives semisimplicity).
- Source locators: none rechecked; no passage changed. The 21 EGNO locators of the previous review stand.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the one failure is the missing `Suggested.lean` (R01); there is no file to elaborate.
- Pull request text: the title and description do not contradict this head for this folder ("Documentation only: no Lean implementation or proof is added" matches the absence of a Lean file, which is R01).
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, PivotalSpherical (as in the previous review; no overlap fact changed); the canonical algebra, Hopf bimodules and Radford isomorphism are shared with PivotalSpherical §§6.5–6.7, which owns the fusion case; this roadmap owns the general finite case and cites it. Ordinary Hopf integrals: owner HopfologicalAlgebra §§1.1–1.4. DrinfeldAssociatorsAndQuantization was not read.

Source independence: changed passages only: none changed, so no passage was compared anew; the previous result stands (16 passages compared with 1 source, EGNO, none shared beyond formulas; largest share EGNO, 11 of 11 source lines; contents compared with EGNO §§6.4–6.6, 7.18–7.20: independent).

Research link: Layers 1 and 3 are the distinguished invertible object and the categorical Radford formula of Etingof–Ostrik (2004) and Etingof–Nikshych–Ostrik (2004) as presented in EGNO §§6.4, 7.18–7.19; Layer 2 is the quasi-Hopf integral theory of Hausser–Nill; rests on the README's references and EGNO's bibliographical notes to Chapter 6.

## Not verifiable

- Etingof–Nikshych–Ostrik (2004), Hausser–Nill and Shimizu (2017): listed in the references with no locator, so there was nothing to check against their texts.
- Ownership against the open pull request DrinfeldAssociatorsAndQuantization was not checked beyond its name.

## Source issues

- **Gap** in EGNO at §7.20 (opening paragraph and Proposition 7.20.1, p. 178): the source assumes a unimodular multitensor category and refers to Definition 6.5.7, which defines unimodularity for finite tensor categories only; it should define the multitensor notion or restrict to tensor categories; affects a stated result.
- **Misprint** in EGNO at Remark 7.18.16, p. 176: the source refers to "Theorem 7.18.15"; it should be Proposition 7.18.15; affects nothing.

## For the human reviewers

- Scope and credit: the README's "Scope and ownership" section carries a line with the contributor's personal e-mail address and the names of the AI tools used (`TauCetiRoadmap/DistinguishedObjectsAndQuasiHopfIntegrals/README.md`, line 130). Whether that belongs in a published roadmap is for a human.
- Sources: every locator in the README is to one book (EGNO); the three other references carry no locator.
