# Review of AbelianSurfacesModularity (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, its nine narrowed citations of AutomorphicLFunctionsAndLocalFactors still resolve to sections that state what is used, and the pull request's title and description agree with what the head does to this roadmap. No findings and no small corrections; one format note on text the pull request did not write, not blocking. Nothing is left for a human to decide; the fingerprint record's kinds and the section check could not be verified here.

## N01 — Untouched text: `TauCetiRoadmap/AbelianSurfacesModularity/README.md`, Layers 7 and 9 and the References, give locators by line numbers of a text extraction

A reader holding the arXiv versions cannot find "p. 219, line 10159" (§§9.1 and 9.2, lines 961 and 992), "p. 221, line 10292" (§9.2a, lines 1000 and 1010), "p. 211, line 9792" (§7.3, line 909), or the line numbers in the BCGP21, ZARHIN00, FKRS12 and WHITMORE22 entries of the References. The theorem numbers and printed pages beside them suffice; the line numbers would be dropped. This text is not this pull request's, so it is for a separate pull request.

## Previous findings

The previous report had no findings. Its other remark:

- N01 — not repaired: the README still writes "(BCGP25 §10.3.5, p. 219, line 10159.)" and line numbers in four References entries; none of these lines is the pull request's, so it is carried as N01 above under `Untouched text:`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 uniqueness of the normalized isobaric witness, by AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | A = E₁×E₂ non-isogenous, good v; a GL₂×GL₂ witness against a cuspidal GL₄ one | shift (1−2)/2 = −1/2 turns unitary roots α_i q^(−1/2) into α_i, \|α_i\| = q^(1/2); cuspidal multisets {π₁\|·\|^(−1/2), π₂\|·\|^(−1/2)} (2 terms) ≠ {Π\|·\|^(−3/2)} (1 term) | §AL.3.7.2 determines the multiset with norm twists, so r = 1 excludes r ≥ 2 | none |
| §0.1 exterior-power factors, by §§AL.4.2.1 and AL.4.2.3 | n = 4, j = 0,…,4 at an unramified place | subsets of size j: 1, 4, 6, 4, 1 = dim Hʲ(A); total 16 = 2⁴ | Euler factor of ∧ʲ has the degree of Hʲ | none |
| §0.3 completed L-function, by §AL.2.4.1 | GL₄, s = 0, 1, 2 | 2 − s = 2, 1, 0; centre 1; n = 4 ≥ 2 so entire | agrees with the supplier's clause | none |

The diff since `7ae4c71` changes no statement of the folder; rows for all other statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | Yes, head and main | Yes: almost-everywhere equality fixes the cuspidal multiset with multiplicities and norm twists, over a number field | Unchanged since `7ae4c71` |
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.3 | Yes | Yes: exterior-power factors after an established transfer, with the (1−n_i)/2 shifts | Unchanged |
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | Yes | Yes: transport of supplied local parameter comparisons | Unchanged |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | Yes | Yes: rank-four transfers and global classification | Section text unchanged since `7ae4c71` |
| §0.1 | ModularityAndLanglandsExtensions §1.11 | Yes | Yes: Ramakrishnan's GL₂×GL₂ → GL₄ tensor product | Unchanged |
| §0.3 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | Yes | Yes: global standard L-function, continuation and functional equation | Unchanged |
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28 | Yes | Yes: general-type transfer, classification, reducibility outside general type | Only a Needs line before §3.9 and the new §3.17a changed since `7ae4c71`; the three statements did not |
| §0.3 | GSp4NonregularModularityLifting §§2.5–2.6 and 2.9 | Yes | Yes | File unchanged since `7ae4c71` |
| §7.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | Yes | Yes, as for §0.1 | Unchanged |
| §7.3 | AutomorphicGaloisRepresentations §§3.7 and 3.11 | Yes | Yes: Carayol's theorem and the representation dictionary | No change inside either section since `7ae4c71` |

- Sources: no source locator is added or changed since `7ae4c71` or by the pull request (its nine changed lines are supplier citations); the seeded sample falls wholly outside the changed passages.
- Library declarations opened: 0; no library name changed. `Suggested.lean` has no declaration, so signature and one-tactic probes do not apply; direct elaboration passed with no output.
- Cross-roadmap citations: the 10 rows above resolved at this head; the suppliers' diffs since `7ae4c71` were read at each cited section.
- Pull request's text: title and description read against the folder's change (9 citation lines, no heading, layer or declaration added or removed). The first bullet of the description states it; no whole-layer `AL` citation remains in this README; the merge-order paragraph covers the open revision that conflicts with this pull request in another folder. Nothing wrong or unstated for this roadmap.
- Record: 10 layers at the merge base, 10 at the head, none retitled; `metadata.toml` has `core = true`. Every file the pull request changes lies in a folder named as its own or is its fingerprint record.
- Dependency check: `depcheck: 154 roadmaps, 825 edges, 0 problem(s)`.
- Automatic checks: every check of the worker's run on this head passed, the supplier-gap check and the targeted build included.
- Filed text: none found.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensionsPartII, GSp4NonregularModularityLifting; nothing shared.

Source independence: changed passages only: no passage of the folder changed since `7ae4c71`, so none was compared; largest share remains BCGP25 as recorded in the earlier reviews; arrangement not compared again because no layer was added, removed or reordered.

Research link: The roadmap plans the modularity theorems for abelian surfaces over ℚ of Boxer–Calegari–Gee–Pilloni (2025), building on their potential modularity paper (2021) and on the genus-2 Sato–Tate classification of Fité–Kedlaya–Rotger–Sutherland (2012); README statement of purpose and BCGP25 §1.1.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources: BCGP25 (arXiv 2502.20645v1, read; preprint) with BCGP21 (arXiv 1812.09269v3, read; cited by the README as the 2021 potential-modularity paper); venues not re-verified at publishers in this review of a change. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record file were not verified.
- Section check: when run again for this review it did not finish within its time limit and checked nothing; the worker's own run on this head passed.

## Source issues

- none

## For the human reviewers

- none
