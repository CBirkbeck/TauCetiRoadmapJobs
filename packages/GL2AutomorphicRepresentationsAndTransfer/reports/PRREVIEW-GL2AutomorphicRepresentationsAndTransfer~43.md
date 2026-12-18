# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `07d4593`: the folder is identical at both heads, and this round read the pull request's title and description against it. The description's paragraph on this roadmap, its row of new units and its file counts agree with the head. No finding; one small correction (a sentence of the description's first bullet lists the changes to suppliers without this roadmap's corrections, which a later paragraph states) and two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The first bullet's list of "the other changes to suppliers" leaves out this roadmap's corrections

The description's first bullet says "The other changes to suppliers are entries added to their own lists, reference-list entries for sources the new units cite, …" and goes on to name the roadmaps in which sentences with a wrong owner, section or declaration name are corrected ("Here and in EndoscopicTransferAndUnitaryTraceComparison and SmoothRepresentationsOfLocalGroups §SR.6.1"). This roadmap is one of the 27 suppliers and has changes of that kind which the list does not cover: against `main` the head changes the Conventions sentence and the Tau Ceti contract on `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq` (pin, module, "no assumption on the nebentypus"), replaces the name `exists_hilbertSymbol_eq_neg_one_iff_pair`, which no pinned library declares, in R17.1.5 and the GlobalQuadraticForms contract, and cites AnalyticNumberTheoryPartI §2.3a in place of AutomorphicLFunctionsAndLocalFactors AL.1.6.2 in Scope and ownership and the supplier contracts. A reader who stops at the first bullet takes the old text of this roadmap to be untouched apart from list entries.

The later paragraph "In GL2AutomorphicRepresentationsAndTransfer, besides the seven new units …" states all of these correctly, so nothing is hidden. Adding this roadmap to the bullet's sentence, for example "Here, in GL2AutomorphicRepresentationsAndTransfer (below) and in EndoscopicTransferAndUnitaryTraceComparison …", would make the bullet agree with it.

## N01 — The *Needs:* line of R16.6.4 repeats an id

"AlgebraicModularFormsAndSerreWeights §6.2 (§6.2, classical eigenforms of weight at least two)" (line 1078) gives the id twice; "§6.2 (classical eigenforms of weight at least two)" says the same.

## N02 — R17.1.5 names two places in GlobalQuadraticForms for one input

The *Needs:* line of R17.1.5 (line 1370) cites GlobalQuadraticForms §4.1, item 3, while the proof route above it (line 1353), the layer's Dependencies paragraph (line 1380), the Tau Ceti contract (line 3539) and the roadmap contract (line 3740) say §4.4. Both resolve, since the supplier's section map sends citations of 4.4 for the pair prescription to the same declaration; one form throughout would spare a reader the lookup. Offered, not required.

## Previous findings

The previous report (of `07d4593`) had no finding and no small correction. Its format notes:

- N01 — not repaired: the line is unchanged, "AlgebraicModularFormsAndSerreWeights §6.2 (§6.2, classical eigenforms of weight at least two)" (line 1078); written again above as N01.
- N02 — not repaired: line 1370 says "GlobalQuadraticForms §4.1, item 3", lines 1353, 1380, 3539 and 3740 say §4.4; written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions and Tau Ceti contract on `HeckeRing.GL2.Newform.eq_of_forall_notMem_eigenvalue_eq` (cited by the description) | binders of the pinned theorem | `{f g : Newform N k} {S : Finset ℕ}`; hypothesis: eigenvalues agree at `n` coprime to `N`, `n ∉ S`; conclusion `f = g`; no nebentypus binder | README ("fixed level and weight, no assumption on the nebentypus") and description agree with the pin | none |
| Tau Ceti contract on `exists_pair_hilbertSymbol_eq_ite` (cited by the description) | binders at the pin; ℚ with `S={3}`, `T={∞}` | `S` finite places, `T` real places, `Even (S.card + T.card)`; `(−1,−3)`: −1 at ∞ and at 3, +1 at 2; product 1 | contract's wording matches; `S={3}`, `T=∅` excluded by parity | none |
| R17.4.18 (new unit the description names for RankOneConverse) | `q=3`, `μ=1` and `μ(3)=−1`; `K_q` split, unramified, ramified | split: `(−μ(q))²=1`; unramified: `μ∘N(ϖ)=μ(q²)=1`, so −1; ramified: `μ(N ϖ_K)=μ(q)`, so −1 and +1 | the three clauses and the Check agree | none |
| Description: "106 new units in 27 supplier roadmaps"; "51 README files and fifteen Lean files" | the description's unit table; the changed files against `main` | table rows sum to 106 over 27 roadmaps, 7 of them here; 51 `README.md` and 15 `Suggested.lean` changed, 66 files in all | agree | none |
| Description: new units "at the end of its layer", ids unused | the 7 headings of this folder | R16.2.14–16 follow R16.2.13, R16.3.10–11 follow R16.3.9, R17.3.13 follows R17.3.12, R17.4.18 follows R17.4.17, each before its layer's Examples | agree; 0 headings removed, 13 layers kept | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `07d4593`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership; supplier contracts; *Needs:* of R17.4.13b, R17.4.14, R17.4.16, R17.4.17 | AnalyticNumberTheoryPartI §2.3a | yes, `### 2.3a Hecke continuation and functional equation` | yes: the scalar Hecke completion and functional equation | AutomorphicLFunctionsAndLocalFactors maps its AL.1.6.2 there, as the description says |
| R17.1.5 route; R17.3.10–R17.3.11 *Needs:*; contracts | GlobalQuadraticForms §4.4 (pair prescription) | yes, through that roadmap's section map | yes: resolves to `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite` | declared at the pin in `TauCeti/NumberTheory/QuadraticForm/Global/SignPrescription.lean` |

- Change since `07d4593`: none in the folder (0 lines). Against `main` the folder differs in the README only, 153 insertions and 16 deletions, 7 headings added, none removed; no Lean declaration changed.
- Pull-request text: title and description read in full at this head. Checked against the head, each true: the paragraph on this roadmap (pin `f98bd9c`; the module `…StrongMultiplicityOne.Nebentypus` holding the theorem; the pair prescription named in R17.1.5, the *Needs:* lines of R17.3.10–R17.3.11 and both contracts; §2.3a in Scope and ownership, the contracts and four *Needs:* lines; three formulas set in code spans), the unit row, the sentence that R17.3.13 rests on its source for the torus-fixed vector at ramified places, and the sentences naming R16.2.16, R17.4.18 and R16.2.14–R16.2.15 as cited by other roadmaps (each matches an entry of Downstream consumers). The description opens with no generated summary block.
- Library declarations opened: 2, both at the pin `f98bd9c` (`eq_of_forall_notMem_eigenvalue_eq` in `TauCeti/NumberTheory/ModularForms/Newforms/StrongMultiplicityOne/Nebentypus.lean`; `exists_pair_hilbertSymbol_eq_ite`).
- Cross-roadmap citations resolved: the 2 rows above. The one lead of the citation search (AlgebraicModularFormsAndSerreWeights R15.x in R17.6.14, untouched) resolves as in the previous review.
- Source locators checked against the text: 0 in this round; no source line changed.
- Dependency check: `depcheck: 43 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/Suggested.lean` exits 0 with 19 `sorry` warnings and nothing else. Automatic checks: all passed at this head (one note about `import Mathlib`, never a finding).
- Files changed outside the folder since `07d4593` lie in four other roadmap folders of this pull request, each with its own review; none is cited by a passage of this folder that changed.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison and AutomorphicFormsOnReductiveGroups; shared objects as in the previous review: the GL₂ Kirillov model (AL.2.2 owns the construction, R16.2.15 cites it), the standard ε-factors (owner AL.2.1.5, consumed by R17.4.18), rationality fields and exact descent (owner AutomorphicFormsOnReductiveGroups §5.7, cited by R16.4.5 and R17.3.13), the global Weil group (owner this roadmap, R17.5.0, consumed by EndoscopicTransferAndUnitaryTraceComparison). One other open pull request changes this folder and merges cleanly with this one; none drops an id this README cites or adds one of this folder's new ids.

Source independence: changed passages only; no passage of the folder changed, so 0 passages were compared with 0 sources; largest share langlands80, 24 of 202 citations on Source lines; arrangement not compared, since no layer is added, removed or reordered; bh06 and ip23 not read.

Research link: the roadmap builds the local and global GL₂ theory behind Jacquet–Langlands (1970), Langlands (1980) and Rohrlich–Tunnell (1997); the new R17.3.13 states Waldspurger's (1985) rational models, which HodgeClassesForJacquetLanglands uses after Ichino–Prasanna (2023). Rests on the README overview and wal85 §§I.1–I.2, II.1.

Scope: mainstream mathematics — Jacquet–Langlands, Springer LNM 114 (1970), and Rohrlich–Tunnell, Pacific J. Math. 181 no. 3 (1997), both read from the texts' own title pages; Langlands, Annals of Mathematics Studies 96 (1980), and Tunnell, Bull. AMS 5 (1981), as the README gives them. No cited work is the pull request author's.

## Not verifiable

- [bh06] §9.10, (9.10.3), p. 68, and §9.11, p. 69, cited by R16.2.14: no legal open copy of the monograph; untouched by this change.
- [ip23] §3.2, p. 19, cited by R17.3.13, and [prr23] Theorem 1.33, on the Source line of R17.1.5: not read in this round; the citations are unchanged.
- The sampled targets lie outside the changed passages (there are none) and were not read again.
- The description's sentences about the other 50 folders were read only for the unit and file counts; each folder has its own review.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
