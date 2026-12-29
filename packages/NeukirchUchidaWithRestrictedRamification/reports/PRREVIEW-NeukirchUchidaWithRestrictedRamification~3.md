# Review of NeukirchUchidaWithRestrictedRamification (pull request #9839 at 04d122e)
**Verdict:** needs changes

**Summary.** Changes are still needed: the files are as the previous review read them, so its one finding stands, that the roadmap plans only the case of Shimizu's theorem that avoids the Chenevier–Clozel input and leaves the published theorem out. The rewritten title and description were checked claim by claim against the head; they repair the earlier correction and leave two small corrections, neither blocking. There are no format notes. Whether the roadmap may stop at the narrower theorem is a question for the maintainers, and after two rounds it is the question on which this pull request turns.

## R01 (P2) — The roadmap states only the case of Shimizu's theorem that needs no automorphic input, and leaves the published theorem unplanned

Someone who completes this roadmap has the Neukirch–Uchida theorem with restricted ramification only for sets `S_i` that almost contain some `cs(M_i/K_i)`; the theorem the literature states is wider, and the hypothesis was chosen by the proof route, not by the mathematics. The files have not changed since the previous review: the Summary of `TauCetiRoadmap/NeukirchUchidaWithRestrictedRamification/README.md` (lines 22–25) still says "Shimizu's general theorems are not targets of this roadmap", and the Scope bullet (lines 734–739) still puts Shimizu 2022, Thm. 5.1 and Cor. 5.2 outside it because no roadmap supplies the fullness of decomposition groups that Shimizu's Prop. 2.2 takes from Chenevier–Clozel. I confirmed that no roadmap on main or in an open pull request states that theorem. That explains the omission; it does not remove it. The project's rule for a roadmap is the general statement, with the missing theory planned, however much work that is; a restriction to the cases one route reaches is what the rule excludes. The rule against supplier gaps is no reason to omit either: it asks that a needed statement be planned, here or in its owner, not that the result needing it be dropped.

The difference is real. Take `K₁ = K₂ = ℚ` and `S₁ = S₂` the primes `q ≡ 2 mod 3`. Then `P_S = S`, so `P_{S₁} ∩ P_{S₂} ≠ ∅` and `P_{S_i} ∩ cs(ℚ/ℚ)` has density `1/2`: conditions (a) and (b) of Cor. 5.2 hold (arXiv:2009.10431v4, statement of Cor. 5.2, p. 26). For any finite Galois `M/ℚ`, the primes splitting completely in `M(ζ₃)` are `≡ 1 mod 3`, lie in `cs(M/ℚ) ∖ S` and have density `1/[M(ζ₃) : ℚ] > 0`, so no `M` makes Theorem A apply.

Keep Theorem A and its proof as they are. Add Shimizu's Thm. 5.1 and Cor. 5.2 as targets with their own hypotheses, and plan what their proof needs beyond Layers 2–4: Shimizu's Props. 2.1–2.2 and Thm. 2.6 with the cyclotomic-character recovery of his §1, and the fullness statement of Chenevier–Clozel, Rem. 5.3, as a target of this roadmap or of the automorphic roadmap it belongs to.

## C01 — The description's account of Ivanov 2014 is that of the earlier head

Under "Not read", the description says of Ivanov 2014: "Its Lemma 2.2, Lemma 3.2, Lemma 3.9 and §3.4 are known here only as quoted", names Ivanov 2017 and Shimizu 2023+ as the quoting sources, and ends "it proves the needed facts itself in §0.2, §0.4 and §1.4(b)". The head also cites Prop. 2.4 of that paper (§2.1, line 457), known through Shimizu 2022, Rem. 2.7, and replaces it by §2.1's derivation from §1.1; the Provenance section (lines 812–817) and the reference entry (lines 826–830) say so. A reader of the description alone would take the restriction of local correspondences to rest on nothing unread. Add Prop. 2.4, Shimizu 2022, Rem. 2.7 and §2.1 to that bullet.

## C02 — "Decomposition type" does not occur in StableSetsOfPrimes

The Overlap paragraph says the phrase "appears on `main` only in StableSetsOfPrimes and in an unrelated PolynomialGaloisGroups roadmap". On main the README of StableSetsOfPrimes does not contain it; the one occurrence is in PolynomialGaloisGroupsPartIII (the density of primes with a given decomposition type of a polynomial), which is unrelated as the description says. The conclusion, no overlap, is unaffected: say that the phrase occurs on main only in PolynomialGaloisGroupsPartIII. In the same list of suppliers, DecompositionGroupsOfNumberFields §3.1 (the Check of §0.3) is missing beside the other Check-only sections §§1.2 and 4.1, and "Props. 3.3–3.6" of Shimizu includes his Lemma 3.4.

## Previous findings

- R01 — not repaired: README lines 22–25 and 734–739 are unchanged ("Shimizu's general theorems are not targets of this roadmap"); the description now states the exclusion but adds no target. Carried as R01 above.

The earlier C01 is repaired: the description now reads "**Layer 1.** Ivanov 2017 §§3.1–3.2", and Lemmas 3.2 and 3.4 are in §3.1, Thm. 3.5 and Cor. 3.6 in §3.2 (arXiv:1309.3046v1, pp. 4–6).

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| Theorem A against Shimizu 2022, Cor. 5.2 (description, second paragraph; README Summary) | `K_i = ℚ`, `S_i = {q ≡ 2 mod 3}`; `S_i = cs(ℚ(i)/ℚ)` | First: Cor. 5.2 (a) `P_{S₁}∩P_{S₂} ∋ 2`, (b) density `1/2`; Theorem A exceptional density `≥ 1/[M(ζ₃):ℚ] > 0`. Second: both apply, `P_S = S`, density `1/2` | Theorem A is a proper special case | R01 |
| Description, "Redundant hypothesis" (Ivanov 2017, Lemmas 3.2, 3.4) | hypotheses as printed | both lemmas assume "stable and (†)_p"; README Conventions derive stable from sharply `p`-stable through StableSetsOfPrimes §1.4(iii) | description agrees with source and head | none |
| Description, "`p = 2` is excluded" (§0.2 Checks) | `ℤ₂ ⋊ ℤ₂`, inversion action | `b²` central, so the action has kernel `2ℤ₂ ≠ 0`; `⟨a, b²⟩ ≅ ℤ₂²` abelian of index `2` | faithfulness fails at `p = 2` | none |
| Description, `Suggested.lean` contents | eight declarations | `AlmostSubset`, `IsOfDecompositionType`, three theorems on it, `PrimesOver`, the §1.5 recovery, Theorem A: `2 + 3 + 1 + 1 + 1 = 8` | list agrees with the file (`AlmostSubset` not named) | none |

The rows for untouched statements stand as in the previous review, of `04d122e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| description | StableSetsOfPrimes §§0.1, 0.3, 1.3–1.5, 3.1, 3.6–3.8, 4.3 | yes | yes | equals the union of the README's `*Needs:*` lines |
| description | DecompositionGroupsOfNumberFields §§0.3–0.4, 1.2, 2.1–2.3, 4.1–4.2 | yes | yes | §§1.2, 4.1 are Check-only; §3.1 omitted (C02) |
| description | ArithmeticGaloisRepresentations §§2.1, 5.9 | yes | yes | as §§0.1, 2.2, 4.1 |
| description | ArithmeticGaloisDuality §§R02.3.1, R02.7.1 | yes | yes | as §§0.1, 1.2, 1.4, 3.1 |
| description | IntegralIwasawaTheory §§2.2, 2.7a | yes | yes | as §§3.1, 3.2 |
| description | ProfiniteProPGroups Layers 2, 7, 9; LocalGaloisGroups Layers 1, 2, 4; ProfiniteCohomology Layers 5, 11; LocalFieldsRamification; Chebotarev | yes | yes | as §§0.2–0.4, 1.2–1.4, 3.3, 4.3; Chebotarev is a completed roadmap |

- Sources: 8 locators reopened in arXiv:2009.10431v4 and arXiv:1309.3046v1: Shimizu 2022, Prop. 2.2, Lemmas 3.1, 3.2, 3.4, Props. 3.3, 3.5, 3.6, Thm. 5.1, Cor. 5.2; Ivanov 2017, Def. 3.1, Lemmas 3.2–3.4, Thm. 3.5, Cor. 3.6 and the division of §3 into §3.1 and §3.2.
- Description: every claim of the title and description read against the head (the theorem, six layer bullets, the Lean list, ten supplier items, five exclusions, four deviations, the source lists, the overlap paragraph); two slips, C01 and C02.
- Ownership: no roadmap on main or at an open head states the Chenevier–Clozel fullness theorem (searched by authors and title); README lines 24 and 738 are true as written.
- Automatic checks: every check of the worker passed at this head, the targeted build and the supplier-gap check included.
- Dependency output: `depcheck: 170 roadmaps, 1173 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: `Suggested.lean` elaborates with five `sorry` warnings and nothing else, as the description says; no file outside the folder changes; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida; nothing shared beyond what the previous review recorded (stability and fullness with StableSetsOfPrimes, decomposition groups with DecompositionGroupsOfNumberFields, the unrestricted theorem with NeukirchUchida, each imported by section).

Source independence: changed passages only; 5 passages of the description compared with 2 sources (Shimizu 2022, Ivanov 2017), none shared. Largest share: Shimizu 2022, 24 of 55 bracketed source-locator citations before References. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: Theorem A is a case of Shimizu (2022), Cor. 5.2, proved through Ivanov's (2017) recognition of decomposition groups for stable sets and Ivanov's (2016) realization of local extensions; it extends the Neukirch–Uchida theorem (NeukirchUchida on main). Rests on the README and on the sources read.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022), 187–217, and Ivanov, Mosc. Math. J. 17 (2017), 371–383, and Algebra Number Theory 10 (2016); venues of the first two verified in Crossref, texts read on arXiv; the author's name matches none of the sources' authors.

## Not verifiable

- What the author read and did not read (the description's "Sources" lists) cannot be checked; the lists agree with the README's References.
- Published-version numbering was not compared: the texts reopened were arXiv:2009.10431v4 and arXiv:1309.3046v1.
- Chenevier–Clozel 2009, Ivanov 2014, NSW and Labute 1967 were not reopened in this round; no changed passage makes a new assertion about them.

## Source issues

- none

## For the human reviewers

- Theorem A is contained in Shimizu 2022, Cor. 5.2; the general theorem's Chenevier–Clozel input stays excluded (README, lines 734–739). The author's answer declines to add it and refers to a tracking issue. Whether the roadmap may stop there is a maintainer's decision.
