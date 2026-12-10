# Review of SchemeAndStackFoundations (pull request #4246 at 08eb500)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 33 changed lines since `52ce718`. The new §5.13 (Enriques' ruledness theorem) and the two added reference entries were read in full, with the sections §5.13 cites, its source, and its consumers in this pull request. The mathematics of the statement is correct and agrees with Liedtke, Theorem 4.4, but the unit cannot stand in this roadmap as written: its needs line cites two roadmaps that consume this one (a cycle), two of its four clauses are already stated on `main` in EllipticSurfacesAndUniruledness §§1.3–1.4, and the ruledness implication itself has no stated input. Three findings, three small corrections and one format note; one fact is left for the human reviewers.

## R01 (P2) — §5.13 makes this roadmap consume EtaleCohomologyFoundations and NeronModelsAndSemistableAbelianVarietiesPartII, both of which consume it

The needs line of §5.13 (lines 9261–9264) cites NeronModelsAndSemistableAbelianVarietiesPartII §4.0 and EtaleCohomologyFoundations §F.4.5, §§F.5–F.6, §F.7. Both roadmaps are consumers of this one, and the cited sections rest on this very layer: §4.0's needs line reads "SchemeAndStackFoundations SF.5 §§5.9–5.10, intersections and adjunction"; EtaleCohomologyFoundations F.6 needs "SchemeAndStackFoundations §§5.1–5.5" and F.7 needs "§§0.3, 5.4". So Layer 5 here now needs sections that need Layer 5 here, and the two roadmaps cite each other in both directions. The README says the opposite in three places: `## Downstream consumers` lists both roadmaps as consumers (lines 9289, 9311), the scope text calls EtaleCohomologyFoundations a client "not inputs to" these foundations (lines 9446–9449), and neither `### Dependencies` of Layer 5 nor `## Exact supplier contracts` names either roadmap. An implementer of Layer 5 is sent downstream for a unit of the layer, and no merge order can place the three roadmaps.

The rule is that supply runs one way, so that no two roadmaps each wait for the other's sections before either can be built. The automatic check of the direction of supply reports 30 roadmaps, 155 edges and no problem; it counts the two new edges and does not see that they close a loop with edges already on `main`, so the cycle above was established by reading the needs lines.

The smallest repair moves ownership, since the statement cannot be derived here without the common resolution of §4.0 or the étale formulas. Remove §5.13 and its two reference entries from this README and state the unit in a roadmap on `main` that already sits above all of its inputs. EllipticSurfacesAndUniruledness is that roadmap: its Layer 1 owns plurigenera, ruled surfaces and the birational invariance of `q`, it already cites NeronModelsAndSemistableAbelianVarietiesPartII §4.0 and this roadmap, and neither EtaleCohomologyFoundations nor NeronModelsAndSemistableAbelianVarietiesPartII cites it. LogCalabiYauPairs §5.4 and K3Surfaces §0.2 then cite the unit there.

## R02 (P2) — Two of the four clauses of §5.13 are already stated on `main`, in EllipticSurfacesAndUniruledness §§1.3–1.4

§5.13 asserts "`h¹(S, 𝒪_S) = g(C)`" for a surface birational to `C × ℙ¹`, and "Conversely a surface birational to such a product has vanishing positive plurigenera" (lines 9247–9249). EllipticSurfacesAndUniruledness §1.3 on `main` states, with "ruled over `C`" defined in its Convention 5 as birational over `k` to `ℙ¹ × C`: if `S` is ruled over `C` then `P_n(S) = 0` for every `n ≥ 1`, `h^(1,0)(S) = g(C)` and, with §1.4, `q(S) = g(C)`; §1.2 states the birational invariance of the plurigenera and §1.4 that of `h^i(𝒪)` (`irregularity_eq_of_partialIso`), by the same route through §4.0 that §5.13 sketches. Both Checks of §5.13 are there as well (`ℙ¹ × E` with `q = 1` and `P_n = 0` in §1.3; the blow-up of `ℙ²` in §1.4). That roadmap also says at the end of §2.3 that the implication from vanishing plurigenera is Enriques' theorem and "is not asserted here". So two roadmaps would own the same statements, and the second copy would be proved twice.

What is new in §5.13 is the implication from `P_m = 0` for all `m > 0` to birational ruledness, and `dim H¹_et(S, ℚ_ℓ) = 2g(C)`. State only those two, and cite EllipticSurfacesAndUniruledness §§1.2–1.4 for the converse, for `h¹(𝒪) = g(C)` and for birational invariance. With the move of R01 this is a short unit at the end of that roadmap's Layer 1.

## R03 (P2) — The ruledness implication, the theorem the unit is named for, has no input on its needs line

The route for the main implication is one sentence, "use the characteristic-free surface argument via a moving smooth rational curve" (line 9251), and every item of the needs line is labelled for the invariants only (blow-ups and common resolutions, Künneth, duality and the Euler characteristic, the blow-up formula). Nothing is cited for the implication itself: not this roadmap's own Riemann–Roch, adjunction and Noether formula (§5.10) or canonical sheaf (§2.20), nor whichever sections supply the contraction of exceptional curves and minimal models, the passage from one moving rational curve to a `ℙ¹`-fibration, and the exclusion of surfaces with nef canonical class. Liedtke, Theorem 4.4 (p. 21) states the theorem without proof and sends the reader to Bădescu for the moving curve, so the citation does not replace the inputs. An implementer cannot tell what the proof may assume, and where those inputs live is what decides which roadmap can own the unit.

Give the implication its own route in two or three sentences naming each step, and list on the needs line the section that provides each step (for instance §5.10 here; the contraction theorem that LogCalabiYauPairs takes from EllipticKTheory §6.5; the Castelnuovo–Zariski criterion of NeronModelsAndSemistableAbelianVarietiesPartII §6.1 for the case `q = 0`); a step that no roadmap states is added as a section where it belongs. The proof plan's last step, that plurigenera are unchanged by the blow-ups of a common resolution, is §1.2 of EllipticSurfacesAndUniruledness and is cited rather than re-derived.

## C01 — Bădescu 2001, Theorem 13.2 is cited by no consumer and could not be read

The unit cites "Bădescu 2001, Theorem 13.2" beside Liedtke. LogCalabiYauPairs and K3Surfaces give only Liedtke, Theorem 4.4 (K3Surfaces with p. 21) for this theorem, and no README on `main` cites Bădescu. The book is not openly available, so the locator was checked only through Liedtke's own pointer to it on p. 21, which attributes to that theorem the existence of a moving smooth rational curve, not the whole statement. Either cite Liedtke alone for the statement, or keep Bădescu for the route and say which step Theorem 13.2 supplies. The reference entry "Bădescu 2001: … Springer, Theorem 13.2" also lacks the year after the publisher that its neighbours carry.

## C02 — The description does not say that this roadmap gains two suppliers

The description says "SchemeAndStackFoundations §5.13 states Enriques' ruledness theorem, used for a surface with a nodal anticanonical boundary." It does not say that §5.13 makes SchemeAndStackFoundations cite NeronModelsAndSemistableAbelianVarietiesPartII and EtaleCohomologyFoundations, which it did not cite before. After the repair of R01 the sentence would read, for example, "EllipticSurfacesAndUniruledness §1.6 states Enriques' ruledness theorem and the first Betti number of a ruled surface; LogCalabiYauPairs and K3Surfaces cite it."

## C03 — Eight other open pull requests add a different §5.13 to this README

At their heads, eight open tree-wide pull requests (among them "Order sections whose stated needs formed a cycle", "GRH, the first published goal" and "Cite sections by ids that resolve") each add `### 5.13 Homotopy invariance for vector bundles` at the same place, and their heads conflict with this one in this README. The description states no order. The second to merge renumbers its addition and its citations; with the move of R01 the clash disappears.

## N01 — `## Downstream consumers` does not name the roadmaps that cite §5.13

LogCalabiYauPairs §5.4 and K3Surfaces §0.2 cite §5.13, and the consumer list (lines 9286–9322) names neither for it. Moot if the unit moves.

## Previous findings

The previous review of this folder read another pull request (the addition of §§2.23a–2.23b) and had no finding and no small correction. Its two format notes concern lines of §2.23b and of the consumer list for §2.23a, neither of which is in this head; nothing to repair here.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §5.13, `P_m = 0` for all `m > 0` ⇒ birational to `C × ℙ¹` | `ℙ²`; `E × ℙ¹`; K3; Enriques surface; characteristic `p` | `ℙ²`: `P_m = 0`, birational to `ℙ¹ × ℙ¹`. K3: `P_1 = 1`; Enriques: `P_2 = 1`, hypotheses fail. Liedtke Thm 4.4 (liedtke-surfaces line 755) gives every characteristic | true as stated; source supports it | R01, R03 |
| §5.13, `h¹(S, 𝒪_S) = g(C)` | `g = 0`; `g = 1`; blow-up of a point | Künneth on `C × ℙ¹`: `g·1 + 1·0 = g`. `ℙ²`: `0 = 0`. `E × ℙ¹`: `1 = 1`. Blow-up: `Rπ_*𝒪 = 𝒪`, unchanged | true; already EllipticSurfacesAndUniruledness §§1.3–1.4 | R02 |
| §5.13, `dim H¹_et(S, ℚ_ℓ) = 2g(C)`, `ℓ ≠ char k` | `g = 0, 1`; point blow-up | `b₁(C × ℙ¹) = b₁(C)·1 + 1·0 = 2g`; `χ(C) = 2 − 2g`, `b₀ = b₂ = 1` gives `b₁ = 2g`. Blow-up adds one class in degree 2 only | true; matches `h¹ = b₁/2` of Liedtke Thm 4.4 | R01 |
| §5.13, converse: birational to `C × ℙ¹` ⇒ `P_m = 0`, `m > 0` | fibre `{c} × ℙ¹`; `m = 1, 2` | `ω^{⊗m}` restricts to `𝒪(−2m)`: degree `−2`, `−4`, no sections; fibres cover the product, so `H⁰ = 0` | true; already EllipticSurfacesAndUniruledness §1.3 | R02 |
| Check 1 (`E × ℙ¹`) | — | `P_m = 0`; `q = 1`; `b₁ = 2` | true; separates `q = g` from `q = 0` | none |
| Check 2 (blow-up of `ℙ²`) | — | before and after: `P_m = 0`, `h¹(𝒪) = 0`, `H¹_et = 0` | true; all values zero, so it would also pass for a formula that changed `H¹` by a multiple of zero | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.13 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | on main, `### 4.0 rational-surface blowup prerequisites` | yes: common resolution by point blow-ups; `π_*𝒪 = 𝒪`, `Rⁱπ_*𝒪 = 0`; `K_S′ = π*K_S + E` | §4.0 needs this roadmap's §§5.9–5.10 (R01) |
| §5.13 | EtaleCohomologyFoundations §F.4.5 | on main, `## F.4.5 Rational realization and finite-dimensional cohomology` | yes: lists ordinary and compact Künneth for rational coefficients; the Künneth theorem itself is F.2.6 | consumer of this roadmap (R01) |
| §5.13 | EtaleCohomologyFoundations §§F.5–F.6 | on main | yes: duality (F.5); étale Gauss–Bonnet `deg c_d(T_X) = χ` (F.6) | F.6 needs this roadmap's §§5.1–5.5 (R01) |
| §5.13 | EtaleCohomologyFoundations §F.7 | on main | yes: blow-up decomposition and the cohomology of `ℙ^r` | F.7 needs this roadmap's §§0.3, 5.4 (R01) |

- Source locators checked against the text: 1 of 2 (Liedtke, Theorem 4.4, printed p. 21, liedtke-surfaces line 755–758: both directions, `h¹(𝒪) = b₁/2 = g(C)`); Bădescu 2001, Theorem 13.2 not readable. The seeded sample's 15 targets lie in untouched text that the change does not affect.
- Library declarations opened: none needed; the change adds no Lean declaration, Layer 5 has no section in `Suggested.lean`, and no declaration was required of the unit.
- Cross-roadmap citations resolved: the four of the table, all on main; the citations of §5.13 in LogCalabiYauPairs (§5.4 item 4, the Layer 5 dependencies, the supplier contracts) and K3Surfaces (§0.2 and its supplier table) use only what §5.13 states.
- Record: no layer or item removed, renumbered or retitled against the merge base; §5.13 stands after §5.12 and before `### Examples`; no change outside the pull request's five folders.
- Added list lines: the two reference entries (lines 9956–9958) name only sources §5.13 cites and carry no statement or instruction; no supplier, dependency or consumer line was added (R01, N01).
- Automatic checks: all passed. Dependency check output: `depcheck: 30 roadmaps, 155 edges, 0 problem(s)`; it shows no UPWARD or CYCLE line, and R01 explains why the mutual citation is real nonetheless.
- Elaboration: `lake env lean` of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`; the Lean file is unchanged, so no padding probe and no signature comparison applies.
- The pull request's text against this head, for this folder: one heading added, none removed, no Lean declaration changed; the sentence on §5.13 is true; the two new suppliers are unstated (C02).

Overlap check: read PurityForFlatCohomology, ModularCurves, FunctorOfPoints (main), VirtualFundamentalClassPartII (open), and EllipticSurfacesAndUniruledness, NeronModelsAndSemistableAbelianVarietiesPartII, EtaleCohomologyFoundations for the objects of §5.13; vanishing of plurigenera on ruled surfaces, `q = g(C)` and birational invariance of `P_m`, `q`: owner EllipticSurfacesAndUniruledness §§1.2–1.4 (R02); common resolution: owner NeronModelsAndSemistableAbelianVarietiesPartII §4.0; the ruledness implication has no owner on main or in an open pull request other than this one.

Source independence: changed passages only; 2 passages compared with 1 source (the statement and the route sentence of §5.13 against Liedtke, p. 21), none shared beyond a five-word standard phrase for the moving rational curve; largest share of the added locators: Liedtke, 1 of 2, the other being Bădescu, not readable; contents not compared (no layer added, removed or reordered).

Research link: §5.13 is the Enriques ruledness criterion in every characteristic, as stated in Liedtke (2013), Theorem 4.4, from the Bombieri–Mumford classification; the README's consumers use it for Gross–Hacking–Keel pairs with nodal boundary and for vector fields on K3 surfaces after Rudakov–Šafarevič. Rests on the liedtke-surfaces text and the consumers' READMEs.

## Not verifiable

- Bădescu 2001, *Algebraic Surfaces*, Theorem 13.2: a Springer book with no open copy; checked only through Liedtke's pointer to it on p. 21.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bădescu 2001, Theorem 13.2, the only cited proof of the ruledness implication (`TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 9252), was not read; Liedtke, the source that was read, is a survey and gives no proof.
- This head conflicts in `TauCetiRoadmap/SchemeAndStackFoundations/README.md` with eight open tree-wide pull requests, each of which adds another §5.13; the description states no order.
