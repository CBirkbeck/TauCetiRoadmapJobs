# Review of NormVarietiesAndRostVarieties (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, of `839970f`, and this round read the pull request's title and description against it and found nothing the head contradicts and no change of this folder left unstated. There are no findings, no small corrections and no format notes; one question for the author is carried over, the two deferred points stand, and nothing is left for the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands

## Questions for the author

- "Field of constants" in §0.4 still says that a normal `X`, as a variety over `k_c`, is an `ℓ`-generic splitting variety for `a_{k_c}`. Given a splitting field `F` over `k_c`, genericity over `k` gives a `k`-morphism `Spec E → X`, and with it an embedding of `k_c` in `E` that may differ from the given one when `k_c ⊗_k E` has several factors `E`. How is the given `k_c`-structure recovered? I have neither a proof nor a counterexample (carried over from the previous review; the clause is not used for the corollary on `ℓ`-special fields).

## Previous findings

- The previous report, of `839970f`, raised no finding, no small correction and no format note; its own account of the earlier points (R01–R03 and C02 repaired, C01 deferred as D02) stands, since no line of the folder changed.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Description: "§§1.2 and 1.4 use NormResidueIsomorphism §§0.5, 1.1, 1.6, 3.2, 3.3, 5.2, 6.2 and 6.4" | the `*Needs:*` lines of §§1.2 and 1.4 at this head | §1.2: §0.5; §1.4: §§1.1, 1.6, 3.2, 3.3, 5.2, 6.2, 6.4; union equals the list; no other section cites that roadmap on a `*Needs:*` line | agrees | none |
| Description: "NormResidueIsomorphism §§3.2, 3.3, 6.2, 6.4 and 7.1 use §§0.2, 0.3, 1.1, 1.2 and 5.4" | the `*Needs:*` lines of NormResidueIsomorphism at this head | §3.2: 0.3; §3.3: 0.3; §6.2: 0.3, 1.1, 1.2; §6.4: 0.2, 0.3; §7.1: 0.2, 0.3, 5.4; five sections, union as listed | agrees | none |
| Description: "Six roadmaps are added"; this roadmap's line | the six folders against the base; README Summary and Layers 3–5 | none of the six is on the base; chain lemma §3.5, norm principle §5.2, existence §§4.3 and 5.4, Rost varieties §§0.3 and 5.3 | agrees | none |
| 0.1 descent of splitting along degree prime to `ℓ` (cited by the description's line, unchanged) | `d = [E:F]`, `gcd(d, ℓ) = 1`; `ℓ = 2`, `F = ℝ`, `E = ℂ`, `a = {−1}` | `N(a_E) = d·a ∈ ℓK`, `ud + vℓ = 1` gives `a ∈ ℓK`; control: `d = 2` not prime to 2, `{−1} ≠ 0` over ℝ, zero over ℂ | holds; hypothesis needed | none |

The rows for the statements the change does not touch stand as in the previous review, of `839970f`.

- Changed passages: none in the folder (0 lines since `839970f`); no changed section cites another roadmap, so the table of supplier citations of that review stands as it is.
- The pull request's title and description: four sentences that concern this folder checked against the head (rows above); the description says the roadmap is added, names its mutual citation with NormResidueIsomorphism section by section, and no section, headline or declaration of this folder was removed. Nothing to correct.
- Cross-roadmap citations resolved this round: 13 section ids on the two exchange lists, in 2 roadmaps at this head; all found.
- Dependency check: `depcheck: 83 roadmaps, 328 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation-sign check: `signs: 0 problem(s)`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: `sorry` warnings on 7 theorems (lines 68, 77, 99, 114, 146, 155, 169) and nothing else.
- Changes outside the folder: none beyond the pull request's own roadmap folders and its fingerprint-change record; no unit of this folder changes fingerprint.
- Overlap check: read LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariantsPartII, MotivesAndAlgebraicCycles, KTheoryFiniteLocalFields, MotivicHomotopyAndCobordismDictionary; nothing shared (as in the previous review; the change adds no object).
- Filed text: none found.

Source independence: changed passages only: 0 passages changed, so none compared this round; as recorded in the previous review, largest share HW, 105 of 106 locators; the arrangement is unchanged (no layer added, removed or reordered).

Research link: The headline targets (Rost's chain lemma, the norm principle, existence of norm varieties and that they are Rost varieties) are steps of the Rost–Voevodsky proof of the Bloch–Kato conjecture: Voevodsky (2011), Suslin–Joukhovitski (2006), Haesemeyer–Weibel (2019), Chapters 9–11. This rests on the README's references and on HW Chapters 1 and 7–11, which I read.

Scope: mainstream mathematics — Haesemeyer–Weibel, The Norm Residue Theorem in Motivic Cohomology, Annals of Mathematics Studies, Princeton University Press 2019 (publisher's page); Suslin–Joukhovitski, J. Pure Appl. Algebra 206 (2006), and Voevodsky, Ann. of Math. 174 (2011), as HW's bibliography gives them. No cited author matches kim-em.

## Filed text

Filed text: none found.

## Not verifiable

- Source locators: none reopened this round; the folder did not change, and the previous reviews read the sampled locators in HW.
- Mazza–Voevodsky–Weibel, Theorem 24.11 (§1.2), and the references listed without locators: not opened, as in the previous review.
- The description's sentences about the other roadmap folders of the pull request were not checked here; each folder has a review of its own.

## Source issues

- **Error** in HW at Proposition 10.2, p. 139: the source says the field of constants of every `ℓ`-generic splitting variety has degree prime to `ℓ`; it should assume `X` normal (a pinched variety is a counterexample); affects a stated result.

## For the human reviewers

- none
