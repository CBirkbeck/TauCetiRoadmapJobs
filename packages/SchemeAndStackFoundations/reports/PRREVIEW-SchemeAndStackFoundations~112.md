# Review of SchemeAndStackFoundations (pull request #3798 at 1422e98)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 677 changed lines since `d1266a8`. It checks the new §§0.9a–0.9b with their 26 Lean declarations, the Layer 0 table row, the two supplier-contract paragraphs and the corrected *Needs:* name in §0.8, against the sources, the pinned libraries and the roadmaps they cite. The four findings of the previous review (quasi-separatedness in `goodLocus_constructible`, the route for the relative-dimension-`d` locus, the conclusion stated in HyperellipticCurves' notion, "cofinite exactly when the generic fibre is good") are all repaired, and no new finding was found. Accepted; four small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The description's sentence on what the change touches outside the new sections is out of date

The description says the new text "touches only the Layer 0 row of the summary table outside it, so it does not overlap the sections rewritten by" pull request #2531. At this head the change also adds a clause to the "From Mathlib" paragraph (lines 490–494) and fifteen lines to the "From Tau Ceti" paragraph (lines 616–631) of `## Exact supplier contracts`, and corrects a name on §0.8's *Needs:* line (line 1275). The supplier contracts are one of the two regions where #2531 conflicts: merging its head into this one conflicts on README lines 48–375 and 420–725, and the second range contains both new contract passages.

The conflict is not created by this change (the head of #2531 conflicts with `main` in the same two regions), so the order is the natural one: #2531 is rebased after this merges. Suggested text: "Outside the new sections it touches the Layer 0 row of the summary table, the Mathlib and Tau Ceti paragraphs of the supplier contracts, and one name on §0.8's *Needs:* line. #2531 rewrites the supplier contracts and already conflicts with `main` there; it is rebased on this change."

## C02 — The locus of base points with geometrically normal or smooth fibre is EGA IV₃, Corollaire 9.9.5, not Proposition 9.9.4

In the paragraph on constructibility of the good locus (line 1451) the set of `s ∈ S` is cited to "EGA IV₃, Théorème 9.7.7, p. 79, and Proposition 9.9.4, p. 93". Proposition 9.9.4 is about the set of points `x` of the source at which the fibre has the property, for a morphism locally of finite presentation; the statement about points of the base, for a morphism of finite presentation, is Corollaire 9.9.5 on p. 94 (`ega-iv-3` lines 3714–3722 and 3744–3746). §0.8 already cites both. Adding "and Corollaire 9.9.5, p. 94" here makes the locator support the sentence.

## C03 — The `ℤ_(p)` example does not say for which property the good set is the closed point

Lines 1466–1468 illustrate "cofinite without a good generic fibre" by `Spec 𝔽_p → Spec ℤ_(p)`, "which has good set the closed point", in a sentence about "any such property". For geometric integrality (or irreducibility, connectedness) that is right: the generic fibre is empty. For smoothness, or smoothness of relative dimension `0`, the empty generic fibre is good and the good set is both points. Adding "for geometric integrality" after "good set" fixes the example.

## C04 — `dense_iUnion_image_fiber` does not use the quasi-compactness of `π`

The route at lines 1646–1651 applies Chevalley to the restriction of `π` to a nonempty affine open `V ⊆ Φ⁻¹(U)`. That restriction is quasi-compact because `V` is quasi-compact and `T` is quasi-separated, whatever `π` is, so `[QuasiCompact π]` (and "quasi-compact" at line 1644) is used by neither the statement nor its route. Would you drop it, or keep it and say that it is there only for uniformity with `exists_nonempty_open_fiber_nonempty_iff`?

## N01 — The module docstring of `Suggested.lean` does not mention the §0.9a theorems that have no Lean statement

The README (lines 1608–1612) says that `exists_model`, `model_inherits`, `exists_good_model`, `goodReduction_almost_all`, `hasGoodReduction_of_model`, `goodReduction_morphism` and `goodReduction_configuration` are specified in prose only, for want of a carrier for models with an identified generic fibre. The module docstring's list of statements not written at the pins could carry the same line for §0.9a.

## N02 — Two docstrings say "of finite presentation" for quasi-compact and locally of finite presentation

The docstrings of `dense_iUnion_image_fiber` and `exists_nonempty_open_fiber_nonempty_iff` describe `π` and `q` as "of finite presentation" or leave it implicit, while the signatures assume `[LocallyOfFinitePresentation]` and `[QuasiCompact]` only, with no quasi-separatedness. The statements are true as signed; "quasi-compact and locally of finite presentation" in the docstring of `dense_iUnion_image_fiber` would match.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `finite_compl_of_isOpen` | `R` a field; `ℤ`, `U = D(6)` | field: `Uᶜ = ∅`; `ℤ`: `Uᶜ = {(2),(3)}` | holds | none |
| `exists_nonempty_open_fiber_nonempty_iff` | `Spec ℤ[1/2] → Spec ℤ`, `E` everything | `E_η ≠ ∅`, `E_(2) = ∅`; `U = D(2)` works; 054J needs target qcqs only | holds | none |
| `finite_setOf_not_good` | `R` a field; Fermat degree `d` over `ℤ` | field: only point is generic, set `∅`; Fermat: bad set `{p ∣ d}`, finite | holds | none |
| `goodLocus_constructible` (Lean, with `QuasiSeparated`) | two copies of `Spec k[x₁,x₂,…]` glued off the origin | diagonal not quasi-compact, so the instance now excludes the earlier counterexample | holds | repaired |
| Route for the relative-dimension-`d` locus | `k[t,x]/(tx)` over `k[t]`, `d = 0` | `U₀ = {t ≠ 0}`, `𝒳∖U₀` maps to `{0}`; set `= {t ≠ 0}`; fibre at `0` is `𝔸¹` | correct | repaired |
| Dedekind sentence on the good set | `ℤ_(p)`, `Spec 𝔽_p`; `R` a field | integrality: good set `{𝔪}`, generic fibre empty; smoothness: good set both points | sentence true; example needs its property | C03 |
| `good_primes_of_finiteType` | `ℤ[t]`, `U = D(t)`; `ℤ`, `U = D(6)` | `(p, t−1) ∈ U`, residue field `𝔽_p`, every `p`; `ℤ`: exceptional `{2, 3}` | holds | none |
| `jacobianMinor`, `SmoothnessCertificate` | `c = 0`; `c > n + 1` | `c = 0`: one embedding, minor `= 1`, `N = 1, m = 0`; `c > n+1`: no minors | as intended | none |
| `SmoothnessCertificate.nonsingular` | `m = 0`; Fermat cubic over `𝔽₅` | `m = 0`: `φ(N) = Σ b·Δ(b) ≠ 0`; Fermat: `3b_i² ≠ 0` at `b_i ≠ 0` | holds | none |
| `exists_smoothnessCertificate` | `F = 1` (`c = 1`); `X₀X₁` | `F = 1`: `J = (1)`, `N = 1, m = 0`; `X₀X₁`: `X₀ = ∂F/∂X₁`, `N = 1, m = 1` | holds | none |
| `smoothOfRelativeDimension_projectiveCompleteIntersection` | `F = 0`; `F` a unit constant; `F = 2` over `ℤ` | `F = 0`: `N = 0`, not a unit; unit: `Proj = ∅`; `F = 2`: `N ∈ 2ℤ` | holds | none |
| `geometricallyIntegral_projectiveCompleteIntersection_map` | conic and line (`c = n = 2`); some `F_a = 0` | `c = n`: two points, excluded by `c < n`; `F_a = 0` forces `φ(N) = 0` | holds | none |
| `smoothReduction_iff_certificate` | `F = 0`, `n ≥ 1`; unit `F`; `(X₀, 0)`, `n = 2` | `ℙⁿ` not of dimension `n−1`, only `N = 0`; `∅` and `N = 1`; `ℙ¹`, dimension `1 ≠ 0`, only `N = 0` | both sides agree | none |
| `hypersurfaceIdeal_eq_completeIntersectionIdeal` | elaboration | proved in the file (`ext1; simp`), `Set.range ![F] = {F}` | holds, proved | repaired |
| `smoothOfRelativeDimension_projectiveHypersurface` | `n = 0`, `F = rX₀^d` | `N ∈ (r)`, `N` unit gives `r` unit, scheme `Spec R/(r) = ∅`; `0 − 1 = 0` harmless | holds | none |
| `geometricallyIntegral_projectiveHypersurface_map` | `X₀X₁` (`n = 1`) | two points, excluded by `2 ≤ n` | holds | none |
| `finite_setOf_disjoint` | lines `x = c` in `𝔸²`, `U = {x ≠ 0}`; `Z i = univ` | one line misses `U`; `univ` meets every nonempty `U` | holds | none |
| `dense_iUnion_maximal` | `𝔸² ⊔ 𝔸²`; lines `x = y = c` in `𝔸³` | maximality fails (first copy; plane `x = y`), so neither is an instance | holds | none |
| `dense_iUnion_of_topologicalKrullDim` | `dim X = 0`; `Z ⊊ W ⊊ X` | `dim Z + 1 = 0` impossible; `dim Z + 2 ≤ dim X = dim Z + 1` contradiction | holds | none |
| `dense_iUnion_curves` | `𝔸²_k`, lines `x = c` | Noetherian from compact and locally of finite type; `1 + 1 = 2` | holds | none |
| `dense_iUnion_image_fiber` | `π = Φ = id` on `𝔸¹_ℚ`, `S = ℤ`; `π` not quasi-compact | integer points dense; `V → T` quasi-compact since `V` affine, `T` quasi-separated | holds; hypothesis unused | C04 |
| `infinite_setOf_inter_nonempty` | `ι` finite | `F = univ` gives `Dense ∅`, `X = ∅`, no nonempty `U` | holds | none |
| `hasGoodReduction_of_model` (prose) | `y² + y = x³ − x` | `Δ = 37`; Mathlib's predicate is `v(Δ) = 1` (multiplicative) with `IsMinimal`; holds at `p ≠ 37` | holds | repaired |
| `goodReduction_configuration`, `x_i ≠ x_{i'}` | two sections of a non-separated model | equaliser is locally closed, misses `η`, so its complement contains a dense open | holds | none |
| Check: Klein quartic | `(1, 2, 4)` mod 7 | `F = 98`, partials `70, 49, 56`, all `≡ 0` | true | none |
| Check: diagonal quadrics | `p = 2, 3, 5` | mod 2 all partials vanish; mod 3 `4 ≡ 1`; mod 5 `1, 2, 3, 4` distinct | `√𝔡 = (6)` | none |
| Check: conic and line | Jacobian `[[X₁, X₀, −2X₂], [0, 0, 1]]` | minors `±X₁, ±X₀, 0`; `X₂ = F₂`; `N = 1, m = 1` | true | none |
| Check: affine conic | expand | `4x² − 4x − (4x² − 4x + 1) = −1` | true | none |

- Earlier findings: R01 (`[QuasiSeparated q]` added), R02 (route through `U_e`, lines 1455–1462), R03 (lines 1352–1356 and 1401–1405 no longer conclude in HyperellipticCurves' notion), R04 (lines 1463–1468): repaired. C01–C04 and N01–N03 of that review: repaired.
- Source locators of the change read at the source: 32 Stacks tags on the Stacks project site (Limits 32.2.1, 32.8.2–32.8.16, 32.10.1, 32.13.1, 32.18.2, 32.18.4; Morphisms 29.23.1–29.23.3, 29.29.4, 29.29.6; More on Morphisms 37.27.7, 37.28.6, 37.30.1, 37.30.3; Topology 5.9.2, 5.15.15, 5.18.5) and EGA IV₃ 9.7.7 (p. 79), 9.9.4 (p. 93), 9.9.5 (p. 94), 13.1.3. One imprecise locator (C02).
- Mathlib declarations opened at the pin: 9 (`Scheme.Hom.isConstructible_image`, `isConstructible_preimage`, `WeierstrassCurve.HasGoodReduction`, `Ideal.finite_factors`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`, `finite_irreducibleComponents`, `exists_mem_irreducibleComponents_subset_of_isIrreducible`, `isClosed_of_mem_irreducibleComponents`, `geometrically_iff_forall_fiberToSpecResidueField`).
- Tau Ceti declarations opened at the pin: 12 (`projectivePlaneCurve`, its `.smoothOfRelativeDimension`, `.genus_eq`, `.genus_kleinQuartic`, `irreducible_of_isHomogeneous`, `exists_ne_zero_forall_aeval_eq_zero` (fewer than `#σ` polynomials), `forall_exists_aeval_pderiv_kleinQuartic_ne_zero_iff`, `locally_isStandardSmoothOfRelativeDimension_quotient`, `isStandardSmoothOfRelativeDimension_localizationAway`, `Proj.isPullback_baseChange`, the `IsProper` instance of `PolynomialQuotient.lean`, `genericPoint_eq_of_isDominant`).
- Cross-roadmap citations resolved: HyperellipticCurves §3.5 and SieveMethodsAndPrimePatterns §5.4 (main); EllipticSurfacesAndUniruledness §2.4 and GeometricTopologyPartII Layer 3, §§4.6, 7.5 (open heads, named as users only). Within this roadmap: §§0.3, 0.7, 0.8, 0.9 and §2.6's `projectiveSpace_cohomology` (its *Needs:* are §§0.3–0.4: no cycle).
- Automatic checks: all passed. Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration of `Suggested.lean` with `lake env lean`: 66 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp_all`, `infer_instance`, `trivial`) on the 18 sorried theorems of §§0.9a–0.9b: none closes. Elaborated types of the 26 new declarations compared with the README: they agree.
- Overlap check: read StackPointsAndResidualGerbes, PurityForFlatCohomology, FunctorOfPoints and VirtualFundamentalClassPartII; nothing shared (PurityForFlatCohomology owns Picard groups of complete intersections, not their smoothness or integrality). The other open revision of this roadmap conflicts with `main` itself (C01).

Source independence: changed passages only; 36 passages compared with 2 sources (Stacks Project chapters 5, 29, 32, 37; EGA IV₃), none shared; largest share stacks-project, 37 of 41 locator occurrences in the change; contents not compared, since no layer is added, removed or reordered.

Research link: §0.9a's spreading out and constructibility of fibre properties (Grothendieck, EGA IV₃ §9, 1966) give the "good reduction outside finitely many primes" step that SieveMethodsAndPrimePatterns §5.4 uses for its Lang–Weil estimate over `O[1/m]` (Lang–Weil 1954); rests on the README and that roadmap's text.

## Not verifiable

- Hartshorne 1977, III, Exercise 5.5(b) (connectedness of positive-dimensional complete intersections): recorded as uncertified, not read; the step was checked mathematically only.
- The seeded targets other than §0.9a (§§0.4, 0.16, 0.18, 0.19, 1.2, 1.8, 1.14, 1.22a, 2.2, 2.7, 2.9, 2.20, 4.9, 5.7) lie in text this change neither touches nor affects; they were not re-verified.
- The Stacks tags were read on the Stacks project site, not in the worker's cached text, which holds only the index page.

## Source issues

- none

## For the human reviewers

- none
