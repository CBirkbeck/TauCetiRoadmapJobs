# Review of StableSetsOfPrimes (pull request #7247 at ff1f8a7)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. Since the previous review the folder changed only by a line break in the module docstring of `Suggested.lean`, and the description now states the two points the previous review asked for. The supplier section ArithmeticGaloisDuality §R02.7.2, which §§4.2 and 4.3 cite, gained a hypothesis on `S` in the same pull request; both uses satisfy it. One point stays with the human reviewers ([NSW] could not be read).

## Previous findings

The previous review had no finding (R-numbered); its other remarks:

- C01 — repaired: the description now reads "with proofs from Thm. 5.1(A), (B) and local Brauer groups", which agrees with §4.3 of the README.
- C02 — repaired: the description has a paragraph "Existing text also changes", naming the two openings, the Milne locator of §D7.6a and the record `goals/fingerprint-changes/ArithmeticGaloisDuality-e3e5d73a.toml`.
- N01 — repaired: the docstring line is broken after "`cs(M/K)` (3.8), and"; no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.2, `cd G_{K,S∪V}(p) ≤ cd_p G_{K,S∪V}` by ArithmeticGaloisDuality §R02.7.2 as revised | `k = K` a number field, `S ∪ V ⊇ S_p`; `p = 2`, `K = ℚ` | Cor. 10.4.8 is stated for a number field `k`, so `S ∪ V` is a set of places of a number field, the new hypothesis; `p = 2`, `K` real excluded by §4.2 | the revised supplier covers the use | none |
| §4.3, `Ш²` of `K_{S∪V}/L` against `K'_{S∪V}(p)/L` by §R02.7.2 as revised | `𝓛 = K_S`, `𝓜 = K_{S∪V}` | places of `K_S` above the set `S ∪ V` of places of `K ⊆ K_S`: new hypothesis holds; `𝓜 ⊆ 𝓛_{S∪V}` holds | covered | none |
| module docstring of `Suggested.lean`, the sentence on 3.8 and 4.2 | text before and after the break | same words, one line break added; `cd_p = scd_p = 2` agrees with README §4.2 (C) | unchanged in content | none |

The rows for untouched statements stand as in the previous review, of `3eab654`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | ArithmeticGaloisDuality §§R02.2.1, R02.4.3–R02.4.4, R02.7.2 | yes (R02.7.2 in this pull request) | yes | §R02.7.2 now takes `S` above a set of places of a number field in `𝓛`; the use is over the number field `K` |
| 4.3 | ArithmeticGaloisDuality §§R02.2.1, R02.7.2 | yes | yes | `S ∪ V` is a set of places of `K ⊆ K_S` |

- Changed passages: three lines of the module docstring of `Suggested.lean` (one sentence rewrapped); no statement, section, target or source added.
- Supplier section opened at this head: ArithmeticGaloisDuality §R02.7.2 (statement, both corollaries, the rewritten proof sketch, its `*Needs:*` line); its statement of Cors. 10.4.4 and 10.4.8 is unchanged, and its `*Needs:*` line no longer lists ClassFieldTheory §13.1, which this roadmap cites for its own §3.4 only.
- Source locators: the change adds none; the seeded sample does not fall in the changed lines.
- Dependency check: `depcheck: 76 roadmaps, 269 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (nine theorems).
- Outside the three roadmap folders the pull request adds one file, its fingerprint-change record; the repository's check of these records reports 243 transitions, all editorial, and no problem. No unit of this folder changes fingerprint. `metadata.toml` has `core = true`.
- The description was read against this head: its list of what is added, its consumed sections and its account of the changes to the host roadmaps agree with the files.
- Filed text: none found.

Overlap check: read DecompositionGroupsOfNumberFields, TwoStepNilpotentGaloisGroups, ArithmeticGaloisDuality, ArithmeticGaloisRepresentations, FilteredLocalGaloisGroups, ArtinRepresentations; nothing shared (the change adds no object).

Source independence: changed passages only — the three changed lines are one sentence of the roadmap's own docstring, rewrapped, with no prose taken from a source; largest share Ivanov 2016, 60 of 94 locators; the change adds, removes or reorders no layer, so the contents were not compared again. [NSW] could not be read.

Research link: the headline theorems are those of Ivanov (2016), which extend the density-one theorems of Neukirch–Schmidt–Wingberg to stable sets; Ivanov (2017) and Shimizu (2022) use them for Neukirch–Uchida theorems for `G_{K,S}`. Rests on the README and on the four texts read.

Scope: mainstream mathematics — Ivanov, Algebra Number Theory 10 (2016) 1–36 carries every headline (journal reference and DOI 10.2140/ant.2016.10.1 read on the arXiv record of the paper); Neukirch–Schmidt–Wingberg, Springer 2008, and Shimizu, J. reine angew. Math. 785 (2022), as the README gives them; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Every [NSW] locator, including those the supplier sections §§R02.7.1–R02.7.3 carry and the ones the rewritten proof sketch of §R02.7.2 adds: the book resolves only to a paywalled page.
- The numbering of the published version of Ivanov 2016 against the arXiv version read.

Automatic checks set aside as false positives: the six instance bindings inside theorem statements install the number-field structure on an intermediate field, which is a proposition, so no data depends on the choice (unchanged since the previous review).

## Source issues

- none

## For the human reviewers

- Not tested: [NSW], the second most cited source (28 of 94 locators), could not be read, so its wording and contents were not compared and its locators are unverified.
- The venues of Shimizu 2022 and Ivanov 2017 are as the README gives them; their arXiv records list no journal reference.
