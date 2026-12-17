# Review of ExplicitNumberFields (pull request #6696 at 7ef63cc)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `2e47445`, so this round read the pull request's title and description against the head and checked again the citations into the two suppliers the pull request changed meanwhile (AnalyticNumberTheoryPartI lost five sections, ZerosOfLFunctions is back to its text on `main`). Every section this README cites from them is still there and states what is used, and every sentence of the description about this folder agrees with the head. There is no finding and no small correction; two format notes are carried over, neither blocking, and nothing is left for a human to decide.

## N01 — Two pointers place *SchoenfeldMertensRange* in §4.10, which uses it, not §1.8, which states it

The `*Needs:*` line of 3.6 (line 1514) says "*SchoenfeldMertensRange* of ExplicitPrimeCounting §4.10", and the Layer 3 Dependencies (line 1531) list `§§2.2, 4.7, 4.10` only. The hypothesis list (line 250) and the contract (line 3555) say §1.8; the two lines could say the same.

## N02 — Locators by line of a text extraction remain in the README

For example "`garcialee2022artin` lines 121–131, Lemma 3" (line 1343) and "`louboutin2003` line 369" (line 579). A reader holding the paper can use only the theorem numbers, which stand beside most of them. The form occurs throughout the README, in text this pull request does not touch, and is for a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — not repaired: deferred (D01)
- C02 — repaired: the description now reads "ExplicitNumberFields §0.7 cites Completed/NumberFieldArithmetic §§4.2 and 6.4, a new supplier with a contract of its own" and names the three verifications 3.5 and 3.6 now carry.
- N01 — not repaired: line 1514 still reads "*SchoenfeldMertensRange* of ExplicitPrimeCounting §4.10"; written again above.
- N02 — not repaired: line 1343 still reads "lines 121–131, Lemma 3"; written again above.

## Verified sound

Citations into the folders this pull request changed since `2e47445` (the folder itself has no changed section):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | AnalyticNumberTheoryPartI §1.6 | yes (line 967) | yes | `DirichletGRH χ` on `Re s > 0`; conductor one ⇔ `RiemannHypothesis`; primitive induction. §1.6a, which left the part, is not cited |
| 0.5, 3.6 | AnalyticNumberTheoryPartI §2.42 | yes (line 1990) | yes | ERH(`K`) on `0 < Re s < 1`; abelian factorisation over primitive characters. §2.42a, which left the part, is not cited |
| 0.3, 0.4, 2.x, 4.x, 5.x | AnalyticNumberTheoryPartI §§0.34, 0.34a, 2.5, 2.7, 2.9a, 2.15, 2.15a, 2.17a, 2.18, 2.22, 2.31d, 2.31e, 2.32, 2.39, 2.39b, 2.43, 2.46, 2.49 | yes, each as a heading or bold label at this head | yes (untouched since the previous review) | none of §§1.4e, 1.6a, 1.7a, 1.7b, 2.42a is cited anywhere in the folder |
| 1.x, 3.x, 4.x, 7.x | ZerosOfLFunctions 3.1, 4.1, 4.2, 5.5, 5.6, 6.1, 6.2, 6.4 (4d), 6.5, 7.1, 7.2, 7.3, 7.5, 8.5, Layers 2–7, 9 | yes, each at this head, whose folder equals `main`'s | yes | the folder no longer differs from `main` |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.5 `GRHMod q` against AnalyticNumberTheoryPartI §1.6 at this head | `q = 1, 2, 4` | `q=1`: one character, ⇔ `RiemannHypothesis`; `q=2`: `(1−2^{−s})ζ(s)`, extra zeros at `Re s = 0`, unconstrained; `q=4`: RH ∧ `DirichletGRH χ₋₄` = ERH(`ℚ(i)`) by §2.42 | agree with §1.6's Checks | none |
| 6.4 with the two records (description's sentence on §6.27) | `p = 10⁹ + 7`, `p − 1 = 2·500000003` (prime), `ω = 2` | `(1.6·3·log p)² = 9894.6`; `√p − 2 = 31620.8` | consistent; Lean signature carries `GRHMod p`, both records | none |

The rows of the previous review, of `2e47445`, stand for every other statement: the folder is unchanged.

- Pull request text, checked sentence by sentence for this folder: the two gap contracts on `main` (README lines 3500, 3507 there) are replaced by citations of ExplicitPrimeCounting §§1.6, 1.8, 4.10, 6.8 and ExplicitZetaBounds §0.4b, all headings on `main`; `Suggested.lean` declares `ZetaLogDerivRecord` and `EulerGammaEnclosure`; 3.5 and 3.6 carry the three verifications (lines 1344, 1466); `### From Completed/NumberFieldArithmetic` at line 3569, §§4.2 and 6.4 found there (lines 1123, 1818); README and `Suggested.lean` byte-identical to #3027's head (compared); 9 files, 5 roadmaps, 4 `Suggested.lean` files changed; title's "4 published theorems in three roadmaps" = §§0.1b, 4.1a, 0.7, 6.2.
- GeneralizedRiemannHypothesisFromWindowBounds §6.27 on `main` (line 2137) still gives `GRHMod p` alone as the hypothesis of 6.4, as the description says; #3027's ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §3.5 carries the same text.
- Cross-roadmap citations resolved: 4 rows above (41 section ids); ExplicitPrimeCounting, ExplicitZetaBounds, ExplicitMultiplicativeFunctions, LFunctions and Completed/NumberFieldArithmetic are identical at this head and on `main`.
- Record: against the README at `2eed295` no layer, heading or item is removed or renumbered; two headings added (0.7 and the new contract); `main` has not changed the folder since the merge base.
- Seeded sample: no target lies in changed text (there is none); the README flags no locator as unverified. Source locators opened this round: 0.
- Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder (one form note, the bare `import Mathlib`). Elaboration of `TauCetiRoadmap/ExplicitNumberFields/Suggested.lean`: 16 `sorry` warnings, nothing else. The files changed outside the folder all lie in the four other folders the pull request owns.
- Overlaps: #3027 changes this folder with identical files (no conflict here); the three ids two pull requests add (ArithmeticDirichletSeriesPartII §§0.1b, 4.1a; InductionRestriction §6.2) are not cited by this README.

Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (#3027's head, §3.5), GeneralizedRiemannHypothesisFromWindowBounds (§6.27), ExplicitPrimeCounting, ExplicitZetaBounds, AnalyticNumberTheoryPartI. Shared: the two records, owned by ExplicitZetaBounds §0.4b and ExplicitPrimeCounting §1.6 and restated in this Lean file only to make 6.4 statable; Serre's relative bound, owned here (0.7). Nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round (the previous review compared 7 passages with 3 sources, none shared). No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap makes explicit the analytic theory of number fields: ideal counts, residues, zero-free regions, class-number and Chebotarev bounds (Louboutin 2000–2017, Kadiri 2012, Garcia–Lee 2022, McGown–Treviño–Trudgian 2016). 0.7 is Serre's 1981 discriminant bound, the input to his effective Chebotarev estimates. Rests on the README's summary and references and on `serre1981` §§1–2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
