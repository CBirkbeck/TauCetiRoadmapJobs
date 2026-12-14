# Review of PadicHodgeTheory (pull request #3027 at ff48142)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `0d4c554`. The three changed sentences (§4.4, the Dependencies of Layer 4 and the supplier contract for PhiGammaModulesAndIwasawaCohomology) move the citation of the filtered comparison `D_cris(V) ≅ N(V)/πN(V)` from that roadmap's §6.0 to its §6.4a, where this pull request now states it; §6.4a was read at this head and states what §4.4 uses, with the same filtration and the same source, and §§6.0–6.1 still state what the contract keeps for them. No finding, no small correction and no format note; nothing is left for a human beyond the final approval.

## Previous findings

- none to account for: the previous report on this folder raised no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.4, "the filtered reduction of PhiGammaModulesAndIwasawaCohomology §6.4a", with `Fil^iN(V)={x:φx∈q^iN(V)}` | `V=ℚ_p(−1)`, `N=B_F^+·n`, `n=πe_(−1)`; trivial `V` | `φ(fn)=φ(f)qn`: `Fil¹N=N`, `Fil²N=πN` (`q∣φ(f)` iff `f(0)=0`), so the reduction has its one jump at 1, as `D_cris`; trivial: `Fil¹N=πN`, jump 0 | agrees with §6.4a's two Checks and §4.4's fourth Check | none |
| the same, wrong variant `q^iφ*N` | `V=ℚ_p(−1)` | `φ*N=qN`, so `φ(n)=qn∉q·φ*N=q²N`: the class of `n` leaves `Fil¹` | excluded by the Check in both roadmaps | none |
| Supplier contract, "Sections 6.0–6.1 supply … reconstruction and interval twists, including finite coefficient and unramified base change; §6.4a supplies their filtered reduction" | the supplier's §§6.0, 6.1, 6.4a at this head | §6.0: existence, uniqueness, reconstruction, tensor, dual, interval twist, `N(T)[1/p]=N(V)`; §6.1: finite unramified `F′/F`, finite flat coefficient change; §6.4a: the filtered comparison | each clause is in the section named | none |
| Layer 4 Dependencies, "§§6.0–6.1 for the Wach modules and reconstruction and … §6.4a for their filtered reduction" | the same three sections; the supplier's own needs | §6.4a needs its §§6.0, 6.4 and PadicPeriodRings; no section of the supplier's Layer 6 needs PadicHodgeTheory | one direction of supply | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged against `main`; one `sorry` warning at line 70, no error | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.4 | PhiGammaModulesAndIwasawaCohomology §6.4a | yes (line 2747 at this head; added by this pull request) | yes: `D_cris(V) ≅ N(V)/πN(V)` for `F=W(k)[1/p]`, crystalline `V`, the filtration `{x : φ(x)∈q^iN(V)}`, crystalline Frobenius retained, B04 Thm. III.4.4 and Cor. III.4.5 | was §6.0, which no longer states it |
| Layer 4 Dependencies | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 | yes (lines 2493, 2529) | yes: Wach modules, uniqueness, reconstruction; base and coefficient change | filtered reduction moved out of this item |
| Layer 4 Dependencies | PhiGammaModulesAndIwasawaCohomology §6.4a | yes (line 2747) | yes, as above | new item |
| Layer 4 Dependencies | PhiGammaModulesAndIwasawaCohomology §§1.0, 1.3, 1.6, 3.9 | yes (lines 406, 761, 863, 1764) | yes, as in the earlier reviews | wording unchanged |
| Layer 4 Dependencies | LocalGaloisDeformationRings §0.4; PadicLocalLanglandsForGL2Qp §0.2; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes (lines 1258; 80; 1149, 1198, 1225) | yes, as in the earlier reviews | wording unchanged; none of the three folders is changed by this pull request |
| Layer 4 Dependencies | PadicDifferentialEquationsAndRigidCohomology; ReductiveGroups Layer 1 | yes, on main | as in the earlier reviews | wording unchanged |
| From PhiGammaModulesAndIwasawaCohomology | its §§6.0–6.1 and §6.4a | yes | yes, as above | the one changed sentence |
| From PhiGammaModulesAndIwasawaCohomology | its §§1.0, 1.3, 1.6, 3.9, 5.6a; NoncommutativeAndEquivariantIwasawa §§F.6.1, F.6.3; LocalGaloisDeformationRings §0.4 | yes (5.6a at line 2359; F.6.1 and F.6.3 at lines 3952, 3988) | yes, as in the earlier reviews | wording unchanged |

- Changed passages read: 3 lines of the README (§4.4, line 849; Layer 4 Dependencies, line 923; the supplier contract, line 1599); `Suggested.lean` unchanged. No heading, layer or id of the README at the merge base is removed or retitled; no Lean declaration removed or added.
- Affected untouched text: line 840 cites §6.0 for the Wach modules and §6.1 for the base changes, which both still state them; no other sentence of the README cites the supplier's Layer 6 for the filtered reduction. The supplier's one sentence naming this roadmap (its line 3332, on §§4.1 and 5.1) is a consumer note, not a need.
- Source locators: none added or changed; B04 Thm. III.4.4 and Cor. III.4.5, p.22, stand as on `main`. Read for the statement: the arXiv version of Berger's paper (`B04` line 99–101, Théorème 0.4: the same filtration and the isomorphism of filtered `φ`-modules) and Berger's errata (`BE` line 78–83, the entry for Theorem III.4.4 supplying the missing step of the filtration argument). No target of the seeded sample lies in the changed or affected text.
- Automatic checks: all passed. Dependency check: `depcheck: 24 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70).
- The pull request's text: its sentence on this folder ("PadicHodgeTheory §4.4 … cite §6.4a for the filtered comparison", with §6.0 "retitled \"Wach modules\"") agrees with this head. Every changed path of the pull request lies in a roadmap folder it lists as its own.
- Overlaps: the other open pull request that changes this folder merges with this head without conflict in `TauCetiRoadmap/PadicHodgeTheory/README.md` (its conflicts are in other folders). No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, PadicPeriodRings; the filtered Wach reduction is owned by PhiGammaModulesAndIwasawaCohomology (§6.4a) and cited here; nothing else shared by the change.

Source independence: changed passages only; 3 passages compared with 2 sources (the arXiv version of B04 and BE), none shared: the change replaces a section id and rearranges two supplier sentences, adding no prose from a source. Largest share BC (Brinon–Conrad), 34 of about 160 locators, as in the earlier reviews. Arrangement not compared: the diff adds, removes or reorders no layer.

Research link: The headlines are the de Rham comparison with coefficients (Scholze 2013), the crystalline and semistable comparisons for proper models, and the crystalline criterion for good reduction of abelian varieties; §4.4, which the change touches, uses Berger's Wach-module comparison (Berger 2004). This rests on the README's summary and references.

## Not verifiable

- B04 in its published numbering (Thm. III.4.4, Cor. III.4.5, p.22): the cached text is the 15-page arXiv version, which numbers the result Théorème 0.4; the locator is unchanged from `main` and was checked only through that version and the errata entry for Theorem III.4.4.

## Source issues

- none

## For the human reviewers

- none
