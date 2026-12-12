# Review of HeightsRationalPointsAndObstructions (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `61d121e`. All seven changed lines spell out supplier names and section ranges (`AA` becomes AdelicAlgebraicGroups, `§§0.8–9` becomes `§§0.8–0.9`); they are word for word the text of `main`, which the branch merged, and every section they cite exists and states what is used. No finding. One format note is carried, not blocking; nothing is left for a human to decide.

## N01 — The code-font names of the sections this pull request adds are proposed names that `Suggested.lean` does not declare

Examples: `projectiveCycleHeight_eq_chowSphericalHeight` (5.9b.1), `fekete_superadditive_error` (5.17d.1), `symmetricPower_maxSlope_bounds` (5.17f.2). A reader cannot tell a proposal from a declaration; a proposed name would be written in prose, or declared.

## Previous findings

- N01 — not repaired: the proposed names of 5.9b.1–5.17f.2 remain in code font without a declaration (N01 above).

The previous review had no finding and no small correction.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies | SchemeAndStackFoundations §§0.8–0.9 | yes | yes | 0.8 flatness over Dedekind bases and spreading out; 0.9 limits and Noetherian approximation; the range is now written in full |
| 3.3b | AdelicAlgebraicGroups §4.1 | yes | yes | local `H¹` vanishing, Hasse kernel and injectivity by twisting, real-class realization, for semisimple simply connected groups over number fields |
| 3.3b | ReductiveGroupsPartII §§RG2.1.5, RG2.3.7 | yes | yes | z-extensions; Lang's theorem and lifting (cited unchanged on the changed line) |
| 3.8f | AdelicAlgebraicGroups §4.1 | yes | yes | nonarchimedean `H¹(E,G)=1` for simply connected `G`; realization and the Hasse statement |
| 3.8f | ReductiveGroupsPartII §RG2.1.5 | yes | yes | z-extensions and root data (cited unchanged on the changed line) |
| 3.8f | GroupSchemesOverABase §6.2 | yes | yes | "Picard groups over a field": for connected split reductive `G`, `0 → X*(G) → X*(T) → Pic(G/B⁻) → Pic(G) → 0` and `Pic(G) ≅ P/X*(T_der)`; 3.8f uses it over `k̄`, where `G` is split (cited unchanged on the changed line) |
| 3.18b | AdelicAlgebraicGroups §2.4, Layer 3 | yes | yes | §2.4 gauge forms and Tamagawa normalization; Layer 3 reduction, finite volume, Siegel coordinates |
| 3.18b | AdelicAlgebraicGroups §§4.1, 4.5 | yes | yes | §4.1 as above; §4.5 volumes of level quotients and abelianization |
| 3.18b | ArithmeticStatisticsPartII §1.12 | yes | yes | "Symmetric pencils and Jacobian torsors": oriented ideal triples, integral pencil orbits, locally soluble pencil orbits and integral soluble pencils, for `n = 2g+2 ≥ 4`, `f₀Δ ≠ 0` (cited unchanged on the changed line) |
| 3.18b | ArithmeticStatisticsPartIII §2.17 | yes | yes | "Pencil finite congruence count" for even `n ≥ 4`, `G = SL_n/μ₂` (cited unchanged on the changed line) |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 3.18b `tamagawa_SLquotient_two` | even `n`; odd `n` | Ono: characters of `π₁ = μ₂` give `ℤ/2`, invariants of order 2, square-class kernel 0, so `τ = 2/1`; odd `n`: `μ₂ ⊄ μ_n`, excluded | holds |
| 3.18b local masses | `a_∞ = 2^(−g)`, `a₂ = 2^g`, `a_p = 1` | product `2^(−g)·2^g = 1` | holds |
| 3.3b `connectedShaOutside_finite` | `H = G_m`; simply connected `H`, totally imaginary `k` | Hilbert 90 gives kernel 0; §4.1's bijection onto an empty product of real `H¹` gives `H¹ = 1` | agrees with the Checks |
| 3.8f `adjointSha_trivial`, the `D₄` case | `S₃` acting on `𝔽₂²` | `(𝔽₂²)^{C₃} = 0`, `H¹(C₃, 𝔽₂²) = 0` (orders coprime), so `H¹(S₃, 𝔽₂²) = 0` by inflation–restriction | holds |

The rows for the untouched statements stand as in the previous review, of `61d121e`.

- Origin of the change: the seven changed lines (Layer 0 Dependencies, 3.3b twice, 3.8f twice, 3.18b twice) are identical to the README on `main`; the pull request's own change to the folder against `main` is the same 249 added and 7 removed lines the previous review read. `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved at this head: 8 (the table above); AdelicAlgebraicGroups was read at this head, where the pull request also changes it, and §§2.4, 4.1, 4.5 and Layer 3 keep their ids and subjects.
- Seeded sample: none of the fifteen targets lies in the changed passages; no locator of a source is added or changed, and the README flags none as unverified.
- Record: no heading, layer, item or Lean declaration is removed or retitled by the change.
- Dependency check: `depcheck: 36 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `declaration uses sorry` warnings and no error.
- Automatic checks: the worker's run passed every check.
- Pull request text: the sentences about this roadmap (slopes of Hermitian vector bundles, heights, Bergman kernels and their asymptotics, the change of metric in arithmetic intersection numbers) agree with the head; the change since `61d121e` is `main`'s and needs no sentence. Two other open pull requests (the tree-wide citation-id revisions #4628 and #4629) differ from this head on one line, the `*Needs:*` of 3.3b (`RG2 §§RG2.1.5, RG2.3.7` here, `ReductiveGroupsPartII §§RG2.1.5, RG2.3.7` there); the line here is `main`'s, so the difference is theirs with `main`, not this pull request's.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights and SingularHermitianMetricsAndL2Methods; nothing shared. The changed lines move no ownership: the Hasse principle, real realization, gauge measures and reduction theory stay with AdelicAlgebraicGroups and are cited.

Source independence: changed passages only: 7 passages compared, none adds or changes wording taken from a source (they change supplier names and one section range); the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: §§5.9b.1–5.17f.2 state the slope-method and Bergman-kernel theorems of Zhang 1995, Bost 2001, Gaudron 2008, Chen 2010, Gaudron–Rémond 2013, Berman 2004 and Hsiao–Marinescu 2014, which the README's finiteness route (Zhang's successive minima, Bogomolov, Vojta–Rémond) uses. Rests on the README's sections and the sources read.

## Not verifiable

- Borel–Serre, Kneser, Borovoi 1989, Igusa and Ono, the sources named on the changed lines: not opened in this review; the change does not touch their locators.

## Source issues

- none

## For the human reviewers

- none
