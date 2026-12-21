# Review of TrainTracks (pull request #6809 at 38688af)
**Verdict:** accepted

**Summary.** Accepted: the attribution in §7.3 now distinguishes the results stated in bestvina11 from the growth-rate equality and conjugation invariance proved within the roadmap. The previous correction is repaired, with no new finding, small correction or format note. The three existing matters for human review remain below.

## Previous findings

- C01 — repaired: `TauCetiRoadmap/TrainTracks/README.md`, lines 864–870, limits the attribution to the first two items and one direction of the last, and explicitly excludes the growth-rate equality and conjugation invariance from that attribution.

## Verified sound

For the computations below, `τ = (1 + √5)/2` and `f(a)=ab, f(b)=a`, with transition matrix `[[1,1],[1,0]]` and edge lengths proportional to `(τ,1)`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.3: legal-loop stretching, cited from Corollary 7 and its proof | Loop `a`; iterates `a, ab, aba`; `k=0,1,2` | Weighted lengths: `τ, τ+1, 2τ+1`; predicted: `τ, τ², τ³`; both give `1.618034, 2.618034, 4.236068`. | Equal | Attribution only |
| §7.3: least displacement, cited from Remark 8 | Same marked rose with Perron–Frobenius lengths, then equal lengths | Displacements `log τ=0.481212` and `log 2=0.693147`; the latter is attained on loop `a`. | `log τ ≤ log 2` | Attribution only |
| §7.3: generator growth and conjugation invariance, explicitly not attributed to bestvina11 | Fibonacci substitution; conjugate by swapping `a,b` | `N(1,2,3)=(2,3,5)`, `N(k)=F_(k+2)`; root limit `τ`. Swapped matrix `[[0,1],[1,1]]` also has polynomial `t²−t−1`, root `τ`. | Same growth and eigenvalue | Attribution only |
| §7.3: finite order; §3.1 supplies the fixed-point implication | Rank-one identity and inversion, both fixing the metric circle | Transition matrix `[1]`, `λ=1`, displacement `0`; orders `1,2`; cyclic length of `a^m` remains `abs(m)`. | Both sides true | Attribution only |

The rows for untouched statements stand as in the previous review, of `93632ca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | FreeGroupsAndLimitGroups §1.1 | yes, on main | yes | Conjugacy iff cyclic reductions are rotations, with decidable equality; rotations preserve the cyclic length used here. |

Overlap check: read SphereSystemsInThreeManifolds (open), GraphsOfSpaces, FreeGroupsAndLimitGroups and AutomorphismsOfFreeGroups (main); the diff adds no object. FreeGroupsAndLimitGroups owns cyclic conjugacy and graph foundations; AutomorphismsOfFreeGroups owns Nielsen theory. TrainTracks claims markings, forest-collapse isomorphisms and the edge bound, also claimed by SphereSystemsInThreeManifolds §7.1; the unchanged ownership question remains for humans. GraphsOfSpaces owns geometric graph realizations, excluded here.

- Source locators checked: 3, bestvina11 Corollary 7 and proof (printed p. 8), Remark 8 (pp. 8–9), §3.1 (p. 6), in arXiv:1001.0325v2. The changed attribution agrees with these passages; the finite-order converse is not attributed to §3.1.
- Pinned library declarations opened: the 5 flagged `Matrix.IsIrreducible` theorems, in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`, lines 170, 179, 211, 236 and 271; all are library declarations.
- Cross-roadmap citations resolved: 1 in the affected section. Its 4 elaborated headline signatures retain finiteness, nonemptiness, irreducibility, the train track hypothesis and, where needed, the representative relation and decidable equality; no Lean statement changed.
- Dependency output: `depcheck: 63 roadmaps, 224 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section output: `sections: 0 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- The automatic checks were rerun: only the 5 library-name false positives remained; the supplier-gap check passed. The targeted build succeeded; direct Lean elaboration succeeded with 36 `sorry` warnings and no other diagnostics.
- The 12 changed lines introduce no section, target, source or layer reordering; no seeded target changes. No change outside the folder, and the worktree remains unchanged.
- Pull-request title and description checked against this head: no contradiction or omitted material change; the citation clarification does not change their account of the roadmap.

Source independence: changed passages only; 3 source-attribution passages compared with 1 source, bestvina11, with no copied expression or reused source material found. No layer changed, so arrangement was not compared again. The previous locator count stands: lyman22, clayMargalit17 and bestvinaHandel92 tie at 7 of 26; the latter two remain unread.

Research link: §7.2 is the train track theorem of Bestvina and Handel (1992), reproved by Bestvina (2011) through the Lipschitz metric and extended to graphs of groups by Lyman (2022); relative train tracks and the dynamics of `Out(F_n)` build on it. Rests on lyman22 §2 and bestvina11 as read, and on the README.

Scope: mainstream mathematics — Bestvina–Handel, Ann. of Math. 135 (1992) (its DOI resolves to the journal's record; text not read); Lyman, read as arXiv:2102.02848v3, Groups Geom. Dyn. 16 (2022) as the README gives it; Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17, Office Hour 6: no legal copy found, as in the previous reviews; no changed passage rests on it.
- bestvinaHandel92: behind a paywall, as in the previous reviews; no changed passage rests on it.
- bestvina11 as printed in Fund. Math. 214: not read; the numbering was checked in arXiv:1001.0325v2, which is the version the README cites.

Automatic checks set aside as false positives: the five names `Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.exists_vecMul_eq_smul`, `Matrix.IsIrreducible.eq_of_mulVec_eq_smul_of_nonneg`, `Matrix.IsIrreducible.exists_pos_eq_smul_of_mulVec_eq_smul` and `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec` were treated as this roadmap's own declarations; all five exist at the pin in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 and bestvinaHandel92, two of the three sources with the largest share of locators, could not be read; the wording and arrangement of Layers 1–3 were not compared with Office Hour 6.
- Scope: the proof route of §7.2 (subdivide, then fold whole edges) and its auxiliary statements, the exchange of §6.2, the small folds of §6.5 and the bound of §7.1, cite no source; the description says the route is the roadmap's own.
- Ownership: this README claims the marking, the collapse item and the `3n − 3` bound; the open pull request #7149 (SphereSystemsInThreeManifolds, scope section) still says marked graphs "are owned by 7.1 here".
