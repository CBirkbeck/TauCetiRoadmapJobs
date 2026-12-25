# PKG-ToricLogarithmicAndTropicalGeometryDictionary

Package of the accepted design (REV-DESIGN~3, accepted, no findings). Deliverables:
`packages/ToricLogarithmicAndTropicalGeometryDictionary/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.AG"`, `core = true`: algebraic geometry), `sources.toml`
(unchanged: every locator the new text uses was already recorded), `additions.json` and
`additions/stacky-fans.md`. `design/plan.json` is unchanged: its one `gaps` entry is realised as a
unit, not found stated elsewhere.

## Headline theorems

A dictionary states definitions with their basic facts; its headline statements are the facts the
Summary names.

| Headline | Where | Status |
|---|---|---|
| The monoid ring `R[Σ]` of a fan (lineality allowed) maps to the monoid algebra of each cone by a ring homomorphism killing the monomials off the cone, and these maps are jointly injective over the maximal cones | 3.1 | stated: `exists_fanRing_projections` (on the presentation `fanRing`) |
| The central fibre of the local model of a toric degeneration is the fan ring: for a strictly convex integral piecewise linear φ on a fan with convex support, `k[P_φ]/(q) ≅ k[Σ]` by `z^(m,h) ↦ [h = φ(m)] z^m` | 4.4 | stated: `exists_localModel_centralFibre` (with `IsStrictlyConvexOnFan`, `localModelAlgebra`) |
| The toric stack of a strict stacky fan contains `T_N` as a dense open substack; toric Deligne–Mumford stacks have the simplicial toric scheme as coarse moduli space over every ring | 1.1, 1.3 | not statable: Tau Ceti has diagonalizable group schemes and quotient stacks of internal actions on a site, but no open or dense substacks, no algebraic or Deligne–Mumford stacks, no coarse moduli spaces |
| A finitely generated graded Cox module has zero sheafification exactly when it is B-torsion (the two forms of a virtual resolution agree) | 2.1–2.2 | not statable: no quasi-coherent sheaves on quotient stacks, no sheafification of graded modules on toric schemes |
| Monodromy invariants and polytopes of integral tropical manifolds, open gluing data, `X₀(B, P, s)` | 3.3, 3.6, 4.1–4.3 | not statable: Tau Ceti's integral affine manifolds have no polyhedral decomposition with fan structures and no discriminant locus |
| Every pre-stable punctured map is the pull-back of a basic one | 6.4 | not statable (and cited, not a target): no log structures on schemes or stacks (Tau Ceti has prelog structures on rings only) |
| The supercurrent of `d′α` is `d′` of the supercurrent of α | 7.3 | not statable: no superforms (bigraded algebra with `d′`, `d″`, wedge product, normalised `(r, r)` integral) |
| Integral of a δ-form; `wt_(t^a ω) = wt_ω + a`, `wt_(ω^⊗r) = r·wt_ω` | 8.2, 8.3 | not statable: no analytification functor for varieties over a non-archimedean field (Tau Ceti has Berkovich discs as rank-one points of adic spectra), no tropical charts, no models over a DVR with divisorial points |

The module docstring of `Suggested.lean` names each of the not-statable ones with what it lacks.

## Elaboration

`lake env lean packages/ToricLogarithmicAndTropicalGeometryDictionary/Suggested.lean`, run from the
content checkout: exactly 2 warnings, `declaration uses 'sorry'` at lines 83
(`exists_fanRing_projections`) and 123 (`exists_localModel_centralFibre`); no other message. The
header is `module` and four Mathlib modules (`Mathlib.Algebra.MvPolynomial.Basic`,
`Mathlib.Basic.Real.Basic`, `Mathlib.Geometry.Convex.Cone.Face.Basic`,
`Mathlib.RingTheory.Ideal.Quotient.Operations`), taken from `#min_imports` and re-checked after
the `#min_imports` line was removed. No Tau Ceti module is imported (none is used). No
`set_option`, no sorry'd data (`fanRing` and `localModelAlgebra` have real bodies; the gate's
`scan_sorry_data` gives none).

`#check @name` of the five declarations in one scratch file: the elaborated types carry every
binder in the declaration's own signature (the file has no `variable` block), and they agree with
the README's statements of 3.1, 3.4 and 4.4. Nothing changed after the comparison.

Library names of the README and the addition, checked by elaboration at the pins: 15 Mathlib names
(`AddMonoidAlgebra`, `Algebra.adjoin`, `AlgebraicGeometry.Scheme.GlueData`, `ContDiff`, `ConvexOn`,
`Convex`, `Maximal`, `ExteriorAlgebra`, `Ideal.span`,
`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`, `MvPolynomial`, `PointedCone`,
`PointedCone.IsFaceOf`, `TestFunction`, `Distribution`) and 8 Tau Ceti names (`TauCeti.Toric.Fan`,
`TauCeti.Toric.FanHom`, `TauCeti.Toric.Fan.nsmulHom`, `nsmulHom_one`, `nsmulHom_mul`,
`TauCeti.Toric.IsIntegralLattice.extend`, `TauCeti.Toric.IsNonface`,
`TauCeti.Toric.stanleyReisnerIdeal`; the modules `Fan.Power` and `Delzant.FacetRing.Basic` were
built first with `lake build`). The four stable-map names
(`TauCeti.AlgebraicGeometry.PointedPrestableFamily`, `PrestableMap`, `PrestableMap.IsStableMap`,
`PrestableMap.pullbackFunctor`) were confirmed in the pinned source
(`TauCeti/AlgebraicGeometry/Curves/PointedPrestable/Basic.lean:76`, `StableMaps/Basic.lean:77`,
`StableMaps/Stable/Basic.lean:182`, `StableMaps/Category.lean:354`), their modules having no object
files on this host.

## Supplier addition

The plan's one gap, `stacky-fans`, is written as `additions/stacky-fans.md`:
`### 2.5 Stacky fans` at the end of ConeComplexesAndSubdivisions Layer 2 (after `### 2.4 Lattice
alterations`, before its `### Examples`). `additions.accepted_ids` on the supplier on main gives
`['2.5', '2.6', '2.7', '2.8']`; 2.5 is the next free id. The supplier mentions `§2.5` only after an
author (`Abramovich–Caporaso–Payne §2.5`), no reason to skip, and `roadmaps grep` finds no citation
of `ConeComplexesAndSubdivisions §2.5` on main or at any open head. `additions.package_problems`
gives `[]`; `additions.apply_package`, run read-only, places the unit there with no problem.

- The unit states the general notion (non-strict stacky fans over any finitely generated abelian
  group, strict ones, morphisms) with four facts (category and forgetful functor to
  `TauCeti.Toric.FanHom`; finite cokernel iff injective dual; multiplication by ℓ, including the
  ℓ = 0 case; the lattice alteration of an injective strict stacky fan) and four Checks. Its
  locators (Geraschenko–Satriano, Definitions 2.4, 2.15, 3.2, Remark 2.3) are ones this README
  gives. Since a package delivers the unit alone and the supplier's References lack that paper, the
  unit writes the authors, title and journal out at its first citation.
- No `.lean`: the supplier's `Suggested.lean` declares only what its headline theorems need
  (`ConeComplex`, `Subdivision`, …); no headline of the supplier or of this roadmap uses stacky
  fans, so a `StackyFan` structure there would be a declaration no statement uses, which the checks
  that apply to such a declaration refuse.
- This roadmap cites it as `ConeComplexesAndSubdivisions §2.5` in the prose of 1.1, in Scope and
  ownership and in Exact supplier contracts, and on the *Needs* lines and Dependencies paragraph of
  Layer 1 as "ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans)": the section check
  reads the supplier on main, which has no §2.5 until the unit is applied.

## Review notes applied (REV-DESIGN~3)

- C01: the (−1)-curve Check of 6.2 now names its base, the standard log point `Spec(ℕ → k)`, with
  the curve of ACGS, Examples 2.12 (2), and says why there is no such map over the trivial log
  point; the Check of 6.3 refers to that base.
- C02: 5.3 names AnabelianGeometryAndNonabelianChabauty §3.2 (its unit on admissible stable
  log-cover systems) as the narrower notion and says that 5.3 is F. Kato's general one; the same
  comparison is listed in Scope and ownership.
- N01: the fantastack definition of 1.3 and the tripod in the last Check of 8.1 are reworded
  (shared runs now at most 5 words, "a fan on a lattice N", and 3 words, "the Gauss point").

## Changes beyond the design, and corrections

- 3.1: the presentation `fanRing` (generators `z^p`, `p ∈ M`; relations `z^0 = 1`, `z^p = 0` off the
  support, the product rule), with an API bullet that it is free on the lattice points of the
  support; the joint-injectivity bullet now says it is `exists_fanRing_projections` and in which
  generality (finite families of convex cones meeting in faces, any additive map to the vector
  space). A Check compares fan rings of smooth fans with Stanley–Reisner rings, with Tau Ceti's
  `TauCeti.Toric.stanleyReisnerIdeal` for Delzant polytopes, and a negative control (the cone of
  `(1, 0)` and `(1, 2)`).
- 3.4: the lattice-point form of strict convexity, `IsStrictlyConvexOnFan`, and the additive form in
  that generality.
- 4.4: the `k[P_v]/(q) ≅ k[Σ_v]` bullet names the map, proves the kernel is `(q)`, and says it is
  `exists_localModel_centralFibre`; 3.1 added to the *Needs* line and Dependencies (the statement
  uses the fan ring).
- Summary: the fan-ring bullet adds the central-fibre statement. Conventions, Names: the five Lean
  names.
- Exact supplier contracts: the stacky-fans entry is now the contract of §2.5; Mathlib entries for
  the carriers of `Suggested.lean`; Tau Ceti entries for `IsNonface` and `stanleyReisnerIdeal`.
- No statement of the design was found false; nothing was removed.

## Duplication sweep

Searched by object with `roadmaps grep` over main and the 499 open roadmap pull requests (README
text): fan ring / monoid ring of a fan, log curve, tropical map, punctured map or curve, Artin fan
or cone, Kontsevich–Soibelman or essential skeleton, superform or supercurrent, δ-form, Cox ring or
irrelevant ideal, virtual resolution, monodromy polytope / gluing data / integral tropical
manifold, toric stack / stacky fan / fantastack / toric Deligne–Mumford, basic monoid / minimal log
structure, log structures on stacks, Stanley–Reisner. Results: Cox rings in
MinimalModelProgramDictionary §5.1 (cited, as in the design); the Kontsevich–Soibelman skeleton only
in NormalizedLinksAndModelFunctions' scope as left to others; the narrower stable log curves of
AnabelianGeometryAndNonabelianChabauty §3.2 (now named, C02); LogCalabiYauPairs excludes log curves;
Stanley–Reisner rings only for Delzant polytopes (Tau Ceti, and SymplecticGeometry/ConvexityToric
prose), compared in 3.1. The pinned Mathlib and Tau Ceti have no fan rings, stacky fans,
superforms, δ-forms, log structures on schemes, algebraic stacks or Berkovich analytification of
varieties (grep of both trees). Removals: none. Ownership against open pull requests: checked
against all open heads through `roadmaps grep`; no open roadmap owns any object of this roadmap,
and no other open pull request or board package adds a §2.5 to ConeComplexesAndSubdivisions. The
closest roadmaps of `scratch/overlaps.md` (ToroidalEmbeddings, ToroidalSemistableReduction,
ConeComplexesAndSubdivisions, NormalizedLinksAndModelFunctions, WeightedBlowUps) are cited for what
they own and share nothing else. Notions moved down from later roadmaps: none.

## Adversarial pass

Computations in a pure-Python scratch script (`tools/adv.py` in the scratch directory) and by hand.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `fanRing` presentation (3.1) | empty family; one cone σ; two rays of ℝ | ∅: `z^0` is killed (no cone contains 0) and `z^0 − 1` is a relation, so `1 = 0`, the zero ring, the free module on ∅; one cone: `R[σ ∩ M]`; two rays: `z^1 z^(−1) = 0`, `R[x, y]/(xy)` | true | the empty case said in the README |
| `exists_fanRing_projections` (3.1) | fan of ℙ²; two rays; without the face hypothesis (σ the quadrant, τ the cone of `(1, 1)`, `(0, 1)`); non-injective `i : ℤ² → ℝ`, `(a, b) ↦ a`, with the zero cone | ℙ²: projections kill `xyw`; two rays: `a + bx + cy ↦ (a + bx, a + cy)` injective; without faces: `z^(e₁) z^(e₂) = z^(e₁+e₂)` in `R[Σ]`, projection to τ gives `0` on the left and `z^(e₁+e₂)` on the right, so no homomorphism; `i` non-injective: `ker i` in the zero cone, ring `R[ker i]`, projection injective | true; face hypothesis needed (negative control) | none |
| Free basis bullet (3.1) | four quadrants; associativity with lineality (fan `{ℝ}`) | `x^a y^b u^c v^d`, `ac = bd = 0`, bijective onto `ℤ²`; `{ℝ}`: `R[ℤ]` | true | none |
| Stanley–Reisner Check (3.1) | ℙ², ℙ¹ × ℙ¹; cone of `(1, 0)`, `(1, 2)` | nonfaces `{a, b, c}` give `xyw`; `{e₁, −e₁}`, `{e₂, −e₂}` give `xu`, `yv`; `(1, 1) = s(1, 0) + t(1, 2)` gives `t = 1/2`, not integral; `w² = z^(2,2) = z^(1,0) z^(1,2)` | true | none |
| `IsStrictlyConvexOnFan` (3.4) | φ = 1 on the rays of the ℙ² fan; `max(0, x)` and `min(0, x)` on the ℙ¹ fan | ℙ²: linear pieces `a + b`, `b − 2a`, `a − 2b`; 0 violations of agreement and strictness on `[−4, 4]²`; `max`: `l = x` gives `−1 < 0` at −1, `l = 0` gives `0 < 1` at 1; `min`: `l = x` on `ℝ_(≤0)` gives `1 > 0` at 1, fails | true; `min(0, x)` excluded | none |
| Additive form on lattice points (3.4) | ℙ² fan, φ as above | 6561 pairs `(p, q)` in `[−4, 4]²`: `φ(p + q) = φ(p) + φ(q)` iff a common cone, 0 failures; subadditivity holds in all | true | none |
| `exists_localModel_centralFibre` (4.4) | `B = ℝ`, `φ = max(0, m)`; ℙ² fan; three quadrants (non-convex support); empty family | node: `(m, h) = (h − m)(−1, 0) + h(1, 1)`, in P iff `h ≥ max(0, m)` (checked on `[−6, 6]²`), `q = xy`, quotient `k[x, y]/(xy)`; ℙ²: `xyw = z^(0,3) = q³`, `xy = z^(e₁+e₂, 2)` with `φ(e₁ + e₂) = 2` maps to `z^(e₁+e₂) ≠ 0`; three quadrants: `(1, 0) + (0, −1)` leaves the support, the monomial of `(1, −1, φ(1,0) + φ(0,−1))` is in the kernel and not in `(q)`; empty: `q` cannot exist, hypothesis vacuous only there | true; convex support needed (negative control) | none |
| Summary bullet 2 | as the two rows above | as above | agrees with 3.1 and 4.4 | none |
| Fantastack wording (1.3) | ℙ(1, 2): `β(e₁) = 2`, `β(e₂) = −1` on the complete fan of ℝ | each ray contains one `β(e_i)`; `σ̂` = cone(e₁), cone(e₂), {0}; `Σ̂` = proper faces of the orthant; `X(Σ̂) = 𝔸² ∖ 0` | same object as before | reworded (N01) |
| (−1)-curve Check (6.2) | trivial log point; standard log point | `Q = 0`: `(1, −1)` needs `α(1) = 0` for a unit, impossible; `Q = ℕ`: base part 1 maps to 0 in k; torsor of `(1, −1)` is `O_C(1)`, matching `f^*O(−D) = O_C(1)` since `−D² = 1` | true over the standard log point | base named (C01) |
| 5.3 comparison | AnabelianGeometryAndNonabelianChabauty §3.2 text | defines stable log curves over a standard log point, pulled back from the stable-curve moduli boundary | narrower than 5.3 | sentence added (C02) |
| Tripod Check (8.1) | `ζ_(0,r)`, `ζ_(1,r)` (`r < 1`), `ζ_(0,r)` (`r > 1`) | `|f| = r·1`, `1·r`, `r·r`: `t_f = −log r`, `−log r`, `−2 log r` | unchanged values | reworded (N01) |
| Addition: coker finite iff dual injective | `0 : ℤ → ℤ/2`; `0 : ℤ → ℤ`; `m : ℤ → ℤ` | coker ℤ/2 finite, dual `0 → ℤ` injective; coker ℤ, dual zero not injective; coker `ℤ/m`, dual `·m` injective for `m ≠ 0` | true over f.g. groups | none |
| Addition: non-strict Check | `ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1, 1)` | `(a, b) ↦ b − a mod 2` kills `(1, 1)`, kernel `{(a, a mod 2)}` = image (checked for `a ∈ [−5, 5]`) | coker ℤ/2, N not free, not strict | none |
| Addition: multiplication by ℓ | ℓ = 0, 1, 2 on the ray | images `{0}`, the ray, the ray; `nsmulHom 0` lands in the zero cone | true for all ℓ ∈ ℕ | ℓ = 0 stated |
| Addition: lattice alteration | `τ′ ⊆ τ`, β injective, finite cokernel | `β(L) ∩ span τ ∩ span τ′ = β(L) ∩ span τ′`; index divides `[N : β(L)]` | true | none |
| Addition: morphism direction Check | identity of `ℤ²`, rays fan → quadrant fan and back | each ray lies in the quadrant; the quadrant lies in no ray | morphism one way only | none |
| Lean docstring claims of absence | Mathlib and Tau Ceti trees | no `AlgebraicStack`, `QuotientStack`, coarse spaces, superforms, log structures on schemes; Tau Ceti has `ModObj.actionQuotient`, diagonalizable group schemes, prelog rings, rank-one points of adic spectra | docstring states what exists and what lacks | Layer 1 and Layer 5–6, 8 sentences made precise |

## Dependency check

```
depcheck: 128 roadmaps, 609 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. (An earlier run on an intermediate README printed
`depcheck: 122 roadmaps, 594 edges, 0 problem(s)`; the counts vary between runs.)

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
sections: 0 finding(s) against 98feba4946d3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Gate scans (read-only, the worker's own functions)

README and `Suggested.lean`: identifiers missing 0, process residue 0, private paths 0, LaTeX 0,
pull-request numbers 0, sorry'd data 0, `set_option` 0, never-cite names 0, statement hygiene 0,
empty sections 0, round labels 0, long fences 0, layer ids 0, target ids 0, imports 0, Lean length 0.
The addition: process residue 0, private paths 0, never-cite names 0, no gap wording. No
`gap:` token in the README. The padding probe selects no declaration of this file.

## Sources

No new work is cited; `sources.toml` keeps its 26 entries (25 certified, Olsson uncertified and
cited by its locators). The locators the new text uses (ACGS, Examples 2.12 and 2.19;
Geraschenko–Satriano, Definitions 2.4, 2.15, 3.2, Remark 2.3; GS I, Definition 1.47; GS-F, the
paragraph before Construction 1.17; Chan–Leung–Ma, §2.4; Mihatsch, Example 3.10) are in the
manifest. No text was requested.

## End goal

The filed "Why it matters for the library" gives a census of the papers that need the definitions
and names no end goal (no headline result and no roadmap through which it is reached); the
consumers are the papers of "Downstream consumers". The Summary therefore names no end goal.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Statement: a dictionary of definitions with basic facts and Checks | Summary, Scope and ownership | same |
| Scope and "left out" list | Summary, Scope and ownership | same |
| Builds on (list of roadmaps) | Exact supplier contracts | reworded, as the design recorded: each by section; AlgebraicGromovWittenTheory §3.1 (not on main, not in the merge order) carried as Tau Ceti's stable maps; PolyhedralAndCubicalComplexes, DifferentialGeometry and GeometricCurrents replaced by the carriers actually used (ScatteringDiagrams §§1.1, 1.5, ConeComplexesAndSubdivisions §9.1, Mathlib) |
| Toric stack | 1.1 | reworded (over any ring, non-strict case); filed Checks 1–3 same; the filed "ConeComplexesAndSubdivisions unit after §2.4" is carried as the addition ConeComplexesAndSubdivisions §2.5 |
| Toric Frobenius morphism | 1.2 | same |
| Toric Deligne–Mumford stack | 1.3 | reworded (the filed note settled by regular altered cones; coarse space over every ring); fantastack wording reworded (N01) |
| Virtual resolution | 2.1–2.2 | reworded (Cox presentations with Laurent factors, as the filed note asks) |
| Integral tropical manifold | 3.2 | same |
| Maximally degenerate Calabi–Yau space | 4.2 | same |
| Local model of a toric degeneration | 4.4 | same; the API fact `k[P_v]/(q) ≅ k[Σ_v]` stated in Lean (`exists_localModel_centralFibre`) |
| Monoid ring of a fan | 3.1 | same; filed Check 4 stated in Lean (`exists_fanRing_projections`) on the presentation `fanRing` |
| Multivalued piecewise linear function | 3.4 | same; lattice-point form `IsStrictlyConvexOnFan` added |
| Positive integral tropical manifold | 3.5 | reworded (GS-F's qualifiers ω bounded, ρ ⊄ ∂B) |
| Monodromy polytope | 3.6 | same |
| Open gluing data | 4.1 | same |
| Simple integral tropical manifold | 3.7 | same |
| Slab function | 4.3 | same |
| Punctured log curve | 6.1 | same |
| Basic punctured map | 6.4 | corrected: F08. Filed: "dual to the cone of tropical maps of type τ (vertex positions in the prescribed cones, edge lengths … with h(v′) − h(v) = ℓ_e u_e, and the puncture conditions)". Now: the cone of vertex positions and node lengths, "the puncture conditions do not enter", with the reason; framed types for non-simple `Σ(X)` |
| Contact order | 6.3 | same; Check 3 names the base of the (−1)-curve |
| Logarithmic stable map | 6.5 | same |
| Moduli stack of punctured maps | 6.6 | same |
| Tropical map | 5.5 | corrected: C01 (FIX-DESIGN~3). Filed: "restriction to faces of ω gives families over the faces". Now: restriction to a face on which no punctured-leg length vanishes gives a family for the graph with the vanishing edges contracted; on other faces it is not a family |
| Punctured map | 6.2 | same; the (−1)-curve Check names its base (C01 of REV-DESIGN~3, a Check, not the filed statement) |
| Supercurrent | 7.3 | same |
| δ-form | 7.4, 8.1 | same; tripod Check reworded (N01) |
| Wedge product of δ-forms | 7.5 | same |
| Essential skeleton | 8.3–8.4 | corrected: F06. Filed: "For a dlt minimal model it is the subcomplex of the dual complex spanned by the components of minimal weight (Nicaise–Xu)". Now: for `X_K` from a smooth proper family over a punctured k-curve with `K_X` semi-ample, `Sk(X_K)` is the whole skeleton `Sk(𝒳)` of a good minimal dlt-model, the union of the `Sk(X_K, ω_i)` (Nicaise–Xu, Theorem 3.3.3) |
| Integral of a δ-form | 8.2 | same, settled as the filed note asks: every polyhedral component of matching dimension contributes (the value `T(1)`) |
| Rule: one place per notion; general form where a narrower one exists | whole README | same; the narrower log curves of AnabelianGeometryAndNonabelianChabauty §3.2 named in 5.3 (C02) |
| Rule: no gaps | whole README, addition | same: stacky fans added to ConeComplexesAndSubdivisions as §2.5, everything else stated here |
| Rule: each definition a numbered section with its own Needs line | whole README | same |
| Rule: Suggested.lean declares what the pins can express, Checks as short statements | `Suggested.lean` | reworded: the binding acceptance-test principle governs; the file states the two statable headline facts with the definitions they need and names the others as not statable; Checks stay in the README |
| Why it matters | Summary, Downstream consumers | same (no end goal given) |
| Known sources | References, `sources.toml` | same (all seven papers recorded) |
| Suggested name | roadmap name | same |

## Beyond the filed text

- The presentation `fanRing` and its free-basis bullet; the Stanley–Reisner comparison Check with
  its negative control (3.1).
- The lattice-point form of strict convexity and the additive form for finite families of cones
  with convex support (3.4).
- The kernel computation of `k[P_v] → k[Σ_v]` (4.4).
- The two Lean headline statements and their generality (any additive map `i`, families of convex
  cones meeting in faces).
- In the addition: the ℓ = 0 case, the non-strict Check with `ℤ ⊕ ℤ/2`, the direction of the
  morphism Check.
- The comparison with AnabelianGeometryAndNonabelianChabauty §3.2 (5.3).
- Everything listed as beyond the filed text by the design reports stays.

## Doubts about the filed text

None new.

## Suspicious text

None. The filed text's workflow phrases ("planned in this roadmap by assignment 112", "another list
entry") were read as data and appear nowhere in the deliverables.
