# Review of ClassicalArithmeticCompletion (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a1addea`, whose review accepted it, so this round read the pull request's title and description against the folder's change (four new units §§2.82–2.85 at the end of Layer 2, their Dependencies entries, and a supplier contract for MathematicalStatisticsAsymptotic §1.2; 89 lines added, none removed). The title and the description say nothing that this head contradicts and leave no change to this folder unstated. Accepted with no finding and no small correction; the three format notes of the previous review stand, two of them on text this pull request does not change. The human reviewers have the same licence question and untested source as before.

## N01 — §2.85 names two Mathlib declarations without their namespaces

The statement (line 4529) has "Mathlib's `gaussianReal 0 (1/12)`" and "Mathlib's `TendstoInDistribution`", and the *Needs:* line (line 4543) has "Mathlib `TendstoInDistribution`", while the Layer 2 Dependencies list gives `MeasureTheory.TendstoInDistribution` and `ProbabilityTheory.gaussianReal` in full. Would write the full names in the unit as well.

## N02 — Text of `main`: the tame character is not where the Tau Ceti contract says

The contract paragraph on tame and totally ramified extensions (line 16918) lists `TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean` and names `TauCeti.tameCharacter`. At the pin the tame character is `TauCeti.IsLocalRing.tameCharacter` in `TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.lean`. Would add that file to the list and the namespace to the name. For a separate pull request: the line is `main`'s.

## N03 — Untouched text: §7.26 (line 14353) does not say that the comparison with AA.3.4 uses the same basis of D

"left multiplication in an F-basis of D embeds SL₁(D) in `GL_n`, n=d², as a closed subgroup equal to the norm-one group SL₁(D) of AdelicAlgebraicGroups AA.3.4": in another basis the image is a `GL_n(F)`-conjugate of that subgroup, not equal to it. Would say "in the F-basis in which AA.3.4 takes its left regular `GL_n`". For a separate pull request.

## Previous findings

The previous review, of `a1addea`, raised no finding (no R-numbered remark) and no small correction. Its format notes:

- N01 (namespaces in §2.85) — not repaired: "Mathlib's `TendstoInDistribution` along `atTop`" at line 4529 and "Mathlib `TendstoInDistribution`" at line 4543 (N01 above).
- N02 (tame character, text of `main`) — not repaired: line 16918 still names `TauCeti.tameCharacter` (N02 above).
- N03 (§7.26, untouched text) — not repaired: the sentence is as quoted in N03 above.

## Verified sound

### Adversarial table

The folder's diff since `a1addea` is empty, so it changes no statement; the row is for the statement the description's dependency sentence cites.

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| §2.85 with §2.82 and §2.84(b), as the description's "§2.85 on MathematicalStatisticsAsymptotic §1.2" cites it (4527–4543) | n=4: G_4 = 1+11x+11x²+x³ = (x+1)(x²+10x+1), ρ = 1, 5 ∓ 2√6; p = 1/2, 0.9082, 0.0918; Σp = 3/2 = (n−1)/2; Σp(1−p) = 1/4 + 1/12 + 1/12 = 5/12 = (n+1)/12; Σq²A = 64 = 4!·32/12 | holds |
| Description: "Each is a new unit at the end of its layer, with an identifier the README did not use" | Head: §2.81 is followed by §§2.82–2.85, then Layer 2's Examples; merge base has no heading 2.82–2.85; 89 insertions, 0 deletions | true of this folder |
| Description, sources note: a new unit cites only a locator a README already gave (nine exceptions, none here) | §2.84 cites Stanley, Exercises 1.49, 1.50(a)–(b), p. 124, solutions p. 177; the merge base's §2.56 (line 3841) gives the same locators; §§2.82, 2.83, 2.85 have no source line | true of this folder |
| Description: the four Eulerian gap declarations of MordellLawrenceVenkateshPartII are among the 78 | Merge base: `gap:eulerian-descent-variance`, `-row-log-concavity`, `-central-limit`, `gap:log-concave-convolution`; head: §§8.3, 8.8 cite §§2.82–2.85; slugs removed in that README: 9 = 5 named + 4 | agrees |

The rows of the previous review, of `a1addea`, for the untouched statements stand as in that review.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.85 (unchanged since `a1addea`) | MathematicalStatisticsAsymptotic §1.2 | yes, on `main`; this pull request does not change that folder | yes: `tendstoInDistribution_sum_of_lindeberg`, varying spaces, `Fin (m n)` summands, limit `multivariateGaussian 0 S` | used at k = 1, S = (1/12) |

### Counts

- Source locators checked against the text: none new. The seeded targets (0.1, 1.62, 2.61, 3.39, 4.8, 4.10, 4.21, 4.22, 4.48, 4.102, 6.7, 6.57, 7.22, 7.86, 7.104) lie outside the changed passages (there are none) and what they cite; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.IsLocalRing.tameCharacter` (TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.lean).
- Cross-roadmap citations resolved: MathematicalStatisticsAsymptotic §1.2 and its `Suggested.lean` declaration (on `main`, untouched by this pull request); MordellLawrenceVenkateshPartII §§8.3, 8.8, Layer 8 Dependencies and its supplier paragraph cite §§2.82–2.85 at this head.
- Record: against `main` the folder gains 89 README lines and loses none; 8 layers at the merge base, none removed or retitled; no Lean declaration changes; the head merges with `main` without conflict.
- Dependency check, verbatim: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head; the note on the bare `import Mathlib` is no remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean`: 45 `sorry` warnings, two `#check` outputs, no error, no `set_option`. The file is unchanged, so no signature changed and no one-tactic probe applies.
- Pull request text: the title and the quoted part of the description were read against the head; for this folder they claim only new units at the end of a layer, Dependencies and supplier-contract lines, and no changed statement, which is what the diff shows. Counting `gap:` slugs removed per README against the merge base gives 85 over 31 READMEs, of which 7 are in three READMEs of the RiemannHypothesisForDirichletLFunctions family that carry no supplier contract of their own at the merge base (they describe other roadmaps' gaps), leaving 78 as the title says. The table row "ClassicalArithmeticCompletion | §§2.82–2.85" and the new dependency "ClassicalArithmeticCompletion §2.85 on MathematicalStatisticsAsymptotic §1.2" agree with the head.

Overlap check: read AnalyticNumberTheoryPartI, NumberFieldArithmetic, EffectiveDiophantineMethods (the two vocabulary lists; the results-and-headings list is empty), and by object MathematicalStatisticsAsymptotic and MordellLawrenceVenkateshPartII; nothing shared: Lindeberg–Feller is owned by MathematicalStatisticsAsymptotic §1.2 and cited, the descent moments, the convolution theorem, the Eulerian real zeros and the descent central limit theorem are owned here and cited by MordellLawrenceVenkateshPartII. The one other open pull request that changes this README (a reference-list chore) merges cleanly with this head.

Source independence: changed passages only: none changed since `a1addea`, so 0 passages compared with 0 sources; the previous review's comparison (4 passages with Lawrence–Sawin, none shared) stands. Stanley, the only source the pull request's units cite (1 of 1 new locators), could not be read. Contents not compared: the change adds, removes and reorders no layer.

Research link: §§2.82–2.85 supply the Eulerian second-moment, log-concavity and normal-limit inputs of Lawrence–Sawin, Appendix A, Lemmas A.2–A.3 (Annals of Mathematics 2025), and of Lawrence–Venkatesh's Lemma 10.3 as MordellLawrenceVenkateshPartII §§8.3 and 8.8 cite it. Rests on Lawrence–Sawin (read by the previous review) and on the consumer's README.

## Not verifiable

- Stanley, *Enumerative Combinatorics, Volume 1*, second edition: Exercises 1.49 and 1.50(a)–(b), p. 124, with solutions p. 177 (§2.84). No copy the sources service accepts is held; the README's link is not classified as an author's page.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md` line 17070 links math.mit.edu/~rstan/ec/ec1.pdf as "the author's posted PDF"; the sources service does not classify that URL as an author's page, so whether it may be read is a human's call.
- **Not tested.** Stanley, the only source the pull request's units cite (§2.84), could not be read: the locator and the wording of §2.84's source sentence were not compared with it.
