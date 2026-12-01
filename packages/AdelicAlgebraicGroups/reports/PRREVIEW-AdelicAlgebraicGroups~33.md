# Review of AdelicAlgebraicGroups (pull request #3391 at f11fdd6)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `7e07ecc`, and a check of the title and description against this head. The one changed line, the "Downstream consumers" row for ClassicalArithmeticCompletion, now lists the two targets §7.44 consumes, and each name resolves in this README, in `Suggested.lean` and in ClassicalArithmeticCompletion at this head; there are no findings, so the folder is accepted. There are two small corrections, none blocking: the description still says the pull request changes no `Suggested.lean` and gives the old diff size, while the head changes two Lean files; and the row's untouched §7.26 clause still records a supply that ClassicalArithmeticCompletion does not take. There are no format notes and nothing is left for a human to decide.

## C01 — The description says the pull request changes no Lean file; at this head it changes two, and its diff size is out of date

A reader of the description is told the change is prose only, and approves on that basis. Four of its sentences are contradicted by the head: "It changes no `Suggested.lean`"; "a human should read the diff (64 insertions, 40 deletions)"; in the E1 row, "and so is `Suggested.lean`, which still states §3.1 with `sorry` as `NumberField.one_le_norm_embedding_mul_house_pow` (line 289)"; and under "Not done", "This PR changes no Lean file". Against `main` the head changes 20 files, 88 insertions and 59 deletions: the 18 READMEs, `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean` (the §3.1 theorem `NumberField.one_le_norm_embedding_mul_house_pow` is removed, `import TauCeti.NumberTheory.Height.House` and a `#check @NumberField.one_le_norm_mul_house_pow` are added) and `TauCetiRoadmap/ExpanderGraphs/Suggested.lean` (the header of the closing `#check` block becomes a plain comment). The opening sentence "Prose fixes to 18 roadmap READMEs" omits the same two files.

The text that would be right: "Fixes to 18 roadmap READMEs and to two `Suggested.lean` files: `LinearFormsInLogarithms/Suggested.lean` no longer restates §3.1, which Tau Ceti proves, and pins the library theorem with `#check`; `ExpanderGraphs/Suggested.lean` changes one comment. … the diff (88 insertions, 59 deletions)"; the E1 row says that the restatement of §3.1 is removed from `Suggested.lean`; and "Not done" says which of the two changed Lean modules were built. The S17 row and the A1 row, which concern this folder, agree with the head.

## C02 — Untouched text: the §7.26 clause of the ClassicalArithmeticCompletion row describes a supply that roadmap does not take

In `README.md`, "Downstream consumers", the ClassicalArithmeticCompletion row (line 5249) still says §7.26 "builds the norm-one groups of the simple components on `SL₁(D)`", with AA.3.4's `SL₁(D)` among the supplied targets. ClassicalArithmeticCompletion §7.26 (its README line 14262) constructs `SL₁(C)` itself for every central simple `C`, division algebras included, as the kernel of the reduced norm; its citations of AdelicAlgebraicGroups at this head (lines 14698, 14729, 16692, 16888–16890, 16914) are all for AA.1.2 and AA.4.2, none for AA.3.4.

Either §7.26 cites AA.3.4 for the division-algebra case, or this clause says that §7.26 constructs `SL₁(C)` itself. The choice decides who owns `SL₁(D)`; it does not block.

## Previous findings

The review of `7e07ecc` raised no finding (no R-numbered point). Its three small corrections:

- C01 (supplied-target cell omits the targets §7.44 cites) — repaired: the cell reads "AA.1.2 *restricted-product-comparison*; … strong approximation for semisimple groups (`Approximation.hasStrongApproximation_of_simplyConnected`) and its absolutely almost simple case *strong-approximation-sufficiency*".
- C02 (description lists ownership edits to ClassicalArithmeticCompletion the head lacks) — repaired: that README's line 16692 now reads "The strong-approximation predicate and the theorem for simply connected semisimple groups are AdelicAlgebraicGroups AA.4.2"; the index has the "Imported strong approximation" row (line 16914).
- C03 (the §7.26 clause) — not repaired: "§7.26 builds the norm-one groups of the simple components on `SL₁(D)`" stands; written again as C02 above.

The repairs introduced no new problem in this folder; the description fell behind them (C01 above).

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| Changed cell: *strong-approximation-sufficiency* is "the absolutely almost simple case" of the semisimple theorem (README lines 4073, 4104) | `SL₂/ℚ`, `S=∞`; `Res_{ℚ(i)/ℚ} SL₂`; `SL₁(ℍ_ℚ)` | abs. almost simple `G`: one `F`-simple factor, `G` itself, so factorwise hypothesis = `G_S` noncompact = sufficiency's; `Res`: 2 factors over `ℚ̄`, semisimple theorem only; `SU(2)` compact, both exclude | true; none |
| Changed cell: the name `Approximation.hasStrongApproximation_of_simplyConnected` | `Suggested.lean` lines 350, 375; README line 4122; ClassicalArithmeticCompletion README 14698, 16890 | declared at 375 with `hsc`, `hS` over injective non-scalar `Q.obj →ₐc[F] G.obj`; README 4122 gives the same name; the consumer cites the same fully qualified name | resolves; none |
| Changed cell: AA.1.2 *restricted-product-comparison* | README line 719; ClassicalArithmeticCompletion 14700, 16890, 16914 | label defined once at 719 (uses at 730, 813, 932, 946, 3825); consumer: "The comparison with the restricted product of local points is AA.1.2's" | resolves; none |
| `hS` versus "every `F`-simple factor noncompact" (statement the cell cites) | `Q=G` identity; `Q` trivial; `SL₂×SL₁(ℍ_ℚ)` | identity injective, non-scalar: asks `G(F_S)` noncompact; trivial `Q` has `F→O(Q)` surjective, excluded; product: quotient `SL₁(ℍ)` has compact real points, `hS` fails | hypotheses as in README 4104–4121; none |
| C01: description against the head | `git diff --stat` against `main` | description: 0 Lean files, 64/40; head: 2 Lean files, 20 files, 88/59; §3.1 theorem absent from the Lean file, `#check` at line 69 | description behind head; C01 |
| C02: AA.3.4 `SL₁(D)` against ClassicalArithmeticCompletion §7.26 | `C=M₂(ℚ)`; `D` division | consumer builds `SL₁(C)` as kernel of `Nrd` for all `C`; 7 lines cite this roadmap, 0 cite AA.3.4 | untouched; C02 |

The rows of the previous review for untouched statements stand as in that review, of `7e07ecc`.

- Change since `7e07ecc` in the folder: one table row of `README.md` (1 insertion, 1 deletion); against the merge base the same single row; no heading, layer, item or Lean declaration removed, added or retitled; `Suggested.lean` identical to `main`'s.
- Source locators checked against the text: 0 new. The changed cell adds two cross-references and no locator; the sampled sections lie in untouched text, read by the earlier review; the README flags no unverified locator.
- Library and roadmap declarations opened: `Suggested.lean` lines 340–385 (`HasStrongApproximation`, `hasStrongApproximation_of_simplyConnected`).
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §§7.26, 7.44, its scope paragraph, supplier contract and ownership index at this head (lines 14262, 14698–14729, 16692, 16888–16890, 16914–16916).
- Files outside the folder: all 19 other changed files lie in the 17 other roadmap folders the pull request names as its own; nothing else changes.
- Dependency check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``, no error. The file is unchanged, so the one-tactic probe and the signature comparison had nothing new to test.
- Description: apart from C01, the S17 and A1 rows, "does not add, remove or restate any target of a README", the count of 18 READMEs and the merge order for this folder agree with the head.

Overlap check: read ReductiveGroupsPartII, ArithmeticLocallySymmetricSpaces, ReductiveGroupsPartIII (on `main`) as in the previous review, whose result the change does not touch; the results-and-headings list is empty. Shared object: the strong approximation predicate and the semisimple theorem, owner AdelicAlgebraicGroups AA.4.2, now stated consistently in ClassicalArithmeticCompletion §7.44, its scope paragraph, supplier contract and ownership index. `SL₁(D)`: constructed in both AA.3.4 and ClassicalArithmeticCompletion §7.26, in untouched text (C02). The other open pull request that changes this folder, #3027, is ordered after this one in the description.

Source independence: changed passages only: 1 changed passage compared with 3 sources (rapinchuk, arthur, borel), none shared; it adds two cross-references to this roadmap's own targets and restates no source. Largest share borel, 48 of 298 bracketed locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: AA.4.2 is the Kneser–Platonov strong approximation theorem as stated by Rapinchuk (2012, Theorem 2.3) and Arthur (2005, Theorem 2.1); the adelic reduction theory of Layer 3 is Borel (1963) and feeds Bakker–Klingler–Tsimerman (2018) and Orr (2016). Rests on the README's sources and on rapinchuk, arthur and borel as read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
