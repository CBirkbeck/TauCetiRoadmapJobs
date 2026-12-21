# Review of ContinuousRankLatticesAndFiltrationsPartIV (pull request #7652 at ab9806e)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings remain in this incremental re-review of an unchanged folder. The title and description agree with the addition and its mathematical targets; the previous description correction is repaired. There are no small corrections and one carried format note. The source licence remains for human review, and the description's import counts remain unverified.

## N01 — The three-line example should say that its lines are distinct

In the third Check of §4.1, `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/README.md`, line 317, “T(a, b) = 2 + 2 − 2 = 2” uses three distinct lines. With ℓ₃ = ℓ₁ ≠ ℓ₂ the stated inclusions still hold, but T = 0 + 2 − 2 = 0. Adding “three distinct lines” would make the intended example explicit.

## Previous findings

No previous P1 or P2 findings.

- C01 — repaired: the description now says “everything else named in the README is a consumer or a related roadmap, not a prerequisite”, covering Part II's role in README lines 499–500.
- N01 — not repaired: README line 317 still names ℓ₁, ℓ₂, ℓ₃ without explicitly saying they are distinct; retained above as a nonblocking format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.1, third Check | Lines ⟨(1,0)⟩, ⟨(0,1)⟩, ⟨(1,1)⟩ in 𝔽₂²; then ℓ₃ = ℓ₁ | Distinct: T = 2+2−2 = 2. Repeated: T = 0+2−2 = 0. Both satisfy the inclusions. | Intended example holds | N01 |
| §5.3(b), identification cited in the description | X = (−2,3); χ(∅), χ({1}), χ({2}), χ(α) = 5,7,11,13 | Integrated degree: 18−4 = 14. Lovász sum: (−2)(13−11)+3(11−5) = 14. | agree | none |

The remaining adversarial rows stand as in the previous review of `ab9806e`.

- Change verification: 0 changed folder lines since the previous review; against the merge base, 3 new files, 850 added lines, 23 Lean declarations; no changes outside the folder.
- PR text: title, summary block and prose checked against README §§1.1–5.3, its ownership and supplier contracts, and the Lean declarations; the text correctly identifies a new roadmap.
- Source and library work: 0 changed source locators, 0 changed library declarations and 0 changed supplier citations; the seeded sample and signature audit stand from the previous review. LSABC26's cached README supports the stated downstream motivation but contains no import graph.
- Automatic checks: all passed, including supplier gaps, metadata (`core = true`), section needs and the outside-folder check; none set aside.
- Targeted build and direct Lean elaboration both passed, each with exactly 10 `sorry` warnings and no other warnings.

Dependency and section check output:

```text
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); LatticeSystemsWithRealScalingAndPlaces (#7030 at 48696c9)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: retained from the previous review, which read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces and DimensionModulesAndDefinableSubspaces. The first owns convolution, distance and integrated degrees; Part II owns the cone and truncation limit; LatticeSystemsWithRealScalingAndPlaces owns the three-point inequality extended here. No ownership changed, and the current overlap report lists no conflicting change or dropped citation.

Source independence: changed passages only — 0 changed roadmap passages, 0 new source comparisons; no layer added, removed or reordered since the previous review. Its comparison stands: 12 passages with 2 sources, largest share LSABC26 (70 of 78 locators), independent wording and arrangement.

Research link: the README's comparison is Cornut (2018), where ℝ-filtrations of a finite-length modular lattice carry this distance, sum and degree extension for Harder–Narasimhan theory; the L² generality and the meet-of-joins formula are those of the Lean development LSABC26 (Sernau, after Alpöge et al., 2026). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: the headlines are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed), and 2.2, 3.2 and 5.3(b) are the roadmap's own statements. Field: lattice theory and integration. Cor18 read as arXiv 1703.08047v2. No cited author matches the pull request's.

## Not verifiable

- The description's count of 35 theorem files importing this calculus, 33 through Witt vanishing: LSABC26's cached README contains no import graph; the earlier review left these counts unverified too.
- Cor18's journal pagination: the previous review checked arXiv 1703.08047v2, whose numbering the roadmap cites; journal pagination was not independently checked this round.

## Source issues

- none

## For the human reviewers

- Licence: the statements are located in lsernau/abc-lean (src/Lib/ValuedLattice/RealFiltration), restated on other carriers with other names and binders; its NOTICE says Apache 2.0 and its README "Copyright 2026 Anthropic PBC".
