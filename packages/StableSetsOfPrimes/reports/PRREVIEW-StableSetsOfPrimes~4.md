# Review of StableSetsOfPrimes (pull request #7247 at 1bef910)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The three findings of the previous review are repaired, and the repairs introduce no new problem: the Conventions and §2.5 now give the right reduction of the special case at real places (recomputed on `ℚ(√7)` and `ℚ(√2)`), Theorem 5.1(A) is stated in `Suggested.lean` in two parts that elaborate and agree with the source, and the Summary bullets carry the hypotheses of the layers. There are two small corrections, both to the pull request's description, and one format note, none blocking. One point stays with the human reviewers ([NSW] could not be read).

## C01 — The description still says that §4.3 proves both facts taken from Ivanov's thesis "from Thm. 5.1(A) and local Brauer groups"

Under "Not read", the description has "§4.3 states the two facts it needs, with proofs from Thm. 5.1(A) and local Brauer groups". At this head the first fact (the decomposition groups at `V` are the groups `I'_𝔭(p)`) is derived from §4.1(B) with `T = S ∪ V` and `R = ∅` (README line 717); only the second uses (A) and Brauer groups. Text that would be right: "with proofs from Thm. 5.1(A), (B) and local Brauer groups".

## C02 — The description does not say that the pull request also changes an existing line of ArithmeticGaloisDuality and adds a record under `goals/fingerprint-changes/`

"Added to host roadmaps" lists only new sections. The pull request also corrects the Milne locator in ArithmeticGaloisDuality §D7.6a (p. 56 to pp. 56–57) and adds `goals/fingerprint-changes/ArithmeticGaloisDuality-55e33852.toml`, which classifies that change and the new opening text of ProfiniteCohomology as editorial. One sentence saying so would let a reader of the description expect both.

## N01 — Line 24 of `TauCetiRoadmap/StableSetsOfPrimes/Suggested.lean` (in the module docstring) is 165 characters long; break it after "`cs(M/K)` (3.8), and".

## Previous findings

- R01 — repaired: "A real place, with decomposition group `{1, c}`, decomposes unless `Gal(L(μ_{2ʳ})/L) = {±1}`", §2.5 follows it, and the `ℚ(√7)`, `n = 8` instance is a Check of §2.5.
- R02 — repaired: `decompositionGroup_inf_fixingSubgroup_le_of_index_eq_pow` (primes of `S ∖ R`) and `decompositionGroup_inf_fixingSubgroup_le_of_notMem` (primes outside `S`) are stated, named in §3.7 and in the module docstring.
- R03 — repaired: "for `T ⊆ S`, if `S ∖ T` is `p`-stable"; "for `T ⊇ S`, if `S` is sharply `p`-stable for `K_S^R/K`"; "if `S` is sharply `p`-stable for `K_S^R/K` and `p` is odd or `K` is totally imaginary".
- Small corrections and format note of the previous review: C01 repaired (the first fact of §4.3 now cites §4.1(B), which its `*Needs:*` line lists); C02 repaired ("persistent for `K_{S∪S_p}/K` with persisting field `K`"); N01 repaired ("`n ∈ N(S ∪ T)`").

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, special cases at real places | `L = ℚ(√7)`, `r = 3`; `L = ℚ(√2)`, `r = 3`; `L` real, any `r ≥ 2` | `G` of order 4, real `D = {1, c}` proper: decomposes; `G = {±1} = D`: does not; real place forces `−1 ∈ G`, so order `> 2` iff `G ≠ {±1}` | text true in all three | none |
| §2.5 gloss and Check | `ℚ(√7)`, `n = 8`, `S` all primes | `−7 ≡ 1 mod 8`, so `ℚ₂(√7) = ℚ₂(i)`, `D` of order 2 in `G` of order 4; `16 = (1+i)⁸ = (√2)⁸`; `x⁸ = 16` needs `√2`, `√−2` or `i`, none in `ℚ(√7)` | `Ш¹(μ₈) = ℤ/2 = Ш²(ℤ/8)`; Check true | none |
| §2.6 Cor. 4.12(ii) | source hypothesis against the new wording | source: `T ⊇ S_∞ ∖ S` of density 0, `n` a unit of the `S ∪ T`-integers; README: `n ∈ N(S ∪ T)`, `S ⊇ S_∞` by convention | agree (Ivanov2016 lines 624–630) | none |
| §3.3 Rem. 5.4 example | wording only | extension `K_{S∪S_p}/K`, persisting field `K`, as the sentence before it uses | agrees with the previous review's reading | none |
| §3.7 Thm. 5.1(A), README and both Lean statements | `N = ⊤` (`n = 0`); `𝔭 ∈ R`; `𝔭 ∉ S`; `p = 2`, `K` real | `N = ⊤` trivially true; `𝔭 ∈ R` excluded by `hv : v ∈ S \ R` (there `D_Q ≤ H`, statement would fail); `D_Q/I_Q ≅ Ẑ` has open subgroups of every `p`-power index, so second statement is not vacuous; source has no condition on `p` in (A) | equals Ivanov2016 lines 646–657; implied by the two §3.8 statements in their case | none |
| §4.3 first fact | `S = P_{M/ℚ}(σ)`, `M ⊂ ℚ(μ_{p²})` of the previous review | (B) with `T = S ∪ V`, `R = ∅` needs only sharp `p`-stability for `K_S/K`, which (ii) assumes; free factor `I'_𝔭(p)` injects and maps onto the decomposition group | derivation holds under (i) and (ii) | none |
| Summary bullets | `K = ℚ`, `S = R = ∅`, `p = 3`; `T ⊆ S` | `∅` is not sharply stable, so the `cd` bullet no longer applies; `S ∖ T` can be stable | hypotheses equal those of §§3.3, 4.1, 4.2 | none |

The rows for untouched statements stand as in the previous review, of `cf4f0f8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | Poitou–Tate, possibly infinite `S` |
| 3.3 | ArithmeticGaloisDuality §R02.4.6 | yes | yes | |
| 4.3 | ArithmeticGaloisDuality §§R02.2.1, R02.4.4a | yes (second in this pull request) | yes | |
| 4.3 | ClassFieldTheory Layer 5 | yes | yes | local Brauer groups |
| 4.3 | ProfiniteCohomology Layer 7 and ProfiniteCohomology §14.2 | yes (§14.2 in this pull request) | yes | |

- Source locators checked against the text: Ivanov 2016, Cor. 4.12 and Thm. 5.1 (arXiv:1309.2800v2), the two the changed passages rest on; of the seeded sample, §§2.6, 3.3 and 4.3 fall in the changed passages and were read again.
- Library declarations: none newly opened; the two new statements use only `GaloisRep.decompositionGroup`, `GaloisRep.inertiaGroup`, `Subgroup.subgroupOf`, `Subgroup.index` and this file's `maxUnramifiedOutsideSplitAt`, `IsSharplyStable`, all checked by elaboration.
- Cross-roadmap citations resolved for the changed sections: 7, table above.
- Dependency check: `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: the 19 declarations elaborate with `sorry` as the only warning (nine theorems); the elaborated types of the two new theorems were compared with §3.7 and keep `[NumberField K]`, `hR`, `hRS`, `hS`.
- One-tactic probe on the two new theorems (`simp`, `trivial`, `exact le_top`, `exact inf_le_left`): none closes.
- Outside the three roadmap folders the pull request adds one file, `goals/fingerprint-changes/ArithmeticGaloisDuality-55e33852.toml`; the repository's own check of these records reports no problem with it.

Overlap check: read DecompositionGroupsOfNumberFields, ArithmeticGaloisDuality, ArithmeticGaloisRepresentations, IdelicReciprocityCountsAndCyclotomicClassGroups, FilteredLocalGaloisGroups, ArtinRepresentations; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only — 5 passages compared with 1 source (Ivanov 2016), none shared beyond formulas and standard names; largest share Ivanov 2016, 60 of 94 locators; the change adds, removes or reorders no layer, so the contents were not compared again. [NSW] could not be read.

Research link: the headline theorems are those of Ivanov (2016), which extend the density-one theorems of Neukirch–Schmidt–Wingberg to stable sets; Ivanov (2017) and Shimizu (2022) use them for Neukirch–Uchida theorems for `G_{K,S}`. Rests on the README and on the four texts read.

Scope: mainstream mathematics — Ivanov, Algebra Number Theory 10 (2016) 1–36 carries every headline (journal reference and DOI 10.2140/ant.2016.10.1 read on the arXiv record of the paper); Neukirch–Schmidt–Wingberg, Springer 2008, and Shimizu, J. reine angew. Math. 785 (2022), as the README gives them; no cited author matches the pull request's author.

## Not verifiable

- [NSW, Defs. 9.1.5, 9.1.7] in the changed Conventions passage, and every other [NSW] locator: the book resolves only to a paywalled page. The reading of "decomposes" was fixed by computing the restriction of the class, as in the previous review.
- The numbering of the published version of Ivanov 2016 against the arXiv version read.

Automatic checks set aside as false positives: the six instance bindings inside theorem statements install the number-field structure on an intermediate field, which is a proposition, so no data depends on the choice; the one file outside the roadmap folders is the record of section changes that the repository's contribution rules require of a pull request that edits an existing section of ArithmeticGaloisDuality or ProfiniteCohomology.

## Source issues

- none

## For the human reviewers

- Not tested: [NSW], the second most cited source (28 of 94 locators), could not be read, so its wording and contents were not compared and its locators are unverified.
- The venues of Shimizu 2022 and Ivanov 2017 are as the README gives them; their arXiv records list no journal reference.
