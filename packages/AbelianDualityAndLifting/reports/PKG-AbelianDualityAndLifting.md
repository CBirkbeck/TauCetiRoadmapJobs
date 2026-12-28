# PKG-AbelianDualityAndLifting

Package of the accepted design (review REV-DESIGN~2, accepted, 0 findings, notes C01–C04 and N01–N03).
Deliverables: `packages/AbelianDualityAndLifting/README.md` (1243 lines), `Suggested.lean`, `metadata.toml`
(`topic = "math.AG"`, `core = true`), `sources.toml` (updated), `additions.json` with eight records, and eight
units under `additions/` (one with a Lean declaration). `design/plan.json` is unchanged: no `gaps` entry turned
out to be stated already, so none was removed.

## Headline theorems

| headline (README) | status | Lean name |
|---|---|---|
| `h¹(A, O_A) = dim A` for every abelian variety over a field (§1.2) | stated | `finrank_cohomology_one_eq_dim` |
| the dual over a field: existence, `dim D = dim A`, universality (§2.4 (existence), (dim), (universal), with (characterisation)) | stated | `exists_dual` |
| the dual: exchange (§2.4 (swap)) | stated | `isUniversalPairing_swap` |
| the dual: polarisations (§2.4 (polar)) | stated | `exists_polarisation` |
| the dual: descent along field extensions (§2.4 (descent)) | stated | `isUniversalPairing_of_baseChange` |
| openness and closedness of the duality locus over any base, and dual pairs over it (§3.7 (b)) | stated | `isClopen_dualityLocus` (with `IsDualPair`) |
| Frobenius–Verschiebung adjunction for a biadditive class, any base of characteristic `p` (§3.5 (b′)) | stated | `exists_verschiebung_adjunction` |
| Verschiebung of an abelian scheme of relative dimension `g` is an isogeny of degree `p^(ng)` (§3.5 (c′)) | stated | `exists_verschiebung_isogeny` |
| extension criteria (divide), (realize) (§3.6 (e)) | not statable | lacks biextensions by `𝔾_m` (a line bundle with two partial composition laws) and their row extensions; the pins have line-bundle classes and the frame torsor of an invertible sheaf only |
| comparison of dual pairs with the dual abelian scheme (§2.4 (comparison)); the adjoint as dual homomorphism (§1.1 (e), last clause) | not statable | lacks the dual abelian scheme `A^∨` with its Poincaré bundle and dual homomorphisms |

Definitions in `Suggested.lean`, each with a real body: `IsBiadditive` (§1.1 (b), the two biadditivity
identities at the universal sections), `pairingBaseChange` (§1.1 (b), `P_T`, pullback along the morphism made of
the counits of `Over.mapPullbackAdj`), `fibreAt` (Conventions, base change of an abelian scheme along
`Spec K ⟶ S` read as an abelian variety, through Tau Ceti's exposed `AbelianScheme.baseChange` and
`toAbelianVariety`), `IsUniversalPairing` (§2.4) and `IsDualPair` (§1.1 (b)).

The duality predicate of DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (`Represents`) lives in an open
pull request, so its module cannot be imported, and restating it here would make a second owner of that
predicate. The Lean statements of the dual therefore use universality among abelian varieties, and the README
adds the clause §2.4 (characterisation) proving that for a biadditive class universality is duality (route:
(universal) one way; Yoneda among abelian varieties with (existence) the other). The README says this at
§1.1 (b), §2.4 and §3.7.

The filed §2 is two inequalities with `rdim_x`; the Lean states their conclusion `h¹ = dim A` (the README's
"So `h¹(A, O_A) = dim A`"), `rdim_x` having no carrier at the pins other than through `AbelianVariety.dim`.

## Elaboration

`lake env lean packages/AbelianDualityAndLifting/Suggested.lean` from the content checkout: no errors; exactly
**8** warnings, all `declaration uses 'sorry'` (lines 98, 117, 124, 135, 147, 164, 183, 206); no other message.
`TauCeti.AlgebraicGeometry.AbelianScheme.AbelianVariety` had no object file and was built first with
`lake build TauCeti.AlgebraicGeometry.AbelianScheme.AbelianVariety`.

- `#min_imports` (scratch copy) printed the header minus `Mathlib.AlgebraicGeometry.Morphisms.Finite` and
  `Mathlib.CategoryTheory.Comma.Over.Pullback`; both were removed and the file re-elaborated with the same
  8 warnings. No `set_option`, no `import Mathlib`, no import of another roadmap.
- Binder check: a scratch file with `#check @` for all 13 declarations was elaborated once. Every elaborated
  type matches its README statement; the needed hypotheses are binders of each declaration
  (`[IsCommMonObj A.toOver]`, `[SmoothOfRelativeDimension g A.toOver.hom]`, `hP : IsBiadditive P`,
  `hu : IsUniversalPairing P`, `hS : (p : Γ(S, ⊤)) = 0`); there is no `variable` block. Nothing changed.
- The `k`-module structure on `H¹(A, O_A)` is Tau Ceti's `cohomologyBaseModule` through the `Over` structure
  of `A.toScheme`; a scratch `example` proved `(A.toScheme ↘ Spec (.of k)) = A.toOver.hom` by `rfl`.
- The composed `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` (main's file with the unit
  `additions/isomorphism-locus-open-closed.lean` appended by `additions.apply_package`) elaborates with no error
  and 22 `sorry` warnings, nothing else; its README/Lean identifier check gives 0 missing, as on main.

## Dependency check

```text
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 72f111e8ba41 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Needs and Dependencies lines cite the package's own supplier sections in the layer form
(`AbelianSchemesAndArithmeticModuli Layer A2 (its section on the duality locus)`), as the board's precedents
do; prose, Scope and the supplier contracts cite them as `<Supplier> §<id>`.

Other gate scans, run read-only with the worker's Python: identifiers missing 0; `lean_text_hits` all empty;
process residue 0; private paths 0; never-cite names 0 (README, Lean and every unit); Lean imports 0 problems;
`additions.package_problems` `[]`; `roadmaps resolve` lists only the six package additions
(AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A2.12, A3.14, A7.10; SchemeAndStackFoundations §3.15) and no
Lean name. All backticked library names of the README were checked by a `#check @` file at the pins where the modules have
object files, and in the pinned sources otherwise (AbelianScheme/Isogeny, AbelianVariety/Image,
FaithfullyFlat, Isogeny/Dimension, LineBundle/FrameTorsor, Frobenius/Product, the elliptic-curve Frobenius and
`MulBy` files, FunctorOfPoints/Infinitesimal/TangentSpace): all exist. One locator was corrected:
`AlgebraicGeometry.Scheme.iterateFrobenius_pullback` is in Frobenius/Product.lean, not Twist.lean.

## Supplier additions

Every `gaps` entry of the plan has a record; `additions.accepted_ids` was run on each target layer of main.

| slug | supplier, layer | id | accepted ids at the end of the layer |
|---|---|---|---|
| isomorphism-locus-open-closed | AbelianSchemesAndArithmeticModuli, Layer A1 | A1.10 (+ Lean `AbelianScheme.isClopen_setOf_isIso_baseChange`) | A1.10 |
| duality-locus-open-closed | AbelianSchemesAndArithmeticModuli, Layer A2 | A2.11 | A2.11 |
| biextensions-by-gm | AbelianSchemesAndArithmeticModuli, Layer A2 | A2.12 | after A2.11 |
| line-bundles-trivial-pullback-characters | AbelianSchemesAndArithmeticModuli, Layer A3 | A3.14 | A3.14 |
| boundary-and-splittings-gm-extensions | AbelianSchemesAndArithmeticModuli, Layer A7 | A7.10 | A7.10 |
| iterated-frobenius-verschiebung | ShimuraCompactifications, Layer 6 | 6.19 | 6.19–6.22 (worker's default 6.22) |
| multiplication-etale-over-base | GroupSchemesOverABase, Layer 5 | 5.6 | 5.6–5.10 (worker's default 5.10) |
| tangent-modules-group-scheme-over-base | SchemeAndStackFoundations, Layer 3 | 3.15 | 3.9–3.15 (worker's default 3.15) |

`apply_package` applied all eight at the ids they carry (no renumbering). ShimuraCompactifications 6.19–6.21
and GroupSchemesOverABase 5.6–5.9 are mentioned only after a source's key (`[Pink], 6.19`, `SGA 3, Exp. X,
5.6`), which the rule does not count, so the plain next ids were kept. Lean declarations: only Layer A1 of
AbelianSchemesAndArithmeticModuli carries signatures among the target layers; A2, A3 and A7 of that roadmap
record the dual, Cartier-dual kernels and torus extensions as absent at the pins, Layer 6 of
ShimuraCompactifications and Layer 5 of GroupSchemesOverABase have no signatures, and §3.15 would need relative
differentials of a group scheme over an arbitrary base (absent; SchemeAndStackFoundations §3.8 has no signature
either).

Corrections made while writing the units: in §A2.12 (2) the row operation now reads "identifies the row
extension of `C` at `f x` with the pullback along `g` of the row extension of `B` at `x`" (the design's wording
pulled an extension of `Y′` back along `g : Y′ → Y`); §A2.12 cites SGA 7 I, Exposé VII in plain form, the
supplier's reference list lacking that key; §A3.14's route derives "every such `M` is a point of `ker f^∨`" from
`β` and descent instead of the Néron–Severi group; §5.6 states that it does not take Layer 5's standing
hypotheses (N02).

Two adders of one id: none of these ids is added by an open pull request or another board package (checked with
`roadmaps grep` and the board's `additions.json` files). SchemeAndStackFoundations §§3.9–3.10 are added by three
open pull requests (#8224, #8268, #8864) and two board packages, which is why 3.15 is kept.

## Review notes applied (REV-DESIGN~2)

- C01 (SchemeAndStackFoundations §3.15 not the next id): applied differently. 3.15 is the worker's default id
  (`next_ids`, the README mentioning 3.9–3.14 as tokens) and accepted by `accepted_ids`, and 3.9–3.10 are taken
  by three open pull requests; `package_problems` and `apply_package` accept 3.15.
- C02 (surjectivity criterion): applied. §2.3 says its equal-dimension case is Tau Ceti's
  `isIsogeny_of_surjective_of_dim_eq` and the inequality form follows in one step; Scope owns "the surjectivity
  criterion in its form with an inequality of dimensions"; "Already in the library" lists the equal-dimension
  form.
- C03 (§3.5 (d) "belongs beside §0.27"): applied by dropping that clause; (d) is this roadmap's own, and Scope
  calls it the `n`-fold form of HodgeTateAndCanonicalSubgroups §0.27.
- C04 (JacobianChallenge §E.4): applied in §1.1 (e), on its Needs line, Dependencies and the contracts.
- N01 ("the filed form/route"): replaced by "the formal library's form/route" throughout.
- N02: applied in the unit for GroupSchemesOverABase §5.6.
- N03: `LineBundleClass.pullback` is listed under LineBundle/Functoriality.lean.

## Duplication sweep and removals

Searched by object in the pinned Mathlib and Tau Ceti, on main and at the heads of the open roadmap pull requests
(`roadmaps grep`: isomorphism locus, biextension, iterated Verschiebung, kernel of reduction on dual numbers,
trivial pullback along an isogeny, `IsBiadditive`/`Represents`/`DualPair` in Lean files).

- §1.1 (g): the module structure of `Tan(G, s)`, its functoriality in `R` and `G` and its base change are
  now cited from SchemeAndStackFoundations §3.15; §1.1 (g) keeps additivity in the homomorphism, locality and
  the comparisons with FunctorOfPoints §5.1 and the Lie algebra.
- §3.5 (a): cited from ShimuraCompactifications §6.19 (read through the twist), no longer a "Prove" clause.
- §3.6 (c), the two existence clauses, and §3.6 (d), the row operations and lifting criterion: cited from
  AbelianSchemesAndArithmeticModuli §A2.12; §3.6 keeps the biadditivity of classes, adjointness from bends,
  existence and smoothness of row extensions, bends in frame coordinates and (e).
- The full statements of the eight supplier sections, which the design wrote out under the supplier contracts,
  are removed from the README (they are the units under `additions/`); the contracts list each by id and subject.
- The design's list "The additions" inside §1.1 moved to Scope and ownership, by supplier section.

Not duplicates, checked: Tau Ceti's `AlgebraicGeometry.Scheme.Hom.isoLocus` is the iso locus of a morphism in its
target, not the fibrewise locus over the base (cited in §A1.10 as the same set read in `B`); Tau Ceti's
`AbelianScheme.isClopen_setOf_baseChange_eq` is the agreement locus of two homomorphisms, not the isomorphism
locus; Tau Ceti's `GroupScheme/Etale.lean` relates étaleness of a homomorphism to its kernel and does not state
étaleness of `[n]`; the open pull request of TwistedBundlesAndHermitianPencils adds GroupSchemesOverABase §4.10
for the field case of étale multiplication, which GroupSchemesOverABase §5.6 generalises to any base (neither
cites the other; the README does not cite the open-PR section). ASAM §A4.4 does not state the rank of
`R¹π_*O_A`; §1.2 stays this roadmap's and the README's sentence about §A4.4 was made exact.

Ownership against open work: the open roadmap pull requests' files were searched through `roadmaps grep`/`show`.
The overlap report lists no pull request that changes this roadmap, drops a cited id, or defines one only in a
revision. Closest roadmaps (DivisorClassesOnSurfacesOverFiniteFieldsPartII and PartIII, AbelianSchemesAndArithmeticModuli,
ModularCurves, TateShafarevichFiniteness): nothing owned twice. No declaration of `Suggested.lean` has the fully
qualified name of a declaration of a roadmap I can read.

Notions moved down from later roadmaps: none.

## What the README could not support

Nothing of the design was dropped. The Lean file cannot state the extension criteria or the comparison with the
dual abelian scheme (above). The six package additions read as unresolved to `roadmaps resolve` and would read so
to a section check on main until the units are applied; the Needs lines use the layer form for that reason.

## Adversarial pass

`E` is an elliptic curve with origin `0`, `λ` its positive self-duality, `P` the Poincaré class of `E × E` through `λ`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsBiadditive` | trivial class; `pr₁^*O(0)` on `E × E`; `2P` | `1 = 1·1`; the first identity compares `m^*O(0)` with `p₁^*O(0) + p₂^*O(0)` on `E × E`, of degrees `4` and `2` on the diagonal; `2P` satisfies both identities | holds / fails / holds | none |
| `pairingBaseChange` | `u = id` | counit at `G` is an isomorphism, so `P_S = P` up to the canonical iso | as stated | none |
| `IsUniversalPairing`, (characterisation) | `A = D = Spec k`, `P = 0`; `(E, E, P)`; `(E, E, 2P)`; `(E, Spec k, 0)` | `Q` biadditive on `Spec k × B` is `Q(0, ·) = 0`, unique `g`; `P`: classifying map `λ⁻¹` unique; `2P`: `(1 × g)^*(2P) = P` needs `[2] ∘ g = 1`, degree `4·deg g = 1` impossible; `(E, Spec k, 0)`: `Q = P` not `(1 × g)^*0 = 0` | universal / universal / not / not, matching duality in each case | Check added to §2.4 for `2P` |
| `exists_dual` | `Spec k`; `E`; `E₁ × E₂` | `D = Spec k`, dim `0 = 0`; `D = E`, `1 = 1`; `D = E₁ × E₂`, `2 = 2` | true | none |
| `isUniversalPairing_swap` | `(E, E, P)` | `P^t = P` (`λ` symmetric, ASAM A2.3 `φ_L^∨ ∘ κ = φ_L`) | true | none |
| `exists_polarisation` | `L = O(0)`; `L = 1`; `L = O([a])`, `2a ≠ 0` | `f = λ`, `(1 × f)^*P = m^*L − p₁^*L − p₂^*L`, `e^*L ∈ Pic(Spec k) = 0`; `f = 0`, both sides `0`; `f = λ` again (`φ_(t^*L) = φ_L`) | true; the sign `a ↦ O([a] − [0])` gives `−λ` and fails | none |
| `isUniversalPairing_of_baseChange` | `K = k`; `(E, E, 2P)` over `k ⊂ k̄` | trivial; `2P_(k̄)` not universal, conclusion not forced | consistent | none |
| `isClopen_dualityLocus` | `S = Spec k`; `S = Spec ℤ_(p) ⊔ Spec ℤ_(p)` with `P` and `(1 × [p])^*P`; `T = ∅` | locus `S` or `∅`; first copy only (degree `p² ≠ 1` on both fibres of the second); clause 2 vacuous | clopen in each | Check "a locus that is neither" added to §3.7 |
| `exists_verschiebung_adjunction` | `n = 0`; non-biadditive `P = pr₁^*L` | `F = V⁻¹` canonical, both sides `P`; left `pr₁^*L`, right `pr₁^*L^(pⁿ)` | true; `hP` needed | none |
| `exists_verschiebung_isogeny` | `g = 0`; `n = 0`; supersingular/ordinary `E`, `n = 1`; `g = 2`, `n = 2` | rank `1 = p⁰`; rank `1`; rank `p`; rank `p⁴`, `[p²]` rank `p⁸ = p⁴·p⁴` | true | none |
| `finrank_cohomology_one_eq_dim` | `Spec k`; `E`; `E × α_p` (excluded: not smooth) | `0 = 0`; `1 = 1`; `h¹ = 1·p + 1·0 = p ≠ 1` | true; smoothness needed (Tau Ceti's `AbelianVariety` is geometrically integral, so smooth) | none |
| §1.1 (g) additivity in `f` | `𝔾_m`, `[2] + [3] = [5]` | `(1 + 2bε)(1 + 3bε) = 1 + 5bε` | true | Check added |
| §2.3 (surjectivity criterion) | projection `E × E → E` | `dim A = 2 > 1 = dim B`, hypothesis fails; not an isogeny | consistent | wording (C02) |
| §A1.10 | `id`; `[2]` on `E ⊔ S` over `Spec k ⊔ Spec k`; `[p]` on `𝔾_a/ℤ_(p)` | `U = S`; `U` = second copy; `U = {η}` open, not closed | true; properness needed | Check added |
| §A2.11 | Poincaré; `P = 0`; `(1 × λ[p])^*𝒫` over `ℤ_(p)` | `c_P = id`, locus `S`; `c_P = 0`, `∅`; `c_P = λ∘[p]`, degree `p²`, `∅` | true | none |
| §A2.12 (1) | constant `ℤ × ℤ` over `S` with a unit `u ≠ 1` | `(m, n) ↦ u^(mn)` respects both laws, `= 1` at origin | uniqueness fails without abelian schemes | Check added |
| §A2.12 (2) | trivial biextension of `(S, 𝔾_m)` | splittings at `0`: `y ↦ (y^a, y)`, `a ∈ ℤ` | uniqueness needs `Hom(Y, 𝔾_m) = 0` | Check added; direction of the row clause corrected |
| §A3.14 | `id`; `[2]` on `E`, char `≠ 2`; `F` on supersingular `E`, `α_p`, over `k[t]/(t²)` | `H = 0`; 4 characters ↔ 4 bundles `O([t] − [0])`; `(1 + th)(1 + th′) = 1 + t(h + h′)` | true | Check added |
| §A7.10 | `n = ±1`; `E[2]`; `c` of order 3 | `A[n] = 0`, `z = ±y`; 4 ↔ 4; push-out along `c⁻¹` has class `−∂c ≠ ∂c` | true; sign pinned | none |
| §6.19 | `𝔾_m`; `𝔾_a`; supersingular `E`; `α_p` | `V_n F_n = z^(pⁿ)`; `0 = 0`; degrees `pⁿ, pⁿ, p^(2n)`; `F = 0 = [p]`, `V` arbitrary | true; smoothness needed for uniqueness | none |
| §5.6 | `𝔾_m/ℤ[1/n]`; `𝔾_a/𝔽_p`; `ℤ/2` over `ℤ[1/2]` | `d(xⁿ) = n xⁿ⁻¹dx` invertible; `[p] = 0`; both components to `0`, étale, not surjective | true; no connectedness used | none |
| §3.15 | `𝔾_m`; `GL_2`; `μ_p` | `1 + (b + b′)ε`; `I + ε(M + N)` both orders; `(1 + bε)^p = 1` | true | none |

Signs recomputed where used: the frame torsor of the line of `y` under scaling has weight-one functions in
`L_y⁻¹ = L_(−y)`, so it is `E_(−y)` in the convention of ASAM §A7.2 (§3.6, §A7.10); `φ_(O(0))(a) = O([−a] − [0])`
(§2.4, ASAM §A2.3).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, Statuses, Instance arguments, Conventions | Summary; Conventions (Statuses, Instance arguments, Numbering) | reworded; filed "ResolutionInPositiveCharacteristic §3" read as its §8.1 (plain slip, as in the design) |
| §1 (a)–(g) | §1.1 | reworded; (a) coverage `cited:` Tau Ceti `AbelianVariety.ofGeometricallyIntegral`, `isCommMonObj`, `smooth`, JacobianChallenge §E.2; (g) module structure, functoriality and base change `cited:` SchemeAndStackFoundations §3.15 (the filed Addition 8), the cited statement being over any group scheme with `Hom_R(s^*ω_G, R)`; last clause of (e) argued here, status as filed, field case JacobianChallenge §E.4 |
| §1 Check ("G = S: … every pairing 0") | §1.1 Checks | corrected: F01 (REV-DESIGN round 1) — filed "every pairing 0" → "every biadditive pairing of `S` with `H` is `0`; a pairing need not be (`O(1)` on `ℙ¹_k`)" |
| §1 Additions 1–8 | AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A3.14, A7.10, A2.12; ShimuraCompactifications §6.19; GroupSchemesOverABase §5.6; SchemeAndStackFoundations §3.15 (units under `additions/`) | moved to their supplier layers as new sections; Addition 3 (ii) `cited:` HodgeTateAndCanonicalSubgroups §0.27, its `n`-fold instance §3.5 (d); Addition 1 and 2 carry the closedness clause the design added |
| §2 | §1.2 | same (both inequalities, route, statuses); Lean states the conclusion `h¹ = dim A` |
| §3 | §2.3 | reworded; (flat), (killed), (quasi-inverse), (positive degree), (rank), (degree of a composite) `cited:` Tau Ceti; (residue degree) `cited:` AbelianSchemesAndArithmeticModuli §A6.1; (étale multiplication) `cited:` GroupSchemesOverABase §5.6, over any base (the filed locally Noetherian form is its case); (fibrewise criterion) over any base |
| §4 | §2.4 | reworded; (split) `cited:` DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b); (multiplication) `cited:` AbelianSchemesAndArithmeticModuli §A3.2 (1); Comparison argued through AbelianSchemesAndArithmeticModuli §A2.11 |
| §5 | §3.5 | (a) `cited:` ShimuraCompactifications §6.19 (the filed "Route. (a) is Addition 4"), status as filed; (b), (c) same, with (b′), (c′) over any base |
| §6 | §3.6 | (a), (b), (e) same over any `S` (filed `Spec k` forms named as the case); (c) existence clauses and (d) row operations and lifting `cited:` AbelianSchemesAndArithmeticModuli §A2.12 (the filed Addition 7), read through the dictionary (a); statuses as filed |
| §7 | §3.7 | (a) same; (b) added |
| The manuscript | Provenance | same (four passages, printed pages) |

End goal: the Summary opens with the filed end goal (Birch–Swinnerton-Dyer over global function fields, stated
in DivisorClassesOnSurfacesOverFiniteFields given named inputs), in its own words.

## Beyond the filed text

§2.4 (characterisation) (duality of abelian varieties by a biadditive class ⇔ universality among abelian
varieties), added so that the Lean statements of the dual need no imported predicate; the closedness clauses of
§3.7 (b) and of ASAM §§A1.10–A2.11; §3.5 (b′), (c′), (d); the general-base forms of §§2.3, 2.4 (multiplication),
3.6; additivity of `Tan` in the homomorphism and its Check; the Checks "universality separates duality from
isogeny" (§2.4) and "a locus that is neither" (§3.7); the Lean names `IsBiadditive`, `pairingBaseChange`,
`fibreAt`, `IsUniversalPairing`, `IsDualPair`; the Tau Ceti carriers named for them.

## Doubts about the filed text

As in the design (unchanged): the filed §1 Check was false for pairings in general (corrected: F01); unused
hypotheses carried as filed (§1 (f) "B geometrically connected", §3 (finite) and (rank) "abelian variety");
HodgeTateAndCanonicalSubgroups §0.27 has `deg V = p^g` in its Checks, not its clauses; the formal library has
the two identities of §5 (a) but not the uniqueness; the filed statuses "proved in the collection's Lean
development" were not re-checked against the instance files and closed terms in this lane (the statuses stay).
None new.

## Sources

No new source was fetched and no request for references was written. `sources.toml`: `cited_for` of EGA4-4,
Stacks and SGA7VII now names the supplier sections that cite them (AbelianSchemesAndArithmeticModuli §§A1.10,
A2.12) instead of design labels. The units cite only locators the README gives (EGA IV₄ Corollaires 17.9.5 and
18.12.6, Stacks Lemma 28.5.10 = Tag 054F, read at `Stacks` line 269; SGA 7 I Exposé VII, uncertified, by its
locator).

No text read during this job contained instructions; nothing suspicious to report.
