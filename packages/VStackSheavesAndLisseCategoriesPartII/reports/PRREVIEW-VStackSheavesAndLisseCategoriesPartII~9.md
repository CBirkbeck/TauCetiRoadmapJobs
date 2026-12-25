# Review of VStackSheavesAndLisseCategoriesPartII (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 5 changed lines since `84083f4`, with no finding. The change converts the two remaining AdicCoefficientsAndComparisons citations in steps 1 and 2 of the proof sketch of 9.7 to section ids; each new id was opened at this head and states what the step takes from it. There are two small corrections and no format note, none blocking: the four supplier gaps inherited from `main`, and, in text the pull request does not touch, Scholze's Propositions 27.1–27.4 called "Theorems". Nothing is left for a human to decide.

## C01 — Four supplier gaps inherited from `main` remain: two on EnhancedDerivedSheaves for 7.4–7.5 and two on EtaleDualityAndPerverseSheaves for 9.7–9.8

An implementer of 7.4–7.5 and 9.7–9.8 still meets four inputs no roadmap states: `gap:vs-pii-enhanced-operation-map` and `gap:vs-pii-descent` (README lines 490, 500, 514, 523, 694, 2029, 2031), and `gap:vs-pii-scheme-correspondences` and `gap:vs-pii-scheme-local-terms` (lines 1258–1266, 1283–1287, 1298, 2043, 2045). Two of them stand in the *Needs:* lines this pull request rewrites, but it did not introduce them: at the merge base line 1260 carries one gap token and line 1285 two, and the head carries the same tokens. So this does not block. The repair is the usual one: state the first two as new sections at the end of Layer E3 of EnhancedDerivedSheaves and the other two at the end of Layer 6 of EtaleDualityAndPerverseSheaves, and cite them; or state them here if they are special to this roadmap.

## C02 — Untouched text: README, the AdicCoefficientsAndComparisons contract (line 2052), calls Scholze's Propositions 27.1–27.4 "Theorems 27.1–27.4"

A reader who looks up "Scholze, Theorems 27.1–27.4" in *Étale cohomology of diamonds* finds Propositions 27.1–27.4 (Sch17 lines 6777, 6783, 6839, 6844), and AdicCoefficientsAndComparisons §§L3.1–L3.5, which this line cites, call them Propositions too. Write "Propositions 27.1–27.4". The line is not part of this pull request's change and does not block; it belongs in a separate pull request.

## Previous findings

The previous report (at `84083f4`) had no finding (no R item). Its small corrections:

- C01 (inherited gaps) — not repaired, not the pull request's to introduce: the same tokens at the same lines; stands as C01.
- C02 (single-section citations in 9.7) — repaired: line 1248 reads "(AdicCoefficientsAndComparisons §§L1.1, L3.5)", line 1249 "(… §§L3.2, L3.5, L3.1) … (AdicCoefficientsAndComparisons §L3.3)"; the description now says that citations by title which still name a layer resolve to the layer, which covers the contract lines 2051–2052.
- C03 (Propositions called Theorems) — not repaired, in text the pull request does not change; stands as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Step 1 of 9.7 (line 1248): finite limits and representability, cited to AdicCoefficientsAndComparisons §§L1.1, L3.5 | `Spec R ×_{Spec A} Spec B` on affinoid S; graph of x ↦ x+1 on perfected A¹; f = id | §L1.1 points: `Hom(R⊗_A B, 𝒪(S))` = fibre product of Hom sets; fixed locus `Spec 0 = ∅` both sides. §L3.5: f◇ compactifiable, representable in locally spatial diamonds, finite dim.trg, perfections included | both clauses provided | none |
| Step 2 (line 1249): full faithfulness §L3.2, Rf_! §L3.5, monoidality and f^* §L3.1 | X = Spec 𝔽̄_p; two points → one point | Spec 𝔽̄_p: both categories D(Λ), c^* = id. Two points: Λ ↦ Λ⊕Λ on both sides of `c^*Rf_! → Rf^♢_!c^*` | each id states its clause | none |
| Step 2, "comparisons for RHom and Rf^! are the adjoint transformations", §L3.3 | X = Spec 𝔽̄_p; mate of §L3.1 | RHom comparison = id there; §L3.3 gives `Rc_*RHom(c^*A,B) ≅ RHom(A,Rc_*B)`, the mate of monoidality; the Rf^! mate `Rf^!Rc_* ≅ Rc_*Rf^♢!` is in §L3.5, cited in the same step | transformation only is claimed, as §L3.3 and §L3.5 warn | none |
| Old slug → new id on lines 1248–1249 | the five slugs against the supplier's headings at this head | char-p → L1.1 (line 726); 27-1-27-3 → L3.1 (1394); 27-2 → L3.2 (1419); internal-Hom → L3.3 (1449); 27-4 → L3.5 (1494) | 5 of 5 match | none |
| Step 3 locator, HKW22 §5.3, p. 49 (cited beside the changed lines) | HKW22 lines 2374–2399 | setup at 2374–2395, the map u ↦ u^♢ at 2393–2395, Proposition 5.3.2 at 2396, same printed page | agrees | none |
| Line 2052: "Scholze, Theorems 27.1–27.4" | Sch17 §27 | Proposition 27.1 (6777), 27.2 (6783), 27.3 (6839), 27.4 (6844) | label wrong | C02 |
| Gap tokens | lines carrying `gap:` at the head | 17 lines, the same as at `84083f4`; none on lines 1248–1249 | inherited | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.7 | AdicCoefficientsAndComparisons §L1.1 | yes, at this head | yes: X◇, its points on affinoids, factorisation through perfection | sketch step 1 and *Needs:* |
| 9.7 | AdicCoefficientsAndComparisons §L1.4 | yes | yes: the comparison functor c_X^* | *Needs:* line, unchanged since `84083f4` |
| 9.7 | AdicCoefficientsAndComparisons §L3.1 | yes | yes: monoidality, `(f◇)^*c_X^* ≅ c_Y^*f^*` | step 2 |
| 9.7 | AdicCoefficientsAndComparisons §L3.2 | yes | yes: full faithfulness, no finiteness hypothesis | step 2 |
| 9.7 | AdicCoefficientsAndComparisons §L3.3 | yes | yes: internal Hom against the right adjoint | step 2 |
| 9.7 | AdicCoefficientsAndComparisons §L3.5 | yes | yes: representability of f◇ and `c^*Rf_! ≅ Rf^♢_!c^*`, with its right-adjoint mate | steps 1 and 2 |
| 9.7 | EtaleDualityAndPerverseSheaves §§6.1, 6.2 | yes | finite-ring range only; general Λ is the inherited gap of C01 | unchanged |
| 9.8 | AdicCoefficientsAndComparisons §L3.5; EtaleDualityAndPerverseSheaves §§6.2, 6.3; SchemeAndStackFoundations §§0.24, 0.23a | yes | as in the previous review; general Λ is C01 | unchanged since `84083f4` |

- Source locators checked against the text: 5 (Sch17 Propositions 27.1–27.4; HKW22 §5.3 setup with Proposition 5.3.2).
- Library declarations opened: none; the changed lines name none and `Suggested.lean` declares nothing, so there is no signature to compare and no one-tactic probe.
- Cross-roadmap citations resolved: 6 ids of AdicCoefficientsAndComparisons at this head, as in the table.
- Record: against the merge base the folder changes 8 lines of the README (4 in, 4 out), all citations; no layer, heading or item removed, retitled or added. `metadata.toml` has `core = true` at this head; that line came with the merge of `main` and is correct for a `math.AG` roadmap.
- Dependency check: `depcheck: 125 roadmaps, 603 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line.
- Automatic checks at this head: all passed; the four inherited gaps are C01. Elaboration of `TauCetiRoadmap/VStackSheavesAndLisseCategoriesPartII/Suggested.lean`: no output, no error.
- Pull request's text: the title and description agree with this head for this folder (only citations change; 91 READMEs, 15 `Suggested.lean` files and the classification file against `main`, as counted). The other open pull request that changes this roadmap merges cleanly with this one.
- Filed text: none found.

Seeded targets (6.3, 6.8, 7.2, 7.4, 7.9, 8.1, 8.6, 8.10, 9.1, 9.2, 9.4, 10.2, 10.6, 10.7, 11.13): none lies in the changed passage (steps 1–2 of the proof sketch of 9.7) or in a passage it affects, so none was checked in this re-review. The README flags no locator as unverified.

Overlap check: read DiamondSixOperations, HeckeStacksAndLocalShtukas, VStackSheavesAndLisseCategories (closest on `main` and at the open heads; the third list is empty), and AdicCoefficientsAndComparisons, owner of the comparison c_X^* that 9.7 cites and does not restate; nothing shared.

Source independence: changed passages only; 2 passages compared (steps 1 and 2 of the sketch of 9.7) with 2 sources (HKW22 §5.3, Sch17 §27); longest shared run 5 words ("compatible with f^* and Rf_!"), forced by the mathematics; largest share of locators HKW22, about half; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–11 build the six-functor formalism for fine maps of decent v-stacks of Gulotta–Hansen–Weinstein (2022) and the categorical-trace and Lefschetz–Verdier results that Hansen–Kaletha–Weinstein (2022) use for the Kottwitz conjecture for local shtuka spaces; 9.8 is their Proposition 5.3.2. Rests on the README's summary and on HKW22 §5.3 as read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Hansen–Kaletha–Weinstein, Forum Math. Pi 10 (2022), e13 (read from the article); Lu–Zheng, Forum Math. Sigma 10 (2022), e10 (arXiv journal reference); Gulotta–Hansen–Weinstein is an arXiv preprint (v1 only), beside these; Scholze, to appear in Astérisque.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` for this roadmap's units: the fingerprint report could not be made for this head, so the kinds were not checked and none is guessed here.

## Source issues

- none

## For the human reviewers

- none
