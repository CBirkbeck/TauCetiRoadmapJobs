# FIX-DESIGN-RankTestsAndBlockApproximationPartII~4

This repairs the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~3`, a review of `c55d440`. It has one finding, F01 (P2), which re-raises the earlier F01. It also has one small correction, C01, and no format notes. Its "For the human reviewers" items are not findings, and nothing was changed for them: the scope of the finite-field extension, the licence, and the staging question.

Only `packages/RankTestsAndBlockApproximationPartII/design/README.md` changed. `design/plan.json` and `sources.toml` are unchanged.

## F01 (P2) — disputed

No edit was made. The mathematics of the finding is not in dispute: the review itself checks both unit texts and finds them correct. Two of its requests are disputed:
- writing `additions.json`, `additions/<slug>.md` and the ZeroDimensionalIdeals declaration at the design stage;
- replacing the plan's `gap:` prerequisites by supplied sections.

As the review itself says, this is a staging question for a maintainer. It is not a defect of the roadmap. Citation wording does not settle it, and none was changed.

### Evidence

- **This repair cannot write those files.** The files a design repair may edit are `design/README.md`, `design/plan.json` and `sources.toml`, and "nothing else". The worker refuses any other path at submission as not a deliverable of the job. The brief places the addition files at the package stage:
  - "In a package on the board, as the unit alone: `additions/<slug>.md` … `additions.json` one record per addition."
  - "Every `gaps` entry of the *accepted* plan has a record under its slug."

  The ZeroDimensionalIdeals declaration must also elaborate, and a design repair is given no elaboration command.
- **The design is in the form that the planning rule for designs prescribes.** The rule says a statement that another roadmap should state is planned "with `gap:<slug>` and a `gaps` entry with that `slug`, `needs`, `supplier` and `section`. This is planning, not a contract: the package leaves no gap, and writes each entry as a supplier addition". In the README, "list each planned addition under its supplier in 'Exact supplier contracts' as a section the package adds". The design does exactly this:
  - two `gaps` entries, each naming the supplier, the layer and the id (§7.11, §2.5);
  - the README's two `### From TauCetiRoadmap.…` contracts, each a "Section this roadmap adds";
  - no `gap:` token and no "must provide" anywhere in the README.
- **Replacing the prerequisites would misstate the plan.** `roadmap:ZeroDimensionalIdeals §2.5` would record as supplied a section that main does not have. The two `gaps` entries are where the package's instructions take the additions from: this round's brief lists "the statements the design planned for suppliers" from exactly these two entries.
- **The units are ready, and they still apply.** Content main is still `a47988c`, the same commit as in the previous round.
  - Each entry's `detail` begins with its unit, character for character the text that was checked.
  - DeformationAndDerivedPatchingAlgebra Layer 7 ends at §7.10, and the next free id is `7.11`. ZeroDimensionalIdeals Layer 2 ends at §2.4, and the next free id is `2.5`.
  - The worker's own insertion and supplier checks report no problem for either unit.
  - Scratch tree at `a47988c`: both units applied, and Part I's board README written in. There, the content repository's `check_sections.py --roadmap RankTestsAndBlockApproximationPartII` gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
  - Negative control: restore main's ZeroDimensionalIdeals README, and exactly the three `ZeroDimensionalIdeals §2.5` lines (README 137, 177, 203) come back.
- **No second adder.** The only open change to DeformationAndDerivedPatchingAlgebra is #3027, and its Layer 7 also ends at §7.10, with Layer 8 next. ZeroDimensionalIdeals has no open change. No board package's `additions.json` names either supplier, and no open head or main cites `ZeroDimensionalIdeals §2.5`.
- **The repairs the rules allow instead are closed.**
  - The rules allow stating both results here in sections of their own. The first review's F03 ruled this out: both are general, and they belong to these two active roadmaps on main. The exception covers only completed suppliers and suppliers still in a pull request.
  - Dropping them is ruled out too. The triage made both statements targets of this roadmap: the filed brief's X2(g), the length test, and X2(h), monomial ideals of A_e.
  - Marking the finding not actionable is not allowed for a finding about a supplier gap.

  What is left is the decision the review names: let the package write the two units as the plan records them, or tell the design stage how to stage them.

## Small corrections

C01 is applied.
- §5.5: the label `**Checks.**` above the identity and small-subset items is now `**Boundary cases.**`. One sentence was added: every candidate family of operators passes them, so they do not test the comparison.
- **Same pattern.** In §6.5, the item "The identity morphism" passes for every extractor: φ = id gives (1/N)-nearness of E(A) with itself. It now stands after the Checks as a `**Boundary case.**` paragraph, with the same sentence. The real Check of §6.5, that I must be nonempty in (c), stays.
- No other Check in the README is passed by every candidate. "One summand" in §5.7 is the transport of frames along isomorphisms of codes, a statement in its own right. The zero-code and rank-0 items test that the definitions admit rank 0.
- plan.json already gives all three as tests of kind `degenerate`, so it is unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.5 boundary case, identity | A = D, F = G, u_σ = p = id, W_s = M_A, at the smallest setup (r = 1); also the wrong candidate op′(λ) = op(λ) + id | hypothesis: u(x^a t^b ev(sec_s v)) = x^a t^b ev(sec_s v) on both sides; conclusion op(λ)v = op(λ)v on a space of dimension 3364² = 11316496; with op′ in place of op on both sides, op′(λ)v = op′(λ)v also holds | true for every candidate, so it is a boundary case and not a test | relabelled |
| 5.5 boundary case, small subsets | W_H = W_V = {0}, p(0) = 0, v = 0 | op^F(λ)0 = 0 ∈ W_V; p(op^F(λ)0) = p(0) = 0 and op^G(λ)(p 0) = op^G(λ)0 = 0 | 0 = 0 for every linear candidate | relabelled |
| 6.5 boundary case, identity | φ = id_A, A good of rank 1, any extractor E | (a) gives E(A) (1/N)-near E(A), N = 1 or 2. Directly: S = V, f = id, dim V ≤ dim V + 0, so it is 0-near, hence δ-near for every δ ≥ 0 (RankTestsAndBlockApproximation §1.2: "δ-near implies ε-near for ε ≥ δ") | true for every E; tests nothing | moved after the Checks as a boundary case |
| 6.5 Check kept: nonempty I in (c) | I = ∅ | A^∅ is the zero code; E(A^∅) has dimension 0 and is approximable with every error (Part I §1.3, the empty product); E(A) of dimension rP² = 11316496 need not be | the hypothesis is needed; it discriminates | none |
| §7.11 unit (unchanged, rechecked) | A = k[ε]/(ε²): M = k, A × k, A²; n = 0 | length against n·length(A): 1 < 2, 3 < 4, 4 = 4; 0 = 0 | equality exactly for bases | none |
| §2.5 unit (unchanged, rechecked) | A_(2,2), 𝔞 = (x, y), (x); the ideal (x − y) | #N = 1 and Ann = K·xy; N = {(0,0),(0,1)} and Ann = span{x, xy} = (x); Ann(x − y) = span{x + y, xy}, dimension 2, with monomial span K·xy of dimension 1 | true; the monomial hypothesis is needed | none |

## Supplier citations of the changed sections

The changed sections are §§5.5 and 6.5, where only labels changed. The rows for §§2.1, 2.3 and 2.4 are the citations F01 concerns. The Part I rows were checked against `packages/RankTestsAndBlockApproximation/design/README.md`, where §1.1 is at line 36, §1.2 at line 56 and §1.3 at line 78.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.5 | RankTestsAndBlockApproximation §1.1 | yes (board design, earlier in the merge order) | yes: tuples and maps of tuples | intertwining maps of memories |
| 6.5 | RankTestsAndBlockApproximation §1.2 | yes | yes: symmetry, and "δ-near implies ε-near for ε ≥ δ" (line 62) | used in (c) and in the boundary case |
| 6.5 | RankTestsAndBlockApproximation §1.3 | yes | yes: the near rule, products, descent from nonempty copies, the empty product | (b), (c) and the Check on I |
| 2.1 | ZeroDimensionalIdeals §2.5 | planned addition; its unit applies at the end of Layer 2 on main `a47988c` | yes: A_e, its box basis and locality for every e_i ≥ 1 | e = (m, B), with m, B ≥ 1 wherever locality is used |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | planned addition; its unit applies at the end of Layer 7 on main `a47988c` | yes: the local form, with lengths equal to dimensions for residue degree one | the case of A_(m,B), of length mB |
| 2.3 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: the box basis, for freeness of J | mB > 0 gives e_i ≥ 1 |
| 2.4 | ZeroDimensionalIdeals §2.5 | as for 2.1 | yes: 𝔞F for F free, its opposite-monomial test, and dim F/𝔞F = ρ·#N(𝔞) | I_κ and I′_n are generated by monomials |

## Checks

The dependency check (`gate --candidate`), after the edits:

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 188 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

The section check (`gate --sections`), after the edits. It gives the same 19 lines as in the previous round:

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
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:631: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:665: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:691: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:726: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:748: RankTestsAndBlockApproximation §1.3: no roadmap has that name
sections: 19 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **15 lines: Part I.** Part I is a board design, earlier in the merge order, and is neither on main nor in a pull request. The review set these lines aside as false positives.
- **4 lines: the planned additions.** These are F01's subject. In the scratch tree described under F01, with the units applied and Part I written in, the content repository's own script gives 0 errors. Its negative control brings back the three §2.5 lines.

Other local checks, run with the worker's modules:
- plan validation: no problem. Summary: 6 layers, 28 targets, 64 tests, 2 gaps, both for suppliers.
- the residue, LaTeX, pull-request-number, private-path, layer-id and target-id scans of the README: no hit.
- the citation-sign check: no problem.
- the file check of the three editable files: no problem.
- the manifest text check: no problem.

`roadmaps resolve` lists one lead, README line 26, `RankTestsAndBlockApproximation §§1.1`. This is the same Part I case. `roadmaps overlaps` lists nothing for this roadmap.

Not run:
- **Lean.** This is a design: there is no `Suggested.lean`, so no `#check @name` comparison was possible, and none was run.
- **Sources.** No source was fetched, and `sources.toml` is unchanged. No `needs-references.toml` was written.
- **Ownership.** No new construction was stated, so no new ownership search was needed. The overlap lists of the two suppliers were read for F01.

## For the maintainer

- **F01 needs a decision, not another round.** This is the second review that asks a design repair to write the package's addition files, and the second dispute. "Not actionable" is not allowed for a finding about a gap, so the board will not park the roadmap by itself. Each further round would repeat this answer. The choice is one of these:
  - accept the design with the two planned additions, which the package writes from the `gaps` entries;
  - say how a design is to stage them instead.
- **The package's section check will stop on the same lines.** That check writes the package README into a copy of main, with the suppliers of open pull requests, but without the package's own additions. So the four citations `DeformationAndDerivedPatchingAlgebra §7.11` and `ZeroDimensionalIdeals §2.5` will come out UNRESOLVED there too, and that check requires the README to cite them by id. Other packages with id-carrying additions have hit the same contradiction.
- **The ZeroDimensionalIdeals unit carries a declaration.** Following that roadmap's one-headline-per-section practice, the unit has a declaration in its `Suggested.lean`. Its plan entry says what that declaration states; the package writes and elaborates it.
- **Nothing changed for other roadmaps.** No name or id that another roadmap cites was changed.
