# Review of BasedRingsAndFusionGradings (pull request #6418 at 5f1fd72)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The folder has no `Suggested.lean`, although its headline theorems can be stated against the pinned libraries; the sentence of 1.2 identifying dimension-one basis elements with "the invertibles" is false for ring units (the Fibonacci generator is a unit of dimension (1+√5)/2); and about ten targets name a result without saying what is to be proved. There are five small corrections and three format notes, none blocking. Two points are left for the human reviewers (all target locators are to one textbook, whose chapter order the layers are close to).

## R01 (P2) — The folder has no `Suggested.lean`, and its headline theorems are statable at the pins

A roadmap folder is accepted against its Lean file: without one there is nothing to build, and nobody can check that the planned statements can be written on the carriers 1.1 says it adopts. The folder `TauCetiRoadmap/BasedRingsAndFusionGradings/` holds only `README.md` and `metadata.toml`.

The headlines are statable now. The pinned Tau Ceti has `Module.Basis.existsUnique_ringHom_nonneg` and `Module.Basis.spectralRadius_leftMulMatrix` (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`) on a `Module.Basis ι ℤ R` with the two hypotheses `∀ i j l, 0 ≤ b.repr (b i * b j) l` and `∀ j l, 0 < ∑ i, b.repr (b j * b i) l`. On that carrier I wrote the below-two theorem of 1.2 (a unit index, an involutive `star : ι → ι`, the trace law `b.repr (b i * b j) e = if j = star i then 1 else 0`, the anti-involution law, a character `χ` nonnegative on the basis, `χ (b i) < 2`, conclusion `∃ n : ℕ, 3 ≤ n ∧ χ (b i) = 2 * Real.cos (Real.pi / n)`), importing only that Tau Ceti module and `Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic`; it elaborates with `sorry` as the only warning. It needed `[DecidableEq ι]` and `[Nonempty ι]`, which the README does not mention.

The smallest repair: add `Suggested.lean` with one small structure for a fusion ring on a `Module.Basis` (real fields, no `sorry`), and state with `sorry` the headlines the Summary names: the below-two theorem (1.2), `FPdim(A) = |G|·FPdim(A_e)` for a faithful grading (3.1), the square-class grading and "odd total dimension implies integral" (3.3), finiteness of irreducible positive modules (2.2), semisimplicity of the complexification (4.1). For the cyclotomic character theorem of 4.2 either state it on `TauCeti.SplitK0` or name in the module docstring the carrier that is missing.

## R02 (P2) — "Dimension-one basis elements are exactly the invertibles" is false when "invertible" means a unit of the ring

In 1.2 (line 48) "the invertibles" is not defined, and in a roadmap about abstract rings the natural reading is "units of A". Under that reading the sentence fails on the README's own example: in the Fibonacci ring `x² = 1 + x`, so `x·(x − 1) = 1` and `x` is a unit, while `FPdim(x) = (1+√5)/2 ≠ 1`. The statement that is true, and that the source proves (EGNO Corollary 3.3.10, with the trivial converse), is: for a basis element `b_i` of a fusion ring, `FPdim(b_i) = 1` if and only if `b_i b_(i*) = b_(i*) b_i = 1`. Write it that way, and the Fibonacci generator becomes a negative-control Check.

## R03 (P2) — Several targets name a result without stating it, so an implementer and the consuming roadmap cannot tell what is proved

FusionArithmeticAndLifting cites §§0.2, 1.2, 2.1, 3.1–3.3, 4.1–4.2 of this roadmap; a cited target has to say what it gives. These do not:

- 1.1 (line 40): "Prove any additional spectral statements through the native matrix interfaces" states nothing. State them or cut the sentence.
- 1.2 (line 48): "prove regular identities". The identities are `X·R = FPdim(X)·R = R·X` and uniqueness of `R` up to scale (EGNO Proposition 3.3.6(2), Proposition 3.3.11).
- 1.2: "dimension preservation for nonnegative unital morphisms with the required transitivity and nonzero-image hypotheses". In EGNO Proposition 3.3.13, part (1) (dimensions are preserved) needs only a unital homomorphism of transitive unital ℤ₊-rings of finite rank with a nonnegative matrix; the nonzero-image hypothesis belongs to part (2), that a regular element maps to a regular element. As written the hypothesis is attached to the wrong conclusion.
- 3.1 (line 78): "the index-two fusion-subring grading criterion with its dimension hypotheses". The hypothesis is `FPdim(A) = 2·FPdim(A₀)` for a fusion subring `A₀`, the conclusion a faithful ℤ/2-grading with trivial component `A₀` (EGNO Proposition 3.5.3).
- 2.2 (line 68): "rank and entry bounds", "the finite encoding and equivalence relation": say which bound (in EGNO's proof of Proposition 3.4.6 it is `d ≤ N`, with `N` the largest coefficient of `(Σ b_i)²`).
- 3.2 (line 86): "Construct commutators". EGNO Definition 3.6.9 defines the commutator of a based subring only when the based ring is commutative; say whether commutativity is assumed and give the definition used.
- 0.2 (line 30): "the weaker unit-coefficient properties" of a nonsemisimple Grothendieck ring are not said. What EGNO gives is that it is a transitive unital ℤ₊-ring (Proposition 4.5.4) and that the trace law fails because `[X ⊗ X* : 1]` can exceed 1 (Remark 4.9.2).
- 4.1 (line 106): "the trace criterion for nilpotence" is: if `τ(aⁿ) = 0` for all `n ≥ 1` then `a` is nilpotent (EGNO Lemma 3.7.6).

The repair is one sentence each with the hypotheses and conclusion, and the proposition number beside it.

## C01 — The Summary says PresentationsOfMonoidalCategories "consumes fusion rules", but that roadmap is on main, defines its own, and does not cite this one

PresentationsOfMonoidalCategories §0.1 declares `TauCeti.FusionRules ι` (a unit index and `N : ι → ι → ι → ℕ` with the unit laws), and the pinned Tau Ceti has it in `TauCeti/CategoryTheory/Monoidal/FSymbols/Pre.lean`. A roadmap on main is earlier than this one and cannot consume it. The supply runs the other way: where 0.1 (line 20) says "Prove equivalence with the structure-constant presentation", name `TauCeti.FusionRules` as the presentation compared with, and change the Summary sentence (line 5) and the Scope sentence (line 124) to say that the fusion-rule carrier is Tau Ceti's.

## C02 — The supplier sections cited by 0.2 do not state what 0.2 uses

0.2 identifies the simple basis, product and duality of a split semisimple rigid category with the ring data of 0.1, and cites PivotalSpherical §§6.1–6.4 for it. Those sections are squared norms, the global dimension, pseudo-unitarity and the Deligne product; none states a Grothendieck ring. PivotalSpherical itself takes that from Tau Ceti (its supplier contract "The Grothendieck based ring": `TauCeti.SplitK0` with `simpleBasis`, `TauCeti.fusionCoeff`, `TauCeti.fusionMatrix_dual`, `TauCeti.SplitK0.ringHom_apply_dual`). Cite those declarations in the *Needs:* line of 0.2, and keep PivotalSpherical only for what its sections state. The Summary's "PivotalSpherical supplies semisimple Grothendieck … comparisons" needs the same change.

## C03 — Two source lines point at sections that do not contain the statement

In 4.2 the source line "EGNO §3.7 and Theorem 9.3.11" covers the cyclotomic theorem, but EGNO §3.7 has no formal codegrees: the element `Σ_i Tr(b_i, L) b_(i*)` appears only in Exercise 9.3.12, and the term is Ostrik's. The statements of the first paragraph of 4.2 are Ostrik, On formal codegrees of fusion categories (2009), Lemma 2.3 (centrality, the scalar `f_E`, vanishing on other irreducibles, algebraic integrality) and Lemma 2.6 (`Σ b b*` acts on `E` by `f_E·dim E`), in the numbering of arXiv:0810.3242v2. The reference is already in the list; cite it at the target.

In 0.2 the source line "EGNO §§3.8, 4.9–4.10" gives §3.8 for nonsemisimple Grothendieck rings. §3.8 is about weak based rings (`τ(b_i b_j) = d_i δ_(i,j*)`, with the centre of a group ring and double-coset algebras as examples) and does not mention Grothendieck rings of nonsemisimple categories. The statements are in Proposition 4.5.4 and Remark 4.9.2, and the module-category part of 0.2 is §7.7 (Proposition 7.7.2), which the reference list names but no target cites.

## C04 — Positivity, multiplicativity and additivity in 1.2 ask for nothing once the carrier of 1.1 is adopted

1.1 takes the Frobenius–Perron character to be the ring homomorphism of `Module.Basis.existsUnique_ringHom_nonneg`. It is then additive and multiplicative by definition, and strict positivity on the basis is `Module.Basis.ringHom_apply_pos_of_nonneg` in the same file. Cite these in 1.2 rather than listing them as things to prove; algebraic integrality and dual invariance remain real targets on the abstract carrier.

## C05 — The roadmap's positive modules are narrower than the modules for which its two module theorems hold

The Conventions (line 11) put the transpose law `M_(i*) = (M_i)ᵗ` into the definition of a positive module. EGNO Definition 3.4.1 has no such law, and Propositions 3.4.4 (the regular eigenvector, 2.1) and 3.4.6 (finiteness, 2.2) are proved for irreducible ℤ₊-modules without it. Either state 2.1 and 2.2 for ℤ₊-modules and keep the transpose law as the extra property of modules coming from semisimple module categories, or say in the Conventions that the restriction is deliberate.

## N01 — The link to the Frobenius–Perron character in 1.1 carries a commit and a line number

It points at commit 34fa879 and `#L194`, while the roadmap is pinned to another Tau Ceti commit; the line will drift. The declaration name and the file `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean` are enough.

## N02 — The References cite three Mathlib pull requests by number

"Adopt Mathlib declarations when available" also makes the text depend on a date. Name the Mathlib declarations if they exist at the pin, or drop the line.

## N03 — "Nonnegative ring" and "positive module" are not the literature's names

EGNO and the Tau Ceti file both say ℤ₊-ring; EGNO says ℤ₊-module. Use those names or say once that the new ones mean the same. The supplier contracts also do not list BraidedFusionAndModularData, whose §§1.1–4.2 the *Needs:* line of 4.2 cites.

## Questions for the author

- ModularDataClassificationCertificates §3.3 on main says it owns "formal-codegree integrality". Is that the algebraic integrality of `f_E` that 4.2 proves here? It does not state the result, so I could not compare; if it is the same, that roadmap should cite §4.2 or this one should cite it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 based-ring data, Check | `M₂(ℤ)` with `E_ij* = E_ji`; `ℤ[G]` | `τ(E₁₂E₂₁)=τ(E₁₁)=1`, `τ(E₁₁E₂₂)=0`; unit `E₁₁+E₂₂` | agrees with EGNO Def. 3.1.3, Prop. 3.1.4 | R03 (0.1 itself none) |
| 0.2 categorical comparison | EGNO §3.8, Prop. 4.5.4, Rem. 4.9.2, Prop. 4.9.1 read | §3.8: `τ(b_i b_j)=d_i δ`; Rem. 4.9.2: `[X⊗X*:1]>1` possible | locator and supplier citation off | C02, C03, R03 |
| 1.1 common character | Tau Ceti hypothesis vs README; `M₂(ℤ)` | `∀ j l, 0 < Σ_i repr(b j * b i) l` both sides; for `j=E₁₁, l=E₂₂` sum is 0 | matches; matrix units excluded | N01 |
| 1.2 Fibonacci Check | `x²=1+x` | `FPdim x = 1.618 = 2cos(π/5)`; total `1+2.618 = 3.618 = (5+√5)/2` | true | none |
| 1.2 below-two theorem | Fibonacci, Ising, group ring | `1.618=2cos(π/5)`, `√2=2cos(π/4)`, `1=2cos(π/3)`; `n≥3` as EGNO Cor. 3.3.16 | true | R01 (state it) |
| 1.2 "dimension one = invertible" | Fibonacci `x` | `x(x−1)=x²−x=1`, `FPdim x=1.618` | false for ring units | R02 |
| 1.2 morphisms | EGNO Prop. 3.3.13 (1) vs (2) | image hypothesis only in (2) | hypothesis misplaced | R03 |
| 2.1 regular ray | `ℤ[C₂]` on `ℤ[C₂]` | eigenvector `(1,1)`, eigenvalue `1 = FPdim g` | agrees with Prop. 3.4.4 | C05 |
| 2.2 finiteness | `ℤ[C₂]` | 2 irreducible modules (subgroups up to conjugacy) | agrees with Prop. 3.4.6 | C05, R03 |
| 3.1 faithful gradings | Ising by `C₂`; `ℤ[S₃]` by `S₃`; `ℤ[C₃]⊂ℤ[S₃]` | `4=2·2`; `6=6·1`; `6=2·3` gives `C₂`-grading; `ℤ[C₂]⊂ℤ[S₃]`: `6≠2·2` | agrees with Thm 3.5.2, Prop. 3.5.3 | R03 |
| 3.2 universal grading | Ising; `Rep(S₃)` ring | `σσ*=1+ψ`: `A_ad=⟨1,ψ⟩`, `U=C₂`; `xx*=1+sgn+x`: `A_ad=A`, `U=1` | agrees with Thm 3.6.4 and PivotalSpherical Layer 9 examples | R03 (commutator) |
| 3.3 square classes | Ising; `ℤ[C₃]`; Fibonacci | `1+1+2=4`, `E={1,2}`, `4=2·2`; `3` odd, integral; `3.618∉ℤ` | agrees with Prop. 3.5.7, Cor. 3.5.8 | none |
| 3.3 Check, `M₂(ℤ)` | a character `χ` | `χ(E₁₁)=χ(E₁₂)χ(E₂₁)=χ(E₂₂)`, product 0, sum 1: impossible | true | none |
| 4.1 positive trace | `x=1+i·g` in `ℂ[C₂]` | conjugate-linear: `τ(xx*)=2`; bilinear extension would give `1+i²=0` | convention matters, stated correctly | none |
| 4.2 formal codegrees | `ℤ[S₃]`, 2-dim `E`; Fibonacci | `z_E=2e−r−r²` acts by `3=6/2`; Casimir `6=2·3`; `f=3.618, 1.382`, `Σ1/f=1` | agrees with Ostrik Lemmas 2.3, 2.6 | C03 |
| 4.2 cyclotomic theorem | EGNO Thm 9.3.11 read | over `k`, any fusion category, via pivotalization and centre | supported | none |
| headline probe | below-two theorem on `Module.Basis ι ℤ R` | elaborates; `sorry` only; needs `[DecidableEq ι] [Nonempty ι]` | statable | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | PivotalSpherical §§6.1–6.4 | yes | no | norms, global dimension, pseudo-unitarity, Deligne product; no Grothendieck ring (C02) |
| 0.2 | FiniteTensorAndExactModuleCategories §0.5 | yes | yes | simple-class basis and ring structure on `AbelianK0` |
| 0.2 | FiniteTensorAndExactModuleCategories §§1.1–1.2 | yes | partly | module actions and algebra modules; the Grothendieck module is built here |
| 1.1 | PivotalSpherical §5.1 | yes | yes | primitive matrices, strict dominance of the Perron root |
| 4.2 | PivotalSpherical §§6.8, 11.1–11.5 | yes | yes | pivotalization, induction, centre |
| 4.2 | BraidedFusionAndModularData §§1.1–1.2, 2.1–2.3, 3.1–3.2 | yes | yes | S-data, Verlinde diagonalization, modular centre |
| 4.2 | BraidedFusionAndModularData §§4.1–4.2 | yes (added by this pull request) | partly | Vafa finite order; cyclotomicity of S-entries is built in 4.2 here |

- Downstream use: square-class grading (Summary; FusionArithmeticAndLifting cites §3.3), 6 clauses: fusion ring → Conventions/0.1; FPdim → 1.1 and `Module.Basis.existsUnique_ringHom_nonneg`; weak integrality → 3.3; faithful grading → 3.1; `E ↪ ℚ×/(ℚ×)²` → 3.3; dimensions in `ℤ√n_e` → 3.3.
- Downstream use: cyclotomic character theorem (4.2; FusionArithmeticAndLifting cites §4.2), 6 clauses: fusion category over `k` → Tau Ceti instance arguments; `Gr(C)` → `TauCeti.SplitK0`; irreducible representation and trace → 4.1; pivotalization → PivotalSpherical §6.8; modular centre and idempotents → BraidedFusionAndModularData §§2.2–2.3; root of unity → 4.2 with BraidedFusionAndModularData §4.1.
- Headline theorems read from the Summary: below-two theorem, grading dimension formula, universal grading, square-class grading, finiteness of positive modules, semisimplicity, cyclotomic characters. None is in a Lean file (R01).
- Source locators checked against the text: 11 targets against EGNO (author's final version, lines 2786–3498, 3919–4140, 7060–7085, 14190–14240), 1 against Ostrik arXiv:0810.3242v2 (lines 150–170).
- Library declarations opened at the pin: `Module.Basis.existsUnique_ringHom_nonneg`, `ringHom_apply_pos_of_nonneg`, `spectralRadius_leftMulMatrix` (PerronFrobenius/Character.lean); `TauCeti.FusionRules` (FSymbols/Pre.lean); `frobeniusPerronChar`, `simpleBasis`, `universalGradingGroup` files listed for names.
- Cross-roadmap citations resolved: 7 rows above; FusionArithmeticAndLifting is the only roadmap citing this one.
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. All suppliers are on main.
- Automatic checks: the one failure (no `Suggested.lean`) is real and is R01. Nothing outside the pull request's own folders changes.
- Overlap check: read BraidedFusionAndModularData, ConcreteFusionCategories, TensorMoritaAndCentres, PivotalSpherical, PresentationsOfMonoidalCategories; fusion-rule carrier → PresentationsOfMonoidalCategories/Tau Ceti (C01); categorical universal grading and FP character → Tau Ceti, compared not restated; formal-codegree integrality → asked (ModularDataClassificationCertificates).
- Source independence: 12 passages compared with 2 sources, none shared; largest share EGNO, 11 of 11 target source lines; contents compared with EGNO Chapter 3: Layer 0 ↔ 3.1 (+4.9–4.10), Layer 1 ↔ 3.2–3.3, Layer 2 ↔ 3.4, Layer 3 ↔ 3.5–3.6 with 3.5.7–3.5.8 moved after 3.6, Layer 4 ↔ 3.7 (+9.3, Ostrik); not one to one (two merges, one reorder, added categorical comparisons), order of Layers 0–3 forced by the *Needs:* lines of 1.1, 2.1, 3.1, 3.2; Layer 4 needs only 0.1.
- Research link: the ring-level theory behind Etingof–Nikshych–Ostrik 2005 (cyclotomic characters), Gelaki–Nikshych 2008 (universal grading, nilpotence) and Ostrik 2009 (formal codegrees); rests on the README's references, EGNO Theorem 9.3.11 and Ostrik §2 as read.

## Not verifiable

- Gelaki–Nikshych 2008 and Etingof–Nikshych–Ostrik 2005 are listed in the References but cited at no target; not opened.
- Whether a nonsemisimple Grothendieck ring satisfies any weak-based-ring law: no source read states it.

## Source issues

- **Misprint** in EGNO at §3.5, the paragraph before Theorem 3.5.2, printed page 58: the source says the regular element is that of "Definition 3.3.11"; it should be Proposition 3.3.11 (or Definition 3.3.12); affects nothing.

## For the human reviewers

- Licence/scope: every target's source line is to one textbook (EGNO, read from an author's page carrying the AMS notice); the three research papers in the References are cited at no target.
- Arrangement: Layers 0–4 run in the order of EGNO §§3.1–3.7 with two merges and one reorder; I judged it independent because the *Needs:* lines force Layers 0–3; Layer 4's place is not forced.
- The README's Scope section carries a contribution line naming AI drafting aids (line 126).
