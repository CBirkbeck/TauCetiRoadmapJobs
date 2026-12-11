# Review of AInfCohomology (pull request #5304 at be66b89)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `1afd819`, and of the pull request's title and description against this head. The two small corrections of the previous review that concerned the added units are repaired correctly: §AI.1.8 now says that the Beilinson conditions of DerivedDeRhamCohomology §1.18 are stated there for a ring, and the needs lines of §AI.1.8 and §AI.3.4 name the enhanced pullback and AdicSpacesPartIII R3.6, both of which exist and state what is used. No finding. Two small corrections and three format notes are carried from the previous review, none blocking, and one question for the author stays open; the title and description agree with this head as far as they concern this folder. Nothing is left for a human to decide.

## C01 — Untouched text: §AI.1.4, *Filtered décalage as Beilinson truncation* (line 943): the filtered derived category of a ringed topos has no supplier

The target is stated for an invertible ideal of a ringed topos, while its source (BMS2, Proposition 5.8) and its suppliers (DerivedDeRhamCohomology §§1.14, 1.18–1.19) are for a ring. §AI.1.8 now says so honestly ("stated there for a ring"), which leaves the topos case resting on §AI.1.4 alone. A unit at the end of DerivedDeRhamCohomology Layer 1 (or of this roadmap's AI.1) stating the Beilinson t-structure on filtered objects of `D(T,O)` by the same two levelwise conditions, cited from §AI.1.4 and §AI.1.8, would close it.

## C02 — Untouched text: the PadicPeriodRings entry of the supplier contracts (line 4360) and §AI.0:period-comparison.1 (line 506) still describe Layer 1 of PadicPeriodRings as finite over `ℚ_p`

Line 4360 reads "§§1.1–1.9, 3.1–3.3: the finite-`ℚ_p` completion, period DVR, Fontaine map" and credits `PadicFieldCompletion` to "Section 2"; line 506 has "(including its finite-`K/ℚ_p` identification)". PadicPeriodRings §1.1 constructs `PadicFieldCompletion` as the completion `C_K` itself. Accurate: "§§1.1–1.9, 3.1–3.3: the completion `C_K`, period DVR, …", with the comparison with Mathlib's carriers credited to §2.1.

## N01 — The reference key `SCH18` is in capitals while the README writes `Sch13` for Scholze's other paper; `Sch18` would match (line 4417 and §AI.3.4).

## N02 — In §AI.3.4 (line 1926) the valuative strict containment is cited as "(SCH18, Lemma 3.5, p. 12)"; the notion is Definition 3.4 on the same page, and Lemma 3.5 only uses it. "Definition 3.4 and Lemma 3.5" would send the reader to the definition.

## N03 — Untouched text: single-section locators are written with "§§", for instance "§§6.3, p.61" in §AI.6.6 (line 3213).

## Questions for the author

- §AI.3.4 defines strict containment valuatively and now cites AdicSpacesPartIII R3.6, which gives complete continuity of restriction from Kiehl's relative compactness `U ⋐_C V` (a closed immersion into a polydisc with `U` inside a smaller polydisc). Which section states that the valuative condition implies `U ⋐_C V` for a rational subset of an affinoid of topologically finite type? I found none in AdicSpacesPartIII, ClassicalAdicEtaleCohomology or PerfectoidSpaces, and a search of all roadmap READMEs for the two notions together returned nothing usable; I could not rule out a statement under other words, so this stays a question.

## Previous findings

The previous report (at `1afd819`) had no finding (no R-numbered remark). Its small corrections and format notes:

- C01 (§AI.1.8 attributed the topos t-structure to §1.18) — repaired: "On filtered objects of `D(O)` the Beilinson t-structure is given by the two conditions of DerivedDeRhamCohomology §1.18 (stated there for a ring), as … (§AI.1.4) uses it."
- C02 (needs lines omitted R3.6 and the enhanced pullback) — repaired: line 1928 adds "AdicSpacesPartIII, R3.6 (relative compactness and completely continuous restriction)"; line 1201 adds "*Enhanced pullback and pushforward of ringed topoi*"; Dependencies (line 1943) and the supplier contract (lines 4260–4261) follow.
- C03 (filtered `D(T,O)` unowned) — not repaired: line 943 unchanged. C01 here.
- C04 (PadicPeriodRings described as finite over `ℚ_p`) — not repaired: lines 506 and 4360 unchanged. C02 here.
- N01 (`SCH18` key) — not repaired. N01 here.
- N02 (Definition 3.4 locator) — not repaired. N02 here.
- N03 ("§§" for one section) — not repaired. N03 here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §AI.1.8 hypotheses sentence (changed) | DerivedDeRhamCohomology §1.18 conditions `gr^i∈D^{≤i}`, `F^i∈D^{≥i}`; exact `g^*` | both conditions levelwise, so meaningful on filtered `D(O)`; exact `g^*` preserves each half | sentence true; §1.18 is for a ring, as it now says | none |
| §AI.1.8 needs line (changed) | EnhancedDerivedSheaves E1 *enhancedPullback*: `Lf^*K = S ⊗ᴸ_{f⁻¹R} f⁻¹K` | flat `g`: `O′` flat over `g⁻¹O`, so `Lg^*=g^*` exact; non-flat `ℤ→𝔽_p`: `Lg^*(ℤ/p)` has `H⁻¹=𝔽_p` | the cited target is the `g^*` of the statement | none |
| §AI.3.4 needs line (changed) against Sch13 Lemma 5.6 proof (sch13 lines 1486–1489) | source step: strict containment gives completely continuous `S^{(j)}→S^{(j+1)}` | R3.6 *restriction-strictly-completely-continuous*: `U ⋐_A V` gives strictly completely continuous restriction | R3.6 states the input the route uses | question (bridge from the valuative condition) |
| §AI.3.4 Check 3 against R3.6's own example | disc `V`, `U={|T|≤|p|}`; `U=V` | README: strict, resp. fails at the Gauss point; R3.6: `U ⋐_K V` with `ε=|ϖ|`, resp. identity of `K⟨T⟩` not completely continuous | the two notions agree on both instances | none |
| §AI.3.4 Check 2 against R3.6 | `n=0`, `U=V=Spa(C,O_C)` | README: only `K⁺=O_C`, strict; R3.6: `V` finite over `C`, so `V ⋐_C V` | agree | none |
| Supplier contract sentence (lines 4260–4261) | R3.6 heading and its *relatively-compact-affinoid* unit | "relative compactness of affinoid subdomains and the completely continuous restriction": both stated in R3.6 | true | none |

The rows for the untouched statements stand as in the previous review, of `1afd819`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AI.1.8 | DerivedDeRhamCohomology §1.18 | yes | the two conditions, for a ring; the text now says so | C01 |
| §AI.1.8 | DerivedDeRhamCohomology §1.19 | yes | yes, for a ring | — |
| §AI.1.8 | EnhancedDerivedSheaves E1 (*Derived sheaf tensor*; *Enhanced pullback and pushforward of ringed topoi*) | yes, both in E1 | yes: tensor and `Lf^*` for a morphism of ringed topoi | — |
| §AI.1.8 | EnhancedDerivedSheaves E4 (*Derived complete sheaves*) | yes | yes | — |
| §AI.3.4 | PerfectoidSpaces P3, P6, P0 | yes | yes | — |
| §AI.3.4 | AdicEtaleGeometry A1 | yes | yes | — |
| §AI.3.4 | ClassicalAdicEtaleCohomology §1.3 | yes | yes | — |
| §AI.3.4 | AdicSpacesPartIII R3.6 | yes | Kiehl's `⋐_A` and strictly completely continuous restriction; not the valuative condition | question |
| Layer AI.3 Dependencies | AdicSpacesPartIII R3.6 | yes | names the new need of §AI.3.4 | — |
| Supplier contracts, AdicSpacesPartIII | R3.6 | yes | yes | — |

- Source locators checked against the text: 1 (Sch13 Lemma 5.6, the step of its proof that uses strict containment).
- Cross-roadmap citations resolved at this head: 10 (table above); AdicSpacesPartIII, EnhancedDerivedSheaves and DerivedDeRhamCohomology were read as this pull request leaves them.
- Library declarations opened: none; no Lean statement changed and neither unit is statable at the pins.
- Record: against the merge base no heading, layer or declaration is removed or retitled; two headings added (§AI.1.8, §AI.3.4).
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; AdicSpacesPartIII is on main and was already a supplier.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Pull request text: the title's 35 equals 32 citations plus 3 stated in consumers; the table of new units sums to 46 units in 17 suppliers; its AInfCohomology row (§AI.1.8 for HabiroCohomologyFoundations §4.26, §AI.3.4 for ScholzeFunctorAndModpCohomologyOfTheLubinTateTower) matches the head, and both consumers cite the sections.
- Outside the folder: nothing outside `TauCetiRoadmap/`; the other 36 folders are the pull request's own. Open pull requests #4628 and #4629 conflict with this pull request in other folders, not in this one.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV (as in the previous review; the change touches no ownership); nothing shared.

Source independence: changed passages only: 4 passages (the hypotheses sentence of §AI.1.8, two needs lines, the supplier-contract sentence) compared with 2 sources (sch13, bms2), none shared; largest share ČK, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) and its semistable case (Česnavičius–Koshikawa, 2017). §AI.3.4 is Scholze's 2013 local finiteness lemma, which his Lubin–Tate paper (2018) reuses; §AI.1.8 serves the q-Hodge filtrations of Habiro cohomology. Rests on the README summary and on sch13 and SCH18.

## Not verifiable

- The end of the description (the last rows of the table of declarations not closed and the notes for review) was cut in the copy read; that part was not checked against the head.
- The description's counts for the other folders (99 requests, 45 not closed, 17 tokens kept) were not recomputed beyond the sums above; they are not about this folder.
- The fourteen other seeded targets lie in untouched text and were not read in this incremental re-review.

## Source issues

- **Gap** in SCH18 at Definition 3.4, p. 12 (arXiv v1): the source says every open bounded valuation subring `K⁺` must admit an extension; it should be those `K⁺` containing the image of `O_C`, with maps over `Spa(C,O_C)`; affects a stated result.
- **Gap** in sch13 at Lemma 5.6(ii), printed p. 31 (arXiv v2): the source says the rational subset is strictly contained, without defining the term; it should be the valuative condition later given as SCH18 Definition 3.4; affects a stated result.

## For the human reviewers

- none
