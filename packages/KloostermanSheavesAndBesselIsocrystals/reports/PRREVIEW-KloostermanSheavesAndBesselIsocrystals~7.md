# Review of KloostermanSheavesAndBesselIsocrystals (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `a0d9a08`. The folder itself is unchanged since the previous review, but the section it now cites, KloostermanMomentsAndPotentialAutomorphy §1.7, was revised in this pull request, so the citations were checked again against that section as it stands at this head: its theorem still states what the contract bullet, the route of §11.3 and the scope bullet say of it (every prime, every rank `r ≥ 2`, weight-zero slopes `−(r−1)/2, …, (r−1)/2`, each once). There is no finding. There are two small corrections, both in the new contract bullet (the ambiguous "by §8.1" of the previous review, not yet repaired, and a source parenthetical that now differs from the supplier's), and no format note. One question concerns a page range in untouched text; one fact about the board's gap record is left for the humans.

## C01 — In the new contract bullet, "by §8.1" reads as a section of KloostermanMomentsAndPotentialAutomorphy, but it means this roadmap's §8.1

Carried over from the previous review; the passage is unchanged. A reader of the supplier contract takes "(equivalently of its `p`-adic companion, by §8.1)" as part of what the supplier's §1.7 provides and looks for the companion there. That is in the bullet "§1.7 (Frobenius slopes)" under *From TauCetiRoadmap.KloostermanMomentsAndPotentialAutomorphy*, line 2428. The supplier's §1.7 speaks only of the `ℓ`-adic sheaves `Kl_r` and `Kl_r⁰`, and its §8.1 is "The middle moment polynomial and its weights". The companion identification is this roadmap's §8.1 (Classical scalar realizations), as the route of §11.3 says ("through §8.1 here", line 2139). A fix would be "(and so of its `p`-adic companion, by §8.1 above)", or a separate sentence after the statement saying that this roadmap carries the slopes to the companion by its own §8.1.

## C02 — The contract bullet's source parenthetical no longer agrees with the section it describes

The bullet for §1.7 (lines 2429–2430) attributes the statement to "Sperber 1980, Theorem (2.35), for `p > r + 2`; Wan 1993, by the boundary decomposition, in general". At this head the supplier's §1.7 gives Sperber's range as `p ≥ r + 2` (Theorem (2.35), p. 26, with Proposition (2.1)) and obtains every prime from two contracts on PadicDifferentialEquationsAndRigidCohomology, the Adolphson–Sperber Hodge bound and Wan's facial and diagonal criteria, applied to the simplex of `x₁ + ⋯ + x_{r−1} + a/(x₁⋯x_{r−1})`. The bullet's range lies inside the supplier's, and Sperber's text reads `p ≥ n + 3` for the sum in `n = r − 1` variables in the proof of Proposition (2.1) (Spe80 line 358), so nothing stated here is false; but a reader comparing the two finds two ranges for one theorem and a route the supplier no longer describes that way. The smallest change is to drop the parenthetical, since a contract on a section needs only the statement, or to write `p ≥ r + 2` and "in general by the supplier's §1.7".

## Questions for the author

- Untouched text, the reference entry **[Wan93]** (line 2675): it gives Ann. of Math. 137 (1993), 247–293, while KloostermanMomentsAndPotentialAutomorphy at this head gives 249–293 for the same article. Which is right? The article is cited by locator only (not openly readable), so the first page could not be read from the text.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| Contract bullet §1.7 (lines 2426–2430) against the supplier's §1.7 theorem at this head | rank 2, `𝔽₂`, `a = 1` | `x + 1/x = 0`, sum `ψ(0) = 1`; `1 + T + 2T²`; weight-zero slopes `−1/2, 1/2` | Supplier Check: same polynomial, slopes `0, 1` for `Kl₂`, `−1/2, 1/2` for `Kl₂⁰` | Agree; none |
| Same | rank 2, `𝔽₃`, `a = 1, 2` | Sums `ψ(2) + ψ(1) = −1` and `2ψ(0) = 2`; `1 − T + 3T²`, `1 + 2T + 3T²` | Coefficient valuations `0, 0, 1`: slopes `0, 1` in both | Agree; none |
| Same, "no condition relating `p` and `r`" | rank 3, `𝔽₃`, `a = 1` | `xyz = 1`: `(1,1,1)` and 3 permutations of `(1,2,2)`; trace `1 + 3ψ(2)`, a 3-adic unit | Slopes `0, 1, 2` need a unit trace; sum of slopes `3 = r(r−1)/2` | Consistent; none |
| Supplier's revised route to §1.7 (the statement cited here must be reachable at every `p`) | `r = 2` (`N = 1`), `r = 3` (`N = 2`) | README needs degree `r` and slopes `0, …, r − 1` | `N = 1`: polytope `[−1, 1]`, `1!·Vol = 2`; `N = 2`: triangle of area `3/2`, `2!·Vol = 3`; facets of determinant `±1`; `h* = 1 + t + ⋯ + t^N` | Degree and slopes agree; none |
| Sperber locator in the bullet, line 2429 | Spe80 lines 37, 334–335, 358, 537 | `p > r + 2`, i.e. `p ≥ n + 4` | `p ≥ n + 3` (line 358, clear; garbled at 37 and 335); eigenvalue orders `i − 1` times `ord q` | README range inside the source's; C02 |
| §11.3 route, types `A` and `C` (line 2139) | `SL₃`, `Sp₄` | `⟨ρ∨, Std weights⟩`: `1, 0, −1`; `±3/2, ±1/2` | Supplier §1.7 at ranks 3 and 4: `−1, 0, 1`; `−3/2, −1/2, 1/2, 3/2` | Agree; none |
| `orthogonalSum_ordinary` (headline; Lean unchanged) | `𝔽₂`, `n = 1`, `a = 1`, `L = F` | `U₁(1) = ψ(0) = 1`, `U₁ − 2 = −1` | `β₀ + β₁ + β₂` with `v = 0, 1, 2`: a unit, as `−1` is | Consistent; none |
| Overview sentence (line 15), scope bullet (lines 2301–2302), Layer 11 Dependencies (line 2203) | Supplier headings at this head | §§1.1, 1.3, 1.7, 2.1, 2.5–2.6 cited | Headings 1.1, 1.3, 1.7, 2.1, 2.5, 2.6 all present; the supplier's consumer list names §11.3 here for §1.7 | All resolve; none |

- Downstream use: §11.3 for types `A` and `C`, 4 clauses: Newton point `ν_a` → §5.1; `p`-adic companions `Be†_{SL_r,Std}`, `Be†_{Sp_{2n},Std}` of `Kl_r⁰` → §8.1; scalar weight-zero slopes at every prime and rank → KloostermanMomentsAndPotentialAutomorphy §1.7 (at this head); slopes of a representation as values of its weights on `ν_a` → §5.1.
- Previous review: no finding to repair; its one small correction is not repaired and is C01 above.
- Source locators checked against the text: 1 (Spe80 Theorem (2.35) with Proposition (2.1) and its proof).
- Cross-roadmap citations resolved: 6 sections of KloostermanMomentsAndPotentialAutomorphy at this head. Its §1.7 route uses contracts on PadicDifferentialEquationsAndRigidCohomology and no section of this roadmap, so there is no cycle through §11.3.
- Merge base against head: no layer, item or heading removed or retitled; the only text removed is the gap contract, replaced by the section contract. No Lean declaration changed.
- Dependency check: `depcheck: 36 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: four `sorry` warnings (lines 68, 135, 147, 160), nothing else.
- Seeded sample: none of the 15 targets lies in a changed or affected passage. Pull request text: its note that §1.7 derives its slopes from the two toric contracts matches the head; no sentence about this folder is contradicted, and no supplier is added or dropped here.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy (on main and at this head), GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomologyPartII; the one shared object the change touches, the Frobenius slopes of the scalar Kloosterman sheaves, is owned by KloostermanMomentsAndPotentialAutomorphy §1.7 and cited here. The two toric contracts are declared by both roadmaps on the same supplier under the same names, with no second owner.

Source independence: changed passages only; 3 passages compared with 1 source (Spe80 abstract, Proposition (2.1), Theorem (2.35)), none shared beyond standard terms; largest share XZ, about 100 of 190 locators; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 4–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals (Theorems 1.2.4, 5.4.2) and the functoriality conjectured by Heinloth–Ngô–Yun (2013), resting on Frenkel–Gross (2009) and Zhu (2016); from the README overview and XZ §1.2.

## Not verifiable

- Wan93 and AS89 (cited by locator only): the inputs behind the every-prime case of the slope theorem, now reached through KloostermanMomentsAndPotentialAutomorphy §1.7 and its two contracts, were not read.
- The comparison symbol in the statement of Sperber's Proposition (2.1) is garbled in the extraction; the proof's own reference to the hypothesis reads `p ≥ n + 3`.

## Source issues

- none

## For the human reviewers

- The board record `packages/KloostermanSheavesAndBesselIsocrystals/design/plan.json` still declares `scalar-kloosterman-ordinarity` as a gap; at this head the README no longer declares it and cites KloostermanMomentsAndPotentialAutomorphy §1.7 instead.
