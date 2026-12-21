# FIX-DESIGN-RankTestsAndBlockApproximationPartII~9

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~8`, a review of `0c507aa`. The review has:
- one finding, F01 (P2), which re-raises F01;
- no small corrections;
- no format notes.

Its "For the human reviewers" items are not findings, and nothing was changed for them. They are the scope of the finite-field extraction headline, and the staging question behind F01.

Files changed: none. `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml` are as the review read them.

## F01 (P2) — disputed

No edit. The finding's facts are accurate, and its mathematics is not in dispute: the review checks both units, and I recompute them below. I dispute the repair. A design repair cannot write `additions.json` or `additions/`. Replacing the plan's `gap:` prerequisites would misstate the plan. The design already has the form a design takes.

### Evidence, rechecked at content main `df766df`

- **The files asked for are outside a design repair.**
  - A design repair may edit `design/README.md`, `design/plan.json` and `sources.toml`, "nothing else".
  - The brief places the addition files after the design is accepted: "Every `gaps` entry of the accepted plan has a record under its slug".
  - The planning rule for designs says a statement that another roadmap should state is planned as `gap:<slug>` with a `gaps` entry. "This is planning, not a contract: the package leaves no gap, and writes each entry as a supplier addition". The README is to "list each planned addition under its supplier in 'Exact supplier contracts' as a section the package adds".
- **This design follows that rule.**
  - It has two `gaps` entries, each giving the supplier, the layer, the id and the full unit text in `detail`.
  - Two `### From TauCetiRoadmap.…` contracts each state "Section this roadmap adds".
  - `grep -c 'gap:'` and `grep -ci 'must provide'` on the README both give 0.
  - This round's brief itself lists both entries as "the statements the design planned for suppliers".
- **An accepted design has this form.** At its accepted-design commit, LanglandsParametersAndPacketsDictionary's folder held only `design/`, `reports/`, `sources.toml` and `target.md`:
  - the commit is board `acc96e2`, "REV-DESIGN-LanglandsParametersAndPacketsDictionary~2 (accepted)";
  - its README cited the planned `ReductiveGroups §9D.10` on its *Needs:* line 224;
  - `additions.json` and `additions/` first appear in its package submission, board `d79d0c5`.
- **The units still apply exactly as planned.** I made a scratch package: this README, the plan, an `additions.json` with two records, and the two units cut from the plan's `detail`. I ran the worker's own addition code on it against `TauCetiRoadmap/` at `df766df`.
  - `additions.package_problems`, `read_records` and `apply_package` all return `[]`.
  - `supplier_addition` reports no problem for either unit: `7.11` at the end of DeformationAndDerivedPatchingAlgebra Layer 7, and `2.5` at the end of ZeroDimensionalIdeals Layer 2.
  - `additions.next_ids` gives `['7.11']` and `['2.5']`.
- **Applying the units clears the citations.** I made a shared clone of content main `df766df`, wrote in both supplier READMEs as applied and Part I's board README, and committed locally.
  - `gate --sections` on this README then gives `sections: 0 finding(s)`.
  - Negative control: with main's ZeroDimensionalIdeals README restored, exactly the three `ZeroDimensionalIdeals §2.5` lines come back (README lines 137, 177 and 203).
  - The clone was deleted afterwards.
- **The suppliers have not moved.**
  - `git diff 0cd4930 df766df` is empty on both supplier folders.
  - DeformationAndDerivedPatchingAlgebra Layer 7 ends with `### 7.10` at line 1566, and Layer 8 starts at line 1597.
  - ZeroDimensionalIdeals Layer 2 ends with `### 2.4` at line 285, and Layer 3 starts at line 321.
- **No second adder.**
  - Board plans: the other `gaps` entries for DeformationAndDerivedPatchingAlgebra name §§1.10, 3.2, 4.6, 5.4–5.6, 5.8, 6.5, 6.7–6.8, 8.6 and R03.3. No other plan names ZeroDimensionalIdeals.
  - No board `additions.json` names either supplier.
  - `roadmaps overlaps`: the only open change to DeformationAndDerivedPatchingAlgebra is #3027. Its Layer 7 ends with §7.10 (line 1539), and Layer 8 starts at line 1570. ZeroDimensionalIdeals has no open change.
  - `roadmaps grep --fixed` finds neither `ZeroDimensionalIdeals §2.5` nor `DeformationAndDerivedPatchingAlgebra §7.11` on main or at any of the 409 open heads.
- **The other repairs are closed.**
  - Round 5 stated both results in sections of this roadmap, and review 5 refused that. Both statements are general, both owners are active roadmaps on main, and neither is completed or still in a pull request.
  - "Not actionable" is no answer to a gap finding, and the worker refuses it (`additions.gap_left_unanswered`).
  - Writing `roadmap:` prerequisites in place of `gap:` would record as supplied two sections that main does not have.

The review's own last paragraph asks a maintainer to settle this staging conflict before another identical repair request; see the last section.

## Adversarial pass

The changed text is empty. These rows recompute both planned units, because the finding asks for them to be delivered, and check the facts the review relies on.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11 bound and equality | A = ℤ/9 (length 2): M = ℤ/3, n = 1; ℤ/9 ⊕ ℤ/3, n = 2; (ℤ/9)² with the standard basis | lengths 1, 3, 4 against n·2 = 2, 4, 4. The presentation kernels 3ℤ/9, 0 ⊕ 3ℤ/9 and 0 have lengths 1, 1, 0 = n·2 − length | equality exactly for the basis | none |
| §7.11 local form | A = ℤ/9, M = ℤ/9 ⊕ ℤ/3; M = (ℤ/9)² with the family (1,1), (1,2) | first: ρ = dim over 𝔽₃ of M/3M = 2, length 3 < 2·2 = 4, not free. Second: the classes mod 3 have determinant 2 − 1 = 1 ≠ 0; over ℤ/9 the determinant is 1, a unit, so a basis; length 4 = 2·2 | holds | none |
| §7.11, not local | A = ℤ/6 (length 2): M = ℤ/2 with generator 1; M = A with generator 5; M = A with the family (2, 3) | 1 < 2, not a basis; 2 = 2, a basis (5 is a unit); 2 < 4, not a basis (3·2 = 0) | holds without locality | none |
| §7.11 degenerate cases | zero ring; n = 0 | zero ring: 0 = n·0, and every family is a basis of 0. n = 0: M = 0, 0 = 0·length(A) | holds | none |
| §7.11 hypotheses needed | A = ℤ, M = ℤ × ℤ/2 with two generators; 𝔽₄ over 𝔽₂ | ∞ = 2·∞ although the family is not a basis; length 1 over 𝔽₄ against dimension 2 over 𝔽₂ | finite length and residue degree 1 are needed | none |
| §7.11 algebra form | A = 𝔽₃[ε]/(ε²) over k = 𝔽₃ (residue field 𝔽₃ = k); M = A and M = k | lengths 2, 1 and dimensions 2, 1 | agree | none |
| §2.5 annihilator and test | e = (3, 2), 𝔞 = (x², t) | box monomials in 𝔞: x², t, xt, x²t; N = {(0,0), (1,0)}. Reflected: x²t, xt. For g = Σ g_ab x^a t^b: g·t = 0 gives g_00 = g_10 = g_20 = 0, and g·x² = 0 gives g_01 = 0, so Ann = span{xt, x²t}, dimension 2 = #N. x²t·f = f_00 x²t and xt·f = f_00 xt + f_10 x²t: both vanish iff f_00 = f_10 = 0 iff f ∈ 𝔞, dimension 4 = 6 − 2 | both directions hold | none |
| §2.5 free form | the same 𝔞, F free of rank 2 | dim F = 12, dim 𝔞F = 8, dim F/𝔞F = 4 = 2·#N | holds | none |
| §2.5 Check on (x) | e = (2, 2), 𝔞 = (x) | N = {(0,0), (0,1)}; reflected xy and x. For g = a + bx + cy + dxy, g·x = ax + cxy = 0 iff a = c = 0, so Ann = span{x, xy} = (x) | agrees with the unit's Check | none |
| §2.5 non-monomial control | e = (2, 2), (x − y), characteristic 0 and characteristic 2 | (a + bx + cy + dxy)(x − y) = ax − ay + (c − b)xy, so Ann = span{x + y, xy}, dimension 2. Its only box monomial is xy: x(x − y) = −xy ≠ 0, also in characteristic 2. The monomial test gives N = {(0,0), (1,0), (0,1)} with common kernel span{xy}, of dimension 1, while (x − y) has dimension 2 | generation by monomials is needed | none |
| §2.5 extremes | 𝔞 = 0; 𝔞 = A_e; some e_i = 0; σ empty | Ann(0) = A_e; N(A_e) is empty, so Ann = 0 and the test is vacuous, giving A_e; e_i = 0 gives 1 ∈ ideal, so A_e = 0 is not local; σ empty gives A_e = K, a box of one exponent, dimension 1 | consistent | none |
| Gate effect of the units | the section probe at `df766df` | UNRESOLVED lines citing the additions: 4 on main (lines 137, 177 twice, 203); 0 with both units and Part I written in; 3 (the `ZeroDimensionalIdeals §2.5` lines) with the §7.11 unit alone | the citations resolve once the units are placed | none |

## Supplier citations of the cited additions

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | planned unit; applies at the end of Layer 2 at `df766df` | yes, in the unit: box basis, locality, residue field K | the module structure over A_(m,B) |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | planned unit; applies at the end of Layer 7 at `df766df` | yes, in the unit: bound, equality iff basis, local and algebra forms | used for A_(m,B), of length mB |
| 2.3 | ZeroDimensionalIdeals §2.5 | as above | yes: dim A_e = ∏ e_i | dim A_(m,B) = mB |
| 2.4 | ZeroDimensionalIdeals §2.5 | as above | yes: quotient bases, annihilators, tests on free modules of finite rank | e = (m, B) |

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 226 edges, 0 problem(s)
```

There is no UPWARD line and no CYCLE line.

**Section check** (`gate --sections`):

```text
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:137: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: DeformationAndDerivedPatchingAlgebra §7.11: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:177: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:203: ZeroDimensionalIdeals §2.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:327: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:346: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:565: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:585: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:608: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:632: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:666: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:692: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:727: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:749: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 19 finding(s) against df766df584c9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 19 lines as in the last two rounds, and nothing was edited.
- **Lines 137, 177 (two) and 203** are F01's two planned additions. The probe above shows they resolve once the units are in their suppliers: 0 findings.
- **The other 15 lines** cite Part I, RankTestsAndBlockApproximation. Part I is a board design, line 513 of the merge order, with §§1.1–1.3 at its design README lines 36, 56 and 78. The review also set these aside as false positives. The probe with Part I's README written in gives 0 findings.
- There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Not run.**
- *Lean.* This is a design, with no `Suggested.lean`. No `#check @name` comparison was made, and no elaboration.
- *Sources.* Nothing was fetched, and no `needs-references.toml` was written. The pinned Mathlib declarations the units use are at the pin `9a422c5`:
  - `RingTheory/Length.lean` lines 47, 168, 245, 271 and 292;
  - `RingTheory/LocalRing/Module.lean:68`;
  - `RingTheory/LocalRing/Length.lean:55`;
  - `RingTheory/MvPolynomial/Ideal.lean:44`;
  - `RingTheory/MvPolynomial/Basic.lean:201`.

**Ownership against open pull requests.** I checked with `roadmaps grep` over main and the 409 open heads.
- For annihilators of monomial ideals, the only hit is PadicHodgeTheory's unrelated Koszul annihilator.
- For the length test, there is no match.
- `roadmaps overlaps` was run for both suppliers.

No other owner and no second adder of §7.11 or §2.5 was found.

## For the maintainer

- **F01 needs a human decision; another repair round cannot settle it.** The two placements have alternated:

  | rounds | placement | next review |
  |---|---|---|
  | 2–4, 6–8 | planned additions (`gaps` entries, contracts, ids §7.11 and §2.5) | reviews 2, 3, 4, 6, 7 and 8: "deliver `additions/`" |
  | 5 | own sections of this roadmap | review 5: "both belong to the active owners on main" |

  A design repair cannot write `additions/`, and the worker refuses "not actionable" for a gap finding. So F01 is marked disputed again, and the board's rule that parks re-raised "not actionable" findings does not stop the loop by itself. Review 8 asks the same: "please settle the staging conflict before another identical repair round".

  Suggested settlement: accept the design with its two planned additions, as LanglandsParametersAndPacketsDictionary's was. The package stage then writes, from the plan's `detail`, at the same ids:
  - `additions/length-test-for-freeness.md`;
  - `additions/monomial-ideals-of-truncated-polynomial-rings.md`, with its theorem for ZeroDimensionalIdeals' `Suggested.lean`;
  - `additions.json`.

  This round's simulation shows both units apply cleanly at `df766df`.
- **Not findings, unchanged.** The review's scope question, the finite-field extraction headline of §6.4, is for the maintainers.
- **Names other roadmaps cite.** None changed. No section, heading or id was renamed or renumbered.
