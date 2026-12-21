# FIX-DESIGN-RankTestsAndBlockApproximationPartII~8

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~7`, a review of `8c6357f`. The review has:
- three findings, F01, F02 and F03, all P2;
- no small corrections;
- no format notes.

Its "For the human reviewers" items are not findings, and nothing was changed for them. They are the scope of the finite-field extraction headline, and the staging question behind F01.

Files changed:
- `packages/RankTestsAndBlockApproximationPartII/design/README.md`: the overview, Downstream consumers, and Scope and ownership.
- `design/plan.json`: the two `consumers` entries.

`sources.toml` is unchanged.

## F01 (P2) — disputed

No edit. The finding's evidence is accurate, and its mathematics is not in dispute. The review checks both units and finds them correct, and I recomputed them below. What I dispute is the repair. The review asks for `additions.json` and `additions/<slug>.md`, and for the plan's `gap:` prerequisites to be replaced by delivered references. A design repair cannot do that, and the design is already in the form a design takes.

The evidence is the evidence of the round 7 report, rechecked at the current content main (`0cd4930`):

- **This brief writes the planned additions in this form.** It lists both as "the statements the design planned for suppliers":
  - `gap:length-test-for-freeness`: DeformationAndDerivedPatchingAlgebra Layer 7, §7.11;
  - `gap:monomial-ideals-of-truncated-polynomial-rings`: ZeroDimensionalIdeals Layer 2, §2.5.

  The design has exactly this:
  - the `gap:` prerequisites and two `gaps` records in `plan.json`, each giving the full unit in its `detail`;
  - both units stated in full under `## Exact supplier contracts`;
  - no `gap:` token and no "must provide" in the README.
- **The files the repair asks for are outside this job.** A design repair may edit `design/README.md`, `design/plan.json` and `sources.toml`, "nothing else". `additions.json` and `additions/` are written at the package stage, from the `gaps` records.
- **Accepted designs have this form.** LanglandsParametersAndPacketsDictionary's design was accepted (`REV-DESIGN-LanglandsParametersAndPacketsDictionary~2`, "Verdict: accepted") with four `gap:` prerequisites in its plan. Its README cites "ReductiveGroups §9D.10" on *Needs:* lines 224 and 249. Its package then wrote `additions/inner-twists-over-any-field.md`; that folder now holds `additions/` and `additions.json`.
- **The other repairs are closed.**
  - Stating both results in sections of this roadmap was tried in round 5. The next review refused it: both statements are general, and both owners are on main.
  - "Not actionable" is no answer to a gap finding.
- **The units still apply as planned.**
  - `git diff ef656da 0cd4930` is empty on both supplier folders.
  - DeformationAndDerivedPatchingAlgebra's Layer 7 ends with §7.10 (line 1566), and Layer 8 follows at line 1597. Its "7.11" mentions (lines 1285 and 2041) cite Boxer–Calegari–Gee–Pilloni.
  - ZeroDimensionalIdeals' Layer 2 ends with §2.4 (line 285), and Layer 3 follows at line 321. Its "2.5" mentions are Sturmfels's Proposition 2.5 and display (2.5).
  - Among the board's plans, no other `gaps` record names DeformationAndDerivedPatchingAlgebra Layer 7 or ZeroDimensionalIdeals. The other records for DeformationAndDerivedPatchingAlgebra name §§1.10, 3.2, 4.6, 5.4–5.6, 5.8, 6.5, 6.7–6.8, 8.6 and R03.3. No `additions.json` on the board names either supplier.

The review itself asks a maintainer to settle this staging question before another repair repeats it. Round 7 also marked this finding disputed, not "not actionable", so the board's rule for re-raised "not actionable" findings does not route it to a human automatically. See the last section of this report.

## F02 (P2) — applied

Confirmed: no roadmap named TwistedBundlesAndHermitianPencils exists.
- `roadmaps grep --fixed` gives "no match on main or in any open roadmap pull request".
- There is no folder of that name on main or among the board's packages, and the merge order does not list it.

RankGapsOnThickCrossesPartII is in the same position, and was treated the same way.

Changes, old → new:
- **Scope, *Jets*.** "They belong to TwistedBundlesAndHermitianPencils, whose part on codes of sheaves plans them" → the material is outside this roadmap, and no roadmap of the repository states it. It is planned under that name, in a part on codes of sheaves that is to build the codes from the sheaves at marked points and derive the compression of jets from 4.1, 4.3, 4.4, 6.4 and 6.5.
- **Downstream consumers.** Both entries are now planned names that no roadmap carries, with the same construction and sections.
- **`plan.json` `consumers`.** The same wording.

The names are kept. No *Needs:* line or dependency changes.

## F03 (P2) — applied

Confirmed. A code good of rank 0 has `dim S ≤ 0` (§3.2, size (q, 0)), so a code H with zero corners and `S_H = k` is not good. Then G × H has the corners of G and one more section than G, so it is not good either. The chosen-frame/zero extractor of 6.4 then gives:
- `dim E(G × H) = 0`;
- `dim (E(G) × E(H)) = P²`.

Tuples of different dimension are not near, so the overview overstated (product).

Overview, line 12: "E of a finite product is" → "E of a finite product of good codes is".

Pattern search: the other statements of (product) and their uses already require good factors:
- §3.5 (product);
- the §6.4 route;
- §6.5(b) "with every A_i good" and §6.5(c) "Let A be good";
- the plan's 3.5 statement.

Only the overview lacked the hypothesis.

## Adversarial pass

Setup used for the numbers: d = 2, c = 0, h = 1, L = 14, N = 1.
- The bound gives b ≥ (2·0·1 + 2)(1 + 2·1·14)·1 = 58, and b = 58.
- Then P = 3364 and D = P² = 11316496.
- G is a code good of rank 1.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Overview (product), as now stated | I empty | Π over ∅ of E = zero tuple, dim 0. E(zero code): the zero code is good of rank 0, so dim 0 by (dim). 0 = 0, so 0-near | holds | none |
| Overview (product), as now stated | I = {1, 2}, A_1 = G, A_2 = zero code | factors good of ranks 1, 0. dim E(G) × E(0) = D + 0 = 11316496. G × 0 is good of rank 1 + 0 (4.3), so dim E(G × 0) = 1·D = 11316496 | dimensions agree; nearness by 6.4's route (5.7(b), 5.6, 6.1) | none |
| Overview (product), as now stated | I = {1, 2}, A_1 = A_2 = G | dim E(G)² = 2D = 22632992. G × G is good of rank 2, so dim E(G × G) = 2D = 22632992 | agree | none |
| Overview (product), old wording | A_1 = G, A_2 = H with zero corners and S_H = k | H: size (q, 0) needs dim S_H ≤ 0, but it is 1, so H is not good. G × H: corners of rank 1, dim S = dim S_G + 1, over the bound when S_G attains it, so not good. Chosen-frame/zero E: dim E(G × H) = 0 against dim E(G) × E(H) = D + 0 = 11316496 | not near; the old wording was false | "of good codes" added |
| Downstream: compression uses 6.4 over an algebraically closed field of characteristic p | k = 𝔽̄_p, d = 2 and any d | 𝔽̄_p contains 𝔽_(p^n) for every n, so #k is infinite and #k ≥ 2d for every d. For d = 2: 2d = 4 | hypothesis of 6.4 met | none |
| Scope, Jets: sections named | 4.1, 4.3, 4.4, 6.4, 6.5 | each exists as a heading of this README; the old consumer entry named the same five | consistent | none |
| Ownership claims of F02 | TwistedBundlesAndHermitianPencils, RankGapsOnThickCrossesPartII; control: BabaiInvariantGroups, DivisorClassesOnSurfacesOverFiniteFields | first two: main 0 folders, open roadmap pull requests 0 matches, board packages 0, merge order 0 lines. BabaiInvariantGroups: open pull request #7623 (new). DivisorClassesOnSurfacesOverFiniteFields: a board package with design reviews | only the first two were unreadable owners | both qualified as planned names |
| F01 units, §7.11 bound and equality | A = ℤ/9: M = ℤ/3 (n = 1), ℤ/9 ⊕ ℤ/3 (n = 2), (ℤ/9)² (n = 2) | lengths 1, 3, 4 against n·2 = 2, 4, 4. Presentation kernels have lengths 1, 1, 0 | equality exactly for the basis | none |
| F01 units, §2.5 annihilator and test | e = (3, 2), 𝔞 = (x², t) | N = {(0,0), (1,0)}. Reflected monomials X^(e−1−a): x²t and xt, so Ann = span{x²t, xt}, dimension 2. f = Σ f_ab x^a t^b: x²t·f = f_00·x²t and xt·f = f_00·xt + f_10·x²t, both 0 iff f_00 = f_10 = 0 iff f ∈ span{t, x², xt, x²t} = 𝔞, of dimension 4 = 6 − 2 | both directions hold | none |

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 226 edges, 0 problem(s)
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
sections: 19 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 19 lines as before this round. This round's edits add none.
- **Lines 137, 177 (two) and 203** are the two planned additions of F01. They resolve once the units are in their suppliers. The round 7 report shows this on a scratch clone with both units applied: 0 findings there, and exactly these 4 lines when they are removed.
- **The other 15 lines** cite Part I, RankTestsAndBlockApproximation, a board design earlier in the merge order. The review also set them aside as false positives.
- No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Not run.**
- *Lean.* This is a design: there is no `Suggested.lean`, so no `#check @name` comparison was made.
- *Sources.* Nothing was fetched, and no `needs-references.toml` was written.

**Ownership against open pull requests.** Checked with `roadmaps grep` and `roadmaps list` for the two consumer names, and on the board's plans for adders to both suppliers. No owner of the jet material and no second adder of §7.11 or §2.5 was found.

## For the maintainer

- **F01 needs a human decision.** Reviews 2–4, 6 and 7 asked for delivered addition files. The design kept the two statements as planned additions in every round but one. In round 5 it stated them in sections of its own, and review 5 refused that because both belong to owners on main. A design repair cannot write `additions/`. Suggested settlement: accept the design with its two planned additions. The package stage then writes:
  - `additions/length-test-for-freeness.md`;
  - `additions/monomial-ideals-of-truncated-polynomial-rings.md`, with its theorem for ZeroDimensionalIdeals' `Suggested.lean`;
  - `additions.json`.

  It writes them from the plan's `detail`, at the same ids, §7.11 and §2.5.
- **Names other roadmaps cite.** None changed. No section, heading or id was renamed or renumbered. The consumer names TwistedBundlesAndHermitianPencils and RankGapsOnThickCrossesPartII are kept, now marked as planned names.
