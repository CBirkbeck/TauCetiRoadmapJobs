# Review of AdelicAlgebraicGroups (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The one changed line is the consumer-table row for ClassicalArithmeticCompletion, and its new clause is true at this head: §7.44 there now names AA.4.2 as owner, and its predicate and theorem have the same carrier, hypotheses and conclusion as `Approximation.HasStrongApproximation` and `Approximation.hasStrongApproximation_of_simplyConnected` here. There are no findings, so the folder is accepted. There are two small corrections, neither blocking: the row's supplied-target cell does not list the two targets §7.44 now cites, and the row's untouched §7.26 clause describes a supply that ClassicalArithmeticCompletion does not take. There are no format notes, and nothing is left for a human to decide.

## C01 — The supplied-target cell of the ClassicalArithmeticCompletion row omits the two AA targets §7.44 now cites

The changed bridge says §7.44 "restates the predicate and the theorem for semisimple groups, citing AA.4.2 as their owner". The supplied-target cell of the same row (README line 5249) still lists only the predicate and *strong-approximation-sufficiency*. So a reader looking for what §7.44 consumes finds the absolutely almost simple theorem rather than the semisimple one. At this head, ClassicalArithmeticCompletion §7.44 (its README lines 14698 and 14729) and its new supplier contract (line 16890) cite two targets this cell leaves out:
- AA.1.2, the restricted-product comparison;
- AA.4.2 *Strong approximation for semisimple groups* (`Approximation.hasStrongApproximation_of_simplyConnected`).

The norm-one application needs the semisimple theorem. Each factor `Res_{F_i/F} SL₁(C_i)` with `F_i ≠ F` is `F`-simple but not absolutely almost simple, so *strong-approximation-sufficiency* does not apply to it.

The repair would add "AA.1.2 *restricted-product-comparison*;" and "*Strong approximation for semisimple groups* (`Approximation.hasStrongApproximation_of_simplyConnected`)" to that cell. *strong-approximation-sufficiency* can stay as the absolutely almost simple case.

## C02 — Untouched text: the §7.26 clause of the same row describes a supply that ClassicalArithmeticCompletion does not take

This is in README.md, "Downstream consumers", the row for ClassicalArithmeticCompletion (line 5249), in the clause the change leaves as it was. Because of it, the table records that §7.26 consumes AA.3.4, and a reader would not notice that two roadmaps on `main` construct `SL₁(D)`:
- The row says that §7.26 "builds the norm-one groups of the simple components on `SL₁(D)`", with AA.3.4's `SL₁(D)` as the supplied target.
- ClassicalArithmeticCompletion §7.26 (its README line 14262) instead constructs `SL₁(C)` itself for every central simple `C`, division algebras included, through the equation `Nrd = 1` on `M_r(D)`. It cites no AA target: its only references to this roadmap are in §7.44 and its AA.1.2/AA.4.2 supplier contract.
- AA.3.4 (line 3046) also constructs `SL₁(D)` and says that the descended Hopf ideal is owned here.

There are two possible repairs, and choosing between them decides who owns `SL₁(D)`, so it belongs in a separate pull request:
- ClassicalArithmeticCompletion §7.26 cites AA.3.4 for the division-algebra factor and builds `SL₁(M_r(D))` from it.
- Or this clause says that §7.26 constructs `SL₁(C)` itself.

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| Changed clause: §7.44 "restates the predicate and the theorem for semisimple groups, citing AA.4.2 as their owner" | AA `Suggested.lean` lines 350, 375 against ClassicalArithmeticCompletion `Suggested.lean` lines 677, 690; its README line 14698 | Both: `Dense {diag(g)·y : y_v = 1 at finite v ∉ S_f}`, order `g·y`, carrier `H →ₐ[F] 𝔸_F`; hypotheses: semisimple, simply connected, noncompact `Q(F_∞)×∏_{S_f}Q(F_v)` for every injective non-scalar `O(Q)→O(G)` | true at this head; no change |
| AA.4.2 predicate `HasStrongApproximation` | `G_m/ℚ`, `S={∞}`, `x_2=2`, `U=(1+5ℤ_5)×∏_{p≠5}ℤ_p^×`; trivial group; idele `p` at `v` | rational points of `xU` ⊆ `{±2}`, residues 2, 3 mod 5, not 1: empty, so predicate false; trivial group: one point, so true; the idele lies in `G(F_S)` for `S_f={v}`, not for `∅` | agrees with the Checks of AA.4.2 and of §7.44; no change |
| AA.4.2 strong approximation for semisimple groups (cited by the changed clause) | `SL₂/ℚ`, `S={∞}`; `SL₂×SL₁(ℍ_ℚ)`; trivial group | `SL₂(ℤ)→SL₂(ℤ/5)` onto, 120 elements; `SL₁(ℍ)(ℝ)` = unit quaternions, compact, so `hS` fails, and indeed the 24 Hurwitz units are discrete; trivial: `hS` vacuous, conclusion one point | hypotheses needed and sufficient on these; no change |
| Row clause: norm-one groups `SL₁(C)` under Eichler's condition, `S` archimedean | `C=M₂(ℚ)`; `C=ℍ_ℚ`; `C=F` | `SL₂(ℝ)` noncompact: included; `SU(2)` compact: excluded by Eichler; degree 1: trivial factor, omitted (CAC line 14731) | consistent with §7.44 at this head; no change |
| C01: *strong-approximation-sufficiency* against the semisimple theorem | `Res_{ℚ(i)/ℚ}SL₂`; `SL₂×SL₂` | first: `ℚ`-simple, over `ℚ̄` equal to `SL₂×SL₂`, not absolutely almost simple, so sufficiency's hypothesis fails and the semisimple theorem applies (via AA.1.4); second: not simple | cell omits the theorem consumed; C01 |
| C02: AA.3.4 `SL₁(D)` against CAC §7.26 | `C=M₂(ℚ)`; `D` a division algebra | CAC gives `SL₂` from `Nrd=1`, not an AA.3.4 object; for `D` both roadmaps construct `SL₁(D)`; CAC cites AA at 3 lines, none to AA.3.4 | untouched; C02 |

- Change: one table row of `README.md` (1 insertion, 1 deletion). No heading, layer, item or Lean declaration is removed, added or retitled against the merge base; `Suggested.lean` is identical to `main`'s. No file outside the 18 roadmap folders the pull request names is changed, and all 18 changed files are READMEs.
- Previous review (of another pull request's head, `7633b39`): it raised no finding. Its small correction and its question concern that pull request's 1.5 source change and its new section 4.1a, neither of which is in this head, so there is nothing to repair here.
- Seeded sample: none of the 15 sampled sections (0.1–0.3, 1.1, 1.3, 1.5, 2.2, 2.5, 3.3–3.5, 4.5, 4.6, 5.1, 5.3) falls in the changed or affected text, and the README flags no unverified locator. Source text read for the cited theorem: rapinchuk lines 565–571 (Theorem 2.3) and arthur lines 539–546 (Theorem 2.1).
- Declarations opened: AA `Suggested.lean` lines 121–155, 350–383; ClassicalArithmeticCompletion `Suggested.lean` lines 658–703 and README lines 14260–14290, 14694–14740, 16692, 16888–16890; AA README lines 3046, 3786–4130, 5300–5330.
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §§7.26, 7.30, 7.44 at this head; AnalyticNumberTheoryPartI §2.18a (named, unchanged); #3027's head leaves this row as on `main`, so the two pull requests do not touch the same line.
- Dependency check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The new ClassicalArithmeticCompletion → AA.1.2/AA.4.2 edge: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`. Both roadmaps are on `main`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``.
- Signature leads: 5 definitions whose elaborated types omit an unused section binder (`RestrictedHaar.box`, `AdelicPoints.InfinitePoints`, `Reduction.IsCentralCocharacter`, `Neat.algebraicPointMap`, `Neat.IsFaithfulAlgebraicPointHom`). Their types do not use the binder, so no statement is affected. The file is unchanged, so neither the one-tactic probe nor the signature comparison had anything new to test.
- Description: the S17 row and every sentence naming this roadmap match the head. These also hold: "changes no `Suggested.lean`", "does not add, remove or restate any target", and the totals (18 READMEs, 60/37 lines). The quotation from AA's Scope and ownership is accurate (lines 5325–5327).

Overlap check: read ReductiveGroupsPartII, ArithmeticLocallySymmetricSpaces, ReductiveGroupsPartIII (main), OrbitMeasuresOnAdelicGroups, ReductiveGroups, HermitianFormsAndLattices (#3027), OrthogonalSpinGroups (#1181); the results-and-headings list is empty. The changed row concerns one object, the strong approximation predicate and the semisimple theorem, and its owner is AA.4.2. AA's Scope and ownership names AA.4.2, and so do ClassicalArithmeticCompletion §7.44 at this head, OrthogonalSpinGroups at its head and HermitianFormsAndLattices §2.5 at its head. The other roadmaps read do not mention it. ClassicalArithmeticCompletion's own ownership paragraph (its README line 16692) and its `Suggested.lean` still state it, and the description leaves that to that folder. The norm-one group `SL₁(D)` is in C02.

Source independence: changed passages only: 1 changed passage compared with 2 sources (rapinchuk Theorem 2.3, arthur Theorem 2.1), none shared. The passage describes another roadmap and does not restate a source. The largest share of locators is borel's, 51 of about 340 bracketed citations. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: AA.4.2 is the Kneser–Platonov strong approximation theorem, as surveyed by Rapinchuk (2012/2014) and stated by Arthur (2005, Theorem 2.1). The adelic reduction theory of AA.3 follows Borel (1963) and is the input for Bakker–Klingler–Tsimerman (2018) and Orr (2016) on tame topology and heights of arithmetic quotients. This rests on the README's sources and on rapinchuk and arthur as read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
