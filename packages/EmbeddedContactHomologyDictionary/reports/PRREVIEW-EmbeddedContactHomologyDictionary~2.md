# Review of EmbeddedContactHomologyDictionary (pull request #6433 at ad50762)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and the small correction of the previous review, and a second full pass over every section found no false or unsupported statement. The 15 sampled targets and the `Suggested.lean` headline agree with their sources and with the values recomputed here. There are no small corrections and two format notes, neither blocking; nothing is left for the human reviewers beyond the final approval.

## N01 — In the Check "Crossing components" of 3.2 the second sheet meets `S′` at `t = 1`, which is `s = 0`

Line 739. The Check changes `S` "near `(1, p)` only", with `t = 1 − s`, and then takes `c(t) = t − 1`, whose extra intersection point lies at `t = 1`. Taking `c(t) = t − δ` for a small `δ > 0` keeps the change near the boundary: the sheets then meet at `t = δ`, and the tangent vectors `(0; 1, 0, 0)`, `(1; 0, 0, δ)`, `(0; 0, 1, 0)`, `(1; 0, 0, 0)` are still independent. The conclusion is unchanged.

## N02 — In 7.1 and 7.2 the letter `h` names both the monodromy and the hyperbolic orbit on the boundary torus

Lines 1280–1300 and 1310–1314 ("`h ∈ Diff(S, ∂S)`", then "two of them are labelled `e` and `h`"; "`CZ(h) = 0`" next to "If `h` is the identity near `∂S`"). CGH1 separates the two by typeface. A different letter for one of them, or "the orbit `h`" at each use, would do.

## Earlier findings

- R01 — not repaired: deferred (D01); the passage has since been changed, see D01 below.
- R02 — repaired. 4.1 now reads "This is the total algebraic singularity number of HeegaardFloer §4.6e, to which a critical branch contributes without meeting another branch: the cusp `z ↦ (z², z³)` contributes `1`", and the Needs line and the HeegaardFloer contract cite "the local contributions to the total algebraic singularity number `δ`, critical branches included". HeegaardFloer §4.6e states exactly this ("critical branches contribute even without distinct preimages").
- C01 — repaired. 7.2 now reads "The 2-cycle `(ζ × [0, 1]) ∪ B`".
- N01 — not repaired: deferred (D02).

## Deferred findings

- D01 — resolved: SurfacesInFourManifolds §5.4 now reads "two discs meeting transversally, bounded by the two components of the positive Hopf link"; their intersection number is `lk = +1`.
- D02 — resolved: Layer 5 Dependencies of SurfacesInFourManifolds now names CharacteristicClasses 2.4 and AlgebraicTopology 6.4 for §5.4; its consumer list still omits this roadmap.

## Verified sound

| target | probe | README says | computed | result |
|---|---|---|---|---|
| 1.1 Stable Hamiltonian structures | CGH1 §3.1 interpolation; `S³`; degenerate `σ = f σ₀` | `ι_{∂t} d(f dt + β) = −d_S f + ∂_t β`; `λ₀(R) = 1` | `ι_{∂t}(d_S f ∧ dt) = −d_S f`, `ι_{∂t}(dt ∧ ∂_tβ) = ∂_tβ`; `½·2·Σ(x²+y²) = 1`; `σ_v = 0` on 2-dim `Ker dt` at the zero of `f` | agrees |
| 1.2 Reeb orbits, return maps | `diag(2,½)`, `diag(−2,−½)`, rotation `2π/5`, `P = −1` | `det(1−P) = −½, 9/2, ≈1.38`; `P² = 1` degenerate | `(−1)(½) = −½ = 2 − 5/2`; `3·(3/2) = 9/2`; `2 − 2cos72° = 1.382`; `(−1)² = 1` | agrees |
| 1.3 Orbit sets | `∂E(1,√2)`, action `< 3`; rotation of `S²`, degree `d` | six orbit sets; `d + 1` orbit sets | `0, 1, 1.414, 2, 2.414, 2.828`; `γ₁³` has `3`, excluded; `m = 0..d` | agrees |
| 1.4 Relative classes | `S¹×S²`: `H₂(Y,γ₊,γ₊)`, `H₂(Y,γ₊,∅)`; Hut09's chain-level set | `ℤ`; empty; bijection | torsor over `H₂ = ℤ` containing `0`; `[γ₊]·[S²] = 1 ≠ 0`; `H₂(1-complex) = 0` gives freeness | agrees |
| 1.5 Admissible `J` (touched by no remark; recomputed) | HS05-type `J` with `J e₁ = e₂ + εR`; CGH1 tameness at `c = b = 1`, `μ = 1/8` | `a²+b²+x²+y²+ε(ax−by)`; `−1/8` and `3/8` | `J² e₁ = −e₁ + ε∂_s − ε∂_s`; `μ − b²/(4c) = −1/8`, `b²/4 + μ = 3/8` | agrees |
| 2.1 Conley–Zehnder index | `θ = 1/√2`, `k = 1..4`; `τ′ = ρ⁻¹∘τ`; Tau Ceti normalization on `exp(εtJ₀)` | `1, 3, 5, 5`; `CZ_{τ′}(γ) = −1`; `μ_τ − μ_{τ′} = 6`; index `+1` | `⌊0.71⌋,⌊1.41⌋,⌊2.12⌋,⌊2.83⌋ = 0,1,2,2`; `2⌊−0.29⌋+1 = −1`; `4 − (−2) = 6 = (4+2)·1`; `Q = −ε·1`, `ind(Q) − n = 2 − 1` | agrees |
| 2.2 Writhe and linking | Jacobian of Hut09's embedding; half twist crossing at `θ = π` | orientation-preserving; writhe `+1`; full twist `2`, `ℓ = 1` | `det = +1/4` (alternative `−1`); over `(r/4,1)` × under `(−r/4,1)` `= r/2 > 0`; `2 = 0+0+2ℓ` | agrees |
| 2.3 Admissible representatives | trivial cylinder; band `γ + ε(1−s²)v`; half-twist end | not a `τ`-representative; `Q_τ(0) = 0`; `±1` | projection has rank 1; two bands in distinct rays disjoint off the boundary, linking `0`; sign flips with the end | agrees |
| 3.1 Relative first Chern number | `∂E(a,b)`, `τ′` on `γ₁`; `Z + [S²]` on `S¹×S²` | `c_{τ′}(γ₁) = 2`; `+2` | (2.6): `c_τ − c_{τ′} = 1·(τ−τ′) = −1`, so `1+1`; `χ(S²) = 2` | agrees |
| 3.2 Relative intersection pairing (N01) | `Q_{τ′}(γ₁)`; crossing-components sheets | `1`; extra transverse point, `Q` changes by `±1` | (2.11): `0 + 1²·1`; `t·c(t) = 0` at `t = 0` and `c = 0`; `4×4` determinant of the tangent vectors `≠ 0`, also for `c = t − δ` | agrees; N01 |
| 3.3 ECH index (headline) | independence of `τ` at multiplicity `m`; ellipsoid `(1,√2)`; shifted `τ′` | total `0`; `2,4,6,8,10,12`; `2+1−1 = 2` | `m + m² − (m²+m) = 0`; `2(1), 2(1+1), 2(2+1), 2(3+0+1), 2(2+1+2), 2(3+1+2)`; unchanged | agrees |
| 3.3 Twisted grading, rotation of `S²` | `I(γ₊,Z)`, `I(γ₋,Z′)`, difference | `1`, `−1`, `2`; odd as CGHS (24) for `d = 1` | `0+0+(2⌊θ⌋+1)`, `0+0+(2⌊−θ⌋+1)`; `0+0+1−(−1) = 2` | agrees |
| 3.3 Ellipsoid bijection (headline) | order by action against index | even numbers in order | actions `1 < 1.414 < 2 < 2.414 < 2.828 < 3` carry `2,4,6,8,10,12` | agrees |
| 4.1 Curves with ends | plane at `γ₁`; `ind` under change of `τ`; cusp weight | `ind = 2`; adjunction `1 = 1+0+0−0`; cusp `δ = 1` | `−1 + 2·1 + 1 = 2`; `2q(τ−τ′) + 2q(τ′−τ) = 0`; `(z²,z³)` perturbs to one double point | agrees (R02 repaired) |
| 4.2 Currents | plane over `γ₁` plus `ℝ×γ₂` | `I = 4`, not `2` | `I(γ₁γ₂,∅) − I(γ₂,∅) = 8 − 4`; excess `2 = 2·lk` | agrees |
| 5.1 ECH complex | parity of a nonzero coefficient; twisted differential | `ε(β) = −ε(α)`; `(β,[Z−[C]])` | `(−1)^1 = ε(α)ε(β)`; `Z ∈ H₂(Y,α,ρ)`, `[C] ∈ H₂(Y,α,β)`, difference in `H₂(Y,β,ρ)` | agrees |
| 5.2 `U` map | `K_η` count; index-2 steps on `∂E(1,√2)` | HutLN's `y ∈ Y` gives an infinite set; five steps lower action | each index-1 curve meets `{0}×Y` in a 1-dimensional set; `1→0, 1.414→1, 2→1.414, 2.414→2, 2.828→2.414` | agrees |
| 5.3 Monotonicity (headline) | fibre value; `S²`, `T²`, genus 2; shear of `T²` | `χ+2d`; `ν = A/(2+2d)`, `A/(2d)`, none; `Γ ≠ 2(class)` | `2+2d`, `0+2d`, `−2+2 = 0` against `A > 0`; `[γ₁]−[γ₀] = ±(1,0)` not divisible by `2`; `tr = 2 ∓ εf′g″` | agrees |
| 6.2 Hat ECH | regrading against Mathlib's cofiber; model; base-point map | `F_{n−1}⊕G_n = ECC_n⊕ECC_{n−1}`; homology `𝔽₂(ζ₀,0)` | `down`: `Rel n (n−1)`, `X n = F.X(n−1) ⊞ G.X n`; cycles `ker U ⊕ ECC`, boundaries `0 ⊕ im U`; `U_{z′}a + ∂Ka = U_z a + K∂a` | agrees |
| 7.1 Morse–Bott sign (N02) | change of basis; boundary shear with CGH1's `f = f(0) + y²/2`, `g = g(0) + y` | `a′ = ca/f`; `[[1,0],[−1/f,1]]` | `P v₁′ = v₁′ + ca·v₂ = v₁′ + (ca/f)v₂′`; Reeb field `∥ −y∂_θ + ∂_t`, return `(y, θ−y)`, `∂_y ↦ ∂_y − (1/f)(f∂_θ)` | agrees; N02 |
| 7.2 Page complexes, flux | perturbed Reeb field; flux on `T²`; change `ζ → ζ + ∂D` | `λ² df(X) α₀ = 0`; `det(w,v)` mod `1`; `∫_D(ω − h*ω) = 0` | terms `λ(df − df(R₀)α₀) + λ df(R₀)α₀ − λ df + λ² df(X)α₀`; `df(X) = ω(X,X) = 0`; `B′ = B + D − h(D)` | agrees (C01 repaired) |
| 8.1, 8.2 Spectra (not sampled; recomputed) | `c₁..c₆` on `E(1,√2)`; `Z ↦ Z + [S²]` | `1, √2, 2, 1+√2, 2√2, 3`; action `+A`, grading `+4` | sorted `m + n√2`: `1, 1.414, 2, 2.414, 2.828, 3`; `⟨c(Γ),[S²]⟩ = 2 + 2·1` | agrees |
| Headline `isStableHamiltonian_timeForm_fiberForm` | truth in any dimension; one-tactic probe | true; needs `R = T` | `w ∈ Ker dt` annihilating `Ker dt` annihilates `ℝT ⊕ Ker dt`, so `w ∈ ℝT ∩ Ker dt = 0`; `simp`, `rfl`, `infer_instance`, `aesop` all fail | agrees; not padding |
| SurfacesInFourManifolds §5.4 (addition, as used by 3.2) | Hopf discs in the shell, interval first | `+1`; `S³` first gives `−1` | `lk = +1` by its 3.3 after capping; `(−1)^{1·3} = −1` | agrees (D01 resolved) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | ContactGeometry Layer 2 | yes | yes | Reeb dynamics; the folder is `TauCetiRoadmap/SymplecticGeometry/ContactGeometry` |
| Conventions, 1.5 | ContactGeometry §4.1 | yes | yes | `λ = −θ`, `ω = −dλ` |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes | yes | monodromy of `TauCeti.SmoothMappingTorus φ` is `[φ]` |
| 1.4 | AlgebraicTopology §2.1 | yes | yes | relative chain quotients |
| 5.3, 7.2 | AlgebraicTopology §5.2 | yes | yes | Wang sequence with `id − φ_*` |
| 1.4, 3.2, 3.4, 5.3 | AlgebraicTopology §6.4 | yes | yes | closed-manifold and Lefschetz duality |
| 1.4, 5.3, 7.2 | DifferentialGeometry §§8.3–8.4 | yes | yes | smooth chains; Stokes for chains and the de Rham homomorphism |
| 3.1 | CharacteristicClasses §§2.2–2.3 | yes | yes | Euler classes; transverse sections and local indices |
| 3.4 | CharacteristicClasses §3.0 | yes | yes | `c₁` as an Euler class |
| Conventions, 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | right-handed crossing `+1`, positive Hopf link `+1` |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes | yes | almost complex foundations |
| 4.1 | HeegaardFloer §4.6b (F2.6b) | yes | yes | somewhere injectivity |
| 4.1 | HeegaardFloer §4.6e (F2.6e) | yes | yes | total algebraic singularity number, critical branches included |
| 5.3 | MorseNovikov §1.1 | yes | yes | `{h : a(h) ≠ 0 ∧ N(h) < C}` finite; with `N = −⟨[ω_φ],·⟩` actions decrease |
| 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory §§1.2–1.3 | yes | yes | punctured maps; end Stokes formula, positivity, no closed components in the exact case |
| 2.3, 3.2 | SurfacesInFourManifolds §§1.1–1.2, 3.1–3.3, 4.1, 6.1, 6.3 | yes | yes | interval-first products, relative normal Euler numbers, representability, gluing |
| 3.2 | SurfacesInFourManifolds §5.4 (added here) | yes | yes | symmetry, dependence on classes, boundary-moving isotopies |
| Scope (compared) | HeegaardFloer §3.4, DGFloer §§7.C, 10.1, TaubesGromov §1.1, HamiltonianReduction §R1a.0, SymplecticFieldTheory §§0.1, 1.1 | yes | yes | compared, not consumed |

- Source locators checked against the text this round: about 95, in Hut09 (38), HutLN (21), CGH1 (13), CGHS (10), Hut02 (7), CGH0 (5), HS06 (4), CGH3 (2), CGH2 (2), HT07 (2); none disagrees with the README apart from the source issues below.
- Library declarations: all 97 backticked Mathlib and Tau Ceti names resolve at the pins, and every file named in the supplier contracts exists; opened for content: `IsStableHamiltonian` and `isStableHamiltonian_of_isClosed` (`TauCeti/Geometry/Contact/StableHamiltonian.lean`), `ker_bilinFormAt_fiberForm` (`TauCeti/Geometry/Symplectic/Manifold/Suspension/Basic.lean`), `conleyZehnderIndex_eq_sigNeg_sub` (`TauCeti/Geometry/Symplectic/ConleyZehnder.lean`), `HomologicalComplex.homotopyCofiber` (`Mathlib/Algebra/Homology/HomotopyCofiber.lean`). The pin has no statement of the headline.
- Cross-roadmap citations resolved on main or in this pull request: 24, to 14 roadmaps (table above).
- `Suggested.lean` elaborates against the pins with `declaration uses sorry` as its only message, exit status 0; no `set_option`, no sorry'd data; the elaborated signature carries every binder of the README statement (`T2Space`, `LocallyCompactSpace`, `IsManifold I ∞ M`, no finite dimension, boundary allowed).
- Headline theorems: four (mapping tori are stable Hamiltonian; the ECH index; the ellipsoid; monotonicity). The first is stated; the module docstring names the other three with the missing carriers (relative first Chern number along orbits, braids with writhe around an orbit), and the pin has neither.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`. No path outside the two folders changes.
- The pull request's text agrees with the head: one new roadmap, one supplier addition (§5.4 at the end of Layer 5 of SurfacesInFourManifolds, with one sentence in its Layer 5 Dependencies and one in its Tau Ceti contract).

Downstream use: CGH1 Theorem 1.2.1 (from Downstream consumers), 6 clauses: hat ECH as the cone of `U` → 6.2; `U` → 5.2; ECH complex and twisted coefficients → 5.1; contact class and `e^{2g}` → 6.1, 7.2; page complexes and colimits → 7.2; negative boundary torus → 7.1.
Downstream use: CGHS Theorems 1.10–1.11 (from Downstream consumers), 5 clauses: mapping-torus structure → 1.1; weakly admissible `J` → 1.5; twisted grading of CGHS (22) → 3.3; twisted PFH with reference cycle → 5.3; `c_σ` of (25) and its action values → 8.2.
Downstream use: ECH capacities (HutLN §1.5), 3 clauses: filtered complex → 5.1; `U^k η = [∅]` in `ECH^L` → 5.2, 6.1; `c_k` → 8.1.
Overlap check: read ContactGeometry, DGFloer, SurfacesInFourManifolds (main) and DGFloer, MorseNovikov, SymplecticFieldTheory, HeegaardFloer (open heads); nothing shared: Reeb fields, punctured maps, Novikov rings, neat surfaces and the opposite Conley–Zehnder sign are cited or compared, and no other roadmap states ECH, PFH, orbit sets or the ECH index.
Source independence: 12 passages compared with 7 sources, none shared beyond formulas and forced lists of conditions; largest share Hut09, 67 of 247 locators; contents compared with Hut09: independent (its §§2.1–2.8 and 4.1–4.5 are spread over Layers 1–4 in another order, forced by 3.3 needing 2.1, 3.1, 3.2; Layers 5–8 rest on other sources).
Research link: Colin–Ghiggini–Honda (CGH1–CGH3, 2024), Heegaard Floer homology equals ECH through open books; Cristofaro-Gardiner–Humilière–Seyfaddini (2024), the simplicity conjecture by PFH spectral invariants; ECH capacities (Hutchings, HutLN §1.5). Rests on the README's Downstream consumers and on CGH1 §1, CGHS §1, HutLN §1.5 as read.

## Not verifiable

- The holomorphic-curve analysis that the README cites as hypotheses (`∂² = 0`, existence of regular `J`, independence of `J`, invariance) was checked at its locators only.
- The published numbering of CGH0–CGH3 was not checked; the README uses the arXiv numbering and says so.
- The LT12, HS05 and HS06 locators of 5.3 and the Conventions were not reopened this round (5.3 is outside this round's sample).

## Source issues

- **Misprint** in CGH0 at Remark 4.3.2, p. 18: the source says the Morse–Bott ECH index is the limit of the indices for the perturbed forms as the parameter tends to `1`; it should be as it tends to `0`, by (P4) of §4.1; affects nothing.
- **Misprint** in CGH1 at §3.1, p. 16: the source says that a Reeb field parallel to `∂_t` forces `dβ_t/dt = −d_S f_t`; it should be `dβ_t/dt = d_S f_t`, since contracting its displayed `dα` with `∂_t` gives `dβ_t/dt − d_S f_t`; affects nothing.
- **Misprint** in HutLN at §3.8, p. 46: the source defines `K_η` by counting pairs `(C, y)` with `y` ranging over `Y`; it should range over the path `η`, since every index-one curve meets `{0} × Y` along a curve; affects nothing.
- **Error** in Hut02 at §2.1 and (7), pp. 9–10: the source states the convention `τ₂ − τ₁ = deg(τ₁ ∘ τ₂⁻¹)`, but (7) and Lemma 2.5(b) hold for the opposite one (Hut09, footnote 5); it should state the convention its formulas use; affects a stated result.

## For the human reviewers

- none
