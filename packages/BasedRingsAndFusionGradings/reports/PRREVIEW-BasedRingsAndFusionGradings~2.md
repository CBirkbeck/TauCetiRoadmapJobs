# Review of BasedRingsAndFusionGradings (pull request #6418 at 44006b4)

**Verdict:** needs changes

**Summary.** Changes are needed: the folder is unchanged since the previous review, so its three findings stand. There is still no `Suggested.lean` although the headline theorems can be stated against the pinned libraries; the sentence of 1.2 identifying dimension-one basis elements with "the invertibles" is false for ring units (the Fibonacci generator is a unit of dimension (1+√5)/2); and about eight targets name a result without saying what is to be proved. The five small corrections and three format notes of the previous review also stand, none blocking. Two points remain for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, and its headline theorems are statable at the pins

A roadmap folder is accepted against its Lean file: without one there is nothing to build, and nobody can check that the planned statements can be written on the carriers 1.1 adopts. `TauCetiRoadmap/BasedRingsAndFusionGradings/` still holds only `README.md` and `metadata.toml`.

The headlines are statable now. The pinned Tau Ceti has `Module.Basis.existsUnique_ringHom_nonneg` and `Module.Basis.spectralRadius_leftMulMatrix` (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`) on a `Module.Basis ι ℤ R` with hypotheses `∀ i j l, 0 ≤ b.repr (b i * b j) l` and `∀ j l, 0 < ∑ i, b.repr (b j * b i) l`. On that carrier I elaborated again at this head the below-two theorem of 1.2 (a unit index with `b e = 1`, an involutive `star : ι → ι`, the trace law `b.repr (b i * b j) e = if j = star i then 1 else 0`, the anti-involution law, a character `χ` nonnegative on the basis, `χ (b i) < 2`, conclusion `∃ n : ℕ, 3 ≤ n ∧ χ (b i) = 2 * Real.cos (Real.pi / n)`), importing only that Tau Ceti module and `Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic`: `sorry` is the only warning. It needs `[DecidableEq ι]` and `[Nonempty ι]`, which the README does not mention.

The smallest repair: add `Suggested.lean` with one small structure for a fusion ring on a `Module.Basis` (real fields, no `sorry`), and state with `sorry` the headlines the Summary names: the below-two theorem (1.2), `FPdim(A) = |G|·FPdim(A_e)` for a faithful grading (3.1), the square-class grading and "odd total dimension implies integral" (3.3), finiteness of irreducible positive modules (2.2), semisimplicity of the complexification (4.1). For the cyclotomic character theorem of 4.2 either state it on `TauCeti.SplitK0` or name in the module docstring the carrier that is missing.

## R02 (P2) — "Dimension-one basis elements are exactly the invertibles" is false when "invertible" means a unit of the ring

In 1.2 (line 48) "the invertibles" is not defined, and for an abstract ring the natural reading is "units of A". Under that reading the sentence fails on the README's own example: in the Fibonacci ring `x² = 1 + x`, so `x·(x − 1) = x² − x = 1` and `x` is a unit, while `FPdim(x) = (1+√5)/2 ≠ 1`. The true statement, which the source proves (EGNO Corollary 3.3.10, with the trivial converse), is: for a basis element `b_i` of a fusion ring, `FPdim(b_i) = 1` if and only if `b_i b_(i*) = b_(i*) b_i = 1`. Write it that way; the Fibonacci generator is then a negative-control Check.

## R03 (P2) — Several targets name a result without stating it, so an implementer and the consuming roadmap cannot tell what is proved

FusionArithmeticAndLifting cites §§0.2, 1.2, 2.1, 3.1–3.3, 4.1–4.2 of this roadmap; a cited target has to say what it gives. These still do not:

- 1.1 (line 40): "Prove any additional spectral statements through the native matrix interfaces" states nothing. State them or cut the sentence.
- 1.2 (line 48): "prove regular identities". The identities are `X·R = FPdim(X)·R = R·X` and uniqueness of `R` up to scale (EGNO Proposition 3.3.6(2), Proposition 3.3.11).
- 1.2: "dimension preservation for nonnegative unital morphisms with the required transitivity and nonzero-image hypotheses". In EGNO Proposition 3.3.13, part (1) (dimensions are preserved) needs only a unital homomorphism of transitive unital ℤ₊-rings of finite rank with a nonnegative matrix; the nonzero-image hypothesis belongs to part (2), that a regular element maps to a regular element. As written the hypothesis is attached to the wrong conclusion.
- 3.1 (line 78): "the index-two fusion-subring grading criterion with its dimension hypotheses". The hypothesis is `FPdim(A) = 2·FPdim(A₀)` for a fusion subring `A₀`, the conclusion a faithful ℤ/2-grading with trivial component `A₀` (EGNO Proposition 3.5.3).
- 2.2 (line 68): "rank and entry bounds", "the finite encoding and equivalence relation": say which bound (in EGNO's proof of Proposition 3.4.6 it is `d ≤ N`, with `N` the largest coefficient of `(Σ b_i)²`).
- 3.2 (line 86): "Construct commutators". EGNO Definition 3.6.9 defines the commutator of a based subring only when the based ring is commutative; say whether commutativity is assumed and give the definition used.
- 0.2 (line 30): "the weaker unit-coefficient properties" of a nonsemisimple Grothendieck ring are not said. What EGNO gives is that it is a transitive unital ℤ₊-ring (Proposition 4.5.4) and that the trace law fails because `[X ⊗ X* : 1]` can exceed 1 (Remark 4.9.2).
- 4.1 (line 106): "the trace criterion for nilpotence" is: if `τ(aⁿ) = 0` for all `n ≥ 1` then `a` is nilpotent (EGNO Lemma 3.7.6).

The repair is one sentence each with hypotheses and conclusion, and the proposition number beside it.

## C01 — The Summary says PresentationsOfMonoidalCategories "consumes fusion rules", but that roadmap is on main, defines its own, and does not cite this one

PresentationsOfMonoidalCategories §0.1 declares `TauCeti.FusionRules ι`, and the pinned Tau Ceti has it in `TauCeti/CategoryTheory/Monoidal/FSymbols/Pre.lean`. A roadmap on main cannot consume this one. Where 0.1 (line 20) says "Prove equivalence with the structure-constant presentation", name `TauCeti.FusionRules` as the presentation compared with, and change the Summary sentence (line 5) to say the fusion-rule carrier is Tau Ceti's.

## C02 — The supplier sections cited by 0.2 do not state what 0.2 uses

0.2 identifies the simple basis, product and duality of a split semisimple rigid category with the ring data of 0.1, and cites PivotalSpherical §§6.1–6.4. Those sections are squared norms, global dimension, pseudo-unitarity and the Deligne product; none states a Grothendieck ring. PivotalSpherical takes that from Tau Ceti (`TauCeti.SplitK0` with `simpleBasis`, `TauCeti.fusionCoeff`, `TauCeti.fusionMatrix_dual`, `TauCeti.SplitK0.ringHom_apply_dual`). Cite those declarations in the *Needs:* line of 0.2 (line 34), and adjust the Summary's "PivotalSpherical supplies semisimple Grothendieck … comparisons".

## C03 — Two source lines point at sections that do not contain the statement

In 4.2 (line 118) "EGNO §3.7 and Theorem 9.3.11": EGNO §3.7 has no formal codegrees. The statements of the first paragraph of 4.2 are Ostrik, On formal codegrees of fusion categories (2009), Lemma 2.3 and Lemma 2.6 (numbering of arXiv:0810.3242v2); the reference is in the list, cite it at the target.

In 0.2 (line 32) "EGNO §§3.8, 4.9–4.10": §3.8 is about weak based rings and does not mention Grothendieck rings of nonsemisimple categories. The statements are Proposition 4.5.4 and Remark 4.9.2; the module-category part is §7.7 (Proposition 7.7.2).

## C04 — Positivity, multiplicativity and additivity in 1.2 ask for nothing once the carrier of 1.1 is adopted

The character of 1.1 is the ring homomorphism of `Module.Basis.existsUnique_ringHom_nonneg`, so it is additive and multiplicative by definition, and strict positivity on the basis is `Module.Basis.ringHom_apply_pos_of_nonneg` in the same file. Cite these in 1.2 (line 48) rather than listing them as things to prove.

## C05 — The roadmap's positive modules are narrower than the modules for which its two module theorems hold

The Conventions (line 11) put `M_(i*) = (M_i)ᵗ` into the definition of a positive module. EGNO Definition 3.4.1 has no such law, and Propositions 3.4.4 and 3.4.6 (2.1, 2.2) hold for irreducible ℤ₊-modules without it. Either state 2.1 and 2.2 for ℤ₊-modules and keep the transpose law as the extra property of modules from semisimple module categories, or say in the Conventions that the restriction is deliberate.

## N01 — The link to the Frobenius–Perron character in 1.1 (line 40) carries a commit and a line number

The declaration name and the file `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean` are enough; the line drifts.

## N02 — The References (line 141) cite three Mathlib pull requests by number

"Adopt Mathlib declarations when available" also dates the text. Name the Mathlib declarations if they exist at the pin, or drop the line.

## N03 — "Nonnegative ring" and "positive module" are not the literature's names

EGNO and the Tau Ceti file say ℤ₊-ring and ℤ₊-module; use those or say once that the new names mean the same. The supplier contracts also do not list BraidedFusionAndModularData, whose sections the *Needs:* line of 4.2 cites.

## Questions for the author

- ModularDataClassificationCertificates §3.3 on main says it owns "formal-codegree integrality". Is that the algebraic integrality of `f_E` that 4.2 proves here? It does not state the result, so I could not compare; if it is the same, one should cite the other.

## Previous findings

- R01 — not repaired: the folder holds `README.md` and `metadata.toml` only; no `Suggested.lean`.
- R02 — not repaired: 1.2, line 48, still reads "Dimension-one basis elements are exactly the invertibles."
- R03 — not repaired: all eight quoted phrases stand unchanged (lines 30, 40, 48, 68, 78, 86, 106).

The previous small corrections C01–C05 and format notes N01–N03 are likewise unaddressed and are written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 "dimension one = invertible" | Fibonacci `x`, `x² = 1 + x` | `x(x−1) = x² − x = 1`, so unit; `FPdim x = 1.618 ≠ 1` | false for ring units | R02 |
| 1.2 below-two theorem, headline probe | statement on `Module.Basis ι ℤ R`; Fibonacci, Ising | elaborates at this head, `sorry` only; `1.618 = 2cos(π/5)`, `√2 = 2cos(π/4)` | statable, true | R01 |
| 1.2 morphisms | EGNO Prop. 3.3.13 (1) vs (2), as read in the previous review | image hypothesis only in (2) | hypothesis misplaced | R03 |
| 3.1 index-two criterion | `ℤ[C₃] ⊂ ℤ[S₃]`; `ℤ[C₂] ⊂ ℤ[S₃]` | `6 = 2·3` gives a `C₂`-grading; `6 ≠ 2·2`, none | true once stated | R03 |

The rows for the untouched statements stand as in the previous review, of `5f1fd72`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | PivotalSpherical §§6.1–6.4 | yes | no | no Grothendieck ring there (C02); unchanged section, row kept for the remark |

- The folder changed by 0 lines since `5f1fd72` (diff empty); the pull request's changes since then are in BraidedFusionWittAndCores and FusionArithmeticAndLifting READMEs, and none of the changed lines cites this roadmap.
- Library declarations reopened at the pin: `Module.Basis.existsUnique_ringHom_nonneg`, `ringHom_apply_pos_of_nonneg`, `spectralRadius_leftMulMatrix` (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`); `TauCeti.FusionRules` (`TauCeti/CategoryTheory/Monoidal/FSymbols/Pre.lean`).
- Source locators: none re-read; the seeded sample falls in no changed passage. The locator checks of the previous review stand.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failure, the missing `Suggested.lean`; it is real and is R01. There is no Lean file to elaborate; the scratch probe of R01 elaborates with `sorry` as the only warning.
- Pull request text: title and description read against this head; "Documentation only: no Lean implementation or proof is added" is true of this folder, and nothing they say about it is contradicted.
- Overlap check: read BraidedFusionAndModularData, TensorMoritaAndCentres, ConcreteFusionCategories (scopes unchanged since the previous review, which also read PivotalSpherical and PresentationsOfMonoidalCategories); fusion-rule carrier → PresentationsOfMonoidalCategories/Tau Ceti (C01); nothing else shared.
- Source independence: changed passages only; none changed, so 0 passages compared. As in the previous report: largest share EGNO, 11 of 11 target source lines; contents compared with EGNO Chapter 3: not one to one, independent.
- Research link: the ring-level theory behind Etingof–Nikshych–Ostrik 2005 (cyclotomic characters), Gelaki–Nikshych 2008 (universal grading, nilpotence) and Ostrik 2009 (formal codegrees); rests on the README's references, EGNO Theorem 9.3.11 and Ostrik §2 as read in the previous review.

## Not verifiable

- Gelaki–Nikshych 2008 and Etingof–Nikshych–Ostrik 2005 are listed in the References but cited at no target; not opened.
- Whether a nonsemisimple Grothendieck ring satisfies any weak-based-ring law: no source read states it.

## Source issues

- **Misprint** in EGNO at §3.5, the paragraph before Theorem 3.5.2, printed page 58: the source says the regular element is that of "Definition 3.3.11"; it should be Proposition 3.3.11 (or Definition 3.3.12); affects nothing.

## For the human reviewers

- Licence/scope: every target's source line is to one textbook (EGNO, read from an author's page carrying the AMS notice); the three research papers in the References are cited at no target.
- Arrangement: Layers 0–4 run in the order of EGNO §§3.1–3.7 with two merges and one reorder; judged independent because the *Needs:* lines force Layers 0–3; Layer 4's place is not forced.
- The README's Scope section carries a contribution line naming AI drafting aids (line 126).
