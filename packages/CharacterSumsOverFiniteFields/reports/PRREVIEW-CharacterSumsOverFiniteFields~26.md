# Review of CharacterSumsOverFiniteFields (pull request #7206 at 6a2a2c3)
**Verdict:** accepted

**Summary.** Accepted: the added locator supports the dyadic bound, and the added prerequisite supplies its scaling identity. Both corrections to this pull request's text are repaired; one small correction on untouched text remains for a separate pull request, with no findings or format notes. The title and description accurately describe this folder's change. Nothing is left for a human to decide beyond final approval.

## C01 — Untouched text: README §5.1 and Suggested.lean's docstrings predate the pinned Kloosterman API

A reader is told that a carrier is missing although the pin supplies it. In `TauCetiRoadmap/CharacterSumsOverFiniteFields/Suggested.lean`, lines 43–45 and 353, the hyper-Kloosterman carrier is described as absent. It is defined by `TauCeti.hyperKloosterman` in `TauCeti/NumberTheory/HyperKloosterman/Basic.lean`, line 75. `TauCeti/NumberTheory/KloostermanSum/Basic.lean`, lines 97, 116, 126, 162, 185 and 229, supplies the sum, symmetry, scaling, rank-two comparison, value at zero and Gauss-sum comparison of README §5.1, line 1051.

In a separate pull request, correct those docstrings and add an `*In Tau Ceti:*` line naming the corresponding declarations after §5.1's retained mathematical statements. This pull request neither wrote nor changes that text.

## Previous findings

The previous report had no blocking findings.

- C01 — repaired: §7.5, lines 1563–1564, cites Dąbrowski–Fisher (3.5) and its following sentence, p. 35; References, lines 2494–2498, identifies the article and Example 1.15.
- C02 — repaired: §7.5's Needs line, line 1603, now includes 7.3, whose scaling identity supplies the reduction to `S(1,mn;2^k)`.
- C03 — not repaired: §5.1 and the docstrings still predate the pinned Kloosterman API; carried as C01 above, for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.5's new citation to (3.5) | `p=2`, `k=2,3,4,5` | Source `2√(2^(k+1))`: `5.656854,8,11.313708,16`; roadmap `2^((k+3)/2)`: same four values | Same constant and hypotheses | Locator repaired |
| §7.5's cited dyadic bound | `(m,n;k)=(1,1;2),(1,3;3),(1,1;4),(1,13;5)` | Direct absolute sums `2,4,5.656854,14.782073`; bounds `5.656854,8,11.313708,16` | Holds | None |
| §7.5's added boundary explanation | `k=1`, odd `m,n` | Sole unit `1`; `exp(πi(m+n))=1`; claimed absolute value `1`; bound `4` | Holds | None |
| §7.3 scaling, newly included in Needs | `(m,n;k)=(3,3;7)` | `S(3,3;128)=28.221480459`; `S(1,9;128)=28.221480459` | Supplies the reduction | Dependency repaired |
| §5.1 comparison mentioned in C01 | `R=ZMod 2`, trivial multiplicative character, `a=b=1` | Unit sum `exp(2πi)=1`; rank-two product-one tuple sum `exp(2πi)=1` | Pinned carriers represent the stated object | Separate correction |
| Dąbrowski–Fisher Example 1.15, small-exponent formula | `m=4`, `a=7` and `a=1` | At `a=7`: direct sum `0`, (1.14) gives `−8`; at `a=1`: `4√2`, claimed remaining-case value `0` | Source error; bound still holds | Source issue below |

The untouched statements' adversarial rows stand as in the previous review of `8c84dc3`.

No changed Needs clause cites another roadmap; its new citation is internal §7.3.

- Source locators: 2 opened in Dąbrowski–Fisher, (3.5) and following sentence, p. 35, and Example 1.15, pp. 15–16; normalization agrees with `S(1,ν;p^m)`. None of the 15 seeded targets lies in the changed passages.
- Pinned library: 7 declarations opened at the files and lines named in C01; the unchanged elaborated dyadic signature retains `1 ≤ k` and `Odd (m*n)`.
- Dependency check output: `depcheck: 140 roadmaps, 694 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; independent `lake env lean` elaboration exited 0 with 36 warnings, all for `sorry`.
- Change accounting: 8 existing layers retained; no section or declaration removed; §7.5's fingerprint is correctly classified as strengthened. The outside-folder diff, excluding the two authorized folders and record, is empty.
- Description: its paragraph beginning “TauCetiRoadmap/WindingQuotientsAndUniformTorsionBounds/ is new” describes the §7.5 addition, signature and consumer §4.4 accurately; `4·2=8` and `4·2√2=8√2` agree with the consumer's constants.
- Filed text: none found.

Overlap check: the previous review read KloostermanMomentsAndPotentialAutomorphy, HypergeometricMotives, QuadraticCharactersAndReduction and PaleyGraphsAndCharacterSums; this round reread the latter three scopes. No ownership changes in the ten-line repair; the dyadic bound remains owned by CharacterSumsOverFiniteFields §7.5. No dropped cited id is reported, and the description states the rebase order for shared folders.

Source independence: changed passages only; 2 source-bearing passages compared with 1 source, Dąbrowski–Fisher (the sole source added, 2 of 2 added citation passages). No copied prose or reused tables; bibliographic title and mathematical formula are standard identifiers. Arrangement unchanged; its earlier assessment stands.

Research link: Layer 7's prime-power bounds are the local factors of Weil's bound for composite moduli (Weil 1948) and of Knightly–Li's (2013) twisted bounds; the dyadic bound supplies the `p = 2` constant in the estimate for inverses in intervals of WindingQuotientsAndUniformTorsionBounds §4.4 (Parent 1999). Rests on the README's References and the consumer's README.

Scope: mainstream mathematics — this repair supplies a locator and prerequisite for an existing analytic-number-theory target. Dąbrowski–Fisher, Acta Arithmetica 80 (1997), (3.5), states the bound; venue verified from the article's first page. Its authors are not kim-em; the target serves prime-power Kloosterman estimates and uses existing character-sum carriers.

## Not verifiable

- None in the changed passages; the previously inaccessible Dąbrowski–Fisher article is now available in the supplied source text.

## Source issues

- **Error** in dabrowskifisher1997 at Example 1.15, (1.14) and following paragraph, printed p. 16: the source says the modulus-16 formula applies when `a ≡ 3 (mod 4)` and other cases vanish; it should be `a ≡ 1 (mod 4)`, with nonzero magnitude `4√2`, not `8`; affects nothing.

## For the human reviewers

- none
