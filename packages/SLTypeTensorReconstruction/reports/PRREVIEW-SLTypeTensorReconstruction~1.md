# Review of SLTypeTensorReconstruction (pull request #6789 at 04c6b6f)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of ownership rather than of truth: the cyclic associator twist of §2.3 is planned again although the pinned Tau Ceti already has the cocycle-twisted graded category with its gauge equivalences (and SUTypeUnitaryReconstruction §2.1 and TemperleyLieb §8.3 state the same twist), and the normalized antisymmetrizers `E_r` that pin the determinant arrows in §2.1 are defined neither here nor in the supplier sections cited for them. The parameter conventions, the corrected determinant scalar, the classification statement and the braiding criterion were recomputed and agree with Neshveyev–Yamashita and Pinzari–Roberts. There are five small corrections and three format notes, none blocking. The Kazhdan–Wenzl paper itself could not be read, which is left to the human reviewers.

## R01 (P2) — The cocycle-twisted category and its gauge equivalence in §2.3 are already in the pinned Tau Ceti, and the same cyclic twist is stated in SUTypeUnitaryReconstruction §2.1 and TemperleyLieb §8.3, none of which §2.3 cites

An implementer of §2.3 (lines 188–198) is asked to prove "normalized cocycle, pentagon and unit equations", to construct "the twisted category" and to prove "the cochain gauge equivalence" as targets of this roadmap, citing only CohomologyOfGroups §6.1 and "Mathlib finite cyclic groups and monoidal coherence". The pinned Tau Ceti has all three for an arbitrary additive monoid `I` and `R`-linear monoidal category: `TauCeti.GradedObject.TwistingCocycle` (a normalized 3-cocycle with values in `Rˣ`), `TauCeti.TwistedGradedObject` with `TauCeti.TwistedGradedObject.instMonoidalCategory` (pentagon from the cocycle identity, triangle from normalization) in `TauCeti/CategoryTheory/GradedObject/Twisted/Basic.lean`, and the `Gauge` structure with its monoidal `equivalence` and `nonempty_gauge_iff_isMulCoboundary₃` in `TauCeti/CategoryTheory/GradedObject/Twisted/Equivalence.lean`. Beside the library, SUTypeUnitaryReconstruction §2.1 (this roadmap's own supplier in §§4.1–4.2) defines the identical `φ_ζ(a,b,c)=ζ^(carry_d(a,b)c)` with representative independence, pentagon, unit laws and the extension to sums and subobjects; TemperleyLieb §8.3 on main owns the `ℤ/2` case as a twist by a monoidal involution and proves `TL(R,−δ) ≌ TL(R,δ)^z`, which is the `N=2`, `ζ=−1` instance; PivotalSpherical §8.1 owns `Vec^ω_G` and the equivalence for cohomologous cocycles. So the object has four homes and §2.3 names none.

The smallest change: in §2.3 keep only what is this roadmap's own, namely that `φ_ζ` is a `TwistingCocycle` on `ℤ/N` (independence of lifts, the cocycle identity), the presentation of the model as a `ℤ/N`-graded object by central degree so that the library's twisted category applies, rigidity of the twist, and the change of `δ` under twisting. Cite the Tau Ceti declarations for the monoidal structure and the gauge equivalence, SUTypeUnitaryReconstruction §2.1 for the cocycle laws it already states (or say in one clause that §2.1 is the dagger case of this construction), and TemperleyLieb §8.3 as the `N=2` comparison. Add them to the *Needs* line.

## R02 (P2) — The "native normalized height-r antisymmetrizers" and `E_N` of §2.1 are defined nowhere: the cited TypeAHeckeAlgebras sections do not state them

§2.1 (lines 158–160) identifies "the native normalized height-r antisymmetrizers with the exterior-channel projectors" and fixes the determinant arrows by `νπ=η(E_N)`; every later scalar (`δ`, `λ`, the kernel relation at height `N+1`) depends on this element and its normalization. Its *Needs* line cites TypeAHeckeAlgebras §§1.2–1.3 and 2.4 for it. I read those sections on main: §1.2 names only the row symmetrizer `x_λ`, the library's `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum` at the eigenvalue `q`; §1.3 is branching; §2.4 is the finite-colour trace. The word "antisymmetrizer" does not occur in that README, and `E_N` is not defined in this one. GenericQuantumGroupTensorCategories §0.3 also uses "the height-(N+1) antisymmetrizer" without a formula. A reader cannot tell which element, or which of the two normalizations (the idempotent or the unnormalized sum, which differ by the factor `Σ_w q^(−2ℓ(w))`), is meant.

The smallest change: define it in §2.1. In the native convention the element is `A_r = Σ_(w∈S_r) (−q⁻¹)^(ℓ(w)) T_w`, which is `parabolicEigenSum` at the eigenvalue `−q⁻¹` (`TauCeti/Algebra/TypeAHeckeAlgebra/Symmetrizer/Basic.lean`), and `E_r = A_r / Σ_(w∈S_r) q^(−2ℓ(w))`. Check: for `r=2`, `E_2 = (1 − q⁻¹T)/(1 + q⁻²)` is `1` where `T=−q⁻¹` and `0` where `T=q`, so it is the `p` of the conventions; the denominator is `[r]!` at `κ⁻¹`, nonzero by §1.4. Cite the Tau Ceti declaration in the *Needs* line in place of §§1.2–1.3 for this purpose.

## C01 — Both declarations of `Suggested.lean` are identities on free scalars and ask an implementer for nothing

`normalized_determinant_phase` quantifies over bare `N : ℕ` and `q δ : ℂ` and closes with one call, `simp [div_pow, hδ, ← pow_mul, mul_comm, hq]` (elaborated on a copy); `inverse_generator_quadratic` is the two-line computation `T⁻¹ = T − (q − q⁻¹)` in an arbitrary ring. Neither mentions an object the roadmap defines. If they are kept as checks of the convention adapter, say so in their docstrings; the statement they stand for is the relation for `h_i = qT_i⁻¹` in `TauCeti.TypeAHeckeAlgebra ℂ q n`, which can be stated on that carrier.

## C02 — The module docstring does not say which headline theorems are not statable at the pins, nor what each lacks

The docstring says the constructions "are required there" (in the README) but names no headline. The headlines are the surjection `H_n(q) → End(X^n)` with its kernel (§1.3), the exclusion of nontrivial roots of unity (§1.4), the equivalence with `Rep(SL_q(N))^ζ` and the classification by `(κ,δ)` (§§3.1–3.2), and the braiding criterion `ζ²=1` (§3.3). For each, name the missing carrier (for §§3.1–3.3, the type-A generic module category of GenericQuantumGroupTensorCategories §0.1 as a category graded by central degree).

## C03 — The Kazhdan–Wenzl results that §§1.2–1.4, 2.4 and 3.1–3.2 rest on are cited without theorem numbers

§1.3 cites "[KW]'s commutant theorem", §3.2 "the original [KW] classification", and §§1.2, 1.4, 2.4, 3.1 give no locator. The numbers are recoverable from the texts the README already cites: Jordans, Theorem 5.10 and its proof (p. 18), attributes the trace value, the description of the kernel, surjectivity onto `End(X^n)` and the exclusion of nontrivial roots of unity to [KW] Theorem 4.1, with the special trace values in [KW] Proposition 3.1; Pinzari–Roberts §8 (p. 21) gives [KW] Proposition 3.1 and the corollary to Lemma 4.7 for the choice of Hecke representation; Neshveyev–Yamashita, footnote 1 (p. 1), and Pinzari–Roberts §8 (p. 20) locate the erroneous scalar at [KW] Proposition 5.1 and p. 135. Putting these at the claims, and "§8, Lemma 8.1, p. 21" for "final-section Lemma 8.1", would let a reader find each statement.

## C04 — §3.2 lists "Mathlib based semiring isomorphisms", which Mathlib does not have

A search of the pinned Mathlib for based rings or fusion rings finds nothing. The pinned Tau Ceti has the object for a semisimple category: `TauCeti.SplitK0.simpleBasis` and `TauCeti.fusionCoeff` in `TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`, with the duality in `TauCeti/CategoryTheory/Semisimple/Rigid.lean`. Cite those for `K₀⁺(C)` in the conventions and in §§0.1 and 3.2, and add §0.1, which constructs the `SL_N` based semiring that §3.2 uses, to the *Needs* line of §3.2.

## C05 — "For ζ≠±1 the compact realization can be unbraided" in §4.2 says less than §3.3 proves

By §3.3 the twisted model has a braiding exactly when `ζ²=1`, so for `ζ≠±1` the realized category has no braiding at all; "can be" reads as if some realizations were braided. "For ζ≠±1 the realized category admits no braiding (§3.3)" is the statement.

## N01 — TeX-only exponents outside code spans

`q^{N(N−1)}` in the conventions (line 44) and §2.2 (line 176), and `ζ^{carry_N(a,b)c}` in §2.3 (line 188), use brace exponents in running text; write them as `q^(N(N−1))` and `ζ^(carry_N(a,b)·c)` in code spans.

## N02 — Process text in the README

The last line of the README ("Prepared aided by …", line 348) and "the new complex type-A determinant model" (line 48) describe how and when the text was written; a reader a year on needs neither. "Jordans determinant scalar" (line 45) wants "Jordans's".

## N03 — Names and references that do not meet

The two Lean names do not occur in the README, so a prose statement cannot be matched to its formal one; EGNO §8.27.5 is in the reference list but cited nowhere in the text (it is the place that poses this classification, p. 266, and would sit naturally in the summary).

## Questions for the author

- Is the Hecke extraction theorem of §§1.2–1.3 (existence of `q` and a surjective algebra map `TauCeti.TypeAHeckeAlgebra ℂ q n → End(X^n)`) statable at the pins? The Hecke carrier, `TauCeti.fusionCoeff` and `TauCeti.tensorMultiplicity` exist; what stopped me is that I did not write the `SL_N` marking against `TauCeti.tensorMultiplicity`, whose weights live on a Lie-algebra carrier, so I cannot say whether the hypothesis can be written without a new definition.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `g=qT`, `h=qT⁻¹` | eigenvalues on `p=0`, `p=1` | `g`: `κ`, `−1`, so `g²=(κ−1)g+κ`; `h=κg⁻¹`: `1`, `−κ`, so `h²=(1−κ)h+κ`; PR line 259 has `g²=(1−q)g+q`, `q=μ²` | agree | none |
| Conventions: `δ` from the h-word | `N=2`, `c=(π⊗1)(1⊗ν)`, `cc'=γ` | h-word: `c(1−2(κ+1)+(κ+1)²γ)=−c(1+κ)=q`; g-word: `−cκ(κ+1)=q³` | `δ=q^(N−1)`, `τ_J=q^(N+1)` | none |
| 0.2 degree support, unit summand | `N=2`, classical | `c=−1/2`, `γ=1/4`, `κ=1`, `δ=1` | consistent | none |
| 1.1 two idempotents, `γ≠0` | rank-one idempotents in `M₂`; exterior-cube block | `γ₁=γ₂=tr(f₁f₂)`; block where `p₁=p₂=1`: `1−γ` both sides; J Lemma 5.2 (line 836) cites [KW] Prop. 4.2 | agree | none |
| 1.2 `γ=κ/(1+κ)²`, `T↦q⁻¹(κ−(κ+1)p)` | `γ=1/4`; `γ=1` | roots reciprocal; `γ=1/4` gives `κ=1` double; `γ=1` gives `κ` a primitive cube root (excluded by 1.4); `T` eigenvalues `q`, `−q⁻¹` | agree | none |
| 1.3 left inverses, kernels, surjectivity | PR line 830; J Thm 5.10 | statistics parameter `(1−q)/(1−q^(±d))`, plus sign preferred; `tr(g₁)=q^d/[d]_q` | supported by [J], [PR]; [KW] unread | C03 |
| 1.4 no nontrivial root of unity | `κ=1`; `κ` infinite order | `κ=1`: `q=±1`, normalized to `1`; else `q` of infinite order | agree with J line 951 | none |
| 2.1 antisymmetrizers, `νπ=η(E_N)` | `r=2` | `(1−q⁻¹T)/(1+q⁻²)`: `1` at `T=−q⁻¹`, `0` at `T=q` | object undefined in text | R02 |
| 2.2 `δ^N=λ=q^(N(N−1))`, `w^N=1` | `N=2,q=2`; `N=3,q=2`; `q=1` | `λ=4`, `δ=±2`; `δ=4`, `δ³=64=κ³`; `λ=1`; PR Lemma 8.1 `λ=μ^(d(d−1))` | agree | none |
| 2.3 `φ_ζ`, `carry_N` | `a,b∈[0,N)`; lifts `a+N` | carry `1` iff `a+b≥N`; shift of `a` by `N` leaves carry unchanged; `ζ^N=1` kills lifts of `c`; NY line 538 | cocycle agrees; ownership | R01 |
| 2.4 mixed Homs by padding | `m≢n mod N` | Hom zero by 0.2; SU §2.2 states the dagger analogue | consistent | none |
| 3.1 equivalence with `Rep(SL_q(N))^ζ` | NY intro lines 24–29 | `q_C=q²`, `τ_C=ζ⁻¹q^(n−1)` against `κ=q²`, `δ=wq^(N−1)`, `ζ=w⁻¹` | agree | none |
| 3.2 classification, `κ^(N(N−1)/2)=δ^N`, inversion | `(κ,δ)→(κ⁻¹,δ⁻¹)` | `κ^(N(N−1)/2)=q^(N(N−1))=δ^N`; relation stable under inversion | agree with NY line 26 | C04 |
| 3.3 braiding iff `ζ²=1` | generic `q`; `κ=1`; `N` even, `ζ=−1` | `(q²,q^(N−1))` vs `(q²,ζ⁻²q^(N−1))`: equal iff `ζ²=1`; inverted pair needs `κ=1`, again `ζ²=1`; `(−q)^(N−1)=−q^(N−1)` | agree with NY Remark 4.4 | none |
| 4.1 adapters, `τ_J=q^(N+1)`, `δ=q^(N−1)` | J line 1139; PR line 809 | `μ^(d+1)` and `μ^(d−1)` | agree | none |
| 4.2 unitary specialization, `Θ(τ)=∏τ_i^(−i)` | `N=3`, `τ₁=ζ⁻¹`, `τ₂=1` | `Θ=ζ`, so every `ζ` is realized; primitive cube root: `ζ²≠1`, no braiding | agree with NY Prop. 4.1 | C05 |
| 4.3 marking change `X↔X*` | parameters | sends `(κ,δ)` to `(κ⁻¹,δ⁻¹)`, the identification of NY line 26 | consistent | none |
| Lean `inverse_generator_quadratic` | `T⁻¹=T−(q−q⁻¹)` | `h²=q²−(q²−1)h` | true; free variables | C01 |
| Lean `normalized_determinant_phase` | `N=0`, `N=1`, general | `1=1`; `δ/1=1`; `δ^N/q^((N−1)N)=1` | true; one `simp` | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | SchurWeyl §8.1 | yes, main (RepresentationTheory/SchurWeyl) | yes | classical simultaneous decomposition |
| 0.1 | QuantumGroupsAtRootsOfUnity §§1.8, 3.3 | yes, main | yes | `q=1` comparison; tensor multiplicities |
| 0.1 | GenericQuantumGroupTensorCategories §§0.2–0.3 | yes; §0.3 at this head | yes | §0.3 added by this pull request |
| 1.2 | TypeAHeckeAlgebras §1.1 | yes, main | yes | carrier, `lift`, convention `T²=(q−q⁻¹)T+1` |
| 1.3 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | commutant, nondegenerate pairings |
| 1.3 | TypeAHeckeAlgebras §§1.2–1.3, 2.1–2.2, 2.4 | yes, main | yes | semisimplicity, branching, Ocneanu trace, radicals, `z=q^N/[N]` |
| 1.4 | TypeAHeckeAlgebras §§1.2–1.4, 2.2 | yes, main | yes | criterion `∏[r]_Q≠0`, root-of-unity quotient |
| 2.1 | GenericQuantumGroupTensorCategories §0.3 | yes, this head | yes | determinant arrows, dual bases |
| 2.1 | TypeAHeckeAlgebras §§1.2–1.3, 2.4 | yes, main | no | antisymmetrizers not stated there (R02) |
| 2.3 | CohomologyOfGroups §6.1 | yes, main | partly | normalized cochains only; twisted category is Tau Ceti's (R01) |
| 3.1 | GenericQuantumGroupTensorCategories §§0.1–0.3 | yes | yes | generic model, highest weights, type-A model |
| 3.3 | GenericQuantumGroupTensorCategories §§1.1, 2.2 | yes, main | yes | locally finite R action; coquasitriangular form |
| 4.1 | SUTypeUnitaryReconstruction §§0.2, 2.1 | yes, open new roadmap | yes | `τ_J=ωμ^(d+1)`, `h`/`g` comparison |
| 4.2 | SUTypeUnitaryReconstruction §§2.1–2.2, 3.1, 4.1 | yes, open new roadmap | yes | classification, braiding, realizations with `ζ=∏t_i^(−i)` |

- Source locators checked against the text: 11 (NY introduction, §4.2, Proposition 4.1, Remark 4.4; PR §3 relation, §8 definition of the twist, Lemma 8.1; J Lemma 5.2, Theorem 5.10, Definition 7.1; EGNO §8.27.5, p. 266).
- Library declarations opened at the pin: `TauCeti.TwistedGradedObject`, `TauCeti.GradedObject.TwistingCocycle`, `Gauge` (GradedObject/Twisted), `TauCeti.fusionCoeff`, `TauCeti.SplitK0.simpleBasis`, `TauCeti.TypeAHeckeAlgebra.parabolicEigenSum`, `TauCeti.tensorMultiplicity`.
- Cross-roadmap citations resolved: 14 rows above, 6 roadmaps; the ownership sentences naming TypeAFusionReconstruction and FiniteTypeAVOARealization resolve to open new roadmaps.
- Dependency check: `depcheck: 40 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the two folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; both elaborated types compared with §§1.2 and 2.2, no binder lost; one-tactic probe run on a copy.
- Automatic checks: the only failure is the TeX exponents (N01).
- Overlap check: read SUTypeUnitaryReconstruction, TypeAFusionReconstruction, G2TensorCategoryReconstruction, GenericQuantumGroupTensorCategories, HopfBraidingAndDoubles, FusionExtensionsAndBrauerPicard (and TemperleyLieb §8.3, PivotalSpherical §8.1, BasedRingsAndFusionGradings scope); shared: the cyclic associator twist, owner the pinned Tau Ceti with SUTypeUnitaryReconstruction §2.1 and TemperleyLieb §8.3 (R01); the C*-classification, owner SUTypeUnitaryReconstruction; the finite Verlinde case, owner TypeAFusionReconstruction.
- Downstream use: classification of §3.2 (from the summary), 7 clauses: hypotheses on C → Conventions; marking → §0.1 and Tau Ceti `SplitK0.simpleBasis`; `κ`, `q` → §§1.1–1.2, 1.4; `δ`, `ζ` → §2.2; model → GenericQuantumGroupTensorCategories §§0.1–0.3 and QuantumGroupsAtRootsOfUnity §1.8; twisted model → §2.3 (R01); equivalence and inversion → §§3.1–3.2, 4.3. Not in Lean; not statable for want of the model category (C02).
- Downstream use: braiding criterion of §3.3, 3 clauses: twisted model → §2.3; R action → GenericQuantumGroupTensorCategories §§1.1, 2.2; parameter distinction → §3.2.

Source independence: 11 passages compared with 4 sources, none shared; largest share PR, 5 of 13 locators; contents compared with PR (sections 1–8): independent; the contents of [KW] could not be read.

Research link: the targets are the Kazhdan–Wenzl classification (1993) with the scalar corrected by Pinzari–Roberts (2011, §8), in the form Neshveyev–Yamashita (2013) restate and realize by compact quantum groups; Jordans (2014) is its C*-case; EGNO §8.27.5 poses the question. Rests on NY, PR, J and EGNO as read.

## Not verifiable

- [KW] Kazhdan–Wenzl, Adv. Soviet Math. 16 (2): the publisher's page refused the request and no open copy was found; Proposition 4.2 and the theorems of C03 are checked only through Jordans §5, Pinzari–Roberts §8 and Neshveyev–Yamashita's introduction.
- Ownership against open pull requests was checked through the roadmap search at their heads; the files of SUTypeUnitaryReconstruction, TypeAFusionReconstruction and G2TensorCategoryReconstruction were read that way, not from checkouts.

## Source issues

- **Error** in KW at Proposition 5.1 and p. 135 (as reported by PR §8, p. 20, and NY footnote 1; KW itself not read): the source says the twist of an sl(d)-category is a d-th root of unity; it should be that its d-th power is `μ^(d(d−1))`, `μ² = q`; affects a stated result; corrected in print at PR Lemma 8.1, p. 21.
- **Misprint** in PR at §8, first paragraph, p. 20: the source says the Hecke generator built from the idempotent `a` is `qa − (I − a)`, with eigenvalues `q` and `−1`; it should be `(I − a) − qa`, matching the relation `g² = (1 − q)g + q` of its §3; affects nothing.

## For the human reviewers

- Not tested: the primary source of the main theorem, [KW], could not be read; §§1.1–1.4 and 3.1–3.2 are supported only through the restatements in NY (introduction), PR (§8) and Jordans (§5), which the README says itself.
- Scope: the classification as stated differs from the printed [KW] statement by the corrected scalar (NY footnote 1, PR §8); the README follows the correction.
- Licence: `TauCetiRoadmap/SLTypeTensorReconstruction/README.md` line 348 and the description state that the text was prepared with two AI systems.
