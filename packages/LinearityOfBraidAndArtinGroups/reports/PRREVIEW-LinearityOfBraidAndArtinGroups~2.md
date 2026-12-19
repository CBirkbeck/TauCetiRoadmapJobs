# Review of LinearityOfBraidAndArtinGroups (pull request #7219 at 28427ac)
**Verdict:** accepted

**Summary.** Accepted: no finding. The previous finding is repaired: `Suggested.lean` now defines Krammer's matrices and states both that they give a representation and that this representation is faithful, and the matrices as written in Lean satisfy the braid relations for `n ≤ 6`. Every statement, Check and proof route was recomputed and agrees with its source and with the others. There are two small corrections and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The first facts of 2.1 are RootSystems §1.5 in integral coordinates, and 2.1 does not cite it

In 2.1 (lines 153 and 157) the README proves that every root is positive or negative and that `s i` sends every positive root other than `α i` to a positive root. RootSystems §1.5 on main states exactly these two facts for the real geometric representation, and RootSystems §1.4, which 2.1 already cites, carries them to the integer lattice. The needs line of 2.1 (line 182) lists RootSystems §§1.1, 1.2 and 1.4 only, so an implementer would prove the dichotomy a second time from the sign criterion.

Add RootSystems §1.5 to the needs line of 2.1 and to the RootSystems entry of the supplier contracts, and say in the first bullet that the dichotomy and the permutation of the positive roots are taken from there.

## C02 — `metadata.toml` does not mark the roadmap as core

The file holds the single line `topic = "math.GR"`. The roadmap is group theory and representation theory, which is a core area, and the group-theory roadmaps on main (AmenableGroups, AutomorphismsOfFreeGroups, ChevalleyGroups and others) carry `core = true` after the topic. Without the key, workers that choose core roadmaps pass this one over. Add the line `core = true`.

## N01 — The needs line of 5.1 omits §4.1

The first bullet of 5.1 (lines 573–577) uses `x • C 1 ⊆ C (L x)` for an arbitrary positive braid `x`, which is the first conclusion of §4.1; §4.4 states the inclusion for the generators only. The needs line (line 604) lists §§1.2, 2.3, 4.3, 4.4. Adding §4.1 changes no order, since §4.4 already needs it.

## Previous findings

- R01 (the faithfulness headline stated only as an existence statement): repaired. `krammerMatrix`, `exists_hom_eq_krammerMatrix` and `injective_of_eq_krammerMatrix` are in `Suggested.lean` (lines 60–118), 2.3 and 4.4 of the README name them, and the module docstring says why the general simply laced statement is not stated.
- C01 (two Layer 1 declarations that ask for nothing): repaired. Both are gone; the Mathlib contract names `Units.map_injective` and `Matrix.map_injective`; the docstring of `hasPositiveEvaluation_real` says it is the instance used in 5.2 and 5.3.
- C02 (strand inclusion and GarsideTheory §6.1): repaired. 3.3 now proves that the included element is not `1` through the strand-inclusion statement of 2.3: "its image under `LK_n(1 / 2, 3)` over `ℚ` preserves the span of the `x_(i,j)` with `j ≤ 5`".
- C03 (Burau and the Alexander polynomial): repaired; the scope paragraph names GeometricTopology §4.4.
- C04 (Garside normal form headline not named in the docstring): repaired (docstring, lines 26–29).
- N01 (names): repaired. The representation is written `LK_M`, `LK_n`, and all twelve Lean names appear at their targets.
- N02 (references): repaired. 5.3 gives Krammer, Theorem 4.6, and Bigelow 2001, Theorem 1.1; the Bigelow 2001 entry has its arXiv id; the unused survey entry is gone.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Homomorphisms between general linear groups | `ℤ → ZMod 2` on `GL (Fin 1)`; block sum of two `GL (Fin 1)` | `-1 ↦ 1`; image is the invertible diagonal `2 × 2` matrices | holds | none |
| 1.2 Positive evaluations | `(ℚ, 1/2, 2)`, `(ℚ, 1/2, 4)`, `(ℝ, 1/2, liouvilleNumber 3)`, finite `R`, zero ring | `ev 2 = 2 ≠ 0`; `ev (t² − 2t + q) = 1/2`; `t^k = 1` gives `0 = 1`; zero ring has no map to `ℝ` | holds | none |
| 2.1 Positive roots | A₁–A₅, D₄, D₅, D₆, E₆; `M 0 1 = 4` | `#Φ⁺` = 1, 3, 6, 10, 15, 12, 20, 30, 36; pairings of distinct positive roots in `{−1, 0, 1}`; Gram entry at 4 is `0`, orbit of 4 vectors | holds | C01 |
| 2.1 inversion sets, type A | `S₃`, `S₄`, `S₅`, all `w` | `#Φ_w = ℓ w`; `Φ_(s_i) = {α_i}`; `Φ_u ⊆ Φ_v` iff `u ≤ v` for all pairs; `Φ_(s₁s₂) = {α₁, α₁+α₂}` | holds | none |
| 2.2 The representation | every choice of `j` in A₁–A₅, D₄, D₅, D₆, E₆ | `T` independent of `j`; all braid relations of `φ` and of `ψ` hold; A₂ columns of `ψ 1` as printed; D₄: `T c β = q²(q−1)²` | holds | none |
| 2.3 Krammer's formulas | `n = 2…6`, every `k`, `(i, j)` | `ψ` in the basis `q^(−j) e` equals the README's seven formulas, which are Krammer's §3; the four `T` formulas hold; `n = 3` columns as printed; `det σ₁ = −tq³` | holds | none |
| 2.3 `Δ_n` and strand inclusion | `n = 2…6`; `n → n+1` for `n ≤ 5` | `Δ x_(n+1−j,n+1−i) = tq^(i+j−1) x_(i,j)`; `Δ² = t²q^(2n)`; block restricted to `j ≤ n` equals the matrices for `n`, zero below | holds | none |
| `krammerMatrix` (Lean) | the Lean `if`-chain transcribed literally, `n = 2…6`; one entry by `decide` in Lean | braid and commutation relations hold; equals README formulas; entry `((0,1),(0,2))` of `σ₁` at `q=2, t=5` is `10 = tq(q−1)` | matches 2.3 | none |
| 3.1 Invariant vectors and strand inclusion | `n = 2`; last-row argument; `t = 1` | `(1,1)ᵀ` and `(1,t)` fixed, `det = −t`; `t^(n+1)·r = 0` forces `r = 0`; at `t = 1` kernel is `ker permHom` | holds | none |
| 3.2 Faithfulness on at most three strands | `t = −1` quotient; conjugation by `P`, `D` | `S₀ = [[2,−1],[1,0]]`, `S₁ = [[1,−1],[0,1]]`, `a = [[1,−2],[1,−1]]`, `b = [[2,−3],[1,−1]]`, `a² = b³ = −I`; images `−S` and `R⁻¹`; `det Δ₃^(2k) = t^(6k)` | holds | none |
| 3.3 The kernel on five or more strands | Tau Ceti's Burau block over `ℤ[t, t⁻¹]` on 5, 6, 7 strands; Krammer's matrices at `q = 1/2`, `t = 3` | matrices of `u`, `v` commute, neither is `I`; `b₅ ↦ I` on 5, 6, 7 strands; `LK_5(b₅) ≠ I` (100 entries differ); `LK_6` block equals `LK_5(b₅)`; letters 10, 16, 21, 40, 122, 118; six-strand word 44 letters `↦ I` | holds | none |
| 4.1 Krammer's criterion | one generator; trivial `ρ`; one-point `U` | `σ • C₁ = {1} ⊆ C_s`, `σ • C_s ⊆ C_s`; both negative Checks satisfy the remaining hypotheses with `ρ` not injective | holds | none |
| 4.2 The action on sets of positive roots | coefficient of `φ₀ i v` at each `γ` by the four cases; all subsets in A₂, A₃, A₄ | zero set equals `σ i ∗ A` case by case; `∗` satisfies the braid relations on 8, 64, 1024 subsets; monotone; `σ₁ ∗ {α₂} = {α₁, α₁+α₂}` | holds | none |
| 4.3 Closed sets and their greatest elements | A₂ (7 closed), A₃ (40), A₄ (357) | stable under `σ i ∗`; `C (σ i ∗ A) = L (σ i κ (C A))` for every closed `A`, every `i`; `C Φ_w = w`; A₂ values of `C` as printed; A₃: `σ₂ ∗ A = {(2,3),(1,4)}` closed, not an inversion set | holds | none |
| 4.4 The faithfulness theorem | one generator; `(ℚ, 1/2, 4)` | `C 1 = ℝ>0`, `C s = {0}`; `tq² = 1` and `ev 4 = 4 ≠ 0`, so no positive evaluation and no claim | holds | none |
| 5.1 Exponents of `t` and the Garside normal form | 195 random words with inverses in `B₂…B₅`; `σ₁⁻¹` in `B₃` by hand | `(tmin, tmax) = (inf, sup)` in all 195; `σ₁`: (0,1); `σ₁⁻¹`: (−1,0), only entry with `t` is `t⁻¹q⁻²`; `σ₁σ₂⁻¹`: (−1,1); `Δ₃`: (1,1) | holds | N01 |
| 5.2 Linearity of the Artin groups of spherical type | `B` empty; B₂ → A₃; every listed type | `d` = n(n+1)/2, n(n−1), 36, 63, 120, n(2n−1), 36, 30, 120, m(m−1)/2 equal the root counts of the targets of GarsideTheory §6.4; B₂: `0 ↦ {0, 2}`, `1 ↦ {1}` | holds | none |
| 5.3 The braid groups are linear | `n ≤ 1`, 2, 3, 5 | `d` = 0, 1, 3, 10; `σ₁ ↦ t/4`; `Δ₃² ↦ t²q⁶ = t²/64` | holds | none |
| headline: the representation (Lean) | `exists_hom_eq_krammerMatrix` against 2.3 | units `q`, `t`, any commutative ring, zero ring and `n ≤ 1` included (empty index, trivial group) | matches | none |
| headline: faithfulness (Lean) | `injective_of_eq_krammerMatrix` against 4.4 | hypothesis fixes `ρ` on generators; `n = 2`: `tq²` of infinite order under a positive evaluation | matches | none |
| headline: Burau (Lean) | `burau_injective_of_le_three`, `not_injective_burau` | `t = T 1` over `ℤ[t, t⁻¹]`, `n ≤ 3`; every ring and unit for `n ≥ 5`, zero ring included (`GL` trivial, `B_n` not) | match 3.2, 3.3 | none |
| headline: linearity (Lean) | the four existence statements against 5.2, 5.3 | `[Finite M.Group]` is spherical type and forces `B` finite; rank `n(n−1)/2` is the number of pairs `i < j` | match | none |
| headline: Garside normal form | Lean | absent, named in the docstring; `inf`, `sup` have no declaration at the pins | as documented | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | GarsideTheory §5.1 | this pull request | yes: `κ`, `lg`, weak order through `κ u ≤_L κ v` | verified |
| 2.1 | RootSystems §1.1 | main | yes: roots as the orbit of the simple roots | verified |
| 2.1 | RootSystems §1.2 | main | yes: `geometric_sign_criterion` | verified |
| 2.1 | RootSystems §1.4 | main | yes: `integral_geometric_realization` | verified; §1.5 also used, C01 |
| 2.2 | GarsideTheory §5.1 | this pull request | yes: universal property of `A⁺(M)` | verified |
| 2.3 | GarsideTheory §6.3 | this pull request | yes: `Δ_n` | verified |
| 3.2 | GarsideTheory §6.3 | this pull request | yes: centre generated by `Δ_n²` for `n ≥ 3` | verified |
| 3.2 | NoncongruenceModularForms §0.3 | main | yes: injectivity of `ℤ/2 ∗ ℤ/3 → PSL(2, ℤ)` on `S̄`, `R̄` | verified; order-3 generator used up to inversion, as the README says |
| 4.1 | GarsideTheory §5.1 | this pull request | yes: `A⁺(M)`, `κ`, `lg` | verified |
| 4.1 | GarsideTheory §5.2 | this pull request | yes: cancellation | verified |
| 4.1 | GarsideTheory §5.3 | this pull request | yes: `L`, `L (x * y) = L (x * κ (L y))`, `L x = 1` iff `x = 1`, no finiteness assumed | verified |
| 4.1 | GarsideTheory §6.1 | this pull request | yes: `A(M)` is the group of fractions | verified |
| 4.2 | GarsideTheory §5.1 | this pull request | yes: universal property | verified |
| 4.3 | GarsideTheory §5.3 | this pull request | yes: greatest element of a finite lower set with the rank two condition | verified |
| 4.4 | GarsideTheory §6.1 | this pull request | yes | verified |
| 5.1 | GarsideTheory §3.2 | this pull request | yes: `inf`, `sup`, `inf (g⁻¹) = − sup g`, right normal form with the same `p`, `r` | verified |
| 5.1 | GarsideTheory §5.1 | this pull request | yes: `rev` | verified |
| 5.1 | GarsideTheory §6.3 | this pull request | yes: Garside structure of `TauCeti.BraidGroup n` | verified |
| 5.2 | GarsideTheory §6.4 | this pull request | yes: `exists_injective_artinGroup_simplyLaced`, reducible types included | verified |

- Source locators checked against the text: 31 (paris02 15, krammer02 9, bigelow99 2, Cohen–Wales 2, Bigelow 2001 1, Birman–Brendle 1, Geneste–Hée–Paris 1); all hold. paris02 §3 assumes small type with no triangle, which spherical simply laced type satisfies.
- Library declarations opened at the pins: 31, among them `TauCeti.KnotTheory.burau`, `burauMatrix` and its four block entries, `burau_mulVec_one`, `vecMul_burau_geom`, `submatrix_burau_strandIncl`, `col_burau_strandIncl_last`, `det_burau` (`TauCeti/KnotTheory/Burau/Basic.lean`), `TauCeti.BraidGroup.strandIncl`, `pureSubgroup`, `permHom`, `CoxeterMatrix.integralGramMatrix`, `Matrix.GeneralLinearGroup.map`, `Units.map_injective`, `Matrix.map_injective`, `transcendental_liouvilleNumber`. No Lawrence–Krammer or Burau-kernel statement exists at either pin.
- Cross-roadmap citations resolved: 19 on needs lines, plus GeometricTopology §§4.4 and 4.5.1 in the scope paragraph.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else. `#check @name` on the declarations: types match the README, no binder lost.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`) on all ten sorried theorems: none closes.
- Downstream use: the braid groups are linear (5.3), 5 clauses: `TauCeti.BraidGroup n` → Tau Ceti; `GL (Fin d) ℝ` → Mathlib; the homomorphism → 2.3 `exists_hom_eq_krammerMatrix`; injectivity → 4.4 with 1.2 and Mathlib `transcendental_liouvilleNumber`; reindexing → 1.1.
- Downstream use: Artin groups of spherical type are linear (5.2), 6 clauses: `M`, `Finite M.Group` → Mathlib; `TauCeti.ArtinGroup M` → Tau Ceti; embedding into a simply laced type → GarsideTheory §6.4; representation → 2.2; injectivity → 4.4 with 1.2; reindexing and base change → 1.1. Downstream use: Burau is not injective for `n ≥ 5` (3.3), 4 clauses: `burau` → Tau Ceti; kernel element → 3.3; element `≠ 1` after inclusion → 2.3; kernel preserved → 3.1.

Overlap check: read RightAngledArtinGroups, SoergelBimodules, GeometricTopology, SurfaceBundlesAndMappingClassGroupsOfSpheres and RootSystems. The Burau representation is a Tau Ceti declaration whose link invariants GeometricTopology §§4.4 and 4.5.1 own; this roadmap owns only its kernel. The sign dichotomy of roots is owned by RootSystems §1.5 (C01). SoergelBimodules §5.2 concerns the categorical braid action, a different object. Nothing else is shared.

Source independence: 11 passages compared with 6 sources, none shared beyond formulas and braid words; largest share paris02, 15 of 31 locators; contents compared with paris02 (§§2–6): independent. Layers 1, 3 and 5 have no counterpart there, Layer 4 opens with Krammer's criterion and takes the closed sets from paris02 §2, and the order of Layer 2 before Layer 4 is forced by the needs line of 4.4.

Research link: Layers 2 and 4 are the faithfulness theorems of Krammer (2002) and Bigelow (2001) for braid groups and of Cohen–Wales (2002) and Digne (2003) for spherical Artin groups, in the form Paris (2002) uses to show that Artin monoids inject in their groups. Rests on the README's summary, paris02 §1 and Geneste–Hée–Paris §1.

Scope: mainstream mathematics — Krammer, Ann. of Math. 155 (2002); Bigelow, Geom. Topol. 3 (1999) and J. Amer. Math. Soc. 14 (2001); Paris, Comment. Math. Helv. 77 (2002); Cohen–Wales, Israel J. Math. 131 (2002). Venues verified from the journal headers of the texts and from Crossref records.

## Not verifiable

- Digne, J. Algebra 268 (2003): not opened. The README cites it for attribution only, with its content as Geneste–Hée–Paris §1.1 and §1.3 describe it, which I read.
- The numbering of Paris 2002, Krammer and Bigelow 2001 was checked on their arXiv versions, not against the printed journal pages.

## Source issues

- **Misprint** in bigelow99 at §3, p. 403: the source says the kernel element is a word of length 120; it should be 122 letters as written, 118 after free reduction; affects nothing.
- **Misprint** in paris02 at Lemma 3.6, proof, Case 3 (arXiv p. 7): the source says both conditions are on the pairing of `α_s` with `β`; it should be the second on `α_t`, with value `b > 0`; affects nothing.
- **Misprint** in paris02 at Lemma 3.3, proof (§6, arXiv p. 14): the source says the pairing of `α_t` with `β` is both `b` and `c`; it should be `α_r` for `c`; affects nothing.
- **Misprint** in paris02 at Lemma 3.5, proof, Case 2 (arXiv p. 6): the source says depth at least 3 cannot occur and then assumes depth at least 4; it should say depth exactly 3 cannot occur; affects nothing.

## For the human reviewers

- none
