# Review of ClassicalArithmeticCompletion (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 87 lines changed since `efa4dca`. The previous review had no finding; its three small corrections are repaired (the supplier contract for MathematicalStatisticsAsymptotic §1.2 now exists and matches that roadmap's statement, §§2.83 and 2.85 say that their proofs are complete here, the description's two sentences are corrected) and so is its note on subscripts. The remaining changed lines come from the merge of `main` and follow the library pins (`Submodule.IsFullLattice`, two Tau Ceti file paths, one supplier declaration name); each was checked at the pin. Accepted with no finding and no small correction; three format notes, two of them on text this pull request does not change. The human reviewers have the same licence question and untested source as before.

## N01 — §2.85 still names two Mathlib declarations without their namespaces

The statement (line 4529) has "Mathlib's `gaussianReal 0 (1/12)`" and "Mathlib's `TendstoInDistribution`", and the *Needs:* line (line 4543) has "Mathlib `TendstoInDistribution`", while the Layer 2 Dependencies list now gives `MeasureTheory.TendstoInDistribution` and `ProbabilityTheory.gaussianReal` in full. Would write the full names in the unit as well.

## N02 — Text of `main`: the tame character is not where the Tau Ceti contract says

The contract paragraph on tame and totally ramified extensions (line 16918) lists `TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean` and names `TauCeti.tameCharacter`. At the pin that file has `TauCeti.IsLocalRing.ramificationGroup`, but the tame character is `TauCeti.IsLocalRing.tameCharacter` in `TauCeti/RingTheory/LocalRing/RamificationGroup/Graded.lean`. Would add that file to the list and the namespace to the name. For a separate pull request: the line is `main`'s.

## N03 — Untouched text: §7.26 (line 14353) does not say that the comparison with AA.3.4 uses the same basis of D

"left multiplication in an F-basis of D embeds SL₁(D) in `GL_n`, n=d², as a closed subgroup equal to the norm-one group SL₁(D) of AdelicAlgebraicGroups AA.3.4": in another basis the image is a `GL_n(F)`-conjugate of that subgroup, not equal to it. Would say "in the F-basis in which AA.3.4 takes its left regular `GL_n`". For a separate pull request.

## Previous findings

The previous review, of `efa4dca`, raised no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: "### From TauCetiRoadmap.MathematicalStatisticsAsymptotic, §1.2 … Section 2.85 uses it at k = 1 … with S the 1 × 1 matrix (1/12)"; Layer 2's Dependencies list names the supplier and the five Mathlib inputs.
- C02 — repaired: §2.83 "The proof below is complete and elementary"; §2.85 "The proof below is complete: beyond this layer and Mathlib it uses only the Lindeberg–Feller theorem of MathematicalStatisticsAsymptotic §1.2."
- C03 — repaired: the description now reads "and, in some suppliers, lines naming the roadmaps that consume the new units", and the sentence on units without a source line is no longer in it.
- N01 (subscripts with braces outside code spans) — repaired: `a_{k+1}/a_k`, `(r, s) ↦ a_{r−s}`, `G_{n+1}`, `r_{n−1}`, `B_{n,i}`, `Y_{n,i}` are in code spans.
- N02 (namespace of `TendstoInDistribution`) — partly repaired: the Dependencies list has the full names, the unit does not (N01 above).
- N03 (§7.26, untouched text) — not repaired: the sentence is as quoted in N03 above.

## Verified sound

### Adversarial table

| Statement (line) | Instances and values computed on each side | Result |
|---|---|---|
| Contract for MathematicalStatisticsAsymptotic §1.2 (16994–16996) | Supplier's `tendstoInDistribution_sum_of_lindeberg`: spaces `Ωn n` varying, `Fin (m n)` summands, measurable, independent, `MemLp 2`, mean 0, covariance sum → S, Lindeberg; limit `multivariateGaussian 0 S`. Contract lists the same seven | agrees |
| §2.85 as an instance of the contract at k = 1 (4529–4535) | n=3: ρ = 2 ∓ √3, p = 1/(3 ∓ √3) ≈ 0.7887, 0.2113; Σp = 1 = (n−1)/2; Σp(1−p) = 1/3 = (n+1)/12; variance sum over n: 1/9, tending to 1/12; summands ≤ 1/√n | holds |
| §2.85 "the proof below is complete" (4531) | inputs: §2.84(b), §2.39(a), §2.82, Lindeberg–Feller, and the portmanteau step, in Mathlib (`MeasureTheory/Measure/Portmanteau.lean`) | true |
| §2.83 "complete and elementary" (4489) with its proof | minor on rows k, k+1, columns 0, 1 of (r, s) ↦ a_(r−s): `c_k² − c_(k−1)·c_(k+1)`; (1,2,1)∗(1,1) = (1,3,3,1), 9 ≥ 3; (1,0,0,1)∗(1,1) = (1,1,0,1,1), 0 < 1 | holds |
| §7.0, §7.4 lattices as `Submodule.IsFullLattice` (13524, 13670, 13688) | pin: `IsLattice` = finitely generated + independence transfer, not full; `IsFullLattice` adds `span A M = ⊤`. ℤ ⊕ 0 ⊆ ℚ²: `IsLattice`, not spanning; 2ℤ ⊆ ℚ: full | the new name is the README's notion |
| §2.39 (sampled; cited by §§2.84–2.85) | (c) n=2, q=0: A(3,1) = 4 = 2·1 + 2·1; (e) n=3: 2³ − 3 − 1 = 4; row 5 sums to 120. Lawrence–Sawin Lemmas C.1–C.2 (p. 116), A.6 (p. 92), Appendix B opening (p. 93) say what is attributed | holds; locators right |

The rows of the previous review, of `efa4dca`, for the statements of §§2.82–2.85 stand: the change since then alters no statement.

### Counts

- Source locators checked against the text: 4, all of §2.39 in Lawrence–Sawin (lawrence-sawin lines 5744–5778, 4321–4325, 4329–4335; printed pp. 116, 92, 93). The other seeded targets (2.25, 2.51, 3.40, 4.2, 4.17, 4.67, 4.80, 6.19, 6.22, 6.46, 7.54, 7.80, 7.112, 7.122) lie outside the changed passages and what they cite; the README flags no locator as unverified.
- Library declarations opened at the pin: `Submodule.IsFullLattice` (Mathlib/Algebra/Module/Lattice/Full.lean), `Submodule.IsLattice` (Mathlib/Algebra/Module/Lattice/Basic.lean), `TauCeti.teichmuller` and `TauCeti.residue_teichmuller` (TauCeti/RingTheory/Henselian/Teichmuller/Basic.lean), `TauCeti.IsLocalRing.ramificationGroup` (TauCeti/RingTheory/LocalRing/RamificationGroup/Basic.lean), `TauCeti.IsLocalRing.tameCharacter` (…/RamificationGroup/Graded.lean), `adicCompletionIntegersSemilocalEquiv` (TauCeti/RingTheory/DedekindDomain/AdicValuation/Semilocal.lean), the portmanteau theorem (Mathlib/MeasureTheory/Measure/Portmanteau.lean).
- Cross-roadmap citations resolved: MathematicalStatisticsAsymptotic §1.2 and its `Suggested.lean` declaration, on `main`, namespace `TauCetiRoadmap.MathematicalStatisticsAsymptotic`, not changed by this pull request and not citing this roadmap; NumberFieldArithmetic layer 5 names `adicCompletionIntegersSemilocalEquiv`; MordellLawrenceVenkateshPartII cites §§2.82–2.85 at this head.
- Record: against `main` the folder gains 89 lines of README and loses none; 8 layers at the merge base, none removed or retitled; no Lean declaration changes. The lines on `IsFullLattice`, the two Tau Ceti paths and the semilocal equivalence, and `PROGRESS.md` and `STATUS.md`, are `main`'s, brought in by the merge. Nothing outside `TauCetiRoadmap/` changes.
- Dependency check, verbatim: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head; the note on the bare `import Mathlib` is no remark.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ClassicalArithmeticCompletion/Suggested.lean`: 45 `sorry` warnings, two `#check` outputs, no error, no `set_option`. The file is unchanged since `efa4dca`, so no signature changed and no one-tactic probe applies.
- Pull request text: the title, the row "ClassicalArithmeticCompletion | §§2.82–2.85" and the dependency "ClassicalArithmeticCompletion §2.85 on MathematicalStatisticsAsymptotic §1.2" agree with the head; the new contract subsection is covered by the sentence on supplier contracts.

Overlap check: read AnalyticNumberTheoryPartI, NumberFieldArithmetic, EffectiveDiophantineMethods (the two vocabulary lists; the results-and-headings list is empty), and by object MathematicalStatisticsAsymptotic and MordellLawrenceVenkateshPartII; nothing shared: Lindeberg–Feller is owned by MathematicalStatisticsAsymptotic §1.2 and cited, the descent moments, the convolution theorem, the Eulerian real zeros and the descent central limit theorem are owned here and cited by MordellLawrenceVenkateshPartII. The one other open pull request that changes this README (a reference-list chore) merges cleanly with this head.

Source independence: changed passages only: 4 passages compared (the two "proof is complete" sentences, the new contract paragraph, the §2.39 source sentences) with 1 source, Lawrence–Sawin Appendices A–C (pp. 92–93, 116), none shared. Stanley, the only source the pull request's units cite (1 of 1 new locators), could not be read. Contents not compared: the change adds, removes and reorders no layer.

Research link: §§2.82–2.85 supply the Eulerian second-moment, log-concavity and normal-limit inputs of Lawrence–Sawin, Appendix A, Lemmas A.2–A.3 (Annals of Mathematics 2025), and of Lawrence–Venkatesh's Lemma 10.3 as MordellLawrenceVenkateshPartII §§8.3 and 8.8 cite it. Rests on Lawrence–Sawin (read) and on the consumer's README.

## Not verifiable

- Stanley, *Enumerative Combinatorics, Volume 1*, second edition: Exercises 1.49 and 1.50(a)–(b), p. 124, with solutions p. 177 (§2.84), and §1.4, Propositions 1.4.3–1.4.4, (1.37)–(1.39), p. 40 (§2.39). No copy the sources service accepts is held; the README's link is not classified as an author's page.

## Source issues

- **Misprint** in lawrence-sawin at Appendix A, the paragraph proving (9), p. 90: the source says the Eulerian numbers approximate a normal law of variance √n/12; it should be variance (n+1)/12, standard deviation about √(n/12); affects nothing.
- **Error** in johnson-goldschmidt at Definition 1.1 with Theorem 1.4, pp. 1–2 (arXiv:math/0502548): the source defines log-concavity by the quadratic inequality alone and says convolutions of log-concave sequences are log-concave; it should also require no internal zeros, since (1,0,0,1)∗(1,1) = (1,1,0,1,1) fails; affects a stated result.

## For the human reviewers

- **Licence.** `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md` line 17070 links math.mit.edu/~rstan/ec/ec1.pdf as "the author's posted PDF"; the sources service does not classify that URL as an author's page, so whether it may be read is a human's call.
- **Not tested.** Stanley, the only source the pull request's units cite (§2.84), could not be read: the locator and the wording of §2.84's source sentence were not compared with it.
