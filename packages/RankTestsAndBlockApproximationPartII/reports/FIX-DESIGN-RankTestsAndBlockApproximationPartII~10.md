# FIX-DESIGN-RankTestsAndBlockApproximationPartII~10

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~9`, a review of `c417060`. The review has:
- one finding, F01 (P2), which re-raises F01;
- no small corrections;
- no format notes.

Its "For the human reviewers" items are not findings, and nothing was changed for them. They are the scope of the finite-field extraction headline of §6.4, and the staging conflict behind F01.

Files changed: none. `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml` are as the review read them.

## F01 (P2) — disputed

No edit. The finding's facts are accurate, and it raises no mathematical objection: the review checks both units and finds them sound, and I recompute them below. I dispute only the repair it asks for. That repair writes files a design repair may not write, and the two repairs a design repair can make have each been made and refused. The design is in the form the design rules give it.

### Evidence, rechecked at content main `8c9484b`

- **The files asked for cannot be written here.**
  - The review asks for `additions/length-test-for-freeness.md`, `additions/monomial-ideals-of-truncated-polynomial-rings.md` and `additions.json`.
  - A design repair may edit `design/README.md`, `design/plan.json` and `sources.toml`, "nothing else".
  - The worker enforces this. The files a design fix may submit are its report, the manifest and the two design files. Supplier-addition files are allowed only to a job that writes the package: the package job, its fixes, or a red-team fix on its board pull request.
- **The design has the form the design rules prescribe.**
  - The rule for designs is to plan such a statement as `gap:<slug>` with a `gaps` entry naming the supplier and its layer. In its words: "This is planning, not a contract: the package leaves no gap, and writes each entry as a supplier addition". The README is to "list each planned addition under its supplier in 'Exact supplier contracts' as a section the package adds".
  - This design does exactly that:
    - `plan.json` has two `gaps` entries, each with its supplier, layer, id and the full unit text in `detail`;
    - README lines 840–871 state both units in full, under "Section this roadmap adds";
    - the README has no `gap:` token and no "must provide".
  - This round's brief lists both entries as "the statements the design planned for suppliers".
  - The design's last step is "then replace the gap prerequisites with the delivered references". It depends on the delivery, so it cannot be done first: `roadmap:` prerequisites would record two sections main does not have as supplied.
- **The other two repairs are closed.**
  - *State them here.* Round 5 made §§1.3–1.4 sections of this roadmap. Review 5 re-raised F01 against that: "an active supplier on main receives a general addition, while a local statement is the alternative for a consumer-specific result or a completed/open supplier". That reading matches the brief:
    - both statements are general (any commutative ring of finite length; any finite σ with every e_i ≥ 1);
    - both owners are active roadmaps on main under `TauCetiRoadmap/`.
  - *Not actionable.* Ruled out for a gap finding by this round's brief: "a finding about a gap is repaired that way, never marked not actionable".
- **The suppliers and ids are unchanged, so the units still apply as planned.**
  - `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`:
    - Layer 7 ends with `### 7.10` (line 1566), followed by Examples (1589), Dependencies (1593) and Layer 8 (1597);
    - its only "7.11" strings (lines 1285 and 2041) cite Boxer–Calegari–Gee–Pilloni, a source, which is no reason to skip the id;
    - the only open change to this roadmap is #3027, whose Layer 7 also ends with §7.10 (line 1539), with Layer 8 at line 1570.
  - `TauCetiRoadmap/ZeroDimensionalIdeals/README.md`:
    - Layer 2 ends with `### 2.4` (line 285), followed by Examples (309), Dependencies (316) and Layer 3 (321);
    - its "2.5" strings are Sturmfels's Proposition 2.5 and display (2.5), both source locators.
  - `roadmaps grep --fixed` for `ZeroDimensionalIdeals §2.5` and for `DeformationAndDerivedPatchingAlgebra §7.11` gives "no match on main or in any open roadmap pull request".
- **No second adder.**
  - Every board `plan.json` `gaps` entry naming either supplier was read. Of the others, none names ZeroDimensionalIdeals, and none names Layer 7 of DeformationAndDerivedPatchingAlgebra:
    - HilbertModularVarietiesAndShimuraCurvesPartII: R03.3;
    - PotentialAutomorphyInfrastructurePartII: §§5.4–5.6, 5.8 and 6.5;
    - EtaleDualityAndPerverseSheavesPartII: 1.10;
    - LocalGaloisDeformationRingsPartII: §3.2;
    - CompletedCohomologyAndLocalGlobalCompatibilityPartII: §4.6;
    - AutomorphyLiftingBeyondTaylorWiles: 4.6, 6.7–6.8 and 8.6.
  - No board `additions.json` names either supplier.

The review's own last paragraph says this needs a maintainer decision, not another repair round. See "For the maintainer".

## Adversarial pass

There is no changed text. The rows recompute both planned units, because the finding asks for them to be delivered, and the facts the finding relies on. The enumerations were run by a short script of my own over finite fields and finite rings; the counts are below.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11 bound and equality, local | A = ℤ/9 (length 2); M = ℤ/3 with n = 1 and 2, ℤ/9 ⊕ ℤ/3 with n = 2, (ℤ/9)² with n = 2; every generating family | lengths 1, 1, 3, 4 against n·2 = 2, 4, 4, 4. Generating families: 2, 8, 432, 3888. Bases among them: 0, 0, 0, 3888, so equality holds for exactly the bases | holds both ways | none |
| §7.11 not local | A = ℤ/6 (length 2); M = ℤ/2 (n = 1), A (n = 1), A (n = 2) | 1 < 2 with 0 of 1 generating families a basis; 2 = 2 with 2 of 2 a basis (1 and 5); 2 < 4 with 0 of 24 a basis | holds without locality | none |
| §7.11 more local rings | A = ℤ/4: M = (ℤ/2)², ℤ/4 ⊕ ℤ/2, n = 2; A = ℤ/8: M = ℤ/4, n = 1 | 2 < 4 (6 generating pairs), 3 < 4 (24), 2 < 3 (2); no basis in any | holds | none |
| §7.11 hypotheses needed | A = ℤ, M = ℤ × ℤ/2 with two generators; 𝔽₄ over 𝔽₂ | ∞ = 2·∞ although 2·(0,1) = 0, so the family is not a basis; length 1 over 𝔽₄ against dimension 2 over 𝔽₂ | finite length and residue degree 1 are needed; both Checks of the unit stand | none |
| §7.11 degenerate | n = 0; the zero ring | M = 0 and 0 = 0·length(A), and the empty family is a basis; over the zero ring, 0 = n·0, and every family is a basis of 0 | holds | none |
| §2.5 annihilator and test, all monomial ideals | boxes e = (1), (2), (3), (2,2), (2,3), (3,2), (1,4), (3,3), (2,2,2), over 𝔽₂ and 𝔽₃ | 2, 3, 4, 6, 10, 10, 5, 20 and 20 monomial ideals, 80 in all over each field. For each: the dimension of the annihilator, the rank of the reflected monomials x^(e−1−a) (a ∈ N(𝔞)), and the rank of both together are all #N(𝔞); the common kernel of multiplication by the reflected monomials has dimension #(box ∖ N(𝔞)) and spans the same space as the box monomials of 𝔞. Mismatches: 0 | both directions hold | none |
| §2.5 worked case | e = (3, 2), 𝔞 = (x², t) | N = {(0,0), (1,0)}; reflected x²t, xt; Ann = span{xt, x²t}, dimension 2; x²t·f = f₀₀x²t and xt·f = f₀₀xt + f₁₀x²t vanish iff f₀₀ = f₁₀ = 0, so dim 𝔞 = 4 = 6 − 2 | agrees with the review's computation | none |
| §2.5 Check on (x) | e = (2, 2), 𝔞 = (x) | N = {(0,0), (0,1)}; reflected xy, x; g = a + bx + cy + dxy has g·x = ax + cxy = 0 iff a = c = 0, so Ann = span{x, xy} = (x) | agrees with the unit's Check | none |
| §2.5 non-monomial control | e = (2, 2), ideal (x − y), over 𝔽₂, 𝔽₃, 𝔽₅ | the ideal has dimension 2 (x − y and xy); Ann has dimension 2 with basis x + y, xy in each characteristic; its only box monomial is xy | generation by monomials is needed; the Check stands | none |
| §2.5 free form | 𝔞 = (x², t) in A_(3,2), F free of rank 2 | dim F = 12; 𝔞F = 𝔞², of dimension 8; dim F/𝔞F = 4 = 2·#N | holds | none |
| §2.5 extremes | 𝔞 = 0; 𝔞 = A_e; some e_i = 0; σ empty | Ann(0) = A_e and N is the box; N(A_e) is empty, Ann = 0 and the test is vacuous, giving A_e; e_i = 0 puts 1 in the ideal, so A_e = 0, not local; σ empty gives A_e = K, a box of one exponent, dimension 1 = the empty product | consistent with the Checks | none |
| Citations of the units | `gate --sections` at `8c9484b` | 4 UNRESOLVED lines cite the units (137, 177 twice, 203), the same 4 as at `df766df`. Round 9's probe with both units written in gave 0 | unchanged; resolved by delivery | none |

## Supplier citations of the cited additions

"Found" means that the planned unit applies at that id at the end of its layer on main `8c9484b`, with the layer boundaries given above.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | planned unit (plan `gaps`, README lines 855–871); id free at the end of Layer 2 | yes: box basis, locality with residue field K | e = (m, B) |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | planned unit (plan `gaps`, README lines 840–853); id free at the end of Layer 7 | yes: the local form, and length equal to dimension when the residue degree is 1 | for A_(m,B), of length mB |
| 2.3 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: dim A_e = ∏ e_i | dim A_(m,B) = mB |
| 2.4 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: quotient bases, reflected annihilators, the test, and the form on free modules of finite rank | for I_κ and I′_n, which are generated by monomials |

The pinned declarations the units' routes use were opened again:
- Mathlib `9a422c5`:
  - `RingTheory/Length.lean`: `Module.length_eq_add_of_exact` (168), `Module.length_pi` (245), `Module.length_of_free_of_finite` (271), `Module.length_eq_finrank` (292);
  - `RingTheory/LocalRing/Module.lean:68`: `IsLocalRing.map_mkQ_eq_top`;
  - `RingTheory/LocalRing/Length.lean`: `IsLocalRing.length_restrictScalars`;
  - `RingTheory/MvPolynomial/Ideal.lean`: `MvPolynomial.mem_ideal_span_monomial_image`;
  - `RingTheory/MvPolynomial/Basic.lean:201`: `MvPolynomial.basisMonomials`.
- Tau Ceti `f98bd9c`: `TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean:183`, `MonomialOrder.IsGroebnerBasis.basisQuotient`.

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 64 roadmaps, 229 edges, 0 problem(s)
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
sections: 19 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 19 lines as in the last three rounds.
- **Lines 137, 177 (two lines) and 203** cite F01's two planned additions. Round 9's probe showed they resolve once the units are in their suppliers.
- **The other 15 lines** cite Part I, RankTestsAndBlockApproximation. Part I is still a board design (`packages/RankTestsAndBlockApproximation/design/`), at line 513 of the merge order, so it is a permitted supplier. Its §§1.1–1.3 are at lines 36, 56 and 78 of its design README. The review set these aside as false positives.
- There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Not run.**
- *Lean.* This is a design and has no `Suggested.lean`, so no `#check @name` comparison was made and nothing was elaborated.
- *Sources.* Nothing was fetched, and no `needs-references.toml` was written: the finding needs no source.

**Ownership against open pull requests.** `roadmaps grep --fixed` was run over main and the 405 open heads for both cited ids. `roadmaps overlaps` reports no open change to this roadmap and no dropped id. The only open change to either supplier is #3027 (DeformationAndDerivedPatchingAlgebra), and its Layer 7 also ends with §7.10.

## For the maintainer

- **F01 needs a human decision. Another repair round cannot settle it.** In ten rounds the placement has alternated, and each was refused:

  | rounds | placement | next review |
  |---|---|---|
  | 2–4, 6–10 | planned additions (`gaps` entries, contracts, ids §7.11 and §2.5) | "deliver `additions/`" (reviews 2, 3, 4, 6, 7, 8 and 9) |
  | 5 | own sections of this roadmap | "both belong to the active owners on main" (review 5) |

  - The loop does not stop by itself:
    - a design repair cannot write `additions/`;
    - this brief forbids "not actionable" for a gap finding;
    - the board parks a roadmap only on re-raised "not actionable" findings, so a disputed finding never parks it.
  - The two prompts disagree:
    - the worker's design rule for the "add" mode (`prompts/sections/design-gaps.add.md`) tells a design to plan an addition as `gap:<slug>` with a `gaps` entry;
    - the review's supplier audit for the same mode (`prompts/sections/review-supplier-audit.add.md`) calls every `gap:<slug>` "no contract but a finding", whatever the stage.

  Either rule changed resolves it.
- **Suggested settlement.** Accept the design with its two planned additions, as LanglandsParametersAndPacketsDictionary's design was accepted with its planned ReductiveGroups §9D.10. The package stage then writes, from the plan's `detail` and at the same ids:
  - `additions/length-test-for-freeness.md`;
  - `additions/monomial-ideals-of-truncated-polynomial-rings.md`, with its theorem for ZeroDimensionalIdeals' `Suggested.lean`;
  - `additions.json`.

  Alternatively, allow a design fix to write `additions/`. Either way, the mathematics of both units has been checked by every review since round 2 and again here.
- **Not findings, unchanged.** The review's scope question about the finite-field extraction headline of §6.4 is for the maintainers.
- **Names other roadmaps cite.** None changed. No section, heading or id was renamed or renumbered.
