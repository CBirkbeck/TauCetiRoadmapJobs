# Review of StableSetsOfPrimes (pull request #7247 at 3eab654)
**Verdict:** accepted

**Summary.** Accepted: no finding. Since the previous review the folder changed only in its citations of ArithmeticGaloisDuality: the three sections this pull request adds there moved into a new last Layer R02.7, and the README now cites them as §§R02.7.1, R02.7.2 and R02.7.3. Each citation resolves to a section that states what is used, and no old id is left in the folder. There are two small corrections, both to the pull request's description and both carried from the previous review, and one format note, none blocking. One point stays with the human reviewers ([NSW] could not be read).

## C01 — The description still says that §4.3 proves both facts taken from Ivanov's thesis "from Thm. 5.1(A) and local Brauer groups"

Under "Not read", the description has "§4.3 states the two facts it needs, with proofs from Thm. 5.1(A) and local Brauer groups". In the README the first fact (the decomposition groups at `V` are the groups `I'_𝔭(p)`) is derived from §4.1(B) with `T = S ∪ V` and `R = ∅` (README line 717); only the second uses (A) and Brauer groups. Text that would be right: "with proofs from Thm. 5.1(A), (B) and local Brauer groups".

## C02 — The description does not say that the pull request also changes an existing line of ArithmeticGaloisDuality and adds a record under `goals/fingerprint-changes/`

"Added to host roadmaps" lists only new sections. The pull request also corrects the Milne locator in ArithmeticGaloisDuality §D7.6a (p. 56 to pp. 56–57), rewrites two sentences of that roadmap's opening to name the new layer, and adds `goals/fingerprint-changes/ArithmeticGaloisDuality-e3e5d73a.toml`, which classifies those changes and the new opening text of ProfiniteCohomology as editorial. One sentence saying so would let a reader of the description expect them.

## N01 — Line 24 of `TauCetiRoadmap/StableSetsOfPrimes/Suggested.lean` (in the module docstring) is 165 characters long; break it after "`cs(M/K)` (3.8), and".

## Previous findings

The previous review had no finding (R-numbered); its other remarks:

- C01 — not repaired: the description still reads "with proofs from Thm. 5.1(A) and local Brauer groups"; written again as C01.
- C02 — not repaired: the description still lists only new sections; the record file is now `goals/fingerprint-changes/ArithmeticGaloisDuality-e3e5d73a.toml`; written again as C02.
- N01 — not repaired: `Suggested.lean` is unchanged, line 24 still has 165 characters; written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.2, exact sequence taken from ArithmeticGaloisDuality §R02.7.3 | `T = ∅`; `S` all places; kernel at finite primes only | `T = ∅`: cokernel `0`, first map the identity; all places: the supplier's §R02.4.5a (2); supplier's middle group vanishes at every place of `S ∖ T`, archimedean included, as README line 488 says | supplier states the sequence for possibly infinite `S`, finite `T`, `#A` a unit of `R_{K,S}` = `#A ∈ N(S)` | none |
| §4.1 (B_p), (B), free products over the spaces of ArithmeticGaloisDuality §R02.7.1 | `R` finite; `T ∖ S` infinite; `K = 𝓛 = ℚ`, `𝓜 = ℚ(i)` | finite `R`: decomposition family continuous; infinite `T ∖ S`: only inertia groups used, continuous at `∗` without condition; `ℚ(i)`: decomposition family fails at `∗`, not used by §4.1 | §R02.7.1 defines both free products that §4.1 needs | none |
| §4.2, `cd G_{K,S∪V}(p) ≤ cd_p G_{K,S∪V}` by ArithmeticGaloisDuality §R02.7.2 | `c` = finite `p`-groups, `S ∪ V ⊇ S_p`; `p = 2`, `K = ℚ` | inflation `Hⁱ(G(p), M)(p) → Hⁱ(G, M)(p)` bijective for all `i`, so `Hⁱ = 0` for `i > 2` once `cd_p G ≤ 2`; `p = 2`, `K` real excluded by §4.2's hypothesis | Cor. 10.4.8 as §R02.7.2 states it covers the use | none |
| §4.3, `Ш²` of `K_{S∪V}/L` against `K'_{S∪V}(p)/L` by §R02.7.2 | `𝓛 = K_S`, `𝓜 = K_{S∪V}` | `𝓜 ⊆ 𝓛_{S∪V}` holds, the hypothesis §R02.7.2 requires | covered | none |

The rows for untouched statements stand as in the previous review, of `1bef910`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | ArithmeticGaloisDuality §R02.7.3 | yes (in this pull request) | yes | localization defect, possibly infinite `S` |
| 4.1 | ArithmeticGaloisDuality §R02.7.1 | yes (in this pull request) | yes | spaces of primes, free products of local groups |
| 4.1 | ProfiniteCohomology §§14.1–14.3 | yes (in this pull request) | yes | unchanged since the previous review |
| 4.1 | ClassFieldTheory Layer 5 | yes | yes | unchanged |
| 4.2 | ArithmeticGaloisDuality §§R02.2.1, R02.4.3–R02.4.4, R02.7.2 | yes (R02.7.2 in this pull request) | yes | Neumann's theorem, Cors. 10.4.4 and 10.4.8 |
| 4.2 | ProfiniteCohomology Layers 7 and 11; ProfiniteProPGroups Layer 6 | yes | yes | unchanged |
| 4.3 | ArithmeticGaloisDuality §§R02.2.1, R02.7.2 | yes | yes | |
| 4.3 | ClassFieldTheory Layer 5; ProfiniteCohomology Layer 7 and ProfiniteCohomology §14.2 | yes | yes | unchanged |

- Changed passages: 17 lines of the README, all citations of ArithmeticGaloisDuality (§§3.2, 4.1, 4.2, 4.3, Scope and ownership, supplier contracts); the three old ids occur nowhere in the three folders of the pull request nor on main.
- Supplier sections opened at this head: ArithmeticGaloisDuality §§R02.7.1, R02.7.2, R02.7.3 with their `*Needs:*` lines and Checks; the supplier contract entries of the README agree with them, and the supplier's list of consumers names this roadmap for Layer R02.7.
- Source locators: the change adds none; the seeded sample falls in the changed passages only at §§4.1–4.3, where the sourced statements are untouched.
- Dependency check: `depcheck: 66 roadmaps, 234 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` is unchanged since `1bef910` and elaborates with `sorry` as the only warning (nine theorems).
- Outside the three roadmap folders the pull request adds one file, its fingerprint-change record; the repository's check of these records reports 243 transitions, all editorial, and no problem. No unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read DecompositionGroupsOfNumberFields, TwoStepNilpotentGaloisGroups, ArithmeticGaloisDuality, ArithmeticGaloisRepresentations, FilteredLocalGaloisGroups, ArtinRepresentations; nothing shared (the change adds no object; the three tools it cites stay owned by ArithmeticGaloisDuality).

Source independence: changed passages only — the 17 changed lines are section numbers and one reordered list of the roadmap's own, with no prose taken from a source; largest share Ivanov 2016, 60 of 94 locators; the change adds, removes or reorders no layer, so the contents were not compared again. [NSW] could not be read.

Research link: the headline theorems are those of Ivanov (2016), which extend the density-one theorems of Neukirch–Schmidt–Wingberg to stable sets; Ivanov (2017) and Shimizu (2022) use them for Neukirch–Uchida theorems for `G_{K,S}`. Rests on the README and on the four texts read.

Scope: mainstream mathematics — Ivanov, Algebra Number Theory 10 (2016) 1–36 carries every headline (journal reference and DOI 10.2140/ant.2016.10.1 read on the arXiv record of the paper); Neukirch–Schmidt–Wingberg, Springer 2008, and Shimizu, J. reine angew. Math. 785 (2022), as the README gives them; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Every [NSW] locator, including those the supplier sections §§R02.7.1–R02.7.3 carry: the book resolves only to a paywalled page.
- The numbering of the published version of Ivanov 2016 against the arXiv version read.

Automatic checks set aside as false positives: the six instance bindings inside theorem statements install the number-field structure on an intermediate field, which is a proposition, so no data depends on the choice (unchanged since the previous review).

## Source issues

- none

## For the human reviewers

- Not tested: [NSW], the second most cited source (28 of 94 locators), could not be read, so its wording and contents were not compared and its locators are unverified.
- The venues of Shimizu 2022 and Ivanov 2017 are as the README gives them; their arXiv records list no journal reference.
