# Review of GraphRamseyNumbers (pull request #10880 at 65fb60b)
**Verdict:** accepted

**Summary.** The roadmap is ready for human approval. The description now gives the correct range for disjoint triangles and matches the changes at this head. There are no findings, small corrections or format notes. The Lean Pool licence comparison and the comparison with Radziszowski’s survey remain for human review.

## Previous findings

- C01 — repaired: the Contents bullet now says “for `1 ≤ m ≤ n` and `n ≥ 2`”, matching §4.2, lines 312–314, and `Suggested.lean`, line 232.
- R01 — repaired: §7.1, lines 409–412, still maximises over the shared vertex and both paths.
- R02 — repaired: the Summary, line 14, and §1.2, line 199, both require connected `H` with `|H| ≥ s(G)`.
- R03 — repaired: Conventions, lines 48–51, distinguish an empty target in a finite family of finite targets from failure at every order.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.2 and Contents | m = 1, n = 1, 2 | Avoiding colourings numbered (12, 0) at orders (5, 6) for n = 1 and (1071, 0) at (7, 8) for n = 2. | n = 1 excluded (6 ≠ 5), n = 2 included (8 = 8) | C01 repaired |

The other rows for untouched statements stand as in the previous review of `65fb60b`.

- No roadmap lines, seeded targets or source locators changed. The title and description account for all five files and both ownership edits.
- Two Mathlib declarations in `Combinatorics/SimpleGraph/Copy.lean` line 244 and `StronglyRegular.lean` line 50. Six Tau Ceti declarations in `Combinatorics/Ramsey/Basic.lean` lines 75, 86, `Ramsey/SmallValues.lean` line 106 and `SimpleGraph/Paley/Basic.lean` lines 78, 214, 285.
- Five ownership references resolved, including StructuralRamseyAndTopologicalDynamics §2.4. Zero changed supplier citations.
- All automatic checks passed, including the targeted build and supplier-gap check. Zero fingerprint transitions. Metadata specifies `math.CO` and `core = true`.
- `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`
- `sections: 0 finding(s) against 01816cc5e2fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- Lean elaborated with only 36 `sorry` warnings. All 45 `#check @` types matched the README, with 36 theorems, nine definitions and no lost binders.
- Filed text: none found.

Overlap check: read RamseyNumbers, LovaszLocalLemma, GraphColouring, PerfectAndChordalGraphs and BipartiteSpectralInequalities. RamseyNumbers owns complete targets, LovaszLocalLemma the local lemma bounds, Mathlib the graph carriers and GraphRamseyNumbers the extension to arbitrary finite targets.

Source independence: changed passages only. Zero roadmap passages to compare with zero new sources. DS1 remains the largest share at 16 of 21 locators and was inaccessible in the prior review. No layer changed, so the arrangement was not rechecked.

Research link: the targets are the exact graph Ramsey values recorded in Radziszowski's survey (EJC DS1): Chvátal 1977, Burr 1981 (goodness), Cockayne–Lorimer 1975, Gerencsér–Gyárfás 1967, Rosta 1973 and Faudree–Schelp 1974, Rousseau–Sheehan 1978; rests on the README's references and the one paper read.

Scope: mainstream mathematics — Gerencsér–Gyárfás, Ann. Univ. Sci. Budapest 10 (1967), read; Cockayne–Lorimer, J. Aust. Math. Soc. 19 and Canad. Math. Bull. 18 (1975), Chvátal, J. Graph Theory 1 (1977), Radziszowski, Electron. J. Combin. DS1: venues confirmed by DOI resolution to the publishers; author's Lean Pool libraries carry no headline.

## Filed text

Filed text: none found.

## Not verifiable

- DS1 revision 18, especially §§1, 4.1.1, 5.1, 5.5, 5.15 and 5.18. The sources service could not classify the journal host. The reported omission in §5.15 remains unconfirmed.
- Károlyi–Rosta, coverage of all three cycle cases. The sources service classified the DOI as paywalled.
- Chvátal 1977, p. 93, and Goodman 1959. Both publishers returned HTTP 403. The equality criterion follows directly from §5.1.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalisations" names the Lean Pool libraries `FiniteRamsey`, `RamseyReservoir` and `GoodmanSupersaturation` (Apache 2.0), which the description calls the author's own; they were not opened, so `Suggested.lean` was not compared with them.
- Not tested: DS1 carries the largest share of the locators (16 of 21 including the repeated citation in References) and could not be read; wording and arrangement were not compared with it.
