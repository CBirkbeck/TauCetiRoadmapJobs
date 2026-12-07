# Review of LogCalabiYauPairs (pull request #4246 at b749460)

**Verdict:** accepted

**Summary.** Accepted: no false or unsupported statement was found. The fifteen sampled sections, the four headline theorems and the ten lattice rows of §8.4 were recomputed and agree with the text, and Hacking–Keel, unreadable last round, was read at every locator. The earlier finding is repaired in substance: one lattice theorem of §8.3 is now stated in Lean inside the README, which also records what the other headlines lack. There are four small corrections and three format notes, none blocking. One point is left for a human: the folder still has no `Suggested.lean`, and whether the embedded prototype stands in for it.

## C01 — The Lean statement of §8.3 is a fenced block of the README, so nothing builds it

An implementer can read the statement, but no build elaborates a block of prose, so a change of `TauCeti.IntegralLattice` at a later pin would break it unnoticed. The folder holds `README.md` and `metadata.toml` only; the statement is in "Lean interfaces" (lines 3655–3681). I elaborated the block as written and again with the single line `import Mathlib` in place of its three Mathlib lines: in both forms `sorry` is the only warning, and `simp`, `decide` and `aesop` do not close it.

The contributing guide allows prototypes embedded in the markdown, so this does not block. Moving the block unchanged into `Suggested.lean`, with the four bullets above it as the module docstring (they already say which headline lacks which carrier), would let the build check it; the README could then refer to the declaration by name.

## C02 — The wall theorem of §9.3 is Mérindol's Théorème 4.5 (1), not §4.6

A reader who opens §4.6 finds the definition of a marked del Pezzo surface and the remark that the quotient by the Weyl group is a coarse moduli space (Mér82 lines 633–641), not the statement cited. The statement that a root has trivial value at a point exactly when it or its negative is effective is Théorème 4.5 (1) (Mér82 lines 541–548). In §9.3, line 2663, and in the References, "§4.6" should read "Théorème 4.5 (1)"; §4.6 can stay as the locator for marked surfaces if that is wanted.

## C03 — The hypothesis `heven` of the Lean statement is not needed for its conclusion

Both conclusions hold without evenness. A relation `∑ a_i D_i = 0` pairs to zero with every `D_j`, so `a` is constant and a multiple of `δ` vanishes, which `hprim` excludes (`δ = 0 = 2 • 0` would make `2` a unit). For `s² ∣ n`: `δ^⊥/ℤδ` is unimodular because `L` is and `δ` is primitive isotropic, `M̄` has discriminant `n`, and its saturation has discriminant `n/s²`. Evenness enters §8.3 only later, for `E` even and for the term `½(x · δ) w̃²` of the Eichler transformation. Dropping `heven` from this signature (lines 3673–3674), or adding a conclusion that uses it, would make the statement match its hypotheses.

## C04 — Three layer-level dependency lines still list RootSystems §3.3, which no section now uses

After this revision §7.6 cites RootSystems §§1.1–1.3, §3.1 and §§4.1–4.2, and §8.4 and §9.2 cite the two Tau Ceti declarations instead of RootSystems. The Dependencies of Layer 7 (line 2106) still read "RootSystems §§1.1–1.3, §3.3", and those of Layers 8 and 9 (lines 2516 and 2888–2889) "RootSystems §3.1, §3.3"; the supplier contract (lines 3920–3924) is now written for §7.6 only. Layer 7's line should list §3.1 and §§4.1–4.2 in place of §3.3, and Layers 8 and 9 should name the two `TauCeti.DynkinType` declarations their sections cite.

## N01 — Import and namespace of the embedded block

The block imports three `Mathlib.<submodule>` files and opens `namespace LogCalabiYauPairs` (lines 3656–3664). As a file it would have the single line `import Mathlib` before the `TauCeti` import, and `namespace TauCetiRoadmap.LogCalabiYauPairs`; it elaborates unchanged in that form.

## N02 — Locators cited in the text and absent from the References, and the numbering of the linked copy

Deligne (3.1.4) (§1.1) and (3.1.5.2) (§1.3), and Liedtke, Definition 7.5 (§5.2), are cited and not listed. The linked author's copy of Hacking–Keel numbers its items with dots (Definition 2.1, equation (3.7)) where the text has hyphens; one clause in the References saying so would save a reader the search.

## N03 — Two supplier names without their namespace

`K0.det` and `K0.toG0_bijective` (§9.5 and the SchemeAndStackFoundations contract) are `Chow.K0.det` and `Chow.K0.toG0_bijective` in SchemeAndStackFoundations §5.7; the same contract already writes `Chow.intersectionNumber` in full.

## Earlier findings

- R01 (no `Suggested.lean`, nothing stated in Lean, non-statable headlines unrecorded): partly repaired. "The headline statements require interfaces beyond those in the pinned libraries", with four bullets, and the theorem `cycle_classes_independent_and_saturation_index_sq_dvd`; no file was added (C01).
- C01 (RootSystems §3.3 cited for facts it does not state): repaired. "it is a root by `TauCeti.DynkinType.norm_rootLattice_eq_two_iff`" and "RootSystems §§4.1–4.2"; three layer-level lines were left behind (C04).
- C02 (rank of the Picard group in §5.1): repaired. "The Picard number drops by one at each contraction."
- C03 (definition of `Φ_Y` attributed to Definition 1.6): repaired. "Use the square and hyperplane criterion of Gross–Hacking–Keel, Moduli, Theorem 3.1 … Definition 1.6 of that source uses deformation".
- C04 (no contract for EtaleCohomologyFoundations): repaired. The subsection names §F.2.5, §F.4.5, §F.6 and §F.7 with what each supplies; the four headings exist on main.
- N01 (seven unused locators): repaired. Five were removed; Liedtke, Theorems 4.4 and 4.6, are now cited in §5.3.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 branches | `V(xy)`; nodal cubic; `V(x^p − a)` over `𝔽_p(a)` | `D̃_2` two points in both; `d(x^p − a) = 0`. Deligne (3.1.4) read (Del71 line 988). | agrees | N02 |
| §1.4 independence (headline 1) | `𝔾_m²` in `ℙ²` and `ℙ¹×ℙ¹`; `z dz` | `h⁰(Ω¹(D))`: `18 − 10 = 8` and `3 + 3 = 6`; log forms `2` and `2`; `z dz = −dw/w³`. HK18 line 73. | agrees | none |
| §2.3 log canonical pairs | cusp; `2V(x)`; point `V(x, y^p − a)` | `4 − 6 = −2`; `−1` then `2−1−2−1 = −2`; `2−1−1 = 0`. FKX12 lines 179–203. | agrees | none (Kollár–Mori unread) |
| §3.1 dual complex | triangle; nodal cubic; two-cycle | Circle in each; simplicial complex on components gives point and segment. FKX12 line 249; HK18 line 224. | agrees | none |
| §3.3 subdivision | `V(xy)`; real curve `y² = (x²+1)²(x+2)` | Ray `(1,1)`; nodes at `x = ±i`, centre `Spec ℂ`. FKX12 lines 282–296, 361–373. | agrees | none |
| §3.4 independence (headline 2) | `x + sin(2πx)/(4π)`; Cremona; mutation | Derivative `≥ 1/2`, fixes `ℤ`, moves `1/4`; `−1` on `N_ℝ`. HK18 lines 81–87, 224–251; FKX12 line 378. | agrees | none |
| §4.1 blow-ups | triangle vertex; point of a side | `K′+D′ = π^*(K+D)`; squares `(0,1,1)`, `e = 12−8−3 = 1`. HK18 line 92. | agrees | none |
| §4.3 toric models | `(ℙ², L + C)`; degree-two centre over `ℝ` | Squares `0, 2, −1, −2`; `τ² = −1`, `τ·D = (0,0,1,0)`; then `(0,2,0,−2)`; real case `−2`, `−1`. HK18 lines 96, 106–115. | agrees | none |
| §4.5 mutation | `v = e_1`, `m = e_2^*`, `w = (0,−1)` | `(1,−1)`; valuation `0 − (−1) = 1`. HK18 lines 221, 254–260. | agrees | none |
| §6.3, §6.5 | all lines of the list; nodal cubic | `D² = 9` or `8` each; `(3,−1,−3,−1)`, mutual product `1 − 1 = 0`, then `(3,0,−3,0)`. | agrees | none |
| §7.5 families | Hirzebruch fan over `ℝ`; opposite sides of the square | Adjacent determinants `1`; `m_3 = (−2,−1)`, product `a^{-2}`; period `1/(t_1 t_2)`; `N′ = N/V(ℤ^m)`. GHK12 lines 276, 416, 442, 794. | agrees | none |
| §7.7 Torelli (headline 3) | triangle with `x ↔ y`; `n ≥ 5` classes | `det = 1 − abc`; values `−1/a, −1/b, −1/c`; parameters `(1/b, 1/a, 1/c)`. GHK12 line 144. | agrees | none |
| §7.8 local periods | toric; nodal cubic in characteristic `3` | `rank Pic − (n − s) = e − 2 + s`; `h⁰ = 1`, stabiliser `μ_3 ⋊ ℤ/2` not reduced. Fri15 lines 675, 694, 906, 914; GHK12 line 624. | agrees | none |
| §8.3 lattice theorem | `n = 1, 2, 7, 8, 9`; `U ⊕ U` | `−2+1+1 = 0`; `1+1 = 2`; `det = 7`; `n/s²`: `1, 2, 8`; every `E` has `E·δ = 1`, so `C⁺⁺` is preserved. | agrees | C03 |
| §8.4 ten types | all rows, by script | Squares, `V(d) = 0`, bases in `ker V`, radical `d`, Gram matrices equal; determinants `1,2,3,4,5,6,7,8,2,1`; counts `20, 8, 2, 0, 2`. | agrees | none |
| §8.5 nodal specialisation | `y² = x³ − 3t⁴x + 2t⁶ + t²` | `Δ = 27t⁴(4t⁴+1)`; `e_0 = 5`; `deg J = 8`; `10−8−2 = 9−4−5 = 0`. | agrees | none |
| §9.1 elliptic pairs | pencil `Y²Z − X³`, `Z³`, characteristic `3`; `r = 7` | Cusp at `x³ = −t`; line square `1 − 3 = −2`; `(p−1)/2 = 2, 3, 5`. Lie09 lines 809, 818. | agrees | none (Demazure unread) |
| §9.2–§9.3 markings, wall | `r = 2`; `r = 5, 7`; `Θ + E` | Only `±(e_1 − e_2)`; `−1` trivial on `ℤ/2`, not on `ℤ/4`; `(Θ+E)² = −2`. Mér82 lines 143–150, 541–548. | agrees | C02 |
| §9.4 normal surfaces | quadric cone; cubic cone; `W = C_1 + C_2`, `2C` | `E² = 8`, `B = 0`; `K·C = 3`, `b = 1`; kernel degrees `−1`, `2`. No source locator in the section. | agrees | none |
| §10.2 reconstruction (headline 4) | class `h − a`; `r = 12` | `χ(−2h + ∑e) = 1 − 1 = 0`, `h⁰ = h² = 0`; `K² = −3`. Mér82 lines 255–281. | agrees | none |
| §10.4 period family | `r = 1, 2, 3`; covering | `p_{i+1} = p_i − ρ(α_i)`; `8/2 = 4` walls; fibres `Hom(R_r, q^ℤ)`. No source locator in the section. | agrees | none |
| §11.2 chain formula | `dx/x ∧ dy/y`; path `p → q` | Punctured chain and tube both have boundary `s_p − s_q`; tube integral `(2πi)²`. No source locator. | agrees | none |
| §11.3 periods | two points on one component | `exp(−∫dz/z) = z(p)/z(q)`; `z = 2, 1` gives `1/2`; residues `+1`, `−1` at a node. Fri15 line 836; GHK12 lines 101–103. | agrees | none |
| C01, N01 | block as written; single `import Mathlib` | Both elaborate, `sorry` the only warning; `simp`, `decide`, `aesop` fail. | statable | move to a file |
| C04 | RootSystems headings on main | §3.3 is finite Coxeter groups and definite forms; §4.1, §4.2 are orbits and greatest roots. | stale lines | update |

- Source locators checked against the text: 56, in 7 texts (Hacking–Keel 21, Gross–Hacking–Keel Moduli 13, de Fernex–Kollár–Xu 5, Friedman 5, Liedtke 5, Mérindol 4, Deligne 3).
- Library declarations opened at the pin: `TauCeti.IntegralLattice` (`TauCeti/LinearAlgebra/IntegralLattice/Basic.lean`), `IsUnimodular` (`Unimodular.lean`), `norm_rootLattice_eq_two_iff` and `representationNumber_rootLattice_two` (`RootLattice/Roots.lean`); eleven further names and six files located.
- Cross-roadmap citations resolved on main: all 30 roadmaps named exist; 27 sections opened in 10 of them; the two gap contracts match K3Surfaces and AnalyticToricGeometryPartII.
- Dependency check: `depcheck: 51 roadmaps, 262 edges, 0 problem(s)`; no change outside the folder.
- Automatic checks: one failed, the folder lacks `Suggested.lean`; it is real and is weighed in C01.
- Elaboration: no `.lean` file in the folder; the embedded block elaborated in two forms, and its `#check` type compared with §8.3 (same hypotheses; `s` is the order of the torsion of `L/M`).
- Downstream use: dihedral Torelli (§7.7), 6 clauses: cycle pair → §6.1; isometry → `TauCeti.IntegralLattice`; `C⁺⁺`, `Δ_Y` → §7.6; period → §7.3; `δ` and orientation → Conventions, §7.7; torsor → §7.5.
- Downstream use: classification over a base (§10.2), 5 clauses: base and curve → §10.1; Picard sheaf → `relativePicardFppfSheaf`; Abel bijection → §10.1 with JacobianChallengePartII §2.4; blow-up of sections → §7.5; uniqueness → §10.2 (iv). Product formula (§7.4), 4 clauses: fan and centres → Layer 7 preamble; `ker V` → §7.2; characters → §7.4; `λ` → §6.1.

Overlap check: read K3Surfaces, LogPluricanonicalForms, MultiplierIdealsOfPairsAndPointSeparation; the discrepancy is owned by MultiplierIdealsOfPairsAndPointSeparation §9.10a in characteristic zero and stated here without that hypothesis, with agreement as a target; `logCanonical` is cited; the ruledness contract is the one K3Surfaces names; nothing else shared. The open EllipticSurfacesAndUniruledness was read and owns none of §5.2 or §5.3; the open revisions of K3Surfaces and AlgebraicModuliForArithmeticGeometryPartII were not among the files given, so ownership against them was not checked.

Source independence: 31 passages compared with 7 sources, none shared; largest share Hacking–Keel, 22 of about 113 locators; contents compared with Hacking–Keel (its §2, §3.1–§3.4 against Layers 1 to 4, which place tropicalisation before toric models and add Layers 1 and 2): independent.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and the anticanonical pairs of Friedman (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); §8.4 the classification of Mizuno (2024); Layer 10 the families of Mérindol (1982). Rests on the README's sources and the texts read.

## Not verifiable

- Looijenga 1981, Chapter I, (5.2) and (5.3) (§7.3, §7.7): paywalled.
- Looijenga 1982, appendix to Naruki (§9.3, §10.2): not found in a legal place.
- Kollár–Mori 2.25, 2.29, 2.34, 2.37, 2.45 (§2.2, §2.3, §3.2), which touches the sampled §2.3; Demazure II–IV (§9.1, §9.2), which touches the sampled §9.1; Sakai §4 (§8.4): no legal copy.
- The two supplier contracts written as gaps: no plan file was available to compare the slugs with.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The folder has no `Suggested.lean`; one theorem is stated in a Lean block of `README.md` (lines 3655–3681), which the contributing guide permits. Whether that suffices here is yours to decide; C01 asks for the file.
- **Licence.** The tables of §8.4 restate fans and multiplicities from Mizuno, Selecta Math. 30 (2024), Theorem 3.31 and Appendix A; the pull request's author is that paper's author.
- **Scope.** §7.7 states the Torelli theorems over an algebraically closed field of any characteristic; Gross–Hacking–Keel, Theorem 1.8 (GHK12 line 144), is over `ℂ`. The README gives its own route.
