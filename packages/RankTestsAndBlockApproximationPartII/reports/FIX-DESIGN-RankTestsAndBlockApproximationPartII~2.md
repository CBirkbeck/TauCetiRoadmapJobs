# FIX-DESIGN-RankTestsAndBlockApproximationPartII~2

Repair of the review `REV-DESIGN-RankTestsAndBlockApproximationPartII` (3 findings F01–F03, one small correction C01, no format notes). Files changed: `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json`, `sources.toml`. The review's "For the human reviewers" items (scope of the finite-field extension, licence) are not findings and nothing was changed for them.

## F01 (P2) — applied

plan.json 3.2: the size clause now adds "it obeys the laws of q" and "S is finite-dimensional", matching README 3.2. The identity-operator code is a new negative-control Check in README 3.2 and plan test "identity operators". Same omission fixed in plan 2.1 (corner size lacked "J finite-dimensional").

## F02 (P2) — applied

plan.json 2.1, API `Corner.stair_antitone`: "κ = 0 gives J" → "for m ≥ 1, κ = 0 gives J", the README 2.1 wording. Sweep: every other κ = 0 claim (README 2.4 Checks, plan 2.4 test "extremes") sits under the standing mB > 0, so none needed a change.

## F03 (P2) — applied

Old 1.1 (length test) and 1.2 (monomial ideals of A_e) leave this roadmap; plan.json `gaps` plans them as additions DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5, now suppliers. Statements, routes and Checks stand in the supplier contracts; 2.1, 2.3 and 2.4 cite them by title; old 1.3 and 1.4 become 1.1 and 1.2.

## Evidence for F03

- *The finding is right.* Both homes are active roadmaps on main (`TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra`, `TauCetiRoadmap/ZeroDimensionalIdeals`), so the exception for completed or not-yet-merged suppliers does not apply. Neither states the results: DeformationAndDerivedPatchingAlgebra §7.5 has Kaplansky freeness and lifted residue bases, but no length criterion; ZeroDimensionalIdeals Layer 2 ends with §2.4 (joint eigenvectors). `roadmaps grep` on main and on all open heads, the board packages, and the pinned Mathlib and Tau Ceti have no statement of "length(M) ≤ n·length(A), equality iff basis" or of annihilators of monomial ideals of k[X]/(X^e). Neither statement is special to this roadmap: the README itself already gave the general forms and said where they belong.
- *Ids.* `additions.next_ids` (worker module, with `referenced_ids`) on main gives §7.11 after §7.10, and §2.5 after §2.4. The mentions of "§7.11" (Boxer–Calegari–Gee–Pilloni locator) and "(2.5)" / "Proposition 2.5" (Sturmfels locators) are source locators and do not reserve these ids. No board package or open head plans either id: #3027 is the only open pull request changing DeformationAndDerivedPatchingAlgebra, and its Layer 7 also ends at §7.10. `roadmaps overlaps ZeroDimensionalIdeals` lists no open change.
- *Why the citations are by title.* A probe copy of the README that cited `ZeroDimensionalIdeals §2.5` and `DeformationAndDerivedPatchingAlgebra §7.11` on Needs lines got two new blocking lines: `UNRESOLVED: …README.md:256: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined` (and the same for §7.11). The README therefore says "the section this roadmap adds to ZeroDimensionalIdeals (monomial ideals of truncated polynomial rings)", following the precedent of an accepted design with planned additions. The ids are recorded in each gap's `section` field of plan.json. The dependency reader still records the supplier edges from these lines (`depgraph.supplier_edges`: ZeroDimensionalIdeals at 2.1, 2.3, 2.4, the Layer 2 Dependencies and the contract; DeformationAndDerivedPatchingAlgebra at 2.3 and the Layer 2 Dependencies).
- *What moved where.* Each removed section's statement, its route (Mathlib `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_eq_zero_iff`, `IsLocalRing.map_mkQ_eq_top`, `Module.length_of_free_of_finite`, `IsLocalRing.length_restrictScalars`, `Module.length_eq_finrank`; `MvPolynomial.mem_ideal_span_monomial_image`, `MvPolynomial.basisMonomials`) and its Checks now stand in two places: the `### From TauCetiRoadmap.<Supplier>` contracts ("Section this roadmap adds:") and the plan `gaps` detail. The Checks kept are the reviewer's examples: k[ε]/(ε²) with lengths 1 < 2 and 3 < 4; ℤ × ℤ/2; the empty family; Ann(x, y) = K·xy and Ann(x) = (x) in K[x, y]/(x², y²); the extreme ideals; the non-monomial ideal (x − y). The ZeroDimensionalIdeals statement is written in that roadmap's style: K a field, variables a finite type σ, the ideal named 𝔞 because I is that layer's ideal of the polynomial ring.
- *Other places repaired for the same pattern.* The opening Summary and "How to read the build" (Layer 1 now proves two facts; Layer 2 uses the two additions). Conventions (the library bullets and the headline list, now 1.1, 2.4, 4.1–4.4, 6.4, 6.5). The Layer 1 title, introduction, Examples and Dependencies. The routes and Needs lines of 2.1, 2.3 and 2.4, and the Layer 2 Dependencies. The 5.3 and 5.6 routes, Needs and Dependencies (1.3 → 1.1, 1.4 → 1.2). Scope and ownership: a new paragraph on the two additions, and the libraries list trimmed. The ZeroDimensionalIdeals "nearby words" bullet was deleted, because that roadmap now receives the statement. The `*Fields.*` paragraph. From Mathlib: the seven length and two monomial declarations moved to the addition text, and the "used in" ids renumbered. From Tau Ceti: "two maps of 1.1". In plan.json: summary, Layer 1 title, ids, `target:` prerequisites (now `gap:` for the two additions), suppliers, and gaps. In sources.toml: OAI26lib `cited_for` drops "1.3" and "1.4".
- *Other "belongs with" sentences, checked and kept.* 1.1 (common complements) belongs with Tau Ceti's two-subspace form, which is a library, not a roadmap; no roadmap on main states the family form (grep "common complement": LieGroupoidsPoisson has only the two-real-subspace case inside a route). 6.1 belongs with RankTestsAndBlockApproximation, which is a board design, neither on main nor an open pull request, so it is stated here.

## Small corrections and format notes

C01 is applied, adapted to the renumbering. The Conventions bullet now reads: 1.1 has no general counterpart in the library (the library has its case of an infinite field), and the two supplier statements have only their A_(m,B) cases there. A new bullet says that transport along equal kernels (1.2) is OAI26lib Extraction/Near.lean, `gauge`, in the same generality. 1.2 is kept as a target. Witness: OAI26lib Near.lean lines 26 and 34–40 (a field k, an arbitrary source S, `Module.Finite` targets X and Y with equal `finrank`, and `∀ s, f s = 0 ↔ g s = 0`). Accordingly, the Scope sentence "neither library" now reads "neither Mathlib nor Tau Ceti", since OAI26lib does state 1.2.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Plan 3.2 size (F01) | smallest setup (m = 3364, B = 47096): J = k^(mB), x = t = id, S = 0; A_(m,B) at every site, S = 0 | identity code: dim J = mB, dim J/𝔪J = 0 ≤ 1, every staircase = J, but x^m = id ≠ 0 → no size; free code: laws hold, dim S = 0 ≤ bound → size (q, 1), interpolation of the value 1 at Y_0 fails | corrected plan agrees with README; identity code excluded | plan statement + new test; README Check |
| README 3.2 new Check | same identity code | 𝔪J = xJ + tJ = J; stair_κ(J) ⊇ x⁰t^κ(0)J = J; a free A_(m,B)-module of rank 1 has dim J/𝔪J = 1 ≠ 0 | Check true and separates "size without laws" from the definition | added |
| Plan 2.1 corner size | infinite-dimensional J (finrank = 0 in Mathlib) with m = B = 0, r = 0 | without "finite-dimensional", dim J = 0 = r·m·B holds for any infinite-dimensional J | finite dimension needed, as in README 2.1 | plan statement |
| Plan 2.1 κ = 0 (F02) | m = 0, J = k, x = t = 0; m = 1, J = k; m = 2, J = A_(2,2) | m = 0: empty sum, stair = 0, dim 0 ≠ 1 = dim J; m = 1: stair = x⁰t⁰J = J; m = 2: J + xJ = J | holds exactly for m ≥ 1 | plan API |
| Length test (DDPA addition) | A = k[ε]/(ε²); M = k, A × k, A²; n = 0; A = 0; A = k; ℤ | lengths 1 vs 1·2, 3 vs 2·2, 4 = 2·2 (basis); n = 0: 0 = 0; A = 0: 0 = n·0 and every family is a basis of 0; field: dim M ≤ n, equality iff basis; ℤ: ∞ = 2·∞ but not a basis | statement true; finite length needed | moved, unchanged |
| Local form (DDPA addition) | M = 0; M = k over k[ε]/(ε²) | M = 0: ρ = 0, 0 = 0, free of rank 0; M = k: ρ = 1, 1 < 1·2, not free | true | moved, unchanged |
| Monomial ideals (ZDI addition) | σ empty; e = (2, 2) with 𝔞 = (x, y), (x), 0, A_e; (x − y); F = A_e² | σ empty: A_e = K, dim 1 = empty product, ideals 0 and K; (x, y): #N = 1, Ann = K·xy, dim 1; (x): N = {(0,0), (0,1)}, Ann = span{xy, x} = (x); 0: Ann = A_e; A_e: Ann = 0; (x − y): Ann = span{x + y, xy}, one monomial; F: dim F/(x, y)F = 2·1 | true; monomial generation needed | moved, unchanged |
| Reflection proof of Ann (ZDI addition) | 27 monomial ideals in boxes (), (1), (2), (3), (2,2), (2,3) (review) and by hand (2,2) | X^b ∈ Ann ⟺ for every X^c ∈ 𝔞 some b_i + c_i ≥ e_i ⟺ X^(e−1−b) ∉ 𝔞 (else X^b·X^(e−1−b) = X^(e−1) ≠ 0) | double annihilator returns 𝔞 | none |
| 2.3 route remark | A_(m,B), r = 1, m = B = 2 | length_A(A) = dim A = 4 (residue field k); length test: 4 ≤ ρ·4 with ρ = dim J/𝔪J = 1, equality, free | consistent with the direct dimension count of 2.3(a) | citation by title |
| Conventions C01 | OAI26lib `gauge` | k field, S arbitrary, X, Y `Module.Finite`, finrank X = finrank Y, equal kernels → u : X ≃ Y with u ∘ f = g | 1.2 is in the library in full | bullet rewritten |
| Renumbered 1.1 / 1.2 used in 5.3 / 5.6 | d = 2 over 𝔽₄; equal-kernel maps at a site | 5.3: #I = 2 and 3 < 4 = #𝔽₄ (hypothesis #I < #K of 1.1); 5.6: targets of dimension rmB on both sides (equal dimensions of 1.2) | references point to the right statements | ids only |

## Checks

Dependency check (`gate --candidate`), after the edits:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 188 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The unedited README gave 187 edges; the new edges go to DeformationAndDerivedPatchingAlgebra and ZeroDimensionalIdeals, both on main.

Section check (`gate --sections`), after the edits:

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:327: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:565: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:585: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:608: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:631: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 15 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 15 lines as on the unedited README (only the line numbers moved), and the review set them aside. They are structural, not a defect of the README. The supplier RankTestsAndBlockApproximation is a board design that precedes this roadmap in the merge order. It is neither on main nor an open pull request, so a check written into a clone of main cannot find it. No new line comes from the edits: no CYCLE, HELD, NO-NEEDS or UNSECTIONED.

Other checks run with the worker's own code:
- `design.validate_plan`: `[]`. `design.design_summary`: 6 layers, 28 targets, 64 tests, 2 gaps (2 for suppliers). The count was 30 / 69 / 0: two targets left, six tests went with them and one was added.
- `depgraph.sign_problems`: `[]`.
- `board.file_problems` on the three files: `[]`.
- `gates.manifest_text_problems` on sources.toml: `[]`.
- `roadmaps resolve` lists only the Part I board-design citation, as before.
- The renamed Mathlib names in the addition text were spot-checked at the pin: `IsLocalRing.length_restrictScalars` (RingTheory/LocalRing/Length.lean:55), `MvPolynomial.mem_ideal_span_monomial_image` (RingTheory/MvPolynomial/Ideal.lean:44), `IsLocalRing.map_mkQ_eq_top`, `Module.length_of_free_of_finite` and `Module.length_eq_finrank`.

Suggested.lean: the design stage has no companion Lean file, so nothing was elaborated and no `#check` comparison was run. The Conventions list of headlines it will state now omits the two statements that moved to suppliers.

Ownership against open pull requests: checked for the two moved statements with `roadmaps grep` over all 418 open heads and main, and with `roadmaps overlaps` for both suppliers; no owner, no competing id.

Sources: nothing fetched; no `needs-references.toml` written. OAI26lib Near.lean was read from the worker's cache for C01.

## For the maintainer

- The package stage must realise the two planned additions: `length-test-for-freeness` → DeformationAndDerivedPatchingAlgebra §7.11, end of Layer 7, and `monomial-ideals-of-truncated-polynomial-rings` → ZeroDimensionalIdeals §2.5, end of Layer 2. Their text is in the README's supplier contracts and in the plan's `gaps` detail.
- The section check on this worker still writes only the package README into a clone of main and applies no unit, so a needs-line citation of `§7.11` or `§2.5` is a blocking UNRESOLVED. If that still holds at the package stage, the brief's other form applies: state each statement as a section of this roadmap with a sentence saying where it belongs.
- Layer 1 was renumbered inside this unpublished design: 1.3 → 1.1 and 1.4 → 1.2. No roadmap or board package cites Part II's Layer 1. Its only declared consumer, TwistedBundlesAndHermitianPencils, uses 4.1, 4.3, 4.4, 6.4 and 6.5.
