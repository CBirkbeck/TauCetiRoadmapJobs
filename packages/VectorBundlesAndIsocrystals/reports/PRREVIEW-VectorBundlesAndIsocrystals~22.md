# Review of VectorBundlesAndIsocrystals (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `ff00df2`; the folder is identical to the head the previous review accepted, and this round read the pull request's title and description against it. The description's entry for this roadmap agrees with the head in its section counts, its forward needs and the move it names, but leaves three other moves of blocks between sections unstated: one small correction. Two format notes on text the pull request does not touch are carried over. Nothing blocks, and nothing is left for a human beyond the final approval.

## C01 — The description's entry for this roadmap names one moved block, while three more change section in Layers 3 and 6

A reader of the description expects each layer to be cut where its subheadings stood, with *Slope-dependent cohomology vanishing* the only block that changes place; a consumer who cites one of the other three by the section its old position suggests cites the wrong section. Against the merge base: *Independence of the ample line bundle* stood in the block that is now §3.1 (before *Robba topology, coherent modules and group actions*) and is now the last unit of §3.3 (README line 908); *Local purity without global pure models* and *Pure modules in short exact sequences* stood under *Ring/sheaf comparisons and local purity*, now §6.4, and are now in §6.5 (lines 1909 and 1917), together with the sentences on KL Hypothesis 8.6.1 and the Tate-curve example from §6.4's opening paragraph. The statements themselves are unchanged.

A sentence added to the entry would do, for instance: "*Independence of the ample line bundle* moves from the first block of Layer 3 to §3.3, and *Local purity without global pure models* and *Pure modules in short exact sequences*, with the opening remark on KL Hypothesis 8.6.1, from §6.4 to §6.5."

## N01 — Untouched text: `README.md`, Layer 5, *Bounded period targets of BC maps* (line 1648): "the content is that one N serves every `Λ`" undersells the statement

Carried from the previous review; the pull request does not change this passage, so it is for a separate pull request. Uniformity over the elements of a single `W(Λ)` is already the point at `Λ = C`. "one N serves every element of every `W(Λ)`" would say what is meant.

## N02 — Untouched text: `README.md`, Layer 5, *Countable inverse systems of BC objects* (line 1632): "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

Carried from the previous review; the pull request does not change this passage, so it is for a separate pull request. §0.0 builds a nonseparated and a Hausdorff left heart; all terms here are Fréchet and `ker δ_Λ` is closed, so the statement holds in both. "in either left heart" would remove the choice.

## Previous findings

The previous report had no finding (R) and no small correction; its two format notes are accounted for here.

- N01 — not repaired: line 1648 still reads "the content is that one N serves every `Λ`". Written again as N01, as untouched text.
- N02 — not repaired: line 1632 still reads "In the left heart of nonarchimedean locally convex `ℚ_p`-spaces". Written again as N02, as untouched text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "0 → 8, 1 → 3, 2 → 4, 3 → 3, 4 → 3, 6 → 7 … §§5.1–5.2" | numbered `###` headings per layer at this head | Layer 0: 8; 1: 3; 2: 4; 3: 3; 4: 3; 5: 2 numbered, 7 unnumbered blocks; 6: 7 | agrees | none |
| Description: "§§2.2, 2.3 and 4.2 need §5.1"; "a section comes after the ones it needs, except where an entry says otherwise" | every own-section id on each *Needs:* line against the id of its section | forward needs of numbered sections: 2.2→5.1 (line 518), 2.3→5.1 (line 558), 4.2→5.1 (line 998); no other | agrees | none |
| Description: *Slope-dependent cohomology vanishing* (FS Proposition II.3.4) moves from Layer 6 into Layer 5; Layer 5 strengthened | position at merge base and at head; the record's entry | base: under *Geometric family filtrations and cohomology* (Layer 6); head: line 1175, Layer 5; record entry `VectorBundlesAndIsocrystals.Layer5` is `strengthened` with that note | agrees | none |
| Description: "Text is moved, not rewritten, except … what the entries below name" | every added or removed line of the folder's diff that is neither a heading nor a *Needs:* line | one reworded sentence (Layer 5, drops "relative cohomology vanishings", which the named move explains); "Layer 3" → "§3.3" in a Check of §6.6; four moved blocks, one named | three moves unnamed | C01 |
| Description: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §5.1 cites "VectorBundlesAndIsocrystals §6.7" | the cited heading at this head | §6.7 *The integral boundary and group torsors* at line 2033; its unit *Integral group torsors and Frobenius* at line 2047 | resolves | none |
| Description: about a hundred layer citations by title remain, most of Layer 0 in RelativeFarguesFontaine; ids `VB−1`, `VB1`–`VB4` no longer cited | counts in the pull request's tree | "VectorBundlesAndIsocrystals Layer 0" occurs 80 times in RelativeFarguesFontaine; no `VB` id left in either IgusaVarieties README | consistent | none |
| `dieudonneManinEqualChar` (the one sorried statement of `Suggested.lean`, cited by Layer 1) | `V = 0`; rank 1 with `Φ = π^s·σ`, `s = 0`, `s = −2` | `V = 0`: no block, slope multiset `∅` both sides; rank 1: one block, slope `s`, `gcd(|s|,1) = 1` also at `s = 0` | consistent; file unchanged | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no section changed since `ff00df2`) | — | — | — | the folder's diff against `ff00df2` is empty; the section check resolves every citation at this head |

- Changed passages: none; `README.md`, `Suggested.lean` and every other file of the folder are identical to `ff00df2`. Against the merge base the folder differs in `README.md` only (138 insertions, 108 deletions).
- Source locators checked against the text: 0 new; no line changed. None of the fifteen sampled sections lies in a changed passage.
- Record: 7 layers at the merge base and at the head, none removed or retitled; every unit the diff removes reappears at the head (the four moved blocks).
- Cross-roadmap citations resolved: the description's citation of §6.7 from FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII; the 80 Layer 0 citations of RelativeFarguesFontaine name a layer the head has.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1180 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged, so the one-tactic probe was not rerun.
- Changes outside the folder: all lie in roadmap folders the pull request lists as its own, or are its fingerprint-change record; `metadata.toml` has `core = true`, correct for a `math.NT` roadmap.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory; nothing shared: the change since the previous review adds no object. One other open pull request changes this roadmap and merges cleanly with this head.

Source independence: changed passages only. 0 passages compared: no line of the folder changed since the previous review. Largest share FS, 43 of 156 linked locators, as before. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018); Layer 5's classical category is that of Colmez–Nizioł. This rests on the README's summary and references and on FS Ch. II.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made for this head (it conflicts with the branch it merges into), so the record's classifications were not checked. Only the agreement of the description with the record's entry for Layer 5 was read.
- The description's counts for the whole pull request (thirty-nine layers, 2469 sections in 86 roadmaps) and its entries for other roadmaps: outside this folder's review.
- Colmez's Lemme 7.10 (reference [10] of Colmez–Nizioł) and the FS, CS and Ked printed pages in untouched text: as in the previous review.

## Source issues

- none

## For the human reviewers

- none
