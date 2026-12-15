# PKG-MinimalModelProgramDictionary

The package expands the accepted design (`packages/MinimalModelProgramDictionary/design/`, accepted
by REV-DESIGN-MinimalModelProgramDictionary~3 with 0 findings, two small corrections C01, C02 and one
note N01) into `packages/MinimalModelProgramDictionary/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.AG"`, as on main for LogCalabiYauPairs and AlgebraicModuliForArithmeticGeometryPartII)
and `additions.json` (`{"additions": []}`). `design/plan.json` is unchanged. Its `gaps` list is
empty, so the package writes no supplier addition. `sources.toml` is unchanged: no new work is cited,
and no `needs-references.toml` was written.

The README keeps all 10 layers and 39 targets (0.1–9.4) of the design, with every Examples and
Dependencies section, the Downstream consumers, Scope and ownership, supplier contracts and
References. One Prove item is deleted (0.1 (iii), now cited from Tau Ceti, see the removals). The
design has 142 Check bullets, the README 149: seven are added (0.1, 1.1, 2.4, 2.5, 4.1 and two in
9.2). It has 2403 lines.

## Headline theorems

| headline | README | status | Lean name or what is missing |
|---|---|---|---|
| Log pullbacks: `Δ_Y := f^*(K_X + Δ) − K_Y` is the only ℝ-divisor with `K_Y + Δ_Y ∼_ℝ f^*(K_X + Δ)` and `f_*Δ_Y = Δ`; the discrepancy depends only on the valuation | 0.3 | not statable | the pins have no dualizing complexes, no upper shriek functor and no canonical sheaf of a normal scheme, so `K_X`, `K_Y` and `f^*(K_X + Δ)` cannot be formed (Tau Ceti's canonical divisors come from Kähler differentials, on proper curves through `TauCeti.AlgebraicGeometry.canonicalDivisorOfSeparating` and on smooth surfaces, never on a singular normal scheme) |
| Atiyah flop (i): the blow-ups `X = Bl_(x,z) Z`, `X⁺ = Bl_(x,w) Z` of `Z = V(xy − zw) ⊂ 𝔸⁴_k` are smooth over `k` and small over `Z`, over any field | 2.4 | stated | `TauCetiRoadmap.MinimalModelProgramDictionary.smooth_and_isSmall_blowup_plane` |
| Atiyah flop (v): `Z` is not ℚ-factorial | 0.1, 2.4 | stated | `TauCetiRoadmap.MinimalModelProgramDictionary.not_isQFactorial_node` |
| Atiyah flop: crepancy | 2.4 | not statable | the canonical divisor of the singular `Z` (same lack as log pullbacks) |
| Atiyah flop: `F·ℓ = −1` | 2.4 | not statable without an ad hoc encoding | the pins have intersection numbers of line-bundle classes on a proper `k`-scheme (`TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber`), but stating it needs the fibre over the vertex written as a `k`-scheme with a closed immersion into `X` and the class of the exceptional ideal restricted to it: an encoding of this one example, not the README's notion of a degree on a contracted curve |
| Atiyah flop: `X⁺ → Z` is the `F`-flop of `X → Z` | 2.4 | not statable | `D`-flips: relative ampleness of ℝ-Cartier strict transforms, and flopping contractions (both need `K`) |
| A run with scaling on `Bl_p ℙ²`, `A = 4H − E`: `λ₀ = 1`, contracts `E`, `λ₁ = 3/4`, ends with `ℙ² → Spec k` | 4.2 | not statable | extremal contractions of a pair, runs of the program and Mori fibre spaces |
| Cox sheaves: unique up to graded isomorphism over an algebraically closed field; not over ℝ | 5.1 | not statable | a sheaf of `Cl(X)`-graded `O_X`-algebras and its quotient by a homogeneous ideal sheaf |

`Suggested.lean` states the two Atiyah-flop statements, with the four declarations they need:
`IsQFactorial` (0.1), `IsSmall` (1.1), `nodeRing` and `planeIdealSheaf` (2.4). Its module docstring
names the other headlines and what each lacks. Other notions of the README were considered and are
not stated: the (S₂) property of the canonical module (0.2 (iv), needs dualizing complexes), the
local estimate 0.4 (iv) (needs discrepancies), the Fano index 7.1 (needs `ω_X` of a Gorenstein `X`;
restricting to smooth `X` would narrow the README's statement) and the `D`-flop of a flopping
contraction (2.4, needs `K_Y`).

Ownership of the stated declarations: no roadmap on main or at an open head states the Atiyah flop,
smallness of a morphism or ℚ-factoriality as a definition (searches below). The node
`k⟦x, y, z, w⟧/(xy − zw)` appears in PurityForFlatCohomology (Checks on `Pic(U_R) ≅ ℤ` for the
completed local ring), in LogicAndDefinabilityInNumberTheoryPartII (an example) and in
AlgebraicModuliForArithmeticGeometryPartII (the projective quadric cone in `ℙ⁴_ℂ`, Checks). None of
them states non-ℚ-factoriality of the affine node or its small resolutions as a target. The pinned
Tau Ceti has no `IsQFactorial`, no small morphisms and no Atiyah flop.

## Elaboration

`lake env lean <board>/packages/MinimalModelProgramDictionary/Suggested.lean` was run from the content
checkout. The outcome is exactly **2** `sorry` warnings and no other message:

    Suggested.lean:78:8: warning: declaration uses `sorry`
    Suggested.lean:90:8: warning: declaration uses `sorry`

The first header also imported `Mathlib.AlgebraicGeometry.Noetherian` and
`Mathlib.RingTheory.Polynomial.Basic`; `#min_imports` reported "Imports are minimal, but can be
normalized" with both struck out. The final header is `module` plus four `public import` lines:
`Mathlib.AlgebraicGeometry.Morphisms.Smooth`, `TauCeti.AlgebraicGeometry.Blowup.IdealSheaf`,
`TauCeti.AlgebraicGeometry.Morphisms.IsoLocus` and
`TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Cartier.Inverse`. The file was re-elaborated with that
header and gave the same two warnings. There is no `set_option`, no sorry'd data, no `example`, no
`lemma`. `Spec` is noncomputable, so the file uses `@[expose] public noncomputable section`.

Two earlier errors were fixed on the way: `toWeilDivisorHom` lives in a section with
`[IsNoetherian X]`, so `IsQFactorial` takes that instance; and the generator `X 0 * X 1 − X 2 * X 3`
needed a type ascription to `MvPolynomial (Fin 4) k`.

**`#check @` comparison.** A scratch copy of the file had `#check @` of the six declarations
appended. The elaborated types are:

- `IsQFactorial : (X : Scheme) → [IsIntegral X] → [IsNoetherian X] → Prop`
- `@IsSmall : {X Y : Scheme} → (Y ⟶ X) → Prop`
- `nodeRing : (k : Type u_1) → [Field k] → Type u_1`
- `planeIdealSheaf : (k : Type u_1) → [inst : Field k] → Fin 4 → (Spec ↧(nodeRing k)).IdealSheafData`
- `smooth_and_isSmall_blowup_plane : ∀ (k : Type u_1) [inst : Field k] (j : Fin 4), j = 2 ∨ j = 3 → Smooth ((planeIdealSheaf k j).blowupToBase ≫ Spec.map (CommRingCat.ofHom (algebraMap k (nodeRing k)))) ∧ IsSmall (planeIdealSheaf k j).blowupToBase`
- `not_isQFactorial_node : ∀ (k : Type u_1) [inst : Field k] [inst_1 : IsDomain (nodeRing k)], ¬IsQFactorial (Spec ↧(nodeRing k))`

All binders are in the declarations' own signatures; none came from a `variable` block. These are the
README statements: any field, `j ∈ {2, 3}` for the planes `V(x, z)` and `V(x, w)`, smooth over `k`
through the composite with `Spec k[x, y, z, w]/(xy − zw) → Spec k`. The `IsDomain` instance of the
second theorem holds for every field (`xy − zw` is an irreducible quadratic form of rank 4), so the
statement is not vacuous; 2.4 (v) of the README says so.

The cited library declarations were checked the same way in a second scratch file. Two Tau Ceti
modules had no object files and were built first with
`lake build TauCeti.AlgebraicGeometry.CartierDivisor.Factorial TauCeti.AlgebraicGeometry.Morphisms.Modification.IsoLocus`
("Build completed successfully (10736 jobs)"). Elaborated types, as cited in 0.1, 1.1 and Scope:

- `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_injective`: `[IsIntegral X] [IsNoetherian X] [IsNormalScheme X]`, injective.
- `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_surjective`: `[IsIntegral X] [IsNoetherian X] [∀ x, UniqueFactorizationMonoid (X.presheaf.stalk x)]`, surjective.
- `AlgebraicGeometry.Scheme.Hom.mem_isoLocus_of_coheight_eq_one` and `two_le_coheight_of_mem_centre`: `[IsReduced X] [IsIntegral Y] [IsNormalScheme Y] [IsModification f] [IsLocallyNoetherian Y]`, `coheight y = 1 → y ∈ f.isoLocus` and `y ∈ f.centre → 2 ≤ coheight y`.
- `AlgebraicGeometry.Scheme.Hom.isoLocus : (X ⟶ Y) → Y.Opens`; `TauCeti.AlgebraicGeometry.IsContraction : (X ⟶ Y) → Prop`; `AlgebraicGeometry.Scheme.IdealSheafData.ofIdealTop : Ideal Γ(X, ⊤) → X.IdealSheafData`; `Order.coheight : α → ℕ∞`.

The README states each with these hypotheses (reduced source and normal, locally Noetherian, integral
target for the iso-locus lemmas; factorial local rings for surjectivity).

## Full gate on a scratch copy and the dependency check

Gate run on a scratch tree holding `README.md`, `Suggested.lean` and `metadata.toml`:

    gate MinimalModelProgramDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The only failure, `git=1`, is an artefact of the scratch copy, which is not a repository.

Dependency check, as the brief gives it:

    depcheck: 31 roadmaps, 127 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. `roadmaps resolve` on the README reports no cross-roadmap
citation and no Lean name found nowhere. Library names are outside its scope, so the backticked
library names the package added were checked by `#check` (above), and the remaining ones, all from
the design, by grep at the pins; all exist.

## REV-DESIGN-MinimalModelProgramDictionary~3/C01 (small correction) — applied

2.5 now opens: "Let (Y, Δ_Y) be a pair projective over S, with Y ℚ-factorial and K_Y + Δ_Y
ℝ-Cartier", citing BCHM Definition 3.10.6 "where the pair is log canonical" (BCHM states it for lc
pairs with X ℚ-factorial, which I read). A sentence says no singularity class is imposed so that a
run (4.1) may end at such a structure for any ℚ-factorial input, and that 3.1 asks the model to be
ℚ-factorial and dlt. 3.1 (e) gains the condition "(Y, Δ_Y) is ℚ-factorial and dlt" (BMP23
Definition 2.37, which asks it of both log minimal models and Mori fibre spaces) and (f) opens with
it (BIR12 Definitions 2.1–2.2). 2.5's *Needs:* is now "0.1, 0.2; AlgebraicModuliForArithmeticGeometryPartII
§1.3, §1.7, §3.1; for the Checks only, 0.3 and 0.4", and the Layer 2 Dependencies say "2.5 uses
0.1–0.2, with 0.3–0.4 for a Check". The review's instance is now a Check of 2.5 ("No singularity
class is imposed"), and 4.1 has the Check "Termination needs no dlt hypothesis" (the zero-step run).
4.2 still assumes dlt and is unchanged.

## REV-DESIGN-MinimalModelProgramDictionary~3/C02 (small correction) — applied

9.2 now paraphrases KOL23 Definition 1.41 in full (reduced proper `k`-scheme, smooth or a node at
codimension-one points, lc normalization with the reduced preimage of the non-normal locus, `K`
ℚ-Cartier, projective with `K` ample). The Prove sentence is one-directional: "over a perfect field k
a stable pair (X, 0) is a stable variety in the sense of KOL23 1.41", and it says the converse fails
because 1.41 asks neither pure dimension nor geometric reducedness. The review's instance (genus-2
curve ⊔ surface with ample `K`) is a Check.

Beyond the review: the restriction to a perfect field is new. 9.2's stable pairs are slc in the sense
of 9.1, whose codimension-one points are regular or nodes, as in KOL23 Definition 11.10; KOL23 1.41.1
asks smooth or a node. Over an imperfect field these differ. Check "Regular is not smooth over an
imperfect field": `p ≥ 5`, `k = 𝔽_p(t)`, the regular proper curve with affine part `y² = x^p − t`.
The route now says that over a perfect field the regular points of a scheme locally of finite type
are its smooth points.

## REV-DESIGN-MinimalModelProgramDictionary~3/N01 (note) — applied

Under "From TauCetiRoadmap.SchemeAndStackFoundations": §0.6 now lists 0.1, 0.2, 5.3, 7.3, 8.1 (0.1
was also missing: its *Needs:* cites §0.6 for Hartogs); §0.21 lists Conventions, 9.1, 9.3 and says
that Dedekind domains of characteristic zero are among the excellent rings (SchemeAndStackFoundations
§0.21 `excellent_examples`, which 9.3's Checks use); §2.21 lists 0.2, 9.1, 9.3. Under
AlgebraicModuliForArithmeticGeometryPartII, §1.7 lists 5.3. DeformationAndDerivedPatchingAlgebraPartII
§K0.7 lists 0.2, 9.1. Each added use was checked against the *Needs:* line of that section.

## Other changes to the design text

- **Opening overview** rewritten to the package shape. The `**Summary.**` paragraph has no Lean
  names and no section lists. The headlines carry their hypotheses; the Atiyah-flop headline now
  says "smooth over k" (the design said "smooth"). The neighbours are cut to five: the two
  AlgebraicModuliForArithmeticGeometryPartII / SchemeAndStackFoundations suppliers,
  DeformationAndDerivedPatchingAlgebra with its Part II, LogCalabiYauPairs with
  MultiplierIdealsOfPairsAndPointSeparation (compared by Checks), and Tau Ceti. The design's
  "Where it sits" list and the list of smaller suppliers moved out of the overview; they remain in
  the supplier contracts. The layer guide is `## How to read the build`, with a sentence on how the
  layers use one another (checked against every *Needs:* line).
- **Conventions.** The contraction bullet names Tau Ceti's `TauCeti.AlgebraicGeometry.IsContraction`
  and `TauCeti.AlgebraicGeometry.IsProjective`. The Lean-names bullet now admits the declarations of
  `Suggested.lean`.
- **0.1.** Defines `IsQFactorial` (integral Noetherian `X`, `m > 0`, image of
  `toWeilDivisorHom`). The pushforward bullet cites the Tau Ceti iso locus. (i) cites
  `toWeilDivisorHom_injective`. Former (iii) is deleted (see the removals) and former (iv), (v) are
  now (iii), (iv); the one citation of them (0.3) was renumbered. New Check "The multiple must be positive". The node Check points to 2.4 (v); the
  regular-implies-ℚ-factorial Check cites `toWeilDivisorHom_surjective`.
- **0.2.** "Over the open V of 0.1 (iii)" became "Over the iso locus of f (0.1), which contains every
  point of codimension ≤ 1".
- **1.1.** Exc(f) is the complement of the preimage of `isoLocus`. Defines `IsSmall` (coheight ≥ 2 on
  the source, that is `dim O_(Y,y) ≥ 2`). New Check "Smallness is measured on the source".
- **2.4.** The Atiyah flop is written on `nodeRing` and `planeIdealSheaf` (through Mathlib's
  `ofIdealTop`). (i) says why `X → Z` is an isomorphism off the vertex (`y` or `w` a unit makes
  `(x, z)` principal) and cites `smooth_and_isSmall_blowup_plane`. New (v): `Z` is not ℚ-factorial,
  with the `IsDomain` instance explained. The first Check now computes `F` in the chart
  `(x, u, w)`. New Check "The blow-up of the vertex is a resolution that is not small".
- **Scope and ownership.** New paragraph "Already in the library, cited". The empty
  "### Planned supplier additions" subsection is removed (the gaps list is empty).
- **Supplier contracts.** Mathlib: `MvPolynomial`, `ofIdealTop`, `Order.coheight`, and `Smooth` for
  2.4. Tau Ceti: `toWeilDivisorHom_injective`, `toWeilDivisorHom_surjective`, `isoLocus`, the two
  iso-locus lemmas, `IsContraction`, `blowupToBase`; `IsModification` also for 0.1.

## Duplication sweep and removals

Searches (`roadmaps grep` over main and 319–321 open heads; grep of the pinned Mathlib and Tau Ceti),
by object: "Atiyah flop", "flopping contraction", "Mori dream", "Cox ring", "contraction algebra",
"demi-normal|slc", "Mukai bundle", "Mori fibre space", "dlt modification", "terminalization",
"ℚ-factorial", "Gieseker", "T-singularit", "discrepanc", "small (morphism|resolution|contraction)",
"xy − zw|threefold node|conifold", "isoLocus". Findings:

- No roadmap states the Atiyah flop, flopping contractions, Cox sheaves, Mori dream spaces, Mori
  fans, contraction algebras, slc pairs, KSB families, Mukai bundles, Mori fibre spaces, dlt
  modifications or terminalizations.
- ℚ-factorial is used, not defined, in AlgebraicModuliForArithmeticGeometryPartII §§5.8–5.9 and
  CrystallineCohomologyPartII, and in AbundanceStatement (never cited).
- Gieseker: HigherTeichmullerTheoryDictionary (Higgs bundles on curves), BridgelandStability
  (Bogomolov–Gieseker inequality); neither defines Gieseker stability on normal projective varieties.
- T-singularities: K3SurfacesAndSymplecticBoundedness has tame quotient singularities, a different
  notion. AlgebraicFoliations Layer 11 has foliated discrepancies, a different notion.
- `IsSmall` hits are `MorphismProperty.IsSmall` in OrthogonalFactorization and
  CommRingFactorizationSystems (set-theoretic smallness, never cited).
- The node: see the headline paragraph above.

Removals and citations new at this stage, all from the pinned Tau Ceti:

1. **0.1 (iii) deleted.** The design proved that a proper birational `f : Y → X` between normal
   integral Noetherian schemes is an isomorphism over an open containing every point of codimension
   ≤ 1. Tau Ceti states it: `AlgebraicGeometry.Scheme.Hom.mem_isoLocus_of_coheight_eq_one` (iso over
   codimension-one points) and `two_le_coheight_of_mem_centre` (`TauCeti/AlgebraicGeometry/Morphisms/Modification/IsoLocus.lean`),
   for the largest such open `AlgebraicGeometry.Scheme.Hom.isoLocus`. The pushforward bullet cites
   them; 0.2, the only text that cited (iii), now cites the iso locus instead.
2. **0.1 (i).** The integral injectivity of the Cartier-to-Weil map on Noetherian normal integral
   schemes is `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_injective`; (i) proves
   only the real extension (flatness of ℝ over ℤ).
3. **0.1, Check.** Regular implies ℚ-factorial with `m = 1` cites
   `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_surjective`.
4. **Conventions.** Contractions are `TauCeti.AlgebraicGeometry.IsContraction` that are projective.
5. **1.1.** The exceptional locus is read through `isoLocus`.

No target is deleted. No notion moved down from a later roadmap, and nothing in the README is
unsupported: the gaps list is empty and every cited section was found (table below).

## Overlaps and ownership

The overlap report lists no open pull request that changes this roadmap, no id it cites that an open
pull request drops, and no id only an open revision defines. Closest open roadmaps by vocabulary:
LogCalabiYauPairs and AlgebraicModuliForArithmeticGeometryPartII (a revision of both),
AlgebraicFoliations, AlgebraicModuliForArithmeticGeometryPartII (another revision), and
AbundanceStatement. On main: LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII,
MultiplierIdealsOfPairsAndPointSeparation. LogCalabiYauPairs §§2.2–2.3 and
MultiplierIdealsOfPairsAndPointSeparation §9.10a own the narrower forms of discrepancies, which this
roadmap compares by Checks; that split is the design's and is unchanged. AlgebraicFoliations owns
foliated discrepancies and `K_ℱ` (§7.5, cited). AbundanceStatement is not cited. No object is owned
twice.

## Supplier citations (checked on main)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AlgebraicModuliForArithmeticGeometryPartII §3.1 | yes ("3.1 Contractions") | yes | contraction, projective case here |
| Conventions, 9.1, 9.3 | SchemeAndStackFoundations §0.21 | yes ("0.21 Regular maps, G-rings, J-2 rings, excellent rings and schemes") | yes | `excellent_examples` lists Dedekind domains of characteristic zero |
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes ("0.7 Cartier, ℚ-Cartier and ℝ-Cartier divisors and their curve pairing") | yes | ℚ-Cartier, ℝ-Cartier |
| 0.1, 0.2, 5.3 | SchemeAndStackFoundations §0.6 | yes ("0.6 Reflexive sheaves, reflexive hulls and Hartogs") | yes | Hartogs |
| 0.1 | SchemeAndStackFoundations §3.4 | yes ("3.4 Picard groups: divisor classes, excision, Picard groupoids") | yes | `Cl` of the quadric cone (Check) |
| 0.1, 1.1 | SchemeAndStackFoundations §4.11 | yes ("4.11 Modifications and strict transforms") | yes | strict transforms |
| 0.2, 9.1, 9.3 | SchemeAndStackFoundations §2.21 | yes ("2.21 Dualising complexes") | yes | normalised dualizing complexes |
| 0.2, 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes ("K0.7 Duality and the non-Cohen–Macaulay locus") | yes | dimension function |
| 2.4 | SchemeAndStackFoundations §0.3 | yes ("0.3 Proj, base change and the relative Proj") | yes | relative `O(1)` of a blow-up |
| 2.4 (Checks) | AlgebraicVectorBundles §4.1 | yes ("4.1 The weight grading and the recognition theorem") | yes | total space of `K_S` |
| 2.5, 5.3, 9.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes ("1.7 Ampleness, the Nakai–Moishezon criterion and Kleiman's criterion") | yes | relative ampleness |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §1.3 | yes ("1.3 Finite rank of Num(X/S) …and the relative Picard number") | yes | `ρ(Y/V)` |
| 3.1 | AlgebraicModuliForArithmeticGeometryPartII §1.5, §3.3 | yes ("1.5 Relatively nef invertible sheaves and ℝ-Cartier classes", "3.3 Semiample invertible sheaves and the section ring") | yes | unchanged citations of a changed section |
| 9.2 (Checks) | SchemeAndStackFoundations §4.15 | yes ("4.15 The moduli stack of stable pointed curves") | yes | stable curves |

## Adversarial pass

Rows cover every statement written or changed in this package and the headlines of the overview.
The design's rows for unchanged text stand (REV-DESIGN-MinimalModelProgramDictionary, ~2 and ~3).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsQFactorial` (0.1) | `𝔸²_k`; quadric cone `xy = z²`; the node; `m = 0` allowed | `𝔸²`: factorial local rings, `m = 1` by surjectivity; cone: `2L = div(x)`, `m = 2`; node: `mP` Cartier would give `mF·ℓ = 0` but it is `−m`; with `m = 0`, `0·D = 0` is Cartier for every `D` | true; `m > 0` needed | Check added |
| `IsSmall` (1.1), order direction | generic and closed points of `𝔸²`; `Scheme.le_iff_specializes` | `a ≤ b ↔ b ⤳ a`, so `coheight y` counts chains of generizations: generic point 0, closed point 2 = `dim O` | coheight = codimension | none |
| `IsSmall` on examples | Atiyah `X → Z`; `Bl_0 𝔸² → 𝔸²`; an isomorphism | `ℓ`: closed points and generic point have `dim O = 2`, small; `E` has generic point of coheight 1, not small; isomorphism: `isoLocus = ⊤`, vacuous | true | Check added (source vs target: image of `E` has coheight 2, so a target-side test would call it small) |
| 2.4 (i), smoothness | charts of `Bl_(x,z) Z`; `j = 0` control | chart `z = xu`: `x(y − uw) = 0`, strict transform `y = uw`, coordinates `(x, u, w)`; chart `x = zv`: `w = vy`, coordinates `(z, v, y)`; fibre over the vertex: `u` resp. `v` free, glued `u = 1/v`; `j = 0`: `(x)` is invertible, blow-up = `Z`, singular at the vertex | true for `j ∈ {2, 3}`, false for `j = 0`, so `hj` is needed | Lean statement |
| 2.4 (i), iso off the vertex | points of `V(x, z)` with `y ≠ 0` or `w ≠ 0` | `y` a unit: `x = zw/y`, so `(x, z) = (z)`; `w` a unit: `z = xy/w`, so `(x, z) = (x)` | invertible ideal, blow-up iso there | text added |
| 2.4 (ii) `F·ℓ = −1` | `(x, z)O_X` on the chart `(x, u, w)` | `(x, xu) = (x)`, `V(x)` maps onto `P`; `(x, z)O_X = O(1)_rel = O(−F)`, degree 1 on `ℓ` | `F·ℓ = −1` | Check sharpened |
| 2.4 (v) | `k = 𝔽_2`, `ℚ`, `ℂ`; `IsDomain` instance | `xy − zw` is homogeneous, so a factorization is into two linear forms; its polar bilinear form pairs `x` with `y` and `z` with `w` and has rank 4 in every characteristic, while a product of two linear forms has polar form of rank ≤ 2 | instance satisfiable for every `k`; theorem not vacuous | Lean statement |
| 2.4 vertex blow-up Check | chart `x ≠ 0` of `Bl_0 𝔸⁴` | `x²(y′ − z′w′)`; strict transform smooth; exceptional divisor = quadric `xy = zw ⊂ ℙ³ ≅ ℙ¹ × ℙ¹`, dimension 2 in a threefold | resolution, divisorial, not small | Check added |
| 2.5 (C01) | `(ℙ², L + ½C)`, `L` tangent to `C` at `p` | `a(E₁) = 1 − (1 + ½) = −½`; then `L′, C′, E₁` pairwise transversal at `q`, `a(E₂) = 1 − (1 + ½ + ½) = −1`; `L″·C″ = 0`, boundary snc with coefficients `1, ½, ½, 1`; `−(K + Δ) = 3H − H − H = H` | lc, not dlt, MFS over `Spec k` | applied |
| 4.1 Check | same pair | `(K + Δ)·line = −3 + 1 + 1 = −1`; `ρ = 1`; the one ray is negative, its contraction is the MFS | zero-step run terminates | Check added |
| 9.2 (C02) | genus-2 curve ⊔ surface with ample `K` | `K` Cartier and ample on each component; dimensions 1 and 2 | 1.41 stable variety, not pure dimensional | applied |
| 9.2 perfect field | `p = 5`, `k = 𝔽_5(t)`, `y² = x⁵ − t`; `p = 3`; point at infinity | `∂_y = 2y`, `∂_x = 0`: non-smooth at `y = 0, x⁵ = t`, residue field degree 5; there `x⁵ − t = y²`, so `m = (y)`, regular; at infinity `v² = u − tu⁶`, `∂_u = 1`, smooth; `p_a = (p − 1)/2 = 2`, `deg K = p − 3 = 2 > 0`; over `k̄`, `y² = (x − s)⁵` irreducible (odd exponent); `p = 3` gives `deg K = 0` (excluded) | stable pair, not a 1.41 stable variety | Check added, Prove restricted |
| overview, run with scaling | `Bl_p ℙ²`, `A = 4H − E` | `K + tA = (4t − 3)H + (1 − t)E`; on `E`: `t − 1`; on `H − E`: `3t − 2`; `λ₀ = 1`, contract `E`; on `ℙ²`: `−3 + 4t ≥ 0`, `λ₁ = 3/4` | agrees with 4.2 | none |
| overview, log pullbacks | `Bl_0 𝔸²`, `Δ = 0` | `K_Y = f^*K + E`, `Δ_Y = −E`, discrepancy 1, log discrepancy 2 | agrees with the Conventions witness | none |
| How to read the build | every *Needs:* line of Layers 5–9 | 5.x: 0.1, 1.1, 1.3, 5.x (Checks 2.4); 6.x: 0.5, 0.6, 1.1, 2.3, 2.4, 6.x; 7.x: 0.1, 0.2, 0.6, 7.x; 8.x: 0.2, 0.5, 8.1; 9.x: 0.1–0.4, 0.6, 8.1, 9.x | sentence matches | text added |

## Source issues

- KOL23, Definition 2.1 (`KOL23 line 3195`) remarks that a stable pair with Δ = 0 is a stable
  variety in the sense of 1.41. The slc pairs of 2.1.3 are demi-normal (Definition 11.10: codimension-one points regular
  or nodes), while 1.41.1 asks smooth or a node. Over an imperfect field a regular non-smooth point
  separates them (the 9.2 Check). KOL23 works in characteristic 0 from 2.4 on (`KOL23 line 3181`),
  so its theorems are unaffected; the README states the comparison over perfect fields.

## Questions

The review's two questions for the author are unchanged by this package and remain open:

- Does KM98 Chapter 3 state the terminal minimal model of 3.1 (d) without ℚ-factoriality? The
  review could not open KM98, and this package did not either; 2.4 does not depend on it.
- Is the two-dimensional regular-quotient form of a node in mixed characteristic meant to stay
  outside the roadmap (9.1 declares that a codimension-one point whose local ring contains no field
  is never a node)?

## Notes

- `F·ℓ = −1` could be stated with Tau Ceti's intersection numbers only through an encoding of the
  vertex fibre special to this example; the package leaves it to the README.
- Nothing suspicious was found in the text read (reviews, roadmaps, sources).
