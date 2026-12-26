# Review of ResolutionInPositiveCharacteristicPartIII (pull request #9170 at 3420867)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental review of the unchanged folder. The current description needs two small corrections about other pull requests' supplier additions; there are no format notes. The earlier licence question remains for human review.

## C01 — The description still lists #9165 as adding DerivedDeRhamCohomology §0.27

The shared-id paragraph sends readers to a conflict that no longer exists: “DerivedDeRhamCohomology §0.27 by #7897, #9143 and #9165”. At #9165's head `00fcf618`, its diff against main does not touch `TauCetiRoadmap/DerivedDeRhamCohomology/`, whose README has no §0.27 there. Remove #9165 and PartVI from that sentence; the other listed additions remain.

## C02 — The description treats #9181's distinct §8.5 as another valuation-p-basis section

The sentence “#9181 cites the §8.5 added here, so that DefectOfValuedFields keeps one definition of a valuation p-basis and one §8.5” leaves the treatment of a distinct addition unstated. At #9181's head `2a39658e2`, `TauCetiRoadmap/DefectOfValuedFields/README.md`, line 1619, adds §8.5, *Transcendence defect and the graded ring*. This pull request's §8.5, at line 1553 of that file, is *Valuation p-bases of function fields over a perfect field*.

Replace the sentence with: “#9181 cites the valuation-p-basis section added here by its title. On rebase, its distinct section *Transcendence defect and the graded ring* takes the next free id, and its citations follow.” This retains the stated merge order and makes clear that the two sections are retained.

## Previous findings

The previous report contained no R findings.

- C01 — partly repaired: the description now orders #9181 after this pull request in all three supplier folders and requires renumbering. Its accounts of #9165 and #9181's DefectOfValuedFields addition still need C01–C02 above.
- C02 — repaired: the Dependencies paragraph now names the suppliers and separately identifies consumers, their routes, and comparisons.
- C03 — repaired: consumer entries now appear in LocalFieldsRamificationPartII line 1618, DerivedDeRhamCohomology line 5404, and DefectOfValuedFields line 1854, with the supplied and consuming sections.

## Verified sound

| Statement | Instances tried | Roadmap values | Independent values | Result; change |
|---|---|---|---|---|
| §5.4 simultaneous refinement, named in the description | k = 𝔽₂, A = k[t], K = k(t), one valuation −ord_t, no motions, M = {t} | g = v; Z = {(t,1)}; g(t) = v(t) = −1; g(1) = v(1) = 0 | Cartier terms of t²+t³ are t²,t³; values −2,−3; sum value −2 = max(−2,−3) | Frame orthogonal, denominator unchanged; none |
| §3.2 use of the revised lift contract | k = 𝔽₂, K = k(t), B = K⟦T⟧, I = (T), b = t+T | τ(t) = t+T; τ(t²) = t²+T² | Constant terms t,t²; 2·1_B = 0; (t+T)² = t²+T² | Removing the supplier's redundant CharP binder preserves this use; none |
| §4.1 weighted Gauss input | k = 𝔽₂, K = k(s), v = −ord_s, log weight −1, P = s+X | v_G(P) = −1; v_G(P²) = −2 | P² = s²+X²; max(−2,−2) = −2 = 2v_G(P) | Existing Gauss construction supplies the same input; none |

The rows for untouched statements stand as in the previous review of `09aa2c4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | DerivedDeRhamCohomology §0.27 | yes, this head | yes | Clause (b) still gives the power-series lift; clause (c) is unchanged. |
| 4.1 | LocalFieldsRamificationPartII §5.7 | yes, this head | yes | Clause (e) now cites the pinned construction and retains arbitrary nonzero weights. |

- Increment: 0 changed lines in this folder; no added target, source, layer or declaration. No changes outside this folder and the three separately reviewed supplier folders; `metadata.toml` has `core = true`.
- Source sample: one locator reopened, OAI26lib, S/Extension.lean, `exists_refinement` and its standing binders (lines 160, 250, 286–294); the unchanged fifteen-section seeded sample stands from `09aa2c4`.
- Pinned declarations reopened: `Valuation.gauss`, `Polynomial.gaussValuation_mul`, `Polynomial.gaussValuation_comp_C_mul_X`, `Valuation.supp_gauss` in `TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean`, lines 262, 216, 208, 309; `Valuation.extendToLocalization` in `Mathlib/RingTheory/Valuation/ExtendToLocalization.lean`, line 28.
- Cross-roadmap repairs: all three consumer entries checked against their cited uses; the two supplier interfaces affected by signature changes resolved above. Other citations and the unchanged headline/padding audit stand from `09aa2c4`.
- Automatic checks: every supplied check passed at `3420867`, including the targeted build, dependency check, section check and supplier-gap check; none set aside.
- Fresh dependency output: `depcheck: 168 roadmaps, 951 edges, 0 problem(s)`.
- Fresh section output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)`; `sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Fresh Lean elaboration succeeded with exactly four `sorry` warnings. The supplied `#check` type of `exists_refinement` retains all its hypotheses.
- Filed text: 0 changed sections compared; departures: none introduced. The previous comparison of 19 sections of board issue 40707 stands.

Overlap check: the previous audit of ResolutionInPositiveCharacteristicPartII, PartV, PartVII, PartIV, PartVI, LocalUniformization and DefectOfValuedFields stands. Reopened PartII's current ownership and supplier descriptions: this roadmap still owns refinement and motions; PartV owns Cartier frames and tropical bound pairs; LocalFieldsRamificationPartII owns graded rings. The revised prose specifies order in all three shared supplier folders; C01–C02 concern its stale descriptions of other heads.

Source independence: changed passages only; 0 changed source-bearing passages in this folder, so no new wording or reuse comparison was required. Largest share remains OAI26lib, 25 of 25 locators, as recorded in the previous review. No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: 2.3 characterises by orthogonal p-bases the Abhyankar valuations of a function field over a perfect field, the valuations without transcendence defect of Kuhlmann (2010) as DefectOfValuedFields §8.1 cites them. 5.4 is the first input of a log resolution statement serving the Tate conjecture for divisors in positive characteristic (OpenAI 2026, unrefereed). Rests on the README and the supplier READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0), which carries all four headlines and (AC); declarations read in the library's text. Field: valuation theory and algebraic geometry in characteristic p. No cited author is the pull request's author.

## Not verifiable

- Carried from the previous review: the import closure from OAI26lib's affine resolution theorem to `isAbhyankar_of_coarsening` was not traced or built.
- Carried from the previous review: the proofs behind T2 steps taken by statement in §§3.2, 3.4(ii), 4.1(i), 5.1(i) and 5.2 were not checked.

## Source issues

- none

## For the human reviewers

- Licence. `exists_ultralimit`, `exists_refinement`, `ExtensionData`, `CappedMotion`, `FormalMotion.HasCutoff`, `exists_finite_orthogonality_test`, `aboveScale` and `atScale` agree in name and statement with openai/math, lean/OAI (S/FieldValues, S/Extension, S/CappedMotion, S/FormalMotion/Cutoff, RingTheory/ValueField/Scale); Apache-2.0 per the filed text.
