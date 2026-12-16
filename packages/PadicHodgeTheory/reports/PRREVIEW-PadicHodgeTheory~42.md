# Review of PadicHodgeTheory (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `2eed295`. Three sentences change: one in §4.4, one in the Dependencies of Layer 4 and one in the supplier contract for PhiGammaModulesAndIwasawaCohomology. Each now cites that roadmap's §6.4a, which this pull request adds, for the filtered comparison `D_cris(V) ≅ N(V)/πN(V)`, where `main` cited its §6.0. §6.4a states what §4.4 uses, at a generality that covers it, and Berger's Théorème III.4.4 and Corollaire III.4.5 (p. 22) and the errata entry on that theorem support the statement as written. §§6.0–6.1 still state what the contract keeps for them. No finding, one small correction (a bare section sign in a sentence of §4.4 that cites the revised supplier sections) and no format note; nothing is left for a human beyond the final approval.

## C01 — In §4.4, "those of §6.1" points at this roadmap's own §6.1, not at the supplier's base-change section

In the paragraph of §4.4 on Wach modules (line 840), the sentence "finite coefficient and unramified base changes are those of §6.1" sends a reader to this README's §6.1, the rational Fontaine–Laffaille comparison (line 1075). Everywhere else in this README a bare section sign names one of its own sections. The base changes meant are those of PhiGammaModulesAndIwasawaCohomology §6.1, "Unramified base and coefficient change", which the supplier contract (line 1599) also names. The sentence was already like this on `main`, but it cites the supplier's §§6.0 and 6.1, both of which this pull request revises. It would read correctly as "are those of PhiGammaModulesAndIwasawaCohomology §6.1".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.4, line 849: `λ_V : D_cris(V) ≃ N(V)/πN(V)` with `Fil^iN(V)={x:φx∈q^iN(V)}`, now cited to the supplier's §6.4a | `V=ℚ_p(−h)`, `h≥0`, `N=B_F^+·π^h e`, `x=fπ^h e` | `φ(x)=φ(f)q^hπ^h e`; `q∣φ(f)` iff `f(0)=0`, so `Fil^iN=N` (i≤h), `Fil^(h+k)N=π^kN`; image jump `h` = jump of `D_cris=F·t^h e` | agrees | none |
| the same, Frobenius and the map `λ` | `V=ℚ_p(−h)` | `q≡p` mod `π`: `φ` acts on `N/πN` by `p^h`, as on `t^h e`; `t^h e=(t/π)^h·π^h e`, `t/π≡1` mod `π`, so `λ` hits the generator | agrees | none |
| the same, degenerate cases | trivial `V`; zero representation | trivial: `Fil¹N=πN`, single jump 0, as `D_cris(ℚ_p)`; zero: both sides 0 | agrees with the supplier's first Check | none |
| the same, wrong variant `q^iφ*N` | `V=ℚ_p(−h)`, `h≥1` | `φ*N=q^hN`; `φ(x)∈q^(i+h)N` iff `q^i∣φ(f)`: jump moves to 0, not `h` | excluded by §4.4's fourth Check and the supplier's §6.4a Check | none |
| weight conventions on the cited object | `ℚ_p(1)`, `ℚ_p(−1)` in this README, Berger and the supplier | here `ℚ_p(1)` has weight 1, jump −1; Berger: weight = −jump, "positive" = weights ≤0; supplier: `ℚ_p(1)` weight −1. `ℚ_p(−1)` has jump 1 in all three | "nonpositive weights" here = Berger's and the supplier's "positive" | none |
| generality of the use | §4.4 against §6.4a and Berger | §4.4: finite unramified `F`, finite `E`, nonpositive weights; §6.4a: `F=W(k)[1/p]`, `k` perfect, any crystalline `V` via the twist; Berger Cor. III.4.5: every crystalline `V` | the use is a special case | none |
| Layer 4 Dependencies, line 923 | supplier's own needs | §6.4a needs its §§6.0, 6.4 and PadicPeriodRings; §6.4 needs its §§6.0, 1.2 and PadicPeriodRings; no supplier section needs this roadmap | one direction of supply | none |
| supplier contract, line 1599 | supplier's §§6.0, 6.1, 6.4a at this head | §6.0: existence, uniqueness, reconstruction, tensor, dual, interval twist, `N(T)[1/p]=N(V)`; §6.1: finite unramified `F′/F`, finite flat coefficient change; §6.4a: filtered reduction | each clause is in the section named | none |
| §4.4, line 840 (affected): Wach modules "with their chosen weight interval and twist" | supplier's §6.0 at this head | still states existence, uniqueness, height, interval twist, reconstruction; retitled "Wach modules" | holds; the bare "§6.1" is C01 | C01 |
| §4.4 Check: `φ(πe_(−1))=qπe_(−1)` puts the generating reduction in `Fil¹` | `V=ℚ_p(−1)` | `πe∈Fil¹N`; `Fil²N=πN`, so the reduction jumps at 1, as `Fil¹D_cris=D_cris` | true | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged against `main`; one `sorry` warning (line 70), no error | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.4 (line 849) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes, added by this pull request | yes: `D_cris(V) ≅ N(V)/πN(V)` for `F=W(k)[1/p]`, filtration `{x:φ(x)∈q^iN(V)}`, Frobenius retained; B04 Thm. III.4.4, Cor. III.4.5 | was §6.0 on `main` |
| Layer 4 Dependencies (line 923) | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes | yes: Wach modules, uniqueness, reconstruction, base changes | — |
| Layer 4 Dependencies (line 923) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes, as above | new item |
| From PhiGammaModulesAndIwasawaCohomology (line 1599) | its §§6.0–6.1 | yes | yes | — |
| From PhiGammaModulesAndIwasawaCohomology (line 1599) | its §6.4a | yes | yes | new clause |
| §4.4 (line 840, affected) | PhiGammaModulesAndIwasawaCohomology §6.0 | yes | yes | supplier section retitled |
| §4.4 (line 840, affected) | "§6.1", meaning the supplier's §6.1 | yes, in the supplier | yes | C01 |

- Source locators checked: 3. Berger 2004, author manuscript as linked in the README: Théorème III.4.4 and Corollaire III.4.5 on printed p. 22 (`B04` lines 762–796); the sign convention for "positive" (`B04` line 232); Berger's errata, dated October 13, 2026, §2 on printed p. 3, entry for Théorème III.4.4 (`BE` lines 37, 72–83).
- Seeded sample: of the fifteen targets, only §4.4 lies in changed or affected text, and its changed sentence was checked as above. The other fourteen lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: the 7 rows above, against this head. The supplier's Layer 6 headings run from §6.0 to §6.6, with §6.4a at line 2747.
- Duplication: only PhiGammaModulesAndIwasawaCohomology states the filtered Wach reduction (§6.4a at this head). This roadmap and WachLatticesOverTheCyclotomicTower cite it. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26 compares Wach modules only with Breuil–Kisin and Kisin–Ren modules.
- The record: the merge-base README and this head have the same 10 layers; no heading, layer or item is removed or retitled, and `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 38 roadmaps, 165 edges, 0 problem(s)`, with no UPWARD or CYCLE line. PhiGammaModulesAndIwasawaCohomology comes before this roadmap in the merge order, and both are on `main`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` gives one `sorry` warning and no error. The headline list (de Rham comparison with coefficients, comparison for models, good-reduction criterion, the twisted Tate reduction theorem) and the docstring's not-statable list are unchanged, so the one-tactic probe was not rerun. The downstream-use check does not apply to a review of a change.
- Other open pull requests: #4629 adds §4.7 and a Dependencies sentence directly after line 923, so its head conflicts with this one textually. The description's merge-order block says that whichever of the two merges second is rebased onto the first. #3027 carries the same three sentences.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons. The one object the change touches, the filtered reduction `D_cris(V) ≅ N(V)/πN(V)`, is owned by PhiGammaModulesAndIwasawaCohomology (§6.4a) and cited here; nothing else is shared.

Source independence: changed passages only. The 3 changed sentences were compared with 2 sources (B04 p. 22, BE p. 3). They share only the filtration formula and the letter `λ`, which is forced notation. The largest share of locators is BC (Brinon–Conrad), about 64 of roughly 260 by an approximate count by key. Contents were not compared, because the diff adds, removes or reorders no layer.

Research link: the headlines are the de Rham comparison with coefficients (Scholze 2013), the crystalline and semistable comparisons for proper models, and the crystalline criterion for good reduction of abelian varieties. §4.4, which the change touches, uses Berger's Wach-module filtered reduction (Berger 2004). This rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- **Gap** in B04 at Théorème III.4.4, p. 22: the proof concludes that `y` lies in `Fil^iN(V)` from its image lying in the induced filtration on `N(V)/πN(V)`, which only gives `y ∈ Fil^iN(V)+πN(V)`; it should add that applying `γ−χ(γ)^j` for `j=1,…,i−1` removes the `π`-term; affects the proof; corrected in print at BE §2, p. 3.

## For the human reviewers

- none
