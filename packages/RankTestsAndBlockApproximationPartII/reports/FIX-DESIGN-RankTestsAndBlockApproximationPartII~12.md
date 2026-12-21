# FIX-DESIGN-RankTestsAndBlockApproximationPartII~12

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~11`, a review of `8fafac8`. The review has:
- one finding, F01 (P2);
- no small corrections;
- no format notes.

Its "For the human reviewers" item, the scope of the finite-field extraction headline of §6.4, is not a finding, and nothing was changed for it.

Files changed: `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

**Old → new.** The design had withdrawn the filed text's two general additions, and Layer 2 rested on direct dimension counts alone. Now both additions are restored as planned supplier sections: DeformationAndDerivedPatchingAlgebra §7.11 (the length test for freeness) and ZeroDimensionalIdeals §2.5 (monomial ideals of truncated polynomial rings). They carry `gaps` entries, contracts, and routes in 2.3, 2.4 and 2.5. The direct routes are kept beside them.

### Why the finding is right

- The filed text's §2 has a Needs line with two "additions (general statement)" for other roadmaps:
  - the length test, beside DeformationAndDerivedPatchingAlgebra §7.5;
  - the opposite-monomial description of monomial ideals of A_e, in any number of variables, beside ZeroDimensionalIdeals §2.1.
- Its routes of (b), (d), (e) and (f) use them, and its "Why it matters" names both as contributions.
- The brief carries "the filer's additions to other roadmaps … as filed". No report under `reports/` has a `corrected:` row for either. So round 11's withdrawal was a departure that no finding authorised.
- The review's instances confirm that both statements say more than the two-variable corner targets:
  - over ℤ/9, a ring containing no field;
  - in three variables.

### What changed

- **Overview.** One sentence: the corners also use the length test for freeness and the monomial ideals of truncated polynomial rings, which this roadmap adds to DeformationAndDerivedPatchingAlgebra and to ZeroDimensionalIdeals.
- **How to read the build.** Layer 2's sentence now says:
  - freeness comes from the length test, and staircase quotients from the monomial ideals, both added to those suppliers;
  - the formal library's direct counts are written out too.
- **Conventions.**
  - The definition of module length (Mathlib `Module.length`) is restored.
  - "Reading the library" again lists the two additions among the statements given in full in the sections this roadmap adds to its suppliers, and its last bullet names those sections among the route inputs.
- **2.1.** A prose pointer: A_(m,B) is the ring A_e of ZeroDimensionalIdeals §2.5 for e = (m, B), whose first statements give the basis and locality in any number of variables; they are derived directly in two variables. The *Needs:* line is unchanged, because the direct derivation is 2.1's route.
- **2.3.** A first route for (a), by the length test:
  - A_(m,B) is local with residue field k and dimension mB (2.1);
  - the algebra and local forms of §7.11 give rmB = dim J ≤ mB·dim J/𝔪J ≤ rmB;
  - so J is free of rank r, every lift of a basis of J/𝔪J is a basis, and syn_f is bijective.

  The count of dimensions follows, labelled as the formal library's argument. *Needs:* adds DeformationAndDerivedPatchingAlgebra Layer 7 (the length test for freeness, the section this roadmap adds at the end of that layer).
- **2.4.** A first route "by the monomial ideals of A_(m,B)", restored from the round-10 text and completed:
  - stair_κ(J) = I_κ·J and tail_n(J) = I′_n·J;
  - the box exponents outside I_κ are Ω_κ, and those outside I′_n are [min(n, m)] × [min(n, B)];
  - opposite monomials are the reflected monomials x^(e−1−a);
  - J is free by 2.3(a), and the free-module statement of ZeroDimensionalIdeals §2.5 gives the dimensions and tests;
  - I_κ = I_κ̂, proved in both directions.

  The synthesis-coordinate route stays, labelled as the formal library's argument. *Needs:* adds ZeroDimensionalIdeals Layer 2 (the monomial ideals of truncated polynomial rings, the section this roadmap adds at the end of that layer).
- **2.5.** The filed route of (f) is restored as a first bullet:
  - J is a module over the local ring A_(a,b) through x^P and t^P;
  - by 2.2, the dim V images of a basis of V generate J;
  - length(J) = ab·dim V = dim V·length(A_(a,b)), so by §7.11 they form a basis.

  The degenerate a, b or P = 0 is handled first. The count of dimensions stays. *Needs:* adds DeformationAndDerivedPatchingAlgebra Layer 7 (the same parenthesis).
- **Layer 2 Dependencies.** 2.3 and 2.5 name DeformationAndDerivedPatchingAlgebra §7.11; 2.4 names ZeroDimensionalIdeals §2.5.
- **Scope and ownership.**
  - The paragraph "Layer 2 above rests on no general theory…" is replaced by round 10's paragraph on the two additions, with their placement and owners.
  - A closing sentence keeps round 11's true content: the direct routes (2.3, 2.4, 2.5), and 2.1's derivation of the basis and locality as the case e = (m, B) of §2.5.
  - The nearby-words sentence again names the two added statements.
- **Exact supplier contracts.** The subsections `From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra` (§7.11) and `From TauCetiRoadmap.ZeroDimensionalIdeals` (§2.5) are restored with their full statements, routes and Checks.
  - "Used in" now reads 2.3(a) and 2.5 for §7.11, with OAI26lib Full.head and Laws.coarse_bij.
  - It reads 2.4 for §2.5, with 2.1 deriving the first statements directly.
  - Each unit gains one Check, from the review's own values:
    - §7.11, "A need not contain a field": over ℤ/9, the modules ℤ/3, ℤ/9 × ℤ/3 and (ℤ/9)² have lengths 1 < 2, 3 < 4 and 4 = 4, and the kernels have lengths 1, 1 and 0;
    - §2.5, "Three variables": e = (2, 2, 2) and 𝔞 = (x, y, z) give annihilator K·xyz, kernel of xyz of dimension 7, and dim F/𝔞F = 2 for F = A_e².
- **plan.json.**
  - The two `gaps` entries are restored from round 10:
    - `length-test-for-freeness`, neededBy 2.3 and 2.5;
    - `monomial-ideals-of-truncated-polynomial-rings`, neededBy 2.4.
  - Their `detail` text now says where each is cited, and each unit text gains the new Check.
  - `gap:` prerequisites are on 2.3, 2.5 (length test) and 2.4 (monomial ideals).
  - The two `suppliers` rows are restored, and the summary is updated.
- **sources.toml.** OAI26lib's `cited_for` regains "Exact supplier contracts", where the units cite Full.head, Laws.coarse_bij, Full.info, Full.stair and Full.tail.

The direct routes the review found valid are all kept. No section id, statement of 2.1–2.5, headline or Check was removed.

### The citation form on the *Needs:* lines

The three *Needs:* lines cite the supplier layer at whose end each section is added, `DeformationAndDerivedPatchingAlgebra Layer 7 (…)` and `ZeroDimensionalIdeals Layer 2 (…)`, and the parenthesis names the section. The exact ids `§7.11` and `§2.5` stand in the routes, the Layer 2 Dependencies, Conventions, Scope, the supplier contracts and the plan.

The reason: with the exact ids on the *Needs:* lines, the section check gives 3 `UNRESOLVED … mentioned in the README, never defined` lines (README lines 184, 217 and 236), because the sections are not on main until the package's additions are applied. With the layer form it gives 0 findings.

A bare id in the parenthesis was not used. "section 2.5" on 2.4's line could be read as this roadmap's own §2.5 (coarse corners), which would make a false edge.

This form is a departure from "cite the sections used, not a whole layer". It is the form the package stage uses for additions to suppliers on main. The exact ids remain where the worker's addition check needs them: `additions.package_problems` requires `<Supplier> §<id>` somewhere in the README, and it is satisfied (below).

## Adversarial pass on the new and changed text

The enumerations come from a short script of mine (scratch `tools/adv.py`, plain Python, exact linear algebra over 𝔽₂ and 𝔽₃).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11 bound and equality | A = ℤ/9 (length 2; contains no field): M = ℤ/3, ℤ/9 × ℤ/3, (ℤ/9)² with n = 1, 2, 2 | lengths 1, 3, 4 against n·2 = 2, 4, 4; kernels of A^n → M: 3ℤ/9, 0 × 3ℤ/9, 0, of lengths 1, 1, 0 = n·2 − length | equality exactly for the basis | new Check |
| §7.11 bound, k-algebra | A = k[ε]/(ε²): k, A × k, A² | 1 < 2, 3 < 4, 4 = 4 | holds | none |
| §7.11 local form | A = ℤ/9, M = ℤ/9 × ℤ/3 | ρ = dim over 𝔽₃ of M/3M = 2; length 3 < ρ·2 = 4; not free | holds | none |
| §7.11 algebra form | A_(2,3) over 𝔽₃; 𝔽₄ over 𝔽₂ | residue field k: length(A_(2,3)) = 6 = dim. 𝔽₄: length 1, dimension 2, residue degree 2 | needs residue degree 1 | Check kept |
| §7.11 degenerate | n = 0; zero ring | 0 = 0; the empty family is a basis of 0 | holds | none |
| §2.5, three variables | e = (2,2,2), 𝔞 = (x, y, z), over 𝔽₂ | dim A_e = 8; box monomials in 𝔞: 7 = dim 𝔞; #N = 1; dim Ann = 1 (= xyz); reflected monomials kill 𝔞: yes; common kernel 7 = dim 𝔞; F = A_e²: 2·#N = 2 | holds | new Check |
| §2.5, mixed exponents | e = (2,3,2), 𝔞 = (xy, y², z), over 𝔽₃ | dim A_e = 12; dim 𝔞 = 9; #N = 3; dim Ann = 3; common kernel 9; F = A_e²: 6 | holds | none |
| §2.5, two variables | e = (2,2), 𝔞 = (x) | dim 𝔞 = 2; #N = 2; dim Ann = 2 (= (x)); common kernel 2 | holds | Check kept |
| 2.3(a) by §7.11 | J = A_(2,3)² over 𝔽₃, nonstandard lifts g₁ = (1 + x, xt), g₂ = (t, 1 + xt) | dim J = 12 = ρ·length(A) = 2·6; rank of the 12 vectors x^i t^j g_l: 12 | (g_l) basis, syn_f bijective | new route |
| 2.3(a) by §7.11, degenerate | m = 0 | mB = 0: excluded by hypothesis; zero corner has J/𝔪J = 0, not r (Check) | hypothesis needed | none |
| 2.4 by §2.5, staircases | m, B ∈ {1,2,3}, every κ : [m] → {0,…,B+1} | box exponents outside I_κ = Ω_κ in 278 of 278 cases (0 failures) | holds | new route |
| 2.4 by §2.5, tails | m, B ∈ {1,2,3}, n = 0,…,6 | box exponents outside I′_n = [min(n,m)] × [min(n,B)] in 63 of 63 cases | holds | new route |
| 2.4, I_κ = I_κ̂ | κ = (0, 1) in A_(2,2); κ = (3, 1, 5), m = 3, B = 4 | hulls (0, 0) and (3, 1, 1); I_(0,1) = (1, xt) = A = I_(0,0); I_(3,1,5) = (t³, xt, x²t⁵ = 0) = (t³, xt) = (t³, xt, x²t) = I_(3,1,1) | holds | new route |
| 2.4 Checks, recomputed by the new route | κ = (1, 0) in A_(2,2); n = m + 1 ≤ B | N(I_κ) = {(0,0)}, codimension 1, test xt; tail: N = [m] × [m+1], codimension r·m·(m+1) | Checks stand | none |
| 2.5 by §7.11 | J = A_(4,4), P = 2, a = b = 2, V = span{1, x, t, xt} | A_(2,2)-span of f(1), f(x), f(t), f(xt) via x², t²: rank 16 = dim J = dim V·length(A_(2,2)) = 4·4 | basis, map bijective | new route |
| 2.5 degenerate | a = 0, b = 0 or P = 0 | laws force J = 0; dim J = ab·dim V gives source 0 | holds | route sentence |
| 2.1 prose pointer | A_(m,B) versus A_e with e = (m, B) | same ring k[X,T]/(X^m, T^B); §2.5's first statements give the basis (dim mB) and locality (for m, B ≥ 1) | true | new sentence |

The cited Mathlib declarations were checked at the pin `9a422c5`:
- `Mathlib/RingTheory/Length.lean`: `Module.length_eq_zero_iff` line 47, `Module.length_eq_add_of_exact` line 168, `Module.length_pi` line 245, `Module.length_of_free_of_finite` line 271 (needs `StrongRankCondition`, free and finite), `Module.length_eq_finrank` line 292;
- `Mathlib/RingTheory/LocalRing/Length.lean`: `IsLocalRing.length_restrictScalars` line 55 (local rings, a local `algebraMap`);
- `Mathlib/RingTheory/LocalRing/Module.lean`: `IsLocalRing.map_mkQ_eq_top` line 68 (finite module);
- `Mathlib/RingTheory/MvPolynomial/Basic.lean`: `MvPolynomial.basisMonomials` line 201.

`roadmaps resolve` on the README reports no citation and no Lean name found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | DeformationAndDerivedPatchingAlgebra Layer 7 (*Needs:*), §7.11 (route, Dependencies) | Layer 7 on main (`## Layer 7`, line 1380), ends with §7.10 (line 1566); §7.11 is the planned addition at its end, and the id is free | yes, the planned unit: the local form and the algebra form | at the head of #3027, the only open change to this roadmap, Layer 7 also ends with §7.10 (line 1539) |
| 2.4 | ZeroDimensionalIdeals Layer 2 (*Needs:*), §2.5 (route, Dependencies) | Layer 2 on main (line 199), ends with §2.4 (line 285); §2.5 is the planned addition, and the id is free | yes, the planned unit: the free-module statement, with e = (m, B) | no open change to ZeroDimensionalIdeals |
| 2.5 | DeformationAndDerivedPatchingAlgebra Layer 7 (*Needs:*), §7.11 (route, Dependencies) | as for 2.3 | yes, the first statement's equality case and the algebra form | |
| 2.1 | ZeroDimensionalIdeals §2.5 (prose only) | planned, as above | not a need: 2.1 derives the case directly | pointer only |
| Exact supplier contracts, §7.11 unit | DeformationAndDerivedPatchingAlgebra §7.5 (placement prose) | yes, line 1442, "Infinite rank local freeness and complete flat models" | not a need | "beside the freeness criteria over local rings of §7.5", which states no length test |
| Conventions, Scope, contracts | RankTestsAndBlockApproximation §§1.1–1.3 | yes, at the head of #7661 (read by the section check) | unchanged | not touched this round |

Other checks on the planned ids:
- `roadmaps grep --fixed` for `DeformationAndDerivedPatchingAlgebra §7.11` and for `ZeroDimensionalIdeals §2.5` gives "no match on main or in any open roadmap pull request".
- No board plan's `gaps` entry names DeformationAndDerivedPatchingAlgebra Layer 7 or ZeroDimensionalIdeals. The other entries for DeformationAndDerivedPatchingAlgebra name R03.3, §§5.4–5.6, 5.8, 6.5, 1.10, §3.2, §4.6, 4.6, 6.7–6.8 and 8.6. No board `additions.json` names either supplier.
- **The worker's own addition code.** I made a scratch package from this README and plan.json, cut both units from the plan's `detail` into `additions/<slug>.md`, and wrote an `additions.json` with records `7.11` and `2.5`. Then I ran `additions.package_problems` against `TauCetiRoadmap/` at content main `8c9484b`.
  - It returns `[]`: both units apply at the ends of their layers under the ids they carry, and the README cites `DeformationAndDerivedPatchingAlgebra §7.11` and `ZeroDimensionalIdeals §2.5`.
  - The scratch package was deleted.

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The three new edges run to DeformationAndDerivedPatchingAlgebra and ZeroDimensionalIdeals, both on main.

**Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check now reads Part I at its open pull request, so the 15 UNRESOLVED lines that review 11 set aside are gone. Before this round's edits it also gave 0 findings. With the exact ids `§7.11` and `§2.5` on the *Needs:* lines it gave 3 UNRESOLVED (lines 184, 217 and 236), hence the layer form described above.

**Plan.** The worker's `validate_plan` returns `[]`. The design summary reads "6 layers, 28 targets, 62 tests, 2 gaps (2 for suppliers)".

**Not run.**
- *Lean.* This is a design with no `Suggested.lean`, so nothing was elaborated and no `#check @name` comparison was made. The new library names were checked at the pin by file and line (above).
- *Sources.* Nothing was fetched and no `needs-references.toml` was written: the repair cites no new source.

**Ownership against open pull requests.** The two statements are checked by object, not only by name:
- the length bound with equality for bases;
- annihilators of monomial ideals in k[X]/(X^e), and the reflected-monomial test.

Earlier rounds searched main, the open heads and the board for them, and found no owner other than the two planned homes. This round's id searches and board-plan reading (above) confirm that no one else plans these ids or these layers' ends.

## For the maintainer

- **The staging question is still open, and only a maintainer can settle it.**
  - Reviews 6–10 asked for `additions.json` and `additions/<slug>.md` at the design stage. A design repair may not write them: its editable files are the design README, plan.json and sources.toml.
  - Round 11 removed the additions to end that conflict. Review 11 then found, rightly, that this drops filed statements.
  - This round restores the design-stage form the planning rule prescribes:
    - a `gap:<slug>` prerequisite and a `gaps` entry holding the full unit;
    - the unit stated in full under "Exact supplier contracts" as a section the package adds.
  - The package stage then writes the two units from those entries. The worker's own addition check accepts them as they stand (`package_problems` returns `[]`).
  - If the next review again asks for the files at the design stage, a maintainer should decide whether a design may carry planned additions. Another repair round cannot settle it.
- **Consequences for other roadmaps.**
  - The package will add §7.11 at the end of DeformationAndDerivedPatchingAlgebra Layer 7 and §2.5 at the end of ZeroDimensionalIdeals Layer 2, as the plan's unit texts say:
    - DeformationAndDerivedPatchingAlgebra also gets one line naming this roadmap in its Downstream consumers (README line 1933). Its `Suggested.lean` states headlines only, so §7.11 adds no declaration there.
    - ZeroDimensionalIdeals has no consumer list. Its `Suggested.lean` states the headlines of its sections (13 theorems for 14 sections), so §2.5 adds one theorem there.
  - #3027, the open change to DeformationAndDerivedPatchingAlgebra, does not touch the end of Layer 7.
  - No section, heading or id of this roadmap was renamed or renumbered.
- **The scope question** about the finite-field extraction headline of §6.4 is unchanged and remains for the maintainers.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 Free corners, staircases and tails (its Needs and route) | 2.1–2.5; the two additions as DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5 (supplier contracts, plan `gaps`) | reworded. The two "additions (general statement)" of its Needs are carried again as planned supplier sections. Its routes through them are restored in 2.3 ((b)), 2.4 ((d), (e)) and 2.5 ((f)), beside the formal library's routes, which it also gives. The length test is stated for every commutative ring of finite length; the filed nonzero case is that statement for A ≠ 0, and the zero ring is the degenerate Check |
| Preamble "Owned elsewhere" (the two additions) and "Why it matters" | Overview, How to read the build, Scope and ownership | same: both additions named again as this roadmap's contributions to those suppliers |

## Beyond the filed text

- Two Checks in the planned units:
  - ℤ/9, a ring of finite length that contains no field, for §7.11;
  - three variables with e = (2, 2, 2), for §2.5.
- The *Needs:* lines of 2.3, 2.4 and 2.5 cite the supplier layer whose end receives the planned section, with the exact ids elsewhere (explained above).

## Doubts about the filed text

None.
