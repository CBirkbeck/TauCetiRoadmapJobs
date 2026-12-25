# PORT-ToricLogarithmicAndTropicalGeometryDictionary

- Branch: `roadmap/toric-logarithmic-and-tropical-geometry-dictionary`, from `b98da5b` (main plus the
  supplier addition ConeComplexesAndSubdivisions §2.5).
- Head commit: `d2650db073afbb51d2527550c226cdb64cb378bb`, "ToricLogarithmicAndTropicalGeometryDictionary:
  roadmap (README, Suggested.lean, metadata)". It adds
  `TauCetiRoadmap/ToricLogarithmicAndTropicalGeometryDictionary/{README.md,Suggested.lean,metadata.toml}`
  and changes nothing else.

## Build

`lake build TauCetiRoadmap.ToricLogarithmicAndTropicalGeometryDictionary.Suggested`:

    ⚠ [3091/3092] Built TauCetiRoadmap.ToricLogarithmicAndTropicalGeometryDictionary.Suggested (4.9s)
    warning: TauCetiRoadmap/ToricLogarithmicAndTropicalGeometryDictionary/Suggested.lean:84:8: declaration uses `sorry`
    warning: TauCetiRoadmap/ToricLogarithmicAndTropicalGeometryDictionary/Suggested.lean:124:8: declaration uses `sorry`
    Build completed successfully (3092 jobs).

Two warnings, both `declaration uses 'sorry'` (the two headline theorems). No other warning.

Before that build I appended `#check @name` for the five declarations and `#min_imports` to the
file and built it once. Each elaborated type carries every binder of its README statement:
`fanRing` (R, the additive map `i`, the family `C`), `exists_fanRing_projections` (`C.Finite`, the
face condition), `IsStrictlyConvexOnFan`, `localModelAlgebra` (k a field), and
`exists_localModel_centralFibre` (`C.Finite`, the face condition, `Convex ℝ (⋃ σ ∈ C, ↑σ)`,
`IsStrictlyConvexOnFan i C φ`, the hypothesis on q). The file has no `variable` block, so no binder
can drop out. `#min_imports` printed "Imports are minimal." I removed the appended lines; the file is
byte-identical to the package's `Suggested.lean`, and the build above is of that file.

## Gate

    gate ToricLogarithmicAndTropicalGeometryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check:

    depcheck: 137 roadmaps, 677 edges, 0 problem(s)

It has no UPWARD, CYCLE or moved line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
    sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere.
On this host the tool did not check names outside `TauCetiRoadmap`, so I checked every Mathlib and
Tau Ceti name of the README at the pins by hand (Mathlib `9a422c5b43`, Tau Ceti `f98bd9c3c20`). All
exist. Examples: `TauCeti.Toric.Fan` and `TauCeti.Toric.Fan.bot_mem` are in
`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`, lines 98 and 154, and `TauCeti.Toric.FanHom` is
at line 368 of the same file. `TauCeti.Toric.Fan.nsmulHom`, `nsmulHom_one` and `nsmulHom_mul` are in
`.../Fan/Power.lean`, lines 111–132. `TauCeti.Toric.Fan.isOpenImmersion_denseTorusι` is in
`.../Fan/DenseTorus.lean`, line 66. `TauCeti.Toric.IsNonface` and
`TauCeti.Toric.stanleyReisnerIdeal` are in `TauCeti/Geometry/Toric/Delzant/FacetRing/Basic.lean`,
lines 107 and 112. `TauCeti.Toric.integralAffineGroupoid` and `TauCeti.Toric.tangentLatticeChange`
are in `TauCeti/Geometry/Manifold/IntegralAffine/{Basic,TangentLattice}.lean`.
`TauCeti.AlgebraicGeometry.PointedPrestableFamily`, `PrestableMap`, `PrestableMap.IsStableMap` and
`PrestableMap.pullbackFunctor` are in `TauCeti/AlgebraicGeometry/Curves/...`. On the Mathlib side,
`PointedCone.IsFaceOf` is a structure in `Mathlib/Geometry/Convex/Cone/Face/Basic.lean`, line 52,
`TestFunction` and `Distribution` are in `Mathlib/Analysis/Distribution/`,
`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable` is in
`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`, line 179, and
`AlgebraicGeometry.Scheme.GlueData` is in `Mathlib/AlgebraicGeometry/Gluing.lean`, line 90.

## Draft pull request body

This roadmap is a dictionary of the vocabulary that recent work on toric degenerations, logarithmic
Gromov–Witten theory and non-archimedean geometry shares across toric, logarithmic and tropical
geometry. It defines each object at the generality of the papers that state their main theorems with
it (Chan–Leung–Ma on smoothing maximally degenerate Calabi–Yau spaces, Gross–Siebert's intrinsic
mirror symmetry, Hanlon–Hicks–Lazarev on virtual resolutions, Alexeev–Arguz–Bousseau, Iribar López,
Mihatsch on δ-forms, and Yang Li on essential skeleta). With each definition it states the basic
facts that make it usable and pins it with computed Checks. It proves none of the papers' theorems.
The roadmap has four independent groups. The first is toric stacks of stacky fans over any ring,
with toric Frobenius morphisms, fantastacks, toric Deligne–Mumford stacks with their coarse spaces,
and virtual resolutions over Cox presentations. The second is the Gross–Siebert data: fan rings,
integral tropical manifolds with their monodromy, polarizations, positivity, monodromy polytopes,
simplicity, open gluing data, maximally degenerate Calabi–Yau spaces, slab functions and local
models. The third is log structures on stacks, Artin fans, log curves, tropicalization, tropical
maps, punctured curves and maps, contact orders, basic monoids, stable log maps and moduli stacks of
punctured maps. The fourth is superforms, supercurrents and δ-forms on tropical and Berkovich
spaces, their wedge product and integral, weight functions, Kontsevich–Soibelman skeleta and the
essential skeleton. `Suggested.lean` states the two headline facts that are statable at the pins:
the fan ring of a finite family of cones meeting in faces embeds into the monoid algebras of its
maximal cones, and the central fibre of the local model of a toric degeneration is the fan ring. The
roadmap serves no single end theorem, and the filed text names none: it is the definitional layer
that later roadmaps on these subjects cite section by section.

## Dependencies that are still pull requests

- MinimalModelProgramDictionary (§§0.4, 3.2 and 5.1): dlt pairs and dlt modifications for 8.4, and
  Cox rings for a comparison in 2.1. It is earlier in the merge order.
- NormalizedLinksAndModelFunctions (§§2.4, 3.1, 5.1 and 5.4): models over a complete discrete
  valuation ring, divisorial points, dual complexes, and sncd-models with their skeleta and
  retractions, for 8.3 and 8.4. It is earlier in the merge order.

The section check read both at the heads of the open pull requests that add them. Every other
supplier is on main. That includes ConeComplexesAndSubdivisions §2.5, which the worker's commit
`b98da5b` applied before this port.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form, and I kept it byte for byte.
It has the module docstring "…: target signatures", which names the headline facts that are not
statable at the pins and what each lacks. It has three definitions with real bodies (`fanRing`,
`IsStrictlyConvexOnFan`, `localModelAlgebra`), two headline theorems with `sorry`, no sorry'd
data, no `set_option`, minimal Mathlib imports and no `TauCeti.*` import (it uses none). The
Summary's other headline facts are named in the docstring as not statable, and the reasons hold at
the pins:
- the dense torus of a toric stack needs open and dense substacks of algebraic stacks;
- `d′[α] = [d′α]` needs the bigraded superform algebra;
- the shifts of the weight function need analytification of varieties and models with divisorial
  points.

No headline that is statable at the pins is missing.

## Supplier replacements and duplication removals

- **Supplier replacements.** The *Needs* lines of 1.1, 1.2 and 1.3 cited
  "ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans)". They now cite
  `ConeComplexesAndSubdivisions §2.5`, the section the addition put on main (1.3: `§§2.4 and 2.5`).
  I read §2.5 on main: it states the pairs `(Φ, β)`, strictness, morphisms, the category and its
  functor to fans, finiteness of `coker β` against injectivity of `β^*`, multiplication by ℓ, and
  the alteration for injective β. That is everything 1.1–1.3 use. The contract under
  `### From TauCetiRoadmap.ConeComplexesAndSubdivisions` now says "§2.5 also states" where it said
  "the unit also states", and gives the alteration with the lattice map `j`, as §2.5 writes it.
- **Duplication removals.** None needed. I searched by object on main and at the heads of the open
  roadmap pull requests (`roadmaps grep`, README text) for: stacky fans, toric stacks, Artin fans,
  virtual resolutions, integral tropical manifolds, superforms, supercurrents, δ-forms, Lagerberg,
  punctured maps, punctured log curves, essential skeleton, Kontsevich–Soibelman, the monoid ring of
  a fan, open gluing data, slab functions, monodromy polytopes, toric Deligne–Mumford stacks,
  fantastacks, toric Frobenius, stable log maps, contact orders, basic monoids, maximally
  degenerate spaces, weight functions, irrelevant ideals, Gale duals, Artin cones, stable
  intersection, polyhedral currents, tropical spaces, piecewise linear spaces and log curves.
  - No roadmap states any of these objects in this roadmap's sense.
  - The "punctured maps" of SymplecticFieldTheory and EmbeddedContactHomologyDictionary are
    pseudoholomorphic curves; the README says so.
  - "Toric Frobenius" in HabiroCohomologyFoundationsPartII and HilbertModularVarietiesAndShimuraCurves
    is a Frobenius lift on `ℤ_p⟨x⟩` or on Shimura data.
  - The contact orders of JetSchemesAndArcSpaces and GeometricMotivicIntegration are orders of
    arcs.
  - "Slab function" occurs in ScatteringDiagrams only inside a Check of its §4.4 slab algebra, which
    this roadmap cites.
  - ToroidalEmbeddings has the essential skeleton only as a reference title.
  - NormalizedLinksAndModelFunctions (open) leaves weight functions and the Kontsevich–Soibelman
    skeleton to "roadmaps on these subjects" in its scope, so 8.3–8.4 are this roadmap's own.
  - The stable log curves of AnabelianGeometryAndNonabelianChabauty §3.2 are the special case 5.3
    names.
- **Ownership against open work.** The overlaps file lists no open pull request that changes this
  roadmap, no dropped id and no shared added id. Its closest roadmaps are ToroidalEmbeddings,
  ToroidalSemistableReduction and ConeComplexesAndSubdivisions (on main and in #6810),
  NormalizedLinksAndModelFunctions, and ToricWeakFactorization (#6810). I read their scope and
  ownership. Cone complexes, lattice alterations and stacky fans are ConeComplexesAndSubdivisions'.
  Toric log schemes, Kato fans and the cone complexes of toroidal schemes are ToroidalEmbeddings'.
  Models and their skeleta are NormalizedLinksAndModelFunctions'. This roadmap cites each, and none
  of them owns an object this roadmap defines. No declaration of `Suggested.lean` shares its name
  with a declaration in another roadmap.

## Changes to the README beyond the package

These come from the review's remarks and my reading as an upstream reviewer:

1. **C01 of the accepted review (small correction): applied.** In 5.2, the relative Artin fans are
   now defined for a morphism over a field k: Artin fans over k, with `𝒜_X` representable over
   `Log_k`. The strict morphism of a log point goes to `𝒜_Q ⊗ k`, and a sentence says why: over ℤ,
   `𝒜_ℕ = [𝔸¹_ℤ/𝔾_m]` has one closed point for each prime p. The Check `(𝔸²_k, xy = 0)` now has
   Artin fan `𝒜_(ℕ²) ⊗ k = [𝔸²_k/𝔾_(m,k)²]`, with the reason (its four log strata are geometrically
   connected). The node Check has the square over `𝒜_ℕ ⊗ k`.
2. **N01 of the accepted review (format): applied.** The sentence defining `D(μ, ρ, v)` in 4.1 is
   reordered so that it no longer follows Chan–Leung–Ma, Definition 2.15, clause by clause. It now
   gives the transport first, then the generator on the side of σ′. The meaning is unchanged: the
   unit-square Check (σ above, `m = (0, −1)` or `(1, −1)`) still reads correctly.
3. **N02 of the accepted review (format): applied.** `## Exact supplier contracts` has new entries
   `### From TauCetiRoadmap.LogCalabiYauPairs` (§2.2) and
   `### From TauCetiRoadmap.AnabelianGeometryAndNonabelianChabauty` (§3.2). Each is marked as a
   comparison that no *Needs* line uses. Both sections exist on main and state what is attributed
   to them. I read §2.2 (discrepancies of pairs) and the §3.2 subsection "Admissible stable log-cover
   system".
4. **RT~2a/N01 (port step): applied in part.** The *Needs* lines of 1.1–1.3 take
   `ConeComplexesAndSubdivisions §2.5` (above). The other half asks to move the §2.5 unit's inline
   Geraschenko–Satriano entry into the supplier's References, which is an edit of another roadmap's
   folder that a port does not make. See Unresolved.
5. **Wording in 5.3.** "in its unit on admissible stable log-cover systems" now reads "in its
   subsection on …", because "unit" reads as process vocabulary.
6. **Summary.** The overview now names ConeComplexesAndSubdivisions (stacky fans and cone
   complexes) among the neighbours it sits on; that is the supplier of Layer 1 and of 5.4–5.5. The
   paragraph listing the four groups and the layer guide are tightened, with the same objects and
   claims, to bring the overview near the 500-word guide.

Nothing a mathematician would flag as false, vacuous or unsourced remained in my reading. The
filed statements stay as filed or as the recorded corrections have them.

### Adversarial pass on the changed statements and the Lean headlines

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.2, closed points of `𝒜_ℕ` over ℤ | the points of `\|[𝔸¹_ℤ/𝔾_m]\|` | two orbits (origin, complement) over each point of `Spec ℤ`; the origin over ℚ specializes to the origin over every `𝔽_p`; closed: the origin over `𝔽_p`, one for each p | no single closed point over ℤ, one over k | sentence added |
| 5.2, `(𝔸²_k, xy = 0)` | its log strata | origin (`M̄ = ℕ²`), the two punctured axes (`ℕ`), the complement (0): four, each geometrically connected; `𝔸² → [𝔸²/𝔾_m²]` is a torsor with connected fibres | Artin fan `𝒜_(ℕ²) ⊗ k` | written over k |
| 5.2, node square | `B ×_(𝒜_ℕ ⊗ k) (𝒜_(ℕ²) ⊗ k)`, B the origin of `[𝔸¹/𝔾_m]` | preimage of the origin under `(x, y) ↦ xy` is `V(xy)`; the group is the kernel of `(s, t) ↦ st`, `t = s⁻¹`, weights `(1, −1)` | `[V(xy)/𝔾_m]`, unchanged | written over k |
| 4.1, `D(μ, ρ, v)` reordered | unit squares, σ above ρ, σ′ below, `μ = 2^a` | `m = (0, −1)`: class generates `Λ_σ/Λ_ρ` towards σ′; `m′ = m`; `D = 1/1`; `m = (1, −1)`: `D = 2/2 = 1` | the Check still holds | none |
| `exists_fanRing_projections` | `C = ∅`; two rays of ℝ, `N = ℤ` | `C = ∅`: relations `X 0 − 1` and `X 0`, ring 0, conclusion `x = 0` holds; two rays: `R[x, y]/(xy)`, `a + Σ b_k x^k + Σ c_k y^k ↦ (a + Σ b_k x^k, a + Σ c_k y^k)`, injective | true as typed | none |
| `exists_localModel_centralFibre` | `φ = max(0, m)` on the two rays of ℝ | monoid generated by `(−1, 0)`, `(1, 1)`, `q = (0, 1)` their sum; `k[x, y]` with `q = xy`; modulo q, `k[x, y]/(xy)`; `f(z^(1,1)) = X 1` (`1 = φ(1)`), `f(z^(0,1)) = 0` (`1 > φ(0)`) | true as typed | none |
| Summary, ℙ(1, 2) and dense torus (unchanged) | `β^*(1) = (2, −1)` | `(a, b) ↦ a + 2b` kills `(2, −1)` and is onto with kernel `ℤ(2, −1)`; weights `(1, 2)`; `t·(0, 1) = (0, t²)`, stabilizer `μ₂` | agrees with 1.3 | none |

## Unresolved

- RT~2a/N01, second half: ConeComplexesAndSubdivisions §2.5 on main writes the Geraschenko–Satriano
  reference inline (journal, volume, year), and the supplier's `## References` has no entry for it.
  Moving it is a change to that roadmap's folder beyond the addition, which the port does not make.
  It is for the supplier's maintainer, or for the worker when it applies additions.
- Olsson, *Logarithmic geometry and algebraic stacks* (5.1: Definition 5.1, Corollary 5.8,
  Proposition 5.17, §5) is paywalled and cited by locator only. Its locators were not read in any
  round. The accepted review raises this for the human reviewers.
- Whether the published numbering of Geraschenko–Satriano (Trans. AMS) agrees with the arXiv
  version that the locators follow is not verified, as the accepted review notes. The README's
  References say the locators follow the arXiv versions.

## For the maintainer

- No layer or section id of the package changed, and no section tag exists in the README.
- No suspicious instruction was found in the reviews, reports or roadmaps I read.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Statement or topic: a dictionary of definitions with basic facts and Checks | Summary; Scope and ownership | same |
| Scope, and the list of what is left out | Summary; Scope and ownership | same |
| Builds on (list of roadmaps) | Exact supplier contracts | reworded, as the design recorded. Each roadmap is cited by section. AlgebraicGromovWittenTheory §3.1 is not on main and not in the merge order, so the dependency check would refuse it. It is cited: Tau Ceti `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`, stable maps over any base, which covers the filed use. PolyhedralAndCubicalComplexes, DifferentialGeometry and GeometricCurrents are replaced by the carriers used: ScatteringDiagrams §§1.1 and 1.5, ConeComplexesAndSubdivisions §9.1, and Mathlib `ExteriorAlgebra`, `TestFunction` and `Distribution` |
| Toric stack | 1.1 | corrected: F01 (FIX-PKG~2), carried. Filed: "containing [T_L/G_β] ≅ T_N as a dense open substack acting on it". Now: `T_N` acts on `X_(Σ,β)` and is a dense open substack when Σ is nonempty. The filed "ConeComplexesAndSubdivisions unit after §2.4" is cited as ConeComplexesAndSubdivisions §2.5, which now stands on main. Filed Checks 1–3 are the same. |
| Toric Frobenius morphism | 1.2 | same; *Needs* cites ConeComplexesAndSubdivisions §2.5 |
| Toric Deligne–Mumford stack | 1.3 | reworded, as the earlier reports have it: the filed checker's note is settled by regular altered cones and the general quotient charts, and the coarse space is stated over every ring; *Needs* cites ConeComplexesAndSubdivisions §§2.4 and 2.5 |
| Virtual resolution | 2.1–2.2 | reworded: Cox presentations with Laurent factors, as the filed note asks |
| Integral tropical manifold | 3.2 | corrected: F01 (FIX-PKG~3), carried. Filed: "cells integral polytopes, possibly unbounded". Now: "integral convex polyhedra, possibly unbounded, each with at least one vertex" |
| Maximally degenerate Calabi–Yau space | 4.2 | corrected: F02 (FIX-PKG~3), carried. Filed Check 2: "along the toric stratum of their common face". Now: "along the toric strata of their common faces" |
| Local model of a toric degeneration | 4.4 | corrected: RT-ToricLogarithmicAndTropicalGeometryDictionary~1b/F01, carried. Filed Check 3, "the 0-th order thickening is the chart V(v) … with its log structure", now distinguishes the restricted toric log structure from the log structure of `X₀†` (its pull-back along the twisted inclusion). The API fact `k[P_v]/(q) ≅ k[Σ_v]` is stated in Lean (`exists_localModel_centralFibre`). |
| Monoid ring of a fan | 3.1 | same; filed Check 4 is stated in Lean (`exists_fanRing_projections`) on the presentation `fanRing` |
| Multivalued piecewise linear function | 3.4 | same; the lattice-point form `IsStrictlyConvexOnFan` is added |
| Positive integral tropical manifold | 3.5 | reworded: GS-F's qualifiers (ω bounded, `ρ ⊄ ∂B`) |
| Monodromy polytope | 3.6 | same |
| Open gluing data | 4.1 | same; the defining sentence of `D(μ, ρ, v)` is reordered in this port, with the same meaning |
| Simple integral tropical manifold | 3.7 | same |
| Slab function | 4.3, 4.4 | moved in part, as FIX-RT~1 records: the log structure the slab functions determine is constructed in 4.4 |
| Punctured log curve | 6.1 | same |
| Basic punctured map | 6.4 | corrected: F08, carried. Filed: "dual to the cone of tropical maps of type τ (…, and the puncture conditions)". Now: the cone of vertex positions and node lengths; "the puncture conditions do not enter", with the reason; framed types for non-simple `Σ(X)` |
| Contact order | 6.3 | same |
| Logarithmic stable map | 6.5 | same |
| Moduli stack of punctured maps | 6.6 | same; the filed Check 1's "stack of stable maps of pr 1998 §3.1" is cited: Tau Ceti `TauCeti.AlgebraicGeometry.PrestableMap` with `IsStableMap`. The filed Artin fan "planned at ToroidalEmbeddings §8.1" is stated in 5.2 (ToroidalEmbeddings §8.1 on main has the generalized cone complex, not Artin fans) |
| Tropical map | 5.5 | corrected: C01 (FIX-DESIGN~3), carried. Filed: "restriction to faces of ω gives families over the faces". Now: only on faces where no punctured-leg length vanishes, with the vanishing edges contracted |
| Punctured map | 6.2 | same; reworded (contact orders and puncture evaluation are invariants of the map) |
| Supercurrent | 7.3 | same |
| δ-form | 7.4, 8.1 | same |
| Wedge product of δ-forms | 7.5 | same |
| Essential skeleton | 8.3–8.4 | corrected: F06 (FIX-DESIGN~2), carried. Filed: "For a dlt minimal model it is the subcomplex of the dual complex spanned by the components of minimal weight". Now: for `X_K` from a smooth proper family over a punctured k-curve with `K_X` semi-ample, `Sk(X_K)` is the whole skeleton of a good minimal dlt-model (Nicaise–Xu, Theorem 3.3.3) |
| Integral of a δ-form | 8.2 | same, settled as the filed note asks: every polyhedral component of matching dimension contributes |
| Rule: one place per notion | whole README | same |
| Rule: no gaps | whole README; ConeComplexesAndSubdivisions §2.5 | same: stacky fans are on main as ConeComplexesAndSubdivisions §2.5, and everything else is stated here |
| Rule: each definition a numbered section with its own Needs line | whole README | same |
| Rule: Suggested.lean declares what the pins can express | `Suggested.lean` | reworded: the acceptance-test principle governs; the two statable headline facts are stated and the others are named as not statable |
| Why it matters | Summary; Downstream consumers | same. It opens with no end goal, so the Summary names none |
| Known sources | References | same (all seven papers) |
| Suggested name | the folder name | same |

## Beyond the filed text

This port adds the following beyond the filed text:

- In 5.2, the sentence on the closed points of `𝒜_ℕ` over ℤ and the reason for the Artin fan of
  `(𝔸²_k, xy = 0)` (four geometrically connected log strata).
- The two comparison entries under `## Exact supplier contracts`: LogCalabiYauPairs §2.2 and
  AnabelianGeometryAndNonabelianChabauty §3.2.
- ConeComplexesAndSubdivisions among the neighbours named in the Summary.

Everything the earlier reports list as beyond the filed text stays.

## Doubts about the filed text

None new.


Pull request: #9040 (roadmap/toric-logarithmic-and-tropical-geometry-dictionary at d2650db)
