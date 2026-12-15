# Review of EmbeddedContactHomologyDictionary (pull request #6433 at f236594)

**Verdict:** needs changes

**Summary.** I checked the 15 sampled targets and the `Suggested.lean` headline against the sources and by recomputing their witnesses. Every value and source locator agrees with the README except for two false sentences. One is a Check in the new SurfacesInFourManifolds §5.4 that asks for disjoint discs, although such discs must intersect. The other is in 4.1 and the HeegaardFloer contract, which give the wrong weights for the singularity count `δ(C)`. There is one small correction and one format note, neither blocking, and nothing is left for the human reviewers.

## R01 (P2) — The new Check "Orientation of products" in SurfacesInFourManifolds §5.4 asks for disjoint discs that must intersect

`TauCetiRoadmap/SurfacesInFourManifolds/README.md` lines 994–998 (added by this pull request) read: "two disjoint discs bounded by the components of the positive Hopf link in `S³ × {1}` have intersection number `+1`". Two discs bounded by the components of the Hopf link meet algebraically `lk = +1` times. The Check itself derives this from 3.3 after capping with the inner ball, so no two such discs are disjoint, and two disjoint discs would have intersection number `0`. The section's hypothesis is that the boundary links are disjoint, not the discs. This Check pins the orientation convention that the ECH relative intersection pairing (3.2) is built on, so a reader who tries to set it up hits a contradiction.

Smallest change: replace "two disjoint discs" with "two transverse neat discs" (their boundaries are disjoint).

## R02 (P2) — 4.1 and the HeegaardFloer contract weight `δ(C)` by intersection multiplicities of distinct branches

The README states the cited relative adjunction formula `c_τ(C) = χ(C) + Q_τ(C) + w_τ(C) − 2δ(C)` for simple curves. Lines 915–917 weight each singular point by the double points of a perturbation, which is correct (Hut02, Remark 3.2). They then identify that weight with "the local intersection multiplicity of HeegaardFloer §4.6e". The Needs line (937–938) and the supplier contract (1743–1744) repeat this, as §4.6e's "positive local intersection multiplicities of distinct simple `J`-branches" weighting `δ(C)`.

A simple curve can have a critical branch. The cusp `z ↦ (z², z³)` is a single branch, so there is no second branch to intersect, yet it contributes `1` to `δ(C)`: a perturbation to an immersion has one double point. HeegaardFloer §4.6e defines `δ` as the total algebraic singularity number and says that critical branches contribute even without distinct preimages. With the weights stated in the README, the cited formula fails for simple curves with cusps, and the contract names the wrong supplier notion.

Smallest change: drop the appositive on line 917. On lines 937–938 and 1743–1744, cite §4.6e's total singularity number `δ`, critical-branch contributions included.

## C01 — In 7.2 the cycle `(ζ × [0, 1]) ∪ B` is called a torus

Line 1334. `B` is a 2-chain with `∂B = ζ − h(ζ)`, so the union is a closed 2-cycle. When `B` is a connected embedded surface of genus `g`, the union has genus `g + 1`. CGH1 §3.3 says "a surface of the form". Replace "The torus" with "The 2-cycle". The claim about the class and its `ω`-integral is unaffected.

## N01 — SurfacesInFourManifolds' Layer 5 Dependencies and Downstream consumers do not mention §5.4

`TauCetiRoadmap/SurfacesInFourManifolds/README.md` line 1012 lists Layers 1–3, Tau Ceti's isotopy extension, GeometricTopology 1.1 and 3.3, and AlgebraicTopology 6.3. The new §5.4 also uses CharacteristicClasses 2.4 and AlgebraicTopology 6.4, which its own Needs line names. That roadmap's Downstream consumers list (lines 1297–1316) does not name EmbeddedContactHomologyDictionary. This roadmap uses §§1.1–1.3, 3.1–3.3, 4.1, 5.4, 6.1 and 6.3. Add both.

## Verified sound

| target | probe | README says | computed | result |
|---|---|---|---|---|
| 1.1 Stable Hamiltonian structures | CGH1 interpolation: contract `d(f_t dt + β_t)` with `∂_t` | `−d_S f_t + ∂_t β_t`; CGH1 prints the opposite sign | `ι_{∂t}(d_S f∧dt) = −d_S f`, `ι_{∂t}(dt∧∂_tβ) = ∂_tβ`; `β_t = β − t d_S f` gives `−2d_S f` | agrees |
| 1.2 Reeb orbits, return maps | Lefschetz signs of `diag(2,½)`, `diag(−2,−½)`, rotation `2π/5` | `det(1−P) = −½, 9/2, ≈1.38` | `(1−2)(1−½) = −½`; `3·(3/2) = 9/2`; `2 − 2cos 72° = 1.382` | agrees |
| 1.4 Relative classes | `[S²]·[S¹×pt]` in `S¹×S²` oriented by `dt∧σ` | `+1` | `(e₁,e₂,∂_t)` is a cyclic, even permutation of `(∂_t,e₁,e₂)`: `+1` | agrees |
| 1.5 Admissible `J` | CGH1 tameness versus HS05 tameness for `ς > 0` | CGH1's is strictly stronger | minimum of the quadratic form `μ − b²/(4c)`: `−1/8` for CGH1, `3/8` for HS05 | agrees |
| 2.1 Conley–Zehnder index | `∂E(1,√2)`, `θ₁ = 1/√2`; `τ′ = ρ⁻¹∘τ` | `CZ(γ₁^k) = 1, 3, 5`; `CZ_{τ′} = CZ_τ − 2k` | `2⌊k/√2⌋+1 = 1, 3, 5`; Hut02 (7) is the negative of Hut09 (2.4) | agrees |
| 2.2 Writhe and linking | Hut09 embedding orientation; full twist of two strands | orientation-preserving; writhe `2`, `lk = 1` | Jacobian `+1/4` at the origin; the alternative embedding has Jacobian `−1` | agrees |
| 3.1 Relative first Chern number | `c_{τ′}(γ₁)` on `∂E(1,√2)` | `2` | Hut09 (2.6): `c_τ − c_{τ′} = m(τ − τ′) = −1`, so `1 + 1 = 2` | agrees |
| 4.1 Curves with ends | plane at `γ₁`; weights of `δ(C)` | `ind = 2`; adjunction `1 = 1+0+0−0` | `−1 + 2·1 + 1 = 2`; the cusp `(z²,z³)` has `δ = 1` with one branch | R02 |
| 5.1 ECH chain complex | generators of action `< 3` on `∂E(1,√2)` and their indices | `∅, γ₁, γ₂, γ₁², γ₁γ₂, γ₂²`; `I = 0, 2, …, 10` | actions `0, 1, 1.414, 2, 2.414, 2.828`; indices `0, 2, 4, 6, 8, 10` | agrees |
| 5.2 The `U` map | `K_η` count; parity of `U` | HutLN's `y ∈ Y` gives an infinite set; `I = 2` | every index-one curve meets `{0}×Y` in a curve; `ε(α)ε(β) = (−1)^I = 1` | agrees |
| 5.3 Periodic Floer homology | `⟨c(Γ),[Σ]⟩`; LT12 sign on `S²` | `χ + 2d`; `ν = A/(2+2d)`, negative monotone for LT12 | LT12 Def. 1.1: `[w_f] = −λc_Γ`, `λ < 0` iff `d > g − 1` | agrees |
| 7.1 Morse–Bott tori | change of basis; boundary shear | `a′ = ca/f`; `[[1,0],[−1/f,1]]`, negative | `P v₁′ = v₁′ + (ca/f) v₂′`; `dh(∂_y) = ∂_y − ∂_θ` in the basis `(∂_y, f∂_θ)` | agrees |
| 7.2 Page complexes, flux | perturbed Reeb field; flux on `T²` | `λ² df(X) α₀ = 0`; `det(w,v)` mod `1` | four terms cancel to `λ² df(X) α₀`; `df(X) = ω(X,X) = 0` | agrees; C01 |
| 8.1 ECH spectrum | `c₁,…,c₆` on `E(1,√2)` | `1, √2, 2, 1+√2, 2√2, 3` | the sequence `N(1,√2)`: `1, 1.414, 2, 2.414, 2.828, 3` | agrees |
| 8.2 PFH spectral invariants | `Z ↦ Z + [S²]` on `S²`, `d = 1` | action `+A`, grading `+4` | `⟨c(Γ),[S²]⟩ = 2 + 2·1 = 4`; `∫_{S²} ω_φ = A` | agrees |
| Headline `isStableHamiltonian_timeForm_fiberForm` | truth; whether it is padding; whether `σ` must be nondegenerate | true; the Check `f·σ₀` shows degeneracy where `f` vanishes | route: `ker_bilinFormAt_fiberForm`, `reebVector_spec_of_exists`, `isContact_iff_of_isRefl`; no finite dimension used | agrees |
| SurfacesInFourManifolds §5.4 (added) | Checks "Crossing boundaries" and "Orientation of products" | `D·D′ = n`; disjoint Hopf discs have `+1` | `H₂(D⁴,U′) ≅ H₁(U′) = ℤ`; Hopf discs meet algebraically once | R01 |

- About 130 source locators were checked against the source text across Hut09, HutLN, Hut02, HS05, HS06, HT07, LT12, CGHS and CGH0–CGH3. None disagrees with the README apart from the source issues below.
- All 94 backticked Mathlib and Tau Ceti names resolve at the pins. I opened 21 of them for their meaning, among them `IsStableHamiltonian`, `characteristicVectorField`, `reebVector`, the intrinsic `conleyZehnderIndex`, `homotopyCofiber` and `exists_diffeotopy_apply_eq_of_forall_notMem`.
- 23 cross-roadmap citations to 13 roadmaps resolve on main or in this pull request. One of them describes what it supplies wrongly (R02).
- `Suggested.lean` elaborates against the pins. Its only warning is `declaration uses sorry`, and it exits with status 0. It has no `set_option` and no sorry'd data.
- Intrinsic CZ sign: positive rotation gives `+1`, the ECH sign, so the README's claim that no sign adapter is needed holds. `homotopyCofiber` on `ComplexShape.down` in degree `n` is `F_{n−1} ⊕ G_n`, which matches 6.2.
- The PR text matches the head: the summary, the one supplier addition (one section, at the end of Layer 5) and the validation counts. Its "outside-folder diff 0" counts paths beyond the declared supplier addition.
- Copyright: I scanned for shared runs of 8 words against 8 sources. The only hits are bibliography titles and formula fragments.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | ContactGeometry Layer 2 | yes | yes | Reeb field: `α(R) = 1`, `ι_R dα = 0` |
| Conventions, 1.5 | ContactGeometry §4.1 | yes | yes | symplectization form; sign `λ = −θ` checked |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes | yes | monodromy of `SmoothMappingTorus`, `flow_one_mk` |
| 1.4 | AlgebraicTopology §2.1 | yes | yes | relative singular chains |
| 5.3, 7.2 | AlgebraicTopology §5.2 | yes | yes | Wang sequence |
| 3.2, 3.4 | AlgebraicTopology §6.4 | yes | yes | Poincaré–Lefschetz duality with boundary |
| 1.4, 7.2 | DifferentialGeometry §8.3 | yes | yes | smoothing theorem |
| Conventions, 1.4, 5.3, 7.2 | DifferentialGeometry §8.4 | yes | yes | chain integral, Stokes, de Rham map |
| 3.1 | CharacteristicClasses §§2.2–2.3 | yes | yes | Euler class; transverse sections |
| 3.4 | CharacteristicClasses §3.0 | yes | yes | `c₁` as the Euler class of the determinant line |
| Conventions, 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | right-handed crossing `+1`; positive Hopf link `+1` |
| Conventions | HeegaardFloer §3.4 (F1.4) | yes | yes | compared only: `CZ = −μ_RS` |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes | yes | almost complex foundations |
| 4.1 | HeegaardFloer §4.6b (F2.6b) | yes | yes | somewhere injective points |
| 4.1 | HeegaardFloer §4.6e (F2.6e) | yes | no | `δ` is the total singularity number; R02 |
| 5.3 | MorseNovikov §1.1 | yes | yes | `Nov(R, H, N)` finiteness condition; direction checked |
| 1.5, 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory Conventions, §§0.1, 1.1–1.3 | yes | yes | cylindrical `J`, punctured maps, end Stokes, constant closed curves |
| 2.3, 3.2 | SurfacesInFourManifolds §§1.1–1.3, 3.1–3.3, 4.1, 6.1, 6.3 | yes | yes | interval-first orientation, relative Euler numbers, gluing |
| 3.2 | SurfacesInFourManifolds §5.4 (added here) | yes | yes | R01 is in its Checks |
| Conventions | DGFloer Conventions, Layer 7.C | yes | yes | `μ = −CZ_HF` compared |
| Scope | DGFloer §10.1 | yes | yes | spectral invariants of symplectic homology, a different theory |
| Scope | TaubesGromov §1.1 | yes | yes | closed configurations `{(C_a, m_a)}` |
| Scope | HamiltonianReduction §R1a.0 | yes | yes | flux of symplectic paths |

Downstream use: CGH1 Theorem 1.2.1. Hat ECH as the cone of `U` is 6.2, `U` is 5.2, and the contact class `e^{2g}` is 6.1 with 7.2. The page complexes and their colimits are 7.2, and twisted coefficients are 5.1. Every clause resolves.
Downstream use: CGHS Theorem 1.11. The mapping-torus structure is 1.1, the twisted grading of CGHS (22) is 3.3, twisted PFH of `S²` is 5.3, and `c_σ` of (25) is 8.2. Every clause resolves; the Calabi computation belongs to the consumer.
Downstream use: Hut09 Theorem 4.15, cited in 4.1. `I` is 3.3 and `ind` is 4.1. `δ(C)` resolves to the wrong supplier notion (R02).
Downstream use: ECH capacities (HutLN §1.5). The `U^k` condition and the contact class are 5.2 and 6.1, and `c_k` is 8.1. I recomputed the ellipsoid values against `N(1,√2)`.
Overlap check: no roadmap on main or in an open pull request defines ECH, PFH, the ECH index or stable Hamiltonian structures. Every shared object is cited, not redefined: Reeb fields, punctured curves, the CZ sign, Novikov rings, spectral invariants of symplectic homology, flux and closed configurations. They come from ContactGeometry, SymplecticFieldTheory, HeegaardFloer, MorseNovikov, DGFloer, HamiltonianReduction and TaubesGromov, and nothing is owned twice.
Source independence: the arrangement is the roadmap's own. Hut09 has the largest share of locators (67 of 260) and covers only Layers 2–4. I compared five passages (5.3 against LT12, 7.1 against CGH0, 7.2 against CGH1, 1.5 against HS05 and HT07, 5.2 against HutLN); all are paraphrased.
Research link: CGH1–CGH3 (Heegaard Floer homology equals ECH through open books), CGHS (the simplicity conjecture through PFH spectral invariants), and ECH capacities (HutLN §1.5).
Dependency check: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; every supplier is on main.

## Not verifiable

- The holomorphic-curve analysis the README cites as hypotheses (`∂² = 0`, existence of regular `J`, independence of `J`, invariance) was checked only at its locators.
- The published numbering of CGH0–CGH3 was not checked; the README uses arXiv numbering and says so.

## Source issues

- **Misprint** in CGH0 at Remark 4.3.2, p. 18: the source says the Morse–Bott ECH index is the limit of the indices for the perturbed forms `α_ε` as `ε → 1`; it should be `ε → 0`, where `f_ε → f` by (P4) of §4.1; affects nothing.
- **Misprint** in CGH1 at §3.1, p. 16: the source says that `R_α` parallel to `∂_t` forces `dβ_t/dt = −d_S f_t`; it should be `dβ_t/dt = d_S f_t`, since contracting `dα` with `∂_t` gives `∂_tβ_t − d_S f_t`; affects nothing.
- **Misprint** in HutLN at §3.8, p. 46: the source defines `K_η` by counting pairs `(C, y)` in `M₁(α, β) × Y` with `(0, y) ∈ C`; it should count `y ∈ η`, since every index-one curve meets `{0} × Y` along a curve; affects nothing.
- **Error** in Hut02 at §2.1 and (7), pp. 9–10: the source fixes `τ₂ − τ₁ = deg(τ₁ ∘ τ₂⁻¹)`, but (6), (7), (11) and Lemma 2.5(b) hold for the opposite convention (Hut09, footnote 5); it should state the convention its formulas use; affects a stated result.

## For the human reviewers

- none
