# Review of RankOneConverse (pull request #1805 at a6915d9)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 20 README lines changed since `279dc14`, and the one finding of the previous review is repaired. `Suggested.lean` now elaborates against the branch's pins with `sorry` as the only warning, and the new §5.1 text, which replaces a supplier gap by the torsion-freeness theorem the pinned Tau Ceti already proves, was checked against that declaration and is correct. There are no small corrections and no format notes; one licence question remains for the human reviewers.

## Previous findings

- R01 — repaired: main is merged, the manifest pins Tau Ceti `2fd255d`, the file elaborates (two `sorry` warnings, no error); "From Tau Ceti" now places the unit-order lemmas in `.../FormalGroup/Point/Torsion/Basic.lean`, where they are.
- C01 — repaired: "MetaplecticAutomorphicForms §8.85 and its list of downstream consumers name §4.1 here as the owner of the final twist-residue, positivity, noncancellation, infinitude and local-prescription deductions"; both places on main say so.
- C02 — repaired: the build sentence is true of this head, and the description now says the Lean statements take Mathlib's `Int.IsFundamentalDiscr`.
- N01 — repaired: "This roadmap proves the converses of Skinner (2020), from rational points or Selmer groups to the order of vanishing."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.1 torsion-freeness of E₁(ℚ_p), now cited from the pinned Tau Ceti | hypothesis ℓ∉u^(ℓ−1) at u=(5), (3), (2); ℓ=p and ℓ≠p | 5∉(5)⁴ holds; 3∉(3)² holds; 2∈(2)¹ fails; ℓ≠p: ℓ∉(p) so holds, including ℓ=2 | README's "every odd p" equals the declaration's hypothesis; p=2 correctly excluded | none |
| 5.1 Check, sharpness at p=2 | multiplicative formal group over ℤ₂, T=−2 | [2](T)=(1+T)²−1 gives (−1)²−1=0; v(−2)=1=v(2)/(2−1); for p≥3 bound 1/(p−1)<1 | Check true and separates p=2 | none |
| 5.1 bound on E(ℚ_p)[p∞] | p=5, p=3, general p≥5 | ⌊5+1+2√5⌋=10<25; ⌊3+1+2√3⌋=7<9; injection into a group of order <p² gives p-part of order ≤p | E(ℚ_p)[p∞]=E(ℚ_p)[p] follows | none |
| 5.1 use of the reduction-injectivity lemma over ℚ_p | A=ℤ, F=ℚ (global torsion); A=ℤ_p, F=ℚ_p | lemma is over any Dedekind A with fraction field F; with A=ℤ_p its hypothesis is again p∉(p)^(p−1), true for p odd | applies to E(ℚ_p) torsion as §5.1 needs | none |
| 4.1 and the two Lean theorems (the previous R01) | elaborated types of all three declarations | `hD : D.IsFundamentalDiscr` accepted by `fundamentalDiscriminantChar`; branches 0<ε·D with rank 0, ε·D<0 with rank 1 | agree with §4.1; binders `[NeZero N]`, `hχ`, `hk`, `hε`, `hS₀`, `hN` all present | none |
| Scope sentence on MetaplecticAutomorphicForms | §8.85 and the downstream-consumer paragraph on main | §8.85: "supply RankOneConverse §4.1. That section owns twist residues, positivity, noncancellation…"; consumers list: §4.1 "owns the final quadratic-twist nonvanishing argument" | sentence true | none |

The rows of the previous review for the untouched statements stand as in that review, of `279dc14`.

- Source locators checked against the text (changed passages, sample target 5.1): 6 — skinner-2020 line 902 (proof of C, file page 23 = printed 351); poonen-stoll Theorem 5 line 425 (p.10), Corollaries 6–7 lines 456, 461 (p.11), Theorem 8 line 474 (p.11), Corollary 9 line 510 (p.12).
- Library declarations opened at the pin (Tau Ceti `2fd255d`): `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero_of_forall_prime_dvd` (`.../FormalGroup/Point/Torsion/Free.lean` line 186), `WeierstrassCurve.FormalGroupPoint.eq_zero_of_nsmul_eq_zero` and `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero` (`.../Torsion/Basic.lean` lines 72, 114), `WeierstrassCurve.Affine.Point.injOn_reductionHom_torsion` (`.../Affine/Point/TorsionReduction.lean` line 238), Mathlib `Rat.HeightOneSpectrum.adicCompletion.padicEquiv` (`Mathlib/NumberTheory/Padics/HeightOneSpectrum.lean` line 144).
- Cross-roadmap citations resolved on main for the changed text: MetaplecticAutomorphicForms §§8.85–8.87 and its downstream-consumer paragraph; the dropped EllipticCurves gap is mentioned nowhere in the README any more, and the ten remaining gap slugs are those declared.
- Dependency check: `depcheck: 41 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing outside the roadmap folder differs from main.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/RankOneConverse/Suggested.lean`: exit 0, two `declaration uses sorry` warnings (lines 69, 84), nothing else.
- Signatures: the three elaborated types were compared with §4.1; none lost a binder. `Suggested.lean` is unchanged since `279dc14`, so the padding judgement of the previous review stands (decided by reading: each theorem asserts an infinite set of discriminants with a twist of prescribed analytic rank, which no single tactic closes).
- Pull request text: title and description read against this head; no sentence contradicted (the build sentence and the `Int.IsFundamentalDiscr` sentence are now true).
- The bfh-1990 reference now links to the publisher's DOI in place of a third party's copy.

Overlap check: read RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems, AutomorphicCongruences, MetaplecticAutomorphicForms, ModularIwasawaMainConjectures; nothing shared (as in the previous review; the change touches ownership only in the MetaplecticAutomorphicForms sentence, where both sides name §4.1 here as owner).

Source independence: changed passages only; 4 passages compared with 2 sources (skinner-2020, poonen-stoll), none shared; largest share skinner-2020, 29 of 48 locators; the diff adds, removes or reorders no layer, so the contents comparison stands as in the previous review: independent. bfh-1990 could not be read.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); Skinner's introduction records their use in work on rank-one proportions of elliptic curves. Rests on skinner-2020 lines 60–160 and the README's references.

## Not verifiable

- bfh-1990 (Theorem (i)–(ii), pp.543–544, and §9): settled as uncertified, text not read; the change does not touch §4.1's statement.
- The sample targets other than 5.1 lie outside the changed passages and were not reopened; their rows stand as in the previous review.

## Source issues

- none

## For the human reviewers

- **Licence.** bsw-2026 (arXiv:2603.20886v2, 2026) is an unpublished preprint; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3.
