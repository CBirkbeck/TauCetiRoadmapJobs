# Package report: NeronModelsAndHeightsPartII

## What the package delivers

- `packages/NeronModelsAndHeightsPartII/README.md`: the accepted design written out in the house shape
  (Summary, How to read the build, Conventions, Layers 1–3 with §§1.1, 1.6, 2.1, 2.2, 2.7, 2.8,
  3.3–3.6, each layer closing with Examples and Dependencies, Downstream consumers, Scope and ownership,
  Exact supplier contracts, References). Every target, Check and worked example of the design is kept;
  four Checks were added (§2.1 field case, §2.2 zero abelian variety, §2.7 mixed characteristic, §3.3
  normalization along the zero section), all from the computed rows of the accepted review.
- `packages/NeronModelsAndHeightsPartII/Suggested.lean`: the acceptance test (six headline statements,
  eighteen supporting definitions with real bodies).
- `packages/NeronModelsAndHeightsPartII/metadata.toml`: `topic = "math.NT"`, `core = true` (arithmetic
  geometry of abelian varieties over global function fields: number theory, a core subject).
- `packages/NeronModelsAndHeightsPartII/additions.json` and seven units under `additions/`, one for each
  `gaps` entry of the plan (no `.lean`: none of the five suppliers' `Suggested.lean` states these
  layers' sections, and the units introduce no declaration).
- `packages/NeronModelsAndHeightsPartII/sources.toml`: `cited_for` brought in line with the README
  (OAI26TCD no longer listed for §2.7; OAI26lib for §§1.1, 2.2, 3.3, 3.4, 3.5); no new work cited.
- `design/plan.json` is unchanged: no `gaps` entry turned out to be stated already.

## Headline theorems

| headline | README | status in `Suggested.lean` |
| --- | --- | --- |
| Existence and uniqueness of the Frobenius polynomial of a good commutative group over a finite field | §1.6 with §1.1 (b) (i), (ii) | stated: `existsUnique_isFittedToCounts` |
| Finiteness of `G(Ω)[ℓ]`, finite dimension of `V_ℓ G(Ω)` and characteristic polynomial of geometric Frobenius | §1.6 with §1.1 (b) (iii), (iv) | stated: `charpoly_rationalTateModule` |
| Degree `2d` and constant term `q^(−d)` for abelian varieties | §1.6 with §1.1 (b) (v), (vi) | stated: `isFittedToCounts_abelianVariety` |
| Residue tests in equal positive characteristic | §2.1 | stated: `residueTests` |
| Local factors theorem at every place | §2.2 (c) (with §2.2 (d), §2.8) | not statable: needs geometric Frobenius on the inertia invariants of `H¹(A_K̄, ℚ_ℓ)`, i.e. the action of automorphisms of `K̄` on first ℓ-adic étale cohomology. Mathlib's `AlgebraicGeometry.Scheme.EllAdicCohomology` (`Mathlib/AlgebraicGeometry/Sites/ElladicCohomology.lean`) is a bare additive group with no pullback along morphisms and no `ℚ_ℓ`-structure; assembling the action from Tau Ceti's `Sheaf.H.pullback` and `smallEtalePullback` would be a long ad hoc encoding. §2.8 also needs the local Euler factor of ArithmeticGaloisRepresentations §6.3, absent at the pins. Named in the module docstring. |
| Mordell–Weil package: unique height, height witness, positive regulator for every dual triple | §3.4 (b) | stated: `mordellWeilPackage`, on the restated duality predicate `Represents`; the clause "`A(K)` finitely generated" is HeightsRationalPointsAndObstructions §5.13b (stated there for every field finitely generated over its prime field, as `AbelianVariety.finitelyGeneratedField_points_fg` in its `Suggested.lean`) and is not restated |
| Heights on proper models (model, extend, bound) | §3.5 | stated: `properHeights` |

§2.2 (g), §2.7, §3.3 (c) and §3.6 are not headlines (a corollary of §2.1, a local-field form of two
supplier sections, an elementary uniqueness remark, a corollary of the Néron property and
HeightsRationalPointsAndObstructions §5.13b); they stay in the README.

Definitions in `Suggested.lean`, each needed by a headline: `genericSpec`, `pointOver`, `IsGoodGroup`,
`IsFittedToCounts`, `transportHom`, `RationalTateModule`, `rationalTateMap`, `InvertsPowOnResidues`,
`absDeg`, `genericFibreMap`, `IsHeight`, `IsHeightWitness`, `IsRegulator`, and the duality predicate of
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 restated with that roadmap's bodies
(`IsAlgebraicallyTrivial`, `IsNeutral`, `IsBased`, `IsPrimitive`, `Represents`). None is sorry'd; no
`set_option`; no `example`. Every name appears in the README (the full gate's `readme-ids-missing=0`).

## Supplier additions

The ids are those the worker's `additions.next_ids` gives on main (content 3158ccb), and the units
were applied by the worker's `additions.write_package` to a scratch clone with no renumbering
(`ids: {}`); `additions.package_problems` returns `[]`.

| slug | supplier, layer | id | title |
| --- | --- | --- | --- |
| avff-frobenius-polynomial-smooth-connected-groups (addition (1)) | AbelianVarietiesOverFiniteFields, Layer 1 | 1.9 | Frobenius polynomials of smooth connected commutative groups |
| ssf-picard-faithfully-flat-family (addition (2)) | SchemeAndStackFoundations, Layer 3 | 3.9 | Picard groups of faithfully flat families |
| nm-henselian-torsion-smooth-groups (addition (3c)) | NeronModelsAndSemistableAbelianVarieties, Layer 5 | 5.8 | Torsion of a smooth commutative group over a henselian local ring |
| nm-local-polynomial-identity-component (addition (3)) | NeronModelsAndSemistableAbelianVarieties, Layer 5 | 5.9 | The local Euler polynomial through the identity component |
| asam-etale-h1-separably-closed (addition (3b)) | AbelianSchemesAndArithmeticModuli, Layer A4 | A4.15 | First étale cohomology over a separably closed field |
| nm-special-fibre-point-count (addition (4)) | NeronModelsAndSemistableAbelianVarieties, Layer 6 | 6.16 | Points of the special fibre of a Néron model over a finite residue field |
| hrpo-neron-tate-pairing-by-neron-models (addition (5)) | HeightsRationalPointsAndObstructions, Layer 1 | 1.20 | The Néron–Tate pairing over a global function field by Néron models |

Notes on the units:

- Each is written in its supplier's style: AVFF's base field `K` and notation (the polynomial is
  `P^geom_G`, because AVFF's `P_A` is the arithmetic characteristic polynomial of its Conventions);
  NeronModelsAndSemistableAbelianVarieties' "Let … Prove …" with own ids bare; ASAM's "Prove …";
  HeightsRationalPointsAndObstructions' compact prose. No unit introduces a backticked proposed name,
  none carries a record line, none states a gap.
- Generality: (4) is stated for every discrete valuation ring with finite residue field (the filed
  form, `R` complete, is its case; the route does not use completeness). (3c) is stated without
  separatedness (unramifiedness of `G[n]` gives the injectivity). (2) is EGA IV₄ 21.4.13's general
  form with the filed smooth-family case as "In particular".
- Within a supplier, a unit cites only sections on main: (3c) proves étaleness of `[n]` inline from
  SchemeAndStackFoundations §§3.8 and 4.1 rather than citing AbelianDualityAndLifting's planned
  GroupSchemesOverABase section; (3) uses ASAM §A4.1's dual and polarized pairings for
  `Hom(V_ℓ A, ℚ_ℓ) ≅ V_ℓ A(−1)` over `K` rather than the unit (3b); (5) gets finite index from MilneADT
  III Proposition 9.2 with NeronModelsAndSemistableAbelianVarieties §§1.1, 2.2, and cites addition (2)
  by layer and title ("SchemeAndStackFoundations Layer 3, its section on Picard groups of faithfully
  flat families"), so that a renumbering of (2) cannot leave a wrong id in HRPO. The AVFF unit cites no
  later AVFF layer (it cites WeightsInEtaleCohomology §2.1 for `π_A⁻¹`, not AVFF §2.1).
- Lines for the suppliers' own lists (new suppliers of AVFF: NeronModelsAndSemistableAbelianVarieties,
  ReductiveGroupsPartII, AdditivePolynomialsAndWoundUnipotentGroups, AdelicAlgebraicGroups,
  WeightsInEtaleCohomology; MilneADT in HRPO's references; this roadmap in each Downstream consumers
  list) are not part of a board unit and are not written here.
- Two adders of one id: the open pull request of DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  (and two other open revisions of SchemeAndStackFoundations) adds SchemeAndStackFoundations §3.9
  ("Surjectivity of Pic along flat monomorphisms"), and the DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  pull request adds NeronModelsAndSemistableAbelianVarieties §6.16 ("The localization description over
  a Dedekind scheme of finite type over ℤ"). The second to merge renumbers its addition and its
  citations. To keep that renumbering unambiguous, the README cites the DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  section of SchemeAndStackFoundations by its title only (§3.4 step (2)), never by the id `3.9`. Other
  open heads that change AVFF (#6810) or NeronModelsAndSemistableAbelianVarieties (#6719, #6810, #8589)
  leave AVFF §1.9 and NM §§5.8–5.9 free.

## What the README could not support

- The local factors theorem and the two comparisons that need étale cohomology with its Galois action
  (§§2.2 (c), (d), 2.8) are not statable in Lean at the pins (above); the README states them in full.
- The citations of the two board-only base roadmaps of this family (NeronModelsAndHeights, packaged on
  its board branch; AbelianDualityAndLifting, an accepted design) cannot carry section ids on the lines
  of needs: neither has a content pull request, and the section check reads a signed id of an unknown
  roadmap as `UNRESOLVED … no roadmap has that name` (the design's own run gave nine such lines). The
  lines of needs name them with the subjects of the sections used ("NeronModelsAndHeights (its sections
  on Néron models over a base and on volumes)"), and each layer's Dependencies paragraph gives the
  sections by number (`NeronModelsAndHeights §§2.2 and 3.4`, `AbelianDualityAndLifting §2.4`); the
  Conventions say so. The section check gives 0 findings with this form. When either roadmap has a
  content pull request, the signed ids can return to the lines of needs.
- The seven supplier sections are cited on the lines of needs by layer and title (`<Supplier> Layer k
  (its section on …)`) and by exact id elsewhere: an exact id of a section not yet on main is
  `UNRESOLVED` on a line of needs at the package stage.

## Notions moved down from later roadmaps

None. TransferToTheTorus (later in the order) appears only in the recorded library route of §3.4 (b),
as a model "constructed downstream", with no citation and no line of needs, as in the accepted design.

## Duplication sweep and removals

Checked by object against main, the open roadmap pull requests (the 181 listed for this job, through
`roadmaps grep` and `roadmaps show`), the board packages and the pinned Mathlib and Tau Ceti:

- **PurityForFlatCohomology §7.4** (regular local rings are factorial) is Tau Ceti's instance
  `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` (`TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean:117`).
  The design's citation of §7.4 (step (2) of §3.4, the route of addition (5)) is replaced by the Tau Ceti
  instance, and PurityForFlatCohomology leaves the supplier contracts (listed under "Already in the
  library" in Scope and ownership). This also removes a potential HRPO ↔ PurityForFlatCohomology edge
  inside addition (5) (PurityForFlatCohomology names HRPO sections in its scope).
- **SchemeAndStackFoundations §3.9 of the DivisorClassesOnSurfacesOverFiniteFieldsPartIII pull request**
  (surjectivity of `Pic` along flat monomorphisms), which the design cited by id for the extension of
  `P` to `G ×_X J`: the case used, the generic fibre of a regular integral scheme, follows from Tau
  Ceti's `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`
  (`CartierDivisor/Factorial.lean:258`), closures of prime divisors and SchemeAndStackFoundations §3.4
  on main. The README now routes through these and names the other roadmap's section by title. The
  id `3.9` is the one addition (2) takes on main, so the design's citation would have collided with it.
  With this change the README cites no id that only an open revision defines.
- The finite-generation clause of §3.4 (b) is HeightsRationalPointsAndObstructions §5.13b; it stays
  in the README (cited in step (4)) and is not restated in `Suggested.lean`.
- No `gaps` entry is already stated: AVFF has point counts and `P_A` for abelian varieties only;
  SchemeAndStackFoundations has excision for one divisor (§3.4), and Tau Ceti's
  `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` is the case of a discrete valuation
  ring only; NeronModelsAndSemistableAbelianVarieties §5.0a is abelian schemes over a henselian discrete
  valuation ring, §5.6 has no formula through `N⁰_k`, §§2.6, 6.8 count rational components for elliptic
  curves only; ASAM §A4.4 (2) is over an algebraically closed field without the action; HRPO has no
  pairing by degrees on Néron models over finite constants (§0.31 needs algebraically closed
  constants). `roadmaps grep` for "fitted to the counts", "21.4.13", "pairing by degrees", "Picard
  groups of faithfully flat" finds nothing on main or at the open heads; "identity component of the
  special fibre" finds only semistability and reductive-model passages. Tau Ceti has no Frobenius
  polynomial of group schemes, no torsion specialization of group schemes and Néron–Tate heights only
  for elliptic curves.
- Nothing else in the README duplicates Mathlib or Tau Ceti: the remaining library declarations are
  cited by name in the supplier contracts (checked at the pins by a scratch index of declarations; the
  three names the index missed, `AddCommGroup.fg_of_descent`, `AddCommGroup.torsion` and
  `IsAdicComplete.henselianRing`, are `to_additive` or priority-instance declarations, confirmed by
  hand and, for the second, by elaboration).

## Ownership against open pull requests

Checked for the 181 open roadmap pull requests whose files the brief gives. The overlap report's
items: no other open pull request changes this roadmap; no id it cites is dropped; the "only an open
revision defines" item (SchemeAndStackFoundations §3.9 at #8224, #8268, #8864) no longer applies (the
README no longer cites that id for that section). The closest roadmaps by vocabulary
(DivisorClassesOnSurfacesOverFiniteFields and its Parts II and III, TwistedBundlesAndHermitianPencils and
its Part II, TateShafarevichFiniteness, NeronModelsAndSemistableAbelianVarieties, PurityForFlatCohomology)
were compared with the Scope: the Euler factor, the real regulator and the statement-file objects stay
with DivisorClassesOnSurfacesOverFiniteFields (cited), duality with its Part II (cited and restated in
Lean only), bases with its Part III (cited); no object is owned twice. This roadmap owns the fitted
polynomial, the root-of-unity local polynomial, the all-good-model height, witnesses and the rational
regulator, as the accepted design does.

## Corrections to the design, and what changed

- §3.4 step (2) and addition (5): the open-revision citation SchemeAndStackFoundations §3.9 and
  PurityForFlatCohomology §7.4 replaced by Tau Ceti declarations (above).
- The labels "addition (1)…(5), (3b), (3c)" are mapped to the supplier ids in Conventions (Numbering);
  routes, Dependencies and supplier contracts cite the ids.
- §2.8: the twist `Hom(V, ℚ_ℓ) ≅ V(−1)` cites ASAM §A4.15 (addition (3b)), as planned.
- §3.3 (d): torsion subgroup cited as Mathlib's `AddCommGroup.torsion` (the carrier of
  `Suggested.lean`) in place of `Submodule.torsion`; both are the torsion of an abelian group.
- NeronModelsAndHeights' addition (A2) is cited as NeronModelsAndSemistableAbelianVarieties §2.10, the id
  the NeronModelsAndHeights package gives it.
- AbelianDualityAndLifting's Addition 6 is no longer on the route of (3c) (proved inline there).

## Adversarial pass

Rows for every statement written or changed; values computed. `P` the fitted or local polynomial,
`P_v` the Euler polynomial; finite residue fields have `q ≥ 2`.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1 (a), `IsFittedToCounts` | `𝔾_m/𝔽_2`, `k′ = 𝔽_2, 𝔽_4`; `n = 0` | `P = X − 1/2`, monic, `P(0) = −1/2 ≠ 0`, `|1/2|² = 1/4 ≤ 1/2`; products `1/2`, `3/4` = counts `1/2`, `3/4`; `n = 0` forces `#k′ = 1`, no field | holds; `n = 0` vacuous | none |
| §1.1 (a), wrong (arithmetic) model | `𝔾_m` | `X − 2` has `|2|² = 4 > 1/2` | excluded by the root bound | Check kept |
| §1.1 (a) junk values | `Nat.card` of `G(k′)` | `G` of finite type over `k`: `G(k′)` finite, no `0` junk | holds | none |
| §1.1 (d) arithmetic value | `𝔾_m`; `E/𝔽_2`, `a = 1` | `𝔾_m`: arithmetic polynomial at 1 is `−1 ≠ 1 = #𝔾_m(𝔽_2)`; `E`: `1 − 1 + 2 = 2 = #E(𝔽_2)` | restriction to abelian varieties needed and present | none |
| §1.1 (d) extension | `E/𝔽_2 → 𝔽_4` | squares of `α⁻¹` sum to `(1 − 4)/4 = −3/4`; `P_(E′) = X² + 3X/4 + 1/4`, `P_(E′)(1) = 2 = 8/4` | holds | none |
| §1.6, `existsUnique_isFittedToCounts` | `𝔾_m × E`; constant `ℤ/2`; `𝔾_a` | product `(X − 1/2)(X² − X/2 + 1/2)` at 1: `(1/2)(1) = 1/2` = `(1·2)/2²`; `ℤ/2`: counts `2`, root products `→ 1`; `𝔾_a`: counts `1`, `P = 1` | holds for good groups; connectedness needed | none |
| §1.6, `charpoly_rationalTateModule` | `𝔾_m`, geometric Frobenius | `σ(ζ) = ζ^(1/q)`, acts on `ℚ_ℓ(1)` by `q⁻¹`; charpoly `X − q⁻¹ = P` | holds; direction of `transportHom` (`a ↦ a ∘ Spec σ`) sends the point `u` to `σ(u)` | none |
| §1.6, `isFittedToCounts_abelianVariety` | `E/𝔽_2`, `a = 1`; `A = 0` | `E`: degree `2 = 2·1`, `P(0) = 1/2 = 2⁻¹`; `A = 0`: `dim = 0`, `P = 1`, degree `0`, `P(0) = 1 = q⁰` | holds | none |
| §2.1 (a)–(c), `residueTests` | `𝔽_2[[t]]`, `a ∈ 𝔽_8`, `m = 2` | `σ = 1 ⊗ φ⁻¹`: `σa = a⁴`, `(a⁴)² − a = 0`; `1 ⊗ φ`: `a⁴ − a ≠ 0` | correct direction | none |
| §2.1 negative controls | `ℤ_2`, `ζ = i`; `𝔽_p + t𝔽_(p²)[[t]]`; `p = 3`, `m = 2` | `σi − i = −2i ≠ 0`, residue difference `0`; `ζ² − ζ = 1` for `ζ ∈ 𝔽_4 ∖ 𝔽_2` at `p = 2`; `σ(−1)² = 1 ≠ −1` | characteristic, normality and `m = q` needed | none |
| §2.1 field case | `O = 𝔽_q` | `O^alg = 𝔽̄_q`, maximal ideal `0`, tests read `σ(x)^m = x`; `IsOfFinOrder 0` false (`0^n = 0 ≠ 1`) | holds | Check added |
| §2.2 (b) normalization | split `I_3`, `q = 2` | `σ` on `H^I` is `2·(1/2) = 1`; `det(1 − (t/2)·1) = 1 − t/2`, `P(1) = 1/2 > 0`; with `det(1 − tσ)`: `1 − t`, value `0` | `t/q` pinned by `P(1) > 0` | none |
| §2.2 (c), (e5) | split `I_3`, nonsplit `I_3`, additive at `q = 3`, good `E/𝔽_2`, `A = 0` | split: `P(1)c = (1/2)·3 = 3/2 = #N(k)/#Lie = 3/2`; nonsplit: `T(𝔽_2)` has 3 points, `c = 1`, `P = 1 + t/2`, volume `3/2`; additive: `P = 1`, volume `c`; good: `P(1) = 1 = 2/2`; `A = 0`: `1 = 1·1` | holds at every reduction type | Check added (`A = 0`) |
| §2.2 (a), (b) for a non-proper group | `𝔾_m/𝔽_2(t)` at `t = 0` | `H_ℓ = ℚ_ℓ(−1)`, Frobenius `2`, `det(1 − (t/2)·2) = 1 − t`, `P(1) = 0` | defined; positivity asserted only for abelian varieties | none |
| §2.2 (b) with `q = 0`, `q = 1` | | `q = 0`: `σ(ζ)^0 = 1 = ζ` fails for `ζ ≠ 1`, no Frobenius, no spurious polynomial; `q = 1`: identity passes | holds | none |
| §2.7 | split `I_2/ℚ_3`; good `E` | `P_v(1/3)·2 = (2/3)·2 = 4/3 = #N(𝔽_3)/3`; reverse of `X² − (a/q)X + 1/q` at `qT` is `1 − aT + qT²` | holds in mixed characteristic | Check added |
| §2.8 | split, good | `P(t) = 1 − t/q = P_v(t/q)`, `P_v = 1 − T`; good `P_v(t/q) = 1 − (a/q)t + (1/q)t²`; arithmetic homological convention `1 − qT` would give `1 − t` | holds | none |
| §3.3 (a), `absDeg` | `ℙ¹/𝔽_4`, `O(1)`; place of degree 3 | `ringChar = 2`, `Nat.log 2 4 = 2`, `χ(O(1)) − χ(O) = 2 − 1 = 1`, `absDeg = 2`; `q_v = 64`, `log_2 64 = 6 = 2·3` | holds, integer | none |
| §3.3 (b), `IsHeight` | `A = D = 0`, `G = H = X`; `L = O(1)` | trivial class: `h(0,0) = 0`; `O(1)` has absolute degree `2` but nontrivial zero-section pullback, excluded | normalization excludes the twist | Check added |
| §3.3 (b) vacuity | no admissible `(G, H, L)` | every `h` is a height | uniqueness needs a witness (§3.3 (c)) | none |
| §3.3 (c), `IsHeightWitness` | `h = 2ab`, `h′ = 3ab` on `ℤ²`, `m = 2`, `n = 3` | at `(2, 3)`: `12` vs `18`, difference `−6 = 6·(2 − 3)`; `m = 0` would give `0 = 0` | positive multipliers needed and present | none |
| §3.3 (d), `IsRegulator` | `ℤ ⊕ ℤ/2`, `h((a,b),c) = 2ac`; `n = 0`; `M = ℚ` | bases `(1,0)`, `(1,1)` both give `|2| = 2`; empty determinant `1`; `ℚ/tors = ℚ` not free | holds | none |
| §3.4 step (2) (changed route) | `Y = E₀ × E₀ × X` for constant `E₀`, `X = ℙ¹` | the Weil divisor `Δ − 0×E₀ − E₀×0` of `Y_η` is the generic fibre of `(Δ − 0×E₀ − E₀×0) × X`, whose class restricts to `P`; `Y` regular (smooth over `X`), stalks factorial | extension exists as routed | route changed |
| §3.4 step (2), factoriality needed | quadric cone `xy = z²` (outside the route) | `Pic = 0`, class group of the punctured cone `ℤ/2` | the Tau Ceti statement needs factorial stalks, which `Y` has | none |
| §3.4 (b), `mordellWeilPackage` | `A = D = 0`, `P` trivial; constant `E₀` over `k(E₀)` | `Represents` holds for `(Spec K, Spec K, 0)`; `h = 0`, witness `(X, X, 0)`, regulator `1 > 0`; constant points `E₀(k)` finite, height 0, torsion | holds | none |
| §3.5, `properHeights` | `A = D = 0`, `M = X`; `M = X ⊔ {pt}`; twist by `O(v)` | one section, `C = 0`; non-flat `M` same sections; twist changes `absdeg` by `deg v` for every section | holds; `C` depends on `(M, L)` | none |
| §3.6 | constant `E₀ × 𝕋_p`; `E₀ × E₀ → E₀`, `n = 0` | `A(𝕋_p) = E₀(𝔽_p)`; diagonal of infinite order, quotient by `0` infinite | `n ≥ 1` needed | none |
| AVFF §1.9 (a) uniqueness (Möbius) | `𝔾_m` | `f(r) = Σ_m q^(−rm)/m`; `Σ_m μ(m) f(rm)/m = Σ_N q^(−rN)/N Σ_(m∣N) μ(m) = q^(−r)` = power sum of the root `1/q` | holds | none |
| AVFF §1.9 torus counts | split and norm-one tori | `φ = 1`: `q^r − 1`; `φ = −1`: `q^r − (−1)^r`; roots `1/q`, `−1/q`, `|±1/q|² = q^(−2) ≤ q^(−1)` | holds | none |
| AVFF §1.9 (c) | elliptic `E` | `q⁻¹X²P_E(1/X) = q⁻¹(1 − aX + qX²) = X² − (a/q)X + 1/q` | holds | none |
| SSF §3.9 | two-component special fibre; `X = ℙ¹ × 𝔾_a`; identity | `O(C₁)` trivial generically, degree `C₁·C₂ > 0` on `C₂`; `π^*O(1)` trivial on `X_η`, zero-section pullback `O(1)`; identity: `N = L` | codimension-one integrality needed; kernel is `π^*Pic S` | none |
| NM §5.8 | `𝔾_m/ℤ_3`, `n = 2`; `𝔾_m/ℤ_2`, `n = 2`; `𝔾_a/ℤ_p`, `n = p`; `𝔾_a/𝔽_3[ε]` | `{±1} → {1, 2}` bijective; `{±1} → {1}`; `0` vs `𝔽_p`; `0 = 0` | invertibility needed; non-reduced base fine | none |
| NM §5.9 | split, nonsplit, additive, good `E/𝔽_2` | `det(1 − qT·q⁻¹) = 1 − T`; `1 + T`; `1`; `(1 − ᾱT)(1 − αT) = 1 − T + 2T²` (`αᾱ = 2`) | holds | none |
| ASAM §A4.15 | `E/𝔽̄_2`, `a = 1`, geometric Frobenius | on `V_ℓ`: `α⁻¹, ᾱ⁻¹`; on `V_ℓ(−1)`: `2α⁻¹ = ᾱ`, `α`; on `Hom(V, ℚ_ℓ)` by `χ ↦ χ∘σ_*⁻¹`: `α, ᾱ` = eigenvalues on `H¹` | twist and contragredient action agree | action on `Hom` made explicit |
| NM §6.16 | split `I_3`, nonsplit `I_3`, `q = 2` | `#N_k(k) = 3·1 = 3`; Frobenius `−1` on `ℤ/3` fixes `0` only, `#Φ(k) = 1`, `#N_k(k) = 3` | holds | none |
| HRPO §1.20 (d) normalization | `k = 𝔽_4`, `ĥ_L(x) = 1` | diagonal class `2L`, `ĥ_P(x, fx) = 2`, `⟨x, fx⟩ = 2 log 4`; absolute pairing `4 = 2 log 4 / log 2` | holds | none |
| HRPO §1.20 (c) | twist by `O(v)` | `λ` changes by `log q_v` for every section; after `n ↦ n²` scaling the error is `log q_v / n² → 0` | limit independent of the model | none |

## Lean elaboration

`lake env lean packages/NeronModelsAndHeightsPartII/Suggested.lean`, run from the content checkout at
the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): exactly **6** warnings `declaration uses 'sorry'` (lines
129, 141, 157, 181, 320, 336: the six headline theorems), no other message. The imports are those
`#min_imports` printed (run on a scratch copy and removed), with the file re-elaborated on them: six
Mathlib modules and four Tau Ceti modules, no other package.

Binder check: a scratch file with `#check @name` for all 24 declarations was elaborated once. Every
elaborated type carries the hypotheses its README statement has (no declaration has section
variables); for instance `IsPrimitive` keeps `[GrpObj B]`, `existsUnique_isFittedToCounts` keeps
`[IsCommMonObj G]`, `[SmoothOfRelativeDimension d G.hom]`, `[GeometricallyConnected G.hom]`,
`[IsSeparated G.hom]`, `[QuasiCompact G.hom]`, and `mordellWeilPackage` keeps the base binders and
`Represents A.toOver 1 D.toOver P`. One change came from the first elaboration: the unused base
morphism was dropped from `IsHeightWitness`, which needs only `X`.

## Checks run

Dependency check (the brief's command):

```text
depcheck: 179 roadmaps, 1081 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line; the order lists this roadmap right after NeronModelsAndHeights.

Section check (the brief's command):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 3158ccb01015 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:

- `signs`: 0 problem(s). `sources check`: 0 problem(s).
- `roadmaps resolve`: lists AbelianDualityAndLifting §1.1 and NeronModelsAndHeights §2.2 (board-only,
  as above) and AbelianSchemesAndArithmeticModuli §A4.15, HeightsRationalPointsAndObstructions §1.20
  (sections this package adds); nothing else.
- Full gate on a scratch clone of content at 3158ccb with the seven units applied by the worker's own
  code and this folder added (`gate <clone> NeronModelsAndHeightsPartII --base 3158ccb… --supplier-gaps add`):
  `set_option=0 … readme-ids-missing=0 … depcheck=0 gaps=0 metadata=0 … outside-folder=0 … section-needs=0 section-check=0 OK`.
- On that clone, the section check of each modified supplier README (AVFF, SSF, NM, ASAM, HRPO): 0
  findings each; the dependency check of each: 0 problems each (no cycle from the units' new edges).

## Sources

All five manifest works were read from the cache; no new work, no fetch, no `needs-references.toml`.
Locators rechecked for the units: EGA4-4 Corollaire 21.4.13 (p. 361) with Proposition 21.4.9 (p. 358)
and Corollaire 21.4.11 (pp. 360–361; EGA4-4 lines 14692, 14771, 14791); MilneADT III Proposition 9.2
(p. 295; MilneADT line 10583, the exact sequence `0 → A⁰(X) → A(K) → ⊕_v Φ_v(k(v)) → …`, which gives the
finite index used in HRPO §1.20) and Appendix C Proposition C.12 (p. 323; line 11568). The README's
statements new with the formal library (fitted polynomials, local polynomials by root-of-unity tests,
heights tested on all good models, witnesses) are reformulations of classical objects; the classical
facts carry their suppliers' sources.

## Filed text

| filed section (board issue 45399) | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, notation | Summary, Conventions, Downstream consumers, Scope and ownership | reworded; "DIV-III §1(a)–(b)" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; "DIV-III §2(b)" → its Conventions and AbelianDualityAndLifting §1.1; "DIV-II §2(b)" → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b); "ADL §4" → AbelianDualityAndLifting §2.4; "Part I §§1(d), 2, 3, 4(c)" → NeronModelsAndHeights §§1.1 (d), 2.2, 2.3, 3.4 (c) |
| §1 (a) | §1.1 (a); Lean `IsFittedToCounts` | reworded |
| §1 (b) | §1.1 (b) | reworded |
| §1 (c) | §1.1 (c) | reworded; status (a hypothesis with a closed term) kept |
| §1 (d), route, Check | §1.1 (d) | reworded; T1 kept |
| §1 Needs, addition (1) | AbelianVarietiesOverFiniteFields §1.9 | moved (filed "addition to AVFF §1.2"; placed at the end of Layer 1 under the next free id) |
| §1 Needs, addition (2) | SchemeAndStackFoundations §3.9 | moved (filed "addition to SSF §3.4"); general EGA form, filed case kept as its "in particular" |
| §1 Needs, addition (3) | NeronModelsAndSemistableAbelianVarieties §5.9; its "read with (1)" sentence → §2.7 (a) | moved |
| §1 Needs, clause (3b) | AbelianSchemesAndArithmeticModuli §A4.15 | moved |
| §1 Needs, clause (3c) | NeronModelsAndSemistableAbelianVarieties §5.8 | moved; étaleness of `[n]` argued in the section (filed: "ADL §1, Addition 6") |
| §1 Needs, addition (4) | NeronModelsAndSemistableAbelianVarieties §6.16; its "read with (1), (3)" sentence → §2.7 (b) | moved; stated for every discrete valuation ring with finite residue field, the filed `R` complete included |
| §1 Needs, addition (5) | HeightsRationalPointsAndObstructions §1.20 | moved (filed "new HRPO §1.11a", placed at the end of Layer 1); its route's "surjectivity addition to SSF §3.4 written in DIV-III §6" carried by the Tau Ceti declarations that prove the case used |
| §1 Source, Status | §1.1 locators and (c) | reworded |
| §2 (a), (b) | §2.2 (a), (b) | reworded; every field, every map of fields, every commutative group |
| §2 (c) | §2.2 (c) | reworded; T2 and "proved in the collection's Lean development" kept; not statable in Lean (module docstring) |
| §2 (d) | §2.2 (d) | reworded; T2, "given the class of the dual" kept |
| §2 (e) | §2.2 (e) | reworded; T2 |
| §2 (f) | §2.2 (f) | reworded |
| §2 (g) | §2.2 (g) | reworded; T1 kept; route through §2.1 |
| §2 Comparison | §2.8 | moved; T1 given (d) kept |
| §2 The manuscript | §2.8, last paragraph | reworded |
| §3 (a)–(d), Checks, comparison | §3.3; Lean `absDeg`, `IsHeight`, `IsHeightWitness`, `IsRegulator` | reworded; T1 |
| §4 (a) | §3.4 (a) | reworded; hypothesis status kept; §3.6 beside it |
| §4 (b) and route (1)–(7) | §3.4 (b); Lean `mordellWeilPackage` (height clauses) | reworded; T2 for the library's route; route step (2)'s "surjectivity addition to SSF §3.4 written in DIV-III §6", which is SchemeAndStackFoundations §3.9 at the DivisorClassesOnSurfacesOverFiniteFieldsPartIII head, is cited by title (its id is the one addition (2) takes on main) with the Tau Ceti declarations that prove the case used |
| §4 Check | §3.4 Checks | reworded |
| §5 | §3.5; Lean `properHeights` | reworded; T2 kept |
| Not in this part | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- As in the accepted design: §1.6, §2.1, §2.7, §3.6, the route through the tree for §3.4 (b), the
  general form of addition (2), and the Checks.
- This package: the Lean acceptance test (`Suggested.lean`) with its supporting definitions; the four
  added Checks; Tau Ceti's `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` and
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective` on the route of
  §3.4 (b) and of HeightsRationalPointsAndObstructions §1.20; the explicit contragredient action in
  AbelianSchemesAndArithmeticModuli §A4.15; addition (4) for every discrete valuation ring with finite
  residue field.

## Doubts about the filed text

- §1 (c) and §4 (a) say that no part of the family proves the Frobenius-polynomial hypothesis or the
  weak Mordell–Weil hypothesis; §1.6 derives the first from addition (1), the filed home of the theorem,
  and §3.6 the second from NeronModelsAndSemistableAbelianVarieties §1.8 and
  HeightsRationalPointsAndObstructions §5.13b. Both stay hypotheses as filed; the README does not repeat
  the two remarks (as in the accepted design).
- Plain slips corrected (as in the design): "RPC §3" for (R₀) → DivisorClassesOnSurfacesOverFiniteFields
  §10.6; the manuscript's "l." numbers fit neither its PDF nor its source, so printed numbers are cited.
- The filed homes of the additions ("addition to AVFF §1.2", "SSF §3.4", "NM §5.6", "after §6.8", "new
  HRPO §1.11a", "clause for ASAM §A4.4 (2)", "clause for NM §5.0a") are carried as new sections at the
  ends of those sections' layers, with the next free ids, as additions are placed.
