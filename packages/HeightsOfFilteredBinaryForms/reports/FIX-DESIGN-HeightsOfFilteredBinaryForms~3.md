# FIX-DESIGN-HeightsOfFilteredBinaryForms~3

Repair of the design review `REV-DESIGN-HeightsOfFilteredBinaryForms~2`: one finding, two small corrections and one format note. I checked all four against the supplier ContinuousRankLatticesAndFiltrations at its open head, the cached AAC26 files and the README's own definitions. All four hold and are applied. Files changed: `packages/HeightsOfFilteredBinaryForms/design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — applied

6.2(e): `∫_0^1 J_g(𝔟; disc_(1,θ)(z)) dθ` → `∫_0^1 J_g(𝔟; disc_(1,0)(shift_θ(z))) dθ`. In the route of (b), the averaging step now uses w_θ = disc_(1,0)(shift_θ(z)), whose layer-cake correction is constant on each (n − 1, n]. The existence step no longer uses the shift law. There is a new negative-control Check, and the plan.json statement, API item and test are updated.

## F01 evidence

- ContinuousRankLatticesAndFiltrations §3.3(b) (open head) gives disc_(δ,θ) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x, so it rounds down. disc_(1,θ)(const_0) = const_(θ−1) for 0 < θ < 1, which averages to −rank 𝔟/2, but J_g(𝔟; 0) = 0.
- The source's form shifts first and then rounds with offset 0: AAC26 (SF/PullEqMul.lean) line 42–43, `(z.shift θ).discretize 1 0`.

## C01 (small correction) — applied

Route of 7.3(2): "d(Fr_f, G_f(z, R)) … G_f(z, R) does not depend on f" → "p^f·z_v has integer steps within p^f·R, so d(Fr_f, G_f(z, p^f·R)) … and G_f(z, p^f·R) = G_0(z, R) for every f by 7.2(b)". I added a sentence for the general form, G_(f+e)(z, p^e·R) = G_f(z, R). The route of 7.5 was already correct.

## C02 (small correction) — applied

1.2 source line: "SF/Frobenius.lean for the local-coefficient matrix, SF/PullEqFam.lean for (f)" → "SF/Frobenius.lean for the local-coefficient matrix and for (f)". The plan.json locator of 1.2 drops SF/PullEqFam.lean. The other citations of PullEqFam.lean (2.2, 2.3, 2.5, 6.5) are correct: they cite the truncation law of jets of families, the fibres and the pullbacks, which that file states.

## C02 evidence

AAC26 (SF/Frobenius.lean) line 46 defines the q-jet matrix as the truncation composed with the inverse of the symmetric-power matrix, which is 1.2(f). AAC26 (SF/PullEqFam.lean) lines 32–33 give the truncation law for `supportMemIdeal`, the jets of a saturated family, which is 2.3(c).

## N01 (format note) — applied

Dependencies: "4.6 uses 1.2 and 4.1–4.5" → "4.6 uses 1.2, 4.1, 4.4 and 4.5"; "6.7 uses 5.4 and 6.3–6.6" → "6.7 uses 5.4, 6.3, 6.5 and 6.6". These now match the Needs lines and the plan's prerequisites. A script sweep of all 42 Needs lines against the 42 Dependencies sentences finds no other mismatch.

## Checks run

- Dependency check (gate), after the edits:

      candidate: HeightsOfFilteredBinaryForms is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
      depcheck: 48 roadmaps, 166 edges, 0 problem(s)

  The output has no UPWARD and no CYCLE line.
- The tooling's `design.validate_plan` on the edited plan.json returns `[]`. `design_summary` gives "8 layers, 42 targets, 91 tests, 1 gap (1 for suppliers)": one test was added (6.2, shift before rounding). The gap is `product-filtrations`, owned as 6.1, as before.
- plan.json still round-trips through JSON with indent 1, so its format is unchanged.
- The scratch Needs/Dependencies sweep finds no mismatch after the edits. Before them it found exactly the two lines of N01.
- A design has no `Suggested.lean`, so there was no elaboration and no `#check` comparison.
- No source was fetched (the AAC26 files are cached), and no `needs-references.toml` was written.
- No new object was introduced, so ownership was not re-checked against open pull requests. The review's duplication audit stands.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.2(e), new form | z = const_c, c = n + r with 0 ≤ r < 1 | disc_(1,0)(shift_θ(const_c)) = const_⌊c+θ⌋; ∫_0^1 ⌊c + θ⌋ dθ = n(1 − r) + (n + 1)r = c; both sides c·rank 𝔟 | true | restated (F01) |
| 6.2(e), new form | 𝔟 = const S, z = 1_S | w_θ = 1_S for every θ ∈ [0, 1) (⌈b⌉ ≤ 0 → W, ⌈b⌉ = 1 → S, ⌈b⌉ ≥ 2 → 0); average ⟨1_S, 1_S⟩ = rank S = left side | true | — |
| 6.2(e), old form | z = 0; 𝔟 = const S, z = 1_S | ∫(θ − 1)·rank 𝔟 dθ = −rank 𝔟/2 ≠ 0; disc_(1,θ)(1_S) = shift_(θ−1)(1_S) gives rank S − rank S/2 ≠ rank S | false, off by rank 𝔟/2 | negative-control Check added |
| 6.2 route, averaging for each q | correction term on (n − 1, n] against [n − θ ≤ 0] | n ≤ 0: 1 = 1; n ≥ 1: 0 = [n − θ ≤ 0] = 0 for θ < 1; n − θ covers ℝ once | identity exact for each q | rewritten (F01) |
| 6.2 route, existence | z = W below −A, 0 above A; A = 1/2 | R = ⌈A⌉ + 1 = 2: w_θ(−2) = z_(−2−θ) = W, w_θ(3) = z_(3−θ) = 0; abs(t_q(w_θ)) ≤ (rank 𝔟)^(1/2)·d(w_θ, 0) with t_q(0) = 0 | domination holds | shift law dropped |
| 6.2(f) via new (e) | unit window z (W at a, 0 above a + 1) | w_θ has one intermediate level, at m + 1 with m = ⌊a + θ⌋, so equality holds for each θ; ⟨1_F, ·⟩ = J_g(const F; ·) satisfies (e) | (f) still follows | none |
| 7.3(2) route | z = const_1, R = 1, p = 2, f = 1 | 2·const_1 = const_2 is W at 2 = R + 1, so it has no integer steps within 1, but it has them within 2 = p^f·R; G_1(z, 2) = G_0(z, 1) by 7.2(b) | the radius must grow | restated (C01) |
| 7.3(2), general form | p^f·z_v within R, then p^(f+e)·z_v | (p^e·y)_(p^e·R+1) = y_(R+p^(−e)) = y_(R+1) = 0 and (p^e·y)_(−p^e·R) = y_(−R) = W | within p^e·R | sentence added |
| 1.2(f) locator | Frobenius.lean line 46; PullEqFam.lean lines 32–33 | jet matrix = truncation composed with the inverse local-coefficient matrix; family truncation law = 2.3(c) | (f) is in Frobenius.lean | locator (C02) |
| Dependencies of 4.6 and 6.7 | Needs lines and plan prerequisites | 4.6: {1.2, 4.1, 4.4, 4.5}; 6.7: {5.4, 6.3, 6.5, 6.6}; all 42 sections agree | consistent | N01 |

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | ContinuousRankLatticesAndFiltrations §8.1(b) | yes (open head) | yes | M(1_S, x) = ∫ (val(S ⊓ x_a) − [a ≤ 0]·val(S)) da; already on the 6.2 Needs line |
| 6.2, Checks | ContinuousRankLatticesAndFiltrations §3.3(b) | yes (open head) | yes | disc_(δ,θ) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x and shift_c = (s ↦ s + c)∘x; already on the Needs line (§3.3) |

## For the maintainer

- No section id, Lean name, heading or Needs edge changed, so citations from other roadmaps are unaffected.
- The review refers to F01 once as "R01" (in its sampled-sources list for 6.2). It is the same finding.
- The review's `## For the human reviewers` section (licence of AAC26, unmerged suppliers) was not acted on, as the brief requires.
