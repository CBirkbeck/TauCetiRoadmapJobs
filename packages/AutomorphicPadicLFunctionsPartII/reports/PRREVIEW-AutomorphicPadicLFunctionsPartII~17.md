# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 56 lines changed since `6355df4`. The README change replaces the supplier gap for rank-one Hecke motives by citations of the new PeriodsAndSpecialValues §PS.1.9, in six places; that section exists at this head, uses the same ideal infinity-type convention (χ((λ)) = λ^(β−α)) and states every item §5.9 takes from it. There is no finding. One small correction (the criticality hypothesis of §5.9 is now a consequence of the cited sections) and two carried format notes, none blocking. Nothing is left for a human to decide.

## C01 — With §PS.1.9 cited, the criticality that §5.9 assumes follows from the hypotheses on χ

§5.9 (lines 852–854) and the summary (line 13) keep "criticality of Res_(L/ℚ) M(χ)" as a separate hypothesis: "The criticality of the restricted motive is an explicit assumption." While the motive was a requested object this was the only way to say it. Now PS.1.9 gives H_σ(M(χ)) the Hodge type (μ(σ), μ(c∘σ)) and the Betti realization of the restriction as ⊕_σ H_σ, so for μ = β−α with α ≥ 1 on Σ and β ≥ 0 on barΣ the Hodge pairs are (−α_σ, β_barσ) and their transposes; −α_σ ≤ −1 < 0 ≤ β_barσ, there is no diagonal block, and the criterion of PS.1.3 (p < m ≤ q for each off-diagonal pair) holds at m = 0. A reader is led to think an extra condition on χ is being imposed. For χ((λ)) = λ⁻⁴ over ℚ(i) the types are (−4, 0) and (0, −4) and the critical integers −3, …, 0, as the last Check of PS.1.9 says.

It would be enough to say in §5.9 that 0 is critical for the restricted motive by PS.1.9 and PS.1.3 when χ is critical for Σ, or to keep the hypothesis and say that it holds for such χ. The description's clause "the criticality of the restricted motive stays an explicit hypothesis of §5.9" would follow whichever is chosen.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` more than once and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in §6.1 and §7.3

§7.3 (line 1057) cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72. §6.1 (line 884) cites "Propositions 5.4–5.6"; 5.5 is a Lemma: "Proposition 5.4, Lemma 5.5 and Proposition 5.6" would be exact.

## Previous findings

The previous review (this pull request at `6355df4`) had no finding. Its remarks against this head:

- C01 (`gap:hecke-motive-periods`) — repaired: line 854 reads "The Hecke motive M(χ), its restriction of scalars and their realizations are those of PeriodsAndSpecialValues PS.1.9, whose ideal infinity type is β−α"; no gap token or "must provide" line remains. The repair leaves C01 above.
- N01 (repeated Dependencies entries) — not repaired: lines 874 and 1262 keep the repeated entries. Carried as N01.
- N02 (two locator slips) — not repaired: lines 884 and 1057 unchanged. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §5.9, line 854: the motive is that of PS.1.9 "whose ideal infinity type is β−α" | L=E=ℚ(i), χ((λ))=λ⁻⁴ | Here μ=β−α=−4σ (α=4, β=0); PS.1.9: χ((a))=∏σ(a)^μ(σ), μ(σ)=−4, μ(c∘σ)=0 | Same convention; none |
| §5.9: criticality of Res M(χ) in the sense of PS.1.3 | same χ; general α≥1, β≥0 | Hodge types (−4,0),(0,−4); p<m≤q gives −3..0, contains 0; general: −α_σ<0≤β_barσ | Holds automatically; C01 |
| §5.9 Check on the conjugate embedding | χ′((λ))=barλ⁻⁴ | μ′(σ)=0, μ′(barσ)=−4: on Σ={σ} α=0, not critical for Σ; Hodge type at σ (0,−4) | Agrees with PS.1.9's types; none |
| Contract (line 1387): norm-pullback comparison from PS.1.9 | L/K, μ=N*(β₀−α₀) of §5.8 | PS.1.9: χ∘N_(F′/F) has type σ′↦μ(σ′\|_F); §5.8 and the Tau Ceti `baseChange`: exponent at τ is that at τ\|_K | Equal; none |
| Contract: Tate-twist and Frobenius direction | χ=N⁻¹ over ℚ, v=2, ℓ=5 | PS.1.9: M(N⁻¹)=ℚ(1), geometric Frobenius 1/2; §AG2.0.4: r=ε₅, ε₅(Frob_geom)=1/2; §8.3 character r⁻¹ gives χ(v)=1/2 at arithmetic Frobenius | Consistent across §5.9, §8.3, PS.1.9; none |
| §5.9 period formula against the cited motive | χ((λ))=λ⁻⁴, K=L=ℚ(i) | Formula: (2πi)⁰Ω₀⁴; M(χ)=(h¹(C)^∨)^⊗4 by PS.1.9 tensor and dual, line period Ω⁴ mod Qbar×; L(χ,0)=Σλ⁻⁴ ∼ ϖ⁴ | Consistent; none |

The rows for the statements this change does not touch stand as in the previous review, of `6355df4`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 (hypothesis sentence and *Needs:*) | PeriodsAndSpecialValues PS.1.9 | yes, at this head (the pull request adds it at the end of Layer PS.1) | yes | any number field F, coefficients E; M(χ), realizations, Hodge types, Res to ℚ, tensor, Tate, finite-order and norm-pullback identities, h¹(A)=M(ψ_A) |
| §5.9 | PeriodsAndSpecialValues PS.0.4 | yes | yes | plus period, defined when I⁺ is an isomorphism; PS.1.9 says PS.0.1–PS.0.4 apply to Res M(χ) |
| §5.9 | PeriodsAndSpecialValues PS.1.3 | yes | yes | critical integers by Hodge blocks |
| Layer 5 Dependencies | PeriodsAndSpecialValues PS.0.4, PS.1.3, PS.1.9 | yes | yes | same three sections as §5.9 |
| Scope and ownership | PeriodsAndSpecialValues PS.0.4, PS.1.3, PS.1.9 | yes | yes | ownership sentence; no other roadmap, open or on `main`, states Hecke motives |
| Exact supplier contracts, From PeriodsAndSpecialValues | PS.0.4, PS.1.3, PS.1.9 | yes | yes | each listed comparison is a bullet of PS.1.9 |

- Change since `6355df4`: six README passages (summary, §5.9 hypothesis, §5.9 *Needs:*, Layer 5 Dependencies, Scope and ownership, the PeriodsAndSpecialValues contract, whose "must provide" line is gone); `PROGRESS.md` and `STATUS.md` are generated reports taken from `main`. No heading, layer, item or Lean declaration changed; against the base: 22 lines, 0 layers removed, retitled or added.
- Seeded sample: none of the fifteen targets lies in a changed passage (§5.9 is not among them); no source locator was added or changed.
- Cross-roadmap citations resolved: 6 rows above; the citation resolver lists none as unresolved. PeriodsAndSpecialValues is on `main` and earlier in the merge order.
- Library declarations opened at the pin: none touched by the change. The docstring line of `Suggested.lean` on the weak Deligne relation ("Hecke motives and determinant periods are missing") is about the pinned libraries and still holds.
- Dependency check output: `depcheck: 24 roadmaps, 111 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed; no inherited gap remains.
- Title and description against this head: the paragraph for this folder names the four §AG2.0.4 citations and the six places that cite §PS.1.9, and each is as the head has it; no section, headline or declaration is removed; no supplier is added or dropped (PeriodsAndSpecialValues was already one).

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; Hecke motives of algebraic Hecke characters are owned by PeriodsAndSpecialValues §PS.1.9 alone and cited here. The one other open pull request that changes this README merges cleanly with this one.

Source independence: changed passages only; the changed passages are supplier citations with no source wording, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read in an earlier review.

## Not verifiable

- The description's counts for the whole pull request and its entries for other folders were not recounted; the quoted description is cut after the paragraph on SurfaceGroupCharacterVarieties, and the rest was not read.
- The content of §PS.1.9 beyond what §5.9 uses (its construction, its uniqueness proof and its source locators) belongs to the review of PeriodsAndSpecialValues and was not checked against sources here.

## Source issues

- none

## For the human reviewers

- none
