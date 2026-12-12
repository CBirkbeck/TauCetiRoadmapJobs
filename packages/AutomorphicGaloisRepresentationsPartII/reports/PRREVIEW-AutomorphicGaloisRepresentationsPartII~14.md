# Review of AutomorphicGaloisRepresentationsPartII (pull request #3925 at c066d5f)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `c066d5f`, and this round reads the pull request's title and description against that head. Accepted: the description now states the second numbering of these sections in the open revision #4629, and each of its figures that can be recomputed agrees with this head (146 ids and their distribution over the layers, 145 `*Needs:*` paragraphs, the four bare layer needs, the 21 untouched occurrences of the EndoscopicTransferAndUnitaryTraceComparison block, the 47 citing READMEs, and 55 of 138 shared headings numbered differently in #4629). There is no finding and no small correction; two format notes on untouched text are carried, neither blocking. Two facts are left for the humans.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

In `README.md`, lines 1183 ("mantovan’s"), 1284 ("shin"), 1296 ("aG2.1a"), 1699 and 1709 ("hLTT"), 2130 and 3321 ("cH") should read Mantovan’s, Shin, AG2.1a, HLTT and CH. For a separate pull request.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" uses a prefix that roadmap's headings do not carry

Lines 2601, 2671 and 4433. On main the sections are `### 1.7`, `### 1.8` and `### 4.1`–`4.3`; `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` would resolve. Likewise "VectorBundlesAndIsocrystals VB−1" (lines 2468, 2493, 4148 and 4429). For a separate pull request.

## Previous findings

- none: the previous report (of `c066d5f`) had no finding. Its remarks:
- C01 (the description did not say that #4629 numbers the same sections differently) — repaired: the description has the section "A second numbering of these sections", with 55 of 138 headings, the example of §AG2.3.1 and §AG2.3.8, and the consequence for the second to merge. Recomputed below; every figure agrees.
- N01, N02 — not repaired, untouched text: carried above under the same numbers.

<details><summary>What was checked</summary>

- The folder is byte-identical to the head the previous review read; nothing outside it differs from `main`.
- The title and every sentence of the description that can be checked, against this head, against `main` and against the head of #4629: the per-layer counts (P 5, 0 15, 1a 8, 1b 6, 2 5, 3 15, 4 14, 5 19, 6 42, 7 17); 145 `*Needs:*` paragraphs (§AG2.6.6 has none); the bare layer needs in §AG2.6.23, §AG2.6.39, §AG2.6.41 and §AG2.7.15; nine `Name / layer k` forms removed; the corrected need of §AG2.1b.1; the locator of §AG2.6.21; no Lean declaration changed; the second numbering in #4629.
- Automatic checks on this head all pass. The dependency check reports no upward or cyclic supplier. `Suggested.lean` elaborates with `sorry` as its only warning.
- Not verifiable: three sentences of the description (below).

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §AG2.6.21 source line, "Lemma 5.4.12 and the following paragraph, pp.97–98" (3077), cited by the description | AHTW v1 by PDF page | Lemma stated on p.97 (AHTW line 3856, page marker at 3833); proof ends and the paragraph stands on p.98 (lines 3874–3901); Theorem 5.4.13 begins line 3902 | pp.97–98 correct |
| Description: "Of the 138 headings that carry an id at both heads, 55 carry a different one" | headings of this head against the README at the head of #4629 | 146 ids here, 139 there; 138 titles with an id at both; different id: 55 = 1 (AG2.0) + 7 (AG2.3) + 14 (AG2.4) + 16 (AG2.5) + 17 (AG2.6) | agrees |
| Description: #4629's §AG2.3.1 and §AG2.6.21 | the two headings | there `AG2.3.1` = automorphic S-general extension family, here `AG2.3.8`; there one `AG2.6.21` (block comparison and bounded degree shifting), here `AG2.6.21` and `AG2.6.22`; without id there: the five of AG2.2 and Hecke eigensystems (`AG2.0.14` here) | agrees |
| Description: ids per layer; 145 `*Needs:*` paragraphs | count at this head | P 5, 0 15, 1a 8, 1b 6, 2 5, 3 15, 4 14, 5 19, 6 42, 7 17, total 146; 145 paragraphs, §AG2.6.6 without | agrees |
| Description: the Endoscopic block "untouched in all 21 places" | count at base and head, line breaks normalised | 21 and 21 | agrees |
| Description: 47 citing roadmaps, by layer id | READMEs of this head naming the roadmap, outside its folder | 47; citations of a dotted `AG2.k.n` id from another README on main: 0 | agrees |

The rows of the previous review, of `c066d5f`, stand for the untouched statements: the folder has not changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §AG2.1b.1 | SmoothRepresentationsOfLocalGroups §SR.0d.1 | yes, on main: "The Grothendieck property and the derived category" | yes: enough injectives, Ext groups and the derived category of smooth representations over a commutative ring | the one need the description says was corrected by hand; no section changed in this round |

- Source locators checked against the text: 1 (AHTW Lemma 5.4.12 and Theorem 5.4.13, by PDF page).
- Library declarations opened: 0 (`Suggested.lean` unchanged; its 3 elaborated types lose no binder).
- Cross-roadmap citations resolved: 1 in this round (above); the others stand as resolved in the previous review of this head.
- Record: 10 layers at the merge base and at this head, none removed, retitled or added; 146 headings each keep their title behind the new id.
- Automatic checks: all pass. The dependency check with `--movable` prints `depcheck: 35 roadmaps, 185 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/Suggested.lean` gives `sorry` warnings at lines 42 and 89 and nothing else.
- Overlap check: read PotentialAutomorphyInfrastructure, ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII (main), as in the previous review (their scopes were not read again in this round), and this roadmap's README at the head of #4629; nothing shared. The change adds no object; the ids that both this pull request and #4629 add are one remark, now stated in the description: the second to merge renumbers its addition and its citations.

Source independence: changed passages only. No passage of the folder changed since the previous review; 1 passage compared again (the source line of §AG2.6.21) with 1 source (AHTW at Lemma 5.4.12), none shared; largest share ACC+, 28 of 151 source parentheticals, as the previous review counted; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap constructs the Galois representations of regular algebraic cuspidal `GL_n` representations over CM and totally real fields and their local–global compatibility: Harris–Lan–Taylor–Thorne, Chenevier–Harris, Shin, Caraiani, Varma, ACC+ (2023), Hevesi, AHTW (2026). Rests on the README's summary and bibliography and on AHTW §5.2 and Hevesi §4, read in the previous review.

## Not verifiable

- The description's sentence that `gen_umbrella.py --stats` prints the same before and after: the script was not run in this review.
- The description's sentence that reviewers of #3533 asked for finer sections: that pull request was not read.
- The description's account of an independent reader's check of the 381 references: not repeated in this round; the previous review of this head checked each citation against the heading it names.
- The description's count of 381 references in `*Needs:*` and `Dependencies` text: this head has 392 `§AG2.k.n` citations in all, which the previous review split as 381 plus the ids of the narrowed references and of the two other places; the split was not recounted.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8(1), Theorem 5.4.13 (first condition) and Lemma 5.4.18(1), arXiv v1 pp.76, 98, 104: the source says `l` is unramified in `F` and `S` meets the `l`-adic places; it should be that `S` contains no `l`-adic place, as in ACC+ Theorems 2.3.5 and 2.3.7; affects a stated result.

## For the human reviewers

- **Scope.** The comparisons at the coefficient prime in Layer AG2.6 rest on AHTW, arXiv:2607.11763v1 (July 2026), which the README calls an unrefereed preprint (`TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/README.md` line 35 and its bibliography); 16 source parentheticals cite it.
- **Merge order.** #4629 gives 55 of these sections a different `AG2.k.n` id than this head, as the description now says. Which of the two numberings stands is decided by which merges first.
