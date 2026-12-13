# Review of AutomorphicSpectralTheory (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `382c87f`. Accepted, with no finding: the change is a merge of `main` that brings in `main`'s generated `STATUS.md` and `PROGRESS.md` for this roadmap; `README.md` and `Suggested.lean` are unchanged, so no statement, needs line or locator moved, and the pull request's own change to the folder (§§4.5a and 6.4a) is as it was. One small correction (the two special-function definitions of `Suggested.lean` now have counterparts in the pinned Tau Ceti) and four format notes, three of them carried over, none blocking; nothing is left for a human to decide.

## C01 — The two special-function definitions of `Suggested.lean` restate definitions the pinned Tau Ceti has

`SpecialFunctions.legendre_q` and `SpecialFunctions.point_pair_invariant` (lines 61 and 66 of `Suggested.lean`) are, at the pinned Tau Ceti, `Complex.legendreQ` (in `TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.lean`, with `legendre_q s t = legendreQ (s − 1) t`: the exponents are `−s` and `−((s−1)+1)`) and `TauCeti.UpperHalfPlane.pointPairInvariant` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.lean`, where `pointPairInvariant_eq_legendreQ` gives the form with `1+|z−z′|²/(2yy′)` that the roadmap's definition uses). An implementer of `green_kernel_continuation` would otherwise have to prove the two pairs equal before using the library's asymptotics and eigen-equation. The smallest repair: let `automorphic_green` use the library's `pointPairInvariant` (importing the two modules), and name the declarations in §§0.35 and 0.37 on an `*In Tau Ceti:*` line, the statements of those sections staying as they are. The text is `main`'s and is not part of this pull request's change to the folder; it may equally be done in a separate revision.

## N01 — In §4.5a (line 2237) "there is `k`" would read better as "there is `k≥0`"

The "In particular" bound `S(1+R²+λ_τ²)^k` is derived for a nonnegative exponent; for the trivial group the sum is finite for `k=−1` too, and the dimension bound then reads `1≤(1+R²)^{−1}`, which fails.

## N02 — In the source lines of §7.0b and §7.3, "Theorem E, pp.19–20" of [BH16] would be "p.20"

In the arXiv text of [BH16] the global results and Theorem E begin on the page numbered 20. The line is `main`'s text.

## N03 — In the needs line of §7.0a, restriction of scalars is in AdelicAlgebraicGroups §1.4, not in the sections cited

The line cites "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients"; adding §1.4 would make it exact. The line is untouched by this pull request.

## N04 — The Lean paragraph near the end of the README (line 3780) names commits that are not the pins

It says the statements are expressed against Mathlib `1b1ccf4…` and Tau Ceti `2fd255d…`; the manifest pins Mathlib `9a422c5…` and Tau Ceti `f98bd9c…`. Dropping the two hashes ("against the pinned Mathlib and Tau Ceti") keeps the sentence true at every pin. The line is `main`'s text.

## Previous findings

The previous review (of `382c87f`) had no finding and no small correction. Its three format notes:

- N01 ("there is `k`") — not repaired: "Then there is `k` with `Σ_{τ∈K̂_∞}Σ_π m(π)d(π,τ)(1+λ_π²+λ_τ²)^{−k}<∞`" (line 2237). Written again as N01.
- N02 ([BH16] Theorem E, pp.19–20) — not repaired: "Theorem E, pp.19–20" stands at lines 3586 and 3726. Written again as N02.
- N03 (restriction of scalars in §7.0a) — not repaired: "AdelicAlgebraicGroups §§0.1–0.3 and 2.1–2.3 for restriction of scalars, measures and quotients" (line 3553). Written again as N03.

## Verified sound

The diff changes no statement; the rows are for the statements the changed status text cites and that C01 touches.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.35 `legendre_q` against the library's `Complex.legendreQ` (C01) | `s=1`, `t=5/4` | Heine integral `∫₀^∞ du/(t+√(t²−1)cosh u)` numerically `1.0986122887`; `Q₀(5/4)=½log(9)=log 3=1.0986122887`; exponents `−s` and `−((s−1)+1)` equal | same function, shifted index | C01 |
| §0.37 `point_pair_invariant` argument against `cosh dist` (C01) | `z=i`, `z′=1+2i` | `1+|z−z′|²/(2yy′)=1+2/4=1.5`; `cosh d(z,z′)=1.5` | agree (Mathlib `UpperHalfPlane.cosh_dist`) | C01 |
| §0.38 constant term of `Q_{s−1}` as `t↘1`, cited by the changed status text | `s=1` | README: `−(Γ′/Γ(s)−Γ′/Γ(1))=0`; library form with `ν=s−1`: `−(ψ(1)−ψ(1))=0`; exact `Q₀(t)=½log((t+1)/(t−1))` | consistent; the library's range `Re ν>−1` contains the README's "`s` near 1" | none |
| §4.5a "In particular" (N01) | `k≥0`; trivial `G`, `k=−1` | `k≥0`: count `≤S(1+R²+λ_τ²)^k`; `k=−1`: `1≤(1+R²)^{−1}` fails | holds for `k≥0` | N01 |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `382c87f`.

No section's needs line changed, so the table of supplier citations has no new row; the three suppliers of §§4.5a and 6.4a that the description names were opened again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.5a | AnalyticNumberTheoryPartI §0.23 | yes (finite-order Hadamard factorization) | yes | unchanged since `382c87f` |
| §§4.5a, 6.4a | PseudodifferentialOperators §6.1 | yes (ellipticity and parametrices) | yes | unchanged since `382c87f` |
| §6.4a | RepresentationTheory/SmoothBanachRepresentations §6.1 | yes (prescribed-support factorization) | yes | unchanged since `382c87f` |

- Change read: `STATUS.md` (41 lines) and `PROGRESS.md` (9 lines), both generated, both identical to `main`'s at this head; `README.md`, `Suggested.lean` and the manifest are byte-identical to `382c87f`. Against `main` the folder's diff is still `README.md` only, 43 insertions and 3 deletions, two headings added (§4.5a, §6.4a), none removed; 8 layers before and after.
- Source locators checked against the text: none new; no section of the seeded sample is changed or cited by a changed line.
- Library declarations opened at the pin: `Complex.legendreQ` (`TauCeti/Analysis/SpecialFunctions/Legendre/SecondKind.lean`), `TauCeti.UpperHalfPlane.pointPairInvariant` and `pointPairInvariant_eq_legendreQ` (`TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/PointPair.lean`).
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 42, 84) and nothing else.
- Other changes of the pull request: the three-dot diff against `main` has no file outside `TauCetiRoadmap/`; the files listed as changed since `382c87f` outside the folder are `main`'s, brought in by the merge.
- Other open pull requests: #4628, #4629 and #4856 conflict in this README, #5417 merges cleanly, as before; the description's "Shared folders" line names #4628, #4856 and #5417 for this folder. No id cited here is dropped by one, and this pull request drops none.
- Pull request text: read in full at this head. Its sentence on this folder ("AutomorphicSpectralTheory gains §4.5a … and §6.4a …, with PseudodifferentialOperators §6.1 and RepresentationTheory/SmoothBanachRepresentations §6.1 as new suppliers; §4.5a also cites AnalyticNumberTheoryPartI §0.23") agrees with the head.

Overlap check: read AutomorphicSpectralTheoryPartII (main and open), AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison (main and this head); the change adds no object. Shared object as in the previous review: the polynomial count of the discrete spectrum, owner AutomorphicSpectralTheory (on main, earlier); Part II should cite it.

Source independence: changed passages only; the 50 changed lines are generated status and progress text with no source locator, compared with 0 sources; largest share Yu22, 63 of 310 bracketed locators; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: §§4.5a and 6.4a are Müller's bound on the discrete spectrum and the trace-class theorem (Müller 1989, 1998; Ji 1998), which Finis, Lapid and Müller (2011, §5.1) use for the absolute convergence of the spectral side of Arthur's trace formula, built in Layer 6. Rests on the README and [FLM11] Remark 3 and §5.1.

## Not verifiable

- [AC89] (Arthur–Clozel), Chapter I, Lemma 6.5, p.54, and Chapter II, Theorems A and B, cited in §7.3: the text is not among the sources held; untouched by this change.
- [Mül98] Corollary 0.3: settled as uncertified (paywalled), as in the previous review.

Automatic checks set aside as false positives: the citation resolver reports four Lean names as found nowhere (`Modular.automorphic_green`, `Modular.green_kernel_continuation`, `SpecialFunctions.legendre_q`, `SpecialFunctions.point_pair_invariant`) although `Suggested.lean` declares them inside nested namespaces, and two (`LocallySymmetric.FrankeInput`, `LocallySymmetric.realPoints_lieGroup`) that are proposed names of ArithmeticLocallySymmetricSpaces' README; all six are in untouched text.

## Source issues

- none

## For the human reviewers

- none
