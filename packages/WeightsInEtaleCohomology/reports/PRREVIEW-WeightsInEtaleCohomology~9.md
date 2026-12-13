# Review of WeightsInEtaleCohomology (pull request #4629 at ff785d3)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. Three sentences used to cite EllipticCurves Layer 3 for the Hasse theorem: the genus-one agreement in §2.3, the scope paragraph and the supplier contracts. All three now cite EllipticCurves §3.4. At this head that section is "The Hasse bound", `a_q² ≤ 4q` for `a_q = q + 1 − #E(𝔽_q)`, which the same pull request creates when it divides that layer. The trace convention there is the one §2.1 and §2.3 use, so all three sentences still state true mathematics. There is no finding and no small correction, and one format note on untouched text. Nothing is left for a human to decide.

## N01 — Untouched text: Layer 2's Dependencies line still cites all of EllipticCurves Layer 3, although the only use is the Hasse bound now cited as §3.4

In the Dependencies of Layer 2 (line 296) the last item is still "EllipticCurves Layer 3", while §2.3, the scope paragraph and the supplier contracts now cite §3.4. The layer citation is valid, and the pull request deliberately keeps bare layer citations. Naming §3.4 there as well would show that Layer 2 needs only the Hasse bound and not, for instance, the count of supersingular invariants in §3.6. This could be done in a later pull request.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §2.3, line 268: at `g = 1`, `a_v` is the geometric `H¹` trace and `|a_v| ≤ 2√q_v`, agreeing with EllipticCurves §3.4 | `y² = x³ − x` over `𝔽₃`, `𝔽₅`; `y² + y = x³ + x + 1` over `𝔽₂` | README: `a = 0, −2, 2` against `2√q ≈ 3.46, 4.47, 2.83`. §3.4: `a² = 0 ≤ 12`, `4 ≤ 20`, `4 ≤ 8` | Agree: `a² ≤ 4q ⇔ |a| ≤ 2√q`; the edge case `𝔽₂` holds on both sides |
| §2.3, same paragraph: geometric Tate trace is `a_v/q_v` | `y² = x³ − x` over `𝔽₅` | `H¹` roots `−1 ± 2i` (sum `−2`, product `5`); inverse roots sum `−2/5 = a/q` | Holds; unchanged by the diff |
| §2.3: the `g = 1` explicit estimate against Hasse | `𝔽₂`, one point | General bound: `|1 − 2| = 1 ≤ 2√2 + 1`. Hasse: `|1 − 3| = 2 ≤ 2√2` | No conflict: §2.3 derives Hasse from the root moduli, not from the weaker explicit estimate |
| Scope paragraph, line 812: the genus-one comparison agrees with EllipticCurves §3.4 and does not prove Hasse again | heading and needs of §3.4 at this head | §3.4 "The Hasse bound", needs §§1.3, 1.8, 3.1, 3.2; DeligneWeightsAndPurity §1.8 also restates nothing | One owner of the Hasse proof (EllipticCurves and the Tau Ceti library); nothing in the ownership moves |
| Supplier contracts, line 834: EllipticCurves §3.4 supplies the existing Hasse bound | the pinned declarations | `frobeniusTrace = #F + 1 − pointCount`; `frobeniusTrace ^ 2 ≤ 4 * Nat.card F`. `y² = x³ − x / 𝔽₃`: pointCount `4`, trace `0` | Matches the convention of §2.1, `a = q + 1 − #A(𝔽_q)`, point at infinity counted |
| Layer 2 Dependencies, line 296 (untouched, affected by the division of the supplier's layer) | EllipticCurves at this head | Layer 3 heading kept, now holding §§3.1–3.6 | Still resolves (N01 offers the narrower citation) |
| §2.4 Check (sampled target, same layer): trace recurrence over `𝔽₂₅` | `y² = x³ − x` over `𝔽₅` | 7 affine points + ∞ = 8, `a = −2`, `t₂ = 4 − 10 = −6`, `#E(𝔽₂₅) = 26 + 6 = 32` | Holds; `t₀ = 2` is the same as in EllipticCurves §3.5's Check |
| §2.2 (sampled target): `y² = x³ − x` over `ℚ` | `Δ = −64`; the place 3 | Good reduction outside `{2}`; `H¹` polynomial `X² + 3`, Tate polynomial `X² + 1/3`; top exterior power `X − 3 = X − q^g` | Holds |
| §6.1 / `newform_ramanujan` (headline, unchanged) | `Δ`, `k = 12`, `N = 1`, `p = 2` | `X² + 24X + 2048`, discriminant `−7616 < 0`, `|α| = 2^{11/2} ≈ 45.25`; `|τ(2)| = 24 ≤ 90.5` | Holds; Lean binders `2 ≤ k`, prime `p`, `p` coprime to `N`, every `σ` match README |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3 (line 268) | EllipticCurves §3.4 | yes, at this head | yes: `a_q² ≤ 4q` for elliptic `E/𝔽_q`, `a_q = q + 1 − #E(𝔽_q)` | the section is created by this pull request's division of Layer 3; on `main` only Layer 3 exists |
| §2.3, prerequisites | DeligneWeightsAndPurity §1.5 | yes | yes: `N_m = ∏(1 − a_i^m)` and the same explicit bound | supplier unchanged since the merge base |
| §2.3, prerequisites | DeligneWeightsAndPurity §1.8 | yes | yes: `|a| ≤ 2√q`, i.e. `a² ≤ 4q`, for the pinned trace | supplier unchanged |
| Scope and ownership (line 812) | EllipticCurves §3.4 | yes | yes: the Hasse theorem, not proved again here | same line: ArithmeticGaloisRepresentations §§1.1–1.12, 2.1–2.6, 6.1–6.2; NeronModelsAndSemistableAbelianVarieties §§5.0a, 5.1; AbelianSchemesAndArithmeticModuli A4, A6: headings present, suppliers unchanged |
| Supplier contracts (line 834) | EllipticCurves §3.4 | yes | yes: the existing Hasse bound | same line: NeronModelsAndSemistableAbelianVarieties §§5.0a–5.0c, 5.1; JacobianChallenge Layers D–F; SchemeAndStackFoundations §3.6; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T1; A4.4: headings present, suppliers unchanged |

- Previous review of this folder (at `30a5c54`, of another pull request): no finding, no small correction, no open format note; nothing to repair.
- Source locators: none added or changed by the diff, and the README flags none as unverified. None of the fifteen sampled targets lies in a changed or affected passage; the Checks of §§2.2 and 2.4 and the headline instance were recomputed above.
- Library declarations opened at the pin: Tau Ceti `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (AlgebraicGeometry/EllipticCurve/HasseBound.lean, line 48, stated for every Weierstrass curve over a finite field), `WeierstrassCurve.frobeniusTrace` (AlgebraicGeometry/EllipticCurve/PointCount.lean, line 101).
- Cross-roadmap citations resolved: EllipticCurves §3.4 three times and Layer 3 once; DeligneWeightsAndPurity §§1.5, 1.8; the 14 other citations on lines 812 and 834. This pull request's changes to AInfCohomology, EnhancedDerivedSheaves and PadicDifferentialEquationsAndRigidCohomology leave the cited §§AI.6.4–AI.6.6, 0.1–0.4 and RD.7.7 as they were.
- Record: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed; `Suggested.lean` is unchanged. The other 86 files the pull request changes are READMEs of roadmap folders that belong to this pull request; none lies elsewhere.
- Dependency check with the merge order: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/WeightsInEtaleCohomology/Suggested.lean`: one warning, `declaration uses sorry` at line 55. The elaborated types of both declarations carry `NeZero N`, `2 ≤ k`, primality of `p`, `p` coprime to `N` and every embedding `σ` explicitly, as §6.1 states. The automatic checks all passed.
- The pull request's text against this head: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations" describes this folder's change exactly (the three Hasse citations move to §3.4, and the bare citation in the Dependencies stays a layer citation). "EllipticCurves: 3 → 6" matches §§3.1–3.6, and "87 READMEs" matches the diff. The other open pull request that changes this README merges cleanly with this one, and the description states the rebase rule.

Overlap check: read AutomorphicGaloisRepresentations, LefschetzPencilsAndVanishingCycles, AutomorphicGaloisRepresentationsPartII. Each consumes this roadmap's R34.3, R34.5 or §3.10, or supplies nearby cycles to it, and none owns the same object. The change moves no ownership: the Hasse bound stays with EllipticCurves §3.4 and the Tau Ceti library.

Source independence: changed passages only. 3 passages were compared (each changes only a supplier section number) and they share no wording with any source; no source locator was changed. Largest share of locators: WII, 13 of 68. The arrangement was not compared again, since no layer was added, removed or reordered.

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility for Hilbert eigenforms (Saito 2006). Layers 1–2 are the good-reduction weights used by Lawrence–Venkatesh (2020) and FaltingsFinitenessAndIsogenyTheorems. This rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
