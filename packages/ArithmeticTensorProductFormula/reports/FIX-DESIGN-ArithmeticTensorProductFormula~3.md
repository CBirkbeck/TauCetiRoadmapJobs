# Repair of REV-DESIGN-ArithmeticTensorProductFormula~2 (round 3)

The review had four findings (F01–F04), no small corrections and no format notes. I checked each one against OAI26lib at commit 25d68c0 and against the roadmap's own definitions. All four are correct and all four were applied. The same omissions were repaired at four more places (plan targets 8.2, 9.3, 10.1 and 10.3, the README's 10.1 and 10.3(3), and the route of 13.1). Files changed: `packages/ArithmeticTensorProductFormula/design/README.md` and `design/plan.json`. `sources.toml` is unchanged: the only file newly read, HeckeWeil/Prism/Wire/Packets.lean, is in the Wire folder that the OAI26lib locator already names.

## F01 (P2) — applied

10.4, old: "for features seen only in a finite u ∋ 0 with w(u) > 0, e^(P̂(F ⊕ G)/w(u)) = …". New: F and G seen only in u, "form their multiplexed sum tagged at that same u", e^(P̂(F ⊕_u G)/w(u)) = …. The route now says the points that see the side are exactly u. A Check "The tag is u" was added. Plan 10.4: statement, hypotheses and test "tag" updated.

## Evidence for F01, and the other places repaired

OAI26lib HeckeWeil/Prism/Sale/Mux.lean, `mass_mux {F G} {u} (hu : 0 ∈ u) (pos : 0 < width u) (hf : F.Local u) (hg : G.Local u)`, with conclusion about `F.mux G u` (extraction lines 48–51). The tag argument of `mux` is the same `u`. HeckeWeil/Prism/Mux.lean, `mux … (t : Finset S)` uses `panels G (insert 0 t)`, and `lamps = F.v.supp ∪ G.v.supp ∪ s` (extraction lines 27–28, 119–125). So under the hypotheses, the points that see the side are supp F ∪ supp G ∪ {0} ∪ u = u, which is the block family on u of 4.3(f).

Recomputed at any nonarchimedean tariff, for F = G = pure(1) and u = {0, e} with ‖e‖ = 1:
- w(u) = 1 by 1.3, and P̂(pure 1) = 0, so the right side is e^0 + e^0 = 2.
- Tagged at u: F ⊕_u G is GHZ_u(0) on two words. Its price is soft_1(0, 0) = ln 2 ≈ 0.693147, and e^(ln 2) = 2. The equation holds.
- Tagged at ∅: only 0 sees the side. The sum is an atom at 0 with two words of score 0 and value 1, so its price is 0 − ω(1) = 0 by 10.3(1), and e^0 = 1 ≠ 2. That sum also has support {0} ⊆ u, so the hypotheses do not exclude it.

Since this holds at every nonarchimedean tariff, the Check says "any nonarchimedean tariff" rather than the cold one.

Same pattern repaired:
- README 10.1: the tag is now "a finite set t ⊆ Site", as in the source's `Finset`. With an infinite t the view would be nontrivial at infinitely many points, which 3.1 forbids.
- Plan 10.1: the API entry `Feature.mux` now states the tag.
- README 13.1, route step 3: the combined feature is "tagged at a finite set u that contains 0 and the hub and in which both are seen", so that 10.4 applies, with e^(P̂/w(u)). This follows HeckeWeil/Prism/Wire/Packets.lean: `duplex` is `mux … (v.grid J)` (extraction line 121), with `zero_grid`, `hub_grid`, `rest_local` and `flash_local` (lines 129–176), and `mass_mux P (v.zero_grid J) pos …` (line 309).

## F02 (P2) — applied

Plan 1.4, old: "if ‖x‖ ≤ R on finite S then w(S) ≤ 4R and w(S ∪ {y}) ≤ ‖y‖ + 4R". New: "if R ≥ 0 and ‖x‖ ≤ R on finite S then … for every y ∈ Site". Hypotheses added: "S nonempty (for the hub limit)" and "R ≥ 0 (for the ball bounds)". The API entries `width_le_four_mul` and `width_insert_le` now start "R ≥ 0 and …". A non-example test was added. The README already had R ≥ 0.

## Evidence for F02

OAI26lib HeckeWeil/T/WidthAPI.lean, `width_ball {s} {R} (h : 0 ≤ R)` and `width_insert_ball … (h : 0 ≤ R)` (extraction lines 62–66). For S = ∅, R = −1 and y = 0, the hypothesis on S is vacuous. But w(∅) = 0 is not ≤ −4, and w({0}) = 0 is not ≤ ‖0‖ + 4·(−1) = −4. At R = 0 both bounds read 0 ≤ 0. For nonempty S the hypothesis ‖x‖ ≤ R already forces R ≥ 0, so the empty case is the only one the new hypothesis affects.

## F03 (P2) — applied

Plan 9.4, old: "squares of PL integrable". New: "squares of PL functions integrable, of bounded ones when s = 0". Hypotheses added: "(q, s, τ) in scope" and "f bounded when s = 0". A non-example test was added. README 9.4 gained the Check "Boundedness is needed at s = 0". Plan 9.3(d) was repaired for the same pattern (below).

## Evidence for F03, and the other places repaired

OAI26lib HeckeWeil/Prism/KernelAPI.lean, `spectrum_integrable {q s τ} (h : scope q s τ) (f : PL ℝ) (hf : s = 0 → ∃ C, ∀ x, |f x| ≤ C)` (extraction lines 46–48), and `spectrum_star` with density 1/(2((x² + τ²)^(3/2))) (lines 50–52).

Recomputed at q = s = 0 and τ = 1, for f(x) = x: ∫_(−M)^M x²/(2(x² + 1)^(3/2)) dx = asinh(M) − M/√(1 + M²). This is 0.174267 at M = 1, 2.003186 at M = 10 and 4.298392 at M = 100; a midpoint quadrature at M = 10 gives 2.003186. It grows like ln(2M). For f = 1 the integral is the mass 1 = τ^(−2). In scope, s = 0 occurs only with q = 0 and τ > 0 (README 9.1), and that density has tail about 1/(2|x|³), so x² is not integrable against it.

Same pattern: plan 9.3, old "(d) integrability of 1 + ‖x‖ and of PL functions". New: "(d) integrability of 1 + ‖x‖ for B_q on {‖x‖ ≥ r} (r > 0) and on Site (q ≥ 1), and of f ∈ PL vanishing near 0, or of every f ∈ PL when q ≥ 1". The API entry `integrable_PL_boseMeasure` now says "f ∈ PL is B_q-integrable if f vanishes near 0 or q ≥ 1". This is README 9.3(d) and `bose_integrableOn`, `bose_integrable (hq : 0 < q)`, `bose_PL0 (hz : f =ᶠ[𝓝 0] 0)` and `bose_PL (hq : 0 < q)` (KernelAPI extraction lines 39–43). Without the conditions, the plan claimed integrability of ⟨e, x⟩⁺ against B_0, which is infinite (README 9.5, Checks: β(r)·r³ ~ 1/(πr) near 0).

Same pattern, plan 8.2: old "For a label seen at 0 and weights q". New: g confined to s₀, l seen at 0 on the support with g full on each class, and q(l(x)) > 0 for every row x with Σ_x q(l(x)) = 1, as README 8.2 states. The hypothesis was also added to the list. Without the normalisation the upper bound fails. With one class and q ≡ 1, φ_J = 0, so fee(g, J, 0) − (J + c_C)·ln|R| → v while M = |R|·v. Hence fee − M → ∞ for |R| ≥ 2.

Same pattern, 10.3(3). README: "its values are Σ_(i∈I) φ_i" → "… over a finite set I", as in `sale_sum_le {I} [Fintype I] {u} (hu : u.Nonempty) (supp : F.v.supp ⊆ u)` (HeckeWeil/Prism/FeatureAPI.lean, extraction lines 84–87). Plan 10.3: the statement of (3) now carries the support in a nonempty finite u and the finite I.

## F04 (P2) — applied

README 10.3 Check, old: "P̂(atom_p(s, φ)) is the largest score at a word of nonzero value". New: "the supremum, in [−∞, ∞], of the scores at words of nonzero value. It need not be attained: for words n ∈ ℕ with values 1 and scores −1/(n + 1), P̂ = 0, while every word has a negative score." Plan 10.3, test "cold atoms": the same change.

## Evidence for F04

OAI26lib HeckeWeil/Prism/FeatureAPI.lean, `sale_atom … : sale P (.atom a s f) = ⨆ i : {i // f i ≠ 0}, (s i − shade T (f i))` (extraction lines 72–73), a supremum in `EReal`. The example is a valid feature: atom_p sees everything at p, so it separates and every real function is a score (3.2). Its finite boxes are the finite sets of words. At the cold tariff ω(1) = 0, so the price of the first N words is max_(n<N) −1/(n + 1) = −1/N, and the supremum over N is 0, attained at no word. Other cases: all values 0 gives the empty supremum −∞, in agreement with 10.3(1); scores n give +∞. The other "maximum" statements of the roadmap (3.3, 4.1(b), the face Check of 4.2) concern scored prices of finite word sets, where the maximum is attained. They are unchanged.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 10.4 multiplexed sum, tag u | F = G = pure(1), u = {0, e}, ‖e‖ = 1 | LHS e^(ln 2) = 2; RHS 1 + 1 = 2 | holds | statement now tags at u |
| 10.4, wrong tag ∅ | same F, G, u | LHS e^0 = 1; RHS 2 | fails, so the tag is necessary | Check "The tag is u" |
| 10.4, wrong tag t ⊋ u | t = u ∪ {e′}, w(t) > w(u) | LHS 2^(w(t)/w(u)) > 2; RHS 2 | fails; the sum is also not seen only in u | covered by "tagged at u" |
| 10.4, zero side | G with all values 0, F arbitrary | P̂(G) = −∞, e^(−∞) = 0; P̂(F ⊕_u G) = P̂(F) by matching along the inclusion of X | holds | none |
| 10.4, two atoms at 0 | scores a, b, values 1, u = {0, e} | block family: e^(soft_1(a, b)) = e^a + e^b | holds | none |
| 10.4, w(u) = 0 | u = {0} | division by w(u) = 0; the sum is an atom, of price max(P̂F, P̂G) = soft_0 | excluded by w(u) > 0 | none |
| 10.3 Check, cold atoms | finite (0, 3), values (1, 1); all values 0; s_n = −1/(n + 1); s_n = n | 3 = max; −∞; 0, not attained; +∞ | supremum correct, "largest" false | Check rewritten |
| 10.3(3), finite I | I = ∅; \|I\| = 1; GHZ_u(0), \|I\| = 2, W(u) = 1 | −∞ ≤ anything; P̂F ≤ P̂F + 0; ln 2 = 0 + ln 2 | holds | "over a finite set I" |
| 1.4 ball bounds | S = ∅, R = −1, y = 0; R = 0; S = {x}, ‖x‖ = R = 1 | 0 ≤ −4 false; 0 ≤ 0; 0 ≤ 4 and 0 ≤ ‖y‖ + 4 | R ≥ 0 needed only for empty S | plan statement, API, test |
| 9.4 squares, s = 0 | q = s = 0, τ = 1; f = x, f = 1 | 0.174267, 2.003186, 4.298392 → ∞; mass 1 | boundedness needed | plan statement, hypotheses, test; README Check |
| 9.3(d) plan | q = 0, f = ⟨e, x⟩⁺; q = 2, same f; q = 0, 1 + ‖x‖ on Site; q = 1 | ∞; ln Z_2(0) = ln 2 ≈ 0.693147; ∫ r²·r^(−4) dr diverges at 0; B_1 = 0 | conditions needed | plan statement, API |
| 8.2 plan weights | one class, q ≡ 1/\|R\|; one class, q ≡ 1, \|R\| = 2 | M = v ≤ fee, fee → v; fee − M ~ (J + c_C)·ln 2 → ∞ | normalisation needed | plan statement, hypotheses |
| 13.1 route step 3 | the source's `duplex` | tag `v.grid J`, with 0 and the hub in it and both sides local there | consistent with 10.4 | route sentence |

All the Checks of 10.3, 10.4, 9.4 and 1.4 were re-evaluated against their sections. "The sum bound is attained" (GHZ_u(0), ln|I|) still holds with finite I. The far-hub and 4R Checks of 1.4 do not involve R < 0. The lens Checks of 9.4 use f = 1 or masses only.

## Checks run

Dependency check:

```text
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 4bf5c7354adb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Lean: this design package has no `Suggested.lean`, so there was nothing to elaborate and no `#check` audit to run.

## For the maintainer

- No Lean name, section number or layer changed. No `*Needs:*` line changed, so no new cross-roadmap citation was added and no supplier addition was made.
- The changed sections (9.4, 10.1, 10.3, 10.4 and 13.1) cite no other roadmap. 1.4 and 8.2 changed only in `plan.json`, and their citations are unchanged.
- No new construction was introduced, so no ownership question arises. Every change restores a hypothesis or a tag that the source and the README already used.
- The previous review's notation "F ⊕ G" now reads F ⊕_u G in 10.4. No other roadmap cites this roadmap's 10.4.
