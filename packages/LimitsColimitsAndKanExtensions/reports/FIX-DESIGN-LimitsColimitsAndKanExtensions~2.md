# FIX-DESIGN-LimitsColimitsAndKanExtensions~2

Repair of the review REV-DESIGN-LimitsColimitsAndKanExtensions of the design (five findings F01–F05, which its
summary and table also call R01–R05; five small corrections C01–C05; three format notes N01–N03). Files changed:
`packages/LimitsColimitsAndKanExtensions/design/README.md`, `design/plan.json`, `sources.toml`. A design has no
`Suggested.lean`, so no elaboration or `#check` pass applies.

## F01 (P1) — applied

§5.2.4: "and `C` has a final object, every lifting problem …" → "and `C` has an initial object, …"; the locator says
Kerodon's Cor. 7.2.2.14 names a final object where its proof uses an initial one. New Check: the reviewer's instance
(`C = Λ[2, 2]`, cospan `a → c ← b`). Plan 5.2.4 statement, hypothesis and test updated.

## F02 (P2) — applied

§6.6.3 Check: "the right adjoint fails to exist for `D = Δ[0] ⊔ Δ[0]`" → no right Kan extension exists there, yet
`ev₀` is an isomorphism with a right adjoint: the hypothesis is sufficient, not necessary (Kerodon, Warning 7.3.6.2).
Added a real failure: the nerve of `{y < z₁, y < z₂}`, at `y`. Plan test mirrored.

## F03 (P2) — applied

§7.1.1 route: "combine with the transitivity of §7.1.4" → Kerodon's route through §3.2.5 (constant form), §6.6.1,
§6.3.2 and homotopy-pullback pasting; the lifting statement uses §7.1.5. Needs: §6.3.1, §7.1.4 → §3.2.5, §5.1.1,
§5.2.2, §6.3.1, §6.3.2, §6.6.1, §7.1.5, ICF §2.1. Supporting: §3.2.5 gains its relative constant form; §7.1.5 gets
Kerodon's route, dropping §7.1.1.

## F04 (P2) — applied

§6.3.3 (b), (c): introduced `U`, `V`, `H`, `B′ → B`, the pullbacks `E′`, `D′`, the projection `G : D′ → D`, `H′` and
`F : C → D′`; "and `G` preserves cartesian morphisms" → "and `H` carries `U`-cartesian morphisms to `V`-cartesian
morphisms", noting Kerodon's Prop. 7.3.3.21 (2) prints `G`. (c) gets `E′ → E`, `U′`, `G`, `F`. Plan statement
mirrored.

## F05 (P2) — applied

§7.1.3 route: "`V` induces an isomorphism, hence a trivial Kan fibration … (ICF §5.6.8)" → a trivial Kan fibration
(Tau Ceti `SSet.slice.rlp_map_of_rightFibration`, Kerodon Cor. 4.3.7.13), whose base change is a categorical
equivalence (ICF §7.6), hence right cofinal (§5.1.1), so §5.2.2 applies. Needs: ICF §5.6.7, §5.6.8 → §5.1.1, §5.2.2,
ICF §7.6, that declaration.

## C01 (small correction) — applied differently

The cycle is removed without moving the criterion: its proof (Kerodon's own, for Ex. 7.3.1.9) is Theorem A (§5.3.1)
plus the copower of `Δ[0]` in `𝒮` (§1.3.2), with no use of §8.3.1. §8.2.3 route "§5.3.1 with §8.3.1" → "§5.3.1 with
§1.3.2"; "§8.3.1 (for the cofinality statement)" dropped from Needs and plan.

## C02 (small correction) — applied

§12.1.2 Check: "since every set maps to the one-point set" → "a morphism `C′ → ∗` of `N(Set)ᵒᵖ` is a function
`∗ → C′`, which is not a bijection when `C′` has two elements". Plan test mirrored.

## C03 (small correction) — applied

EnhancedDerivedSheaves boundary: the §E0.4 clause now says §E0.4 compares two definitions and §5.3.1 with §5.1.1
three (adding the model-structure one); the §E3.1 clause says §E3.1 states the trivial Kan fibration over one fixed
`C → B` and §6.6.5 over all of `Fun(C₀, D) ×_{Fun(C₀, E)} Fun(C, E)`, §E3.1's form being a fiber.

## C04 (small correction) — applied

HTT Thm 4.2.4.1 is now described as the comparison "for fibrant simplicial categories, such as the fibrant–cofibrant
objects of a simplicial model category" (Layer 10 opening, Scope, GeneralizedCohomology boundary), and §10.1.2 cites
it "in its dual form for limits, for the fibrant simplicial categories `Kan` and `QCat`". Plan 10.1.2 mirrored.

## C05 (small correction) — applied

§5.3.1: route now says Tau Ceti's weak contractibility is Kerodon's by
`SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` (Tau Ceti, `WeakHomotopyEquivalence.lean`); added to the
Needs line, plan prerequisites and "From Tau Ceti". Cited directly: Part InfinityCategoryFoundations §1.2.6 is the
homotopy-group section, and the comparison is only in a paragraph after it.

## N01 (format note) — applied

"Part ModelCategories, as stated there (on main):" → "Part ModelCategories, as stated there:".

## N02 (format note) — applied

§6.3.2 Check (README and plan): "matching the second Check of §6.1.1" → "matching the Check of §6.1.1".

## N03 (format note) — applied

Layer 10 opening: added "as in Kerodon, `𝒞◁ = {0} ⋆ 𝒞` and `𝒞▷ = 𝒞 ⋆ {1}`, so that `F̄(0)` and `F̄(1)` denote the
value of a diagram `F̄` at the cone point" (Kerodon, Def. 7.5.4.1).

## Pattern sweeps

- F01: every "has a final/initial object" claim was reread (§1.2.1, §2.2.4 (c), §5.1.2 (b), §5.3.4, §5.3.7 (b),
  §6.3.2, §6.5.4, §6.6.4, §10.1.3, Layer 10 Examples). Initial objects go with limits and final objects with colimits
  in each one. The closing "Dually for final objects, colimits …" of §5.2.4 now reads correctly.
- F02: the README has no other Check that says an adjoint or a limit "fails to exist" while one exists (the §11.1.1
  product in `N(Fin 2)` is correct).
- F03 and C01: the cycle scan of plan `target:` prerequisites found the two cycles `7.1.1 → 7.1.4 → 7.1.1` and
  `8.2.3 → 8.3.1 → 8.2.3` before the repair and finds none after it. §7.1.5 had leaned on §7.1.1, which would have
  closed a new loop `7.1.1 → 7.1.5 → 7.1.1`, so it now has Kerodon's route (Prop. 7.3.8.16 uses only Prop. 7.3.6.7).
- F04: no other "preserves cartesian morphisms" hypothesis on a misplaced functor (§3.3.5 already uses the
  horizontal `F`).
- F05: no other "isomorphism, hence a trivial Kan fibration". ICF §5.6.7 is no longer cited anywhere, so its line in
  the ICF contract was deleted. §5.6.8 stays (§2.2.3, §3.3.1).
- N02: the other ordinal Check references ("third"/"second Check of §1.1.1", "last Check of §3.1.5") were checked and
  are right.

## Other edits made for the repairs

- §3.2.5 (statement, route, Needs; plan) now states Kerodon Prop. 7.1.6.19 (3) relatively: it suffices to test
  constant `ḡ`. The locator already covered it, and §7.1.1's route needs it. The route goes through right fibrations
  over `C` (ICF §5.6.4; Tau Ceti `SSet.slice.rightFibration_restrictionMap`), the fiberwise equivalence theorem
  (CartesianFibrations §2.2.3) and fibers of slices (ICF §10.4.3).
- §7.1.5 has a new route and Needs: §6.6.1; ICF §2.1, §5.6.4, §7.6, §10.4.3; CartesianFibrations §2.2.3; Tau Ceti
  `SSet.coslice.leftFibration_restrictionMap`.
- Layer 7 Dependencies now name ICF §2.1, §7.6, §10.4.3, CartesianFibrations §2.2.3 and the Tau Ceti slice maps.
- "From Tau Ceti" has a new bullet with `SSet.slice.rightFibration_restrictionMap`,
  `SSet.coslice.leftFibration_restrictionMap` and `SSet.slice.rlp_map_of_rightFibration`, and the Finality bullet
  names `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence`. The ICF contract gained §10.4.3 and lost §5.6.7.
- `sources.toml`: Kerodon's `version_note` records the two corrections to Kerodon statements (Cor. 7.2.2.14,
  Prop. 7.3.3.21 (2)).
- Answering the review's first question: §8.3.3 (b) now carries Kerodon Cor. 7.4.3.15's hypothesis (an uncountable
  regular `κ` with `U` and `C` essentially `κ`-small, `Tr_{E/C} : C → 𝒮_{<κ}`). Plan mirrored. The second question
  (§1.3.4 cardinal arithmetic) needs no edit.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2.5, §7.1.1, §7.1.5 | InfinityCategoryFoundations §2.1 | yes (head of its open pull request) | yes: §2.1.11 squares along a Kan fibration, §2.1.17 transitivity, §2.1.19 homotopy invariance | read |
| §3.2.5, §7.1.5 | InfinityCategoryFoundations §5.6.4 | yes | yes: `X_{/f} → X ×_S S_{/qf}` right, `X_{f/} → …` left fibration for inner `q` | read |
| §3.2.5, §7.1.5 | InfinityCategoryFoundations §10.4.3 | yes | yes: fibers of slices and coslices are those of the oriented fiber products, i.e. morphism spaces | read |
| §7.1.3, §7.1.5 | InfinityCategoryFoundations §7.6 | yes | yes: §7.6.3 (b), trivial Kan fibration ⇔ isofibration and categorical equivalence | read |
| §3.2.5, §7.1.5 | CartesianFibrations §2.2.3 | yes | yes: fiberwise equivalence theorem (Kerodon Thm 5.1.6.1), dual form for left fibrations | read |
| §3.2.5 | Tau Ceti `SSet.slice.rightFibration_restrictionMap` | yes (`AnodyneExtensions/LeftRight/Slice.lean:121`) | yes: relative slice map of an inner fibration along a mono is a right fibration | pinned |
| §7.1.5 | Tau Ceti `SSet.coslice.leftFibration_restrictionMap` | yes (`Slice.lean:137`) | yes: dual, left fibration | pinned |
| §7.1.3 | Tau Ceti `SSet.slice.rlp_map_of_rightFibration` | yes (`Slice.lean:180`) | yes: `X_{/x} → S_{/p x}` has the RLP against monomorphisms for a right fibration `p` | pinned |
| §5.3.1 | Tau Ceti `SSet.isWeaklyContractible_iff_isWeakHomotopyEquivalence` | yes (`SimplicialSet/WeakHomotopyEquivalence.lean:212`, namespace `SSet`) | yes: `IsWeaklyContractible K ↔ IsWeakHomotopyEquivalence (K ⟶ Δ[0])` | pinned |

InfinityCategoryFoundations and CartesianFibrations were read at the head of their open pull request (the one that
adds the InfinityCategoryTheory family folders). No new target was introduced, so no new ownership question arises.
No section id of this roadmap changed.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.2.4 existence, corrected | `C = N([1])`, `D = N{a < c}`, `E = Δ[0]`, `f = (a → c)`; `U = id_{Δ[1]}`, `C = Δ[0]` | limit `a = f(0)`, `0` initial; lift of `0 → 1` is `id`-cartesian | holds | F01 |
| §5.2.4 Check 2 | `C = Λ[2, 2]`, `D = N{a < c, b < c}`, `E = Δ[0]` | `2` final, no initial vertex; lower bounds of `{a, b}`: `∅`, so no limit | Check true, refutes old form | new Check |
| §6.6.3 Check | `D = Δ[0] ⊔ Δ[0]`; `D = N{y < z₁, y < z₂}`; `D = N([1])` | `Fun(Δ[1], D) ≅ D` (2 vertices), `ev₀` bijective; RKE at `1` needs final object, none; `R(y) = (A ≤ B)` forces `A = y`, `B ≥ z₁, z₂`: none; `N([1])`: `R(x) = (x ≤ 1)` | Check true | F02 |
| §6.3.3 (b), (c) | `B′ = B`; `B = E` (`V = id`) | `G = id`, `H′ = H`: both sides equal; every morphism is `id_E`-cartesian, so the converse needs only `U` cartesian, which is (c) | holds | F04 |
| §3.2.5 constant form | `K = ∅`, `U : C → Δ[0]`; `U = id_C` | square `Hom(X, Y) → ∗` over `∗ → ∗`: homotopy pullback iff `Hom(X, Y) ≃ ∗` for all `X`, i.e. `Y` final; vertical identities: always a homotopy pullback, as `U` fully faithful requires | holds | supporting |
| §7.1.1 | `C = N([1])`, `C₀ = {0}`, `E = Δ[0]`; `K = ∅` | `F(0 → 1)` invertible; `colim_{[1]} F = F(1) ≅ F(0) = colim_{{0}} F`; `K = ∅`: `U`-colimit of the empty diagram is a `U`-initial object | holds | F03 route |
| §7.1.1/§7.1.4/§7.1.5 order | plan `target:` graph, DFS | before: cycles `7.1.1 → 7.1.4 → 7.1.1`, `8.2.3 → 8.3.1 → 8.2.3`; after: 0 cycles | acyclic | F03, C01 |
| §7.1.5 | `U : D → Δ[0]`, `C₀ = ∅` | `F` objectwise initial ⇒ initial in `Fun(C, D)`; fibers of `D_{F/} → D` are `Hom(F, D) ≃ ∗`, target `D`: trivial Kan fibration | holds | route |
| §7.1.3 | `C = Δ[0]`, `B` the nerve of the groupoid `{x ≅ y}`; `C₀ = ∅` | `B_{/x}`: 2 vertices; `C_{/∗} = Δ[0]`: 1; map is a trivial Kan fibration, not an isomorphism; `C₀ = ∅`: both sides empty | route right, old sentence false | F05 |
| §8.2.3 cofinality | `δ = {0} → Δ[1]`; `δ = {1} → Δ[1]` | `K_{/0} = K_{/1} = ∗`: left cofinal; `K_{/0} = ∅`: not left cofinal, agreeing with the Conventions witness | holds | C01 route |
| §8.3.3 (b) with `κ` | `C₀ = C`; `C₀ = ∅` | `E₀ = E`: both sides true; `E₀ = ∅`: left cofinal iff `E = ∅` iff `Tr(c) = ∅` (initial) for all `c` | holds | question 1 |
| §12.1.2 Check | `N(Set)`, `N(Set)ᵒᵖ`, `C′ = {p, q}` | maps `C′ → ∅` exist only for `C′ = ∅`; `∗ → {p, q}`: 2 functions, neither bijective | Check true | C02 |
| HTT Thm 4.2.4.1 scope | `Kan`, `QCat` (cores); Joyal with the standard enrichment | Hom Kan complexes: fibrant simplicial categories; `A → Δ[1] × A` for `A = Δ[0]` is not a categorical equivalence, so SM7 fails | wording corrected | C04 |
| §5.3.1 weak contractibility | `K = ∅`, `K = ∂Δ[2]`, `K = Δ[1]` | `∅`: not weakly contractible in either sense (`SSet.IsWeaklyContractible.nonempty`); `∂Δ[2]`: neither; `Δ[1]`: both | agree | C05 |
| EDS §E0.4, §E3.1 clauses | text of §E0.4, §E3.1 on main | §E0.4: comma condition and Joyal's right fibrations (two); §E3.1: fixed `C → B`, categorical fibration `p` | clauses true | C03 |
| Layer 10 notation | Kerodon Def. 7.5.4.1 | "`0` denotes the initial object of the cone `C◁ ≃ {0} ⋆ C`" | matches | N03 |

## Checks run

Dependency check (after the last edit):

    candidate: LimitsColimitsAndKanExtensions is not in the merge order yet; checked as if placed after AdjointFunctorsAndLocalizations (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 163 edges, 0 problem(s)

No UPWARD or CYCLE line; the edge count is the same as in the review.

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Every new Tau Ceti name
  was opened at the pin (table above), since the resolver does not check names outside TauCetiRoadmap on this host.
- `validate_plan` (the worker's design-lane validator): no errors. plan.json round-trips as `indent=1`, no trailing
  newline.
- `sources.toml` parses (four sources, keys unchanged).
- No new README line is longer than 117 characters, and no machine path is written into any file.

## For the maintainer

- No section id changed and no other roadmap's citation of this one is affected. Two supplier contract lines changed:
  ICF §5.6.7 dropped and §10.4.3 added. Tau Ceti names were added to "From Tau Ceti".
- Ownership against open pull requests: the repairs add no new construction or target, only hypotheses, routes and
  Checks, so the review's ownership findings stand unchanged.
- The two Kerodon misprints (Cor. 7.2.2.14 "final" for "initial"; Prop. 7.3.3.21 (2) `G` for `H`) are recorded in
  the manifest's `version_note`. They concern the PDF of 25 June 2026.
