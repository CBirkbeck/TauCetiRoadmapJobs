# Review of WindingQuotientsAndUniformTorsionBounds (pull request #7206 at 7ccf6b7)
**Verdict:** accepted

**Summary.** Accepted: the one finding, the small correction and the format note of the previous review are all repaired at this head, and the three changed passages (the source line of §1.5, the closing sentence of the proof of §4.4 and its last Check) are true as recomputed and as read in Kamienny–Mazur at the locator. There are no findings, no small corrections and no format notes. Two facts stay for the human reviewers, unchanged from the previous review.

## Previous findings

- R01 — repaired: the last Check of §4.4 now reads "no intervals satisfy the hypothesis with `a = 1`, since `|A| ≥ p` is impossible … The whole set … needs `a, b ≥ p/(p − 1)` … holds exactly for the primes `p ≥ 5519`". All three claims recomputed; see the table.
- C01 — repaired: "for `p = 3` it forces `ab < 1.44`, hence `|A| ≥ 3/a > 2`, which no interval of `{1, 2}` satisfies"; and for `5 ≤ p ≤ 13` the text now gives the reason `log⁴ p > p`.
- N01 — repaired: §1.5 has a *Source:* line, "Kamienny–Mazur 1995, §1, the lemma in the proof of the proposition (p. 84), which bounds the whole torsion subgroup and omits its proof", followed by the derivation from the cited sections.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.4 corollary, closing sentence of the proof | `p = 3, 5, 7, 11, 13, 17` | `log⁴ p = 1.457, 6.710, 14.338, 33.061, 43.283, 64.434`; each `> p` for `5 ≤ p ≤ 13`; `√(3/1.457) = 1.4351 < 1.44`; `a ≤ ab` (as `b ≥ 1`), `3/1.44 = 2.08 > 2` | holds | none |
| §4.4 last Check, `a = 1` | interval of `{1, …, p − 1}` | needs `|A| ≥ p`; maximum `p − 1` | holds | none |
| §4.4 last Check, whole set | `a = b = p/(p − 1)`, all primes `< 200000` | `p − 1 ≥ p/a` iff `a ≥ p/(p − 1)`; `p − (p/(p−1))⁴ log⁴ p = −2.21` at `5507`, `+4.22` at `5519`; false for every prime `≤ 5507`, true for every prime from `5519`; `p^{1/4}(1 − 1/p) − log p` increases beyond `256`; `1·(p − 1) ≡ −1` | holds | none |
| §1.5 bound and its derivation | residue degree `f ≤ D`; ramified `K′/K₀` | `#Ẽ(𝔽_{Q^f}) ≤ (1 + Q^{f/2})² ≤ (1 + Q^{D/2})²`; prime-to-`ℓ` torsion injects over any DVR (no ramification bound needed) | holds | none |
| §1.5 source line | Kamienny–Mazur §1 | the lemma stands inside the proof of the Proposition of §1, on the page printed 84 (KamiennyMazur1995 lines 146–153); it bounds the whole torsion of `E(L)`, `[L:K] ≤ D`; proof omitted | locator and description true | none |

The rows of the previous review, of `dd126cf`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | EllipticCurves Layer 3 | yes | yes | Layer 3 ends in the Hasse bound `a_q² ≤ 4q` |
| 1.5 | RelativeJacobiansAndIntegralCurveModels §4.2 | yes | yes | read on main: reduction is injective on prime-to-`p` torsion for a separated commutative finite-type group scheme over any DVR |
| 1.5 | NeronModelsAndSemistableAbelianVarieties §6.5 | yes | yes | read on main: equation-level and scheme-level good reduction agree over any DVR |
| 4.4 | CharacterSumsOverFiniteFields §§5.5, 7.3, 7.5 | yes | yes | §7.5 at this head: dyadic bound unchanged, now with a locator and §7.3 on its *Needs:* line |

- Source locators checked against the text this round: 1 (Kamienny–Mazur 1995, §1, p. 84, on Numdam's copy).
- Computations this round: `log⁴ p` at six primes, the threshold `ab < 1.4351` at `p = 3`, the inequality `p > (p/(p − 1))⁴ log⁴ p` for all primes below `200000` with monotonicity beyond.
- Cross-roadmap citations of the changed sections: 4 rows, all resolved (three on main, one in this pull request's own supplier folder).
- Dependency check: `depcheck: 51 roadmaps, 186 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The worker's automatic checks all passed at this head.
- `Suggested.lean` is unchanged since `dd126cf`; it elaborates with 9 `sorry` warnings and nothing else.
- No change outside the two folders of the pull request. The title and description still describe the head: the changes since `dd126cf` add no section, target, supplier or declaration.
- Overlap check: read EisensteinIdealAndRationalTorsion, EllipticCurveModularityPartII, EllipticCurvePeriodsAndModularParametrizations, AdelicImagesAndModularCurves, EllipticCurveModularity (as in the previous review; the change touches no shared object); shared objects and owners as before: the winding element at prime level (EisensteinIdealAndRationalTorsion §4.1, cited), the winding quotient of the new part and rank zero for `A_f` (EllipticCurveModularityPartII §§6.0d–6.0e, cited), Mazur's theorem over `ℚ` (AdelicImagesAndModularCurves §6.4, cited).

Source independence: changed passages only; 1 passage compared with 1 source (Kamienny–Mazur 1995, the lemma of §1), none shared: the roadmap states a different, explicit bound with its own derivation; largest share DKSS, on 22 of the 34 Source lines; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Merel's uniform boundedness theorem (Merel 1996), Oesterlé's bound as proved by Derickx–Kamienny–Stein–Stoll (2023), Parent's effective bounds (1999) and the Kamienny–Mazur reduction (1995); this rests on the README's sources, read at their locators.

Scope: mainstream mathematics — Merel, Invent. Math. 124 (1996); Parent, J. reine angew. Math. 506 (1999); Derickx–Kamienny–Stein–Stoll, Algebra Number Theory 17 (2023); Kamienny–Mazur, Astérisque 228 (1995, read on Numdam). Other venues as the previous round verified them from publisher records; no author matches the pull request's.

## Not verifiable

- Unchanged from the previous review: Rebolledo, Merel 1996 and the further sources listed there were not read; the rank claims of §5.4 were not recomputed. None of them bears on the changed passages.

## Source issues

- none

## For the human reviewers

- §§5.3 and 5.4 rest on finite rank computations whose data are in no cited source: 85 matrices of size `d × (p − 1)` over `𝔽₃` and six `3 × 324` matrices over `𝔽₂` with the choices of `H` and `t₀`. DKSS Lemma 5.6 covers the same pairs by another computation.
- The proof of §4.4 is the roadmap's own ("the proof of record"): Parent's Lemme 5.3 states the constants `8` and `8√2` and attributes them to an unpublished computation of Oesterlé.
