# FIX-RT-LanglandsParametersAndPacketsDictionary~1

Repair of red-team round 1. Pass a accepted the package; pass b asked for changes. Between them
there is 1 finding (P2), 7 small corrections and 6 format notes. Three items overlap between the
passes, and one note of pass b goes with its finding. Every item was checked against the texts,
the roadmap's own definitions and the suppliers on main. Ten sections follow: nine applied and one
not actionable in this package.

## RT-LanglandsParametersAndPacketsDictionary~1b/F01, RT-LanglandsParametersAndPacketsDictionary~1b/N04 (P2) — applied

§1.1: "independent of ψ within its class" → "unchanged under `ψ ↦ ψ ∘ Ad(g)`", plus
`Ψ₀(ψ') = Ψ₀(f) ∘ Ψ₀(ψ)` for an equivalence f. The first bullet now gives the reason. A last Check
holds the review's witnesses (`G_m` with inversion, `GL₃` with transpose-inverse). Pattern: §2.3's
"depends only on the class of ψ" is true, and now says why.

## RT-LanglandsParametersAndPacketsDictionary~1a/C01, RT-LanglandsParametersAndPacketsDictionary~1b/C03 (small correction) — applied

§4.1, third bullet: added one sentence. It says this departs from the remark in Kaletha, *Rigid
inner forms vs isocrystals*, §4, p. 13 (`kaletha-rigid-isocrystals` lines 580–582). It also says
why: the preimage of `S_φ ∩ Ĝ_der` and the fixed points share their identity component, whose image
has finite index. I checked the argument again before adding the sentence.

## RT-LanglandsParametersAndPacketsDictionary~1a/C02, RT-LanglandsParametersAndPacketsDictionary~1b/C01 (small correction) — applied

§3.2: defined `(ρ, N)` as `G'`-relevant when every parabolic with a Levi `N_P(M°)` that contains
`ρ(W_F)`, with `N ∈ Lie M°`, is relevant. "Compatible with relevance" → "φ is `G'`-relevant exactly
when `(ρ, N)` is". Added a proof-route bullet for both directions. *Needs:* gained §§2.1–2.3 and
ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*), both already in Layer 3's Dependencies.

## RT-LanglandsParametersAndPacketsDictionary~1a/C03 (small correction) — applied

§1.6 Check "for `F = ℂ`, Γ is trivial and `W = u`" → `u_{ℂ/ℂ,n} = μ_n/μ_n = 1`, so `u = 1`,
`W = Γ = 1` and `H¹(u → W, Z → G) = 1`: only the trivial rigid inner twist (§1.7, a forward
pointer, not in *Needs*). Without the quotient by `μ_n`, u would be `ℤ̂(1)`.

## RT-LanglandsParametersAndPacketsDictionary~1b/C02 (small correction) — applied

`Suggested.lean` docstring: "a homomorphism of `W_F`" → "a continuous homomorphism". Same pattern
fixed in two README places: the Summary ("a continuous parameter") and the §4.2 definition ("an
L-parameter φ (or a continuous homomorphism of `W_F` into `ᴸG` over `W_F`)"). Added the review's
counterexample as a negative-control Check in §4.2: a discontinuous `|φ|` on `W_ℝ` for `GL₁`.

## RT-LanglandsParametersAndPacketsDictionary~1b/C04 (small correction) — applied

§1.3: definition unchanged; a last Check added. For `GL₂` over `ℚ_p`, `b = [[1,1],[0,1]]` is basic
(Lang), yet no triple exists: ψ is defined over some `F_n`, forcing `Ad(bⁿ) = ψ⁻¹σⁿ(ψ) = 1`.
Triples need a central norm, as for the decent b of Hansen–Kaletha–Weinstein §2.2, p. 9
(`hkw-kottwitz` lines 336, 357). `sources.toml` `cited_for` updated.

## RT-LanglandsParametersAndPacketsDictionary~1a/N01 (format note) — applied

The Gross–Reeder References entry now says the cited page numbers are those of the authors'
preprint of 1 March 2010 on the first author's page, matching the existing `version_note` in
`sources.toml`. The preprint's contents put §3.2 on p. 14, and Lemma 2.1 and Proposition 2.2 fall
on pp. 9–10 (`gross-reeder` lines 14, 138, 287, 362).

## RT-LanglandsParametersAndPacketsDictionary~1a/N02, RT-LanglandsParametersAndPacketsDictionary~1b/N01 (format note) — not actionable in this package: the second of the two ReductiveGroups §9D.10 adders to merge renumbers, and no edit here decides the order

`### 9D.9` is still the last unit of Layer 9D on main (c50442c), so this package's unit keeps the
next free id, as the rule asks. The worker renumbers the addition and its six citations at the port
if the open revision of ReductiveGroups merges first.

## RT-LanglandsParametersAndPacketsDictionary~1b/N02 (format note) — applied

Removed ", cited by locator alone" from the source parentheses of §7.1 and §7.2. The References
entry for Arthur's monograph keeps the explanation (§1.4 by locator; the other pages are those of
the outline).

## RT-LanglandsParametersAndPacketsDictionary~1b/N03 (format note) — applied

§6.1: "algebraic on both copies of `SL₂(ℂ)`" → "algebraic on each `SL₂(ℂ)` factor", which covers
archimedean F, where `L_F = W_F`. No other "both copies" occurs in the README or the additions.

## Checks run

- **Elaboration:** `lake env lean packages/LanglandsParametersAndPacketsDictionary/Suggested.lean`,
  run from the content checkout, exit 0 with no output in about 2 s. The file still declares
  nothing; only its docstring changed.
- **`#check @name` scratch file:** not applicable, because `Suggested.lean` has no declaration.
  Nothing was added or removed there.
- **Dependency check** (the brief's command), output:

  ```
  depcheck: 24 roadmaps, 108 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. The counts are the same as in both reviews, so the new
  ReductiveGroupsPartII citation in §3.2 adds no new supplier.
- **Scratch gate** (README, `Suggested.lean` and `metadata.toml` on top of the unedited copy):
  every count is 0, and the result is `OK`.
- **`roadmaps resolve`:** the only lead is `AutomorphicLFunctionsAndLocalFactors §AL.4.1.3`, which
  is this package's own supplier addition (`additions/conjugate-self-dual-cuspidal-sign.md`). No
  Lean names were reported.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ReductiveGroups §9D.10 | addition of this package | yes | the equivalence `f : G' → G''` with `ψ'⁻¹ ∘ f ∘ ψ` inner, used in the new formula |
| 2.3 | §1.1 (own) | yes | yes | `Ψ₀(ψ') = Ψ₀(f) ∘ Ψ₀(ψ)` |
| 3.2 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*) | yes (main, line 6790) | yes | `LLevi = M̂(R) ⋊ Γ_K` for a Galois-stable subset of simple roots; already cited in §2.1 |
| 1.3 (Check) | Hansen–Kaletha–Weinstein §2.2, p. 9 | source | yes | decent basic b |
| 4.1 | Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13 | source | yes | the remark the new sentence departs from |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `Ψ₀(ψ)` unchanged under `ψ ∘ Ad(g)` | `GL₂`, `g = diag(1, t)` | `Ad(g)` fixes `(B, T)` and acts trivially on `X^*(T)`; with `g = w₀`, `Ad(w₀)` moves `B` and conjugating back by `w₀` gives the identity on `Ψ₀` | holds | new statement |
| 1.1 `Ψ₀(ψ') = Ψ₀(f) ∘ Ψ₀(ψ)` | `G_m`: `ψ = id`, `f = ψ' = inv` | `ψ' = f ∘ ψ ∘ Ad(1)⁻¹`; `−1 = (−1)·(+1)` | holds | new statement |
| 1.1 Check `GL₃` | `ψ' = ᵗ(·)⁻¹` | `diag(t₁,t₂,t₃) ↦ diag(t₁⁻¹,t₂⁻¹,t₃⁻¹)`, `B ↦ B⁻`; after `w₀`: `(t₃⁻¹,t₂⁻¹,t₁⁻¹)`, so `(a,b,c) ↦ (−c,−b,−a)` | holds | new Check |
| 2.3 relevance and the class of ψ | `G' = G'' = D^×`, `f` inner; `G'' = G'` split, `f` outer (`GL₃` transpose-inverse) | `t(fQ) = Ψ₀(f) t(Q)`; for `GL₃`, `{α₁} ↦ {α₂}`: both types occur, so the set of relevant J is preserved | holds | reason added |
| 1.3 Check, non-decent b | `GL₂/ℚ_p`, `b = [[1,1],[0,1]]`, n = 1, 2, 3 | `bⁿ = [[1,n],[0,1]]`, never central in characteristic 0; in characteristic p, `b^p = 1` (hence the `ℚ_p` in the Check) | no triple exists | new Check |
| 1.3 Check, decent b | `GL₂`, slope ½, `b = [[0,1],[ϖ,0]]` | `b σ(b) = b² = ϖ·I` central (n = 2) | triple exists (`D^×`) | consistent |
| 1.6 Check `F = ℂ` | `E = ℂ`, n = 1, 2, 6 | `μ_n/μ_n = 1`, so `u = 1`; without the quotient, `lim_n μ_n` with `x ↦ x^{m/n}` gives `ℤ̂(1)` | holds | rewritten Check |
| 3.2 relevance of `(ρ, N)` | `D^×`: diagonal unramified φ, `N = 0`; Steinberg φ (trivial on `W_F`, standard on `SL₂`) | first: `T̂ × W_F`, a Levi of `B̂ × W_F`, contains `(ρ, N)`, so not relevant, and φ likewise; second: `ρ(w) = d(w)` lies in `T̂ × W_F` but `N = E₁₂ ∉ Lie T̂`, so only `ᴸG` qualifies: relevant, and φ, irreducible on `SL₂`, likewise | the two sides agree | new definition |
| 3.2 Levi intersection | `GL₂`, `P = B̂ × W_F` | `N_P(T̂) ∩ Ĝ = N_{B̂}(T̂) = T̂` | `= M°` | route |
| 4.1 departure sentence | `SL₂`, Klein four; `PGL₂` torus parameter of order 2 | identity components trivial; `T̂_sc` maps onto `T̂_ad = (S_φ ∩ Ĝ_der)°` | holds | sentence added |
| 4.2 continuity | `GL₁/ℝ`, `|φ| = exp∘h∘N`, `h` a discontinuous additive map | `|aφ|` is a bounded subgroup of `ℝ_{>0}`, so it is 1, so `|a| = |φ|⁻¹` is discontinuous: contradiction | false without continuity | hypothesis and Check added |
| 4.2 with continuity | `GL₁`, `χ‖·‖^s` | `a = ‖·‖^{−s}` | tempered twist exists | none |
| 6.1 "each factor" | `F = ℝ`: `L_F × SL₂ = W_ℝ × SL₂(ℂ)` | one factor; p-adic: two | wording covers both | edited |

## For the maintainer

- No Lean name and no section id changed. `ReductiveGroups §9D.10` and
  `AutomorphicLFunctionsAndLocalFactors §AL.4.1.3`, the two additions, are unchanged, and so is
  `additions.json`. `design/plan.json` is untouched.
- §1.1 now states the compatibility of `Ψ₀` with equivalences of inner twists rather than
  independence within a class. A consumer that identifies `ᴸG'` with `ᴸG` should use a fixed ψ, or
  the class together with that rule.
- Pass b's question about Flicker's p. 297 is not a finding, and nothing was changed for it.
  Shahidi's 1981 global theorems (Amer. J. Math., §§4–5) assume a group split over ℚ. This is why
  the AL.4.1.3 addition takes (ii) from Flicker's paragraph and Mok §2.5, not from Shahidi.
- Ownership against open pull requests: the only object this round adds is the relevance of a
  Weil–Deligne pair, an extension of this roadmap's own §2.4. A `roadmaps grep` for relevance of
  Weil–Deligne pairs or `(ρ, N)` found no match on main or in any open roadmap pull request.
