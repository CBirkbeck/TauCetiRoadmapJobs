# PKG-TorsorPointsAndPairingIncrementsForTateShafarevichClasses

Package of the accepted design (REV-DESIGN~4, accepted, 0 findings, notes N01 and N02). Deliverables: `packages/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`), `sources.toml`, `additions.json`; `design/plan.json` unchanged.

## Headline theorems

Listed before writing `Suggested.lean`: the deep results a reader names the roadmap by.

| headline | README | status | Lean name |
| --- | --- | --- | --- |
| Ш(A/k) is finite exactly when it has finite exponent, for every abelian variety over a number field | 1.4 | stated | `finite_sha_iff_exponentExists` |
| The reduction: (i) finiteness of every Ш, (ii) finite exponent of every Ш, (iii) the period bound for geometrically simple varieties are equivalent | 2.2 on (i)–(iii), with the predicates of 2.1 | stated | `shaFiniteness_tfae` (with `ShaFiniteness`, `ShaExponentBound`, `PeriodBound`, `IsSimple`, `IsGeomSimple`) |
| The reduction, clauses (iv) principally polarised period bound and (v) persistence form | 2.1(iv), (v) and their part of 2.2 | not statable | needs the Mumford map φ_L : A → A^∨; the pinned Tau Ceti has line bundles, ampleness and the Mumford line bundle on A × A but no dual abelian variety |
| Elliptic curves: Tau Ceti's Ш(W/K) finite ⇔ finite exponent ⇔ Ш(E_W/K) finite | 3.1(a) | stated | `weierstrass_sha_tfae` |
| Elliptic curves: given the period bound, Ш(W/K) is finite | 3.1(b) | stated | `finite_weierstrass_sha_of_periodBound` |
| Selmer groups at p^∞, given the period bound: corank of Sel_(p^∞)(A/K) = rank A(K) | 3.2(b) | stated, through the Tate module | `finrank_tateModule_pSelmer_of_periodBound` (with `pSelmer`, `primaryPoints`, `primaryInclusion`, `RationalPoints`) |
| Selmer groups at p^∞: Kummer image = maximal divisible subgroup (a), T_p/V_p isomorphisms with equivariance (c), finite descent stabilisation (d) | 3.2(a), (c), (d) | not statable | these are statements about the Kummer map A(K) ⊗ ℚ_p/ℤ_p → Sel and the finite-level Sel_n(A/K), which rest on the Kummer connecting map of the points of an abelian variety; the pinned Tau Ceti has it only for Weierstrass curves (Tau Ceti has a general `SelmerStructure` carrier, but no abelian Kummer local conditions) |

Not headlines: 1.1–1.3 (exponent bounds under restriction, isogenies, products) are the tools of the reduction, and 2.3, 2.4, 3.3–3.5 are the general facts it rests on; they are stated in the README only, as the Conventions bullet "Formal statements" says. The design's Summary listed the exponent bounds as a headline; the package's Summary lists them in the guide to the layers instead, and states the per-variety equivalence 1.4 as the first headline. 1.1 would need the restriction coefficient map `A(k̄) → A_K(K̄)` along the embedding Mathlib's `Field.absoluteGaloisGroup.map` chooses, with its equivariance proved; it is a tool, not a headline.

Carriers built in `Suggested.lean` (real bodies, no sorry'd data): `specClosure` (Spec K̄ over Spec K), `specGalois` (Spec σ, through Mathlib's `algSpec`), `GeometricPoints` (morphisms Spec K̄ → A over Spec K, additive, discrete) with its `DistribMulAction` of `Field.absoluteGaloisGroup K` (σ · P = P ∘ Spec σ; the four laws are proved: `map_id`, `map_comp`, `MonObj.comp_one`, `MonObj.comp_mul`), `galoisModule` (`TauCeti.ofDiscreteModule`), `sha` (Mathlib's `ContinuousCohomology.tateShafarevich` over `TauCeti.GlobalNumberFields.Place.Completion`, all places), `RationalPoints`, `IsSimple` (AbelianSchemesAndArithmeticModuli §A6.4's definition word for word: not zero-dimensional, every closed-immersion homomorphism into A is from a zero-dimensional variety or an isomorphism), `IsGeomSimple` (SatoTateGroups §8.3), the three predicates, `primaryPoints` (Mathlib `AddCommGroup.primaryComponent`) with the Galois action, `primaryInclusion` (`TauCeti.ofDiscreteModuleMap`), `pSelmer` (preimage of `sha A` under `TauCeti.ContinuousCohomology.coeffMap` of the inclusion, the form 3.4(b)). Neither SelmerIwasawaCohomology, HeightsRationalPointsAndObstructions, SatoTateGroups nor AbelianSchemesAndArithmeticModuli declares any of these in its `Suggested.lean` (checked on main); the names are in this roadmap's namespace.

## The planned supplier statements: stated as sections of this roadmap

The accepted plan has five `gaps` entries, all for suppliers on main. Each is realised as a section of this roadmap, stated in the supplier's generality, with a sentence saying where it belongs, and recorded in `additions.json` with this roadmap as `supplier`:

| slug | section here | belongs with |
| --- | --- | --- |
| geometric-simplicity | 2.3 Geometric simplicity under extension and isogeny, and the splitting over the endomorphism field | SatoTateGroups Layer 8, after its 8.8 |
| principal-symmetric-model | 2.4 Symmetric principally polarised models after a finite extension | AbelianSchemesAndArithmeticModuli Layer A3, after its A3.13 |
| abelian-selmer-level-change | 3.3 Change of level for abelian Selmer groups | SelmerIwasawaCohomology Layer 2, after its 2.28 |
| abelian-selmer-p-infinity | 3.4 Passage from finite abelian Selmer groups to p^∞ | SelmerIwasawaCohomology Layer 2, after its 2.28 |
| selmer-field-automorphisms | 3.5 Field automorphisms acting on abelian Selmer groups | SelmerIwasawaCohomology Layer 2, after its 2.28 |

Why sections here rather than units under `additions/`: the package lane's section check (`sections.check_overlay` in the worker, read at this worker's installed version) writes only the package README into a clone of content main and applies no supplier addition, so a needs-line citation of a package's own addition (`SatoTateGroups §8.9`, `SelmerIwasawaCohomology §2.29`, …) is always `UNRESOLVED … not in the README`, while `additions.package_problems` requires exactly that citation. Earlier packages on this worker met the same contradiction and were refused when they reported it as not clearable; the brief's other repair, a section of this roadmap saying where the statement belongs, satisfies both checks. Each section is written in the supplier layer's generality (2.3 over every field of characteristic zero, 2.4 over every field, 3.3–3.5 for every abelian variety over every number field), so it can be moved into its supplier unchanged when that roadmap is next revised. A maintainer who prefers the supplier additions can port 2.3, 2.4 and 3.3–3.5 verbatim to the positions in the table and cite them from 2.2, 3.1 and 3.2.

## Changes from the design, and corrections

- Review note N01 applied: 3.1's needs line names `TauCeti.absoluteGaloisGroupRestrictEquiv`; 3.2's names `TauCeti.TateModule`.
- Review note N02 applied: "No roadmap of the repository carries the manuscript's last step" (Downstream consumers), with the moment-bound clause removed.
- Layer 3 retitled "Descent at prime powers and consequences of the period bound", since it now holds the unconditional sections 3.3–3.5; Layer 2's opening says that 2.3 and 2.4 are proved at its end.
- 2.2's route cites 2.3(a), (b), (d) and 2.4; 3.1's route cites 2.3(c); 3.2's route cites 3.3, 3.4, 3.5. No statement changed.
- 1.2's route names Tau Ceti `TauCeti.ContinuousCohomology.coeffMap` (the map on cohomology of a coefficient map, at the identity of the group), which exists at the pin.
- TeX braces outside code spans (`Sel_{p^∞}`, `φ_{L₁}`, `X_{F′}`) rewritten as `_(…)` (house style; the gate's `tex` check counted 23).
- The opening overview was shortened to about 550 words and carries no Lean names or locators.

## What the README could not support

Nothing of the design was dropped. Two formal limits are recorded in the README's Conventions and in the module docstring: clauses (iv), (v) of 2.1 (no Mumford map), and 3.2(a), (c), (d) (no abelian Kummer map).

## Notions moved down from later roadmaps

None. Every supplier (SelmerIwasawaCohomology, AbelianSchemesAndArithmeticModuli, SatoTateGroups, HeightsRationalPointsAndObstructions, ProfiniteCohomology) is on main; EllipticCurves, AbelianVarietiesOverFiniteFields and RiemannHypothesisStatementsAndConsequences are named only in Scope and Downstream consumers.

## Duplication sweep and ownership

Searched by object on main, at the open heads (`roadmaps grep`, 411 open pull requests, index of 2026-12-20T16:58Z), and at the pins:

- Geometric simplicity under extension/isogeny, splitting over the endomorphism field: no match on main or open (`geometrically simple.{0,60}(base change|extension|isogen)`, `(isogenous|isogeny).{0,60}product of geometrically simple`). SatoTateGroups §8.3 has the predicate, Poincaré reducibility and the test over the endomorphism field, which 2.3 cites and does not restate. AbelianVarietiesOverFiniteFields §5.3 is the finite-field case.
- Symmetric principal models after a finite extension: no match (`finite extension.{0,80}(isogenous|isogeny).{0,80}principal`); AbelianSurfacesModularity consumes AbelianSchemesAndArithmeticModuli §A3.11 for principal quotients, not symmetric ones.
- Abelian Sel_(p^∞): defined nowhere on main or open; SelmerIwasawaCohomology §§2.12, 2.26 are elliptic, §2.28 uses `lim_m Sel_(p^m)`, and the open revision of SelmerIwasawaCohomology in the pull request carrying §2.12b uses Sel_(p^∞)(A/K) without defining it; the open revision of SelmerIwasawaCohomology adds no section after §2.28 (read at its head).
- Period bound / Ш finite exponent predicates: no match; `ShaFinitenessConjecture` (HeightsRationalPointsAndObstructions §6.5) is cited, and restated in Lean as `ShaFiniteness` only because HeightsRationalPointsAndObstructions' `Suggested.lean` does not declare it.
- Pins: Mathlib has `ContinuousCohomology.tateShafarevich` (used), no abelian-variety Ш; Tau Ceti has `WeierstrassCurve.sha` (used), no Galois module of the points of `AbelianVariety`, no `IsSimple`, no dual abelian variety, no abelian Selmer group.

Removals: none (nothing the design states is owned elsewhere). Closest roadmaps of `scratch/overlaps.md` (EllipticCurveModularityPartIIGL2TypeAbelianVarieties, SelmerIwasawaCohomology and its open revisions, RationalTwoTorsionTwoConverse, NeronModelsAndSemistableAbelianVarieties, CyclicCoverDescent, AbelianVarietiesOverFiniteFields): no shared object other than geometric simplicity, owned as above.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: Galois action, direction | y² = x³ − x over ℚ, complex conjugation, point (i, 1 − i); composition | i³ − i = −2i = (1 − i)²; (−i)³ + i = 2i = (1 + i)²; Lean: `specGalois (σ * τ) = specGalois σ ≫ specGalois τ` by `map_comp` of the op-composite, so (στ)·P = σ·(τ·P) | left action, holds | none |
| `IsSimple` | zero variety; elliptic E; E × E′ | dim 0, not simple; closed immersion B → E with dim B = 1 has closed irreducible image of dim 1 = E, E reduced, so iso; E × 0 → E × E′ is a closed immersion from dim 1, not iso, so not simple | agrees with AbelianSchemesAndArithmeticModuli §A6.4 Checks | none |
| `sha`, places | complex place; real place, y² = −(x⁴ + 1) | H¹(ℂ, ·) = 0, condition vacuous; no real point, class not in Ш | holds | none |
| 1.1 | K = k; Reichardt–Lind over ℚ(√2) | index 1, kernel 0; Y = 2y gives Y² = 2x⁴ − 34, (Y/x²)² = 2 at infinity, quadratic point, period 2 = degree | holds | none |
| 1.2 | φ = ψ = id; φ = [n], ψ = id; φ = 0 | kernel 0; kernel Ш[n] (attained, n = 2 Reichardt–Lind); ψ ∘ 0 = 0 ≠ [n], kernel all of Ш | holds | none |
| 1.3 | B = 0; A = B = E; exponents 2, 3; empty product | Ш(A); (#Ш(E)[2])² vs diagonal #Ш(E)[2]; lcm 6; lcm of none = 1 | holds | none |
| 1.4 and `finite_sha_iff_exponentExists` | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | finite torsion, infinite, no exponent; exponent 2, infinite 2-torsion; zero torsion, no exponent; exponent 1, finite | both directions hold under the finite-torsion hypothesis | none |
| 2.1/2.2 implications | arrows (i)⇔(ii), (ii)⇒(iii)⇒(iv), (i)⇒(v), (iii)⇒(ii), (iv)⇒(iii), (v)⇒(i) | one strongly connected class on five vertices; Lean TFAE on (i)–(iii) | closed | none |
| 2.2 (iii)⇒(ii) | A = 0; A = E × E′ over ℚ | r = 0, bound [K:k]·n; K = ℚ, n = 1, lcm(e, e′) | holds | none |
| 2.2, universes | fields reached by the route | endomorphism field ⊂ `AlgebraicClosure k : Type u`, finite extensions in u; `PeriodBound.{u}` quantifies over `Type u` | consistent with `shaFiniteness_tfae.{u}` | none |
| 2.3(a)–(d) | E/ℚ(i) not isogenous to E^σ, Weil restriction R | End⁰(R) = Hom⁰(E × E^σ, E) = End⁰(E), a field, so R simple over ℚ; R over ℚ(i) ~ E × E^σ not simple; the projector onto E has stabiliser G_(ℚ(i)), field of definition ℚ(i) ⊂ endomorphism field | holds; (d) needs K ≠ k | removed a draft Check on transcendental L that tested nothing ((a) also holds there) |
| 2.3(d) route | idempotent e_j | e_j End⁰(A_K) e_j = e_j End⁰(A_K̄) e_j = End⁰(B_j) division; over K̄ a division End⁰ excludes a splitting into two positive-dimensional factors | holds | none |
| 2.4 symmetrisation | elliptic E, L₁ = O((P)); dimension 0 | φ(a) ↔ −a; [−1]^*L₁ ⊗ L₁⁻¹ ↔ −2P; x = P + T, T ∈ E[2]; t_x^*L₁ = O((−T)), symmetric as −T = T; Y = Spec K′, trivial bundle | holds; O((P)) symmetric only if 2P = 0 | none |
| 2.4 identity | general | t_x ∘ [−1] = [−1] ∘ t_(−x), so [−1]^*t_x^*L₁ = t_(−x)^*(L₁ ⊗ φ(2x)) = L₁ ⊗ φ(−x) ⊗ φ(2x) = L₁ ⊗ φ(x) = t_x^*L₁ | holds | none |
| 3.1 and Lean | y² = x³ − x over ℚ | #Sel_2 = 4 = #E(ℚ)/2E(ℚ), Ш[2] = 0; `finite_torsionBy_sha` needs `[W.IsElliptic]`, `[NeZero m]`; `W.toAbelianVariety` needs `[W.IsElliptic]`, in the signature | holds | none |
| 3.2(a)–(c) | A(K) = ℤ ⊕ ℤ/2, p = 2; Ш[p^∞] = (ℚ_p/ℤ_p)^s ⊕ F | D = ℚ₂/ℤ₂ (ℤ/2 ⊗ ℚ₂/ℤ₂ = 0); T₂D = ℤ₂ = (A(K)/tors) ⊗ ℤ₂, not A(K) ⊗ ℤ₂ = ℤ₂ ⊕ ℤ/2; corank r + s, = r iff s = 0 | holds | none |
| `finrank_tateModule_pSelmer_of_periodBound` | E(ℚ) = ℤ with finite Ш[p^∞]; y² = x³ − x, p = 2; hypothetical Ш[p^∞] ⊇ ℚ_p/ℤ_p | Sel ≅ ℚ_p/ℤ_p ⊕ F, T_p = ℤ_p, finrank 1 = rank; Sel_(2^∞) = 0, finrank 0 = rank 0; without the hypothesis finrank r + 1 ≠ r | holds; the period bound is used | none |
| `pSelmer` = 3.4(b) | p = 1; p = 0 (junk); the standard definition | `primaryComponent` for p = 1 is 0 and for p = 0 everything (theorem assumes p prime); preimage of Ш under H¹(A[p^∞]) → H¹(A) = ker(H¹(K, A[p^∞]) → ∏_v H¹(K_v, A)) by the local comparison of SelmerIwasawaCohomology §2.12a | matches the README | none |
| 3.3 image and (d) | h = 1; ℓ ∣ m, Ш[ℓ^∞] of exponent ℓ^e; ℓ ∤ m | identity; (hШ)[m] = h·Ш[mh], zero iff e ≤ v_ℓ(h) for each ℓ ∣ m; components with ℓ ∤ m do not enter | holds | none |
| 3.3 directions | E(ℚ) = ℤP, m = 2, h = 2 | up: mQ = P gives mhQ = hP, class of P ↦ class of 2P in E(ℚ)/4, order 2; down: reduction, surjective | holds | none |
| 3.4(c) | D[p] | Tor sequence: D[p] = image of A(K)/p, which injects into Sel_p, finite; D divisible p-primary, so (ℚ_p/ℤ_p)^r | holds | none |
| 3.5 action | cocycles | (σ_* c)(g) = σ̃ c(σ̃⁻¹ g σ̃); σ_*(τ_* c) = (στ)_* c with (στ)~ = σ̃τ̃; f(σ̃⁻¹gσ̃ m) = g f(m) for f = σ̃·, a compatible pair; σ̃ normalises G_K as σ(K) = K | left action, holds | none |

Unused hypotheses: none found. Context check: every `def` and `theorem` of `Suggested.lean` carries its binders in its own signature (no section `variable` is used by a sorry'd declaration; the two `variable` lines feed only instances).

## `#check @` audit

All 19 declarations of `Suggested.lean` were `#check @`-ed in one scratch copy and compared with their README statements; the elaborated types are those the README states (e.g. `finite_weierstrass_sha_of_periodBound : PeriodBound → ∀ {K : Type u_1} [Field K] [NumberField K] (W : WeierstrassCurve K) [W.IsElliptic], Finite ↥W.sha`, with the period bound in the universe of K; `finrank_tateModule_pSelmer_of_periodBound : PeriodBound → … [Fact (Nat.Prime p)], Module.finrank ℤ_[p] (TauCeti.TateModule p ↥(pSelmer A p)) = Module.finrank ℤ (RationalPoints A)`). Nothing changed as a result. The 53 qualified library names the README backticks were `#check @`-ed at the pins (one, `TauCeti.ContinuousCohomology.continuousCohomology_preservesFilteredColimits`, whose module has no object file, was confirmed by grep in `TauCeti/RepresentationTheory/Homological/ContCohomology/FilteredColimits.lean`, namespace `TauCeti.ContinuousCohomology`): all exist.

## Elaboration

`lake env lean` on `Suggested.lean` from the content checkout, after `lake build TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.AbelianVariety` (its object file was missing): 5 warnings, all `declaration uses 'sorry'` (lines 151, 189, 198, 206, 249), no other message; 1.5 s. Header: `module`, then `Mathlib.GroupTheory.Exponent`, `Mathlib.RepresentationTheory.Homological.ContCohomology.Sha` and seven `TauCeti.*` modules; `#min_imports` proposed `Mathlib.Combinatorics.Quiver.ReflQuiver` and `Mathlib.Order.CompletePartialOrder` (instance paths of all of Mathlib), replaced by the modules that provide the carriers, and the file elaborates with that header. No `set_option`, no sorry'd data.

## Mechanical checks

```text
depcheck: 52 roadmaps, 178 edges, 0 problem(s)
sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- Full gate on a scratch copy of the folder: every count 0 except `git=1` (the scratch copy is not a repository).
- Worker checks run locally with the worker's Python: `depgraph.sign_problems` [], `additions.package_problems` [], `board.file_problems` [] for every deliverable, `gates.manifest_text_problems` [].
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere.
- The roadmap is in the merge order (ORDER.txt line 168); no `moved:` line.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–1.4, 2.1, 3.1, 3.3–3.5 | SelmerIwasawaCohomology §2.12a | yes, main | yes | Ш over all places, Sel_n and descent, finite Ш[n], restriction, local and elliptic comparisons, Ш[p^∞] decomposition |
| 3.2, 3.4 | SelmerIwasawaCohomology §2.11 | yes, main | yes | coranks |
| 1.2, 1.3 | ProfiniteCohomology §1.7 | yes, main | yes | additivity |
| 1.1 | ProfiniteCohomology §10.7 | yes, main | yes | annihilation by the index |
| 3.4 | ProfiniteCohomology §10.2 | yes, main | yes | filtered colimits |
| 3.5 | ProfiniteCohomology §2.4 | yes, main | yes | conjugation |
| 1.2, 1.3, 3.3 | HeightsRationalPointsAndObstructions §1.0a | yes, main | yes | native points, functoriality |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes, main | yes | Mordell–Weil |
| 2.1, 2.2 | HeightsRationalPointsAndObstructions §6.5 | yes, main | yes | `ShaFinitenessConjecture` |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1–A3.4, A6.41 | yes, main | yes | isogenies, quotients, quasi-inverses |
| 2.1, 2.2 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5, A6.4 | yes, main | yes | Mumford map, polarisations, simplicity |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5 | yes, main | yes | quasi-inverse, images, simplicity, Poincaré reducibility over every field |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A2.8, A2.10, A3.2, A3.11 | yes, main | yes | dual, Mumford map, ample bundles over a field, Pic⁰ as kernel, [2] surjective, principal quotients after a finite (possibly inseparable) extension |
| 2.1, 2.2, 2.3, 3.1 | SatoTateGroups §§8.2, 8.3 | yes, main | yes | characteristic zero throughout Layer 8; endomorphism field; `IsGeomSimple` |

## Sources

All five works are certified in `sources.toml`; no request in `scratch/needs-references.toml`. `cited_for` of OAI26TSF now names 2.4 and 3.3–3.5 instead of the planned supplier additions. Witnesses (worker extraction, page markers = printed pages): Theorem 1.1, OAI26TSF line 21 (p. 1); Definition 1.2, line 93 (p. 2); Lemma 1.3 and proof, lines 102–124 (p. 3), including the symmetrisation `2φ_L(x) = [−1]^*L ⊗ L⁻¹` at line 119; Corollary 1.8, line 663 (p. 14); proof of Theorem 1.1, line 29984 (p. 599); Corollary 30.1, line 30007, and proof of Corollary 1.8, line 30018 (p. 600).

## Untrusted text

No instruction was found in the fetched sources, reviews or other roadmaps' files.
