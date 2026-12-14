# Review of MathematicalBilliards (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 267 changed lines since `c5d46a6`. It is accepted with no finding: every added or changed passage (§§4.5, 5.7 and 10.6–10.13, the §10.1 Check, the §10.2 sentence, Layer 11's Dependencies, the build guide, Scope and supplier contracts) holds on every instance tried, with its Checks and examples recomputed and its library names, cross-roadmap citations and ownership checked, and the new suppliers ComplexManifolds and ComplexKahlerGeometry are on `main` and state what §10.12 uses. There are four small corrections, none blocking (two on the description, one on the new sections' lack of sources, one on untouched text), and no format notes. One point is left for the human reviewers: the new sections' wording could not be compared with MasurTabachnikov2002, the flat-surface source closest to them.

## C01 — The description does not say that MathematicalBilliards gains two supplier roadmaps

A reader following the dependency graph or the merge order has to know when a roadmap on `main` takes on new suppliers. The head adds `### From TauCetiRoadmap.ComplexManifolds` (§§7.2, 7.5) and `### From TauCetiRoadmap.ComplexKahlerGeometry` (§4.1) to the supplier contracts, both consumed by §10.12's `*Needs:*` line, and §10.11 now also consumes GeometricTopology §1.7. The description's MathematicalBilliards bullet under "Notes for review" mentions only the §10.1 Check and Layer 11's Dependencies. One sentence would fix it: "MathematicalBilliards §10.12 adds ComplexManifolds (§§7.2, 7.5) and ComplexKahlerGeometry (§4.1) as suppliers, and §10.11 consumes GeometricTopology §1.7."

## C02 — The description understates the theorems that MathematicalBilliards Layer 10 gains

The description says "theorems that a definition needs in order to be well defined or to identify two sets are stated as targets, listed under the open points", and for this roadmap the open points list only §10.12's sign of a closed path and its measure. But the head also asks for proofs of:

- §10.10: every cylinder of a half-translation surface with `Σ_X ≠ ∅` lies in a unique maximal cylinder, whose frontier is made of finitely many saddle connections.
- §10.12: the equivalence of a translation atlas, trivial signs `ε_γ` and `q = ω ⊗ ω`, and the two inverse constructions between half-translation structures and quadratic differentials with at most simple poles.
- §10.13: the covering statement for `X̃` and the injectivity of `H₁(X ∖ Σ_X; ℤ_X) → Γ_X` when every `n_p` is odd.
- §10.6: the evenness criterion and the cone-disc area.

One line under the open points would fix it: "MathematicalBilliards also states as targets the maximal-cylinder theorem (§10.10), the dictionary between half-translation structures and quadratic differentials with at most simple poles (§10.12), and the covering and injectivity statements of §10.13."

## C03 — The ten new sections cite no source, and do not say that their statements are the roadmap's own

Every older unit of the README either gives a locator or says that the statement or route is made here (§10.1: "the characterisation is proved here"; §10.5: "the route below through an action of `ℂ` is the construction here"). Sections 4.5, 5.7 and 10.6–10.13 do neither. The only source keys on the added lines are the two older ones on the §10.2 line. So a reader cannot tell which statements are standard, for instance §10.12's dictionary and §10.10's maximal-cylinder statement, or where to check them. Two remedies would work, and either would do:

- Cite the standard statements at a locator. MasurTabachnikov2002, which §§10.2 and 10.5 already cite for flat structures, is the natural candidate, but its text could not be read here, so the locator is the author's to give.
- Add one clause per section saying that the statement and route are the roadmap's own.

## C04 — Untouched text: README, 38 locators give line numbers of a text extraction rather than of the published sources

Each of these locators ends in "lines N–M": 15 for BialyMironov2022, 11 for Herman1983, 7 for ChaikaForni2026 and 5 for Hochman2012. For example, §§10.1 and 10.2 have "ChaikaForni2026, Section 2, p. 5, lines 168–176" and §1.5 has "BialyMironov2022, Section 2, p. 4, lines 159–164". Neither arXiv paper prints line numbers. These are positions in a text extraction (in ChaikaForni2026's, "line 168" is the first line of Section 2 on printed page 5), so a reader holding the paper cannot find them. In a separate pull request, drop the "lines N–M" parts and keep the section, page and theorem numbers. The §10.2 instance stands on the line this pull request extends, but the change did not touch the locator.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result | Change |
|---|---|---|---|---|---|
| §4.5 wandering open set; non-injective case | `f = \|x\|`, `U = (−2, −1)`; rotation by `1/2`, `U = (0, 1/4)` | `fⁿ(U) = (1, 2)` for all `n ≥ 1`, disjoint from `U` | `f(U) = f²(U)`; rotation: `f(U) = (1/2, 3/4)`, `f²(U) = U` | wandering but images not disjoint; `n = 1` test insufficient | none |
| §4.5 API: complement of non-wandering set | `−3/2` for `\|x\|` | `V = (−2, −1)` misses all `fⁿ(V)` | every open `W ∋ −3/2` has `3/2 ∈ f(W) ∩ f²(W)` | definition choice justified | none |
| §4.5 rotation Check | `α` arbitrary, arc of radius `ε`, `N > 1/ε` | `N + 1` points `jα` in `N` arcs | some `1 ≤ n ≤ N` with `nα` within `1/N < ε` of `ℤ` | no wandering open set | none |
| §5.7 map case and time reversal | circle table, `F = δ`, `U = {0 < δ < π/2}` | `F ∘ I = π − δ` | first integral on `I(U) = {δ > π/2}`; holds via `I∘T = T⁻¹∘I`, no invariance needed | true | none |
| §5.7 regularity on non-open `S` | `S = {0 < δ ≤ π/4}` | `d cos δ = −sin δ dδ ≠ 0` on `S` | `d(δ − π/4)² = 0` on `δ = π/4` | Check true | none |
| §5.7 rational first integral, non-constancy | lines through `[1:0:0]`; `P/Q = y/z`, `x/z`, `z/z` | `y/z = c` on `[x:c:1]` | `x/z` takes `0, 1` on one leaf; `z/z ≡ 1` excluded | `int W ∩ U_Q ≠ ∅` gives `P = cQ` iff constant | none |
| §5.7 annulus `1 ≤ x² + y² < 4` | `P = x² + y²`, `Q = z²` | value `c` on circle `c` | `W ⊆ U_Q` (`z = 1`); degree `2` both | Check true | none |
| §10.1 Check, §10.2 sentence | `z ↦ −z`; `n_p = 2k_p` | `−z ∈ G±` | `(2/n)φ^{n/2} = φ^k/k`; octagon `k = 3`, `n = 6`, `6π` | consistent | none |
| §10.6 cone-disc area | general `n`; `n = 2k`; pillowcase `n = 1` | `∫_{\|w\|<r} \|w\|^{n−2} = 2πrⁿ/n`; `πr^{2k}/k` | §10.3 value `πr^{2k}/k`; pillowcase `4πr/2 = 2πr` | agrees | none |
| §10.6 translation atlas iff even `n_p` | loop around `p` | continuation multiplies branch by `(−1)^n` | `ε` constant along the loop, so `n` is even; `ηφ`, `η^k = −1`, fixes sign | true | none |
| §10.6 Klein-bottle Check | `g(z) = conj z + 1/2`, `t(z) = z + i` | `g² = z + 1`, `gtg⁻¹ = t⁻¹` | `conj z + c` fixed-point-free iff `Re c ≠ 0`; here `m + 1/2` | free, non-orientable | none |
| §10.7 Checks | torus marked at `{0, 1/2}`; `z ↦ −z` | `z + 1/2` swaps `0` and `1/2` | `−z` reads `−z + c` in charts | not label-preserving; not a translation equivalence | none |
| §10.8 periods of marked tori | `f(x, y) = x + τy`, twist `(x + y, y)` | periods `1`, `τ` | after the twist: `1`, `1 + τ` | markings separated | none |
| §10.8 cocycle on 2-simplices | `∂σ = d₀ − d₁ + d₂` | `d₂ · d₀ ≃ d₁` relative to endpoints | `hol(∂σ) = 0` | relative class well defined | none |
| §10.9 saddle connections of marked torus | `p + qi`; `(2, 0)` | interior meets `ℤ + iℤ` iff `gcd(p, q) > 1` | `[0, 2]` meets `1` | `gcd = 1` exactly | none |
| §10.10 octagon cylinders | side `1`, `s = 1/√2` | widths `(1 + 2s − 2u) + (1 + 2u) = 2 + √2`; `1 + √2` | heights `1/√2`, `1`; moduli `(√2 − 1)/2`, `√2 − 1`; areas `1 + √2` each | sum `2(1 + √2)` | none |
| §10.10 pillowcase cylinder | `[x + iy]` on `C_{2,1}` | `Im(−z) ∈ (1, 2)` mod `2`: injective | `[x + i] = [−x + i]`: boundary runs twice over length `1` | frontier length `2` | none |
| §10.10 non-compact `Y = (ℂ/ℤ) ∖ {[0]}` | bands `a < Im z < b` | containing `(0, 1)` forces `a = 0`, `b ≥ 1` | no maximal band | Check true | none |
| §10.10 uniqueness route | half-turn `(x, y) ↦ (−x + a, y₁ + y₂ − y)` | fixed point at height `(y₁ + y₂)/2` | map not locally injective there; translation gives a torus with `Σ = ∅` | route sound | none |
| §10.11 cell counts | torus marked; octagon; pillowcase | `F = 4g − 4 + 2V`, `E = 6g − 6 + 3V` | `(1, 3, 2)`, `(1, 9, 6)`, `(4, 6, 4)`; `χ = 0, −2, 2` | true | none |
| §10.12 local normal form | `g = z^m u`, `m ≥ −1` | `((m+2)/2)∫₀^z √g = z^{(m+2)/2} Σ a_k (m+2)/(m+2+2k) z^k` | `v(0) = a₀ ≠ 0`; `m = −1` converges | cone chart with `n = m + 2` | none |
| §10.12 pillowcase pole and sign | `w = z²/4` | `dz² = 4dw²/z² = dw²/w`; area `2πr` | chart continued along half-circle returns as `−ψ`: `ε = −1` | true | none |
| §10.12 `n = ord + 2` | `q = ω ⊗ ω`, `ord ω = m`; `q = z dz²` | `n = 2m + 2`, `k = m + 1`; `ζ = (2/3)z^{3/2}`, `n = 3` | wrong rule `ord + 1` gives `π` at a regular point | Check discriminates | none |
| §10.12 recovery up to `η` | torus marked at `0`, `n = 2` | `w^n = φ^n` | cone charts `z`, `−z` give two structures, `η = −1` | true | none |
| §10.13 period of a cylinder | `â = [γ̂] − [ν∘γ̂]` | `hol(â) = cθ − (−cθ) = 2cθ` | `Z = cθ`; pillowcase `±2` | true | none |
| §10.13 injectivity for odd `n_p` | circle with monodromy `−1` | twisted `H₁ = ker(2) = 0` | `H₀ = ℤ/2` | exact sequence gives injectivity | none |
| §10.13 pillowcase rectangle | `[0, 2] × [1/2, 1]` | vertical sides `[iy] = [2 + iy]` cancel | top runs along saddle connection there and back | `[γ] = 0` in `H₁(X)`, `H₁(X, Σ)`; `Z ≠ 0` | none |
| Layer 11 Dependencies | `*Needs:*` of §§11.1–11.4 | cite §10.2, §10.3, §10.4 only | "Layers 7–9; §§10.2–10.4" | covers them | none |
| §10.12 vs ArithmeticDynamics §3.16 | `dz²/(z(z−1)(z−λ))` at `∞` | `w = 1/z`: `w⁻¹ dw²` | simple pole; density `\|g\|` equals §3.16's mass integrand | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.12 | ComplexManifolds §7.2 | yes, on main | yes: tensor products and tensor powers of holomorphic bundles | supplier, on main |
| §10.12 | ComplexManifolds §7.5 | yes, on main | yes: canonical bundle, identified with alternating maps of degree `n` | supplier, on main |
| §10.12 | ComplexKahlerGeometry §4.1 | yes, on main | yes: holomorphic sections with local frame, transition, restriction | supplier, on main |
| §10.11 | GeometricTopology §1.7 | yes, on main | yes: classification, genus `(2 − χ − b)/2` | supplier already listed |
| §4.5 | ArithmeticDynamics §2.28a | yes, this head | yes: wandering Fatou components, distinct successive components | prose contrast, not a need |
| §5.7, Scope | DGFloer §6.0, item *First integrals* | yes, on main | yes: `df(X) = 0` iff constant along integral curves | prose |
| §5.7, Scope | SymplecticGeometry/IntegrableSystems Convention 4 | yes, main and head | yes: `{g, f} = 0`, `TauCeti.SmoothTwoForm.IsFirstIntegral` | prose |
| §10.8 | TeichmullerGeometry §0.4 | yes, on main | yes: marking `m : Σ → X`, same direction | prose |
| §10.12 | ArithmeticDynamics §3.16 | yes, main and head | yes: rational `q dz²`, mass for simple poles on bounded `U` | prose |
| §10.13 | DifferentialGeometry 2.4 | yes, on main | yes: the orientation double cover | prose contrast |

- Previous review of this folder: no finding left open, nothing to re-check.
- Change: 1 file, 253 insertions and 14 deletions; 0 layers or items removed or renumbered; the new ids 4.5, 5.7 and 10.6–10.13 were free at the merge base and cited nowhere on `main`; 0 changes outside the pull request's own folders.
- Library declarations opened at the pins: 20 Mathlib and 24 Tau Ceti. All exist and match their supplier contracts (`Homeomorph.applyMulAction`, `TauCeti.smulGroupoid_le`, `TopPair.singularCohomology`, `IsCoveringMap.signLocalSystem`, `IsCoveringMap.signHomologyToCover`, `TauCeti.eulerChar_eq_cwEulerChar` and the others).
- Cross-roadmap citations resolved: 10 citations in 9 roadmaps (table above); 0 broken.
- Automatic checks all passed; the only note, the bare `import Mathlib`, is unchanged. Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- `Suggested.lean` is unchanged and elaborates: exit 0, 9 `sorry` warnings only. Its 18 elaborated signatures were compared with the README, and no binder is lost.
- Seeded sample: the targets in changed text (§§4.5, 10.6, 10.8) carry no locator. Three untouched locators were checked against the cached texts and support their claims: §5.2 (Herman1983, Appendice, printed p. 41), §10.3 (ChaikaForni2026, p. 3) and §§1.5, 2.1, 2.4 (BialyMironov2022 §2, p. 4).

Overlap check: read CircleHomeomorphismsAndDenjoy, IntegrableSystems, ClassicalErgodicTheory, HyperbolicDynamicsAndThermodynamicFormalism, TeichmullerGeometry and HardSphereDynamicsAndKineticLimits; nothing shared. TeichmullerGeometry uses quadratic differentials only as sections of `K_X^⊗2`, a bundle owned by ComplexManifolds. Poisson and infinitesimal first integrals belong to IntegrableSystems and DGFloer, and §5.7 is a stated variant of them. Fatou wandering domains belong to ArithmeticDynamics §2.28a, a different notion, and CircleHomeomorphismsAndDenjoy uses wandering intervals only inside proofs.

Source independence: changed passages only. 7 passages were compared with 3 sources (ChaikaForni2026 pp. 3, 5, 30; Herman1983 I.3.4.3 and Appendice; BialyMironov2022 §2), and none shared wording; the changed passages add no locator. The arrangement was not compared, since no layer was added, removed or reordered. Largest share: BialyMironov2022, 16 of 90 locators.

Research link: §§10.8–10.10 define the holonomy, saddle connections and cylinders that Chaika–Forni (2020) use in proving weak mixing of polygonal billiards (ChaikaForni2026 §2, p. 30); the README's Downstream consumers name roadmaps on their theorem and on Kerckhoff–Masur–Smillie (1986) as consumers of Layer 10. This rests on the README and ChaikaForni2026.

## Not verifiable

- MasurTabachnikov2002, settled as uncertified: not readable, so the new flat-surface sections could not be compared with it.
- The description's account of its process (second readers, repair rounds): process history, not checkable against the head.

## Source issues

- none

## For the human reviewers

- Not tested: §§4.5, 5.7 and 10.6–10.13 cite no source. Their wording was compared only with passages of ChaikaForni2026, Herman1983 and BialyMironov2022. MasurTabachnikov2002, the text closest to §§10.6–10.12, is uncertified and was not read.
