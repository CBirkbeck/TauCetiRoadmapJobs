# Review of KloostermanSheavesAndBesselIsocrystals (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `a0d9a08`. The change replaces the supplier gap for scalar Kloosterman ordinarity with citations of the new KloostermanMomentsAndPotentialAutomorphy §1.7, which the same pull request adds. That section states what the old contract asked for: every prime, every rank `r ≥ 2`, the weight-zero slopes `−(r−1)/2, …, (r−1)/2`, Sperber Theorem (2.35) for `p > r + 2` and Wan 1993 in general. The route of §11.3 for types `A` and `C` matches Xu–Zhu's own proof. There is no finding, one small correction (an ambiguous section pointer in the new contract bullet) and no format note. One fact about the board's gap record is left for the humans.

## C01 — In the new contract bullet, "by §8.1" reads as a section of KloostermanMomentsAndPotentialAutomorphy, but it means this roadmap's §8.1

A reader of the supplier contract would take the parenthetical "(equivalently of its `p`-adic companion, by §8.1)" as part of what the supplier's §1.7 provides, and would look for the companion statement in the supplier. That is in the contract bullet "§1.7 (Frobenius slopes)" under *From TauCetiRoadmap.KloostermanMomentsAndPotentialAutomorphy*, line 2428. But KloostermanMomentsAndPotentialAutomorphy §1.7 speaks only of the `ℓ`-adic sheaf, and that roadmap's §8.1 is "The middle moment polynomial and its weights". The companion identification is this roadmap's §8.1 (Classical scalar realizations), as the route of §11.3 says ("through §8.1 here", line 2139). A fix would be "(and so of its `p`-adic companion, by §8.1 above)", or to move the clause after the statement as a sentence saying that this roadmap carries the slopes over to the companion by its §8.1.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| Contract bullet §1.7, lines 2426–2430, against KloostermanMomentsAndPotentialAutomorphy §1.7 at this head | rank 2, `𝔽₂`, `a = 1` | `R₂(1) = 1`, `det(1 − FT) = 1 + T + 2T²`; weight-zero slopes `−1/2, 1/2` | Supplier Check: same polynomial; `Kl₂` slopes `0, 1`, `Kl₂⁰` slopes `−1/2, 1/2` | Agree; none |
| Same | rank 2, `𝔽₃`, `a = 1, 2` | `R₂(1) = ψ(1) + ψ(2) = −1`, `R₂(2) = 2`; `1 − T + 3T²`, `1 + 2T + 3T²` | Coefficient valuations `0, 0, 1` for both: slopes `0, 1` | Agree; none |
| Same, "no condition relating `p` and `r`" | rank 3, `𝔽₃`, `a = 1` (`p ≤ r + 2`) | Solutions of `xyz = 1`: `(1,1,1)` and 3 permutations of `(1,2,2)`; trace `1 + 3ζ₃²`, a 3-adic unit | Slopes `0, 1, 2` need a unit trace and `v(det) = v(27)/v(3) = 3 = 0 + 1 + 2` | Consistent; none |
| Sperber locator, line 2429 | Spe80 line 537 (Theorem (2.35), printed p. 26); abstract lines 37–39; Proposition (2.1) lines 334, 358 | README: Sperber for `p > r + 2`, slopes `0, …, r − 1` | Rank `n + 1 = r`, `ord γ_i = i − 1`; hypothesis `p ≥ n + 3 = r + 2` (the extraction garbles the symbol) | README range inside Sperber's; none |
| §11.3 route, types `A` and `C` (line 2139) | `SL₃`, `Sp₄` | `⟨ρ∨, Std weights⟩`: `SL₃`: `1, 0, −1`; `Sp₄`, `ρ∨ = (3/2, 1/2)`: `±3/2, ±1/2` | Supplier §1.7 scalar ranks 3 and 4: `−1, 0, 1` and `−3/2, −1/2, 1/2, 3/2` | Agree; none |
| §11.3 route against XZ Theorem 5.4.2(ii)(a), p. 62 (XZ lines 2941–2944) | Source route | README: supplier §1.7, then §8.1 (companion), then §5.1 (Std detects `ν_a`) | XZ: functoriality to `Be†_n`, slopes by Dwork–Sperber–Wan, weight-zero set `{−(n−1)/2, …, (n−1)/2}` | Same route; none |
| §11.3 Check, rank 2 at `p = 2` (unchanged, uses the cited slopes) | `𝔽₂`, `a = 1` | `α + β = −R₂ = −1`, `αβ = 2` | Newton polygon of `1 + T + 2T²`: `v(α) = 0`, `v(β) = 1` | Holds; none |
| `orthogonalSum_ordinary` (headline; Lean unchanged; docstring says types `A`, `C` come from the supplier) | `𝔽₂`, `n = 1`, `a = 1`, `L = F` | `U₁(1) = ψ(0) = 1`, `U₁ − 2 = −1` | `Σ β_i = −1` with `v(β₀) = 0` and `v(β₁), v(β₂) > 0`: a unit, as required | Consistent; none |
| Overview sentence, line 15; scope bullet, lines 2301–2302 | Supplier headings at this head | Supplier provides `Kl` and scalar ordinarity; §§1.1, 1.3, 1.7, 2.1, 2.5–2.6 cited | Supplier headings 1.1 (l. 281), 1.3 (348), 1.7 (516), 2.1 (566), 2.5 (676), 2.6 (715); its consumer list names §11.3 | All exist; none |

- Downstream use: §11.3 for types `A` and `C`, 4 clauses: Newton point `ν_a` → §5.1; `p`-adic companion `Be†_{SL_r,Std}`, `Be†_{Sp_{2n},Std}` of `Kl_r⁰` → §8.1; scalar weight-zero slopes at every prime and rank → KloostermanMomentsAndPotentialAutomorphy §1.7 (at this head); slopes of a representation as the values of its weights on `ν_a` → §5.1 with BunGAndNewtonStrata §1.22.
- Source locators checked against the text: 2 (Spe80 Theorem (2.35), printed p. 26, with Proposition (2.1); XZ Theorem 5.4.2(ii), p. 62). Both agree.
- Cross-roadmap citations resolved: KloostermanMomentsAndPotentialAutomorphy §§1.1, 1.3, 1.7, 2.1, 2.5, 2.6 at this head; §1.7 cites no section of this roadmap. The open revision of that roadmap (Divide the remaining large layers into sections) has Layer 1 ending at §1.6, so no id clashes.
- Merge base against head: no layer, item or heading removed or retitled. The only text removed is the gap contract, replaced by the citation contract. No Lean declaration changed.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. `lake env lean` on `Suggested.lean`: four `sorry` warnings (lines 68, 135, 147, 160), nothing else. The elaborated signature of `orthogonalSum_ordinary` matches the §11.3 trace statement.
- Seeded sample: none of the 15 targets lies in a changed or affected passage. §5.1 and §10.6, used unchanged by the changed route of §11.3, were read; §5.1's statement supports "the faithful standard representation detects the Newton point".
- Pull request text: the description lists KloostermanMomentsAndPotentialAutomorphy §1.7 as a new unit resting on cited sources, says README files only (31, matching the diff) and that every cited roadmap is on `main`; no sentence is contradicted for this folder, and no supplier is added or dropped here.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy (on main, at this head, and at the open head that divides its layers), GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomologyPartII, plus PadicDifferentialEquationsAndRigidCohomology §§RD.6.94–RD.6.97 for the scalar Kloosterman F-isocrystal. The one shared object the change touches, the Frobenius slopes of the scalar Kloosterman sheaf, is owned by KloostermanMomentsAndPotentialAutomorphy §1.7 and cited here. No other roadmap states it: PadicDifferentialEquationsAndRigidCohomology states weights and local monodromy of `Kl_{n+1}`, not slopes, and GlobalShtukasAndFunctionFieldLanglandsPartII defers Newton polygons to this roadmap.

Source independence: changed passages only; 4 passages compared with 2 sources (Spe80 Theorem (2.35) and abstract; XZ Theorem 5.4.2(ii)), none shared beyond standard terms; largest share XZ, about 100 of 190 locators; the change adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 4–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals (Theorems 1.2.4, 5.4.2) and the functoriality conjectured by Heinloth–Ngô–Yun (2013), resting on Frenkel–Gross (2009) and Zhu (2016); the README overview and XZ §1.2.

## Not verifiable

- Wan93 (uncertified, cited by locator only): the "in general" half of the scalar slope theorem for `p ≤ r + 2`, now cited through KloostermanMomentsAndPotentialAutomorphy §1.7, was not read.
- The comparison symbol in Sperber's Proposition (2.1) hypothesis is garbled in the extraction (`p ≥ n + 3` or `p > n + 3`); either reading contains the README's range `p > r + 2`.

Automatic checks set aside as false positives: a run of the checks without the pull request's list of its own folders reports the 30 README files of the other roadmap folders this pull request revises as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- The board record `packages/KloostermanSheavesAndBesselIsocrystals/design/plan.json` still declares `scalar-kloosterman-ordinarity` as a gap, but at this head the README no longer declares it and cites KloostermanMomentsAndPotentialAutomorphy §1.7 instead.
