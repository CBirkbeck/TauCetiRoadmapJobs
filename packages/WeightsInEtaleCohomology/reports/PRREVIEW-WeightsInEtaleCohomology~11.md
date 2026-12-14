# Review of WeightsInEtaleCohomology (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `84083f4`: accepted, with no finding and no small correction. The change is confined to the two generated files `STATUS.md` and `PROGRESS.md`, which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are as last reviewed, and against `main` the folder still differs only by the three Hasse citations of EllipticCurves §3.4. One format note on untouched text is carried over. Nothing is left for a human to decide.

## N01 — Untouched text: Layer 2's Dependencies line still cites all of EllipticCurves Layer 3, although the only use is the Hasse bound now cited as §3.4

In the Dependencies of Layer 2 (line 296) the last item is still "EllipticCurves Layer 3", while §2.3, the scope paragraph and the supplier contracts cite §3.4. The layer citation is valid, and the pull request deliberately keeps bare layer citations. Naming §3.4 there as well would show that Layer 2 needs only the Hasse bound and not, for instance, the supersingular invariants of §3.6. This could be done in a later pull request.

## Previous findings

- none: the previous report (at `84083f4`) had no finding and no small correction. Its format note N01 is on untouched text and is written again above.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §1.6 (untouched; the changed status text cites it): `X⁴ − X³ − X² − X + 1` has a root `ι`-pure of weight 0 for one embedding and not pure | `t = α + α⁻¹`; reduction mod 2 | `t² − t − 3 = 0`, `t = (1 ± √13)/2 ≈ 2.303, −1.303`; `t ≈ 2.303` gives real roots `≈ 1.722, 0.581`; `t ≈ −1.303` gives `|α| = 1`; mod 2 it is `Φ₅`, irreducible since 2 has order 4 mod 5 | Holds as §1.6 states: a unit with one conjugate pair on the unit circle and one of norm `≈ 1.722 > 1` |
| §2.3, line 268 (the folder's change against `main`): at `g = 1`, `|a_v| ≤ 2√q_v`, agreeing with EllipticCurves §3.4 | `y² = x³ − x` over `𝔽₃`, `𝔽₅` | Points `4, 8`; `a = 0, −2`; §3.4: `a² = 0 ≤ 12`, `4 ≤ 20` | Agree: `a² ≤ 4q ⇔ |a| ≤ 2√q` |
| §6.1 / `newform_ramanujan` (headline, unchanged) | `Δ`, `k = 12`, `N = 1`, `p = 2` | `X² + 24X + 2048`, discriminant `576 − 8192 = −7616 < 0`, `|α| = 2^{11/2} ≈ 45.25`; `|τ(2)| = 24 ≤ 90.5` | Holds; the elaborated binders `2 ≤ k`, `p` prime, `p` coprime to `N`, every `σ` match the README |

The rows of the previous review for the other untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3 (line 268) | EllipticCurves §3.4 | yes, at this head (`#### 3.4 The Hasse bound`) | yes: `a_q² ≤ 4q` for `a_q = q + 1 − #E(𝔽_q)` | EllipticCurves' README is unchanged since `84083f4` |
| Scope and ownership (line 812) | EllipticCurves §3.4 | yes | yes: the Hasse theorem, not proved again here | unchanged since `84083f4` |
| Supplier contracts (line 834) | EllipticCurves §3.4 | yes | yes: the existing Hasse bound | unchanged since `84083f4` |

- The change since `84083f4`: `PROGRESS.md` (+7) and `STATUS.md` (+15, −15) only, both generated and equal to `main`'s copies; `README.md` and `Suggested.lean` have no diff since `84083f4`. The diff against `main` is 6 lines of `README.md` (3 insertions, 3 deletions).
- Suppliers whose sections the folder's change cites: the READMEs of EllipticCurves, DeligneWeightsAndPurity, NeronModelsAndSemistableAbelianVarieties, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations, JacobianChallenge and InverseGaloisAndArithmeticFundamentalGroups have no change since `84083f4` (only their generated status files moved).
- Source locators: none added or changed, and the README flags none as unverified; none of the fifteen sampled targets lies in a changed passage. The §1.6 example that the changed status text names was recomputed above.
- Library at the pin: the pins are unchanged since `84083f4` (Tau Ceti `f98bd9c`). The every-embedding comparison that the status text reports is not at this pin (`NumberTheory/GaloisRepresentation/Purity/` holds `Integral.lean` and `Operations.lean` only), so no item of the README has a pinned declaration to name.
- Record: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed. The pull request changes 92 files, 87 of them READMEs and 5 `Suggested.lean` files, all in roadmap folders that belong to it.
- Dependency check with the merge order: `depcheck: 24 roadmaps, 119 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/WeightsInEtaleCohomology/Suggested.lean`: one warning, `declaration uses sorry` at line 55. The elaborated types of both declarations carry `NeZero N`, `2 ≤ k`, primality of `p`, `p` coprime to `N` and every embedding `σ` explicitly, as §6.1 states. The automatic checks all passed.
- The pull request's text against this head: "Citations elsewhere that name a single section's title or object now name that section … the rest stay layer citations" describes this folder's change; "EllipticCurves: 3 → 6" matches §§3.1–3.6. The other open pull request that changes this README merges cleanly with this one, and the description states the rebase rule.

Overlap check: read AutomorphicGaloisRepresentations, LefschetzPencilsAndVanishingCycles, AutomorphicGaloisRepresentationsPartII. Each consumes this roadmap's R34.3, R34.5 or R34.6 exports, or supplies nearby cycles to it, and none owns the same object. The change moves no ownership: the Hasse bound stays with EllipticCurves §3.4 and the Tau Ceti library.

Source independence: changed passages only. The diff since `84083f4` changes no passage of the README or of `Suggested.lean` (two generated files only), so 0 passages were compared; no source locator was changed. Largest share of locators: WII, 13 of 68. The arrangement was not compared again, since no layer was added, removed or reordered.

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility for Hilbert eigenforms (Saito 2006). Layers 1–2 are the good-reduction weights used by Lawrence–Venkatesh (2020) and FaltingsFinitenessAndIsogenyTheorems. This rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
