# FIX-PKG-FunctionFieldLeadingTermsPartIII~3

This round repairs the package after the review REV-PKG-FunctionFieldLeadingTermsPartIII~2. The
review has one finding, F01 (P2), one small correction, C01, and no format notes. Only `README.md` and
this report changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`,
`additions.json` and `additions/` are unchanged.

## F01 (P2) — applied differently

Old → new:
- Every line of needs that pointed at "the sections of … that the Dependencies of this layer list"
  now cites those sections itself. This covers 1.2, 2.4–2.8, 3.9, 3.10 and 3.12.
- FunctionFieldLeadingTerms is signed (for example 1.2: `FunctionFieldLeadingTerms §5.16`).
- FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVII and AbelianDualityAndLiftingPartII
  use the bare form, on the lines of needs and in the Layer 3 Dependencies.
- The Conventions bullet now describes this form.

Evidence that the finding is right. I made a scratch clone of the content repository and added the
READMEs of the four suppliers:
- FunctionFieldLeadingTerms at content PR #9842;
- FunctionFieldLeadingTermsPartII at board PR #48502, 7a2844c;
- CrystalsAndSyntomicWindowsPartVII as merged on the board;
- AbelianDualityAndLiftingPartII at board PR #48255, 01471a9.

In that clone, the content scripts (`gen_goals.Closure(…).stated_edges`) read **0** section edges from
the old README to these four roadmaps.

Why the bare form for three suppliers. FunctionFieldLeadingTerms now has an open content PR, so its
signed citations resolve. The other three are still board packages only: `roadmaps show` gives "no
roadmap … on main or in an open roadmap pull request" for each. Scratch copies gave these results:
- Signing them on the lines of needs: `sections: 12 finding(s)`. Eleven are `UNRESOLVED: … no roadmap
  has that name`, at 3.10 and 3.12. The twelfth is C01's id.
- The bare form on the lines of needs only: the same 12. The signed citations in the Layer 3
  Dependencies put those names in the unknown set.
- The bare form on the lines of needs and in the Dependencies: 0 for these names.

The brief makes every `UNRESOLVED:` line a blocking defect.

No edge is lost. In the clone, the signed copy and the final README give the same stated edges, with the
same ids:
- FunctionFieldLeadingTerms 22;
- FunctionFieldLeadingTermsPartII 4;
- CrystalsAndSyntomicWindowsPartVII 3;
- AbelianDualityAndLiftingPartII 4.

So each section that the review lists is now an edge: 1.2 → FunctionFieldLeadingTerms §5.16, and
3.10 → §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20.

Pattern repair. A line break between a roadmap's name and its id can drop the edge. Two such breaks are
fixed:
- 2.6: "PadicDifferentialEquationsAndRigidCohomology" / "Layer RD.6" (see C01);
- 2.7: "CrystalsAndSyntomicWindows" / "§1.1".

I scanned every other line of needs; none ends in a roadmap's name.

## C01 (small correction) — disputed

What is agreed: 2.6(a) is the case `n = 1` of PadicDifferentialEquationsAndRigidCohomology §RD.6.100,
and the route, the Layer 2 Dependencies and the contract cite §RD.6.100.

Why 2.6's line of needs keeps the layer form "Layer RD.6 (its section on Dwork's trace formula for
Laurent polynomials on windows)":
- The worker checks a package with `sections.check_overlay`, which reads the supplier as it is on main
  and does not apply the package's additions (`lanes/package.py`, `package_section_check`).
- A scratch copy citing `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` on that line gives
  `UNRESOLVED: …README.md:657: PadicDifferentialEquationsAndRigidCohomology §RD.6.100: not in the README`.
- The bare form `…Cohomology RD.6.100` gives the same line.
- Control: `§RD.6.99`, a unit on main, gives 0 findings. So the refusal comes only from the unit not
  being applied yet.

The old form split the name and "Layer RD.6" across a line break, so the content scripts read no edge
to that supplier at all. Now that it sits on one line, the edge is visible: it is read as all of Layer
RD.6, which is broader than the one section used. Replace it with `§RD.6.100` at the port, when the
worker applies the unit.

## Checks

- **Elaboration.** `lake env lean` on `Suggested.lean`, run from the content checkout: two warnings,
  both `declaration uses 'sorry'` (lines 59 and 90), and nothing else. The file is unchanged.
- **`#check @name`.** I put a `#check @` for each of `windowMatrix`, `dwork_trace_formula_window`,
  `Readout` and `readouts_at_every_prime` in one scratch file and elaborated it once. Every ring,
  finiteness, finite-generation, torsion, positivity and eventual-filter hypothesis is in the
  elaborated types, and the types agree with README 2.6(a), 3.9(b) and 3.9(e). Nothing changed.
- **Section check** (`gate --sections`) on the final README:
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 6edec2e); NeronModelsAndHeightsPartII (#9835 at ec8eeec); CrystalsAndSyntomicWindows (#9840 at 6a693d6); AbelianDualityOnTori (#9832 at 0baf534); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 2fbda04); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
  sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
  FunctionFieldLeadingTerms is now read at its head; the review's run did not read it.
- **Dependency check** (`gate --depcheck … --movable`), on the final README:
  `depcheck: 166 roadmaps, 1129 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line. An earlier
  run this round gave 165 and 1120, the review's figures. The counts changed between the two runs, which
  is consistent with a roadmap PR added to the index; this README's edit cannot change roadmap-level
  edges.
- **README scans** (the worker's `gates`): process residue, private paths, LaTeX, PR numbers, long
  fences and TeX residue gave none. `readme_identifiers_missing` gave none.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FunctionFieldLeadingTerms §5.16 | yes, PR #9842 at 6edec2e | yes | tame frames, the twist, the probe and passing the test |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 3.10 | yes | yes | Newton's recurrence (1.1(b)); inversion cost (3.10(a)) |
| 2.5 | FunctionFieldLeadingTerms §3.10 | yes | yes | inversion cost |
| 2.6 | FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | ghost components; `gh_d det(1 − X·A) = −tr(A^d)` |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 | main; §RD.6.100 is this package's unit | yes, through §RD.6.100 | C01 |
| 2.7 | CrystalsAndSyntomicWindows §1.1 | yes, PR #9840 at 6a693d6 | yes | clauses (a)–(l) present at that head |
| 2.7 | FunctionFieldLeadingTerms §3.10 | yes | yes | the length of a square, (b) |
| 2.8 | FunctionFieldLeadingTerms §1.3 | yes | yes | growth bound, (c) |
| 3.9 | FunctionFieldLeadingTerms §3.10 | yes | yes | (a), kernel length |
| 3.10 | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20 | yes | yes | fractions, leads, the two classes, IsL, families over windows, inversion cost, the test, the class of the test |
| 3.10 | FunctionFieldLeadingTermsPartII 3.9 and 4.13 (bare) | yes, board PR #48502 at 7a2844c | yes | (b) of each is the class; 4.13(a) is `Good` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII 1.1 and 3.7 (bare) | yes, merged board package | yes | 1.1(h) the deep condition; 3.7(e) the package |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 and 3.5 (bare) | yes, board PR #48255 at 01471a9 | yes | 1.2(e) existence (UV); 3.5(e) (H2), models |
| 3.12 | FunctionFieldLeadingTerms §§1.3, 2.7, 2.25, 4.23 and 5.20 | yes | yes | 2.7(e) class of cells; 4.23(d); 5.20(c) |
| 3.12 | FunctionFieldLeadingTermsPartII 3.12 and 4.21 (bare) | yes | yes | (b) of each |
| 3.12 | CrystalsAndSyntomicWindowsPartVII 3.7 (bare) | yes | yes | (e) |
| 3.12 | AbelianDualityAndLiftingPartII 1.2 and 3.9 (bare) | yes | yes | 1.2(e); models over henselian pairs |

The other citations on these lines are unchanged in substance, and the section check read them at the
heads listed above.

## Adversarial pass on the changed text

The statements are unchanged; only their lines of needs and one convention changed. Each row checks
that what a statement and its route use is now cited section by section.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 line of needs | route of 1.2 against the line | the route uses the test of FunctionFieldLeadingTerms §5.16 (twist at `(ℓ^(m²), 1 + ℓ^m, i)`); clone edges 1.2 → §5.16: 1 (old 0) | complete | §5.16 cited |
| 2.4–2.8 lines of needs | FunctionFieldLeadingTerms citations in each route against its line | 2.4: §§1.1, 3.10; 2.5: §3.10; 2.6: §§1.1, 1.2; 2.7: §3.10(b); 2.8: §1.3(c) (its §1.1(c) only in a Check); clone edges 7 (old 0) | complete | cited |
| 2.6 ghost input | `A = (a)` 1 × 1 | `X·L′/L` for `L = (1 − aX, 1)` is `−Σ a^d X^d`, so `gh_d = −a^d = −tr(A^d)`, as §1.2 states | consistent | none |
| 3.9 line of needs | route against the line | uses §3.10(a) for `len ker M = v_ℓ D`; edge 1 (old 0) | complete | cited |
| 3.10 line of needs | the citations of the four suppliers in its statement, route and Layer 3 Dependencies | FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16, 5.20 (8 edges); FunctionFieldLeadingTermsPartII 3.9, 4.13; CrystalsAndSyntomicWindowsPartVII 1.1, 3.7; AbelianDualityAndLiftingPartII 1.2, 3.5 (6 edges) | 14 edges (old 0); signed = bare | cited |
| 3.12 line of needs | its route's citations | FunctionFieldLeadingTerms §§1.3, 2.7, 2.25, 4.23, 5.20 (5); FunctionFieldLeadingTermsPartII 3.12, 4.21; CrystalsAndSyntomicWindowsPartVII 3.7; AbelianDualityAndLiftingPartII 1.2, 3.9 (5) | 10 edges (old 0) | cited |
| Totals | clone, four suppliers added | old: 19 (all internal); signed copy: 19 internal + 33 family = 52; final: 19 + 33, plus 99 to Layer RD.6 (151) | no family edge lost | C01 noted |
| Conventions, citation form | the new bullet against the lines | the three names are bare on every line of needs and in the Layer 3 Dependencies; all others carry `§` | true of the text | rewritten |
| Bogus-id control | `§RD.6.99` in place of the layer form | 0 findings; `§RD.6.100`: 1 UNRESOLVED | refusal due to the unapplied unit | none |

## Notes for the maintainer

- At the port, once the worker has applied the unit, 2.6's line of needs should cite
  `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` in place of the layer form. Until then the
  content scripts read that line as all of Layer RD.6 (99 edges).
- When FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVII and
  AbelianDualityAndLiftingPartII are on main or in roadmap pull requests:
  - put the sign back on their ids, on the lines of needs of 3.10 and 3.12 and in the Layer 3
    Dependencies;
  - drop the second sentence of the Conventions bullet "Citations on the lines of needs".
- No id of this roadmap changed. No name another roadmap cites changed. Ownership was not re-examined:
  no statement changed.

## Beyond the filed text

- The Conventions bullet "Citations on the lines of needs" now states the bare form for three suppliers.

## Filed text

| Filed section (board issue #45412) | In the roadmap | Row |
| --- | --- | --- |
| §2 Scores | 1.2 | same; only its line of needs now cites FunctionFieldLeadingTerms §5.16 |
| §4–§8 | 2.4–2.8 | same; only their lines of needs now cite the FunctionFieldLeadingTerms sections |
| §9 Single levels and readout | 3.9 | same; line of needs only |
| §10 Torus input | 3.10, 3.12 | corrected: F01, F02 of the previous repair (carried as corrected); this round changes only the lines of needs |
