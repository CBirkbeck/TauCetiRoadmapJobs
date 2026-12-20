# Review of ExactSequencesOfTensorCategories (pull request #6942 at f606d02)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: the squared-dimension fact of 2.3 now carries the weak-integrality hypothesis and the locator [ENO2] Theorem 2.11(i), which reads as cited, and 5.1 says why its use meets the hypothesis. There are two small corrections (the pull request's description is written for the previous head; `metadata.toml` lacks the core key) and one format note, none blocking. For the human reviewers there is one fact about the merge order, no question of scope.

## C01 — The description is written for the previous head

The description's section "Validation at `831aae8`" gives the unresolved supplier references as "README lines 288, 375, 423, 425"; at this head they are lines 294, 380, 431 and 433. The SHA-256 it gives for `Suggested.lean` (`c22d8353…`) is not that of the file at this head (`8849fa75…`). Its list of sources ends with [ENO] and leaves out the source this head adds, Etingof–Nikshych–Ostrik, *Weakly group-theoretical and solvable fusion categories*, arXiv:0809.3031v2 ([ENO2]), which now carries the second fact of 2.3. Updating the head, the four line numbers and the hash, and adding the [ENO2] entry, would make it right.

## C02 — `metadata.toml` has no `core = true`

The file holds only `topic = "math.QA"`. The roadmap is algebra (tensor and fusion categories), and its neighbours on main with the same topic (ConcreteFusionCategories, TensorMoritaAndCentres, BraidedFusionAndModularData) each have `core = true` after the topic; without the key the roadmap is passed over by whoever chooses among core roadmaps. Add the line `core = true`.

## N01 — Two docstrings still say the body is unfinished

In `Suggested.lean` the docstrings of `frobeniusPerronGlobalDim_exactness_criterion` (line 227, "the body is unfinished") and `braided_oddSquarefree_equiv_fdRep` (lines 244–245, "The body is an unfinished headline target") keep the wording that the third headline's docstring replaced by "The proof carries a `sorry`"; the same wording would serve here, or nothing.

## Previous findings

- R01 — repaired: "in a weakly integral nondegenerate braided fusion category `C` the ratio `FPdim(C)/FPdim(X)²` is an integer for every simple `X` ([ENO2] Theorem 2.11(i))", with the Fibonacci control; 5.1 states that the modular quotient is weakly integral.

The earlier small corrections and format notes: C01 applied ("[BLV] §§2.6–2.7", and the References entry says the arXiv v2 has no numbered definition); C02 applied by the docstring and by README 1.1, which now say the Lean statement is the semisimplicity half; N01 applied but for the two docstrings above (N01 of this report); N02 applied (1.1 and 5.1 name both declarations).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3 second fact (changed) | Fibonacci; `Z(C)` for integral `C`; ENO2 line 353–355 | Fib: `(5+√5)/2 ÷ (3+√5)/2 = (5+√5)(3−√5)/4 = (5−√5)/2 ≈ 1.38`, excluded by the hypothesis; source: weakly integral, nondegenerate, ratio in ℤ | agrees with source | none |
| 2.3 use on `Z(C)` (changed) | `C` integral | forgetful `Z(C)→C` preserves FPdim, so simples of `Z(C)` have integer dimension; `FPdim Z(C) = FPdim(C)²` integer | hypothesis met | none |
| 5.1 use of the 2.3 fact (changed) | `FPdim = 15`; `FPdim = 3` | quotient has odd integer FPdim, so weakly integral; 15: `FPdim(X)² ∈ {1,3,5,15}` dividing, integrality of `FPdim(X)` leaves 1 | hypothesis met; pointed | none |
| 5.1 pseudo-unitarity sentence (changed) | BraidedFusionAndModularData §4.2 at its open head | it states: over ℂ a weakly integral fusion category is pseudo-unitary, with PivotalSpherical §6.3 | supplier states what is used | none |
| 1.1 Corollary 4.16 and its Lean form (changed) | pin definition; README sentence | Lean concludes every object a finite biproduct of simples; README now says finiteness of simple classes is not in that conclusion | README and Lean agree | none |
| 1.2 definition parenthesis and Check (changed wording) | `Vec_{D₄}`, centre `Z`, reflection `H` | kernels are `Vec_N`, `N` normal; `H` not normal though `Vec_H ≃ Vec_Z` | Check true as shortened | none |
| 2.0 Hopf monad locator (changed) | [BLV] v2 | fusion operators §2.6, Hopf monads §2.7 (read at the previous head) | locator right | none |
| 4.1 Check (changed wording) | `A=B=Rep(C₂)`, `C=Vec` | relative kernel `A`, `2 = 2·1`; absolute kernel `Vec` | Check true as shortened | none |

The rows for the untouched statements stand as in the previous review, of `831aae8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FiniteTensorAndExactModuleCategories §0.5 | yes, main | yes | |
| 1.1 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | |
| 2.0 | FiniteTensorAndExactModuleCategories §0.3 | yes, main | yes | |
| 2.0 | NonsymmetricTannakaReconstruction Layer 0 | yes, main | yes | |
| 2.2 | TensorMoritaAndCentres §3.1 | yes, main | yes | |
| 2.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, main | yes | |
| 2.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes, main | yes | |
| 2.3 | FusionArithmeticAndLifting §0.3 | yes, open pull request adding the roadmap | yes (weak integrality, field of definition) | the squared-dimension fact is proved in 2.3 itself, from [ENO2] |
| 2.3 | TensorGroupActionsAndEquivariantization §1.1 | yes, main | yes | |
| 4.1 | FiniteTensorAndExactModuleCategories §§0.4–0.5, 2.1–2.2 | yes, main | yes | |
| 4.1 | TensorMoritaAndCentres §§2.1–2.4 | §§2.1–2.2 main; §§2.3–2.4 in the open revision the description names | yes, in the semisimple case | |
| 5.1 | PivotalSpherical §6.3 | yes, main | yes | |
| 5.1 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 4.2 | §4.2 in the open revision the description names | yes (read this round) | |
| 5.1 | TensorGroupActionsAndEquivariantization §3.2 | yes, main | yes | |
| 5.1 | FusionArithmeticAndLifting §0.3 | yes, open | yes (field of definition, embedding in ℂ, descent) | |
| 5.1 | ConcreteFusionCategories §2.1 | yes, main | yes | |
| 5.1 | TannakianCategories §4.4 | yes, main | yes | |
| 5.1 | NonsymmetricTannakaReconstruction Layer 0, §§2.2–2.4, 3.2 | yes, main | yes | |

- Source locators checked against the text this round: 1, the new one, [ENO2] Theorem 2.11(i) (ENO2 lines 353–355: weakly integral, nondegenerate braided, the ratio an integer; attributed to [EG1] Lemma 1.2 and [ENO] Propositions 8.23, 8.24, 8.27, as the References entry says). The other changed locators ([BLV] §§2.6–2.7, [BN1] Propositions 5.17, 3.6, Corollary 4.16, [BN2] proof of Theorem 6.2) were read at the previous head and are cited as then found.
- Library declarations opened at the pin: none new; no Lean statement changed, only the module docstring and one declaration docstring.
- Cross-roadmap citations resolved: 18 rows above, all found; the sections of the three roadmaps not on main were read at their open heads (`FusionArithmeticAndLifting` §0.3, `BraidedFusionAndModularData` §4.2 in full; `TensorMoritaAndCentres` §§2.3–2.4 by heading).
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; four UNRESOLVED lines (README lines 294, 380, 431, 433), set aside below.
- Elaboration of `Suggested.lean`: `declaration uses sorry` at the three headline theorems, no other message. No `set_option`, no `lemma`, no machine path.
- No change outside the roadmap folder. The Layer 5 heading was renamed with its id and subject kept; the roadmap is not on main and no roadmap, on main or open, links to the old anchor.
- Step 0: the diff adds no section and no target; the one source it adds, [ENO2], is refereed (Advances in Mathematics 226 (2011)) and carries a repair the previous review asked for.

Overlap check: unchanged from the previous review (read WeaklyGroupTheoreticalCompositionSeries, FusionArithmeticAndLifting, BraidedFusionWittAndCores, ConcreteFusionCategories, TensorFibreFunctorsAndReconstruction, FusionExtensionsAndBrauerPicard); the change adds one shared object to weigh, the squared-simple-dimension integrality for weakly integral nondegenerate braided categories: FusionArithmeticAndLifting §§0.3–0.4 state the module-category and nilpotent ratios, not this one, so 2.3 is its owner.

Source independence: changed passages only: 3 passages compared with 2 sources ([ENO2] Theorem 2.11(i) against 2.3 and the References entry; [BLV] §§2.6–2.7 against 2.0), none shared beyond the formula `FPdim(C)/FPdim(X)²`; largest share [BN1], as before; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The targets are the main results of Bruguières–Natale (2011, 2014) and Etingof–Gelaki (2017); normal functors and kernels are the language of the Jordan–Hölder theory for fusion categories that the open roadmap WeaklyGroupTheoreticalCompositionSeries consumes. Rests on the README's sources and that roadmap's supplier list.

Scope: mainstream mathematics — headline targets are stated in Bruguières–Natale, Int. Math. Res. Not. 2011, and J. Math. Soc. Japan 66 (2014) 257–287, Etingof–Gelaki, Adv. Math. 308 (2017) 1187–1208, and Natale, Int. Math. Res. Not. 2006; the first three venues were verified from Crossref records in an earlier review, Natale's is as the README and [BN1]'s bibliography give it. None of the cited authors is the pull request's author.

## Not verifiable

- The journal version of [ENO2] (Advances in Mathematics 226 (2011), 176–205): the locator was checked in arXiv v2, the version the README says it cites; the venue is as the README gives it.
- `TensorMoritaAndCentres` §§2.3–2.4, `BraidedFusionAndModularData` §4.2 and `FusionArithmeticAndLifting` §0.3 were read at the heads of their open pull requests; main does not have them.

Automatic checks set aside as false positives: the section check reports four citations as unresolved; each is a section of one of the three roadmaps whose open pull requests the description declares as dependencies, and each exists at that head and states what is used, so the lines record the merge order and no defect of the text.

## Source issues

- none

## For the human reviewers

- Four *Needs* citations (README lines 294, 380, 431, 433) resolve only at the heads of open pull requests #6418 and #6631, which the description names; this folder cannot merge before them.
