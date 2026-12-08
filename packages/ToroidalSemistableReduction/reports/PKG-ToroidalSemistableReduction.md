# PKG-ToroidalSemistableReduction

Package of the accepted design (`design/README.md`, `design/plan.json`, review `REV-DESIGN-ToroidalSemistableReduction~4`,
accepted with the gaps `canonical-refinement-without-intersection` and `saturated-log-morphisms`). Files written:
`packages/ToroidalSemistableReduction/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.AG"`). `sources.toml`
and the `gaps` list of `design/plan.json` are unchanged (no new work cited, no new gap). Every layer, target, Check and
worked example of the design is kept: 9 layers 0–8, 32 targets, with Checks added in 4.4, 6.4 and 8.5.

## Headline theorems

| Headline | README | Status at the pins |
|---|---|---|
| Log smooth families over a discrete valuation ring (T. Saito) | 6.1 | not statable: no log structures, log smoothness, fine saturated fibre products, log regular pairs (CrystallineCohomology CR.5:log-algebra), hence no toroidal schemes or toroidal blow-ups |
| Residue characteristic zero over a discrete valuation ring | 6.2 | not statable: its conclusion is a projective morphism `X′ → X ×_R R′` to a scheme that is not affine; Tau Ceti has projectivity only over an affine base (`AlgebraicGeometry.Scheme.IsProjectiveOver`), projective morphisms are StableReduction §2.5 |
| Global form over a regular one-dimensional ℚ-scheme | 6.3 | not statable, same lack as 6.2 |
| Kempf–Knudsen–Mumford–Saint-Donat | 6.4 | **stated**: `semistableReduction_curve` |
| Weak semistable reduction for quasi-excellent schemes (Illusie–Temkin 3.10) | 8.3 | not statable: log regular pairs, log smooth integral morphisms |
| Abramovich–Karu | 8.4 | not statable: toroidal embeddings / toroidal morphisms (classical or log) |
| Karu, relative dimension at most three | 8.5 | **stated** in Karu's coordinate form: `semistableReduction_relDim_le_three` |
| Combinatorial weak semistable reduction; Karu's combinatorial theorem | 2.2, 2.3 | not statable: cone complexes, subdivisions and lattice alterations are ConeComplexesAndSubdivisions' carriers, absent at the pins |

The one definition needed to state the two: `HasSemistableCoordinatesAt f x` (README 4.4): regular local rings at x and f(x),
a regular system of parameters `t` of `O_{Y,f x}` (span = maximal ideal, length = `ringKrullDim`), elements `y_j` of the maximal
ideal of `O_{X,x}` with linearly independent classes in `CotangentSpace` over the residue field, and pairwise disjoint nonempty
index sets `c i` with `f^♯(t_i) = ∏_{j ∈ c i} y_j`. It is Karu's definition (Conjecture 1.3, formal coordinates at closed
points) in local rings, which is stronger (README 4.4, last Check: the nodal cubic `y² − x²(x+1)`); 8.5 and 6.4 deliver the
stronger form because toroidal schemes have Zariski boundaries (4.4, main statement and "fibres over a curve").

## Review notes applied

- **C01** (N^(c) for a morphism with horizontal rays): Conventions, cone-complex bullet, now says that for a morphism to the
  half-line that is not a slicing function `N^(c)` is the lattice alteration induced along ℓ by `cℤ ⊆ ℤ`
  (ConeComplexesAndSubdivisions §2.4, which states this for slicing functions: its line "N^(c) is the lattice alteration induced
  along ℓ by the subgroup cℤ ⊆ ℤ"), with the cellwise formula `(⊕ ℤv_i)^(c) ⊕ ⊕ ℤh_j`.
- **N01** (1.3 route, several zero cells): "on each connected component (one with a single zero cell, as
  ConeComplexesAndSubdivisions §9.1 requires; Σ_X has one zero cell for each connected component of X)".
- **N02** (6.4, uniformizer is not global): the route now uses the ideal sheaf `I_{o′}^N·ν_*O_Ỹ ⊆ O_Y` (`I_{o′}` the pull-back of the
  ideal sheaf of o′; the conductor contains a power of it) and the twist of `(nJ)^sat·O` by a power of `I_{o′}`
  (ToroidalEmbeddings §§5.3, 5.4).

## Other changes to the design text

- **4.4** now opens with the definition `HasSemistableCoordinatesAt` (Karu's definition in local rings), two bullets (generic
  point: only regularity; *fibres over a curve*: at a point of B with discrete valuation local ring and X regular, semistable
  coordinates at every point over b ⇔ the fibre is a reduced divisor with strict normal crossings support, with route), the
  main statement rephrased as "has semistable coordinates at every point, chosen so that …", and three new Checks (`x²` on `A²`,
  the blow-up chart, the nodal cubic separating local-ring from formal coordinates).
- **6.4** restated in scheme terms matching the Lean (B an integral regular separated k-scheme of finite type of dimension one;
  π surjective, separated, of finite type from an integral X; f finite surjective; the blow-up of an ideal sheaf supported in the
  fibre over o′; X′ integral and regular; fibre reduced snc ⇔ semistable coordinates over o′ by 4.4). *Needs* gains 4.4,
  ToroidalEmbeddings §5.4, Mathlib `AlgebraicGeometry.Scheme.IdealSheafData`, Tau Ceti
  `…IdealSheafData.isIso_blowupToBase_restrict_of_disjoint_support`. Checks added: π the identity; `t = x²y` (cover needed:
  the multiplicity-2 line survives every blow-up); `xy = t²` (blow-ups suffice there, but not in general: Reeve tetrahedra).
- **8.5** restated with the projective alteration and modification spelled out, the Lean form named, and a paragraph proving
  that "g an isomorphism over a nonempty open of `X ×_B B′`, f′ surjective" is equivalent to "g a projective modification of the
  proper transform P" (projectivity of morphisms between projective k-schemes being projectivity over k). Checks added:
  relative dimension 0 (dimension formula, miracle flatness ⇒ isomorphism) and B a point (resolution in dimension ≤ 3). The
  relative-dimension-1 Check now says why at most one block has two elements.
- Summary: the KKMS and Karu clauses say what they conclude; "How to read the build" mentions the coordinate form. Conventions
  "Names" lists the three Lean names. Supplier contracts: gap lines now in the form `What <Supplier> must provide (gap:<slug>)`;
  From Mathlib gains the names used by the Lean statements; From Tau Ceti gains `blowupToBase`,
  `isIso_blowupToBase_restrict_of_disjoint_support`, and a sentence on `IsProjectiveOver` being the only projectivity at the pins.
  Downstream consumers and Scope no longer call roadmaps "proposed"/"planned".
- A correction made while writing: a first draft of a 6.4 Check claimed that the blow-up of the A₁ point of `xy = t²` has an
  exceptional curve of multiplicity 2; the chart `y = x·t₁²`, `t = x·t₁` shows multiplicity 1 (it is the running witness), so
  the Check was replaced by `t = x²y` and the `xy = t²` case kept as the positive instance.

## What the README could not support; notions moved down

Nothing. No notion is taken from a roadmap later in the merge order. No statement was weakened to fit the Lean file; the
log-structure and projective-morphism headlines are named as not statable in the module docstring.

## Duplication sweep (by object)

No removal. Searched main (`content/TauCetiRoadmap`, `Completed`), the 41 open pull requests of the brief (`roadmaps grep`,
`roadmaps show` of AlgebraicFoliations, NormalizedLinksAndModelFunctions, WeightedBlowUps, ToricWeakFactorization,
WeightedResolutionCharacteristicZero, DefectOfValuedFields, SchemeAndStackFoundationsPartII, ConeComplexesAndSubdivisions,
LocalUniformization) and the pinned libraries:

- *weakly semistable* morphisms, *normalized base change*, *Abramovich–Karu*'s theorems: no roadmap on main states them; at open
  heads only ConeComplexesAndSubdivisions and ToricWeakFactorization cite Abramovich–Karu (combinatorics and factorization, cited
  here as suppliers or outside the scope).
- *Kawamata covers*: main hits are all Kawamata–Viehweg vanishing (AlgebraicModuliForArithmeticGeometry §9.10 and its consumers)
  or Alexeev–Hacon–Kawamata; no covering construction.
- *semistable reduction theorem*: main hit is PadicDifferentialEquationsAndRigidCohomology §RD.5.113 (Kedlaya, F-isocrystals),
  another object. LefschetzPencilsAndVanishingCycles states de Jong's Galois semistable *alteration* (ILO X Lemma 2.5), not a
  base change plus modification.
- *semistable coordinates*, *semistable pair*, *strictly semistable*: AInfCohomology (p-adic formal standard charts),
  AdicSpacesPartIV (formal schemes), ACC2 (semistable pairs of curves), SchemeAndStackFoundations §4.20 (the predicates 5.2
  compares with, cited). No roadmap states the chart condition of 5.1 over an arbitrary discrete valuation ring or the
  local-ring coordinate form of 4.4.
- *saturated morphism*: only PrismaticCohomologyPartIV, as a word (the declared gap stands).
- Pins: Tau Ceti has no log structures (`LogStructure`, `PrelogRing`, log scheme: no hit), no Kato criterion; its
  "semistable" files are semistable curves and dual graphs (StableReduction's objects). Mathlib: none.

Ownership against open work: checked against the 41 open pull requests listed in the brief and the board packages (no package
under review besides this roadmap's suppliers). `HasSemistableCoordinatesAt` has no other owner; its name occurs in no
roadmap.

## Elaboration

`lake env lean packages/ToroidalSemistableReduction/Suggested.lean`, run from the content checkout: exactly **2** warnings,
verbatim ``warning: declaration uses `sorry` `` at 94:8 (`semistableReduction_curve`) and at 122:8
(`semistableReduction_relDim_le_three`), no other message, exit status 0, about 4 s wall time.

Imports (header after `module`): `Mathlib.AlgebraicGeometry.Geometrically.Integral`,
`Mathlib.AlgebraicGeometry.Morphisms.Finite`, `…Morphisms.Smooth`, `…Morphisms.Separated`, `…Morphisms.FiniteType`,
`…Morphisms.UnderlyingMap`, `Mathlib.FieldTheory.IsAlgClosed.Basic`, `Mathlib.RingTheory.RegularLocalRing.Defs`,
`Mathlib.RingTheory.Ideal.Cotangent`, `Mathlib.Topology.KrullDimension`, and the Tau Ceti modules
`TauCeti.AlgebraicGeometry.Blowup.IdealSheaf`, `TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver`,
`TauCeti.AlgebraicGeometry.Scheme.Regular.Scheme`. An earlier version of the file had a bare `import Mathlib`. `#min_imports`
on that version printed `Aesop.BuiltinRules` (another package, left out), `Mathlib.AlgebraicGeometry.Geometrically.Integral`,
`Mathlib.Combinatorics.Quiver.ReflQuiver` and `Mathlib.Order.CompletePartialOrder` (the last two only reproduce the
instance paths that full Mathlib happens to pick). The header above names the modules of the carriers the statements use, and
the file elaborates with it. The three Tau Ceti modules supply carriers that Mathlib lacks at the pin: the regular-scheme class
`IsRegular`, `IdealSheafData.blowup` with `blowupToBase`, and `IsProjectiveOver`. Mathlib has only the ring-level
`IsRegularLocalRing` (`Mathlib/RingTheory/RegularLocalRing/Defs.lean`), which the definition uses.

Build products: the pinned Tau Ceti checkout is clean at the manifest's revision `2fd255d9`, and the `.olean` of each imported
Tau Ceti module is newer than its source. So no `lake build` was needed, and none was run. An earlier run of this job was
refused by the worker's targeted build for disk space (about 9 GB free against the 20 GB it reserves); the disk now has 76 GB
free.

Mechanical binder check: `#check @` of the three declarations (and `#print` of the definition) in a scratch copy, with
`pp.explicit`, under both headers (bare `import Mathlib` and the header above). The two outputs differ only in instance paths
and printing, all definitionally equal: the quiver of `Scheme` via `ReflQuiver.toQuiver` or via
`CategoryStruct.toQuiver`, the order on `Opens` via `CompleteLattice` or via `Order.Frame`, and `«over»` against `over`. Every
binder and hypothesis is the same. Elaborated
types: the definition takes only `{X Y} (f) (x)`; `semistableReduction_curve` carries `[Field k] [IsAlgClosed k] [CharZero k]`,
`B.Over (Spec k)`, `IsIntegral B`, `IsRegular B`, separated / locally of finite type / quasi-compact structure morphism,
`topologicalKrullDim B = 1`, `IsClosed {o}`, `IsIntegral X`, `Surjective π`, `IsSeparated π`, `LocallyOfFiniteType π`,
`QuasiCompact π`, smoothness of `π ∣_ {o}ᶜ`; `semistableReduction_relDim_le_three` carries both `IsProjectiveOver k`,
both `IsIntegral`, `f.IsOver`, `Surjective f`, `GeometricallyIntegral (f.fiberToSpecResidueField (genericPoint B))` and the
dimension bound. Each matches its README statement; nothing changed after the check (two set ascriptions, `Set (pullback …)`
read in `Type`, were replaced by `Set _` and `≠ ⊥` before it). The definition is `private`, as in other `module` files
without `public section` (NashBlowups on main); the gate accepts it. Library names of the README checked the same way at the
pins (all found): the Mathlib morphism classes, `Scheme.Hom.normalization`, `Scheme.Hom.stalkMap`,
`Scheme.Hom.fiberToSpecResidueField`, `GeometricallyIntegral`, `IsLocalRing.CotangentSpace`, `Ideal.toCotangent`,
`ringKrullDim`, `topologicalKrullDim`, `morphismRestrict`, the Dedekind lemmas; Tau Ceti `IsModification`,
`IdealSheafData.blowup`/`blowupToBase`/`isPullback_blowupMap_of_flat`/`isIso_blowupToBase_restrict_of_disjoint_support`,
`IsProjectiveOver`; `TauCeti.genericFiber`, `TauCeti.specialFiberι` by source (`TauCeti/AlgebraicGeometry/Fibers.lean`
lines 43, 61, namespace `TauCeti`; module not built, not imported).

## Gate and dependency check

Full gate on a scratch copy of the three files:

    gate ToroidalSemistableReduction: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

(`git=1` is the scratch copy's, not the package's.) Dependency check of the brief:

    depcheck: 48 roadmaps, 183 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Citation resolver (main ee5214c, 396 open pull requests): no Lean name found nowhere, and
one lead, "ToroidalEmbeddings §2.2: no roadmap ToroidalEmbeddings on main or in an open pull request". The resolver's earlier
leads on the SchemeAndStackFoundations names `Formal.SNCData`, `Formal.IsStrictNormalCrossings`, `Formal.DeJong.IsSVariety`,
`Formal.DeJong.SemistableConditions`, `Formal.DeJong.IsStrictlySemistable` and `Formal.DeJong.IsStrictSemistablePair` are
false positives. Each is declared in `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` on main (namespaces `Formal` and
`Formal.DeJong`, its §§4.17 and 4.20), and the README cites each under that roadmap's section.

ToroidalEmbeddings is a board package, at line 460 of the merge order, directly before this roadmap (461). Its README was
read at board commit eb01640, after its red-team repair round 2. Its headings are identical to those of the round-1 text
(c898abd), and every TE section cited here exists there (§§0.1, 2.1–2.3, 3.1–3.5, 4.1, 5.2–5.4, 6.1, 7.1–7.3, 8.1, 8.3,
9.1–9.3). Round 2 changed *Needs* lines, made the log-scheme sense explicit in the lifting criterion of 1.2, and narrowed
two statements of 9.2 to a perfect field: "a strict toroidal embedding has étale charts at its closed points", and "an snc
divisor on a smooth variety gives a toroidal embedding over k". The counterexample is `V(t^p − a)` over an imperfect field.
Every use of TE §§9.1–9.3 here is over a field of characteristic 0, which is perfect: 4.3 (Abramovich–Karu, Definition 0.1,
algebraically closed), 8.1 (Abramovich–Denef–Karu, characteristic 0) and 8.4. So no statement here changes.

Suppliers that are open roadmap pull requests: ConeComplexesAndSubdivisions (merge order 459) and LocalUniformization (431),
both new roadmaps, cited at their heads (CC §§0.1–11.2 incl. §2.4's `N^(c)`, §9.1, §10.1, §11.1–11.2; LU §3.2). Both
READMEs at those heads are identical to the copies the package was written against. The suppliers on main
(CrystallineCohomology, AdicCoefficientsAndComparisonsPartII, SchemeAndStackFoundations,
ResolutionOfSingularitiesCharacteristicZero, AbhyankarLemma, StableReduction) last changed on or before 2026-12-07. The
overlaps file says no other pull request changes this roadmap or drops an id it cites. `sources check` of the manifest:
0 problems.

## Adversarial pass (statements written or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `HasSemistableCoordinatesAt` (4.4, Lean) | `xy = π` over R at `(π, x, y)`; `x²y = π`; B integral at its generic point; closed immersion `Spec k → A¹` at 0 | `𝔪 = (x, y)`, classes independent, `π ↦ x·y`, one block of 2: holds; `u·x²y`: a block contains x twice (dependent) or `x²` (class 0): fails; `O_{B,η}` a field, m = 0, span ∅ = 0 = 𝔪, condition = regularity of `O_{X,x}`; `O_{Spec k}` has 𝔪 = 0 so l = 0, but m = 1 needs a nonempty block in `Fin 0`: fails | holds as intended | none |
| 4.4 Check `x²` on `A²` | uniformizer `u·s` | `u·x²`: one factor ∈ 𝔪² or two associates of x | no coordinates, true | new |
| 4.4 Check blow-up chart | every r.s.p. `t_1, t_2` of `O_{A²,0}` | image of 𝔪 is `(x, xv) ⊆ (x)`; each block has an element `x·w`, w a unit (else ∈ 𝔪²); two blocks → `[x]`, `[ux]` dependent | true | new (its first wording omitted the elements of `𝔪²`; rewritten for every r.s.p.) |
| 4.4 Check nodal cubic | `f = y² − x²(x + 1)`, char 0 | formally `f = (y − x√(1+x))(y + x√(1+x))`, classes `y ∓ x` independent; f irreducible in `k[x, y]`, prime in the local ring, `f ∈ 𝔪²` | formal yes, local-ring no | new |
| 4.4 *fibres over a curve* | `xy = t` at 0; `x²y = t`; non-flat (a component over b); b with local ring a field | `t = x·y` ⇒ fibre `V(x) ∪ V(y)` snc; `v_{V(x)}(t) = 2`, not reduced, and no coordinates; `f^♯(t) = 0` in a domain, no coordinates, fibre not a divisor; excluded by "local ring a discrete valuation ring" | holds | hypothesis narrowed from "B regular of dimension one, b closed" (an isolated point would have m = 0) |
| 6.4 / `semistableReduction_curve` | π = id; `t = x²y`; `xy = t²`; `y² = t` with `s^{e′} = t` vs `s² = t(t − 1)`; B′ a point | id: `f = id`, `I = ⊤`, `π′^♯(t) = t`, l = 1; `t = x²y`: the line `x = 0` has multiplicity `v(t) = 2` under every blow-up over 0 (strict transform keeps the valuation), after `s² = t`: `w = s/x`, `w² = y`, `s = xw` semistable; `xy = t²`: chart `y = x t₁²`, `t = x t₁`, fibre `x t₁ = 0` reduced; `y² = t`: `e′` even splits, odd leaves `y² = s^{e′}` non-reduced over 0, `s² = t(t−1)` keeps one place over 1 where g has valuation 1; B′ a point is excluded by `Surjective f` | holds | Lean: `Surjective f` kept for this reason |
| 6.4 Check (first draft, A₁) | `xy = t²` blow-up | chart computation gives E of multiplicity 1, not 2 | draft Check false | replaced (see above) |
| 6.4 Check, Reeve | Reeve tetrahedron `conv(0, e₁, e₂, e₁ + e₂ + r e₃)`, r ≥ 2, at height 1 | lattice points = vertices only, normalized volume r > 1; relative dimension = 4 − 1 = 3 | no height-1 unimodular subdivision | new; "relative dimension 2" corrected to 3 (Pick: height-1 triangles with only vertex points are unimodular) |
| 8.5 / `semistableReduction_relDim_le_three` | B a point; relative dimension 0; relative dimension 1; g onto a vertical component | B′ = point, m = 0: resolution of X (dim ≤ 3); dim formula `dim O_{X′,x} ≤ m`, blocks singletons, f′ étale + proper birational ⇒ iso; blocks of total size ≤ m + 1 ⇒ one block of 2 at most; a vertical component maps to a proper closed subset, excluded by `Surjective f′` | holds | Lean: the modification is stated as an isomorphism over a nonempty open of `X ×_B B′` plus surjectivity of f′, not as an isomorphism over an open of B′, which fails when the generic fibre of f is singular (X′ is regular) |
| 8.5 equivalence of the two forms | ⇒: `g(X′)` closed irreducible onto B′; ⇐: modification iso over dense W₀ ⊆ P | generic point of `g(X′)` over η′, in the integral generic fibre, so `g(X′) ⊆ P`, W open dense in P; `W₀ ∖ (other components)` open in `X ×_B B′`, P → B′ proper dominant hence onto | holds | new paragraph |
| Conventions, `N^(c)` for non-slicing ℓ (C01) | `ℓ(a, b) = 2a` on the quadrant, c = 2; regular cell `v`, `h` | `{2 ∣ 2a} = ℤ²`, matches 1.2 Check (`e₁ ↦ 2`, `e₂ ↦ 0`); `N^(c) ∩ (ℤv ⊕ ℤh) = (ℤv)^(c) ⊕ ℤh` | holds | applied |
| 1.3 route, components (N01) | Σ_X of `R[x, y]/(xy − π) ⊔ Spec R` | two zero cells, one per component; §9.1 applies to each | holds | applied |
| 6.4 route, ideal sheaves (N02) | local generator s of `I_{o′}` | `(I^N ν_*O)^n = s^{nN} ν_*O`, Rees algebra `ν_*O[s^N T]`, Proj = `Spec ν_*O` = Ỹ locally; conductor ⊇ `I_{o′}^N` since ν finite and iso off the fibre | holds | applied |
| Summary KKMS / Karu clauses | compared with 6.4 and 8.5 statements | "totally ramified over o" = `f⁻¹(o) = {o′}` (residue fields k); "regular total space, fibre reduced snc" = 6.4; Karu clause = 4.4 coordinates | agree | new wording |
| Lean context | `#check @` of the three declarations | every hypothesis of the README statements is a binder of the declaration; no section `variable`s exist | holds | none |

## Sources

No new work cited; no `needs-references.toml` written. Locators added to the README are into texts already recorded: Karu,
Theorem 1.1 (printed p. 111), Conjecture 1.3 (p. 112), Theorem 1.6 (p. 114), checked at karu2000 lines 24–35, 49–59,
120–121; Kempf–Knudsen–Mumford–Saint-Donat as before (uncertified, by locator).

## Untrusted text

Nothing in the review, the supplier READMEs or the sources asked for an action outside this job.

## Maintainer notes

- This run found the package folder reset to the design stage (no README, `Suggested.lean`, `metadata.toml` or report). The
  previous run's output, kept by the worker, was put back unchanged except for two things. The import header of
  `Suggested.lean` now names Mathlib modules instead of a bare `import Mathlib` (Elaboration above). This report was
  updated for this run's checks: elaboration, binder check, full gate on a scratch copy, depcheck, resolver, the supplier
  heads and `sources check`.
- The only problem the previous attempt was refused for was disk space for the targeted Tau Ceti build. That is now
  resolved: 76 GB free. All three imported Tau Ceti modules have up-to-date object files at the pin.
