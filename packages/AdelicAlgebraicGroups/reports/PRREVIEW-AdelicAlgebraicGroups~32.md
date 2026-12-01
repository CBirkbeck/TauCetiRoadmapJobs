# Review of AdelicAlgebraicGroups (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The one changed line is the "Downstream consumers" row for ClassicalArithmeticCompletion; its new clause was checked against §7.44 of that roadmap at this head, against both `Suggested.lean` files and against the sources of AA.4.2, and it is true. There are no findings, so the folder is accepted. There are three small corrections, none blocking: the row's supplied-target cell omits the two targets §7.44 now cites; the description lists three edits to ClassicalArithmeticCompletion's ownership text that this head does not contain, so that roadmap still says its Layer 7 owns the theorem; and the row's untouched §7.26 clause records a supply that is not taken. There are no format notes and nothing is left for a human to decide.

## C01 — The supplied-target cell of the ClassicalArithmeticCompletion row omits the two targets §7.44 now cites

The new clause says §7.44 "restates the predicate and the theorem for semisimple groups, citing AA.4.2 as their owner", but the middle cell of the same row (README line 5249) still lists only the predicate and *strong-approximation-sufficiency*. A reader who looks there for what §7.44 consumes finds the absolutely almost simple theorem, which does not cover the application: a factor `Res_{F_i/F} SL₁(C_i)` with `F_i ≠ F` is `F`-simple but not absolutely almost simple (`Res_{ℚ(i)/ℚ} SL₂` becomes `SL₂ × SL₂` over `ℚ̄`). At this head ClassicalArithmeticCompletion §7.44 (its README lines 14698 and 14729) and its supplier contract (line 16890) cite AA.1.2 for the restricted-product comparison and AA.4.2 "Strong approximation for semisimple groups" (`Approximation.hasStrongApproximation_of_simplyConnected`).

The repair would add to that cell "AA.1.2 *restricted-product-comparison*" and "*Strong approximation for semisimple groups* (`Approximation.hasStrongApproximation_of_simplyConnected`)"; *strong-approximation-sufficiency* can stay as the absolutely almost simple case.

## C02 — The description lists three ownership edits to ClassicalArithmeticCompletion that the head does not contain

The row of the description for A1 says: "the Layer 7 paragraph of "Scope and ownership" and a new "Imported strong approximation" row of the "Layers 6–7 ownership index" name `AdelicAlgebraicGroups` as the owner, and the "Order foundations" row keeps §7.44 for the strong-approximation hypotheses of the norm-one groups". The head's change to `TauCetiRoadmap/ClassicalArithmeticCompletion/README.md` has three hunks only: the new paragraph of §7.44 (line 14698), its *Needs:* line (14729) and the supplier contract (16888–16890). The Layer 7 paragraph of "Scope and ownership" (line 16692) is as on `main` and still reads "Layer 7 owns … the strong-approximation theorem used in §7.44"; the ownership index has no row "Imported strong approximation", and its "Order foundations" row (line 16915) is unchanged. The same sentence recurs under "Left for a human decision" ("the Layer 7 scope paragraph and the two ownership-index rows flip").

This matters for the row changed here: it says §7.44 cites AA.4.2 "as their owner", which §7.44 does, while line 16692 of the same README still claims the theorem for its own Layer 7, so the object has one owner in §7.44 and two in the scope sections. Either make the three edits the description lists (in ClassicalArithmeticCompletion, line 16692 "… and applies in §7.44 the strong approximation theorem of AdelicAlgebraicGroups AA.4.2", plus the two index rows), or strike them from the description. The first also settles the ownership.

## C03 — Untouched text: the §7.26 clause of the same row describes a supply that ClassicalArithmeticCompletion does not take

In `README.md`, "Downstream consumers", the ClassicalArithmeticCompletion row (line 5249), the clause the change leaves as it was says §7.26 "builds the norm-one groups of the simple components on `SL₁(D)`", with AA.3.4's `SL₁(D)` as the supplied target. ClassicalArithmeticCompletion §7.26 (its README line 14262) constructs `SL₁(C)` itself for every central simple `C`, "including division algebras and matrix algebras", as the kernel of the reduced norm, and cites no target of this roadmap: its only citations of AdelicAlgebraicGroups are lines 14698, 14729 and 16888–16890, all for AA.1.2 and AA.4.2. AA.3.4 (line 3046) also constructs `SL₁(D)`, as a Hopf-ideal quotient of the left regular `GL_n`.

For a separate pull request: either §7.26 cites AA.3.4 for the division-algebra case, or this clause says that §7.26 constructs `SL₁(C)` itself. The choice decides who owns `SL₁(D)`.

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| Changed clause: §7.44 "restates the predicate and the theorem for semisimple groups, citing AA.4.2 as their owner" | AA `Suggested.lean` lines 350, 375; CAC `Suggested.lean` lines 677, 690; CAC README 14698, 16890 | Both: `Dense {x = diag(g)·y, y_v = 1 for finite v ∉ S_f}` on `WithConv (H →ₐ[F] 𝔸_F)`; same `hsc`, same `hS` over injective non-scalar `Q.obj →ₐc[F] G.obj` | true at this head; none |
| AA.4.2 predicate `HasStrongApproximation` (cited by the clause) | `G_m/ℚ`, `S_f=∅`, `x₂=2`, `U₅=1+5ℤ₅`; trivial group; `G_a` | rational points of `xU` ⊆ `{±2}`, residues 2 and 3 mod 5, not 1: empty, predicate false; trivial `H=F`: one point, dense; `ℚ+ℝ` dense in `𝔸_ℚ` | separates; none |
| AA.4.2 strong approximation for semisimple groups | `SL₂/ℚ`, `S=∞`; `SL₁(ℍ_ℚ)`; `SL₂×SL₁(ℍ_ℚ)`; trivial group | `SL₂(ℝ)` noncompact, `|SL₂(ℤ/5)|=120` reached; `SU(2)` compact, 24 Hurwitz units discrete; product noncompact but quotient `SL₁(ℍ)` compact so `hS` fails; trivial: `hS` vacuous, one point | hypotheses match [Arthur] 2.1(a); none |
| `hS` in Lean versus "every `F`-simple factor noncompact" | `Q = G` (identity map); `Q` trivial (`F → O(Q)` surjective) | identity is injective and non-scalar, so `hS` asks `G(F_S)` noncompact; trivial `Q` excluded, else `IsCompact` of a point would refute `hS` | the exclusion is needed and present; none |
| Row: `SL₁(C)` under Eichler's condition, `S` archimedean | `C=M₂(ℚ)`; `C=ℍ_ℚ`; `C=F` | `SL₂(ℝ)` noncompact: applies; compact `SU(2)`: excluded by Eichler; degree 1: trivial, omitted (CAC 14731) | consistent with §7.44; none |
| C01: *strong-approximation-sufficiency* versus the semisimple theorem | `Res_{ℚ(i)/ℚ} SL₂` | over `ℚ̄` it is `SL₂×SL₂`: 2 simple factors, so not absolutely almost simple; `ℚ`-simple, so the semisimple theorem applies through AA.1.4 | cell omits the theorem consumed; C01 |
| C02: CAC ownership text against the description | CAC diff hunks; lines 16692, 16915 | 3 hunks (14698, 14729, 16888); 16692 identical to `main`, "Layer 7 owns … the strong-approximation theorem"; 0 rows named "Imported strong approximation" | description ahead of head; C02 |
| C03: AA.3.4 `SL₁(D)` against CAC §7.26 | `C=M₂(ℚ)`; `D` division | CAC builds `SL₂` from `Nrd=1`, no AA object; for `D` both construct `SL₁(D)`; CAC cites AA on 3 lines, 0 to AA.3.4 | untouched; C03 |

- Previous review: it raised no finding and the head it read is this head. Its two small corrections are C01 and C03 here, both unrepaired (no new commit); C02 is new.
- Change: one table row of `README.md` (1 insertion, 1 deletion); no heading, layer, item or Lean declaration removed, added or retitled against the merge base; `Suggested.lean` identical to `main`'s. The pull request changes 18 files, all READMEs of the 18 roadmap folders it names, nothing outside them.
- Source locators checked against the text, 4 (the only sampled section the change touches is 4.2): rapinchuk line 349 (Definition, p. 7), rapinchuk lines 565–571 (Theorem 2.3, p. 12), arthur lines 539–542 (Theorem 2.1(a), p. 12), borel line 366 (§2.6, printed p. 13). The other 14 sampled sections lie in untouched, unaffected text and were not opened; the README flags no unverified locator.
- Library declarations opened: Tau Ceti `TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti/Topology/Algebra/PointTopology/Basic.lean` line 110 (the carrier topology of both predicates; CAC writes it as an infimum of evaluation-induced topologies).
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §§7.26, 7.44 and its supplier contract at this head (lines 14262, 14694–14733, 16888–16890); AA.1.2 *restricted-product-comparison* (line 719), AA.4.2 (lines 3786, 4073, 4104), AA.3.4 (line 3046).
- Dependency check: `depcheck: 2 roadmaps, 17 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both roadmaps of the changed row are on `main`.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``; one `import Mathlib` then `TauCeti.*` modules, no `set_option`. The file is unchanged, so the one-tactic probe and the signature comparison had nothing new to test.
- Description: apart from C02, the S17 row, "changes no `Suggested.lean`", "does not add, remove or restate any target", the totals (18 READMEs, 60 insertions, 37 deletions) and the quotation from this roadmap's "Scope and ownership" (lines 5325–5327) agree with the head.

Overlap check: read ReductiveGroupsPartII, ArithmeticLocallySymmetricSpaces, ReductiveGroupsPartIII (on `main`) and OrthogonalSpinGroups (open, at its head); the open-head lists otherwise name #3027's copies of roadmaps on `main`, read as on `main`; the results-and-headings list is empty. Shared object: the strong approximation predicate and the semisimple theorem, owner AdelicAlgebraicGroups AA.4.2 (its "Scope and ownership", and ClassicalArithmeticCompletion §7.44 and supplier contract at this head); ClassicalArithmeticCompletion's scope paragraph still claims the theorem (C02). `SL₁(D)`: constructed in both AA.3.4 and ClassicalArithmeticCompletion §7.26, in untouched text (C03). The other open pull request that changes this folder, #3027, is ordered after this one in the description.

Source independence: changed passages only: 1 changed passage compared with 3 sources (rapinchuk, arthur, borel), none shared; the passage describes another roadmap's section and restates no source. Largest share borel, 48 of 298 bracketed locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: AA.4.2 is the Kneser–Platonov strong approximation theorem as stated by Rapinchuk (2012, Theorem 2.3) and Arthur (2005, Theorem 2.1); the adelic reduction theory of Layer 3 is Borel (1963) and feeds Bakker–Klingler–Tsimerman (2018) and Orr (2016). Rests on the README's sources and on rapinchuk, arthur and borel as read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
