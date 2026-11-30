# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 687 changed lines since `30bd232`. I checked the two findings of the previous review (both repaired), the new Layer 10 (twelve sections) with the "In standard terms" paragraphs and the notes on names added to Layers 1–9, every cross-roadmap section the change cites, the record of the merge-base README, the dependency direction and the elaboration of the unchanged `Suggested.lean`. No finding remains, so this folder is accepted. There are two small corrections and one format note, none blocking. For the humans: the scope and licence of [ShortProof], and two sources I could not read.

## C01 — After the restriction of 10.1 to reflections, 10.6 and the paragraph of 8.1 still take "a signed frame `(x, ℓ)`" for the group `G_β`, which 10.1 no longer defines for every such frame

10.1 now defines `G_β`, `L_x` only for "a matrix that has a signed frame `(x, J)` with `J` a reflection", while 10.6 (line 2419) reads "`(x, ℓ)` a signed frame for `β`, and `G_β`, `L_x` the similitude group and lattice of 10.1", and 8.1 (line 1658) says the same. Neatness in 8.1 (line 1633) quantifies over every signed frame, and a signed frame need not have a reflection: for `n = 2`, `β = 1`, `(1, 1)` is one, as 10.9 uses. So a reader cannot tell which frames the statement of 10.6 covers.

The implication itself holds for all of them. For `y` fixing `ℓ` with `k = x^{−1}yx ∈ K(𝔑)`, where `(x, ℓ)` is any signed frame, 8.1 (c) makes the eigenvalues of `k` roots of unity. They are the eigenvalues of `x₀kx₀^{−1}` for the frame `x₀` of a moduli point, so §M2.2-neatness of `x₀·K(𝔑)·x₀^{−1}` makes them `1`, and `y`, unitary for a definite `Φ_w(β)`, is `1`. The smallest change: in 10.6 and in 8.1 read "a signed frame `(x, ℓ)` with `ℓ` a reflection" for the frame that defines `G_β`, and let the proof route take `y` to be an automorphism of an arbitrary signed frame, concluding through the last sentence of the route.

## C02 — The description does not say that this roadmap gains six suppliers

The description lists new suppliers only for SecondMomentsOfPoincareSeries. The change to this folder first cites ComplexComparisonPartII (§C-1.1), AutomorphicFormsOnReductiveGroups (§§0.6, 7.4), SmoothRepresentationsOfLocalGroups (§§SR.2.1, SR.2.2, SR.3.2), EtaleCohomologyFoundations (§§F.4.5, F.4.6), ArithmeticGaloisRepresentations (§1.5) and PotentialAutomorphyInfrastructurePartII (§3.6, named and not used). None of them occurs in the README at the merge base; all are on main. One sentence in the description naming them would do.

## N01 — The repaired passages keep ragged line breaks: "ℓ-adic étale" alone on line 20, "integral" on line 525, "this section give the / unitary data of" on lines 691–692, "is," on line 2207, and "`X_β` be the set of reflections" on line 2257

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Earlier R01: 10.1 (a), 3.7 "In standard terms", 3.2, 10.2 | `n = 2`, `β = 1`, frame `(1, 1)` | now excluded: `J = 1` is no reflection for `n = 2`; reflection with `βJ > 0` forces `(1, n−1)` | repaired | none |
| Earlier R02: files outside the roadmap folders | diff against `main` outside `ShortGRH/` | empty; 22 files changed, all README files of the 22 folders | repaired | none |
| Earlier C01: overview "does not use it" | line 18 | now "the route does not use it" | repaired | none |
| 10.1 (a), `n = 1` | `J = uw − 1`, `wu = 2` | `J = 1`, signature `(1, 0)`; `βJ > 0` iff `β > 0` | holds | none |
| 10.1 (a), positivity and §M5.5 | `z = h_J(i)y`, `Φ_v(ξ) = it`, `t > 0` | `2t·yᴴβy` at `v ≠ v₀`, `2t·yᴴβJy` at `v₀`; §M5.5 Check `δ = i/2`: `ψ(1, i) = 1`, same variable convention | holds | none |
| 10.1 (b) | `y = xa`, `z = xb` | `zᴴβy = ε·bᴴa`; dual is `[εa] ∈ T`; kernel of `y ↦ [x⁻¹y]` is `L_x` | holds | none |
| 10.1 (c), positive multiplier | `f = 1`, `n = 2`, `β = diag(1, −1)`, swap | multiplier `−1` there; excluded since `E` has at least two infinite places (Conventions) | holds | none |
| 10.2 (a), (b) | `γ ∈ G_β(ℚ)` between image points; `g ∈ G_β(ℝ)` on `h_J` | `ν(γ) ∈ ℚ_{>0} ∩ Ẑ^× = {1}`; `gJg⁻¹ ∈ X_β` as `c > 0` | holds | none |
| 10.3 (a) | `c² `, character sum | `c² = e^{#H+1} = e`; `ζ ≠ 1` of invertible order in a local ring: `1 − ζ` unit, sum `0` | holds | none |
| 10.5 (a), (b) | `a = [g] − [gk]`, `k ∈ K` | coset function `0`, `h(a) = 0`, acts by `0` on `π^K`, `a ≠ 0` | holds | none |
| 10.6 | signed frame `(x, 1)`, `β` definite, `n = 2` | `G_β` undefined by 10.1; implication still holds by conjugation invariance of eigenvalues | holds; wording | C01 |
| 10.7 (a)–(c) | `|n| = 1`; two rational points, swap | `(1×F)_*T₀ − T₁ = 0`; `(c,u₁)_* = (y,P)+(y,Q) = (c,u₂)_*`, pointwise `[P] − [Q] ≠ 0` | holds | none |
| 10.7, equivalence for all `c` | `c = id` | graphs of distinct maps on integral `C` distinct, `μ_C > 0`: (b) gives (a) | holds | none |
| 10.8 | `p ∈ P ∩ J` | `δ_P(p) = 1`, `τ(p)v₀ = χ_M(p)v₀`, well defined as `χ` trivial on `J ∩ N` | holds | none |
| 10.9 (a), (b), Hecke translate | `x` frame for `β`, `c·gᴴg = ε` | `xg` frame for `cβ`; `R_gφ` supported on frames of `c⁻¹β`; `ν(K)` contains squares `≡ 1`, open | holds | none |
| 10.10 against §8.3 | `Y` proper, `Ω′ = Ω` | §8.3 (b) hypothesis met for every `n`; natural in `X`, compatible with automorphisms | holds | none |
| 10.11 (c), conventions | jump at `h` (§7.3 (b)) | multiplicity of `ℂ_ℓ(−h)`: weight `−h` with cyclotomic `+1`, `h` with cyclotomic `−1` | holds | none |
| 10.12 (b) | `r` with characteristic polynomial `P_w` | Cayley–Hamilton: `P_w(r(s)) = 0`, `P_w(φ^{f_w}) = 0` | holds | none |
| Sample 3.7, In standard terms | `β = 1`, `n = 2` | not covered now; for a reflection frame `(1, n−1)` and `L_x^#/L_x ≅ T` | holds | none |
| Sample 8.2, new sentences | definition against 10.7 | pointwise relation implies the cycle identity (10.7 (b)); as stated | holds | none |
| Sample 9.2, new note | type of a supercuspidal class | 10.8 hypothesis met; nontrivial on every `J ∩ N_ε` | holds | none |
| Headline (1), 1.2 | elaborated type against README | unchanged; all binders present | holds | none |
| Headlines (2)–(4), 7.4, 8.4, 9.8 | new "In standard terms" against 10.7 (c), 10.10–10.12 | same shape of polynomial; `ρ_ét` may be `0` for `J = ∅`, as stated | holds | none |

- Record: the merge-base README has 9 layers, all kept with ids and titles; 0 headings removed, 13 added; no item removed.
- No *Needs:* line of Layers 1–9 cites Layer 10; inside Layer 10 the order is acyclic.
- Cross-roadmap citations of the change resolved: 34 section headings found (PELModuli 10, AbelianSchemesAndArithmeticModuli 10, SmoothRepresentationsOfLocalGroups 3, AutomorphicFormsOnReductiveGroups 2, EtaleCohomologyFoundations 2, ComplexComparisonPartII 1, ArithmeticGaloisRepresentations 1, PotentialAutomorphyInfrastructurePartII 1 on main; CohomologyOfFunctorsOnTestRings §8.3 and CrystallineRepresentationsAndKisinModules §§7.2–7.4 at this head). Read against their use: §§M2.2, M3.4, M5.5, 8.3, 7.2, 7.3, 7.4.
- Library declarations opened at the Mathlib pin: `Mathlib/NumberTheory/HeckeRing/Defs.lean` line 189 (`HeckeRing`).
- Dependency check: `depcheck: 45 roadmaps, 393 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged) gives one warning, `declaration uses 'sorry'` at line 46; the elaborated type of its one theorem keeps all binders and matches README 1.2.
- Automatic checks: all passed.

Overlap check: read ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, GaloisRepresentationsOfUnitaryEigenforms; nothing shared. Layer 10 owns only comparisons of this roadmap's own objects, and cites the standard objects to their owners on main.

Source independence: changed passages only. 8 passages of Layer 10 and of the new paragraphs compared with the 3 supplier texts they rest on (PELModuli §§M2.2, M3.4, M5.5; CohomologyOfFunctorsOnTestRings §8.3; CrystallineRepresentationsAndKisinModules §§7.2–7.4), none shared. Mumford 1966 and Shimura 1971 could not be read. Largest share [ShortProof], one closing line per route section, none in Layer 10. Layer 10 follows the route sections it compares, not a source: independent.

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, the subject of Harris–Taylor (2001), and Layer 10 compares them with PEL moduli and étale cohomology. This rests on the README's Origins of 8.3 and 9.8.

## Not verifiable

- Mumford, *On the equations defining abelian varieties I* (1966), §§1–2, cited in the Origin of 10.3: the citation resolves only to the publisher's paywalled page (recorded as uncertified).
- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), ch. 3, cited in the Origin of 10.5: no legal copy known; not read.
- In 10.3 (b), the order conventions between the commutator of 5.4 (b) and the pairing of §M1.4 at ring maps `ι : ℂ → ℂ` other than the identity were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the licence of [ShortProof], whose file paths and declaration names close every route section, was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of locators, was not read here; its closing lines are untouched by the change, and none occurs in Layer 10.
