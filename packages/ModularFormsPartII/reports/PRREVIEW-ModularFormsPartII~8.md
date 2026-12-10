# Review of ModularFormsPartII (pull request #4811 at 560cf8e)

**Verdict:** needs changes

**Summary.** An incremental re-review of 74 changed lines since `e2faae5`; one finding. The change replaces the last declared supplier gap (the all-prime cuspidal model of `X(N)`) by a proof sketch and an API item in §9.1 resting on StableReduction §§4.4, 4.5, 5.2 and RelativeJacobiansAndIntegralCurveModels §§0.2, 5.1. Every step was read against those sections and holds, except one: the integral `q_N`-expansion needs a resolution that leaves the regular locus untouched, which the roadmap "assumes" of StableReduction §4.4 although that section does not state it, and the roadmap's own Check shows the expansion fails without it. There are also one small correction (the description does not mention this change) and one format note; nothing is left for a human to decide.

## R01 (P2) — §9.1 assumes of StableReduction §4.4 that the resolving blowups are centred at singular points, which §4.4 does not state and the integral expansion cannot do without

The new API item of §9.1 (line 918), on which §9.2 rests at the primes dividing N, is proved in the sketch (line 908) by resolving the normalized base change of the cyclotomic compactification and asserting that the result "is unchanged near that section". The supplier contract (line 1099) covers this with the words "assumed with the blowups centred at singular points, as in Lipman's procedure, so that the regular locus of the model is unchanged". An implementer who takes §4.4 as it stands does not get that, and so cannot prove the item.

StableReduction §4.4 states only that a normal proper model "admits a regular proper model after a finite sequence of normalized blowups in closed points". Neither it nor the two results it cites (Stacks Lemma 55.8.3 and Proposition 55.8.6, with Definition 54.14.2 of a resolution by normalized blowups, which asks only that each step be a normalized blowup and the last scheme be regular) restricts the centres to singular points or says that the resolution is an isomorphism over the regular locus. The restriction is not cosmetic: the fourth Check of §9.1 computes that one blowup at a point of the cusp section turns the parameter `q_N` into `q_N/ϖ`, and `Σ (q_N/ϖ)ⁿ` then has `q_N`-coefficients `ϖ^(−n)`. A resolution in the sense §4.4 states may contain such a step, and the map from the completion of `𝒳(N)` along ε then lands in `𝓞_K[[q_N/ϖ]]`, not in `𝓞_K[[q_N]]`. RelativeJacobiansAndIntegralCurveModels §5.1 does blow up only "closed singular points of special fibres", but inside its own construction, for the normalization of `ℙ¹` in the function field, and its API does not record an isomorphism over the regular locus of a given normal model either.

The smallest change is to make the assumed clause a stated one. Either add it to StableReduction as a new section at the end of Layer 4 (after §4.5; §4.6 is free): a normal proper model of a smooth curve over a discrete valuation ring has a regular proper model mapping to it by a morphism that is an isomorphism over its regular locus, since each normalized blowup of Lipman's procedure is centred at a singular point (§4.1 gives the isomorphism away from the centre, and normalization changes nothing over the normal locus); then cite that section in the sketch, the *Needs:* line of §9.1, the Layer 9 Dependencies, the scope line and the contract, and drop "assumed with … unchanged" from line 1099. Or state the same clause in §9.1 itself as a step of its own with its locator, if it is judged special to this roadmap.

## C01 — The description does not say that this pull request now closes the roadmap's gap for the all-prime cuspidal model, nor that it adds two suppliers

The description's only sentences on this roadmap concern DiophantineApproximationAndTranscendence §5.8 ("which ModularFormsPartII cites in §7.9, its Layer 7 Dependencies, Scope and ownership and its supplier contract"). At this head the pull request also removes `gap:udc-all-prime-cuspidal-model-of-full-level` from §§9.1 and 9.2, the Layer 9 Dependencies and the ModularCurvesPartII contract; adds to §9.1 a proof sketch and an API item for the integral `q_N`-expansion along ε; adds StableReduction (§§4.4, 4.5, 5.2) and RelativeJacobiansAndIntegralCurveModels (§§0.2, 5.1) as suppliers, with a scope line and two contract subsections; and no longer cites ModularCurvesPartII Layer 11. The sentence "two more are stated in the consumer itself" names FaltingsFinitenessAndIsogenyTheoremsPartII and RankZeroOneBSDPartII only.

A sentence would do: "In ModularFormsPartII, `gap:udc-all-prime-cuspidal-model-of-full-level` is stated in the roadmap itself: §9.1 derives the minimal regular model of `X(N)_K`, its cusp section and the integral `q_N`-expansion along it from StableReduction §§4.4, 4.5, 5.2, RelativeJacobiansAndIntegralCurveModels §§0.2, 5.1 and ModularCurvesPartII §§4.1, 4.8, 4.11; the two roadmaps are new suppliers, and ModularCurvesPartII Layer 11 is no longer cited." The count of gaps closed and of those stated in the consumer should then include it.

## N01 — "the rational cusp below" in §§5.1 and 5.4 has a section number

The proof sketches of §5.1 (line 450) and §5.4 (line 474) still say "with the rational cusp below"; the statement is ModularCurvesPartII §8.8, which both *Needs:* lines name. "With §8.8 there" would save the reader the search.

## Previous findings

- none: the previous review, of `e2faae5`, raised no finding (no R item). Its C01 (the gap inherited from `main`) is partly repaired: the gap token and the "must provide" contract are gone and §9.1 now carries the statement and a route, but one step of the route is assumed of a supplier (R01 above). Its N01 is unchanged and is N01 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §9.1 integral expansion, resolution step | chart with parameter `q` along the section, blowup at `(q, ϖ)` | new section parameter `q/ϖ`; `Σ (q/ϖ)ⁿ` has `q`-coefficients `ϖ^(−n)`, unbounded; §4.4 permits such a centre | fails unless centres are singular points | R01 |
| §9.1 integral expansion, with singular centres | cyclotomic compactification smooth near the cusp section | section lies in the regular locus; blowup is an isomorphism off its centre, normalization off the non-normal locus; completion stays `𝓞_K[[q_N]]`; pullback along the morphism to `𝒳(N)` lands there | holds | none |
| §9.1 uniqueness through StableReduction §5.2 | N = 5, 6, 7 | genus `1 + N²(N−6)/24·∏(1−p⁻²)`: N=5: `1 − (25/24)(24/25) = 0`; N=6: `1`; N=7: `1 + (49/24)(48/49) = 3`; `H⁰ = K` by §4.10 | §5.2 applies exactly for N ≥ 6 | none |
| §9.1, N ≤ 5 | `ℙ¹` over `𝓞_K` | fibre is one line, self-intersection 0, no exceptional curve; smooth, so ε is in the smooth locus | holds | none |
| §9.1 section through the smooth locus (RelativeJacobiansAndIntegralCurveModels §0.2) | `xy = π` and `xy = π²` | regular: a section has a unit coordinate and avoids the node; normal non-regular: `x = y = π` meets the singular point; `𝒳(N)` is regular | hypothesis present | none |
| §9.1 existence (RelativeJacobiansAndIntegralCurveModels §5.1) | `S = Spec 𝓞_K` | §5.1 asks excellent Dedekind, curve smooth proper geometrically connected; `𝓞_K` excellent, `X(N)_K` so by §§4.10, 5.13 | covered | none |
| §9.2 use of the §9.1 item | germ of g above ∞ | completion of Y along the preimage of ε is `𝓞_{L′} ⊗` completion along ε, mapped into `𝓞_{L′}[[q_N]]` by the item; no longer cites a gap | follows from the item | none beyond R01 |
| Contract §5.2 (line 1099) against the supplier | clause by clause | supplier: finitely many contractions to a minimal model; unique and terminal when `H⁰(C, 𝒪_C) = K` and genus positive | matches | none |
| CDT Theorem 7.4.10, p.696 | CDT25 lines 4118–4133 | printed p.696; `K/ℚ(μ_N)` finite, component through ∞ of the smooth part of the minimal regular model; the sketch there gives none of the new route | supports; route is the roadmap's own | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `e2faae5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | StableReduction §4.4 | yes, on `main` | no: normalized blowups "in closed points", no restriction to singular centres, no isomorphism over the regular locus | R01 |
| §9.1 | StableReduction §4.5 | yes | yes: contraction of an exceptional curve of the first kind, isomorphism away from it | none |
| §9.1 | StableReduction §5.2 | yes | yes: minimal model, unique and terminal for `H⁰ = K` and positive genus; used for N ≥ 6 | none |
| §9.1 | RelativeJacobiansAndIntegralCurveModels §5.1 | yes, on `main` | yes: regular proper flat model over an excellent Dedekind base, smooth over a dense open | none |
| §9.1 | RelativeJacobiansAndIntegralCurveModels §0.2 | yes | yes: sections are K-points; through the smooth locus when the model is regular | none |
| §9.1 | ModularCurvesPartII §§4.1, 4.8, 4.10, 4.11, 5.13, 6.3 | yes | yes: §4.11 proper flat over `ℤ[ζ_N]`, smooth near the boundary, connected fibres; §6.3 cusps split over `ℚ(ζ_N)`; §§4.10, 5.13 as before | Layer 11 no longer cited |
| §9.1 | EtaleCohomologyFoundations §F.0.2 | yes | yes (unchanged) | none |
| §9.2 | ModularCurvesPartII §§4.1, 4.8, 4.11, 6.3; FuchsianOrbifolds Layers 4, 5; UniversalCovers Stage 2; EtaleCohomologyFoundations §F.0.2 | yes | yes (unchanged citations; the gap token is removed) | none |
| Layer 9 Dependencies | the union of the above | yes | as above | none |
| Scope, line 986 | StableReduction §§4.4, 4.5, 5.2; RelativeJacobiansAndIntegralCurveModels §§0.2, 5.1 | yes | yes, as an ownership statement | none |

- Source locators checked against the text: 1 (CDT Theorem 7.4.10 and its sketch, printed p.696, CDT25 lines 4118–4133); Stacks Definition 54.14.2, Lemma 55.8.3 and Proposition 55.8.6 were read for R01. None of the seeded sample falls in the changed passages.
- Library declarations opened at the pin: none; the changed text names none, and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: StableReduction §§4.1, 4.4, 4.5, 5.1, 5.2; RelativeJacobiansAndIntegralCurveModels §§0.2, 5.1; ModularCurvesPartII §§4.1, 4.11, 6.3 (the three READMEs at this head are identical to `main`'s).
- Automatic checks at this head: all pass; the one note (a bare `import Mathlib`) is not a remark. No gap token remains in the README.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. StableReduction and RelativeJacobiansAndIntegralCurveModels are on `main`.
- Elaboration of `TauCetiRoadmap/ModularFormsPartII/Suggested.lean`: 15 warnings, all `declaration uses sorry`, no error. The file is unchanged since the merge base, so the one-tactic probe and the signature comparison were not repeated.
- The record is kept: no layer, heading or item removed or retitled; two headings added (the two new contract subsections). Against `main` the pull request changes 40 lines of this folder's README and nothing else in it; nothing outside `TauCetiRoadmap/` changes.
- Pull request text: the sentences on §5.8 and the merge order for this README still agree with the head; the §9.1 change is unstated (C01).

Downstream use: not repeated (incremental re-review); the clause "the completion of `𝒳(N)` along ε maps into `𝓞_K[[q_N]]` at every prime" of §9.2 is now provided by the §9.1 API item, subject to R01.

Overlap check: read NoncongruenceModularForms, VectorValuedModularFunctions and ModularForms; nothing shared. The objects of the change have single owners: resolution, contraction and minimal models over a discrete valuation ring, StableReduction; global regular models and sections, RelativeJacobiansAndIntegralCurveModels; the cuspidal model of `X(N)`, this roadmap's §9.1.

Source independence: changed passages only. Five passages (the proof sketch, API item and Check of §9.1, the scope line, the two contract subsections) compared with two sources (CDT25, Theorem 7.4.10 and its sketch, p.696; Stacks, Definition 54.14.2), none shared; largest share CDT25, 58 of 64 page locators; contents not compared, as no layer is added, removed or reordered.

Research link: §7.9 is the arithmetic step (Chudnovsky; Bombieri–André; Katz 1970) in Calegari–Dimitrov–Tang's Theorem 7.3.3 on vector-valued modular forms (CDT25, 2025); the roadmap's headline is their proof of the unbounded denominators conjecture. Rests on the README summary and CDT25 §7.3.

## Not verifiable

- Ihara1994 is not cited in the changed text and is settled as uncertified.

## Source issues

- none

## For the human reviewers

- none
