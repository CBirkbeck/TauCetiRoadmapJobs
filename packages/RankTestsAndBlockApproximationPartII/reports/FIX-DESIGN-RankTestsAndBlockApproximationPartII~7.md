# FIX-DESIGN-RankTestsAndBlockApproximationPartII~7

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~6`, a review of `d6772fd`. The review has:
- one finding, F01 (P2);
- no small corrections;
- no format notes.

Its "For the human reviewers" items are not findings, and nothing was changed for them. They are the scope of the finite-field extraction headline and the OAI26lib licence.

No file changed this round. `packages/RankTestsAndBlockApproximationPartII/design/README.md`, `design/plan.json` and `sources.toml` are as they were at `d6772fd`.

## F01 (P2) — disputed

No edit. The finding's mathematics is not in dispute: the review checks both units and finds them correct. What is disputed is the repair it asks for: `additions.json` and `additions/<slug>.md` at the design stage, with the plan's `gap:` prerequisites replaced by "delivered" sections. The design is already in the form the planning rule prescribes for a design.

### Evidence

**1. The design-stage rule asks for exactly what the design has.** The planning rule for designs says that a statement another roadmap of the repository should state is planned "with `gap:<slug>` and a `gaps` entry with that `slug`, `needs`, `supplier` and `section`". It adds: "This is planning, not a contract: the package leaves no gap, and writes each entry as a supplier addition". In the README, each planned addition is listed "under its supplier in 'Exact supplier contracts' as a section the package adds". The design has:
- two `gaps` entries, each naming a supplier on main, its layer and the new id:
  - `length-test-for-freeness`: DeformationAndDerivedPatchingAlgebra, Layer 7, §7.11;
  - `monomial-ideals-of-truncated-polynomial-rings`: ZeroDimensionalIdeals, Layer 2, §2.5.

  Each entry's `detail` ends with its unit, word for word as the package writes it into the supplier;
- the prerequisites `gap:<slug>` on 2.1, 2.3 and 2.4;
- the two subsections `### From TauCetiRoadmap.…` of the supplier contracts, each a "Section this roadmap adds", with the full statement, route and Checks;
- no `gap:` token and no "must provide" anywhere in the README.

This round's brief also lists the two entries as "the statements the design planned for suppliers". The package-stage rule turns them into additions: "Its `gaps` entries are the statements the design found missing from suppliers, and this package realises every one of them … written as the unit alone under `additions/<slug>.md`".

**2. A design repair cannot write the files the finding asks for.** The files this repair may edit are `design/README.md`, `design/plan.json` and `sources.toml`, and "nothing else". `additions.json` and `additions/` are editable only in a package-stage repair.

**3. Designs in this same form have been accepted.**
- LanglandsParametersAndPacketsDictionary, at `REV-DESIGN-LanglandsParametersAndPacketsDictionary~2` (accepted):
  - its plan has `gap:inner-twists-over-any-field` on 1.1, 1.2 and 1.7, for ReductiveGroups §9D.10, a roadmap on main;
  - its design README cites "ReductiveGroups §9D.10" on its *Needs:* lines (lines 224, 249 and 399 of `packages/LanglandsParametersAndPacketsDictionary/design/README.md`);
  - its package then wrote `additions/inner-twists-over-any-field.md`.
- ExplicitConsequencesOfAbc, at `REV-DESIGN-ExplicitConsequencesOfAbc~2` (accepted): `gap:covolume-area-integral` on 7.1, for EllipticCurvePeriodsAndModularParametrizations Layer 1.

So "postponing the units to a later package stage" is the pipeline itself: the design plans the addition, and the package writes it.

**4. The other repairs the rules allow are closed.** "Not actionable" is never an answer to a gap finding. Stating the two results here, in sections of their own, was tried at `2623937`. `REV-DESIGN-RankTestsAndBlockApproximationPartII~5`, F01, refused it, rightly: both statements are general, and both owners are active roadmaps on main, neither completed nor in a pull request. Dropping them would remove the triage's targets X2(g) and X2(h).

**5. The units apply as planned, and their citations then resolve.**
- *Unchanged since they were checked.* Content main is now `ef656da`. Neither supplier's `README.md` or `Suggested.lean` has changed since `a47988c`, where the worker's own addition check accepted both units at these ids (`git diff a47988c ef656da` on the four files is empty).
- *The ids are still free.*
  - `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` Layer 7 ends with §7.10 (line 1566), with Examples at line 1589. Its two mentions of "7.11" (lines 1285 and 2041) cite Boxer–Calegari–Gee–Pilloni, so they are no reason to skip the id.
  - `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` Layer 2 ends with §2.4 (line 285). Its mentions of 2.5 are Sturmfels's "Proposition 2.5" and "display (2.5)".
- *No second adder.*
  - The only open change to DeformationAndDerivedPatchingAlgebra is #3027. At its head, Layer 7 still ends with §7.10, and Layer 8 follows.
  - ZeroDimensionalIdeals has no open change (`roadmaps overlaps`).
  - Six other board designs plan additions to DeformationAndDerivedPatchingAlgebra. Their `section` fields name its §§1.10, 3.2, 4.6, 5.4–5.6, 5.8, 6.5, 6.7–6.8, 8.6 and R03.3. None names Layer 7.
  - No board design plans an addition to ZeroDimensionalIdeals.
- *The citations resolve once the units are in place.* I made a scratch shared clone of content `ef656da` and inserted both units, taken from the plan's `detail`, at the ends of their layers. I also wrote in Part I's board README and this README.
  - Section check there: `sections: 0 finding(s)`.
  - Negative control: with main's two supplier READMEs restored, exactly the four lines 137, 177 (two) and 203 come back (`sections: 4 finding(s)`).

The review's computations agree with the units, and I recomputed them on fresh instances below. Nothing in them needs a change. What is left is a staging question: whether a design may carry planned additions. The design rule and the accepted precedents answer it "yes".

## Adversarial pass

No statement was added or changed. These rows recheck, on fresh instances, the two planned units the dispute rests on.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11 bound and equality, mixed characteristic | A = ℤ/4 (length 2): M = ℤ/2 (n = 1), ℤ/4 × ℤ/2 (n = 2), (ℤ/4)² (n = 2) | lengths 1, 3, 4 against n·2 = 2, 4, 4; presentation kernels 2ℤ/4 (length 1), 0 × 2ℤ/4 (length 1), 0 | equality exactly for the basis | none |
| §7.11 local form | A_(2,2) (length 4): M = A/(x), A ⊕ k, A² | ρ = 1, 2, 2; lengths 2, 5, 8 against ρ·4 = 4, 8, 8 | free exactly when equal | none |
| §7.11 algebra form, as 2.3(a) uses it | J = A_(2,3), r = 1 | length over A = dim_k = 6 = 1·2·3; J/𝔪J has dim 1; the bound 6 ≤ 1·6 holds with equality, so J is free | agrees with 2.3(a) | none |
| §2.5 annihilator and test, one ideal | e = (2, 3), 𝔞 = (x, t²) | N = {(0,0), (0,1)}; Ann = span{xt², xt}, dimension 2 = #N; xt²·f = f₀₀·xt² and xt·f = f₀₀·xt + f₀₁·xt², both 0 iff f₀₀ = f₀₁ = 0 iff f ∈ span{t², x, xt, xt²} = 𝔞 (dimension 4 = 6 − 2) | both directions hold | none |
| §2.5 every monomial ideal of four boxes | e = (2,3), (3,2), (1,4), (2,2,2): 10, 10, 5 and 20 ideals | for each: annihilator exponents = {e − 1 − a : a ∈ N}, and {c : x^(e−1−a)·x^c = 0 for all a ∈ N} = the ideal's exponents; all 45 equalities hold | holds in every characteristic, since multiplication by a monomial sends distinct box monomials to distinct box monomials or 0 | none |
| §2.5 free modules | F = A_(2,3)², 𝔞 = (x, t²) | dim F/𝔞F = 2·#N = 4; 𝔞F = 𝔞², of dimension 2·4 = 8 = 12 − 4 | as stated | none |

## Supplier citations of the cited additions

These citations are unchanged. They are listed because F01 concerns them. "Found" means the unit applies at that id on content main `ef656da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ZeroDimensionalIdeals §2.5 | planned addition; applies at the end of Layer 2 (after §2.4, line 285) | yes: A_e, its box basis, and locality for every e_i ≥ 1 | e = (m, B); m, B ≥ 1 wherever locality is used |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | planned addition; applies at the end of Layer 7 (after §7.10, line 1566) | yes: the local form, and lengths equal dimensions at residue degree 1 | the ring A_(m,B), of length mB |
| 2.3 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: the box basis, used for the freeness of J | mB > 0 gives both exponents ≥ 1 |
| 2.4 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: 𝔞F for F free, its opposite-monomial test, and dim F/𝔞F = ρ·#N(𝔞) | I_κ and I′_n are generated by monomials |

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 221 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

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
sections: 19 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Lines 137, 177 (two) and 203** are the two planned additions. They resolve once the units are in the suppliers. Evidence 5 above gives the scratch clone (0 findings) and its negative control (exactly these 4 lines).
- **The other 15 lines** cite Part I, RankTestsAndBlockApproximation. Part I is a board design, earlier in the merge order, and neither on main nor in an open pull request. The review set these lines aside too. In the scratch clone with Part I's README present, they resolve.
- No CYCLE, HELD, NO-NEEDS or UNSECTIONED line appears.

**Not run.**
- *Lean.* This is a design, so there is no `Suggested.lean`, and no `#check @name` comparison was run.
- *Sources.* Nothing was fetched, `sources.toml` is unchanged, and no `needs-references.toml` was written.

**Ownership against open pull requests.** The search covered main, the board's packages, and the open heads (`roadmaps grep`, `roadmaps overlaps`). It found no other owner of either statement, and no other adder of §7.11 or §2.5.

## For the maintainer

- **A staging conflict for a human to settle.** The rounds have alternated between two placements of these two statements:

  | round | placement | answer from the next review |
  |---|---|---|
  | 2–4 | planned additions | reviews 2–4: "deliver the files" (review 2 also asked for citation by id, applied in round 3) |
  | 5 | own sections | review 5: "they belong to the active owners on main" |
  | 6 | planned additions again | review 6: "deliver the files" |

  - A design repair cannot write `additions/`, and the planning rule for designs prescribes exactly the present form.
  - LanglandsParametersAndPacketsDictionary and ExplicitConsequencesOfAbc were accepted at the design stage in this form.
  - Review 4 itself said that maintainers must settle this staging question before another repair round.
  - Suggested settlement: accept the design with its two planned additions. The package stage then writes `additions/length-test-for-freeness.md`, `additions/monomial-ideals-of-truncated-polynomial-rings.md` and `additions.json` from the plan's `detail`. The ZeroDimensionalIdeals unit also needs one theorem in that roadmap's `Suggested.lean`; the `detail` says so.
- **The package stage's section check.** That check writes the package README over content main and the open-PR supplier heads, and applies no supplier addition. So it will report the same four lines until the units are on main. This is a property of the tooling, not of this roadmap.
- **Names other roadmaps cite.** Nothing changed.
