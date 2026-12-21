# Review of FineStructureOfL (pull request #7262 at 0b303e2)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and no finding remains. Lemma 8.14 now has `λ < κ` as a hypothesis, and §5.1 states the solidity of every `J_α` with a route that I checked step by step from the roadmap's own targets. Schindler–Zeman's text could be read this time, and the changed passages agree with it at their locators. There are two small corrections, neither blocking. One question is left for the human reviewers, about the wording of the passages this re-review did not compare.

## C01 — The solidity of every `J_α` is stated without a locator

§5.1 (line 610) asks to prove that every `J_α` is solid and gives a route, but no source for the statement. Schindler–Zeman does not state it: their §9 has only Lemmas 9.1 and 9.2 (acceptable, sound), and the proof of Theorem 9.5 uses the solidity without proof (SchindlerZeman line 1953), as the README's next sentence correctly says. The route itself is complete from §§1.4, 1.5, 2.3, 2.4, 2.6 and 3.1 (computed below), so the target is supported. A locator in a text that states the result would let a reader compare; Zeman's monograph, item [15] of Schindler–Zeman's bibliography, is a candidate I could not open.

## C02 — The description does not name the new target of §5.1

The description says that FineStructureOfL specifies, "for `L`, the acceptability and soundness of every `J_α`, `Σ_n` uniformization and `□_κ` under `V = L`". At this head §5.1 also has the solidity of every `J_α` as a target, and the Summary names it as a headline. The text that would be right: "for `L`, the acceptability, soundness and solidity of every `J_α`, …".

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §4.4 now reads "`κ = crit π`, `λ < κ`, `M` is acceptable, `ρ > κ` is regular in `M`". With `λ < κ`, closure of `H̄` under `λ`-sequences gives `λ⁺ ≤ |κ|`, so the order type `γ < λ⁺` is below `κ`.
- R02 — repaired: §5.1 has the target "every `J_α` is *solid*: `n`-solid (§2.6) for every `n > 0`" with its route, §2.6 on its needs line, and §5.3 names it where the witnesses enter the hull.
- C01 — repaired: witnesses (Definition 7.1), close extenders (Definition 8.9) and Lemma 8.12 are stated, and agree with the source.
- N01 — repaired: §4.2 writes `π_E : M → Ult_n(M; E)` for the ultrapower map, and Theorems 8.7 and 8.10 use it.
- Question of the previous report (the `Σ_n` Skolem function of §5.2) — answered: it is now `Σ_n^{J_α}` "in a parameter `q`", and the hull statement is for `X` with `q ∈ X`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.6 witness (Definition 7.1) | `W = W^{ν,p}_M`, `r` the collapse of `p \ (ν+1)` | the collapse is `Σ₁`-elementary and fixes `ν`: implication holds, as an equivalence | agrees with SchindlerZeman line 1337 | none |
| 4.2 `π_E` on `Ult_n`, Theorem 8.7 | `n = 0` | `M^0 = M`, extension is `π_E` of `Ult_0` itself; names agree | agrees with lines 1648–1681, 1955 | none |
| 4.3 close (Definition 8.9), Theorem 8.10 | `a ⊆ κ` | `E_a = {X : a ∈ X}`, `Σ₀` in `a`; `E_a ∩ Y = {X ∈ Y : a ∈ X} ∈ M` | agrees with lines 1706–1719 | none |
| 4.4 Lemma 8.12 | direction `⇐` | `τ = φ↾⋃a_i`: `τ''a_i = φ(a_i) ∈ φ(π_E(X_i)) = X_i`; needs `a_i`, `π_E(X_i) ∈ U`, `|U| = λ` | agrees with lines 1751–1758 | none |
| 4.4 Corollary 8.13 | `n = 0` | `σ(E) ≤ ρ_0(M) = α` always: `Ult_0` case is the first clause | agrees with lines 1786–1788 (`ρ_n ≥ σ(E)`) | none |
| 4.4 Lemma 8.14 | `λ = ℵ₀`; `λ = crit π`; `ρ ≤ κ` | `ω₁^{H̄} = ω₁` fixed, `γ < ω₁ < κ`; `λ = κ` now excluded; `ρ ≤ κ` makes `π↾H_ρ^M` the identity, excluded by `ρ > κ` | holds | none |
| 5.1 `p_1(J_α^k) = p_{k+1}(J_α)(k)` | `q' ∈ P_{J_α^k}` | `p_k ⌢ q' ∈ P^{k+1}` since `p_k ∈ R^k` gives `ρ(J_α^k) = ρ_{k+1}` (Lemma 5.3); least `q'` is `p_{k+1}(k)` by Corollary 6.5 | holds | none |
| 5.1 solidity, `ᾱ < α` | `ρ_k = α`; `ρ_k < α` | `W ∈ J_{ᾱ+ω} ⊆ J_α`; `W = h_W''(ω × (ν ∪ {r})^{<ω})`, so `|W| = |ν| < ρ_k`, `W ∈ H_{ρ_k}^{J_α} = J_{ρ_k}` | holds | none |
| 5.1 solidity, `ᾱ = α` | `r = q`; `r ≠ q`, with `q = p_1(N) \ (ν+1)` | `r ⊆ [ν, ·)`, `r ≤* q`; `p' = r ∪ {ξ_j ≥ ρ(N)}`: `max(p' △ p_1(N))` is `ν` or `max(r △ q)`, both in `p_1(N)`; `p' ∈ P_N` | contradiction as claimed | none |
| 5.1 solidity, small levels | `α = ω`, `ω·2`, `ω₁` | `p_1(J_ω) = ∅`; `ρ(J_{ω·2}) = ω` with `ω` definable, `p_1 = ∅`; `P_{J_{ω₁}} = {∅}`: no `ν`, solid vacuously | holds | C01 (locator) |
| 5.2 Skolem function in a parameter | `n = 1`; `n > 1` | `h_{J_α}` parameter-free; image of `ω × X^{<ω}` is `Σ_n`-elementary and contains `q`, equals the hull when `q ∈ X` | holds | none |
| 5.3 Claim 1, witnesses in the hull | `k ≤ n(ν)` | `(n+1)`-solidity gives `J_α^k` `1`-solid for `k ≤ n`; source takes the same set (line 1953) | provider is §5.1 | none |

The rows for the untouched statements stand as in the previous review, of `5365504`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.6, 4.2, 5.3 | TransitiveModelsAndAbsoluteness §4.1 | yes, main | yes: the transitive collapse | |
| 4.4 | TransitiveModelsAndAbsoluteness §0.4 | yes, main | yes: `H_κ` | |
| 5.3 | ConstructibleUniverse §0.3 | yes, in this pull request | yes: the class `L` | |

- Source locators checked against the text: 30 Schindler–Zeman items (Corollary 1.27; Lemmas 5.8–5.10; Corollary 6.5; Definitions 7.1, 7.3, 7.5, 7.10; Lemmas 7.2, 7.4, 7.6–7.9, 7.11, 7.12; Definitions 8.1, 8.3, 8.5, 8.6, 8.9, 8.11; Theorems 8.2, 8.7, 8.10; Lemmas 8.8, 8.12, 8.14; Corollary 8.13; Lemmas 9.1, 9.2; Theorem 9.5 with Claim 1). All agree; where the README adds hypotheses (Lemmas 8.8, 8.14) the source has a gap, listed below.
- Seeded sample inside the changed passages: 4.4 (checked against the source) and 5.2 (Jensen not readable; checked as mathematics).
- Library declarations opened: none new; the diff changes no Lean statement, only the module docstring.
- Cross-roadmap citations resolved: 3 rows above. ZeroSharpAndTheCoveringLemma §3.3 uses Lemma 8.14 at `λ = ℵ₀`, inside the new hypotheses.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Sign check of the needs lines: 0 problems. Every automatic check of the worker passed.
- No change outside the three folders of the pull request.
- Filed text: none found.

Overlap check: read TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, HanfNumbers (main), AdmissibleSets, Forcing (open); nothing shared beyond what the previous review records (`Def`, `L_α`, `set⁺`, the ordinal of a set, condensation for `L_α`, `M`-ultrafilters, each with its owner cited). No roadmap states solidity.

Source independence: changed passages only: 8 passages compared with 1 source (Schindler–Zeman), none shared beyond what the statements force; largest share Schindler–Zeman, about 94 of 100 numbered locators; no layer added, removed or reordered, and its table of contents (§§1–9), now read, confirms the earlier result: Layers 0–1 split §1, Layer 2 merges §§2, 5, 6, 7, Layer 3 merges §§3, 4 and Lemmas 5.8–5.11, Layers 4, 5 take §§8, 9: independent.

Research link: Layers 1–4 and §5.1 supply soundness of `J_α`, condensation, extension of embeddings and fine ultrapowers for the proof of Jensen's covering lemma (README Summary; ZeroSharpAndTheCoveringLemma §§3.1–3.3, after Mitchell). §§5.2–5.3 are Jensen's `Σ_n` uniformization and `□_κ` in `L` (Jensen 1972, as the README cites it).

Scope: mainstream mathematics — headline targets are in Jensen, Ann. Math. Logic 4 (1972) 229–308, and Schindler–Zeman, "Fine structure", Handbook of Set Theory (Springer, 2010), pp. 605–656; both venues read from the DOIs' Crossref records. No source author matches the pull request's author. Field: set theory.

## Filed text

Filed text: none found.

## Not verifiable

- Jensen 1972, Theorem 3.1 and §3 (§5.2): paywalled, no local copy; the changed sentence was checked as mathematics.
- Whether the numbering of the published chapter agrees with the draft of 11 September 2006: the published text is paywalled. The README says that the draft's numbering is the one cited, and the draft was read.

## Source issues

- **Gap** in SchindlerZeman at Lemma 8.14, draft p. 51: the source states neither `λ < κ` nor `κ < ρ`, and its proof uses `λ⁺ < κ`; it should be assumed that `λ < κ` and `κ < ρ`; affects a stated result.
- **Gap** in SchindlerZeman at Lemma 8.8, draft p. 49: the source forms `Ult_n(M̄; E)` with no hypothesis making it defined; it should be assumed that `M̄` is `n`-sound and every `μ_a` is below `ρ_n(M̄)`; affects a stated result.
- **Gap** in SchindlerZeman at Theorem 9.5, proof of Claim 1(b), draft p. 55: the source puts the standard witnesses of the reducts of `J_α` into the range of a hull, as elements of `J_α`; it should first prove that every `J_α` is solid; affects the proof.
- **Misprint** in SchindlerZeman at Lemma 7.12, draft p. 42: the source's conclusion equates `p_n(M̄)` with the preimage of `p_n(M̄)`; it should be the preimage of `p_n(M)`; affects nothing.

## For the human reviewers

- Not tested: the wording of the passages this change did not touch was never compared with Schindler–Zeman, the source of about 94 of 100 locators (unreadable in the earlier reviews; this re-review compared the 8 changed passages only).
