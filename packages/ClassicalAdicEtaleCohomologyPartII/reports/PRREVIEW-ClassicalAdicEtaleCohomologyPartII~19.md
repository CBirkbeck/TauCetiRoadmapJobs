# Review of ClassicalAdicEtaleCohomologyPartII (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** An incremental re-review of the 146 lines changed since `711d69a`, and of the pull request's title and description against this head. The change deletes the text-extraction line numbers from 95 of the README's 145 source locators, on 73 lines, and changes nothing else: every theorem, section and page number stays and no statement is touched. There are no findings. Two small corrections on untouched text are carried over (the eleven supplier gaps inherited from main, and the 50 extraction line numbers that remain) and there is one format note; none blocks. Nothing is left for a human to decide.

## C01 — Untouched text: the supplier contracts still carry eleven supplier gaps inherited from main

The contracts state eleven statements as "What <Supplier> must provide (gap:…)":

- `valuation-formal-proper-mapping`, `finite-formal-quotients` and `polystable-uniformization-zigzag`, for AdicSpacesPartIII (lines 1224–1234);
- `finite-branched-covers` and `proper-generic-smoothness`, for AdicSpacesPartV (lines 1286–1288);
- `valuation-upper-shriek`, `valuation-duality-amplitude` and `valuation-canonical-reflexivity`, for SchemeAndStackFoundations (lines 1304–1308);
- `general-nearby-coherence` and `integral-toric-field-extension`, for PadicHodgeTheory (lines 1332–1334);
- `quasi-excellent-direct-images`, for EtaleCohomologyFoundations (line 1358).

The repair would state each one in its supplier as a new section at the end of the layer the contract names, and cite it by its id; a statement special to this roadmap could be stated here instead. All eleven were already on main, so this does not block and is not asked of this pull request.

## C02 — Untouched text: 50 source locators still end with a line number of a text extraction that no reader can resolve

The layers, the worked examples and the AdicSpacesPartIII contracts are now free of them. The remaining 50 stand on 19 lines: the Scope line 1198; the supplier contracts at lines 1246–1294 (AdicSpacesPartV), 1310, 1320, 1322, 1336 and 1360; and the References entries H, U, PS, Han and FQ (lines 1372–1377). Examples are "Han line 130" at line 1290 and "FQ line 756" at line 1377. A reader holding the arXiv or published text has no such line numbers, and each stands beside a theorem number and a printed page that locate the statement without it, so deleting the "<key> line N" parts loses nothing, exactly as was done in the layers.

## N01 — Untouched text: three library citations carry a line number of the file

"`Mathlib/LinearAlgebra/PerfectPairing/Basic.lean`, line 39", "`Mathlib/RepresentationTheory/Invariants.lean`, line 73" (line 1206) and "lines 151 and 158" of `TauCeti/RepresentationTheory/Unipotent/PowerOrder.lean` (line 1210) drift with the next commit of those files; the declaration name and the file locate each.

## Previous findings

The previous report (at `711d69a`) had no finding R01, R02, …; its two small corrections are accounted for here.

- C01 of the previous report — not repaired (untouched text, inherited from main): "What AdicSpacesPartIII must provide (gap:valuation-formal-proper-mapping)" and ten more; C01 above.
- C02 of the previous report — partly repaired: 95 of the 145 extraction line numbers are gone, for instance §1.1 and §7.5 now end at the page; 50 remain in Scope, the other supplier contracts and the References; C02 above. The repair introduced no new problem: no dangling "; )" or empty parenthesis is left, and line 1150 (§7.7) now reads "H Proposition 2.18" without the line number.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| The 73 changed lines, as a deletion only | word-level comparison of each line at `711d69a` and at this head | 86 removed word groups, each "<key> line N" with its separator; 82 kept groups are the page or theorem token re-closed (for example "pp. 31–33; Z line 1373.)" → "pp. 31–33.)"); 0 other words changed | deletion of line numbers only | none |
| §3.7 derived duality of finite root algebras (locator line changed), Z Theorem 4.3.2 | n=0, any m; n=1, m=0 | n=0: A=𝔽_p[t₀]/(t₀)=𝔽_p=A_m, tr_m=id, pairing 𝔽_p⊗𝔽_p→𝔽_p perfect. n=1, m=0: A_0=A, tr_0=id, A→RHom_A(A,A)=A an isomorphism | consistent with the source at Z line 2834 | none |
| §5.8 integral derived Poincaré duality (locator line changed), Z Theorem 5.5.4 | X=Spa K (d=0); X=ℙ¹ (d=1) | d=0: ℤ_p⊗ℤ_p→ℤ_p, perfect, shift −2d=0. ℙ¹: ranks 1,0,1 in degrees 0,1,2; H⁰×H²(1)→ℤ_p rank 1 on each side; agrees with the worked example at line 1029 | consistent; "target shift −2d" kept in the locator | none |
| Check on reduced-model cofinality (line 288, changed) | K=ℚ_p, L=K(π), π²=p | O_L/p=ℤ_p[t]/(t²−p, p)=𝔽_p[t]/(t²): t≠0, t²=0, nonreduced | Check true | none |
| Layer 5 example on the two-term complex (line 1029, changed) | [ℤ_p →p ℤ_p] in degrees 0,1 | H⁰=ker(p)=0, H¹=ℤ_p/p≠0, torsion | true | none |

The rows for untouched statements stand as in the previous review, of `711d69a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 (proof route, line 64) | AdicSpacesPartIII §§R2.2–R2.8 | yes, headings R2.2–R2.8 on main | as an inherited gap: the proper-mapping statement is the contract of C01 | citation unchanged by the diff |
| Layer 1 Check (line 288) | AdicSpacesPartIII §R2.12 | yes, "R2.12 formal models with reduced special fibre over an algebraically closed field" | yes: algebraically closed fraction field required | unchanged |
| §5.3 (line 890) | ClassicalAdicEtaleCohomology §§9.5, 9.7 | yes, at this head | yes: smooth traces; proper pairings and integral traces | unchanged |
| §5.7 (line 955) | ClassicalAdicEtaleCohomology §9.7 | yes | yes: integral traces | unchanged |
| Layer 5 example (line 1029) | PadicHodgeTheory §2.7 | yes, "2.7 Primitive comparison and integral finiteness" | yes: perfect proper cohomology | unchanged |
| §7.3 route (line 1046) | ClassicalAdicEtaleCohomology §3.2 | yes | yes: overconvergence, strict analytic sheaves | unchanged |
| §7.4 route (line 1064) | ClassicalAdicEtaleCohomology §2.5 | yes | yes: relative and constant-coefficient comparison | unchanged |
| §7.7 (line 1150) | AdicSpacesPartIV §R4.4a | yes, at this head | yes: the big smooth étale site | unchanged; in the contracts since `711d69a` |
| Contract "From TauCetiRoadmap.AdicSpacesPartIII" (lines 1222, 1228) | AdicSpacesPartIII §§R2.2–R2.8, R2.12 | yes | yes | only the locator after the contract changed |

- Change since `711d69a`: 73 lines of the README replaced by themselves without the extraction line numbers; no heading, statement, `*Needs:*` item or Lean declaration changed. Against the merge base the 7 layers keep their ids and subjects; 0 headings removed, 1 added (the AdicSpacesPartIV contract, reviewed last round).
- Source locators checked against the text, for the 15 targets of the seeded sample (all on changed lines): 16 places. AC Theorem 6.13.5 (AC line 7390); Z Lemma 3.2.3 (1373, printed p. 31), Definition 3.6.1 (2168, p. 46), Definition 4.2.1 (2353, p. 49), Corollary 4.2.29 (2774, p. 58), Definition 4.3.1 and Theorem 4.3.2 (2825, 2834, p. 59), Theorem 4.3.16 (3106, p. 64), Lemma 4.4.3 (3227, p. 67), Lemma 4.4.11 (3288, p. 68), Theorem 5.2.4 (3677, p. 76), Theorem 5.4.2 (3805, p. 78), Definition 5.5.3 and Theorem 5.5.4 (3964, 3968, p. 82); BH Theorem 3.5 (BH line 647, p. 15) and Theorem 3.10 (BH line 764, p. 17). Each theorem number and printed page kept in the README is the one found at the deleted line number.
- Cross-roadmap citations resolved: the 9 rows above.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Every file the pull request changes lies in one of its own roadmap folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalAdicEtaleCohomologyPartII/Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 89, and no error. The file is unchanged since main and since `711d69a`; its 8 elaborated signatures are as in the previous review.
- Pull-request text: title and description read against this head. The description's sentence on this folder says that the README "drops the extraction line numbers … that ended 95 of its 145 source locators, on 73 lines of the layers, the worked examples and the AdicSpacesPartIII contracts" and that "the other 50 stand in one Scope line, the other supplier contracts and the References": counted here as 145 before, 50 after, 73 lines, and the places agree. Its claim that 68 of the 73 lines read as in the open revision that divides the large layers was recomputed (68 of 73 identical lines at that head, and the two heads merge without conflict in this folder). The supplier added (AdicSpacesPartIV §R4.4a for §7.7) is stated; no section, headline or declaration is removed or renumbered. The table's seventeen rows match the title's count.
- Overlap check: read ClassicalAdicEtaleCohomology, AInfCohomology, AdicSpacesPartV; nothing shared.

Source independence: changed passages only; the 73 changed lines add no wording (they lose line numbers), so 0 new passages were compared with the 3 sources read (Z, AC, BH), none shared; largest share Z, as in the previous review (65 of the 145 locators that carried line numbers); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–5 are the mod-p and p-adic Poincaré duality for smooth proper rigid spaces of Zavyalov (2021, Z); Layer 7 is the Zariski-constructible proper pushforward and base change of Bhatt–Hansen (2021, BH); §7.7 is the input Heuer's p-adic Simpson correspondence uses (2025, H, Proposition 2.18). Rests on the README summary and its source list.

## Not verifiable

- H (Heuer 2025), Proposition 2.18 at the locator of §7.7: the source is settled as uncertified, so the locator that remains after "H line 802" was deleted was not compared with the text.

## Source issues

- none

## For the human reviewers

- none
