# Review of MetricUltraproductsOfNormedRings (pull request #7675 at bab5dad)

**Verdict:** accepted

**Summary.** Accepted: the 50 lines changed since `7fcc237` repair all five small corrections of the previous review, introduce no new problem, and leave every statement true; `Suggested.lean` elaborates with its twelve `sorry` warnings only. The title and description were read against this head and agree with it except for one sentence of the description (C01). There are no findings, one small correction and no format notes. What is left to a human is unchanged: the weight of the unrefereed Lean development that alone carries Layer 4 and §6.5.

## C01 — The description says every roadmap named in the README that is not on main is a consumer; several are neither consumers nor prerequisites

In the description's paragraph on dependencies: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." A reader takes from this that the README names only suppliers and consumers. At this head it also names, in `## Scope and ownership`, three roadmaps that are open pull requests and are neither: ContinuousRankLatticesAndFiltrations §§11.4–11.5 and ContinuousRankLatticesAndFiltrationsPartII §6.2 (README lines 1549–1550, "they are other objects") and RationalTwoTorsionTwoConverse §2.6 (line 1546); and the Summary names DivisorClassesOnSurfacesOverFiniteFields, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as the roadmaps that state the end goals, reached through the consumers. The sentence would be right as: "Roadmaps on main are cited by name; the other roadmaps named in the README are consumers, the roadmaps that state the end goals, or owners of neighbouring objects named in the scope section; none is a prerequisite."

## Previous findings

The previous review, of `7fcc237`, had no finding (R); its five small corrections are accounted for here.

- C01 — repaired: the Summary and the description now name "ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness"; the first two are open roadmap folders, the third is on main.
- C02 — repaired: "reached through planned parts of ResolutionInPositiveCharacteristic, which are to use the metric ultrapowers built here" and "through PressureLawsAndTaggedPacketsPartIII, which uses the reduced products of normed algebras and the compactness of norm profiles"; the consumers' last bullet names its §1.1 and the nine sections.
- C03 — repaired: §1.3 opens "Prove:" and the locator stands in the first bullet, "(for metric ultraproducts, GLG22, §2.1, p. 2)", after the one sentence that section supports.
- C04 — repaired: both docstrings keep the hypothesis and say what it is for: "the equivalence holds without it, since `h1` bounds the norms of the identities" and "the set is compact without it". Both sentences are true (rows below).
- C05 — repaired: the scope bullet adds that the supplier's "near representatives and its completeness for complete factors are, through §3.7 and for the pointed spaces `(E_i, 0)`, the cases of ultrafilters" of §1.3 and §1.4; §5.2 is covered by the sentence on §5.5(a) before it.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| `isUnit_mk_nullIdeal_iff`, new docstring clause: the equivalence holds without `‖1‖ ≤ 1` | `B_n = ℝ` normed by `2|·|` (so `‖1‖ = 2`), `x = 1`, cofinite filter; general route | Left: class of `1` is a unit. Right: `‖x_n⁻¹‖ = 2`, `C = 2`. Route bound `‖b_i‖(‖1‖ − 1 + 2) = 2·3 = 6 ≥ 2`, bounded since `h1` bounds `‖1‖` | true; completeness still needed (`ℝ[t]` Check of §2.6) |
| same docstring: `‖1‖ ≤ 1` "gives the constant `2`" of §2.6(b) | `‖t‖ < 1/2` in a complete ring | `‖(1 − t)⁻¹‖ ≤ ‖1‖ − 1 + 1/(1 − ‖t‖) < ‖1‖ + 1 ≤ 2`, so `‖x_i⁻¹‖ ≤ 2‖b_i‖` | agrees with README §2.6(b) |
| `isCompact_setOf_profile`, new docstring clause: compact without `hk` | `k = ℝ` normed by `2|·|`, `A = ℝ` with `|·|`; word `c • 1` | `‖c • 1‖ = |c| ≤ ‖c‖_k ‖1_A‖ = 2|c|`: values in the compact interval `[0, 2|c|]`; word bounds use `‖1_A‖ ≤ 1` and `IsBoundedSMul` only, never `‖1_k‖`; closedness by a reduced product over `k` as in §4.3 | true |
| §1.3, first bullet with the moved locator | `x = (5, 0, 0, …)`, `y = 0`, cofinite filter; GLG22 §2.1 | Agree for `F`-most `i`, `‖[x] − [y]‖ = limsup 0 = 0`; GLG22 line 69–106 defines the ultraproduct of metric spaces and its normed case, no more | locator now covers exactly what the source states |
| Scope bullet, new sentence on near representatives and completeness | ultrafilter `U`, `(E_i, 0)`; supplier §1.7 bullets "Near representatives" and "Completeness" | Supplier: `d(ξ, ξ′) < ε` gives `x′` with `d(x_i, x′_i) < ε` at every index; complete if `X_i` complete for `U`-most `i`. Here: the same with `d = ‖· − ·‖`, any proper filter | the sentence is true; same statements through §3.7 |
| Summary and consumers: PressureLawsAndTaggedPacketsPartIII §1.1 uses §§1.2, 1.4, 1.5, 2.1–2.3, 2.5, 4.2, 4.3 | its `*Needs:*` line at the head of its pull request | lists §§1.2, 1.4, 1.5, 2.1, 2.2, 2.3, 2.5, 4.2 and 4.3: nine sections on each side | agrees |

The rows for the untouched statements stand as in the previous review, of `7fcc237`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (ultralimit bullet) | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at the head of its open pull request | yes | "Near representatives" and "Completeness" bullets, any ultrafilter |
| Downstream consumers, Summary | PressureLawsAndTaggedPacketsPartIII §1.1 | yes, at the head of its open pull request | yes | a consumer, not a supplier; its needs line names the nine sections |
| Summary | ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness | yes (two open, one on main) | yes | named as stating the end goals; no section cited |

- Changed passages read: 5 in the README (Summary, §1.3, consumers intro and last bullet, scope bullet), 2 docstrings in `Suggested.lean`; no statement, signature, heading or `*Needs:*` line changed.
- Elaboration of `TauCetiRoadmap/MetricUltraproductsOfNormedRings/Suggested.lean` at this head: 12 warnings, all `declaration uses sorry`; no error; no `set_option`.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 107 roadmaps, 490 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with LengthSpacesAndPointedLimitsDictionary read at the head of its open pull request.
- Cross-roadmap citations resolved in the changed passages: 5 names, 2 with sections; all found.
- Source locator re-read: GLG22 §2.1, p. 2 (GLG22 lines 69–106).
- Outside the folder: no file changed; `metadata.toml` has `core = true` with topic `math.FA`; no fingerprint of a unit on main changes.
- Pull request text: the title, the summary block and five paragraphs of prose compared with the head; the names, the tense of the two chains, the nine cited sections, the one open supplier and the three files of the folder agree with it; one sentence does not (C01).
- Filed text: none found.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, PressureLawsAndTaggedPacketsPartIII, ResolutionInPositiveCharacteristicPartV, ContinuousRankLatticesAndFiltrationsPartII, MeasurableCardinalsAndUltrapowers and PadicFunctionalAnalysis as in the previous review; nothing shared. The change adds no object; the ultralimit of LengthSpacesAndPointedLimitsDictionary §1.7 stays that roadmap's, and the scope bullet now names the three statements that coincide with it.

## Filed text

Filed text: none found.

## Not verifiable

- BBHU08: no legally readable copy; its four locators stay unchecked (untouched by this change).
- The description's sentence on AI assistance (the model and the number of review and red-team rounds) is a statement about the process that the files do not show.
- ResolutionInPositiveCharacteristicPartIV, PartVI and PartVII have no text; "planned parts … are to use" was checked only against the absence of any such use at the head of ResolutionInPositiveCharacteristic.

## Source issues

- none

Source independence: changed passages only: 5 passages compared with 1 source (GLG22) and with the README of LengthSpacesAndPointedLimitsDictionary §1.7, none shared; the change adds, removes or reorders no layer, so the arrangement stands as compared before (largest share OAI26lib, 21 of 66 locators; contents independent).

Research link: Banach-space ultraproducts (Heinrich, J. reine angew. Math. 1980), continuous model theory (BBHU08; Farah–Hart–Sherman), ultraproducts of valued fields (Hils–Ludwig, J. Symb. Log. 2026). In the repository, PressureLawsAndTaggedPacketsPartIII §1.1 (open, #8415) cites nine sections here, and the planned parts of ResolutionInPositiveCharacteristic are to use Layers 3, 5 and 6.

Scope: in scope by a maintainers' decision — reduced products and metric ultraproducts are refereed mathematics (HEI80, HL22), but the unit criterion, spherical completeness, the embedding of §6.3, profile compactness and p-basis distortion are carried only by the unrefereed OpenAI `openai/math` development, which Decision 1 admits; the filter-level form of §5.5(a), beyond that development's ultrafilter form, is covered by the maintainer's decision on this pull request.

## For the human reviewers

- Layer 4 and §6.5 have no refereed source: only OAI26lib carries them. The mathematics was recomputed in the previous review and is sound; whether Decision 1 is meant to cover whole layers is a maintainers' judgement.
- §5.5(a) for every countably incomplete proper filter is proved in no cited source; the route in the README was checked step by step in the previous review and is complete.
- Merge order: §3.7 and §5.5 cite LengthSpacesAndPointedLimitsDictionary §1.7, which is not on `main`; this pull request should land after #6314.
- BBHU08 was not read; its four locators are unchecked.
