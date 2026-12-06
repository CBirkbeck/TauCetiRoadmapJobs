# Review of SchemeAndStackFoundations (pull request #3798 at 2277dec)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 645 changed lines since `d1266a8`. It checks the new §§0.9a–0.9b and their 26 Lean declarations, the Layer 0 table row and the corrected *Needs:* name in §0.8, against the sources, the pinned libraries and the roadmaps they cite. Four findings block. `goodLocus_constructible` is false as written in Lean because it drops quasi-separatedness. The route for the locus of fibres smooth of relative dimension `d` fails for non-flat morphisms. `hasGoodReduction_of_model` states its conclusion in HyperellipticCurves' notion, and HyperellipticCurves already consumes this roadmap. The claim that a good set is "cofinite exactly when the generic fibre is good" fails over a discrete valuation ring. There are also four small corrections and three format notes. Nothing is left for a human to decide.

## R01 (P1) — `goodLocus_constructible` is false without quasi-separatedness, which the README and the docstring assume but the Lean signature drops

Anyone who proves this theorem as stated is asked to prove something false. The README (line 1429) and the docstring (`Suggested.lean`, line 173) both say "of finite presentation", and EGA IV₃, Théorème 9.7.7 (p. 79) assumes "présentation finie", which includes quasi-separatedness. The signature at line 177 only has `[LocallyOfFinitePresentation q] [QuasiCompact q]`. Here is a counterexample. Let `A = k[x₁, x₂, …]`, `S = Spec A`, `𝔪 = (x₁, x₂, …)` and `U = S ∖ {𝔪}`, and let `X` be two copies of `S` glued along `U`. Then `q : X → S` is a local isomorphism, hence locally of finite presentation, and it is quasi-compact, since `X` is covered by two affines. Over `s ∈ U` the fibre is `Spec κ(s)`, while over `𝔪` it is two copies of `Spec κ(𝔪)`. So for `d = 0` the set in the conclusion is exactly `U`. On every basic open `D(g) ∋ 𝔪`, the set `U ∩ D(g)` is not quasi-compact, because `𝔪 A_g` is not the radical of a finitely generated ideal. A constructible open of an affine scheme is quasi-compact, so `U` is not `Topology.IsLocallyConstructible` (Mathlib, `Topology/Constructible.lean`) at `𝔪`.

The repair is to add `[QuasiSeparated q]` to `goodLocus_constructible`. The other new statements need no change: `finite_setOf_not_good` has a Noetherian base, and `exists_nonempty_open_fiber_nonempty_iff` and `dense_iUnion_image_fiber` are true without it, because Stacks, Morphisms, Lemma 29.23.2 (054J) asks quasi-separatedness of the target only.

## R02 (P2) — The route for the locus where `𝒳_s` is smooth of relative dimension `d` is false when `q` is not flat

An implementer who follows this route will prove a wrong set equal to the locus. In the paragraph on constructibility of the good locus (lines 1436–1439), `W` is the open set where `q` is smooth and `W_e` the part of relative dimension `e`. The README then says that the set is the smooth-fibre locus minus the images of the `W_e`, `e ≠ d`. Take `𝒳 = Spec k[t, x]/(tx) → S = Spec k[t]`. Both fibres are smooth: `𝒳₀ = 𝔸¹` and `𝒳_s = Spec κ(s)` for `s ≠ 0`. Since `q` is not flat at any point over `t = 0`, `W = W₀ = {t ≠ 0}`. For `d = 0` the README's formula therefore gives all of `S`, but `𝒳₀ = 𝔸¹` is not smooth of relative dimension `0`. The statement itself is true.

A correct route uses `U_n = {x : dim_x 𝒳_{q(x)} ≤ n}`, which is open and retrocompact for `q` locally of finite presentation (Stacks, Morphisms, Lemmas 29.29.4 (02FZ) and 29.29.6 (02G0)). The set is then the smooth-fibre locus minus `q(U_{d−1} ∪ (𝒳 ∖ U_d))`, and that image is locally constructible by Chevalley. Replacing the sentence about `W_e` by this one repairs the route.

## R03 (P2) — `hasGoodReduction_of_model` states its conclusion in HyperellipticCurves §3.5's notion, but HyperellipticCurves consumes this roadmap, so two roadmaps on main cite each other

This sets up a two-way supply between two roadmaps on main, and the dependency check cannot see it because §0.9a's *Needs:* line (line 1525) does not list HyperellipticCurves. Lines 1381–1384 conclude "so `X` has good reduction at `𝔭` in the sense of HyperellipticCurves §3.5". HyperellipticCurves takes the Weil bound of this roadmap's §5.11 into its §5.5, and §§5.1, 5.3 and 5.6 into its Layer 5 (its supplier contracts, "From the scheme, stack, cohomology and intersection foundations roadmap"). Moreover, HyperellipticCurves §3.5 defines HasGoodReduction for an integral hyperelliptic model of genus at least 1, by `v(Δ_min) = 0`, not for a variety `X`. It also proves there that this is equivalent to having a smooth proper model with the given generic fibre. The comparison announced at line 1336 is therefore that roadmap's own theorem.

The repair is to end the first clause at "the base change of the model to `R_𝔭` is a smooth proper model of `X`", and say in one clause that HyperellipticCurves §3.5 identifies this with its HasGoodReduction for hyperelliptic equations. The Weierstrass clause, which uses Mathlib, can stay.

## R04 (P2) — "Cofinite exactly when the generic fibre is good" is false over a Dedekind domain with finitely many primes

The sentence is false at the generality it states, and §0.9a itself works over the discrete valuation rings `R_𝔭`. Line 1442 says that for `R` Dedekind the set of good primes "is finite or cofinite, and cofinite exactly when the generic fibre is good". Take `R = ℤ_(p)` and `𝒳 = Spec 𝔽_p`, the closed point. The fibre over `𝔪` is `Spec 𝔽_p`, which is smooth of relative dimension `0` and geometrically integral. The generic fibre is empty, so it is not geometrically integral. The good set is `{𝔪}`. That set is cofinite in the two-point space `Spec R`, yet the generic fibre is bad.

The repair is: "contains the generic point exactly when the generic fibre is good, and is then cofinite".

## C01 — Mathlib's `WeierstrassCurve.HasGoodReduction` is a property of a minimal equation, not of the curve

Lines 1333–1336 identify absolute good reduction, the existence of a smooth proper model, with Mathlib's `WeierstrassCurve.HasGoodReduction` for Weierstrass equations. At the pin that class extends `IsMinimal R W` (`Mathlib/AlgebraicGeometry/EllipticCurve/Reduction.lean`). Take `y² + y = x³ − x` (Δ = 37) and rescale it by `u = p` to `y² + p³y = x³ − p⁴x`, with Δ = `p¹²·37`. For `p ≠ 37` this equation is not minimal, so the predicate fails, although the curve has good reduction. The Weierstrass clause of `hasGoodReduction_of_model` handles minimality correctly. Only the sentence at 1333–1336 needs to change, to "is Mathlib's `WeierstrassCurve.HasGoodReduction` of a minimal equation (`W.minimal R`)".

## C02 — EllipticSurfacesAndUniruledness §2.4 does not cite the two density theorems

Line 1630 says that EllipticSurfacesAndUniruledness §2.4 "cites `dense_iUnion_image_fiber` and `dense_iUnion_curves` here". At that roadmap's open head, §2.4 ("Generic-point rigidity") cites only this roadmap's §0.9, and it concludes through its own §2.1 family criterion. No file of that roadmap names either theorem. The repair is to drop the relative clause, or to say "the density step such a family argument uses".

## C03 — The hypersurface comparison is an equality of schemes, which cannot carry statements over `Spec R`

`projectiveHypersurface_eq_projectiveCompleteIntersection` (`Suggested.lean`, line 319) states `projectiveHypersurface hF = projectiveCompleteIntersection …` as schemes. An attempt to derive `smoothOfRelativeDimension_projectiveHypersurface` from the complete-intersection theorem by rewriting with it fails ("motive is not type correct"), because the `Over (Spec R)` instance depends on the ideal. So the comparison does not connect the hypersurface theorems to the complete-intersection ones, which their docstrings present as their `c = 1` cases. Would you state the comparison as `hypersurfaceIdeal hF = completeIntersectionIdeal _`, along which both the scheme and its structure morphism rewrite, or as an isomorphism over `Spec R`?

## C04 — The description's supplier sentence is incomplete

The description says "Suppliers are §§0.7–0.9 of the same roadmap, Mathlib's …, and Tau Ceti's projective plane curves, `Proj` of polynomial quotients and nonsingular-hypersurface irreducibility; terminology is aligned with … HyperellipticCurves §3.5". This leaves out §0.3, §2.6 (`projectiveSpace_cohomology`), and Tau Ceti's Jacobian and hypersurface smoothness lemmas and common-zero dimension theorem. It also leaves out that `hasGoodReduction_of_model` concludes in HyperellipticCurves' notion (R03). Nor does it say that the text names two roadmaps that are still open pull requests, EllipticSurfacesAndUniruledness and GeometricTopologyPartII, as users. Suggested text: "Suppliers are §§0.3, 0.7–0.9 and 2.6 of the same roadmap, … and Tau Ceti's projective plane curves, `Proj` of polynomial quotients, submersive-presentation and hypersurface smoothness, the common-zero dimension theorem and nonsingular-hypersurface irreducibility. The text mentions EllipticSurfacesAndUniruledness and GeometricTopologyPartII, both open, as users of §0.9b."

## N01 — Line numbers after library file paths will drift

Nine references give a Tau Ceti file with a line number: `PolynomialQuotient.lean:57`, `PlaneCurve/Basic.lean:101`, `Jacobian.lean:42`, `Hypersurface.lean:71`, `Smooth.lean:92`, `CommonZero.lean:70` and `:183`, `Genus.lean:135` and `Dominant.lean:90` (lines 1450–1624). Give the declaration and its file only.

## N02 — The new suppliers are not in `## Exact supplier contracts`

§0.9a–0.9b consume Tau Ceti's `projectivePlaneCurve`, `projectivePlaneCurve.genus_eq`, `irreducible_of_isHomogeneous`, `MvPolynomial.exists_ne_zero_forall_aeval_eq_zero`, the Jacobian and hypersurface smoothness lemmas, `Proj.isPullback_baseChange` and `Scheme.Hom.genericPoint_eq_of_isDominant`. They also consume Mathlib's `Scheme.Hom.isConstructible_image` and `WeierstrassCurve.HasGoodReduction`. The contracts section, which lists other sections' Tau Ceti suppliers by name, does not mention them.

## N03 — Two letters are reused within the new text

`K` is the fraction field in the conventions but an arbitrary extension of `k` in `SmoothnessCertificate.nonsingular` (line 1465, and the Lean binder at line 219). `S` is the dense parameter set and then the surface in `Φ : ℙ¹ × T → S` (line 1629).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `finite_compl_of_isOpen` | `R` a field; `R = ℤ`, `U = D(6)` | field: `Spec = {η}`, `Uᶜ = ∅`; `ℤ`: `Uᶜ = {(2),(3)}` | holds | none |
| `exists_nonempty_open_fiber_nonempty_iff` | `Spec ℤ[1/2] → Spec ℤ`, `E` all; non-quasi-separated `X` | `E_η ≠ ∅`, `E_(2) = ∅`, `U = D(2)`; 054J needs target qcqs only | holds | none |
| `finite_setOf_not_good` | `R` a field; Fermat `d` over `ℤ` | field: set empty; Fermat: bad set `{p ∣ d}`; Noetherian base gives quasi-separated | holds | none |
| `goodLocus_constructible` (Lean) | two copies of `Spec k[x₁,x₂,…]` glued off `𝔪`, `d = 0` | fibres: 1 point over `U`, 2 over `𝔪`; good set `U`, not quasi-compact near `𝔪` | false | R01 |
| Route for the relative-dimension-`d` locus | `k[t,x]/(tx)`, `d = 0` | `W = W₀ = {t≠0}`; formula gives `S`; `𝒳₀ = 𝔸¹` has dimension 1 | false | R02 |
| "Cofinite exactly when generic fibre good" | `R = ℤ_(p)`, `𝒳 = Spec 𝔽_p` | good set `{𝔪}`, cofinite in `{η, 𝔪}`; generic fibre empty | false | R04 |
| `good_primes_of_finiteType` | `ℤ[t]`, `U = D(t)`; `R = ℤ` | `(p, t−1) ∈ U`, residue field `𝔽_p`; for `ℤ`, `𝔪 = (p)` | holds | none |
| `jacobianMinor`, `SmoothnessCertificate` | `c = 0`; `c = 1` | `c = 0`: 0×0 determinant `= 1`, certificate `N = 1, m = 0`; `c = 1`: minors `= ∂F/∂X_j` | as intended | none |
| `SmoothnessCertificate.nonsingular` | Fermat cubic, `φ : ℤ → 𝔽₅` | `φ(3) ≠ 0`; at `b_i ≠ 0`, `∂F/∂X_i(b) = 3b_i² ≠ 0` | holds | none |
| `exists_smoothnessCertificate` | `X₀X₁` (`n = 1`); `c > n + 1` | `X₀ = ∂F/∂X₁` gives `N = 1`; no minors, so the hypothesis forces no common zero | holds | none |
| `smoothOfRelativeDimension_projectiveCompleteIntersection` | conic `X₀X₁−X₂²` and line `X₂`; constant unit `F` | minors `±X₀, ±X₁`, `N = 1`: two points, relative dimension 0; `F = 1`: empty | holds | none |
| `geometricallyIntegral_projectiveCompleteIntersection_map` | conic and line (`c = n`); `X₀X₁` (`n = 1`); quadrics mod 5 | first two disconnected, excluded by `c < n`; `(1:i)` distinct mod 5, genus 1 | holds | none |
| `smoothReduction_iff_certificate` | `F = 2`, `n = 1`; `F = 2X₀` | at (2): `ℙ¹` is not relative dimension 0, and no odd `N` exists; at (3): empty, and `N = 2` works | holds | none |
| `projectiveHypersurface_eq_projectiveCompleteIntersection` | rewrite a smoothness statement through it | `rw`: motive not type correct; `simp` leaves `Proj` goal; `congr; ext; simp` times out | true, unusable | C03 |
| `smoothOfRelativeDimension_projectiveHypersurface` | `n = 0`, `F = X₀` over `ℚ` | certificate from `∂F = 1`; `Proj ℚ[X₀]/(X₀) = ∅`, smooth | holds | none |
| `geometricallyIntegral_projectiveHypersurface_map` | Fermat, `n = 2`, `p ∤ d` | smooth irreducible plane curve, genus `(d−1)(d−2)/2` | holds | none |
| `finite_setOf_disjoint` | lines `x = c` in `𝔸²`, `U = {x≠0}`; `Z i = univ` | only `c = 0` misses `U`; `univ` meets every nonempty `U` | holds | none |
| `dense_iUnion_maximal` | `𝔸² ⊔ 𝔸²`; lines `x = y = c` in `𝔸³` | `hmax` fails (first copy); lines lie in plane `x = y` | holds | none |
| `dense_iUnion_of_topologicalKrullDim` | `dim X = 0`; `𝔸²` with lines | `⊥ + 1 ≠ 0`, so no `Z i` exists; `1 + 1 = 2` | holds | none |
| `dense_iUnion_curves` | `𝔸²_k`, lines `x = c` | `NoetherianSpace X` not inferred (probe), so not one tactic; statement true | holds | none |
| `dense_iUnion_image_fiber` | `π = Φ = id` on `𝔸¹_ℚ`, `S = ℤ` | fibres: integer points, infinite closed points of a curve: dense | holds | none |
| `infinite_setOf_inter_nonempty` | `ι` finite | `F = univ` gives `Dense ∅`, so `X` is empty; `U` nonempty impossible | holds | none |
| `hasGoodReduction_of_model` | `y²+y=x³−x` over `ℤ[1/37]` | `Δ = 64 − 27 = 37`; minimal, good at `p ≠ 37` | holds; cites HyperellipticCurves | R03 |
| Mathlib predicate sentence | same curve rescaled by `u = p` | `Δ' = p¹²·37`, not minimal, predicate false; curve good | sentence false | C01 |
| Check: Klein quartic | `(1,2,4)` mod 7 | `F = 98`, `∂x = 70`, `∂y = 49`, `∂z = 56`, all `≡ 0` | true | none |
| Check: diagonal quadrics | `p = 2, 3, 5` | mod 2 partials vanish; mod 3 `4 ≡ 1`; mod 5 differences 1, 2, 3 nonzero | `√𝔡 = (6)` | none |
| Check: affine conic | expand | `4x² − 4x − (4x² − 4x + 1) = −1` | true | none |
| Check: Fermat, `d = p` | char `p` | `(X₀+X₁+X₂)^p = ΣX_i^p`, all partials zero | `√𝔡 = √(d)` | none |
| `model_inherits`, `exists_good_model` | Situation 32.8.1 hypotheses | models of finite presentation over `R_f` give qcqs `S₀, X₀, Y₀`; each lemma's finiteness hypothesis met | holds | none |
| `goodReduction_morphism` (dominance) | non-flat `𝒴` | `η_Y` maximal in `𝒴`, closure a component; open `V` exists | holds | none |

- Source locators of the change read in the source: 30 Stacks tags (Limits 32.2.1, 32.8.2–32.8.16, 32.10.1, 32.13.1, 32.18.2, 32.18.4; Morphisms 29.23.1–29.23.3; More on Morphisms 37.27.7, 37.28.6, 37.30.1, 37.30.3; Topology 5.9.2, 5.15.15, 5.18.5) and EGA IV₃ 9.7.7 (p. 79) and 9.9.4 (p. 93). In addition, 29.29.4 and 29.29.6 were read for the repair in R02.
- Mathlib declarations opened at the pin: 12 (`GeometricallyIntegral`, `IsConstructible`, `IsLocallyConstructible`, `Scheme.Hom.fiber`, `fiberToSpecResidueField`, `isConstructible_image`, `WeierstrassCurve.HasGoodReduction`, `Ideal.finite_factors`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, `finite_of_finite_type_of_isJacobsonRing`, `Dense.inter_open_nonempty`, `MvPolynomial.funext`).
- Tau Ceti declarations opened at the pin: 12 (`Proj.isPullback_baseChange`, the `IsProper` instance of `PolynomialQuotient.lean`, `projectivePlaneCurve` and `.ideal`, `.smoothOfRelativeDimension`, `.genus_eq`, `.genus_kleinQuartic`, `exists_ne_zero_forall_aeval_eq_zero`, `irreducible_of_isHomogeneous`, `isStandardSmoothOfRelativeDimension_localizationAway`, `locally_isStandardSmoothOfRelativeDimension_quotient`, `genericPoint_eq_of_isDominant`, `forall_exists_aeval_pderiv_kleinQuartic_ne_zero_iff`).
- Cross-roadmap citations resolved: HyperellipticCurves §3.5 and SieveMethodsAndPrimePatterns §5.4 (main); EllipticSurfacesAndUniruledness §2.4 and GeometricTopologyPartII Layer 3, §§4.6 and 7.5 (open heads). Within this roadmap: §0.3, §0.7 `fibre_dimension_formula`, §0.8 `generic_fibre_spreading` and `fibre_locus_constructible`, §0.9 `finite_presentation_limits` and `spreading_out_models`, and §2.6 `projectiveSpace_cohomology`, whose *Needs:* are §§0.3–0.4, so there is no cycle.
- Automatic checks: all passed. Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)` (it does not see the edge of R03, which is on no *Needs:* line).
- Elaboration of `Suggested.lean` with `lake env lean`: 67 `sorry` warnings, nothing else. The elaborated types of the 26 new declarations were compared with the README: only `goodLocus_constructible` differs (R01).
- One-tactic probes (6): none closes. The probe of the hypersurface comparison gave C03.
- The overlap with the other open revision of this roadmap is not caused by this change. Its head conflicts with `d1266a8` and with current `main` in the same hunks ("How to read the build", supplier contracts), while the Layer 0 table row merges cleanly. The description's claim of no overlap holds.
- Overlap check: read EtaleCohomologyFoundations, AlgebraicModuliForArithmeticGeometry and its Part II, QuasicoherentSheavesOnPrestacks, SchemeKTheoryOperations, StackPointsAndResidualGerbes, PurityForFlatCohomology and VirtualFundamentalClassPartII. Shared objects: spreading out (owner this roadmap §§0.8–0.9, cited by AlgebraicModuliForArithmeticGeometry and AdicSpacesPartIV); complete intersections in `ℙⁿ` (PurityForFlatCohomology §7.8 owns their Picard groups over a field, and this roadmap their smoothness and integrality, with no common target; EtaleDualityAndPerverseSheaves §4.7 requires the smooth complete-intersection family from this roadmap). Nothing has two owners.

Source independence: changed passages only; 37 passages compared with 2 sources (Stacks Project chapters 5, 29, 32 and 37; EGA IV₃): the 32 verified locators and the route of `finite_setOf_disjoint`, the Chevalley route of `exists_nonempty_open_fiber_nonempty_iff`, and the docstrings of `finite_setOf_not_good`, `goodLocus_constructible` and `geometricallyIntegral_projectiveCompleteIntersection_map`. No wording is shared. The list of eighteen properties in `model_inherits` follows the order of Stacks §32.8, with one locator per item: a list of facts with their citations, not reused expression. Largest share: stacks-project, 39 of 45 locator occurrences in the change (30 of 33 distinct). Contents were not compared, because no layer is added, removed or reordered.

Research link: §0.9a's spreading out and good reduction at almost all primes (EGA IV₃ §9, Grothendieck 1966) are the reduction step of SieveMethodsAndPrimePatterns §5.4's Lang–Weil estimate for a fixed model (Lang–Weil 1954) and of EtaleDualityAndPerverseSheaves §4.7's comparison of Betti numbers of smooth complete intersections. This rests on the README and those roadmaps' texts.

## Not verifiable

- Hartshorne 1977, III, Exercise 5.5(b) (connectedness of positive-dimensional complete intersections): recorded as uncertified (paywalled), not read; the step is standard and was checked mathematically only.
- The seeded targets other than §0.9b (§§0.6, 0.7, 0.7a, 0.16, 0.17, 0.24, 1.17, 1.21, 1.25, 2.16, 3.2, 3.4, 4.4, 4.17) lie in text this change does not touch or affect. They were not re-verified; only §0.7's `fibre_dimension_formula`, which §0.9a cites, was checked to exist.

## Source issues

- none

## For the human reviewers

- none
