Triage (claude) of REPORT-MonteCarloMultilevelAndSDESchemes~2 at 70ec738
Verdict: rejected

## Evidence

**What the roadmap asserts.** The anchor is in the route of the second bullet of §2.4 (Layer 2) of
`TauCetiRoadmap/MonteCarloMultilevelAndSDESchemes/README.md`. It is not a target statement. The
bullet's hypothesis, as the README writes it, is the real inequality E ‖S − Sₗ‖² ≤ c 2⁻ˡ, and the
route says that under it the first bullet (E (φ(Sₗ) − φ(Sₖ))² ≤ K² (√(c hₗ) + √(c hₖ))²) gives
α = ½ and V l ≤ K² c (1 + √2)² 2⁻ˡ. The next sentence treats the level-0 term separately, so the
variance bound is for l ≥ 1. The diff of the README between the reporter's commit `d5679ba88256`
and main `70ec738` does not touch §2.4, so the anchor is read as the reporter read it.

**The anchor is right as written.** Checked by hand:

- The left side of the README's hypothesis is a nonnegative real number, so the hypothesis itself
  forces c 2⁻ˡ ≥ 0, that is c ≥ 0. No hypothesis is missing: a negative c is not admissible data
  for the README's statement.
- For c ≥ 0 and l ≥ 1, with hₗ = 2⁻ˡ and hₗ₋₁ = 2 · 2⁻ˡ, the first bullet gives
  E (φ(Sₗ) − φ(Sₗ₋₁))² ≤ K² (√(c 2⁻ˡ) + √(2 c 2⁻ˡ))² = K² c (1 + √2)² 2⁻ˡ, and the variance V l
  is at most this second moment. The bias bound K √(c 2⁻ˡ) = K √c · 2^(−l/2) is α = ½. So the
  displayed bound, β = 1, and the appeal to §2.3 (β = γ = 1, α = ½ = ½ min(β, γ)) are correct.

**Where the reporter's counterexample lives.** The counterexample (c = −1, K = 1, φ the identity
on ℝ, Sₗ = S) is correct arithmetic: V l = 0 and K² c (1 + √2)² 2⁻ˡ < 0. But it does not satisfy
the README's hypothesis (0 ≤ −2⁻ˡ is false). It satisfies only the encoding of that hypothesis in
`TauCetiRoadmap/MonteCarloMultilevelAndSDESchemes/Suggested.lean`
(`exists_multilevel_sampleBudget_of_meanSquare_halving`), where `c : ℝ` carries no sign condition
and the right side is `ENNReal.ofReal (c * 2 ^ (-(l : ℝ)))`, which truncates a negative bound to 0.
That pin is a total encoding of the README's statement. It admits one extra, degenerate case
(c < 0, in which S = Sₗ almost everywhere for every l) and its conclusion is true there too:
the bias is 0 and V l = 0 for l ≥ 1, so the hypotheses of §2.3 hold with c₁ = 0 and c₂ = V 0.
The pin itself is therefore neither false nor unprovable, and the report does not claim it is.
From the reporter I take only that the pinned conclusion was proved as stated (the body of
https://github.com/TauCetiProject/TauCeti/pull/55995, read as data, lists
`TauCeti.exists_multilevel_sampleBudget_of_meanSquare_halving` with the "pinned conclusion" and
the auxiliary `LipschitzWith.integral_succ_sub_sq_le` with constant K² (√c)² (1 + √2)²). I did not
rest the verdict on that name: the argument above is my own.

**Why this is not `confirmed`.** The auxiliary lemma's constant K² (√c)² (1 + √2)² equals the
README's K² c (1 + √2)² for every c the README's hypothesis allows. The difference appears only
for the junk values of the Lean encoding (real square root and `ENNReal.ofReal` of a negative
number). A route is a proof sketch in the README's mathematics; it is not required to track the
truncation conventions of the pin, and the README's own first bullet already writes √(c hₗ),
which a formalization reads with the same convention. A person revising §2.4 for another reason
may add "(c ≥ 0, which the hypothesis forces; in the pinned form a negative c makes S = Sₗ almost
everywhere and every bound is 0)" to the route; this is a clarification, not a correction, and
nothing in the README or in `Suggested.lean` needs to change for correctness.
