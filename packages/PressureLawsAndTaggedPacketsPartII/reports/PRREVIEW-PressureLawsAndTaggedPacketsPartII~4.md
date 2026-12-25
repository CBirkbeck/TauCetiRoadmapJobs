# Review of PressureLawsAndTaggedPacketsPartII (pull request #8410 at b8bf580)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since fa88cf9, and of the pull request's title and description against this head. Both small corrections of the previous review are repaired, the two rewritten Locators lines agree with the library's declarations, and the description now describes the change as it is. There is no finding, no small correction and no format note. Two licence facts remain with the human reviewers.

## Previous findings

- C01 — repaired: 2.8 now ends "(a) is proved in the collection's Lean development; (b) is not in it and rests on its route above"; 1.4 ends "(a) and (b) are proved …; (c) is not in it and rests on its two routes above".
- C02 — repaired: the description's Validation paragraph names `TauCetiRoadmap/AmenableGroups/README.md` (§9.7) and `TauCetiRoadmap/AmenableGroups/Suggested.lean` (the statement of §9.7), and "Supplier additions" says "with its Lean statement".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4 Locators line: (a), (b) in the library, (c) not | `exists_by_tests` and `invariant` in Mean.lean; positive integers under addition | `invariant` stands under `variable [AddCommMonoid I]` (OAI26lib Mean.lean lines 236, 286); the positive integers are a commutative semigroup with no neutral element, so not covered | line true | none |
| 1.4(c) `exists_isMean_add_invariant` | ℕ, δ_0 translated by 1; empty semigroup | δ_0(· + 1) = 0 so E(δ_0) = 0 while evaluation at 0 gives 1; on ∅ no normalised functional (1 = 0) | consistent with AmenableGroups §9.7 and its Checks | none |
| 2.8 Locators line: (a) in the library, (b) not | hypothesis of `decompose`; K = ℚ, s = ∅; K = ℚ(i), s = ∅ | `decompose` assumes Σ_(spots) log gap(K) ≤ Σ β (OAI26lib PF/Characters.lean line 279), gap from line 268; ℚ: 1·log 16² = 5.545 against 2·1·log 1 = 0; ℚ(i): 2·log 16⁴ = 22.18 against 4·log 2 = 2.773 | (b) strictly weaker budget, not a library declaration; line true | none |
| 2.8(b) follows (a) | n_K = 1, 2, 3 with #spots = n_K | 2n²·log 16 = 5.545, 22.18, 49.91 ≥ 2n·log n = 0, 2.773, 6.592 | the README's inequality holds | none |

The rows of the previous review, of fa88cf9, stand for every untouched statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ArithmeticTensorPricesPartII §4.1 | yes (open head 571f6d5) | yes | minimax lemma, the three hypotheses as restated |
| 1.4 | AmenableGroups §§9.2 and 9.7 | yes (main; §9.7 added by this pull request) | yes | Markov–Kakutani; invariant functional on `M →ᵇ ℝ`, no neutral element |
| 2.8 | GeometryOfNumbersAndQuadraticArithmetic §4.4.12 | yes (main) | yes | λ₁(L) > √n ⇒ translates of L* meet the closed √n-ball |
| 2.8 | ArithmeticTensorPrices §2.5 | yes (main) | yes | covering by adelic balls |
| 2.8 | LocallyCompactAbelianGroups §§0.5 and 1.4 | yes (main) | yes | closed subgroups of ℝⁿ; extension of characters |

- Source locators checked against the text: 4 declarations of OAI26lib (`exists_by_tests`, `invariant` in Mean.lean; `gap`, `decompose` in PF/Characters.lean), all as the changed lines say.
- Cross-roadmap citations resolved: 7 sections of 5 roadmaps (the table above); the four open suppliers of the description's dependency list are not on main, the five others the README names are.
- Automatic checks: all passed. Dependency check: `depcheck: 124 roadmaps, 563 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (open suppliers read at their heads). Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. No statement of `Suggested.lean` changed, so the signatures stand as compared at fa88cf9.
- The pull request's text against the head: 11 sentences of the summary block and the prose compared with the README's Summary, 1.4, 2.8, Downstream consumers and the diff against the base (5 files: 3 in the folder, 2 in AmenableGroups, none elsewhere); none contradicted, no change left unstated. `metadata.toml` has `core = true` under `math.NT`.
- Overlap check: read ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPrices (as at fa88cf9; the change touches no owned object); sites, steps, mixes, modular comparison, modular tables and modular prices of a scene are shared with ArithmeticTensorProductFormulaPartX, owner this roadmap; nothing else shared.
- Filed text: 2 sections compared (those holding the changed lines, 1.4 and 2.8); departures: none. The changed lines say which clauses the named development proves; the filed statements and their statuses stand, and 1.4(c) and 2.8(b) remain additions beside them.

Source independence: changed passages only; 2 passages compared with 1 source (OAI26lib), none shared beyond declaration names; largest share OAI26lib, 12 of 13 Locators lines; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: The cost class, formulas and chip agreement are inputs of the formal assemblies of the OpenAI Math Release (OpenAI, 2026, unrefereed) for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26lib FromScene.lean (from_scene). 1.4(c) and 2.8(b) rest on Markov–Kakutani and lattice transference through cited roadmaps.

Scope: in scope by a maintainers' decision — the decision on this pull request, with decision 1 ("Roadmaps whose headline targets…", openai/math), meets the published-mathematics test: OAI26lib at 25d68c0, unrefereed, carries 1.4(a), (b), 2.8(a), 2.9, 3.10, 3.11 (declarations opened); 2.8(b) and 1.4(c) are in neither development and cite no refereed source. Field: number theory. Authors: OpenAI, not the pull request's author. Fit: serves ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness.

## Not verifiable

- The description's sentence on the review and red-team rounds that preceded the port: a statement about the project's process, which nothing in the files shows either way.
- As at fa88cf9: the route files of 2.9, 3.10 and 3.11 that were not among the texts available, and ArithmeticTensorProductFormulaPartII §§3.4, 4.3, 4.5, 5.1, 5.3, 5.4 and 6.5 beyond their headings; the change touches none of them.

## Source issues

- none

## For the human reviewers

- Licence: `exists_isMean_of_tests` has the statement and the binder names `h0`, `hadd` of `exists_by_tests` in openai/math, lean/OAI/NumberTheory/RankCircuits/Mean.lean; the filed text reports that repository as Apache-2.0 with an unfilled copyright line.
- Licence: both sources (OAI26RHE, OAI26lib) are unpublished and machine-written; the README restates them and quotes no passage.
