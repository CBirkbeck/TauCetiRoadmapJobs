# Review of PerfectoidTowers (pull request #8211 at 04add52)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `aa9bcef`. The corrected *finite_quotient_chart* of P8.13 is true as now stated: with `H` the stabilizer of `f x`, `W/H ≅ (⋃_g g • W)/G` and `W/H → V/H` is an injective open map even when `V` is not `H`-stable; the comparison `Stab(x) ⊆ H` and the clean-at-`x` case are right, and the equal-stabilizer case is the one P8.16 uses. Accepted, with one small correction (the new negative control does not name `V`) and one format note on untouched text (a deprecated Mathlib name in `Suggested.lean`), neither blocking; nothing is left for a human to decide.

## C01 — The new negative control *finite_quotient_chart_two* does not say which open `V` it takes, and it only works when `V` is the whole space

The Check in P8.13 (lines 885–888) says that "`W` is both points", but `W = f⁻¹(U) ∩ V` is both points only when `V` is the whole two-point space. The chart text says that in its use `V` contains the closure of `x`. A reader who takes the smallest such `V`, `{x}`, gets `W = {x}`. Then `W/Stab(x)` and `(⋃_g g • W)/G` both have one point, and the control shows nothing. Adding "and `V` the whole space" after "`x` one of the two points" makes the Check say what it computes.

## N01 — Untouched text: `Suggested.lean`, `invariant_spectrum_homeomorphism` (line 103), uses the deprecated name `continuous_subtype_val`

The pinned Mathlib deprecated `continuous_subtype_val` on 2026-11-10 in favour of `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`). As a result, elaborating the file prints a deprecation warning alongside the `sorry` warnings. This pull request does not touch the line, and main has it identically, so a separate one-word pull request would fix it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| P8.13 chart: `W/H ≅ (⋃_g g•W)/G`, `H = Stab(f x)` | `S₃` on itself by left multiplication, `f : S₃ → S₃/⟨(12)⟩`, `x = e`, `U = {⟨(12)⟩}`, `V = S₃` | `W = ⟨(12)⟩`: `W/H` one class; `⋃ gW = S₃`, `S₃/S₃` one point. With `Stab(e) = 1` in place of `H`: 2 against 1 | Holds with `H`; fails with `Stab(x)` | None |
| Same chart, `V` not `H`-stable | `ℤ/2` on `ℝ` by `t ↦ −t`, `f` the absolute value to `[0,∞)` (trivial action), `x = 1`, `U = (1/2,3/2)`, `V = (0,∞)` | `W = (1/2,3/2)`, `W/H ≅ (1/2,3/2)`; `⋃ gW = ±(1/2,3/2)`, quotient by `G` `≅ (1/2,3/2)` | Holds without `H`-stability of `V` | None |
| Injective open map `W/H → V/H` | `S₃` example with `V = {e,(13)}`; `ℝ` example with `V = ℝ` | `W = {e}` goes to one of the classes `{e}`, `{(13)}`; `(1/2,3/2)` goes to an open subset of `V/H ≅ [0,∞)` | Injective and open: saturation `V ∩ ⋃_h h•O` of an open `O` is open | None |
| `Stab(x) ⊆ H` | `S₃` example; `ℝ` example; `f` the identity | `1 ⊆ ⟨(12)⟩`; `1 ⊆ ℤ/2`; equality for the identity | Holds by equivariance; the inclusion is strict in the first two | None |
| Equal stabilizers and `H`-stable `V` give `W` clean at `x` | `ℝ` with negation, `f = id`, `x = 0`, `U = (−1,1)`; `V = ℝ` against `V = (−1/2,1)` | `V = ℝ`: `W = (−1,1) = −W`, clean. `V = (−1/2,1)`: `−W = (−1,1/2) ≠ W`, not clean | Holds; the stability of `V` is needed | None |
| Check *finite_quotient_chart_two* | Swap on `{a,b}`, `f` to a point, `x = a`; `V = {a,b}` against `V = {a}` | `V = {a,b}`: `W/1` 2 points, `(⋃gW)/G` 1, `W/G` 1. `V = {a}`: `W/1` 1, `(⋃gW)/G` 1 | True for `V` the whole space; shows nothing for `V = {a}` | C01 |
| "this is the case of P8.16" | P8.16 Checks: two disjoint discs (`H = 1`), trivial action (`H = G`) | Discs: `π_Y(x) ≠ π_Y(xσ)`, so `Stab(π_Y x) = 1 = Stab(x)`. Trivial action: both stabilizers are `G` | Agrees with P8.16's rank-one argument | None |
| P8.16, seeded target, [HJ] Theorem 5.3, p. 28 | Statement, and the paragraph after it | HJ: separated rigid `X`, finite `G`, rank-one closures in an open affinoid; `X/G` rigid, `q` finite, diamond isomorphism; affinoid or partially proper suffices. README: same | Locator and hypotheses agree | None |
| P8.13 locator, [HJ] Theorem 5.3, pp. 28–29 | Proof, printed p. 29 (HJ line 1267–1271) | HJ: `W_x/H_x ≅ (W_x ×^{H_x} G)/G ⊆ X/G`, `\|W_x\|/H_x` open in `\|V_x\|/H_x`. README: the identification and the open map | Supported; HJ's `H_x` is the equal-stabilizer case | None |

- Previous review (at 2dc4ab5, of another pull request on this roadmap): it raised no finding, so nothing carries over. Merge base against head: no layer, item, Check or heading removed or renumbered. The old chart sentence is replaced by its correction, and one Check is added.
- Sources: 3 locators checked in HJ (arXiv v2): Theorem 5.3 statement (p. 28), the paragraph after it (p. 28), and the proof with footnote 7 (pp. 28–29). The other seeded targets lie in text that the change does not affect, so they were not checked.
- Library: the pinned Tau Ceti (`f98bd9c`) has no clean-neighbourhood or chart declaration. The named library commit `2291023` exists but does not descend from the pin. It proves the chart with `V` `H`-invariant, and the README's form without that invariance is true (rows 2 and 3). `continuous_subtypeVal` and its deprecated alias are at the pinned Mathlib (`Mathlib/Topology/Constructions.lean`).
- Citations: the changed passage cites no other roadmap. No roadmap on main or at an open head cites *finite_quotient_chart* or P8.13 (searched by name and by object).
- Automatic checks: dependency check `depcheck: 92 roadmaps, 385 edges, 0 problem(s)`; section check `sections: 0 finding(s) against aa9bcef269af`. `lake env lean` on `Suggested.lean`: no error, 9 `sorry` warnings and 1 deprecation warning (N01). `Suggested.lean` is unchanged, so the `#check @name` probe was not repeated (the previous review ran it on the same declarations).
- Fingerprints: one unit, P8.13, is recorded `strengthened`, and the check reads it so. This is the right kind: the statement changes its group and gains a comparison clause and a Check.
- Outside the folder: only the pull request's own fingerprint record.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| P8.13 | none | — | — | the changed passage cites no other roadmap; the section's *Needs:* line cites Mathlib only |

Downstream use: P8.16 *finite-quotient-chart* (the consumer the new text names), 6 clauses: finite `G` acting by homeomorphisms → P8.16 standing hypotheses; `f = π_Y` continuous and equivariant → Mathlib `T2Quotient`; `U` clean at `π_Y(x)` → *g-clean-neighbourhood*, *g-clean-neighbourhoods-exist* (P8.13); `Stab(π_Y x) = H` → *clean-neighbourhood-on-invariant-qcqs-open* (P8.16); `V` an `H`-stable open affinoid → AdicSpacesPartII layer R0; `W/H ≅ (⋃ gW)/G`, open in `V/H` → *finite_quotient_chart* (P8.13).

Dependency-check output:

```text
depcheck: 92 roadmaps, 385 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against aa9bcef269af (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read PerfectoidSpaces, DiamondsAndVStacks and AdicEtaleGeometry (on main) and AdicSpacesPartII (open). None of them states clean neighbourhoods or a finite-quotient chart, and the topological chart stays with PerfectoidTowers P8.13. Nothing is shared.

Source independence: changed passages only. 2 passages (the chart paragraph and the new Check) were compared with 1 source (HJ, proof of Theorem 5.3, lines 1247–1271), and no wording is shared beyond the term "G-clean". Largest share: HJ, 44 of 191 bracketed source-key occurrences before References. The arrangement was not compared: no layer was added, removed or reordered.

Research link: P8.13–P8.16 are the topological and adic steps of Hansen–Johansson's finite-quotient theorem for separated rigid spaces (Hansen and Johansson, 2020, Theorem 5.3), which they use for perfectoid Shimura varieties and the Calegari–Emerton conjectures. This rests on the README Summary and on HJ §5.1, which I read.

Scope: mainstream mathematics — the change corrects one point-set statement and adds one Check, with no new section, target or source. Closed loci rest on Scholze, Ann. of Math. 182(3) (2015), checked on the Annals page. Quotients rest on Hansen–Johansson, whose arXiv v2 says "accepted version"; I did not verify its venue.

## Not verifiable

- The journal of HJ: arXiv v2 says "accepted version" but names no journal, so the venue is unverified.
- The journal of [Hansen]: the publisher's page refused access (HTTP 403), so the venue is unverified.

Automatic checks set aside as false positives: the targeted build. The module builds and elaborates with no error. Its only warning other than `sorry` is a deprecation of a renamed Mathlib lemma, on a line of `Suggested.lean` that this pull request does not touch and that main carries identically; it is reported as N01.

## Filed text

Filed text: none found.

## Source issues

- **Gap** in HJ at Theorem 5.3, proof, printed p. 28: the source says the preimage of a `G`-clean neighbourhood of `π(x)` in the maximal Hausdorff quotient of `|X|` is `G`-clean at `x`; it should first show that `π(x)` has stabilizer `H_x`, which footnote 7 gives only when `|X|` is taut; affects the proof.

## For the human reviewers

- none
