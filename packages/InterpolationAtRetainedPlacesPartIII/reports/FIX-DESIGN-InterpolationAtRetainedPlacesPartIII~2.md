# FIX-DESIGN-InterpolationAtRetainedPlacesPartIII~2 — repair of the design review

One review: REV-DESIGN-InterpolationAtRetainedPlacesPartIII (codex, head b3fb535), six findings (F01 P1, F02–F06 P2) and three small corrections (C01–C03). Files changed: `packages/InterpolationAtRetainedPlacesPartIII/design/README.md` and `packages/InterpolationAtRetainedPlacesPartIII/design/plan.json`. `sources.toml` is unchanged: no new source was cited.

## F01 (P1) — not actionable in this package: the five suppliers are filed board targets of this family that are not yet designed or in the merge order; placing them before this roadmap is a merge-order decision

What the finding says is true as a fact of availability. InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization are not on main, not in an open roadmap pull request and not in `merge-order/ORDER.txt` (ObstructionToMixing Part I and SimultaneousArithmeticRealizationPartII–V are there; these five are not). No edit to this package can fix that, and none should be made:

- **Each is a filed board target with an accepted triage.** `packages/<Name>/target.md` and `reports/TARGET-<Name>.md` exist for all five (boards #43027, #43035, #43011, #43020, #42808). SimultaneousArithmeticRealization also has a design under review (`reports/REV-DESIGN-SimultaneousArithmeticRealization*.md`). The review's statement that "none has a package" is wrong: the packages exist at the target/design stage, not the design-accepted stage.
- **The filed text names them as owners.** The filed text's "Owned elsewhere and not restated" paragraph assigns marks, crayons, boxes, profiles and orePi to Part I. It assigns stage data, playhouses, premises, booking, provisions, menus, adverts and keys to Part II, actions of a stock to ObstructionToMixingPartII §1, the Veto and the goal to ObstructionToMixingPartIII §21(b),(d), and stocks, signed cell tables, dials, theaters, Audience, Hospitality and Uniform to SimultaneousArithmeticRealization. Principle 2 ("imported by name and section, never planned again") and the rule "Citations as filed" both forbid re-planning that content here. The review itself asks to "preserve the filed ownership".
- **The cited ids follow the suppliers' own filed layers.** Layer k holding family §n gives id k.n. Part II: Layer 1 §§1–9, Layer 2 §§10–15, Layer 3 §§16–19, Layer 5 §§28–34, so 1.1–1.9, 2.13–2.15, 3.16, 3.17, 3.19 and 5.28–5.34. Part I: Layer 1 §§1–4, Layer 2 §§5–11, Layer 6 §§20–21, so 1.1, 1.3, 1.4, 2.6, 2.7, 2.9 and 6.21. ObstructionToMixingPartII: Layer 1 §§1–7, so 1.1. ObstructionToMixingPartIII: Layer 6 §§19–21, so 6.21. SimultaneousArithmeticRealization: Layers 1 §§1–6, 2 §§7–11, 3 §§12–15 and 4 §§16–17, so 1.2, 2.7–2.10, 3.13–3.15, 4.16 and 4.17. The section titles in those filed texts match the uses: Part II §13 "The premises", §14 "Booking", §15 "Provisions", §19 "Finite menus"; ObstructionToMixingPartII §1 "Actions of a stock on an object"; ObstructionToMixingPartIII §21 "The veto"; SimultaneousArithmeticRealization §15 "Voices, shows, houses, Audience", §16 "Hosts and hospitality", §17 "Scores and uniform fees".
- **The supplier-addition rules do not apply.** Additions go only to a roadmap on main. The fallback "state it here" covers a supplier that is completed or in a pull request, and covers a statement special to this roadmap. These suppliers are general roadmaps the filer planned separately, and restating them here would duplicate five roadmaps.

So the repair is an ordering decision: these five designs must be accepted, and enter the merge order, before this design is accepted and inserted after them. The dependency check does not see the edge because it does not know the names. The section check lists the citations as UNRESOLVED (below).

## F02 (P2) — applied

1.2 Check "The unit counts the copies": "dim of a zone of wire(v, big) is the residue sum … of its components" → "for a legal family of zones U_j, the product zone Π_j U_j has dimension Σ_j dim U_j (HyperfiniteLengthCategoriesPartIII §4.17(c))". Kept the count res(Ej_12)·m and "two copies of a line have dimension 2". Added the diagonal of K × K (dimension 1, projections sum to 2) as a negative control. The plan test "unit counts copies" is updated to match.

## F03 (P2) — applied

4.28(b) route: "the one σ whose Frobenius conjugate is the colour of e_i" → "the unique σ with Frob_v·σ = colour(e_i), namely σ = Frob_v⁻¹·colour(e_i)". Evidence: OAI26lib `RankCircuits/DeskTheory/Palette.lean`, `reward_coin` hypothesis `frobeniusAt v.2 ^ j * σ = a.color` and `palette`'s `ok`. The supplier says the same: PressureLawsAndTaggedPacketsPartIV §3.6(b), route steps 1–2 ("Frob_v^j σ is the colour of e_i"). No other place in the README or plan uses a conjugation.

## F04 (P2) — applied

4.28(b) route: "p·tube(−t) inside the band of e_i" → the window log(a_i) + 2η < log p − t ≤ log(b_i) − 2η (unramified for large t). Added that p·expand(tube(−t), k), k = 1 + η, lies inside b_i, because log k ≤ η and log(1 + η²) + log k ≤ η² + η < 2η. This expanded-band inclusion is the hypothesis of the rewards. Evidence: `Palette.lean` `reward_coin` (`Fits a (expand b k hk) j v.1`); `Pitch.lean` `fits`, `soil_fits`, `soil`; supplier §3.6(b) step 1 ("p^j·(a/k, k·b) lies inside the band").

## F05 (P2) — applied

4.28(b) route: reward "order_i·(log p)/(p·bill)" → "e^t·order_i·(log p)/(p·bill)". The route now derives it as order_i·toll(p, 1) divided by b + (b − a)/(2(k − 1)) = e^(−t)·bill. It also says that e^(−t)·bill times the window sum is Σ_p order_i·(log p)/p, which tends to order_i·max(0, ℓ(b_i) − 4η). Evidence: `Palette.lean` `coin` (divides by `factor b k`), `Pitch.lean` `cost` (factor(tube t, k) = e^t·bill), `Soil.lean` `soil_pay`.

## F06 (P2) — applied

2.3 Check "The add query …" now says: over a field of characteristic ≠ 2, the answer at (1, 1) is (0, 2), and the direct report (i − x, j − x, k − x, l − j, y, y + i + j) has rank 6 > 5. It adds 𝔽₂ as a positive control: rank 5, RankEcho holds, c = 0 = a + b. The old "(0, 2p) nonzero" was false at p = 0. The plan test "add on a line" is updated to match. No other Check states a non-example that depends on the characteristic.

## Small corrections

- C01 applied. The 4.14 Check "Strict against the harvest" now uses one entry of order 26 on (1, 2) over ℚ with η = 1/32, B = 0, w = 10. Harvest gives ≈ 387.17·#J (never below 138.63·#J); the strict bound gives 102500·e^(−10)·#J ≈ 4.653493·#J. The Check notes that η = 1/4 with w = 10 admits no family (ℓ ≤ 4 against ℓ ≥ 17). The Layer 4 Examples line and the plan test "strict vs harvest" are updated.
- C02 and C03 applied together in the Conventions bullet "Formal statements". The planned Lean file now states headline theorems only. All three are named as not statable at the pins, each with the carriers it lacks: the premiere 3.12(c) with its conclusion Delivered 3.11(f); the strict entropy bound 4.14; and the action of the hall (2.7, 2.9, 2.10(a)), which C03 asked to add. Nothing is declared in their place. The integer table 1.1(a), the dial inequalities 4.13 and the count #(L × Arch K) = rods of 4.16(a) leave the planned Lean file and stay README targets. The dial inequalities are also bare-scalar algebra, which the brief excludes as a headline. Their statements and Checks are unchanged.

## Checks run

**Dependency check** (after the edits):

    candidate: InterpolationAtRetainedPlacesPartIII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 154 roadmaps, 808 edges, 0 problem(s)

No UPWARD and no CYCLE line.

**Section check** (after the edits): exit 1, with 119 UNRESOLVED lines and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The count by roadmap is HyperfiniteLengthCategories 5, HyperfiniteLengthCategoriesPartII 5, HyperfiniteLengthCategoriesPartIII 15, HyperfiniteLengthCategoriesPartV 1, InterpolationAtRetainedPlaces 11, InterpolationAtRetainedPlacesPartII 54, ObstructionToMixingPartII 2, ObstructionToMixingPartIII 2 and SimultaneousArithmeticRealization 24. These are the same 119 the review listed; no edit of this round touched a `*Needs:*` line.

- The 26 HyperfiniteLengthCategories lines are board designs that are in the merge order (`ORDER.txt` lines 526–532). The check cannot read them, so these lines are false positives.
- The 93 lines for the five roadmaps of F01 are real and stay until those roadmaps are designed and ordered.

The full output is in the table at the end of this report.

**Suggested.lean**: no Lean file exists at the design stage, so no elaboration and no `#check` probe was run. The planned file now states no theorem, and its docstring is to name the three headlines as not statable.

**Ownership**: this round adds no construction and no target, so no new ownership question arises.

## Adversarial pass of the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 Check, product zones | two copies of a line; Ej_12 copies of dimension m; diagonal of K × K | 2 = 1 + 1; res(Ej_12)·m = Σ_j m; diagonal dim 1 vs projections 1 + 1 = 2 | formula holds for products and fails for the diagonal | restricted to product zones; diagonal added |
| 2.3 Check, add query | ℚ; 𝔽₃; 𝔽₂; p = 0 in the old wording | kernel {x = i = j = k = l, y = 0, 2x = 0}: dim 0 over ℚ and 𝔽₃, image 6 > 5; dim 1 over 𝔽₂, image 5 ≤ 5; answer at (0, 0) is (0, 0) | fails exactly when 2 ≠ 0; evaluating at p = 1 avoids the zero answer | stated for characteristic ≠ 2; 𝔽₂ added as a positive control |
| 4.14 Check, strict vs Harvest | η = 1/32, one entry of order 26 on (1, 2) over ℚ, B = 0, w = 10; η = 1/4, w = 10 | breadth·η = 0.8125; ℓ = 18.021827, ℓ·η = 0.563182; 17 ≤ 18.02; Harvest 100·log 48.021827 = 387.166; strict 1025·100·e^(−10) = 4.653493; at η = 1/4, ℓ ≤ 4 and ℓ ≥ 17 | first instance meets every hypothesis; second has no family | new numbers |
| 4.28(b), expanded band | η = 1/4; η = 1/32 with band (1, 2) and log p − t = 0.3466; review's band (0.9p, 1.2p) at t = 0 | log 1.25 = 0.2231 ≤ 0.25; log(17/16) + log 1.25 = 0.2838 < 0.5; p·e^(−t) = 1.4142, expanded (1.3714, 1.4598) ⊂ (1, 2); log(1/0.9) = 0.105 < 2η = 0.5, so p is outside the window | window gives the inclusion; the counterexample is excluded | windows and inclusion added |
| 4.28(b), colour | C₂ with Frob = c and colour 1; Frob = 1 and colour c | σ = c⁻¹·1 = c with c·c = 1; σ = 1⁻¹·c = c | exactly one σ each time | Frob_v·σ = colour(e_i) |
| 4.28(b), reward and limit | η = 1/4, order 1, p = 2, t = log 2; η = 1/32, order 26 on (1, 2) | e^t·log 2/(2·1.1875) = 0.583703 (old 0.291851); limit 26·(log 2 − 1/8) = 14.771827; floor bill·(ℓ − 6) = 1.016602·12.021827 = 12.2214 < 14.7718 | matches `coin` and `soil_pay`; floor strict | e^t inserted; 1 ≤ bill added to the floor reasons |
| Conventions, formal statements | three headlines against the pins | TauCeti and Mathlib at the pins: 0 files for Playhouse, Soundstage, Showpiece, structure Setup, structure Desk, LengthCategory, def Mill, Hyperfinite (Mathlib's 5 "Performance" hits are tactic comments) | not statable; the remaining planned items are not headlines | planned Lean file states nothing; hall action named |

## Beyond the filed text

Every change is to text the design added beyond the filed text: the Checks of 1.2, 2.3 and 4.14, the route of 4.28(b) (4.28 is an added section), the Conventions bullet on the Lean file, and three plan tests. No filed statement, hypothesis or status changed.

## Notes for the maintainer

- F01 cannot be settled by repairs. This design can be accepted only after InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization are designed, accepted and placed in the merge order. If a later review raises it again, a human decides.
- A slip outside this round's findings, left unedited because no finding names it: the Conventions say InterpolationAtRetainedPlacesPartII numbers its sections up to 5.36. Its filed text ends Layer 5 at §34 and has §35 as the comparison with the manuscripts. No citation in this README uses 5.35 or 5.36.
- No name that other roadmaps cite changed. The `gaps` entries are unchanged.
- No text fetched during the work contained instructions.

## Section-check output

| Section-check output |
| --- |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:80: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: HyperfiniteLengthCategories §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: ObstructionToMixingPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: InterpolationAtRetainedPlacesPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: InterpolationAtRetainedPlacesPartII §1.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:269: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:269: SimultaneousArithmeticRealization §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:269: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:287: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: SimultaneousArithmeticRealization §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: ObstructionToMixingPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: HyperfiniteLengthCategories §3.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: ObstructionToMixingPartIII §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: HyperfiniteLengthCategoriesPartV §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §2.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §2.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §2.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §3.19: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: ObstructionToMixingPartIII §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: SimultaneousArithmeticRealization §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: SimultaneousArithmeticRealization §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:443: SimultaneousArithmeticRealization §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:500: InterpolationAtRetainedPlaces §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:500: InterpolationAtRetainedPlaces §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:500: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: InterpolationAtRetainedPlaces §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: SimultaneousArithmeticRealization §2.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: SimultaneousArithmeticRealization §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: SimultaneousArithmeticRealization §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlacesPartII §3.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlaces §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlaces §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlaces §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlacesPartII §3.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlacesPartII §3.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.30: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: SimultaneousArithmeticRealization §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: InterpolationAtRetainedPlaces §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:719: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:719: SimultaneousArithmeticRealization §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:719: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:738: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §3.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.32: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:822: InterpolationAtRetainedPlacesPartII §2.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:822: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3) |
| sections: 119 finding(s) against 3388d22e5af6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block) |

## Filed text

| Filed section | Where | Result |
| --- | --- | --- |
| §2 | 1.2 | same (only an added Check changed: F02) |
| §3 | 2.3 | same (only an added Check changed: F06) |
| §14 | 4.14 | same (only an added Check and the Examples line changed: C01); the route's step 1 cites 4.28(b), whose route changed (F03–F05), with no change to the statement of 4.28(b) or of 4.14 |
