# FIX-PKG-FunctionFieldLeadingTermsPartIII~4

This round answers the review REV-PKG-FunctionFieldLeadingTermsPartIII~3. That review has one finding,
F01 (P2), and one small correction, C01. It has no format notes. Its section for the human reviewers
(the reuse of OAI26lib's Readout predicate and its licence) lists no finding, so nothing changed for it.

Only `README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`,
`additions.json` and `additions/` are unchanged.

## F01 (P2) — applied differently

**What changed.** Two suppliers are now signed: CrystalsAndSyntomicWindowsPartVII (since this round)
and FunctionFieldLeadingTermsPartII. AbelianDualityAndLiftingPartII stays bare. The places:
- the 3.10 Needs line now reads `FunctionFieldLeadingTermsPartII §§3.9 and 4.13;
  CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7`;
- the 3.12 Needs line now reads `FunctionFieldLeadingTermsPartII §§3.12 and 4.21;
  CrystalsAndSyntomicWindowsPartVII §3.7`;
- the Layer 3 Dependencies paragraph has the same signed forms;
- the Conventions bullet "Citations on the lines of needs" now gives the bare form for
  AbelianDualityAndLiftingPartII alone.

**The finding is right for Part VII.** CrystalsAndSyntomicWindowsPartVII is in content PR #9849, at
55cb24f. Its sections at that head:
- §1.1(h) defines the deep condition `deep_b(j)`;
- §3.7(e) gives one `C` such that `Tail(c, deep_b(j), n, j)` holds for every `n > 0` and every
  `j ≥ C·n`, with no class argument.

These are what 3.10 and 3.12 use. The section check on the old README did not list Part VII among the
suppliers it read. With the signed form it reads Part VII at #9849 and gives 0 findings.

**FunctionFieldLeadingTermsPartII also has a content PR now.** It is #9869 at ccd0601, opened at
19:15 UTC. That is after the index this brief was given (18:55), and the host index has since been
refreshed. I fetched its README at that head and read the cited sections:
- §3.9(a), (b): the package and the class of the arithmetic package;
- §4.13(a), (b): `Good`, with `#Q = volume(N, {0, ∞})·p^((2j−1)d)`, and the depth package with its
  killing bound at depth `C·m²`;
- §§3.12(b) and 4.21(b): both classes hold.

They state what 3.10 and 3.12 use. Its `d` is the dimension that this README calls `g`. So I signed it
as well. The section check now reads it at #9869.

**Why AbelianDualityAndLiftingPartII stays bare.** It is still only a board package: board PR #48255 is
open, unchanged at 01471a9. `roadmaps show AbelianDualityAndLiftingPartII` gives "no roadmap … on main or
in an open roadmap pull request". `gh pr list` on the content repository finds no PR for it.

Signing it is refused by the check:
- Trial B signed all three roadmaps and gave `sections: 8 finding(s)`, all `UNRESOLVED … no roadmap has
  that name`.
- Four of the 8 are AbelianDualityAndLiftingPartII: lines 1034 and 1035 (3.10) and 1099 and 1100 (3.12)
  of the README before this round's rewrap.
- The other four were FunctionFieldLeadingTermsPartII, from before the index showed #9869.

The brief makes an `UNRESOLVED:` line blocking. No form of that name can be read from a board package.

The bare form keeps the exact ids and the edges. The worker's `depgraph.supplier_edges` gives 14
suppliers both before and after. AbelianDualityAndLiftingPartII has 4 edge lines in each, and so do
FunctionFieldLeadingTermsPartII and Part VII.

Sign AbelianDualityAndLiftingPartII as soon as it has a content PR (see the notes below).

**Pattern repair.** A line break between a roadmap's name and its ids can lose the citation. I scanned
every Needs line and every Dependencies paragraph for such a break:
- no break falls between a name and its first id;
- two id lists broke across lines, both on the old 3.10 Needs line (`§§1.1 and` / `3.3` and
  `§§1.1,` / `1.3, …`).

I rewrapped the 3.10 and 3.12 Needs paragraphs and the Layer 3 Dependencies paragraph so that every
roadmap name stays on one line with its ids. Only whitespace changed (checked by comparing the
normalised text), and no line now starts with a list marker.

No other Needs line or Dependencies paragraph cites FunctionFieldLeadingTermsPartII, Part VII or
AbelianDualityAndLiftingPartII. Their other mentions (Summary, Conventions, Scope, contracts, 3.10
prose) already carried `§`.

## C01 (small correction) — not actionable in this package: §RD.6.100 enters the supplier's README only when the worker applies the unit at the port

**What is agreed.** 2.6(a) is the case `n = 1` of PadicDifferentialEquationsAndRigidCohomology §RD.6.100,
the unit `additions/dwork-trace-laurent-windows.md`. The route of 2.6, the Layer 2 Dependencies, Scope and
the contract under `### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology` all cite
§RD.6.100.

**Why the Needs line cannot carry the id yet.** The worker checks a package with
`lanes/package.py: package_section_check`. That calls `sections.check_overlay` over the content checkout
and the open-PR suppliers, and applies no addition. I tested three forms on scratch copies:
- Trial C, with `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` on 2.6's Needs line, gave
  `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/README.md:657:
  PadicDifferentialEquationsAndRigidCohomology §RD.6.100: not in the README` (1 finding, blocking).
- Trial E, with the bare form `PadicDifferentialEquationsAndRigidCohomology RD.6.100 (…)`, gave the
  same line.
- Trial D put the bare id inside the layer citation, as `Layer RD.6 (its section RD.6.100, …)`. It gave
  0 findings, but only by adding an unsigned id, the form F01 objects to. I did not adopt it.

So the line keeps `PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (its section on Dwork's trace
formula for Laurent polynomials on windows)`. The replacement becomes possible once the unit is on
main, at the port.

## Checks

**Elaboration.** I ran `lake env lean` on `Suggested.lean` from the content checkout. It gave two
warnings, both `declaration uses 'sorry'`, at 59:8 and 90:8, and nothing else. The file is unchanged
this round.

**`#check @name`.** I made one scratch copy of `Suggested.lean` with `#check @` for `windowMatrix`,
`dwork_trace_formula_window`, `Readout` and `readouts_at_every_prime`, and elaborated it once. The
elaborated types keep every hypothesis:
- `[CommRing S]`, `[CommRing R]`, `[Fintype I]`, `[DecidableEq I]` and `[Fintype ι]`;
- `1 < q`, `c < M`, `0 < d`, the support bound and the power-sum hypothesis;
- `[AddGroup.FG X]`, `[AddGroup.FG Y]` and `IsAddTorsion S`;
- the finite `ℓ₀`-primary part and `0 < a`, `0 < d`, `0 < ν`;
- the eventual-filter readout.

They agree with README 2.6(a), 3.9(b) and 3.9(e). Nothing changed.

**Section check**, `gate --sections` on the final README:
```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 2bc5d87); NeronModelsAndHeightsPartII (#9835 at ec8eeec); CrystalsAndSyntomicWindows (#9840 at aac8f86); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 513efd4); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 55cb24f); FunctionFieldLeadingTermsPartII (#9869 at ccd0601); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
sections: 0 finding(s) against 61a05cf8bfcf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```
CrystalsAndSyntomicWindowsPartVII and FunctionFieldLeadingTermsPartII are now read at their heads. The
review's run read neither.

**Dependency check**, `gate --depcheck … --movable`:
```
depcheck: 167 roadmaps, 1145 edges, 0 problem(s)
```
There is no UPWARD, CYCLE or `moved:` line. The review's run had 165 and 1126: the index has gained
roadmap PRs since.

**Worker scans**, on the final README:
- `depgraph.sign_problems`: `[]`, both against the old README and as new;
- `scan_latex`, `scan_tex_residue`, `scan_pr_numbers`, `scan_process_residue`, `scan_private_paths`,
  `scan_long_fences`: 0 each;
- `readme_identifiers_missing`: `[]`.

**Edges.** `depgraph.supplier_edges` gives 14 suppliers before and after, with none lost. Edge lines
per supplier, before → after:

| supplier | before | after |
|---|---|---|
| FunctionFieldLeadingTermsPartII | 4 | 4 |
| AbelianDualityAndLiftingPartII | 4 | 4 |
| CrystalsAndSyntomicWindowsPartVII | 4 | 4 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.10 | CrystalsAndSyntomicWindowsPartVII §1.1 | yes, PR #9849 at 55cb24f | yes | (h): `deep_b(j)`, the Selmer condition built from the disks at slack `slack_v` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes, PR #9849 | yes | (e): one `C` with `Tail(c, deep_b(j), n, j)` for all `n > 0`, `j ≥ C·n`; no class argument |
| 3.10 | FunctionFieldLeadingTermsPartII §3.9 | yes, PR #9869 at ccd0601 | yes | (a) package; (b) the class of the arithmetic package, with `X = A_η(K)`, `Y = D_η(K)` |
| 3.10 | FunctionFieldLeadingTermsPartII §4.13 | yes, PR #9869 | yes | (a) `Good`, `#Q = volume·p^((2j−1)d)`; (b) eventual goodness and killing by `ℓ^⌊√m⌋` at depth `C·m²` |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 (bare) | yes, board PR #48255 at 01471a9 | yes | §1.2 universal vector extensions; (e) existence |
| 3.10 | AbelianDualityAndLiftingPartII 3.5 (bare) | yes, board PR #48255 | yes | §3.5(e) models |
| 3.12 | CrystalsAndSyntomicWindowsPartVII §3.7 | yes, PR #9849 | yes | (e), closed term, no class argument |
| 3.12 | FunctionFieldLeadingTermsPartII §3.12 | yes, PR #9869 | yes | (b): the class of the arithmetic package holds |
| 3.12 | FunctionFieldLeadingTermsPartII §4.21 | yes, PR #9869 | yes | (b): the depth package holds, with no hypothesis |
| 3.12 | AbelianDualityAndLiftingPartII 1.2 (bare) | yes, board PR #48255 | yes | (e) existence (UV) |
| 3.12 | AbelianDualityAndLiftingPartII 3.9 (bare) | yes, board PR #48255 | yes | models over henselian pairs `(R, pR)`, giving (Mod) |

The other citations on these lines are unchanged. The section check read them at the heads listed
above.

## Adversarial pass on the changed text

No statement, hypothesis or Check changed. Only the Needs lines of 3.10 and 3.12, the Layer 3
Dependencies paragraph and one Conventions bullet changed. Each row checks that the changed citation
reaches the section that states what is used.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.10 Needs, Part VII | old bare vs signed, section check | reading list: Part VII absent (old) vs `#9849 at 55cb24f` (new); findings 0 vs 0 | edge visible to scheduling | signed |
| 3.10 / 3.12 Needs, FFLT II | signed form, against the index at 18:55 and after its refresh | 4 UNRESOLVED (lines 1032, 1033, 1098, 1098) before #9869 entered the index; 0 after, read at `#9869 at ccd0601` | resolves | signed |
| 3.10 / 3.12 Needs, ADL II | signed form (trial B) | 4 UNRESOLVED (old lines 1034, 1035, 1099, 1100), `no roadmap has that name`; bare: 0 | refused by the check | kept bare |
| Use of FFLT II §4.13(a) in 3.10 | the constant curve `y² = x³ − x` over `𝔽_3`, `g = d = 1`, `j = 1` | `#Q = (16/3)·3^(2·1−1) = 16`; FFLT II 4.13's Check gives `16·3^(2j−2) = 16` | the supplier's normalisation agrees with 3.10's | none |
| Use of Part VII §3.7(e) in 3.10 | quantifier order | Part VII: `∃ C, ∀ n > 0, ∀ j ≥ C·n`; 3.10 takes `T` from it and the depth `j ≥ T·k` at level `k > 0` | same order | none |
| Rewrap | the normalised text of the three paragraphs before and after | equal (whitespace only); no line starts with `N. `, `+ `, `- ` or `* ` | no change of reading | rewrapped |
| Edges | `supplier_edges` before / after | 14 / 14 suppliers; FFLT II 4 / 4, ADL II 4 / 4, Part VII 4 / 4 | nothing lost | none |
| Conventions bullet | the bullet against the lines | only AbelianDualityAndLiftingPartII is bare on the Needs lines and in Dependencies; every other citation there carries `§` (sign_problems `[]`) | true of the text | narrowed |
| C01 forms | `§RD.6.100`, bare `RD.6.100`, layer + bare id | 1 UNRESOLVED / 1 UNRESOLVED / 0 (but unsigned) | layer form kept | none |

## Notes for the maintainer

- When AbelianDualityAndLiftingPartII has a content PR, sign its ids on the Needs lines of 3.10 and 3.12
  and in the Layer 3 Dependencies. Then drop the second sentence of the Conventions bullet "Citations on
  the lines of needs". The sed form is `s/AbelianDualityAndLiftingPartII \([0-9]\)/AbelianDualityAndLiftingPartII §\1/`.
- At the port, once the worker has applied the unit, 2.6's Needs line should cite
  `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` in place of the layer form.
- FunctionFieldLeadingTermsPartII is now cited signed and is read from content PR #9869. That PR opened
  after the index this brief was given. The worker's gate refreshes an index older than 600 seconds, so
  its check reads #9869 too. A run on an index older than 19:15 UTC would report 4 UNRESOLVED for it.
- No id of this roadmap changed, and no name another roadmap cites changed. Ownership was not
  re-examined, because no statement changed.

## Beyond the filed text

- None new. The Conventions bullet on citation form now names one supplier instead of three.

## Filed text

| Filed section (board issue #45412) | In the roadmap | Row |
| --- | --- | --- |
| §10 Torus input | 3.10, 3.12 | corrected: F01, F02 of FIX-PKG~2 (carried as corrected). This round changes only their Needs lines and the Layer 3 Dependencies (citation signs and wrapping) |
