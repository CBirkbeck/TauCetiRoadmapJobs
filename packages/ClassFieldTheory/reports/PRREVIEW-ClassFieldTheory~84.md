# Review of ClassFieldTheory (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `711d69a`, and this round reads the pull request's title and description as they now stand against the head. They are right: the count of 62 sections in seventeen roadmaps, its split into 38 and 24, and everything said of this folder agree with the head, and the small correction of the previous review is repaired. No finding and no small correction; accepted, with four format notes carried over, none blocking, and nothing left for the human reviewers.

## N01 — Name Tau Ceti's quadratic character of a Galois group

§7.2's reciprocity bullet (line 1085) and §11.3's Galois character (line 1600) compose with "the unique isomorphism" of the Galois group with `{±1}`. Tau Ceti has this map as `Algebra.IsQuadraticExtension.quadraticCharacter` (`TauCeti/FieldTheory/Galois/Basic.lean`); naming it would tell an implementer that it exists.

## N02 — Downstream consumers omits the roadmaps that need §11.3

The sentence added there names FunctionFieldArithmetic §4.11 for §7.2. AnalyticNumberTheoryPartI §§2.7 and 2.17a and IdelicReciprocityCountsAndCyclotomicClassGroups §7.2, which need §11.3 at this head, appear only in §11.3's closing paragraph.

## N03 — Untouched text: `README.md`, Layer 13's Dependencies block

It omits GlobalNumberFields Layer 2, which §13.2's `*Needs:*` line cites, and its last sentence, on the sections that list their own inputs, does not name §§13.2–13.3.

## N04 — Untouched text: `README.md`, §§11.2 and 13.3, Tau Ceti's relative norm of classes

The norm of §13.3 lifts `ClassGroup.relNorm` (`TauCeti/RingTheory/ClassGroup/RelNorm.lean`), which neither section names; naming it would tell an implementer that the descent to ideal classes exists.

## Previous findings

The previous review, of `711d69a`, had no finding. Its remarks:

- C01 — repaired: the description now reads "The 18 sections on the compactifications and their route other than GrossZagierAndArithmeticHeights §6.79" and "The ten roadmaps named in this sentence"; the sentence after it accounts for the later move to Layer A7.
- N01 — not repaired (untouched text): both sections still say "the unique isomorphism"; written again as N01.
- N02 — not repaired (untouched text): Downstream consumers names only FunctionFieldArithmetic §4.11; written again as N02.
- N03 — not repaired (untouched text); written again as N03.
- N04 — not repaired (untouched text); written again as N04.
- N05 — repaired: the bullet on CrystallineCohomology §§CR.6.4–CR.6.5 stands once in the description.

## Verified sound

The diff since `711d69a` changes no statement of this folder; the rows are for §11.3, which the description's table and citations bullet name.

| Statement | Instance | Values computed on each side | Result |
|---|---|---|---|
| §11.3 item 1, triviality on `Fˣ` | `ℚ(√−3)/ℚ`, `x = −1` | `η_∞(−1) = −1`; `η₃(−1) = −1` (−1 is a non-square unit mod 3, ramified); other places 1; product 1 | agrees |
| §11.3 item 1, triviality on `Fˣ` | `ℚ(√−3)/ℚ`, `x = 2` | `η₂(2) = −1` (2 inert, valuation 1); `η₃(2) = −1` (2 ≡ −1 mod 3); `η_∞(2) = 1`; product 1 | agrees |
| §11.3 item 4 | `D = −3`, `ℓ = 2, 7` | `χ_{−3}(2) = −1`, 2 inert; `χ_{−3}(7) = 1`, `7 = (2+√−3)(2−√−3)` split; `χ_{−3}(−1) = −1 = sign D` | agrees |
| §11.3 item 5 | `F = ℚ(√3)`, `E = ℚ(ζ₁₂)` | `E/F` unramified at finite primes; `h(F) = 1`, unit `2+√3` of norm `+1`, so `Cl⁺(F)` has order 2: carries one nontrivial character | agrees |

The rows for the untouched statements stand as in the previous review, of `711d69a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.3 | NumberFieldArithmetic §2.5 | yes (main, Completed) | yes: `artinHomAway` | unchanged line |
| §11.3 | GlobalNumberFields Layers 2, 7, 8, 9, 10 | yes (main, Completed) | yes: moduli and ray class carriers, ray-class dictionary, adele base change, Hecke and ray class characters, `ratModulus` | unchanged line |
| §7.2, §11.3 (prose) | FunctionFieldArithmetic §4.11 | at this head | yes: built from §7.2's local characters; names §11.3 as the number-field case | consumer, not a need |

- Pull request text: the live title and description at head `559db08` read in full against the head. The table's 62 ids each open exactly one heading or label at the head and none on main; the rows sum to 62 in 17 roadmaps, 38 in twelve and 24 in eight; 33 READMEs change, as the description counts; every changed file is a `README.md` or `Suggested.lean` of a folder the description names.
- What the description says of this folder: the table row (7.2, 11.3: the two headings the change adds), the citations bullet (AnalyticNumberTheoryPartI lines 1336, 1344, 1569; IdelicReciprocityCountsAndCyclotomicClassGroups lines 1553, 1568; FunctionFieldArithmeticPartII lines 9102, 9120 for FunctionFieldArithmetic §4.11) and "ClassFieldTheory Layer 11" as a whole-layer citation: all hold. The folder gains no supplier, removes no heading and changes no Lean declaration, so nothing of that kind is left unstated. The count "18" is of the sections as they stood before the move to Layer A7 (23 at this head); the next sentence of the description says so.
- Record check: since `711d69a` the folder changes by 0 lines; against main it adds two headings and removes none; the 12 removed lines are rewrapped or extended lines of Scope, supplier tables and Downstream consumers.
- Files changed outside the folder since `711d69a` (six READMEs and two Lean files of five sibling folders of this pull request): no added or removed line mentions ClassFieldTheory.
- Library declarations opened: `Algebra.IsQuadraticExtension.quadraticCharacter` (`TauCeti/FieldTheory/Galois/Basic.lean`), `ClassGroup.relNorm` (`TauCeti/RingTheory/ClassGroup/RelNorm.lean`), both present at the pin.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): ten `declaration uses sorry` warnings and nothing else; no `set_option`; binders not re-checked since no declaration changed.
- Seeded sample: no sampled target falls in a changed passage, there being none; source locators read this round: 0.

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification; nothing shared. Another open pull request (the one marking the core roadmaps) also changes this folder and merges cleanly with this head.

Source independence: changed passages only; the folder has none since `711d69a`, so 0 passages were compared with 0 sources. Largest share: Milne's notes on class field theory, as in the previous review. Contents not compared again: no layer was added, removed or reordered.

Research link: §11.3 is the quadratic idele class character that AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F·L(s, η)`; item 5 matches §13.3, the input that Andreatta, Goren, Howard and Madapusi Pera (2018) use toward the averaged Colmez conjecture. This rests on the README and on agmp.

## Not verifiable

- The description's statements about how the work was checked (who read which section, the tree-wide counts of sections and unresolved references) are not statements about this folder at the head and were not checked.

## Source issues

- none

## For the human reviewers

- none
