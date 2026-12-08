# PKG-LocalUniformization: package of the accepted design

Inputs: `packages/LocalUniformization/design/` (README, plan, accepting review `REV-DESIGN-LocalUniformization~5`
with format notes N01–N03 and one question for the author), the manifest, content main `e3d2722`, the
open roadmap heads (index of 2026-12-08T01:55Z), the merge order (LocalUniformization at line 431,
after IntegralClosureOfIdealsAndReductionsPartII). Files written: `packages/LocalUniformization/README.md`,
`Suggested.lean`, `metadata.toml` (`topic = "math.AG"`, as ResolutionOfSingularitiesCharacteristicZero),
`sources.toml` (wording only), this report. `design/plan.json` is unchanged: its one gap
`principalization-by-blowups` still holds (ResolutionOfSingularitiesCharacteristicZero §7.7 on main
asserts a projective birational modification and "no claim that its general centres are regular", not
blow-ups over `V(J)`), and the README states it as
"What ResolutionOfSingularitiesCharacteristicZero must provide (gap:principalization-by-blowups): …" in
that supplier's subsection, with the plan's `needs` text verbatim.

## Headline theorems

Listed before writing `Suggested.lean` (the deep results the roadmap is named by), with their status:

| Headline (README) | Status at the pins |
|---|---|
| Abhyankar inequality for Noetherian local domains (§0.3) | stated: `rationalRank_add_trdeg_le_ringKrullDim` |
| Its equality case: `Γ_V` free of finite rank, `κ_V/κ_R` finitely generated (§0.3) | stated: `free_and_fg_of_rationalRank_add_trdeg_eq` |
| Existence and uniqueness of monomial valuations, `α ∈ ℝ_{≥0}^d`, every residue characteristic (§1.2) | stated: `existsUnique_monomialValuation` |
| Equivalence of the forms of local uniformization on an integral Noetherian scheme (§3.2) | stated: `hasLocalUniformization_tfae` ((a), (c), (d); (b) is (a) by §2.1) |
| Knaf–Kuhlmann: smooth uniformization of valuations without transcendence defect (§5.1) | stated: `exists_smooth_model_of_abhyankar` |
| Zariski: local uniformization of function fields in characteristic zero (§6.1) | stated: `exists_smooth_model_of_charZero` |
| Cofinal form over Noetherian quasi-excellent `ℚ`-schemes (§6.2) | cofinal form stated: `isUniformizable_of_charZero`; logarithmic form not statable (below) |
| Local uniformization in dimension at most three (§6.4) | stated: `hasLocalUniformization_of_dim_le_three` |
| Novacoski–Spivakovsky reduction to height one (§7.1) | stated: `hasLocalUniformization_of_height_one` (local-uniformization form) |
| Temkin's reduction to height one (§7.3) | cofinal form stated: `isUniformizable_of_height_one`; logarithmic form not statable |

Not statable: the logarithmic forms (§§3.3, 6.2, 7.3) need "the reduced `f⁻¹(D ∪ Z)` is a strict normal
crossings divisor at `x′` on a regular scheme". Neither pin has strict normal crossings divisors on
schemes (searched Mathlib and Tau Ceti for normal crossings; Tau Ceti has only
`TauCeti.SmoothPair.AlgebraicChart`, an étale chart over a field); SchemeAndStackFoundations §4.17 plans
them. The module docstring says so; nothing is stated in their place.

Definitions kept, each needed by a headline, all with real bodies on native carriers: `Dominates`
(centre equals maximal ideal, through Tau Ceti `Valuation.centerIdeal`), `IsLocalBlowup` (Mathlib
`LocalSubring.ofPrime` of `R[s]` at the centre), `HasLocalUniformization`, `IsCentre` (a morphism
`Spec V ⟶ X` restricting to the generic point, via Mathlib `Scheme.fromSpecStalk`), `IsUniformizable`
(cofinal among blow-ups along nonzero ideal sheaves of finite type, Tau Ceti `IdealSheafData.blowup`),
`IsQuasiExcellentRing`, `IsQuasiExcellentScheme`. The last two restate SchemeAndStackFoundations §0.21's
`IsJ2`/`IsQuasiExcellentRing` (on main, in its `Suggested.lean` as
`TauCetiRoadmap.SchemeAndStackFoundations.Excellence.IsQuasiExcellentRing`, a different fully qualified
name) on Tau Ceti's `TauCeti.Excellence.IsGRing` and `TauCeti.Excellence.regularLocus`; the README's
Conventions and Scope say that §0.21 owns quasi-excellence and that the Lean definitions exist only
because `Suggested.lean` imports no roadmap. Without them §6.4 and the cofinal forms would not be
statable, though the carriers are at the pins.

Narrower in Lean than in the README, by design of the acceptance test (no generality mismatch: each
Lean statement is one assertion of its README target at the target's own generality): the lexicographic
clause of §0.3, (b) of §3.2, the monomialization forms of §7.1, the logarithmic forms. The design's
earlier list of names (`IsLocalBlowup`, `HasLocalUniformization`, `rationalRank_add_trdeg_le_ringKrullDim`,
`existsUnique_monomialValuation`, `exists_smooth_model_of_abhyankar`, `hasLocalUniformization_of_height_one`)
is kept and extended.

## What the README could not support; notions moved down

Nothing: every target of the plan (34, all with Checks) has its section; no target was dropped. No
notion was moved down from a later roadmap; every cited supplier is on main or earlier in the merge order
(DefectOfValuedFields and IntegralClosureOfIdealsAndReductionsPartII are open new-roadmap pull requests at
lines 426 and 430).

## Changes against the design

- Opening overview rewritten in the package shape (≈510 words): four numbered headline theorems with
  hypotheses (Abhyankar inequality; monomial valuations; Knaf–Kuhlmann with Zariski; the two height-one
  reductions), five neighbours with what passes, layer guide under `## How to read the build` ("below").
- Conventions: rational rank as Mathlib's `Module.rank ℤ` of the additive value group (as
  DefectOfValuedFields §8.1); `Dominates`; centres on schemes as morphisms (`IsCentre`); nonzero ideal
  sheaves (`⊥` the zero ideal sheaf) of finite type; quasi-excellence (SchemeAndStackFoundations §0.21);
  local rings of `k`-models as algebraic local rings, smoothness at a point as formal smoothness of the
  local ring.
- Lean names placed at their targets: §§0.1, 0.3, 1.2, 2.1, 3.1, 3.2, 3.3, 5.1, 6.1, 6.2, 6.4, 7.1, 7.3.
  §2.1 adds that, `R` having fraction field `K`, a local blow-up is `R[s]_V` for finite `s ⊆ V` (the
  fractions `aᵢ/bᵢ`), the form `IsLocalBlowup` uses.
- Review notes: N01 (§7.2, first Check) "with `D = V(y)` and `E = ∅` the pair is regular along `Y`" →
  "with `V(t) = V(y)` and `E = ∅`, `X` is regular and `V(y)` is a strict normal crossings divisor along
  `Y`"; N02 (§7.3) "valuation … on an integral member" → "valuation … with a centre on an integral
  member" (twice); N03 (§7.3) *Needs:* now `§§0.1, 0.3, 3.3, 7.2`. The review's question (published text of
  KK09 Theorem 1.6) is unchanged: §5.6 omits the residue clause, so it does not depend on it.
- Supplier contracts: Mathlib list gains `LocalSubring.ofPrime`, `IsLocalRing.ResidueField`,
  `Scheme.functionField`, `genericPoint`, `Scheme.fromSpecStalk`, `Scheme.IdealSheafData`,
  `Scheme.IsSeparated`, `IsClosedImmersion`, `Scheme.residueField`, `topologicalKrullDim`,
  `Algebra.FormallySmooth`; Tau Ceti list gains `Valuation.isPrime_centerIdeal`,
  `TauCeti.Excellence.IsGRing`, `TauCeti.Excellence.regularLocus`. "Already in the library" names G-rings
  and regular loci.
- `sources.toml`: "(outside the design)" → "(outside this roadmap)" in four locators; "Correction(s) the
  design makes" → "… the roadmap makes"; "not compared at triage" → "its numbering was not compared".
  No key added or renamed.

## Duplication sweep (by object)

No removal this round; the design's ownership stands. Searched the pins (Mathlib and Tau Ceti) and all
roadmaps on main and at the 384 open heads (`roadmaps grep`, which covers the 38 of
`open-pull-requests.md`) for: local uniformization, monomial valuation, quasi-monomial, local blow-up,
quadratic and monoidal transforms, Perron transform, Sally's theorem, rational rank, uniformizable, very
good parameters, the associated graded ring of a regular local ring, the Abhyankar inequality, the order
valuation, inertial generation, positive bases.

- Pins: none of rational rank, monomial or quasi-monomial valuations, local blow-ups, local
  uniformization, Perron or quadratic transforms, Sally's theorem, the associated graded ring of a
  regular local ring as a polynomial ring. Hits that are other objects: Tau Ceti's
  `TauCeti.Place.ramificationIdx_restrict_sup_of_isGalois` (Abhyankar's lemma on ramification in
  composita), Tau Ceti `RingTheory/RegularLocalRing/DimensionTwo.lean` (freeness and factoriality of
  two-dimensional regular local rings, not quadratic transforms), Mathlib's order valuation of Laurent
  series.
- Roadmaps: monomial valuations are defined only in the two special cases the Scope names
  (LogCalabiYauPairs §3.2, open, other author; IntegralClosureOfIdealsAndReductionsPartII §12.9);
  DiamondSixOperations (main) uses one in a Check, PadicDifferentialEquationsAndRigidCohomology and
  ShimuraCompactifications (main) inside routes, none defines one. "Local uniformization" elsewhere is
  Gabber's (EtaleDualityAndPerverseSheavesPartII Layer 2), the colimit form (ArcTopologyAndDescent §0.7),
  or a citation (ClassicalAdicEtaleCohomologyPartII, AdmissiblePairsAndPadicHodgeStructures,
  LogicAndDefinabilityInNumberTheoryPartII, DefectOfValuedFields). The Abhyankar inequality elsewhere is
  for field extensions (LocalFieldsRamificationPartII §5.3, cited; AxKochenErshov, AdicSpacesPartV,
  QuadraticFormInvariantsPartII). "Local blowup" in ModularCurvesPartII, NeronModelsAndSemistableAbelianVarieties
  and PerfectoidShimuraVarieties is a chart computation, not the notion of §2.1. Quasi-excellence:
  SchemeAndStackFoundations §0.21 (cited; see above).
- Overlap file: no open pull request changes this roadmap or drops an id it cites; the closest roadmaps
  (DefectOfValuedFields, AdicCoefficientsAndComparisonsPartII, IntegralClosureOfIdealsAndReductionsPartII,
  LogicAndDefinabilityInNumberTheoryPartII, NashBlowups) were compared in the design review and nothing
  changed in what they own.

## Citations resolved this round

On main (`e3d2722`), by heading: LocalFieldsRamificationPartII Conventions, §§2.1, 2.3, 5.1, 5.2 (run-in
heading "5.2 Height and the coarsening chain"), 5.3; ResolutionOfSingularitiesCharacteristicZero §§7.5,
7.7; AdicCoefficientsAndComparisonsPartII §§PA.0.8, PA.0.10–PA.0.12, PA.1.3 (run-in), Layers PA.1, PA.4,
PA.6; SchemeAndStackFoundations §§0.21, 4.11, 4.13, 4.16–4.20; ArcTopologyAndDescent §0.7; EllipticKTheory
§6.4; LogicAndDefinabilityInNumberTheoryPartII §1.3b; ClassicalAdicEtaleCohomology §2.4;
EtaleDualityAndPerverseSheavesPartII Layer 2. At the open heads: DefectOfValuedFields (#4714 head)
Conventions, §§2.1, 2.3, 8.1, 8.4; IntegralClosureOfIdealsAndReductionsPartII (#4686 head) Conventions,
§§8.1 (a)–(c), 9.6, 12.2, 12.5 (c), 12.7 (c), 12.9; LogCalabiYauPairs (#4246 head) §3.2.

`roadmaps resolve` on the package README: no cross-roadmap citation and no Lean name found nowhere
("Lean names outside TauCetiRoadmap were not checked"). The library names were then checked at the pins
by a script over every backticked dotted or camel-case name (53 resolved; the four non-names it flagged
are `Suggested.lean`, `j_k`, `mS`, `v_w`), and the ambiguous ones opened by hand:
`TauCeti.IsRegularLocalRing.isDomain` (`RingTheory/RegularLocalRing/Basic.lean`, instance at line 164),
`TauCeti.IsRegularRing.of_isLocalization` (same file, `namespace IsRegularRing`),
`TauCeti.AlgebraicGeometry.IsRegular` (`AlgebraicGeometry/Scheme/Regular/Scheme.lean` line 68),
`TauCeti.AlgebraicGeometry.IsModification.birational` (`Morphisms/Modification/Basic.lean` line 70),
`TauCeti.Excellence.IsGRing` (`RingTheory/RegularLocalRing/GRing.lean` line 57),
`TauCeti.Excellence.regularLocus` (`RingTheory/RegularLocalRing/Locus.lean` line 61),
`Valuation.centerIdeal`/`Valuation.isPrime_centerIdeal` (`RingTheory/Valuation/Center.lean`), Mathlib
`LocalSubring.ofPrime` (`RingTheory/LocalRing/LocalSubring.lean` line 89), `Scheme.IdealSheafData` with
`ideal_bot` (`AlgebraicGeometry/IdealSheaf/Basic.lean` line 178: `⊥` is the zero ideal sheaf).

## Adversarial pass

| Statement | Instances tried | Values computed | Result, change |
|---|---|---|---|
| `rationalRank_add_trdeg_le_ringKrullDim` | `k[x,y]_{(x,y)}` order valuation; `ℤ_{(p)}` with itself; `R = K` a field; the non-Noetherian `V` of `(1, √2)` as its own `R` | `1 + 1 = 2 ≤ 2`; `1 + 0 ≤ 1`; domination forces `V = K`, `0 + 0 ≤ 0`; `rr = 2 > 1 = dim`, excluded by `IsNoetherianRing` | holds; Noetherian hypothesis needed (README Check) |
| rational rank as `Module.rank ℤ` (Conventions) | `ℤ + ℤ√2`; `ℚ`; `ℤ²` | `2` (`1, √2` independent over `ℤ`); `1` (any two rationals dependent); `2` | equals `dim_ℚ(ℚ ⊗ Γ)`; a generator count would give `∞` for `ℚ` |
| `free_and_fg_of_rationalRank_add_trdeg_eq` | order valuation; `(1, √2)`; `ℤ_{(p)}[y]_{(p,y)}` with `(1, 1/2)`; a valuation with `Γ = ℚ` on `k[x,y]_{(x,y)}` | `Γ = ℤ`, `κ_V = k(y/x)`; `Γ ≅ ℤ²`, `κ_V = k`; `1 + 1 = 2`, `Γ = ½ℤ`, `κ_V = 𝔽_p(y²/p)`; `1 + 0 < 2` so no claim on the non-free `ℚ` | holds |
| `existsUnique_monomialValuation`, values | `(1, √2)`: `x + y`, `y² − x³`; `(1, 0)`: `x + y`; `α = 0`; `d = 0`; `ℤ_{(p)}[y]_{(p,y)}`, `(1, 1/2)`, `p − y²` | `min(1, √2) = 1`, `min(2√2, 3) = 2√2`; `min(1, 0) = 0` (minimum over positive weights would give `1`); trivial, every unit sum nonzero, value `0`; `R = K`, only `s = {()}`, value `0`; `min(1, 1) = 1` | holds |
| same, minimality and uniqueness | `(1, 0)`, competitor `w ≥ 0` on `R` with `w(x) = 1`, `w(y) = 0`; `(1, 1)`, `w(f) = ord_t f(t, t + t²)` | `f = xᵉg`, `g ∉ (x)`: `w(f) = e + w(g) ≥ e = v(f)`; `w(y − x) = 2 > 1 = v(y − x)`, `w ≥ v` and `w ≠ v` | the least valuation is unique; scaling by `2` breaks `v(yᵢ) = αᵢ` |
| `Dominates` | `k[x,y]_{(x,y)}` with the order valuation, the `x`-adic valuation, the trivial `V = K` | centre `m`; centre `(x) ≠ m`; centre `0 ≠ m` | only the first dominates; "`R ⊆ V`" alone would admit the second |
| `IsLocalBlowup` | order valuation, `s = {y/x}`; `s = ∅`; cusp `k[t², t³]_{(t², t³)}`, `s = {t}`; `s = {1/x}` | centre of `R[y/x]` is `(x)` (`y/x − c` has value `0`), localization `k[x, y/x]_{(x)} = V`; `S = R`; `k[t]_{(t)}`; `v(1/x) = −1`, no `h`, not a local blow-up | holds; localization at a non-centre prime is excluded by construction (§2.1 Check) |
| `HasLocalUniformization` | regular `R`; cusp; `R = K` | `s = ∅`; `k[t]_{(t)}`; `S = K`, dimension `0` | holds |
| `IsCentre` | `A¹_k`, `V = k[t]_{(t)}` with `k[t] ⊆ V`; the constant map to the origin; line with doubled origin | generic point on `Spec K`, centre point `(t)`; restriction to `Spec K` is the origin, rejected; two centres, both accepted | holds |
| `hasLocalUniformization_tfae` | cusp `Spec k[t², t³]`, `V = k[t]_{(t)}`; regular `X`; `I = ⊥`; a non-reduced modification `Y` | (a) by `s = {t}`, (c) by `I = (t², t³)` with chart `k[t]`, (d) by the normalization; all three by `s = ∅`, `I = ⊤`, identity; blow-up empty, no lift (excluded by `I ≠ ⊥`); a regular stalk is a domain with fraction field `K`, so (d) ⇒ (a) is unaffected | holds |
| `IsUniformizable` | `A¹_ℚ`, `V = ℚ[t]_{(t)}`; `A²_ℚ`, order valuation, `I = (x², y²)`; `J = ⊥` | every nonzero `I` invertible, `J = I`, `h = 𝟙`; `Bl_I` singular at the centre, a further blow-up regular (char 0); no lift into the empty scheme | holds; `I ≠ ⊥`, `J ≠ ⊥` as in §3.3's Check |
| `exists_smooth_model_of_abhyankar` | `k(x)`, `v(x) = 1`, `Z = {x³/(x + x²)}`; `k(x, y)` with `(1, √2)`; trivial `V = F`; `𝔽_p(t)(x)` at `x^p − t` | `S = k[x]_{(x)}`, `n = 1`, `z = (1 + x)⁻¹·x²`; `S = k[x,y]_{(x,y)}`, `n = 2`; `S = F`, `n = 0`, formally smooth as `F/k` is separably generated; `κ_V = k(t^{1/p})` not separably generated, hypothesis false | holds; formal smoothness excludes regular non-smooth points over imperfect `k` (`y² = x^p − t`) |
| `exists_smooth_model_of_charZero` | cusp `y² = x³` over `ℚ`, branch valuation, `Z = {y/x}`; trivial `V` | `S = ℚ[y/x]_{(y/x)}`, fraction field `ℚ(y/x) = F`; `S = F` | holds |
| `IsQuasiExcellentRing` / `IsQuasiExcellentScheme` | a field; `k ⋉ k`; a Noetherian local domain with non-reduced completion | G-ring (Artinian) and J-2; regular locus empty, open, so quasi-excellent (as SchemeAndStackFoundations §0.21's Check); not a G-ring | agrees with §0.21 |
| `isUniformizable_of_charZero` | `A¹_ℚ`; `Spec ℤ` | all residue fields of characteristic `0`, uniformizable; residue fields `𝔽_p`, excluded, though its function field `ℚ` has characteristic `0` | the residue-field hypothesis is the right "`ℚ`-scheme" (a function-field condition would admit `Spec ℤ`) |
| `hasLocalUniformization_of_dim_le_three` | cone `z² = xy`; `A²_ℤ` with doubled zero section | dimension `2`, blow-up of the vertex regular; dimension `3`, not separated, excluded by `hsep` | holds |
| `hasLocalUniformization_of_height_one` | algebraic local rings over `k`; height `0`; the class `{k[x,y]_{(x,y)}}` | closed under `R/p`, `R[s]_q`, isomorphism; `V = K` forces `A` a field, `S = K`; `R/(x)` missing, hypothesis `hquot` fails | holds |
| `isUniformizable_of_height_one` | Noetherian quasi-excellent `ℚ`-schemes; lexicographic valuation on `A²_k` | closed under modifications and closed immersions, hypothesis and conclusion by §6.2; constituents `x`-adic and `y`-adic of `k(y)` of height one | holds |
| §7.2 first Check (N01) | `A²`, `Y = V(y)`, `t = y`, `E = ∅` | `C = A/(y)`, `0 = Ann(1)`, `a = 1`; `V(t) = V(y)` smooth, so a strict normal crossings divisor along `Y` | holds |
| Conventions, local rings of models | `k[x]_{(x)}`; `F`; `k[x]_{(x)} ⊆ k(x, y)` | local ring of `A¹_k`; generic point; fraction field `k(x) ≠ F`, not an algebraic local ring of `F/k` | holds |

## Elaboration

`lake env lean packages/LocalUniformization/Suggested.lean` (run from the content checkout): 10 warnings
"declaration uses `sorry`" (lines 68, 80, 99, 161, 196, 217, 241, 251, 266, 286), no other message. Four
Tau Ceti modules had no object file and were built first with `lake build <module>`:
`TauCeti.AlgebraicGeometry.Blowup.IdealSheaf`, `TauCeti.AlgebraicGeometry.Morphisms.Modification.Basic`,
`TauCeti.RingTheory.RegularLocalRing.GRing`, `TauCeti.RingTheory.RegularLocalRing.Locus`
(`TauCeti.RingTheory.Valuation.Center` was built). The file starts `module`, then `import Mathlib` and
these five `TauCeti.*` imports, all used; no `set_option`, no sorry'd data.

`#check @` pass: a scratch copy with `#check @name` for all 17 declarations elaborated with no error.
Each elaborated type was compared with its README statement: every hypothesis is in the signature
(`IsFractionRing`, `IsNoetherianRing`, `IsLocalHom (algebraMap R V)`, `IsScalarTower`, `IsNoetherian X`,
`IsCentre V c`, the separation and dimension hypotheses of §6.4, the closure hypotheses of §§7.1, 7.3).
Changes from it: the §6.2 hypothesis "`X` over `ℚ`" was first written `Nonempty (X ⟶ Spec ℚ)`, which
does not typecheck in `Scheme.{u}`; it is now "every residue field has characteristic zero", the same
condition for a scheme (an integer invertible in every residue field is invertible in every local ring),
and the docstring says so. The module system makes the definitions private, as in NashBlowups on main.

## Gate, dependency check, sources

Full gate on a scratch copy of the three package files:

    gate LocalUniformization: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The only failure is the scratch copy not being a repository.

Dependency check (the brief's command), output:

    depcheck: 45 roadmaps, 197 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Gap references (`gap_reference_problems` of the worker): 0 problems. `sources check` on the manifest:
0 problem(s). No new source key; no text was missing, so `needs-references.toml` was not written. KK09
is still read only in its arXiv version (the review's question stands).

## Suspicious text

None found in the inputs read.

## For the maintainer

- The four Tau Ceti object files above were built in the content checkout's `.lake` (targeted builds).
  Disk: 33 GB free after the builds.
- No layer id, section id or heading of the design changed; ids cited by other roadmaps: none (new roadmap).
