# Review of WeightsInEtaleCohomology (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The folder is the same as at the head last reviewed: three sentences (the genus-one agreement in §2.3, the scope paragraph and the supplier contracts) cite EllipticCurves §3.4 for the Hasse theorem where they cited Layer 3. That section was read again at this head, where its statement is unchanged (`a_q² ≤ 4q` for `a_q = q + 1 − #E(𝔽_q)`) and only its *Needs:* paragraph gained §1.12; the trace convention is the one §2.1 and §2.3 use, so the three sentences state true mathematics. There is no finding and no small correction, and one format note on untouched text. Nothing is left for a human to decide.

## N01 — Untouched text: Layer 2's Dependencies line still cites all of EllipticCurves Layer 3, although the only use is the Hasse bound now cited as §3.4

In the Dependencies of Layer 2 (line 296) the last item is still "EllipticCurves Layer 3", while §2.3, the scope paragraph and the supplier contracts now cite §3.4. The layer citation is valid, and the pull request deliberately keeps bare layer citations. Naming §3.4 there as well would show that Layer 2 needs only the Hasse bound and not, for instance, the supersingular invariants of §3.6. This could be done in a later pull request.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §2.3, line 268: at `g = 1`, `a_v` is the geometric `H¹` trace and `|a_v| ≤ 2√q_v`, agreeing with EllipticCurves §3.4 | `y² = x³ − x` over `𝔽₃`, `𝔽₅`; `y² + y = x³ + x + 1` over `𝔽₂` | Points `4, 8, 1`; `a = 0, −2, 2`; `2√q ≈ 3.46, 4.47, 2.83`. §3.4: `a² = 0 ≤ 12`, `4 ≤ 20`, `4 ≤ 8` | Agree: `a² ≤ 4q ⇔ |a| ≤ 2√q`; the `𝔽₂` case holds on both sides |
| §2.3, same paragraph: the geometric Tate trace is `a_v/q_v` | `y² = x³ − x` over `𝔽₅` | `H¹` polynomial `X² + 2X + 5`, roots `−1 ± 2i` (sum `−2`, modulus `√5`); inverse roots sum `−2/5 = a/q` | Holds; unchanged by the diff |
| §2.3: the `g = 1` explicit estimate against Hasse | `𝔽₂`, one point | Explicit estimate: `|1 − 2| = 1 ≤ 2√2 + 1`. Hasse: `|1 − 3| = 2 ≤ 2√2 ≈ 2.83` | No conflict: Hasse comes from the root moduli, not from the weaker estimate |
| Scope paragraph, line 812: the genus-one comparison agrees with EllipticCurves §3.4 and does not prove Hasse again | heading and needs of §3.4 at this head | "3.4 The Hasse bound", needs §§1.3, 1.8, 1.12, 3.1, 3.2 and Layers 0, 0.5; no citation of this roadmap | One owner of the Hasse proof; no cycle, nothing in the ownership moves |
| Supplier contracts, line 834: EllipticCurves §3.4 supplies the existing Hasse bound | the pinned declarations | `frobeniusTrace` is `#F + 1 − pointCount`; `frobeniusTrace ^ 2 ≤ 4 * Nat.card F`. `y² = x³ − x / 𝔽₃`: count `4`, trace `0` | Matches §2.1's convention `a = q + 1 − #A(𝔽_q)`, point at infinity counted |
| Layer 2 Dependencies, line 296 (untouched; the supplier's layer is divided) | EllipticCurves at this head | Layer 3 heading kept, holding §§3.1–3.6 | Still resolves (N01 offers the narrower citation) |
| §2.4 Check and Layer 2 Examples: trace recurrence over `𝔽₂₅` | `y² = x³ − x` over `𝔽₅` | `a = −2`, `t₂ = a² − 2q = 4 − 10 = −6`, `#E(𝔽₂₅) = 26 + 6 = 32` | Holds, as the Examples say |
| §6.1 / `newform_ramanujan` (headline, unchanged) | `Δ`, `k = 12`, `N = 1`, `p = 2` | `X² + 24X + 2048`, discriminant `576 − 8192 = −7616 < 0`, `|α| = 2^{11/2} ≈ 45.25`; `|τ(2)| = 24 ≤ 90.5` | Holds; Lean binders `2 ≤ k`, `p` prime, `p` coprime to `N`, every `σ` match the README |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3 (line 268) | EllipticCurves §3.4 | yes, at this head | yes: `a_q² ≤ 4q` for elliptic `E/𝔽_q`, `a_q = q + 1 − #E(𝔽_q)` | the section is created by this pull request's division of Layer 3; on `main` only the layer heading exists |
| §2.3, prerequisites | DeligneWeightsAndPurity §1.5 | yes | yes: abelian point counts and the same explicit bound | supplier untouched by this pull request |
| §2.3, prerequisites | DeligneWeightsAndPurity §1.8 | yes | yes: the Hasse comparison `|a| ≤ 2√q` | supplier untouched |
| Scope and ownership (line 812) | EllipticCurves §3.4 | yes | yes: the Hasse theorem, not proved again here | the other citations of the line (ArithmeticGaloisRepresentations, NeronModelsAndSemistableAbelianVarieties, AbelianSchemesAndArithmeticModuli) are unchanged, and so are those suppliers since the last reviewed head |
| Supplier contracts (line 834) | EllipticCurves §3.4 | yes | yes: the existing Hasse bound | the other citations of the line are unchanged, and so are those suppliers since the last reviewed head |

- Previous review of this folder (at `ff785d3`): no finding and no small correction; its one format note is in untouched text and is N01 again. The folder has not changed since that head.
- Change since the head last reviewed that this folder's citations touch: EllipticCurves §3.4's *Needs:* paragraph adds §1.12; its statement is as before. DeligneWeightsAndPurity, NeronModelsAndSemistableAbelianVarieties, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations, JacobianChallenge and InverseGaloisAndArithmeticFundamentalGroups have no change since then.
- Source locators: none added or changed by the diff, and the README flags none as unverified. None of the fifteen sampled targets lies in a changed or affected passage; the Check of §2.4, the Layer 2 Examples and the headline instance were recomputed above.
- Library declarations opened at the pin: Tau Ceti `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (AlgebraicGeometry/EllipticCurve/HasseBound.lean, line 48), `WeierstrassCurve.frobeniusTrace` (AlgebraicGeometry/EllipticCurve/PointCount.lean, line 101).
- Record: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed; `Suggested.lean` is unchanged. The pull request changes 87 files, all READMEs of roadmap folders that belong to it.
- Dependency check with the merge order: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/WeightsInEtaleCohomology/Suggested.lean`: one warning, `declaration uses sorry` at line 55. The elaborated types of both declarations carry `NeZero N`, `2 ≤ k`, primality of `p`, `p` coprime to `N` and every embedding `σ` explicitly, as §6.1 states. The automatic checks all passed.
- The pull request's text against this head: "Citations elsewhere that name a single section's title or object now name that section … the rest stay layer citations" describes this folder's change (the three Hasse citations move to §3.4; the bare citation in the Dependencies stays a layer citation). "EllipticCurves: 3 → 6" matches §§3.1–3.6, and "87 READMEs" matches the diff. The other open pull request that changes this README merges cleanly with this one, and the description states the rebase rule.

Overlap check: read AutomorphicGaloisRepresentations, LefschetzPencilsAndVanishingCycles, AutomorphicGaloisRepresentationsPartII. Each consumes this roadmap's R34.3, R34.5 or R34.6 exports, or supplies nearby cycles to it, and none owns the same object. The change moves no ownership: the Hasse bound stays with EllipticCurves §3.4 and the Tau Ceti library.

Source independence: changed passages only. 3 passages were compared (each changes only a supplier section number) and they share no wording with any source; no source locator was changed. Largest share of locators: WII, 13 of 68. The arrangement was not compared again, since no layer was added, removed or reordered.

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility for Hilbert eigenforms (Saito 2006). Layers 1–2 are the good-reduction weights used by Lawrence–Venkatesh (2020) and FaltingsFinitenessAndIsogenyTheorems. This rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
