# Review of CohomologyComparisons (pull request #6510 at 7e15d3b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `39a3c85`, and a check of the pull request's title and description against this head. Accepted with no finding: the two sentences of §6.4a and of Scope and ownership now list the cycle classes and the dlog first class on smooth proper varieties, as §§6.6–6.7 use them, and the description's sentences on §§6.4a, 6.8 and 6.16a agree with the head. The two suppliers that changed since the last review, CrystallineCohomology §CR.3.6 and EtaleDualityAndPerverseSheaves §1.4, still state what §6.8 and §6.16a use. No small correction; three format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — The second Check of §6.16a tests nothing about the comparison

The Check at line 1406 restates the hypothesis `ℓ≠char k` of MotivesAndAlgebraicCycles §2.7; every choice of `τ` passes it. One that could fail pins the direction of `τ`: on `P¹`, in §6.5's scalar model `a=2`, the twisted point class has trace 1 on both sides for `τ=a⁻¹` and trace 4 for `τ=a`.

## N02 — The module docstring of `Suggested.lean` does not name §6.16a among the statements that are not statable

Line 26 lists "§§6.4–6.8, 6.16". It could add §6.16a, which needs the two realizations and `NormalizedComparison` of MotivesAndAlgebraicCycles, none of which exists at the pins.

## N03 — Untouched text: README, stray full stops and missing blank lines

Lines 189, 609, 710 and 767 consist of a single "."; several headings (for example at lines 190, 610, 711 and 768) have no blank line before them. For a separate pull request.

## Previous findings

The previous report had no finding (no R01); its small corrections and format notes are accounted for here.

- C01 — repaired: §6.4a (line 1203) now reads "the cycle classes and the dlog first class on such `X`"; Scope and ownership (line 1426) reads "the de Rham trace, pairing, first Chern class, cycle classes and Gysin maps".
- C02 — repaired: the description now says "the compatibilities of §§6.4–6.6", states §6.16a over a complete discretely valued `K` of characteristic zero with perfect residue field, and says of §6.8 "its citation of Layer CR.3 stays".
- N01 — not repaired: the Check at line 1406 is unchanged; repeated above.
- N02 — not repaired: `Suggested.lean` line 26 still lists "§§6.4–6.8, 6.16"; repeated above.
- N03 — not repaired: lines 189, 609, 710, 767 are still a single "."; repeated above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 6.4a list of added targets (changed) | smooth proper non-projective `X`; smooth projective `X` | §6.6 uses `cl_dR(Z)`, §6.7 dlog `c₁(L)` on smooth proper `X`; list now names both; second paragraph of 6.4a constructs both; MAAC §2.6 projective only | list complete, consistent with 6.4a's own targets | none |
| Scope sentence on §6.4a (changed) | same five objects against 6.4a | trace, pairing, first class, cycle classes, Gysin: each a target of 6.4a for smooth proper `X`; MAAC §2.6 owns the projective case | true | none |
| 6.4a sign convention (cited by the changed sentence) | `P¹`; `(Tr,c₁)`, `(−Tr,−c₁)` | `1·1=1`, `(−1)(−1)=1`; MAAC §2.6 Check: `c′₁(O(1))` trace `−1`, `c₁,dR=−c′₁` trace `1` | agrees with MAAC §2.6 at this head (unchanged since `39a3c85`) | none |
| 6.8 against CR.3.6 as rewritten | rank 1 (`r=0`); `E=O²`; `S=Spec W_n`, `X` smooth proper over perfect `k` | `r=0`: one summand, `P=X`; `r=1`: basis `1,ξ`; (4) gives `W(k)` and `W[1/p]` for proper smooth `X/k`, which is §6.8's range | §6.8's use covered by part (4); `ℙ(E^∨)` covers quotient lines | none |
| 6.16a against EDPS §1.4 with its added sentence | `k=K`, `ℓ=p` | §1.4 still stated for smooth projective over perfect `k`, `ℓ` invertible; `char K=0`; added sentence only cites a source for algebraically closed `k` | hypotheses covered | none |
| Description, §6.16a sentence | head lines 1397–1403 | *Needs:* "§§6.4–6.6"; `K` of the Conventions (line 27) | description agrees | none |
| Description, §6.8 sentence | head line 1271; merge base | base "`CR.3`; … CR.3 proper base change"; head "`CR.3`; … §§CR.3.3, CR.3.5 and CR.3.6" | description agrees | none |
| Description, §6.4a sentence | head line 1215 | *Needs:* opens with MotivesAndAlgebraicCycles §§2.4 and 2.6; agreement target present at line 1203 | description agrees | none |
| Title: five sections in six roadmaps | diffstat against the base | six README files changed; new units 2.9, CR.3.6, 1.4, 4.7, 6.16a | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `39a3c85`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4a | MotivesAndAlgebraicCycles §2.4 | yes (this head) | yes | `cycleClassFromChern`, smooth projective over any field, characteristic-zero coefficients |
| 6.4a | MotivesAndAlgebraicCycles §2.6 | yes (this head) | yes | `Tr_dR` from coherent duality through the top edge isomorphism; `c₁,dR=−c′₁`; unchanged since `39a3c85` |
| 6.4a | SchemeAndStackFoundations Layer 2 (coherent duality and trace) | yes (main) | yes | `Rf_* ⊣ a_f` with counit `Tr_f`; untouched item |
| 6.4a | AlgebraicModuliForArithmeticGeometry §§9.4–9.7 | yes (main) | yes | principalization, SNC compactification, relative embedded resolution; untouched item |
| 6.4a | AdicSpacesPartIII §§R3.6–R3.7 | yes (main) | yes | Kiehl's proper mapping theorem, proper GAGA; untouched item |
| 6.4a | DerivedDeRhamCohomology (proper smooth de Rham complexes and products) | yes (main, Layer 2) | yes | cited by subject, not by section; untouched item |
| 6.8 | CrystallineCohomology §CR.3.6 | yes (this head, rewritten since `39a3c85`) | yes | (1)–(3) over any PD scheme; (4) over `W(k)`, `W[1/p]` for proper smooth `X` over perfect `k` |
| 6.16a | EtaleDualityAndPerverseSheaves §1.4 | yes (this head, one sentence added since `39a3c85`) | yes | smooth projective over perfect `k`, `ℓ` invertible |
| Scope and ownership (changed sentence) | MotivesAndAlgebraicCycles (Weil cohomology, normalized comparisons, realizations) | yes (this head) | yes | §§2.2, 2.5, 2.6, 2.7 |

- Change since `39a3c85`: README only, 2 insertions and 2 deletions, both sentences of C01; no heading, id, layer or Lean declaration touched. Against the base: 26 insertions, 8 deletions, 2 headings added, no layer removed or retitled. Nothing changed outside the six folders the pull request owns.
- Seeded sample: none of its targets falls in the changed passages; no source locator is added or changed, so none was reread.
- Supplier text reread at this head: CrystallineCohomology §CR.3.6 (statement, hypotheses, *Needs:*), EtaleDualityAndPerverseSheaves §1.4, MotivesAndAlgebraicCycles §§2.4, 2.6 (unchanged since `39a3c85`; its changes are in §2.9 and its lists).
- Cross-roadmap citations resolved: 9 rows above.
- Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: exit 0, no output; the file declares nothing, so no `#check` comparison or one-tactic probe applies.
- Pull request text: every sentence about this folder (§§6.4a, 6.8, 6.16a, bookkeeping, order of supply, effect on stated needs) read against the head and the diff from the base; none contradicted, no removal or renumbering left unstated.

Overlap check: read AInfCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. None states a de Rham trace, cycle class or dlog first class; PrismaticCohomologyPartIV names CohomologyComparisons §§4.6 and 6.1 as a consumer only. MotivesAndAlgebraicCycles §2.6 owns the de Rham trace and classes on smooth projective varieties and §6.4a their extension to smooth proper ones. The other open pull request that changes this folder merges cleanly with this one, and the description says that no order is fixed between them.

Source independence: changed passages only; 2 passages (the changed sentence of §6.4a and of Scope and ownership) compared with 1 source (Betts–Stix §3.4.1), none shared: both are lists of this roadmap's own targets; largest share Bhatt–Morrow–Scholze, 65 of about 180 author mentions; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–5 state the comparison theorems of Bhatt–Morrow–Scholze (2018), Česnavičius–Koshikawa (2019) and Colmez–Nizioł; §§6.4–6.16a are the compatibilities of the de Rham comparison proved by Betts–Stix (2022) for p-adic period mappings, packaged as a normalized comparison of Weil cohomologies. Rests on the README's references and bettsstix §3.4.1.

## Not verifiable

- The sign of Deligne's `c′₁(O(1))` under the coherent-duality trace (Hodge II, §§2.2.4–2.2.5) was not read in the source; §6.4a takes it from MotivesAndAlgebraicCycles §2.6, with whose stated Check it agrees. The description says the same under what it leaves for human reviewers.
- The description's statements about the other five folders, beyond the parts of CrystallineCohomology §CR.3.6 and EtaleDualityAndPerverseSheaves §1.4 that this roadmap cites: outside this folder's review.

## Source issues

- none

## For the human reviewers

- none
