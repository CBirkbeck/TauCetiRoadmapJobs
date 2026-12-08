# Review of CongruencesOfTwistedThetaLifts (pull request #3533 at a8751b2)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of 3 changed lines since `0773b4c`, with the title and description read against this head. Accepted: the one changed passage, the bullet for SelmerBoundsForAnticyclotomicTwists under "Downstream consumers", now names that roadmap's use of the Ribet classes of 3.1 (2) and of 8.5 (a), (b), and agrees with its §§4.1 and 4.3 at this head; no statement changed. There is one small correction (the same bullet still omits the use of 1.2 and 4.1 by §5.4 there) and one format note carried over, neither blocking. For the humans the scope question of earlier reviews remains, and the part of the description beyond the quoted text was not read.

## C01 — The bullet for SelmerBoundsForAnticyclotomicTwists under "Downstream consumers" still omits that its §5.4 takes the auxiliary twists of 4.1 and the representations of a level of 1.2.

A reader who changes 4.1 (rewritten in this pull request from cocycles to classes) looks at lines 2639–2641 and finds for that roadmap's §§5.1 and 5.4 only "main summands (1.3) and Selmer lengths with divisible coefficients, twisted lattices and the twist allowance (1.5)". At this head the *Needs* line of SelmerBoundsForAnticyclotomicTwists §5.4 names "CongruencesOfTwistedThetaLifts §§1.2, 1.3 (representations of a level, main summands), §1.5 (…), §4.1 (auxiliary twists)", and its supplier contract for this roadmap lists §1.2 and §4.1 as well. No cycle arises (4.1 here needs nothing of that roadmap's Layer 5).

The smallest change: in that bullet, "its §§5.1 and 5.4 use representations of a level (1.2), main summands (1.3), … (1.5) and the auxiliary twists (4.1)".

## N01 — In 1.2 (3), line 361, "the form, with the sign `s(z)/z`" uses the wrong word: `s(z)/z` is a quotient, not a sign; "with the quotient `s(z)/z` (not its inverse)" would say what is meant.

## Previous findings

The previous report had no findings; its small correction and its format note are accounted for here.

- C01 of the previous report — repaired: "its §§4.1 and 4.3 use the Ribet classes (3.1 (2)), their Ribet cocycles and the universal class (8.5 (a), (b))" (lines 2640–2641); it agrees with that roadmap's §§4.1, 4.3.
- N01 of the previous report — not repaired: line 361 still reads "the form, with the sign `s(z)/z`"; raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Consumers of 3.1 (2), 8.5 (a), (b) (the changed bullet) | SelmerBoundsForAnticyclotomicTwists §4.1, §4.3 *Needs* lines and its contract "From CongruencesOfTwistedThetaLifts" at this head | §4.1: §3.1, §8.5 (classes; cocycles "of its §8.5 (a)"); §4.3: §3.1 (2), §8.5 (a), (b); contract: §3.1 (2), §8.5 (a), (b) | bullet agrees; 8.5 (b) does define the universal class `α_u` | none |
| 8.5 (b), universal class (cited by the changed bullet) | `O = ℤ_ℓ`, `G = ⟨σ⟩` infinite cyclic, `u(σ) = 1 + ℓ`, `ρ = 1`, `B = 𝔽_ℓ` | `𝔐 = ℓℤ_ℓ`, `m_u(σ) = ℓ`; `β(ℓ) = 1` gives `c(σ) = 1`, the generator of `H¹(G, 𝔽_ℓ) = 𝔽_ℓ`; all `ℓ` classes are `β_*α_u` | consistent with the example of §4.3 there | none |
| C01: consumers of 1.2, 4.1 | SelmerBoundsForAnticyclotomicTwists §5.4 *Needs* line; this README lines 2639–2641 | there: §§1.2, 1.3, §1.5, §4.1; here: (1.3), (1.5) only for §§5.1, 5.4 | list incomplete | C01 |

The rows of the previous review for the untouched statements stand as in that review, of `0773b4c`.

- Changed passages: 1 (the consumer bullet, 3 lines); no statement, heading, *Needs* line or supplier contract of the folder changed; `Suggested.lean` unchanged.
- Cross-roadmap citations resolved at this head: SelmerBoundsForAnticyclotomicTwists §§4.1, 4.3, 5.4 and its contract for this roadmap; this README's 3.1 (2) and 8.5 (a), (b) read in full.
- Files changed outside the folder since `0773b4c`: 9, all in the ShortGRH family (the pull request's own); their diffs for SelmerBoundsForAnticyclotomicTwists, IdelicReciprocityCountsAndCyclotomicClassGroups and the family index were read: none changes a section this roadmap cites by a number that moved (4.5 (b) there is now cited as (b1), (b2) inside that roadmap only).
- Dependency check: `depcheck: 46 roadmaps, 202 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` ends with no output; the file has a docstring and an empty namespace, so there is no declaration to probe and no signature to compare. The automatic checks all passed.
- Overlap facts: no other open pull request changes this roadmap; no cited id is dropped; no id dropped that others cite.
- Pull-request text: the title and every sentence of the quoted description that concerns this roadmap (the draft paragraph's "two notions"; the paragraph on 1.2 (1), 1.3 (3), 8.1 (a) and its retitling, 1.2 (3), the Tau Ceti contract, the passages of 4.3 and 6.5) were read against the head: lines 336–344, 426–433, 2172, 2759, 1368, 1886–1887 agree. "The 25 roadmaps of the family" agrees with the 25 folders changed. The change of this round (a consumer bullet) alters nothing the text describes.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, GaloisRepresentationsOfUnitaryEigenforms, IdelicReciprocityCountsAndCyclotomicClassGroups and the ShortGRH index; Ribet classes: owner this roadmap (3.1 (2)), cited by SelmerBoundsForAnticyclotomicTwists §4.1; Selmer groups of classes, odd Selmer groups and the tame exponent: owner GaloisRepresentationsOfUnitaryEigenforms §§8.4, 9.2, cited here; relation settings and dual Selmer classes: owner IdelicReciprocityCountsAndCyclotomicClassGroups §4.5, cited here.

Source independence: changed passages only; 1 passage (the consumer bullet, which cites no source) compared with 0 sources, none shared; largest share of the locators [ShortProof], a code repository, not in the cache; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

Research link: 6.5 is Ribet's method bounded by Selmer lengths, after Bellaïche–Chenevier (2009) and Urban (2001); 2.1 and 8.1 compare with the conjugate self-duality of Galois representations of unitary groups (Chenevier–Harris 2013); 2.8 rests on Mínguez's explicit Howe correspondence (2008). Rests on README 2.1, 2.8, 6.5, 8.1 and BellaicheChenevier2009 §1.5.

## Not verifiable

- [ShortProof], the Lean repository the README follows: not in the sources cache, so the method lines and the statements "particular to this proof" were not compared with it.
- Darmon, Diamond and Taylor (1995), Theorem 2.19, and Gras and Munnier (1998), cited in the origin of 4.2 (untouched lines): not in the sources cache.
- Chenevier and Harris (2013), cited in 2.1 and 8.1: not in the sources cache.
- The description is quoted up to the middle of the paragraph on SecondMomentsOfPoincareSeries; its section "Selmer groups of cohomology classes in five roadmaps", which should state the retitled headings (Layer 4, 4.1, 4.2, 6.2, 6.4, 8.5, 8.6, 8.7), the restated 1.5, 3.1, 3.5–3.7, 4.1–4.4, 6.1–6.5 and the rewritten docstring of `Suggested.lean`, was not read.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: the wording of the changed passages was not compared against [ShortProof], the source with the largest share of the locators, because it is not in the sources cache.
- Not tested: the description's section on Selmer groups of classes lies beyond the quoted text; whether it names the nine retitled headings of this folder was not checked.
- The decision to replace modules of cocycles by cohomology classes and Selmer groups was applied: the retitled Layer 4, 4.1, 4.2, 6.2, 6.4, 8.5–8.7 raise no remark, and the change of this round restores no statement on cocycles.
