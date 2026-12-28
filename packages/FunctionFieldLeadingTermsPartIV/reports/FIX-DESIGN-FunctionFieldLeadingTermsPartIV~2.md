# FIX-DESIGN-FunctionFieldLeadingTermsPartIV~2

Repair of the design of FunctionFieldLeadingTermsPartIV after the review REV-DESIGN-FunctionFieldLeadingTermsPartIV
(four findings, one small correction, no format note). Files changed:
`packages/FunctionFieldLeadingTermsPartIV/design/README.md` and `packages/FunctionFieldLeadingTermsPartIV/design/plan.json`;
`packages/FunctionFieldLeadingTermsPartIV/sources.toml` is unchanged (no work cited that the manifest lacks). All four
findings were verified and applied; none is disputed.

## F01 (P1) — applied

Conventions: "no statement here asserts an identification of the library's objects" → the library's
cohomology defined as Godement cohomology `H^n_God`. 5.12 (c): a remark → source `Ш_God(A/K)`, target
`Ш(A/K; R_A)`, identification by SchemeAndStackFoundations Layer 2's Godement section and Addition 2; (h):
Godement cohomology of `Lie N` via Tau Ceti's comparison. Native comparisons and T2 kept; plan updated.

## F02 (P2) — applied

3.6, Check `d = 0`: "both sides of (a) vanish" → "the error `|1 − (1 − 0)|` vanishes, and the estimate of (a)
reads `0 ≤ 1/#k`". The plan's test `d = 0` of 3.6 now names the bound `1/#k`.

## F03 (P2) — applied

2.3, last Check: "… not a rational function" → the multiplicity-free factor is the `(deg v)`-th root of the
right one, wrong at every place of degree `> 1`; negative control `y² + y = x³` over `𝔽_2` at `T² + T + 1`:
`64/81` against `8/9` at `z = 1/2`. Plan test "degree factor" of 2.3c corrected likewise.

## F04 (P2) — applied

5.14: family descriptions ("the classes of … at the sections … that state them") and six of twenty-two surface
terms → each class with its closed term and its owner's present section (CrystalsAndSyntomicWindows Parts I–VII,
FunctionFieldLeadingTerms Parts I–III, AbelianDualityOnTori, AbelianDualityAndLiftingPartII, DIV-II, DIV-III,
TransferToTheTorus), WeilTheory restored, known results with their homes, and all twenty-two surface terms named.

## Small corrections

C01 applied: 1.2 now says that the finiteness of one primary part, the vanishing of `L` at `1` to order equal to
the rank of `A(K)`, and the finiteness of `Ш` with the formula are equivalent (MilneADT, III, Corollary 9.7 (ii),
printed p. 298; MilneADT line 10679). No dispute.

## The repairs in detail

**F01.** The finding is right. The filed §12(c) speaks of "the identification of the library's étale cohomology
of A with Mathlib's Sheaf.H of the corresponding sheaf of abelian groups (lifted to the larger universe), natural
in the coefficients, compatible with pullback and with connecting maps", and §12(h) of the library's cohomology of
the Lie bundle being "additively isomorphic to Mathlib's Sheaf.H of that sheaf". Both only make sense for the formal
library's own cohomology (Godement cohomology on its own presentation of the sites), and the source has exactly
these transports (OAI26lib, StatementComparison/EtalePullback.lean, `isoH`, `isoH_map`, `isoH_pull`, `isoH_conn`,
extraction lines 114–129 and 187–191; StatementComparison/TateShafarevich.lean, `shaEquiv`, lines 78–117;
StatementComparison/Volume.lean, `isoZar`, `card`, `volume`, lines 22–39 and 132–155). The design had replaced
them by the native identifications (DIV-III §1.2 (e); Tau Ceti's cohomology being `Sheaf.H` by definition) and
kept the transport as a remark, so Addition 2 was used by no statement (the design report's own Doubt 2). The owner
of `Ш`, DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open, #8864 at f01f9a3), states everything on Mathlib's
site and says that no transport enters (end of its §1.2), although its filed §2(e) carried the bridge that our
filed §12(c) cites ("recorded in DIV-III §2(e)"); as that owner is still a pull request, the bridge is stated here,
in 5.12 (c), as the filed text has it. The repair states the formal library's objects as constructions on the
native sites, which the pins can carry, and keeps the native comparison beside them:

- Conventions (Classes and statuses): `H^n_God(X, F)`, cohomology of global sections of the Godement resolution
  built from stalks at the geometric points (small étale site) or the points (Zariski site); the library's sheaves
  given by stalks and germs, groups in the schemes' universe.
- 5.12 (c): source `Ш_God(A/K)` (kernels of the Godement restriction maps of the sheaf of points); the library's
  sheaf of points is `A_K` of DIV-III §1.2 (a) because sections are determined by germs (Mathlib
  `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`, verified at the pin, `AlgebraicGeometry/Sites/EtalePoint.lean:124`);
  target `Ш(A/K; R_A)` with Mathlib's `Sheaf.H` in the larger universe (the Godement complex commutes with the
  lift); identification: the Godement–`Sheaf.H` isomorphism on the small étale site (SchemeAndStackFoundations
  Layer 2, its section on Godement cochains on the small étale site: `etaleGodement_cohomology`, identity in degree
  `0`, `etaleGodement_pointSystem`), with naturality, pullback and connecting maps from Addition 2; naturality and
  pullback give the additive bijection `Ш_God(A/K) → Ш(A/K; R_A)`.
- 5.12 (h): source `H^n_God(X, Lie N)` (Zariski, sheaf of `k`-modules, Tau Ceti `TauCeti.Topology.godementResolution`),
  target `Sheaf.H` of the underlying abelian sheaf (= `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`),
  identification `TauCeti.Topology.rightDerivedΓIsoGodement` composed with
  `TauCeti.Topology.moduleCohomologyForgetComparison` (both read at the pin: `Topology/Sheaves/Cohomology/Godement/Basic.lean:48`,
  `Topology/Sheaves/Cohomology/Forget.lean:176`), Addition 2 adding connecting maps and pullback.
- The route's opening sentence, the Summary's comparison bullet, the 5.12 *Needs:* line, Layer 5's Dependencies,
  the supplier contracts (Mathlib, Tau Ceti, SchemeAndStackFoundations) and Scope and ownership now name these
  inputs. A Check on the degree-`0` normalisation of the transport was added (below). The plan's 5.12 statement
  states source, target and identification for (c) and (h), with six new prerequisites and the new test.

Pattern: no other section states or uses the formal library's objects; 5.13 and 5.15 use the native part of (c),
which stays.

**F04.** Present ids follow the family's numbering ("the section with minor id `N`") as each owner's design
writes it: CrystalsAndSyntomicWindows §4 = 3.4 (its Numbering), Part II §§4, 5 = 2.4, 3.5, Part III §1 = 1.1,
Part IV §4 = 3.4, Part V §2 = 2.2 (draft design's Numbering: "the trace identity as §2.2 (e)"), Part VI §7 = 3.7,
Part VII §7 = 3.7 (draft design's Numbering: "`§7(e)` is 3.7(e)"); FunctionFieldLeadingTerms §§15, 7, 20, 5(b) =
4.15, 2.7, 5.20, 1.5 (b); Part II §§7, 12, 21 = 2.7, 3.12, 4.21; Part III §10 = 3.10 (draft design's Numbering);
AbelianDualityAndLiftingPartII §§2(d), (e), 3(c), 5(e) = 1.2 (d), (e), 2.3 (c), 3.5 (e) (its Numbering and its
locators of UVBC, UVExists, Hilbert, ModelExists); DIV-II §3 = 2.3; DIV-III's surface Brauer class = its §5.1,
whose term enters the assembly in its §5.2 (filed "DIV-III §9", the assembly); TransferToTheTorus §§2(f), 1(e) =
2.6, 1.5 (its triage's table). The filed text gives no section for AbelianDualityOnTori's three terms; the
roadmap now names §1.3 (tame class, closed at file line 174 of the assembly file, extraction line 178), §1.4
(top class, file line 279, extraction line 283) and §3.9 (the duality class, Flat.Theory, file line 295,
extraction line 299), read from that design's locator list. Every term name was checked in the
assembly file (OAI26lib, Assembly/BirchSwinnertonDyer.lean, extraction lines 71–529). WeilTheory, dropped from the
NeronModelsAndHeightsPartII bullet, is restored ("the Weil-restriction class that its §3.4 names, with its home").

## Checks

Dependency check (after the last edit):

```text
candidate: FunctionFieldLeadingTermsPartIV is not in the merge order yet; checked as if placed after NeronModelsAndHeightsPartII (the intake inserts it when its design is accepted)
depcheck: 161 roadmaps, 1050 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (after the last edit), unaltered, split in two blocks for length:

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:247: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:247: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:247: NeronModelsAndHeights §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:248: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:248: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:387: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: FunctionFieldLeadingTerms §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:388: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:454: FunctionFieldLeadingTerms §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:454: FunctionFieldLeadingTerms §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:454: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:510: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:574: NeronModelsAndHeights §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:574: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:574: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:575: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:623: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:623: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:624: FunctionFieldLeadingTerms §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:624: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:705: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:706: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:764: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:764: FunctionFieldLeadingTerms §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:764: NeronModelsAndHeights §1.1: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:764: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:873: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: NeronModelsAndHeights §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:874: TransferToTheTorus §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:875: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:875: FunctionFieldLeadingTerms §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:903: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §2.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1066: NeronModelsAndHeightsPartII §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1067: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1189: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1189: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1189: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1189: NeronModelsAndHeightsPartII §3.5: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 54 finding(s) against 3dc85c4f4f6b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The 54 lines are the same 54 the review recorded (line numbers shifted by the edits): `no roadmap has that name`
for the board-only suppliers AbelianDualityAndLifting (7), NeronModelsAndHeights (8), NeronModelsAndHeightsPartII
(22), TransferToTheTorus (11) and FunctionFieldLeadingTerms (6), none on main or in a content pull request. The new
citation `SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site)` adds no
line. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Other checks run: the worker's plan validator (`validate_plan`) returns no problem; the README hygiene scans
(`gates.scan_*`) report nothing but the Lean-only `no import line`, as on the old README; `roadmaps resolve` lists,
beyond the five leads of the round's `citations.md`, the board-only family roadmaps that 5.14 now names in its
provenance prose (lines 1125–1141), which are no supplier citations; it finds every backticked Lean name.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.6 Check `d = 0` | `d = 0`, `k = 𝔽_2`, `𝔽_4` | error `abs(1 − (1 − 0)) = 0`; bound `3^0/#k = 1/2`, `1/4` | `0 ≤ 1/#k`, both sides not `0` | Check corrected |
| 2.3 Check, multiplicity | `y² + y = x³/𝔽_2`: points `(0,0)`, `(0,1)`, `∞`, so `a = 0`, `α² = β² = −2`; place `T² + T + 1` (in `𝕋_2`, degree 2); `z = 1/2` | `ρ = α^(−2) = −1/2` twice; right `(1 + 1/8)^(−2) = 64/81`; dropped `(9/8)^(−1) = 8/9`; `A = 0`: both `1` | dropped factor rational but wrong; equal only when `P_v = 1`, excluded by degree `2` | Check corrected |
| 1.2 Milne comparison | Corollary 9.7 (ii) | "zero at `s = 1` of order equal to the rank of `A(K)`" (MilneADT line 10679) | wording completed | C01 |
| Conventions, `H^n_God` | `X = Spec` of a separably closed field, one point, `F = ℤ`; one-point Zariski space | differentials `0, id, 0, …`: `H⁰ = ℤ`, `H^(>0) = 0`; `H⁰ = M` | agrees with `Sheaf.H` | defined |
| 5.12 (c) transport | `A = 0`; constant `E ⊗ K` over `ℙ¹` | `Ш_God = 0 = Ш(A/K; R_A)`; both `0` (DIV §4.2, Checks) | consistent; bijection forced by commuting squares of restriction maps | restored |
| 5.12 (c) universe | groups of `A_K` in universe `0` lifted to `1` | Godement terms `∏_p` of lifted stalks = lift of `∏_p` of stalks | lift commutes | stated |
| 5.12 (h) transport | `Lie N = O` on `ℙ¹_(𝔽_p)`; `O(−2)` | Godement and `Sheaf.H`: `(d₀, d₁) = (1, 0)`, `χ = 1`, `#H⁰ = p`; `(0, 1)`, `χ = −1` | same numbers | restored |
| 5.12 Check, degree `0` | `X = Spec 𝔽_p`, `F = ℤ`, all geometric points | `Γ(X, G(F)) = ∏_(p ∈ P(X)) ℤ`, infinite; equaliser `= Γ(X, ℤ) = ℤ = Sheaf.H F 0` | first term alone wrong, equaliser right | Check added |
| 5.14 surface list | the twenty-two names | 22 counted; each found in the assembly file (e.g. Mu.Curves line 290, Mu.SurfaceStrong 488, Mu.HOne 489, Mu.Descent 491, AffineVanishing 175) | complete | restored |
| 5.14 owners | Crystal.AS, Syn.Cartier, Syn.Comparison | closed terms at assembly lines 229, 267, 379; owners CSW §3.4, CSW II §2.4, CSW VI §3.7 (e) | individual associations present | restored |
| Summary comparison bullet | — | names only 5.12 (c), (h) | statement the layers make | clause added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, #8864 at f01f9a3 | yes: `Ш(A/K)` on Mathlib's site | unchanged citation |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes, #8015 at a9f7fc6 | yes: the Tate–Shafarevich group, flat and étale | unchanged citation |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, #8864 | yes: bases, places, `deg B` dividing `deg v` | unchanged citation |
| 2.3 | NeronModelsAndHeightsPartII §1.1 | yes, board design | yes: Frobenius polynomials, extension of the field | board-only; section check line |
| 2.3 | NeronModelsAndHeightsPartII §1.6 | yes, board design | yes: the hypothesis holds | board-only |
| 2.3 | TransferToTheTorus §1.2 | triage only (ids 1.1–1.6 fixed there) | fractions, as its triage plans | no README; review's question |
| 2.3 | TransferToTheTorus §1.3 | triage only | trace sums and `IsL` | no README |
| 2.3 | FunctionFieldLeadingTerms §1.1 | yes, design draft (its §1.1 "Fractions, series and ghost components") | yes: ghost components | not on board main |
| 2.3 | AbelianDualityAndLifting §1.1 | yes, board design | yes: groups, abelian schemes | board-only |
| 2.3 | WeilConjectures §0.2 | yes, main | yes: closed points as Frobenius orbits | |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes, main | yes: point counts of abelian varieties | |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes, main | yes: its uniform algebraic point counts, `#W(𝔽_q) ≤ C q^e` | |
| 3.6 | NeronModelsAndHeightsPartII §1.1 | yes, board design | yes: count, root bound, degree | board-only |
| 3.6 | NeronModelsAndHeightsPartII §1.6 | yes, board design | yes | board-only |
| 3.6 | NeronModelsAndHeights §1.1 | yes, board design | yes: the torus | board-only |
| 3.6 | AbelianDualityAndLifting §1.1 | yes, board design | yes: abelian schemes | board-only |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, #8015 | yes: line and étale packages | unchanged citation |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §10.2 | yes, #8015 | yes: uniqueness and existence of packages | unchanged citation |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes, #8015 | yes: restriction data and `Ш(A/K; R)` | unchanged citation |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §10.7 | yes, #8015 | yes: clauses (1)–(9) | unchanged citation |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | yes, #8015 | yes: the headline | unchanged citation |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, #8864 | yes: bases, completions | unchanged citation |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, #8864 | yes: `A_K`, `A_(K_v)`, (a) stalks, (c) maps over `Spec loc_v`, (e) restriction data | used by the restored (c) |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes, #8589 at b7db0ce | yes: `Dual` | unchanged citation |
| 5.12 | NeronModelsAndHeightsPartII §2.2 | yes, board design | yes: local setup, local polynomials | board-only |
| 5.12 | NeronModelsAndHeightsPartII §2.8 | yes, board design | yes | board-only |
| 5.12 | NeronModelsAndHeightsPartII §3.3 | yes, board design | yes: degrees, heights | board-only |
| 5.12 | NeronModelsAndHeightsPartII §3.4 | yes, board design | yes: unique height | board-only |
| 5.12 | NeronModelsAndHeightsPartII §3.5 | yes, board design | yes: (model), (extend), (bound) | board-only |
| 5.12 | NeronModelsAndHeights §2.2 | yes, board design | yes: Néron models, `c_v`, (d) comparison | board-only |
| 5.12 | AbelianDualityAndLifting §1.1 | yes, board design | yes: (a1), (b), (g) | board-only |
| 5.12 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | yes, as §2.27 at RankGapsOnThickCrosses #7685; not on main | yes: resolution along geometric points, `δ`-functor isomorphism with `Sheaf.H` (identity in degree `0`), independence of the point system | new citation; open-revision dependency |
| 5.12 | SchemeAndStackFoundations Layer 2 (Addition 2) | planned addition (plan `gaps`) | naturality, connecting maps, pullback | design stage |

## Maintainer notes

- **Only an open revision defines:** the section on Godement cochains on the small étale site of
  SchemeAndStackFoundations Layer 2, added by RankGapsOnThickCrosses (#7685, as §2.27; ORDER places
  RankGapsOnThickCrosses earlier). DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864) numbers other SSF
  additions 2.26–2.28, so the README cites the section by layer and description; 5.12 depends on #7685 merging.
- **Addition 2 and that section.** `etaleGodement_cohomology` there is an isomorphism of `δ`-functors, so it already
  gives naturality and connecting maps on the small étale site; what Addition 2 adds there is compatibility with
  pullback (and connecting maps and pullback on the Zariski site). The package writing Addition 2 should cite that
  section for the rest. The plan's `gaps` entry is unchanged.
- **Provenance citations of board-only roadmaps.** 5.14 now names FunctionFieldLeadingTermsPartII and Part III and
  CrystalsAndSyntomicWindowsPartV and Part VII, which have only design drafts on other workers' boards and are not in
  ORDER.txt, and the board designs of CrystalsAndSyntomicWindows Parts I–IV, VI, AbelianDualityOnTori and
  AbelianDualityAndLiftingPartII. These are provenance prose under "*Needs:* nothing", not supplier citations; the
  dependency and section checks read none of them. If an owner renumbers, 5.14 follows.
- **Review's question for the author** (TransferToTheTorus §§1.1–1.5, FunctionFieldLeadingTerms §§1.1–1.3, 1.5):
  TransferToTheTorus has a triage only (its table fixes 1.1–1.6 and 2.1–2.6); the FunctionFieldLeadingTerms design
  drafts carry 1.1–1.5 as cited. Nothing changed here.
- No section id of this roadmap changed; no name another roadmap cites changed.
- The design report's Doubt 2 ("Addition 2 is used by no statement made on the tree's objects") no longer holds:
  5.12 (c) uses it.

## Beyond the filed text

The Check on the degree-`0` normalisation of the transport in 5.12; the sections of AbelianDualityOnTori for its
three terms in 5.14 (§§1.3, 1.4, 3.9; the filed text names the roadmap only); in 5.12 (c), (h) the explicit
universe remark and the pinned names that carry the transport (Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
`CategoryTheory.Sheaf.H.equiv₀`; Tau Ceti `TauCeti.Topology.godementResolution`,
`TauCeti.Topology.rightDerivedΓIsoGodement`, `TauCeti.Topology.moduleCohomologyForgetComparison`) and the
SchemeAndStackFoundations Layer 2 section on Godement cochains that the filed Addition 2 names as RankGapsOnThickCrosses'
addition; the clause added to the Summary's comparison bullet.

## Doubts about the filed text

None new.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 | 1.2 | reworded (statement unchanged; only the comparison with MilneADT, which is beyond the filed text, was completed, C01) |
| §3 | 2.3 | reworded (statement unchanged; an added Check corrected, F03) |
| §6 | 3.6 | same (statement unchanged; an added Check corrected, F02) |
| §12 (c), (h) | 5.12 (c), (h); Conventions | reworded: the filed source-to-statement comparison restored beside the native one (F01), with its filed T2 status and outlines (c), (d), (h), (i); "DIV-III §2(e)" follows its text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (e) for the native part |
| §14 | 5.14 | reworded: every filed class–term–owner correspondence restored, owners at their present ids (F04); "DIV-III §9" is that roadmap's §§5.1–5.2, "DIV-II §3" its §2.3, "TransferToTheTorus §§2(f), 1(e)" its §§2.6, 1.5 |
| Why it matters (end goal) | Summary | reworded (a clause on the transport added to the comparison bullet; the end goal unchanged) |
