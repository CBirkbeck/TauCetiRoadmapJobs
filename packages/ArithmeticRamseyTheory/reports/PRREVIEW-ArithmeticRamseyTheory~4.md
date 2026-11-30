# Review of ArithmeticRamseyTheory (pull request #3218 at d950df0)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, and the title and description, read sentence by sentence against this head, say nothing the head contradicts and leave out no change a reader must know of. There is one small correction (the description writes the recursion of Layer 3 with an undefined `D`, which the head proves for the row-monochromatic number only) and two format notes carried over, none blocking. Three points remain for the human reviewers.

## C01 — The description's recursion `D(m+1) ≤ c·W(2mp·D(m)+1)` does not say which of the two numbers `D` is

The description's line for Layer 3 reads "row-monochromatic and monochromatic numbers, the recursion `D(m+1) ≤ c·W(2mp·D(m)+1)`, Brauer's theorem". A reader takes `D` for Deuber's number, the monochromatic one, and the head states no such recursion for it. In 3.2 (README lines 254–257, `mpcRowMonoNumber_succ_le` in `Suggested.lean` line 159) the recursion is for the row-monochromatic number; the monochromatic number is bounded separately in 3.3 by pigeonhole, `mpcNumber m p c κ ≤ mpcRowMonoNumber (Nat.card κ · m + 1) p c κ` (README line 281). Text that would be right: "row-monochromatic numbers `D'` with the recursion `D'(m+1) ≤ c·W(2mp·D'(m)+1)`, monochromatic numbers bounded by `D'(rm+1)` for `r` colours, Brauer's theorem".

## N01 — Names in code font that `Suggested.lean` does not declare

`hjNumber_congr`, `vdWNumber_congr`, `mpcSet_smul`, `mpcRowMonoNumber_one` and `columnsCondition_iff_exists_le_card` are in code font in the README and declared nowhere; the Conventions say such a name is a proposed name of a README target. Writing them as prose ("a lemma we call …") would let a reader tell a proposal from a declaration without the convention.

## N02 — Auxiliary lemmas remain in `Suggested.lean`

`vdWNumber_two`, `mpcSet_comp_orderEmbedding`, `lt_of_mpcSet_pos`, `finsetSum_mem_mpcRow`, `IsFinUnionsBound.mono` and `orderedProd_biUnion` are API rather than headlines and would sit as well in the README alone.

## Previous findings

- N01 — not repaired: the five names remain in code font and undeclared (N01 above; form only).
- N02 — not repaired: the six auxiliary lemmas remain in `Suggested.lean` (N02 above; form only).

The previous report had no finding (R) and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 recursion, `mpcRowMonoNumber (m+1) p c κ ≤ c · vdWNumber (2 m p M + 1) κ` (the description's `D(m+1) ≤ c·W(2mp·D(m)+1)`) | `m = p = c = 1`, `κ = Fin 2`; `m = 0`; `p = 0` | `M = 1`; right side `1 · vdWNumber 3 (Fin 2) = 9` (brute force); left side `9` (a row-monochromatic `(2,1,1)`-set is a 3-term progression with `x₂` in range); `m = 0`: `c ≤ c · vdWNumber 1 = c`; `p = 0`: `c ≤ c` | true, with equality in all three | none in the folder; C01 for the description |
| 3.3 `mpcNumber 2 1 1 (Fin 2) = 17` (description: "`(2,1,1)`-set numbers `9` and `17`") | all 2-colourings of `{1, …, n}`, `n ≤ 17` | least `n` with `{x₁ − x₂, x₁, x₁ + x₂, x₂}` monochromatic: `17`; bound of 3.3 is `mpcRowMonoNumber 5 1 1 (Fin 2) ≥ 17` | agrees | none |
| 4.1 `folkmanNumber 2 (Fin 2) = 9`, `folkmanNumber 2 (Fin 1) = 3` (description: "Folkman numbers `3` and `9`") | all 2-colourings of `{1, …, n}`, `n ≤ 9`; one colour | distinct `x, y` with `x, y, x + y` of one colour: least `n = 9`; one colour: `1, 2, 3`, so `3` | agrees | none |
| 2.2 `vdWNumber 3 (Fin 2) = 9` (description: "`vdW(3, 2) = 9`") | all 2-colourings of `{1, …, n}`, `n ≤ 9` | least `n = 9`; `1,2,5,6 / 3,4,7,8` avoids on `{1, …, 8}` | agrees | none |
| 5.4 single equation, nonempty set of variables (description: "needs a nonempty set of variables") | `κ` empty; `a = (0, 1)` | empty matrix: partition regular, no nonempty `I`, so the iff fails without `[Nonempty κ]`; the Lean statement (line 335) has `[Nonempty κ]` and `∀ i, a i ≠ 0` | description and head agree | none |

The rows of the previous reviews, of `d950df0` and `7903478`, stand for the statements not listed here: the folder has not changed since `d950df0`.

- Description read against the head, sentence by sentence: the five layer lines against README Layers 1–5; the four boundary lines against Scope and ownership (README lines 548–591); the pins `1b1ccf4b` and `2fd255d` against the manifest; the topic `math.CO` against `metadata.toml`; the Provenance sentence against README lines 627–633; the list of sources cited without locators against References. One imprecision (C01); no contradiction; no supplier, section or declaration change left unstated (the pull request adds the roadmap; 33 headings and 48 declarations added, none removed).
- The pull request is no longer a draft, and its description no longer says that a read-through is pending; the earlier status point for the human reviewers is dropped.
- Source locators: none checked at this round; the folder is unchanged and the description adds none.
- Library declarations: none newly cited.
- Cross-roadmap citations: the description names RamseyNumbers 2.1, 2.2, 6.1 (on main) and SidonSetsAndLinearEquations (still an open pull request, named as a neighbour, not a supplier); both as the README has them.
- Elaboration: `Suggested.lean` elaborates with 34 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed, on five names in code font that are not declared (N01); it is real and is form. No file is changed outside the folder.

Overlap check: read RamseyNumbers, SidonSetsAndLinearEquations, LovaszLocalLemma; nothing shared (as in the previous review; the folder is unchanged, no other open pull request changes this roadmap, and no cited id is dropped).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share chua2017, 19 of 22 locators; no layer added, removed or reordered, so the comparison of contents of the earlier review stands: independent.

Research link: Layers 1 and 4 (simultaneous Ramsey, Folkman) are the inputs of Alweiss (2023), monochromatic sums and products over ℚ, toward Hindman's 1979 question; Layers 3 and 5 are Deuber's (1973) `(m, p, c)`-sets and Rado's (1933) theorem. Rests on the README and on alweiss2023 lines 617–651.

## Not verifiable

- "`check_roadmap_topics.py` passes" (description): the script is in the repository, and was not run at this round; `metadata.toml` has `topic = "math.CO"`, as the description says.
- "Page locators were checked against D. Chua's notes … and Sanders" (description): a statement about the author's own check; the locators themselves were read in the earlier reviews and are unchanged.
- Graham–Rothschild–Spencer, Rado 1933 and 1970, Deuber 1973, Brauer 1928, van der Waerden 1927, Hindman 1979: named for attribution, with no theorem locator; not fetched.
- The openai/math file named under Provenance (`OAI/Analysis/MarkovType/FiniteRamsey.lean` at `adc7f124`): not compared with 1.2 and 1.3, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- **Scope.** 19 of the 22 locators point into chua2017, unpublished notes of a 2017 Cambridge lecture course whose first page says the lecturer has not endorsed them; the refereed sources (Graham–Rothschild–Spencer, Rado, Deuber) are named without locators.
- **Licence.** chua2017 is the note-taker's copy of B. P. Narayanan's lectures, on the note-taker's page; the sources service did not accept that page at the previous round. Whether it is a legal source is yours to decide.
- **Licence.** README Provenance and the description say 1.2 and 1.3 were formalised in openai/math (Apache-2.0, `adc7f124`); that repository was not read, so agreement of names and statements with it was not tested.
