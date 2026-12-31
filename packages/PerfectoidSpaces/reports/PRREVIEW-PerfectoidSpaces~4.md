# Review of PerfectoidSpaces (pull request #10624 at 016903d)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `0c7c5a9`. The corrected P1.25 and `isPerfectoidTateRing_iff_integral` were recomputed independently: the example `(∏_n 𝒪_{ℂ_p})[1/t]`, `t = (p^n)_n`, refutes the converse as `main` and [BMS] Lemma 3.20 state it; the added hypothesis (a pseudo-uniformizer `ϖ ∈ R⁺` of `R` with `ϖ^p | p` in `R⁺`) is supplied by the forward direction, so the statement remains an equivalence; the written-out converse holds step by step; and each use of the converse that was read has such a `ϖ`. There are no findings; one small correction (a step of the new route whose provider is not on the needs line) and three format notes on untouched text do not block, and nothing is left for a human to decide.

## C01 — The route of P1.25's converse uses "every element of `R⁺/pϖR⁺` is a `p`-th power", which no section on its needs line states under the converse's hypotheses

An implementer who follows the needs line finds this step only in *frobenius-surjective-on-plus-ring* (a) (P1.17, line 4002), whose hypothesis is that `R` is a perfectoid Tate ring: the conclusion of the converse. P1.24 states the unit multiple with compatible roots and bijectivity of `R⁺/π → R⁺/π^p`, not this step. The step is [BMS] Lemma 3.9, (ii) ⇒ (i), for the element `ϖ` of the `ϖ`-adically complete ring `R⁺` (completeness by *integral-elements-adically-complete*, `R` being uniform by the preceding sentence). It also follows in one line from surjectivity of Frobenius on `R⁺/p`: with `p = ϖ^p u`, `a = b^p + pc`, `c ≡ d^p` and `u ≡ f^p` modulo `p`, one gets `a ≡ b^p + (ϖfd)^p ≡ (b + ϖfd)^p` modulo `pϖR⁺`, since `p·ϖ^p` and every middle binomial term lie in `pϖR⁺`. The smallest repair puts the locator at the step (line 4483): "every element of `R⁺/pϖR⁺` is a `p`-th power ([BMS] Lemma 3.9 for `ϖ`, `R⁺` being `ϖ`-adically complete by *integral-elements-adically-complete*)".

## N01 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, line 20, imports another roadmap's module

The import is `TauCetiRoadmap.AdicSpacesPartII.Suggested`; a `Suggested.lean` imports Mathlib and Tau Ceti modules only. This pull request changes no import. For a separate pull request.

## N02 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/Suggested.lean`, `letI`/`haveI` inside the signatures of nine theorems

`fontaineWintenberger_nonempty`, `isPerfectoidTateRing_rationalLocalization`, `isSousperfectoid_ratLoc`, `isUniform_ratLoc`, and `IsSousperfectoid.finiteEtale`, `.of_finiteEtale`, `.of_finite_padic`, `.of_etale`, `.exists_fibreProduct_etale`. Instance binders or named instances would make those hypotheses visible in the statements. For a separate pull request.

## N03 — Untouched text: `TauCetiRoadmap/PerfectoidSpaces/README.md`, four anchor lines are the target of no link

No README in the tree at this head links to `p1-1`, `p1-30`, `p2-3` or `p6-17`; the other anchor lines are link targets. For a separate pull request.

## Earlier findings

The previous review read this same head and had no finding. Its small correction C01 (the step "every element of `R⁺/pϖR⁺` is a `p`-th power … so for `x ∈ R°`", line 4483) is not repaired, the head being unchanged; it is C01 above and does not block. Its format notes N01–N03 lie in untouched text, still hold, and are N01–N03 above.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| P1.25 converse with the `ϖ` hypothesis | `ℂ_p ⊇ 𝒪_{ℂ_p}`; `K × K♭`; `pR = 0`; `R = 0`; `ℚ_p ⊇ ℤ_p` | `ϖ = p^{1/p}`; `(ϖ_K, ϖ♭)`, `(ϖ_K^p, 0) ∣ (p, 0)`; `ϖ^p ∣ 0` always; `ϖ = 0` unit of `0`; `ℤ_p` not integral perfectoid | both sides agree | none |
| P1.25 forward, added clause | perfectoid `R`, arbitrary `R⁺` | `p = ϖ^p u`, `ϖ = ϖ'^p·unit`: `p = ϖ'^p·(ϖ'^{p²−p}·unit·u)`, cofactor topologically nilpotent, so in `R⁺`; P1.17(b) states it | still an equivalence | none |
| Example `A = ∏_{n≥1} 𝒪_{ℂ_p}`, `t = (p^n)`: hypotheses | completeness; `R°`; integral perfectoid | `A/t^m = ∏ 𝒪/p^{nm}`, limit `= A`; `x^m ∈ t^{−N}A ∀m` gives `v(x_n) ≥ −nN/m → 0`, so `R° = A`; `π = p^{1/p}`; Frobenius onto `∏ 𝒪/p`; `ker θ = (ξ)_n·∏W(𝒪♭)` | as stated | none |
| Example: `R` not perfectoid | `ϖ = (ϖ_n) ∈ A`, `ϖ^p ∣ p`, `ϖ^k ∈ tA` | `p·v(ϖ_n) ≤ 1` and `k·v(ϖ_n) ≥ n` give `n ≤ k/p` for all `n` | contradiction, as stated | none |
| "`p` is a unit, not topologically nilpotent" | the example | `p^{−1} = (p^{−1})_n`, `v = −1 ≥ −n`, in `t^{−1}A`; `p^k ∈ tA` iff `k ≥ n ∀n`: never | true | none |
| "`p ∈ ϖ^pR°` is topologically nilpotent" in perfectoid `R` | `p = ϖ^p u`, `u ∈ R°` | `p^k = ϖ^{pk}u^k`, `{u^k}` bounded, `ϖ^{pk} → 0` | true | none |
| Uniformity sentence | bounded open integrally closed `R⁺` | `ϖR° ⊆ R°° ⊆ R⁺`, so `R° ⊆ ϖ^{−1}R⁺` bounded; conversely `R⁺ ⊆ R°` bounded when `R` uniform | true | none |
| Route: unit multiple with `p`-th root | [BMS] Lemma 3.9 "moreover", `S = R⁺`, `π = ϖ` | needs `ϖ`-adic completeness (P1.2, `R` uniform) and Frobenius onto `R⁺/p`; `uϖ` still a pseudo-uniformizer with `(uϖ)^p ∣ p` | holds | none |
| Route: `R⁺/pϖR⁺` | `p = 2`, general `p` | `a ≡ (b + ϖfd)^p` mod `pϖ`; `p = 2`: cross term `2bϖfd ∈ 2ϖR⁺` | holds; provider not on needs line | C01 |
| Route: lift to `R°` | `x ∈ R°`, `ϖ = ϖ_1^p` | `ϖx = y^p + pϖz`; `(y/ϖ_1)^p = x − pz ∈ R°`; `R°` integrally closed; `x ≡ (y/ϖ_1)^p` mod `pR°` | Frobenius onto `R°/p`; P1.1's criterion closes | none |
| "`π` need not be a unit of `R`" | `K × K♭`, `π = (π_K, 0)`; perfect `𝔽_p`-algebra, `π = 0` | zero divisor; `(π_K^p, 0) ∣ p = (p, 0)`; `K♭°` complete for the zero ideal | true | none |
| [BMS] Lemma 3.20, last step of proof | `π_0 = t` in the example | `θ([π♭^{1/p^m}]) = unit·(p^{n/p^m})_n`; `p`-th power divides `p` iff `n ≤ p^{m−1} ∀n`: for no `m` | source error | Source issues |
| `isPerfectoidTateRing_iff_integral` | elaboration; one-tactic probe (`simp`, `rfl`, `infer_instance`, `Iff.rfl`); `R = 0` | type: `IsPerfectoidTateRing p R ↔ Huber.IsBounded ↑P.plus ∧ IsIntegralPerfectoid p ↥P.plus ∧ ∃ ϖ, IsPseudoUniformizer ↑ϖ ∧ ϖ ^ p ∣ ↑p`; eight instance binders kept; probe leaves the goal | equals the README; not padding | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| P1.25 | P1.1 | yes | yes | definition and the criterion by Frobenius on `R°/p` for uniform `R` |
| P1.25 | P1.24 | yes | partly | unit multiple with compatible roots; not the `R⁺/pϖ` step (C01) |
| P1.25 | *perfectoid-tate-ring-from-integral-perfectoid* (P1.20) | yes | yes | comparison sentence |
| P1.25 | *frobenius-surjective-on-plus-ring* (P1.17) | yes | yes | (b) gives `ϖ ∈ R⁺`, `ϖ^p ∣ p` in `R⁺`, in the forward direction |
| P1.25 | *integral-elements-adically-complete* (P1.2) | yes | yes | `ϖ`-adic completeness of `R⁺` for uniform `R` |

The changed section cites no other roadmap; the rows above are this roadmap's own sections.

Downstream use: `isPerfectoidTateRing_iff_integral`, 6 clauses: complete Hausdorff Tate `R` → Tau Ceti `IsTateRing`, Mathlib `CompleteSpace`, `T2Space`; `R⁺` → Tau Ceti `Huber.Pair`; bounded → Tau Ceti `Huber.IsBounded`; integral perfectoid → P1.24 `IsIntegralPerfectoid`; `ϖ` → Tau Ceti `IsPseudoUniformizer`, divisibility in `P.plus`; perfectoid → P1.1 `IsPerfectoidTateRing`.

Overlap check: read AdicEtaleGeometry, PerfectoidTowers, DiamondsAndVStacks and PerfectoidQuotientsPartII on main for the integral/Tate comparison; nothing shared: none states it, they cite P1.24 or P1.25. The two other open pull requests that touch this folder merge cleanly with this one.

- Source locators checked against the text (arXiv v3): [BMS] Definition 3.5 (p. 21), Lemma 3.9 (p. 22), Lemma 3.10(ii) (p. 22), Lemma 3.20 with the text before it and its proof (pp. 26–27): 4 of 4 as cited.
- Library declarations opened at the pin: Tau Ceti `IsPseudoUniformizer` and `IsTateRing` (RingTheory/Huber/Basic.lean), `Pair` (RingTheory/Huber/Pair.lean); the roadmap's `IsPerfectoidTateRing`, `IsIntegralPerfectoid` and `IsPerfectoidTateRing.iff_frobenius_surjective_modP` in `Suggested.lean`.
- Affected untouched passages: P7.13 (`p ∈ ϖ^pA_∞⁺`, `A_∞ = A_∞⁺[1/ϖ]`) and P7.14 (P5.1's `R = R⁺[1/ϖ]`) have their `ϖ`. In other roadmaps: PerfectoidSpacesPartII (`A[1/t]`, `(t^{1/p})^p = t`, `|t| = |p|`), PerfectoidQuotientsPartII Q6.6 (rank-one `p`-complete valuation ring, `π'^p = p·unit` by [BMS] Lemma 3.9); CrystallineCohomology, AInfCohomology and DirectSummandsAndBigCohenMacaulay use the forward direction. CrystallineCohomology (needs line of its Witt-operator target) and PerfectoidQuotientsPartII (supplier list) still title P1.25 by the old wording; the description says a later pull request aligns them.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, 100 warnings, all `sorry`.
- Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 0c7c5a9b51dd (CYCLE, UNRESOLVED and HELD block)`.
- Record: only P1.25 and the paragraph after it change; no layer or item of the README at the merge base is removed or retitled; nothing changes outside the folder but the pull request's own fingerprint record, which classifies P1.25 `strengthened` (a hypothesis added to the converse, a clause added to the forward conclusion), read so by the check. `metadata.toml` has `core = true`.
- The pull request's title and description agree with the head sentence by sentence (the counterexample, the three changes to the README item, the Lean clause, the elaborated statement, the one fingerprint change).
- Filed text: none found.

Source independence: changed passages only; 5 passages compared with 1 source ([BMS] Lemma 3.20, its proof and the text before it; Lemma 3.9), none shared beyond forced formulas (longest common run about five words); largest share in the README [ECD]; no layer added, removed or reordered, so contents not compared.

Research link: P1.25 is the comparison of perfectoid Tate rings with integral perfectoid rings of Bhatt–Morrow–Scholze (2018) §3.2, by which integral `p`-adic Hodge theory and the prismatic and `A_inf` roadmaps citing P1.24–P1.25 pass between the two notions; rests on the README's [BMS] citations and its consumers on main.

Scope: mainstream mathematics — the change corrects P1.25, Bhatt–Morrow–Scholze's Lemma 3.20, Publ. Math. IHÉS 128 (2018) 219–397, venue verified from Crossref's record of DOI 10.1007/s10240-019-00102-z; a correction adds no target; no source by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's targets all lie in untouched text that the change does not affect; none falls in P1.25, and they were not re-verified.
- Whether "`p` topologically nilpotent in `R`" alone suffices in place of the new hypothesis was not settled; the README does not claim it and the description says it is open.

Automatic checks set aside as false positives: the check for `sorry` in the body of a definition or instance, since its seven hits are instances of Prop-valued classes (`IsSerreClass`, `IsTateRing`, `IsPerfectoidTateRing`, `IsPerfectoidField`, `HasPullbacks`, `HasBinaryProducts`), so no data is `sorry`; and sixteen of the twenty flagged anchor lines, which are targets of links from READMEs in the tree (the other four are N03).

## Source issues

- **Error** in BMS at Lemma 3.20 and the last paragraph of its proof, pp. 26–27: the source says a complete Tate ring is perfectoid whenever a ring of integral elements is perfectoid and bounded, taking `θ` of a deep root of `π♭`; it should also assume a topologically nilpotent unit whose `p`-th power divides `p` in `R⁺`, since `(∏_n 𝒪_{ℂ_p})[1/t]`, `t = (p^n)_n`, has none; affects a stated result.

## For the human reviewers

- none
