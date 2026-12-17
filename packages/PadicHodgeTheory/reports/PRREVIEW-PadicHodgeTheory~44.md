# Review of PadicHodgeTheory (pull request #6704 at 907b156)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `2eed295`. The three changed sentences (in §4.4, in the Dependencies of Layer 4 and in the supplier contract for PhiGammaModulesAndIwasawaCohomology) were checked against that roadmap's §§6.0, 6.1 and 6.4a at this head and against Berger's Théorème III.4.4 and Corollaire III.4.5: §6.4a states the filtered comparison `D_cris(V) ≅ N(V)/πN(V)` that §4.4 uses, at a generality that covers the use, and the filtration and Frobenius were recomputed on `ℚ_p(−h)`. No finding; three small corrections (the bare "§6.1" of the previous review, which this head does not repair, and two on the numbering of Berger's errata, one of them in untouched text) and no format note. Nothing is left for a human beyond the final approval.

## C01 — In §4.4, "those of §6.1" points at this roadmap's own §6.1, not at the supplier's base-change section

Raised in the previous review and not repaired: the folder is unchanged since the head it read. In the paragraph of §4.4 on Wach modules (line 840), "finite coefficient and unramified base changes are those of §6.1" sends a reader to this README's §6.1, the rational Fontaine–Laffaille comparison (line 1075), since a bare section sign names a section of this README everywhere else. The base changes meant are those of PhiGammaModulesAndIwasawaCohomology §6.1, "Unramified base and coefficient change", which the supplier contract (line 1599) names. The sentence stood on `main`, but it cites the supplier's §§6.0 and 6.1, both of which this pull request revises. It would read correctly as "are those of PhiGammaModulesAndIwasawaCohomology §6.1".

## C02 — "BE §2" in the changed sentence of §4.4 is §3 of the errata the References link to

A reader who follows the link of the References (line 1648) to check "BE §2's corrected filtration argument" (line 849, and "BE, §2, p.3" at lines 840 and 851) finds under §2 the entry for *Bloch and Kato's exponential map*. The linked file is now dated December 9, 2026; its contents list puts *Limites de représentations cristallines* as §3, and the entry for Theorem III.4.4 (the missing step `y ∈ Fil^i N(V) + πN(V)`, removed with `γ − χ(γ)^j`) stands there, still on printed p. 3. The README says (line 1635) that it uses the version dated 13 October 2026, so the number was right for that version, but the link no longer shows it. A locator that survives further insertions would be the entry itself: "BE, the entry on Theorem III.4.4 under *Limites de représentations cristallines*, p. 3"; or else "§3" with the date at line 1635 brought to 9 December 2026.

## C03 — Untouched text: `TauCetiRoadmap/PadicHodgeTheory/README.md`, §4.3 (line 806) and §5.3 (line 948): "BE, §4, p. 4" is §5 of the linked errata

The same shift moves the two citations of the errata for Berger 2008. In the linked version, §4 is the article on B-pairs (it begins on p. 3), and the entries for Theorem I.3.3 and Theorem III.2.3 of *Équations différentielles p-adiques et (φ,N)-modules filtrés* stand in §5, on printed p. 4. The citations "BE §1" (lines 733, 752, 767, 838, 931) are unaffected: §1 is still the 2002 article, on pp. 1–2. For a separate pull request: "BE, §5, p. 4", or the entries by theorem number and article title.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.4, line 849: `λ_V : D_cris(V) ≃ N(V)/πN(V)`, `Fil^iN(V)={x:φx∈q^iN(V)}`, now cited to the supplier's §6.4a | `V=ℚ_p(−h)`, `h≥0`, `N=B_F^+·π^h e`, `x=fπ^h e` | `φ(x)=φ(f)q^hπ^h e`; `q^k∣φ(f)` iff `π^k∣f`; `Fil^iN=N` (i≤h), `π^(i−h)N` (i>h); image jumps at `h`, as `D_cris=F·t^h e` | agrees | none |
| the same: `Γ` trivial modulo `π`, Frobenius | `V=ℚ_p(−h)` | `γ(π)≡χ(γ)π` mod `π²`, so `γ(π^h e)≡π^h e`; `q≡p` mod `π`: `φ=p^h` on `N/πN`, as on `t^h e` | agrees | none |
| the same, degenerate cases | `h=0`; zero representation | `Fil¹N=πN`, single jump 0, as `D_cris(ℚ_p)`; zero: both sides 0 | agrees with §6.4a's first Check | none |
| §4.4 Check (line 847): `q^iφ*N` would lose the class | `V=ℚ_p(−h)`, `h≥1` | `φ*N=q^hN`; `φ(x)∈q^(i+h)N` iff `π^i∣f`: jump 0, not `h` | wrong variant excluded | none |
| "nonpositive weights" (line 849) against Berger's "positive" | `ℚ_p(−1)` | Berger: positive = Hodge–Tate weights ≤ 0 (`B04` line 232); `ℚ_p(−1)` has `Γ` trivial mod `π` on `πe` and jump 1 on both sides | same convention | none |
| generality of the use | §4.4 against §6.4a and Cor. III.4.5 | §4.4: finite unramified `F`, finite `E`, weights ≤ 0; §6.4a: `F=W(k)[1/p]`, `k` perfect, any crystalline `V`; Cor. III.4.5: every crystalline `V` | the use is a special case | none |
| Layer 4 Dependencies (line 923) | supplier's needs lines | §6.4a needs its §§6.0, 6.4 and PadicPeriodRings; none of §§6.0, 6.1, 6.4a needs this roadmap | one direction of supply | none |
| supplier contract (line 1599) | supplier's §§6.0, 6.1, 6.4a at this head | §6.0: `N_F(V)`, `N_F(T)=N_F(V)∩D(T)`, interval twist; §6.1: `F′/F` finite unramified, coefficient change; §6.4a: filtered reduction | each clause is in the section named | none |
| §4.4, line 840 (affected) | supplier's §6.0, §6.1 | §6.0 still states existence, uniqueness, height, twist; base changes are in the supplier's §6.1, not this README's | holds; wording is C01 | C01 |
| errata locator in line 849 | linked errata, version of 9 December 2026 | *Limites* is §3 (contents line and heading); entry for III.4.4 on printed p. 3; B08 entries in §5, p. 4 | number shifted by one | C02, C03 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file identical to `main`; one `sorry` warning (line 70), no error | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.4 (line 849) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes, added by this pull request | yes: `D_cris(V) ≅ N(V)/πN(V)`, filtration `{x:φ(x)∈q^iN(V)}`, Frobenius retained | was §6.0 on `main` |
| Layer 4 Dependencies (line 923) | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes | yes: Wach modules, reconstruction, base changes | — |
| Layer 4 Dependencies (line 923) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes, as above | new item |
| From PhiGammaModulesAndIwasawaCohomology (line 1599) | its §§6.0–6.1 | yes | yes | — |
| From PhiGammaModulesAndIwasawaCohomology (line 1599) | its §6.4a | yes | yes | new clause |
| §4.4 (line 840, affected) | PhiGammaModulesAndIwasawaCohomology §6.0 | yes | yes | retitled "Wach modules" |
| §4.4 (line 840, affected) | "§6.1", meaning the supplier's §6.1 | yes, in the supplier | yes | C01 |

- Previous review (at 8118a5d): no finding; its one small correction is not repaired and is carried as C01. Neither this folder nor PhiGammaModulesAndIwasawaCohomology changed between that head and this one.
- Source locators checked: 4. Berger 2004, author manuscript: Théorème III.4.4 and Corollaire III.4.5 on printed p. 22 (`B04` lines 764–796), "positive" (`B04` line 232); Berger's errata as linked, dated December 9, 2026: entry for Theorem III.4.4, printed p. 3 (`BE` lines 78–87), entries for B08 Theorems I.3.3 and III.2.3, printed p. 4 (`BE` lines 109–117).
- Seeded sample: of the fifteen targets none is a changed section; §4.4, the one changed section, was checked as above. The fifteen lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: the 7 rows above, at this head. The supplier's Layer 6 runs §6.0, 6.1, 6.2, 6.3, 6.4, 6.4a, 6.4b, 6.5, 6.6.
- Duplication: the filtered Wach reduction is stated only in PhiGammaModulesAndIwasawaCohomology (§6.4a at this head; §6.0 on `main`); this roadmap, AutomorphicGaloisRepresentations and WachLatticesOverTheCyclotomicTower cite it.
- The record: the merge-base README and this head have the same 10 layers; no heading, layer or item is removed or retitled; `Suggested.lean` is unchanged, so the one-tactic probe and the `#check` comparison had nothing new to read.
- Dependency check: `depcheck: 40 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both roadmaps are on `main`, the supplier earlier in the merge order.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: one `sorry` warning, no error. The head merges with `main` without conflict. Of the other open pull requests that change this folder, only #4629 conflicts textually (in this README); the description's shared-folders block states that whichever merges second is rebased onto the first. The description's sentences on this folder ("changes citations in three more", "PadicHodgeTheory now cite §6.4a for the filtered reduction") agree with the head.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the one object the change touches, the filtered reduction `D_cris(V) ≅ N(V)/πN(V)`, is owned by PhiGammaModulesAndIwasawaCohomology (§6.4a) and cited here; nothing else is shared.

Source independence: changed passages only; 3 changed sentences compared with 2 sources (B04 p. 22, BE p. 3), none shared beyond the filtration formula and the letter `λ`, which the mathematics forces; largest share BC (Brinon–Conrad), about 62 of 200 locators by an approximate count by key; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headlines are the de Rham comparison with coefficients (Scholze 2013), the crystalline and semistable comparisons for proper models, and the crystalline criterion for good reduction of abelian varieties; §4.4, which the change touches, uses the filtered reduction of Wach modules (Berger 2004). Rests on the README's Summary and References.

## Not verifiable

- The errata in the version dated 13 October 2026, which the README names: the author's page now serves the version dated December 9, 2026, and only that one was read; that "§2" and "§4" were the numbers of the earlier version was not re-read.

## Source issues

- **Gap** in B04 at Théorème III.4.4, p. 22: the proof concludes that `y` lies in `Fil^iN(V)` when only its class modulo `πN(V)` is known to lie in the filtration; it should add that applying `γ−χ(γ)^j` for `j=1,…,i−1` removes the multiple of `π`; affects the proof; corrected in print at BE, entry for Theorem III.4.4, p. 3.

## For the human reviewers

- none
