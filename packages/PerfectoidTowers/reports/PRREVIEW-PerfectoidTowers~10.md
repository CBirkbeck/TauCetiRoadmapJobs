# Review of PerfectoidTowers (pull request #8211 at 04add52)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `aa9bcef`. The corrected *finite_quotient_chart* of P8.13 was recomputed and is true as stated: with `H` the stabilizer of `f x`, the quotient of `W` by `H` is the quotient of `⋃_g g • W` by `G`, and it maps injectively and openly to the quotient of `V` by `H`, whether or not `V` is `H`-stable; the inclusion `Stab(x) ⊆ H`, the clean-at-`x` case and the link to P8.16 hold, and the [HJ] locator was read. Accepted, with one small correction (the new negative control does not name `V`) and one format note on untouched text (a deprecated Mathlib name in `Suggested.lean`), neither blocking; nothing is left for a human to decide.

## C01 — The negative control *finite_quotient_chart_two* does not say which open `V` it takes, and it separates the two stabilizers only when `V` is the whole space

The Check of P8.13 (README lines 885–888) says "`W` is both points", but `W = f⁻¹(U) ∩ V` is both points only for `V` the whole two-point space; the Check names `f`, `x` and `U` and not `V`. The chart sentence just above says that in its use `V` contains the closure of `x`, and the smallest such open is `{x}`: then `W = {x}`, its quotient by the trivial stabilizer of `x` has one point, and so has the quotient of `⋃_g g • W` by `G`, so nothing is separated. The previous review raised this at the same head and it is not repaired. Adding "and `V` the whole space" after "`x` one of the two points" makes the Check say what it computes.

## N01 — Untouched text: `Suggested.lean`, `invariant_spectrum_homeomorphism` (line 103), uses the deprecated name `continuous_subtype_val`

The pinned Mathlib renamed the lemma to `continuous_subtypeVal` and keeps the old name as a deprecated alias (`Mathlib/Topology/Constructions.lean`), so elaborating the file prints one deprecation warning beside the `sorry` warnings. The pull request does not touch the line and `main` has it identically; a separate one-word change repairs it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| P8.13 chart: `W/H ≅ (⋃_g g•W)/G`, `H = Stab(f x)` | `S₃` on itself by left multiplication, `f : S₃ → S₃/K`, `K = ⟨(12)⟩`, `x = e`, `U = {K}`, `V = S₃` | `W = K`, `W/H`: 1 class; `⋃gW = S₃`, `/G`: 1 point. With `Stab(e) = 1`: 2 against 1 | Holds with `H`, fails with `Stab(x)` | None |
| Same chart, general proof | `w, g•w ∈ W` | `f w ∈ U` and `g•f w ∈ U ∩ gU`, so `g ∈ H`; `W → (⋃gW)/G` continuous, open, surjective, fibres the `H`-classes | Homeomorphism | None |
| Same chart, `V` not `H`-stable | `ℤ/2` on `ℝ` by negation, `f = \|·\|` to `[0,∞)` with trivial action, `x = 1`, `U = (1/2,3/2)`, `V = (0,∞)` | `H = ℤ/2`; `W = (1/2,3/2)`, classes singletons; `⋃gW = ±(1/2,3/2)`, quotient `≅ (1/2,3/2)` | Holds | None |
| Same chart, degenerate | trivial `G`; `V = ∅` | `W/1 = W = (⋃gW)/1`; both quotients empty | Holds | None |
| Injective open map `W/H → V/H` | `ℝ` example with `V = ℝ`; with `V = (0,∞)` | `W = ±(1/2,3/2)`, `W/H ≅ (1/2,3/2)` open in `[0,∞)`; `(1/2,3/2)` open in `(0,∞)`. Saturation of open `O` is `V ∩ ⋃_h h•O` | Injective and open | None |
| `Stab(x) ⊆ H` | `S₃` example; `ℝ` example; `f = id` | `1 ⊆ K`; `1 ⊆ ℤ/2`; equality | Holds by equivariance, strict in two cases | None |
| Equal stabilizers, `V` an `H`-stable neighbourhood: `W` clean at `x` | `ℝ` with negation, `f = id`, `x = 0`, `U = (−1,1)`; `V = ℝ` against `V = (−1/2,1)` | `V = ℝ`: `W = (−1,1) = −W`, clean. `V = (−1/2,1)`: `−W = (−1,1/2) ≠ W`, not clean | Holds; stability of `V` is used | None |
| Check *finite_quotient_chart_two* | swap on `{a,b}`, `f` to a point, `x = a`; `V = {a,b}` against `V = {a}` | `V = {a,b}`: `W/1` has 2 points, `(⋃gW)/G` 1. `V = {a}`: 1 and 1 | True for `V` the whole space only | C01 |
| "this is the case of P8.16" | P8.16 Checks: two swapped discs; trivial action | Discs: `π_Y(x) ≠ π_Y(xσ)`, both stabilizers `1`. Trivial action: both `G`. `V` there is `H`-stable and contains the closure of `x` | Agrees | None |
| P8.13 locator, [HJ] Theorem 5.3, pp. 28–29 | proof, HJ lines 1247–1271 (running heads 28 and 29) | HJ: `W_x/H_x ≅ (W_x ×^{H_x} G)/G`, `\|W_x\|/H_x` open in `\|V_x\|/H_x`; README: the same identification and open map, for `H = Stab(f x)` | Supported; HJ's `H_x` is the equal-stabilizer case | None |
| P8.16 (seeded target, affected by the change), [HJ] Theorem 5.3, p. 28 | statement and following paragraph, HJ lines 1237–1246 | HJ: separated rigid `X`, finite `G`, rank-one closures in an open affinoid; quotient rigid, `q` finite, diamond isomorphism; affinoid or partially proper suffices. README: the same | Agree | None |

- Previous review (same head): no finding; its small correction C01 is not repaired (the head is unchanged) and is repeated; its format note is repeated as N01. Merge base against head: no layer, item, Check or heading removed or renumbered; one sentence replaced by its correction, one Check added.
- Sources: 3 locators read in HJ (arXiv v2): the definition before Lemma 5.2 (pp. 27–28), Theorem 5.3 with the paragraph after it (p. 28), its proof with footnote 7 (pp. 28–29). The other seeded targets lie in text the change does not affect.
- Library: the pinned Tau Ceti has no clean-neighbourhood, restricted-orbit-relation or chart declaration (searched by object); `continuous_subtypeVal` and its deprecated alias are in the pinned Mathlib, `Mathlib/Topology/Constructions.lean`.
- Citations: the changed passage cites no other roadmap; no roadmap on main or at an open head cites *finite_quotient_chart*, the restricted orbit relation or P8.13.
- Automatic checks, run again: dependency and section checks below; `lake env lean` on `Suggested.lean`: no error, 9 `sorry` warnings and 1 deprecation warning (N01). `Suggested.lean` is unchanged, so the `#check @name` probe was not repeated.
- Fingerprints: one unit, P8.13, recorded `strengthened` and read so; right, since the group of the statement changes and a comparison clause and a Check are added.
- Outside the folder: only the pull request's own fingerprint record. `metadata.toml` has `core = true`. The title and description agree with the head.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| P8.13 | none | — | — | the changed passage cites no other roadmap; the section's *Needs:* line names Mathlib declarations only |

Downstream use: P8.16 *finite-quotient-chart*, 6 clauses: finite `G` acting by homeomorphisms → P8.16 standing hypotheses; `f = π_Y` continuous and equivariant → Mathlib `T2Quotient`; `U` clean at `π_Y(x)` → *g-clean-neighbourhood*, *g-clean-neighbourhoods-exist* (P8.13); `Stab(π_Y x) = H` → *clean-neighbourhood-on-invariant-qcqs-open* (P8.16); `V` an `H`-stable open affinoid → AdicSpacesPartII layer R0; `W/H ≅ (⋃gW)/G`, open in `V/H` → *finite_quotient_chart* (P8.13).

Dependency-check output:

```text
depcheck: 94 roadmaps, 399 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against aa9bcef269af (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read PerfectoidSpaces, DiamondsAndVStacks and AdicEtaleGeometry (on main) and AdicSpacesPartII (open); none states clean neighbourhoods or a finite-quotient chart; nothing shared.

Source independence: changed passages only. 2 passages (the chart paragraph and the new Check) compared with 1 source (HJ, lines 1214–1222 and 1247–1271); no wording shared beyond the term "G-clean". Largest share HJ, as the previous review counted (44 of 191 source-key occurrences). Arrangement not compared: no layer added, removed or reordered.

Research link: P8.13–P8.16 are the topological and adic steps of the finite-quotient theorem for separated rigid spaces of Hansen and Johansson (2020, Theorem 5.3), which they use for perfectoid Shimura varieties and the Calegari–Emerton conjectures; rests on the README Summary and on HJ §5.1 as read.

Scope: mainstream mathematics — the change corrects one point-set statement and adds one Check, with no new section, target or source. Closed loci rest on Scholze, Ann. of Math. 182(3) (2015), checked on the Annals page. Quotients rest on Hansen–Johansson, whose arXiv v2 says "accepted version"; I did not verify its venue.

## Not verifiable

- The journal of HJ: the arXiv v2 text names none, so the venue is unverified.

Automatic checks set aside as false positives: the targeted build. The module builds and elaborates with no error; its only warning other than `sorry` is the deprecation of a renamed Mathlib lemma on a line of `Suggested.lean` that this pull request does not touch and that main carries identically; it is reported as N01.

## Filed text

Filed text: none found.

## Source issues

- **Gap** in HJ at Theorem 5.3, proof, printed p. 28: the source says the preimage of a `G`-clean neighbourhood of `π(x)` in the maximal Hausdorff quotient is `G`-clean at `x`; it should first show that `π(x)` has stabilizer `H_x`, which footnote 7 gives only for taut `|X|`; affects the proof.

## For the human reviewers

- none
