# FIX-DESIGN-ResolutionInPositiveCharacteristic~5

Repair of the review REV-DESIGN-ResolutionInPositiveCharacteristic~4 of ff14a12. The review has 1 finding (F01, re-raised), 1 small correction (C01) and no format notes. It finds the mathematics sound. Its own words are "this verdict does not claim that the mathematical statements need rewriting".

**Files changed:** none of `design/README.md`, `design/plan.json` or `sources.toml`. This report is the only new file.

## F01 (P2) — disputed

**What F01 asks for.** Deliver the eight supplier units as `additions/<slug>.md` with `additions.json` records, and retire the `gap:` prerequisites in `design/plan.json`.

**Why this round cannot do it, and why the design is right as it stands.**

- **This lane cannot write those files.** It may edit only `design/README.md`, `design/plan.json` and `sources.toml`. At the design stage the worker's file check refuses any other path as "not a deliverable of this job". It offers the `additions/` files only to package-stage repairs.
- **The design stage prescribes the current form.** Each planned supplier statement is a `gap:<slug>` prerequisite with a `gaps` entry (slug, needs, supplier, section). The rule calls this "planning, not a contract", and the package then "writes each entry as a supplier addition".
  - This round's brief lists the eight entries in exactly this form, under "The statements the design planned for suppliers".
  - Retiring the prerequisites now would cut the link the package stage uses to tie each addition to the targets that need it.
- **No answer other than "disputed" is open to a design repair.**
  - The brief and the worker refuse "not actionable in this package" for a gap finding that names a roadmap on main.
  - Stating the eight statements in this roadmap would undo the ownership repair of round 2. All four suppliers are active roadmaps on main, and the statements are general.
- **The "Re-raised" rule does not reach a human.** The board parks a roadmap only when the re-raised finding was marked not actionable. Round 4 marked F01 disputed, so the dispute alone keeps the loop going. The review asks for a maintainer decision on staging, and so does this report (below).
- **Design reviews read the rule differently.** The accepted design review of PlanarPricesInPositiveCharacteristic accepted a design whose one planned unit (ArithmeticTensorPrices §9.4) was not yet delivered. It treated the unit as the supplier statement, not as a gap.

**The delivery is mechanical and has been tested.** Each unit is in `gaps[].detail`, after "Unit, as the package writes it into the supplier:". On content main ef656da (the four supplier READMEs are unchanged since a47988c), in a scratch copy of the package:

- each unit was copied unchanged into `additions/<slug>.md`, with one `additions.json` record (supplier, layer, id, title as in the table below);
- the worker's package-stage check `additions.package_problems` returns `[]`;
- `additions.apply_addition` returns `problems: []`, `ids: {}` and `inserted: True` for all eight units (the two Layer 6 units in turn);
- `additions.supplier_addition` returns `[]` for each of the four suppliers;
- on a scratch clone of main with the units applied and this README added, `check_sections.py --base ef656da71` gives "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". This covers this roadmap and the four suppliers, five changed READMEs in all.
- **Negative control:** with StableReduction's README put back as on main, the same check gives exactly the 5 `StableReduction §2.9` lines (README lines 648, 685, 706, 729 and 758), "5 errors".

The scratch copy and clone were deleted afterwards.

| supplier | layer | last unit on main (README line) | unit id | slug |
|---|---|---|---|---|
| SchemeAndStackFoundations | Layer 0: schemes and morphisms | 0.31 (2629) | 0.32 | flat-monomorphisms-local-rings |
| SchemeAndStackFoundations | Layer 4: deformations, formal schemes, models and alterations | 4.25 (9084) | 4.26 | snc-monomial-stalks |
| LocalUniformization | Layer 0: valuations dominating Noetherian local domains | 0.4 (231) | 0.5 | centres-of-local-subrings |
| LocalUniformization | Layer 2: local blow-ups along a valuation | 2.5 (508) | 2.6 | blowup-points-of-submodules |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 6: graded and relative closure, Rees algebras and monomial ideals | 6.7 (452) | 6.8, then 6.9 | multi-rees-grading, stable-large-powers |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 10: Krull domains and formally equidimensional local rings | 10.3 (1081) | 10.4 | colons-localisation-factorial |
| StableReduction | Layer 2: coherent curve theory, duality, and positivity | 2.8 (551) | 2.9 | h-projective-morphisms |

No open roadmap pull request defines SchemeAndStackFoundations §4.26, LocalUniformization §0.5 or §2.6, IntegralClosureOfIdealsAndReductionsPartII §6.8, §6.9 or §10.4, or StableReduction §2.9. I checked this with `roadmaps grep` on headings and the citation check. The one collision is §0.32 (C01).

## C01 (small correction) — applied differently

No text changed. The correction holds: an open revision of SchemeAndStackFoundations also uses §0.32, for an unrelated section, "0.32 G-rings under strict henselization", and its head has a §0.33 as well. This roadmap neither cites nor depends on that revision.

The unit keeps §0.32, the next free id of Layer 0 on main, which the worker's check requires. Under the rule for two adders of one id, the second to merge renumbers. If that revision merges first, this unit takes the next free id at the package stage or the port, and its 5 citations follow (README lines 23, 685, 782, 805 and 886). The worker's port makes this change itself.

## Supplier citations

Content main is ef656da. Its three commits since a47988c touch none of the cited roadmaps. "Planned" means: the unit is in `gaps[].detail`, it applies to main without problems, and it resolves once applied (above).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3, 3.4, 8.1, 8.2, 10.5 | SchemeAndStackFoundations §4.26 | planned | yes | monomial ideals, SNC(D, M), stalk criterion |
| 10.2 | SchemeAndStackFoundations §0.32 | planned | yes | local rings of flat monomorphisms; C01 |
| 7.1, 7.2, 7.3, 8.1 | LocalUniformization §0.5 | planned | yes | centres, uniqueness on separated X |
| 3.4, 6.5, 6.6, 7.3, 8.1 | LocalUniformization §2.6 | planned | yes | blow-up points and charts |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | planned | yes | grading; polynomial form over a local R |
| 6.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 | planned | yes | stable colons; normal-chart criterion |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | planned | yes | localisation; factorial principality |
| 9.2, 10.2, 10.3, 10.4, 10.5 | StableReduction §2.9 | planned | yes | H-projectivity, graph argument |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | integral closure of an ideal |
| 2.1, 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, line 171 | yes | localisation of integral closure |
| unit §4.26 | SchemeAndStackFoundations §4.17 | main, line 8487 | yes | strict normal crossings divisors |
| unit §0.5 | LocalUniformization §0.1 | main, line 134 | yes | domination, centres |
| unit §2.6 | LocalUniformization §2.1 | main, line 387 | yes | local blow-ups |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main, line 320 | yes | multi-Rees algebras of ideals |
| unit §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | integral dependence on an ideal |
| unit §2.9 | StableReduction §2.5 | main, line 477 | yes | relative Proj, projective morphisms |

The Scope citations AdicCoefficientsAndComparisonsPartII §§0.11 and 0.12 (lines 298 and 318) and LogicAndDefinabilityInNumberTheoryPartII §1.3b (line 475) are present on main.

## Adversarial pass

This round adds and changes no statement. The rows below recompute, on their boundary instances, the units the package will copy, since F01 is about them.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SchemeAndStackFoundations §0.32 | squaring map `k[s] → k[x]`, `s ↦ x²`, at the origin, in every characteristic; `k[x] → k[x]_(x)` | `k[x]` is free over `k[x²]` with basis `1, x`, so the map is flat. `x = f(x²)/g(x²)` would force `x·g(x²) = f(x²)`, odd degrees against even degrees, so `x` is not in the image of the local rings. The localisation map is the identity on local rings. | Flat but not a monomorphism fails the conclusion, as the unit's Check says; flat monomorphism holds. | none |
| LocalUniformization §0.5 (b) | `T = k[x]_(x)` on `ℙ¹`; on the affine line with doubled origin | 1 centre on `ℙ¹`, 2 centres (both origins) on the non-separated line | Separatedness is needed and stated. | none |
| IntegralClosureOfIdealsAndReductionsPartII §6.9 (a) | `k[ε]/(ε²)` with `𝔦 = (ε)`; `k[x]` with `𝔦 = (x)` | `(𝔦^(d+1) : 𝔦) = (0 : ε) = (ε) ≠ 0 = 𝔦^d` for `d ≥ 2`; `(x^(d+m) : x^m) = (x^d)` for every `d, m` | The nonzerodivisor hypothesis is needed and stated. | none |
| IntegralClosureOfIdealsAndReductionsPartII §10.4 (b) | `A = k[x,y]`, `M = A + A·x/y`; `A = k[x,y,z]/(xz − y²)`, same `M` | Factorial case: `(A : M) = yA`, `(A : yA) = y⁻¹A`, product `A`. Cone: `x/y = y/z`, `y·x/y = x`, `z·x/y = y`, so `(A : M) ⊇ (y, z)`, a height-one prime with `(y,z)² = z·(x,y,z)`, not principal. | Factoriality is needed and stated. | none |
| StableReduction §2.9 (a), (b) | `S = ⊔ₙ Spec k`, `X = ⊔ₙ ℙⁿ_k`; Segre map for `ℙ¹ × ℙ¹` | `ℙⁿ ↪ ℙᴺ` needs `N ≥ n`, unbounded, so X is not H-projective, though it is projective by local data; `(1+1)(1+1) − 1 = 3`, so `ℙ¹ × ℙ¹ ↪ ℙ³` | H-projectivity is strictly stronger than projectivity; the Segre exponent is right. | none |

## Checks

**Dependency check** on the README:

    candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 62 roadmaps, 221 edges, 0 problem(s)

There is no UPWARD line and no CYCLE line. The counts differ from the review's (60 roadmaps, 214 edges); the problem count is the same, 0.

**Section check** on the README: 24 UNRESOLVED lines and nothing else. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The lines are identical to the ones the review quotes, ending:

    UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:758: StableReduction §2.9: not in the README
    sections: 24 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Each line is a Needs citation of one of the eight planned ids. The check writes only this README into its clone of main and applies no units. With the units applied it gives 0 errors, and the negative control brings back exactly the removed unit's lines (F01 above). These lines are F01's subject, not separate defects.

**Citations and overlaps.**
- `roadmaps resolve` lists 4 citations found nowhere: SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6, and StableReduction §2.9. All four are planned ids of F01.
- `roadmaps overlaps` lists one item, SchemeAndStackFoundations §0.32 under "only an open revision defines". That is C01: a number collision, not a dependency, so it is a false positive as a supply edge.
- No open pull request changes this roadmap, and none drops an id it cites.

**Ownership.** No construction was added, so ownership against open work is as in round 4 and as the review records it.

**No Lean.** This is a design, with no `Suggested.lean`, so no elaboration or `#check` file was run.

## For the maintainer

- **Decision needed (the third review in a row on this point).** The design rule for planned supplier statements and the design review's gap rule contradict each other:
  - the design rule makes a planned addition a `gap:` entry that the package stage writes out;
  - the design review raises every such entry as a blocking P2.
  - The design repair lane can neither write `additions/` nor mark the finding not actionable, so every round ends "disputed" and the board never parks it. The review says the same thing ("the maintainer must resolve that staging conflict").
  - Either allow `additions.json` and `additions/` in design repair rounds, or tell design reviews that a fully written unit in `gaps[].detail` is the design-stage form. Under the second option this design is ready for the package stage.
- **For the package stage.** The eight units copy unchanged from `gaps[].detail` (after "Unit, as the package writes it into the supplier:") into `additions/<slug>.md`, with the records in the F01 table. No supplier's `Suggested.lean` needs a declaration.
- **§0.32 collision.** See C01. Do not name the SchemeAndStackFoundations revision in a merge-order paragraph.
- **Names changed:** none. No section of this roadmap changed id or subject.
- The review text contained no instruction addressed to this lane beyond its findings, and nothing suspicious.
