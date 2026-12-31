# Review of ResolutionInPositiveCharacteristicPartIII (pull request #9170 at 0d7bd27)
**Verdict:** accepted

**Summary.** Accepted: the only change since `3420867` renumbers, on seventeen lines, this roadmap's citations of the DerivedDeRhamCohomology section on p-bases of fields from §0.27 to §0.29, and every one resolves at this head to the section whose clauses (a)–(c) the roadmap uses. There are two small corrections, neither blocking: the description still calls ResolutionInPositiveCharacteristicPartV an open pull request, and the cited id §0.29 passes over the free §0.28. No format notes. The earlier licence question remains for a human.

## C01 — The description still calls ResolutionInPositiveCharacteristicPartV an open pull request

The Dependencies paragraph says the suppliers are four roadmaps on main "and ResolutionInPositiveCharacteristicPartV, an open pull request that merges first (merge order below)". ResolutionInPositiveCharacteristicPartV is on main at this head (`TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/` is in main's tree), and the same description says two paragraphs earlier that #7897 is merged. A reader is told to wait for a supplier that has landed.

The sentence that would be right: "The suppliers cited on the README's *Needs:* lines are LocalFieldsRamificationPartII, DerivedDeRhamCohomology, DefectOfValuedFields, JetSchemesAndArcSpaces and ResolutionInPositiveCharacteristicPartV, all on main."

## C02 — The cited id DerivedDeRhamCohomology §0.29 passes over §0.28, which is free on main

The README now cites the section *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* as DerivedDeRhamCohomology §0.29 (first in the Conventions, line 61, and on sixteen further lines). On main the last unit of that Layer 0 is §0.27 and no line of that README mentions §0.28, so the next free id of the layer is §0.28. The description gives the reason for the skip: "Its DerivedDeRhamCohomology section is §0.28, and the one added here is §0.29, so neither renumbers when the other merges", that is, §0.28 is kept for #9181, which is unmerged and which the stated order places after this pull request. The same description states the opposite rule for the other two folders ("the pull request that merges second renumbers its addition and the citations of it"). If #9181 changes or does not merge, main is left with a hole at §0.28.

The citations here are correct for the head as it stands, so nothing in this folder is wrong today. The smallest change, if the supplier section takes the next free id, is to let these citations follow it to §0.28 and to replace the quoted sentence by "this section takes §0.28, and #9181's section *p-bases of rings* takes the next free id on rebase, with its citations". If the skip is kept, a sentence in DerivedDeRhamCohomology's own README saying that the number 0.28 is not used by this section would make the id the one the numbering rule gives.

## Previous findings

The previous report contained no R findings.

- C01 — repaired: the description now reads "In DerivedDeRhamCohomology, the section of ResolutionInPositiveCharacteristicPartV (#7897, merged) is §0.27"; #9165 is no longer named for that folder.
- C02 — repaired: "#9181 cites the valuation-p-basis section added here by its title. On rebase, its distinct section *Transcendence defect and the graded ring* takes the next free id, and its citations follow."

## Verified sound

| Statement | Instances tried | Roadmap values | Independent values | Result; change |
|---|---|---|---|---|
| 2.4 log volume, Checks, citing the Jacobian criterion of DerivedDeRhamCohomology §0.29(a) | k = 𝔽₂ and 𝔽₃, K = k(t), x = (t), v = −ord_t; y = (t + t^p), (t^(p+1)); g = −ord_(t−1), y = (t − 1) | λ_v = 0; λ_v = 0; λ_g = 1 | ∂(t+t^p) = 1 + p·t^(p−1) = 1, λ = 0 − 1 + 1 = 0; ∂(t^(p+1)) = t^p, λ = −p − 1 + (p+1) = 0; λ_g = 0 + 0 + 1 = 1 | agree; none |
| §0.29(a) as cited: nonvanishing of J_x(y) | K = 𝔽_p(t), y = (t^p), y = (t + t^p) | J = 0, not a p-basis; J = 1, a p-basis | ∂(t^p) = p·t^(p−1) = 0, and t^p ∈ K^p; 𝔽_p(t)^p(t + t^p) = K since t^p ∈ K^p | agree; none |
| 3.2 route step 1, citing §0.29(b) | k = 𝔽₂, K = k(t), B = K⟦T⟧, I = (T), b = t + T | τ(t) = t + T, τ(t²) = t² + T² | (t + T)² = t² + 2tT + T² = t² + T²; constant term t² | agree; none |
| Frame length, Conventions, citing §0.29(c) | k = 𝔽_p, K = k(t): n = 1; negative control k = 𝔽_p(s), K = 𝔽_p(s^(1/p)) | a p-basis has 1 element; k imperfect: p-basis of length 1, trdeg 0 | [k(t) : k(t)^p] = p, so N = 1 = trdeg; [K : K^p] = p with trdeg(K/k) = 0 | agree, perfectness is in scope where used; none |

The rows for untouched statements stand as in the previous review, of `3420867`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | DerivedDeRhamCohomology §0.29 | yes, this head (README line 474) | yes | Clause (a): the Jacobian criterion and the chain rule, used for J_x(y) ≠ 0 and for (o). |
| 2.4 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, on main (README line 240) | yes | Defines p-monomials, p-bases and the Cartier coefficients C_e(f) with f = Σ_e C_e(f)^p·x^e, the terms bounded in (ii). |
| 3.2 | DerivedDeRhamCohomology §0.29 | yes, this head | yes | Clause (b) gives the unique lift τ : K → K⟦T⟧; clause (c) gives the transcendence basis of route step 4. |
| 4.1 | DerivedDeRhamCohomology §0.29 | yes, this head | yes | Clause (c): a p-basis is a separating transcendence basis, for the algebraicity of σ. |
| 4.1 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, on main (README line 240) | yes | The Cartier coefficients C_e of the hypothesis of (i) and of the Cartier recurrence of route steps 2 and 4; no Cartier frame is assumed of y. |
| 4.1 | LocalFieldsRamificationPartII §5.7 | yes, this head (README line 1441) | yes | Clause (e): the Gauss valuation of K[X] with a weight on X, multiplicative, used for the cost in route step 5, read in the log convention. |

- Increment: 34 changed lines, all in `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIII/README.md`, each replacing "§0.27" by "§0.29" in a citation of DerivedDeRhamCohomology; no §0.27 or §0.28 citation remains in the folder; no section, target, source, layer or declaration added or removed; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged.
- Supplier at this head: the section added to DerivedDeRhamCohomology differs from its text at `3420867` only in its number (heading, two consumer lines, three docstrings); the additions to DefectOfValuedFields and LocalFieldsRamificationPartII are line for line as at `3420867`. Main's §0.27 there is *p-bases of local rings and regularity over a perfect field*, which this README cites by title, as before.
- Other heads read for the description: #9181 at `078d2a2` has DerivedDeRhamCohomology §0.28 *p-bases of rings*, DefectOfValuedFields §2.7 and §8.5 *Transcendence defect and the graded ring*; #9143 at `a24b44a` has its own §0.27 in DerivedDeRhamCohomology. The description's account of both holds.
- Source sample: the changed lines carry no source locator; the fifteen-section seeded sample stands from `09aa2c4`. Section 2.4, which is in the sample and has three changed lines, was recomputed above.
- Outside the folder: the diff against main, leaving out this folder, the three supplier folders and the fingerprint record, is empty. The other paths listed as changed since `3420867` come from the merge of main into the branch.
- Automatic checks: the targeted build, the dependency check, the section check and the supplier-gap check passed. One check failed: the two DerivedDeRhamCohomology files are not read as an addition because the unit is numbered 0.29 where the layer's next free id is 0.28; it is real, concerns that folder, and is C02 here.
- Fresh runs: `depcheck: 159 roadmaps, 1120 edges, 0 problem(s)`; `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; elaboration of `Suggested.lean` succeeded with four `sorry` warnings and nothing else.
- Filed text: 0 sections changed in substance (the citations follow the supplier section to its id at this head); departures: none. The previous comparison of 19 sections of board issue 40707 stands.

Overlap check: the previous audit of ResolutionInPositiveCharacteristicPartII, PartV, PartVII, PartIV, PartVI, LocalUniformization and DefectOfValuedFields stands; nothing shared beyond what it records. Two ids added here are also added by other open pull requests (DefectOfValuedFields §8.5 by #9181; LocalFieldsRamificationPartII §5.7 by #8690 and #9181): the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; the 34 changed lines are citation ids and hold no prose taken from a source, so no wording or reuse comparison was required. Largest share remains OAI26lib, 25 of 25 locators, as recorded in the previous review. No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: 2.3 characterises by orthogonal p-bases the Abhyankar valuations of a function field over a perfect field, the valuations without transcendence defect of Kuhlmann (2010) as DefectOfValuedFields §8.1 cites them. 5.4 is the first input of a log resolution statement serving the Tate conjecture for divisors in positive characteristic (OpenAI 2026, unrefereed). Rests on the README and the supplier READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0), which carries all four headlines and (AC); declarations read in the library's text. Field: valuation theory and algebraic geometry in characteristic p. No cited author is the pull request's author.

## Not verifiable

- Carried from the previous review: the import closure from OAI26lib's affine resolution theorem to `isAbhyankar_of_coarsening` was not traced or built.
- Carried from the previous review: the proofs behind T2 steps taken by statement in §§3.2, 3.4(ii), 4.1(i), 5.1(i) and 5.2 were not checked.

## Source issues

- none

## For the human reviewers

- Licence. `exists_ultralimit`, `exists_refinement`, `ExtensionData`, `CappedMotion`, `FormalMotion.HasCutoff`, `exists_finite_orthogonality_test`, `aboveScale` and `atScale` agree in name and statement with openai/math, lean/OAI (S/FieldValues, S/Extension, S/CappedMotion, S/FormalMotion/Cutoff, RingTheory/ValueField/Scale); Apache-2.0 per the filed text.
