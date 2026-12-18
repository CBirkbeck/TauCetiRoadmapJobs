# Review of AbelianSurfacesModularity (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d6ad8f0` (0 lines), so this round read the pull request's title and description against the head and ran the checks again. There is no finding and no small correction: the description's line on the section checker, which the previous review found out of date, now gives the figures the checker prints at this head, and its entry for this roadmap holds sentence by sentence. Two format notes stand from the previous review and do not block. The ten supplier gaps inherited from `main` remain deferred to the pull request that closes them; one fact about the main source's publication status is left for the human reviewers.

## N01 — §7.1 and the supplier contracts cite the layers AG2.0 and AG2.P for facts that §AG2.0.4 and §AG2.P.2 state

Lines 841, 843 (second citation), 854, 1056, 1072 and 1196 cite "AG2.0" or "AG2.P" where the *Needs:* paragraph of §7.1 names §AG2.0.4 and §AG2.P.2. Every one resolves, and the description says that they stay layer citations; writing the section ids there would make the contracts name what the *Needs:* paragraph names.

## N02 — Untouched text: line-number locators in Layers 7–9, the library contracts and the References

Some lines give a line of a text extraction or a line number after a library file (for example "§10.2, pp. 213–214, line 9896" in §7.1, line 837; "(line 95)" after `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`, line 1070; "lines 12056–12072" in the BCGP21 entry of the References, line 1245). A reader of the arXiv version cannot resolve the first kind, and the second drifts with the next commit. Keep the theorem, the printed page, the declaration and the file; drop the line numbers.

## Deferred findings

- D01 — stands

## Previous findings

The previous report, of `d6ad8f0`, had no finding (no R-numbered remark). Its other remarks, at this head:

- C01 (the description's section-checker line) — repaired: the description now reads "reports 10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED and 1800 SLUG lines" and "one new CYCLE line, one new UNRESOLVED line, one new NO-NEEDS line"; the checker prints exactly these at this head.
- N01 (mixed layer and section citations) — not repaired: "AG2.P" at line 841, "AG2.0" at lines 843, 854, 1056, 1072, 1196; N01 above.
- N02 (line-number locators) — not repaired: the lines stand; N02 above.
- The ten inherited "must provide" contracts (lines 1081, 1083, 1085, 1118, 1124, 1152, 1154, 1160, 1174, 1180) — not repaired: deferred (D01); the pull request that closes them is still open.

## Supplier citations of the changed section

No section changed since `d6ad8f0`. The two citations the pull request changes against `main` were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes (line 433 of that README, "AG2.0.4 The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight"; the folder has no change against the merge base) | yes | Gives a_τ+a_τ′=wt(χ) for embeddings restricting to c-conjugate embeddings of the maximal CM or totally real subfield, hence 2a_τ=wt when that subfield is totally real. |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes (line 115, "AG2.P.2 Finite-coefficient periods, descent and geometric comparison") | yes | Finite-coefficient period functors with descent, from which the de Rham property of a direct summand of a restriction follows. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1, weight sentence: K₀ totally real gives 2a_τ=wt(ψ), wt even, via §AG2.0.4 | K totally real quartic, ψ=‖·‖_K²; K=ℚ(2^(1/4)), K₀=ℚ(√2) | ‖·‖²: a_τ=−2 at all four τ, wt=−4, 2·(−2)=−4, even. ℚ(2^(1/4)): c=id on K₀, so τ′=τ and a_τ+a_τ=wt at each τ | true | none |
| §7.1, last Check: quartic CM field, exponents 0 and 1 on each conjugate pair | K quartic CM, K₀=K | a_τ+a_τ̄=0+1=1=wt, odd, a_τ≠wt/2: not parallel, not excluded by the totally real case | true | none |
| Contract for EllipticCurves (line 1238): full rational 2-torsion over 𝔽₃ forces trace 0 | E/𝔽₃ with E[2](𝔽₃) of order 4 | Hasse: \|#E−4\|≤2√3≈3.46, so #E∈{1,…,7}; 4 divides #E gives #E=4; trace 3+1−4=0, so supersingular | true | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `d6ad8f0`.

- Source locators checked against the text: 0 new. The folder is unchanged, so none of the 15 seeded targets (0.1, 0.2, 0.3, 1.2, 1.3, 3.1, 4.1, 4.4, 4.5, 4.6, 4.7, 4.11, 4.12, 7.1, 9.1) falls in a changed passage; they were not checked again.
- Cross-roadmap citations resolved: 2 (the rows above), and the EllipticCurves contract's "Layers 3 and 4" for the Hasse bound (line 1238), which is "3.4 The Hasse bound" (line 949 of that README) in the Layer 3 this pull request divides. The files changed outside the folder since `d6ad8f0` (DiamondsAndVStacksPartII and EllipticCurveModularity) belong to the pull request's other roadmap folders; the citation resolver finds no citation of this README unresolved on `main` or at the open heads.
- Library declarations opened: 0 new; `Suggested.lean` (45 lines) has no declaration.
- Record against the merge base `05dde72`: 10 layers, none removed, retitled or added; headings 0 removed, 0 added; Lean declarations 0 removed, 0 added; 2 insertions and 2 deletions, both in §7.1 (lines 843 and 856).
- Supplier order: `depcheck: 42 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all of this folder's checks pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaborating `Suggested.lean` at this head gives no output and exit code 0; the file has no declaration, `sorry` or `set_option`, so no signature comparison or one-tactic probe applies.
- Pull request text: title and description read against this head. The checker line: `check_sections.py --all` ends "10 CYCLE, 702 UNRESOLVED, 70 HELD, 1420 NO-NEEDS, 10 UNSECTIONED, 1800 SLUG"; `--base 05dde72` ends "new against 05dde72 in 91 changed READMEs: 1 CYCLE, 1 UNRESOLVED, 0 HELD, 1 NO-NEEDS", and its three lines are the ones the description names (EllipticCurveModularity R29.3.2 → R28.6.2 → R29.3.2; DiamondsAndVStacksPartII's citation of AdicSpacesPartIV §R4.10, a heading `main` has at line 1475 of that README and the merge base lacks; IntegralLattices 7A). The last merge of `main` is of 2026-12-16 and the merge base is `05dde72`, as stated. The entry for this roadmap: §7.1's weight sentence (line 843) and *Needs:* paragraph (line 856) cite §AG2.0.4 and §§AG2.0.4, AG2.P.2; AG2.0 stays at lines 843, 854, 1056 and 1072, AG2.P at line 841; the contract at line 1196 names both section titles under the layer ids; the contract for EllipticCurves (line 1238) cites Layer 3 for the Hasse bound; no layer is divided; AutomorphicGaloisRepresentationsPartII has no change against the merge base. The description has no summary block. Every file the pull request changes is a `README.md` or `Suggested.lean` under `TauCetiRoadmap/`.
- Overlaps: #4856 and this pull request conflict only in files outside this folder; #5417 merges cleanly. No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. The ids two pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are cited nowhere in this README.

Downstream use: not repeated; incremental re-review, and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. Since `d6ad8f0` the folder adds no object.

Source independence: changed passages only; 0 passages changed since `d6ad8f0`, so none compared. Largest share of locators BCGP25, as in earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.1 states Boxer–Calegari–Gee–Pilloni (2025), Lemma 10.2.5, the potentially abelian case of their modularity theorems for abelian surfaces over ℚ; Layer 6 states their main theorems, built on their 2021 potential modularity paper. Rests on the README and on BCGP25 §10.2 as an earlier review read it.

Scope: mainstream mathematics — number theory. Headlines: Boxer–Calegari–Gee–Pilloni, arXiv:2502.20645v1 (2025), a preprint, counted with refereed literature stating its notions: the same authors' potential modularity paper (arXiv listing: to appear in Publ. Math. IHÉS, 2021) and Thorne, Math. Z. 285 (2017). No cited author is the pull request's author.

The earlier reports carried no `Scope:` line, so the check was made in full. Field: the modularity of abelian surfaces over ℚ, arithmetic geometry. Published mathematics: BCGP25 carries the headline targets and is not yet published (its arXiv listing, read for this review, gives no journal reference); the notions it uses (weight-two GSp₄ automorphy of abelian surfaces, the ordinary and distinguished conditions, near adequacy) are stated in BCGP21, whose arXiv listing says "to appear in Publ. Math. de l'IHES", and in Thorne (2017, Math. Z., as the README's DOI gives it; no text read). Personal mathematics: the cited manuscripts are by Boxer, Calegari, Gee, Pilloni, Zarhin, Fité–Kedlaya–Rotger–Sutherland, Whitmore, Thorne, Kisin and Faltings–Chai; none is `roed-math`, and the README cites no repository. Importance and fit: the Langlands programme for GSp₄ and the analytic continuation of L-functions of genus-two curves; the lowest rung consumes Tau Ceti's `AbelianVariety` and Hecke characters and roadmaps on `main`.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text; none is cited by a passage this pull request changes.
- The description's counts for the tree of the merge base (9 CYCLE, 702 UNRESOLVED, 70 HELD, 1423 NO-NEEDS, 49 UNSECTIONED, 1800 SLUG) were not recomputed on that tree; the head's totals and the lines new against the merge base were.
- The description as quoted is cut in the entry for KloostermanMomentsAndPotentialAutomorphy; what follows the cut was not read.
- The volume and pages of BCGP21 in Publ. Math. IHÉS were not read from the publisher's page; the arXiv listing's "to appear" is what was verified.

## Source issues

- none

## For the human reviewers

- BCGP25, the source with the largest share of the locators and the carrier of the headline theorems, is cited as arXiv v1 (2025); its arXiv listing gives no journal reference, and the README's References (line 1244) give none.
