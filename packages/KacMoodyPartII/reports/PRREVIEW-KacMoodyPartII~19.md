# Review of KacMoodyPartII (pull request #7840 at 06741ea)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `b8c187e`. The one changed clause, in the third bullet of §3.3, was checked by recomputing the description's counterexample (`A₂`, `λ = ω₁ + ω₂`, `x = θ₂θ₁`), by reading Kashiwara 1991 at Theorem 5 and Proposition 4.4.2, and by reading every section that uses the clause. The old clause is false as an identity of maps `f → V(λ)`; the new one, commutation on `L(∞)` modulo `vL(λ)`, is what the source proves and all that §§3.5, 5.3 and 5.5 and GeometricKLRAlgebras §3.6 use. The `strengthened` classification is right. Accepted, with no findings, two small corrections (both about untouched text) and two format notes; nothing is left for a human to decide.

## C01 — Untouched text: README §0.2, line 198, states `A₀ ∩ A_∞ = ℚ`, which is false

`v/(1 + v²)` vanishes to order 1 at `0` and has degree `−1`, so it lies in `A₀ ∩ A_∞` and is not a constant; §0.2's own Check at line 209 records `v/(1 + v²) ∈ vA₀ ∩ v⁻¹A_∞`. The pinned Tau Ceti proves that the inclusion of the constants is strict (`TauCeti.range_algebraMap_lt_regularSubring_zero_inf_integers_infty`, `TauCeti/FieldTheory/RatFunc/LaurentRegular.lean`). The true statement, and the one §7.7 uses, is `A_ℚ ∩ A₀ ∩ A_∞ = ℚ`. Another open revision of this roadmap (#7743) makes that correction; this pull request does not touch §0.2 and the two merge cleanly, so nothing is asked here.

## C02 — Untouched text: README, the Needs lines of §§1.1, 1.2, 3.1, 5.2 and 6.3 and the Dependencies of Layers 5 and 6 cite QuantumEnvelopingAlgebras sections without a section sign

This roadmap has sections with the same numbers (1.1, 2.2, 3.1, 3.2, …), and an id after a bare roadmap name can be read as one of this roadmap's own, which loses the supplier edge or makes a false internal one. Instances: `QuantumEnvelopingAlgebras 1.1, 2.3` (line 277), `QuantumEnvelopingAlgebras 1.1, 1.3, 2.3` (lines 309–310), `QuantumEnvelopingAlgebras 1.0–1.1` (§3.1), `QuantumEnvelopingAlgebras 0.3, 3.1` (line 719), `QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2` (line 1008), and the Dependencies at lines 877 and 1044. The repair is `QuantumEnvelopingAlgebras §§1.1 and 2.3`, `QuantumEnvelopingAlgebras §§1.2–1.3, 2.2 and 3.1–3.2`, and so on, in a separate pull request.

## N01 — The description's counterexample would serve as a negative-control Check of §3.3

For instance: in `A₂` with `λ = ω₁ + ω₂`, `π_λ(f̃₁(θ₂θ₁)) = (v − v²)f₁^(2)f₂u_λ` while `f̃₁π_λ(θ₂θ₁) = [2]⁻¹f₁^(2)f₂u_λ`; they differ by an element of `v²L(λ)` that is not zero, so the commutation holds only modulo `v`. Optional.

## N02 — The corrected clause could carry Kashiwara 1991, Theorem 5(iii) and Proposition 4.4.2 as its locator

Those state the congruence for `P ∈ L(∞)` modulo `qL(λ)` in the form the clause now has (printed pages 488 and 494).

## Previous findings

The previous review read this same head and had no findings. Its two small corrections concern untouched text that the change does not affect; neither is repaired here, and they are carried as C01 and C02. Its two format notes are carried as N01 and N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.3 old clause: `π_λ f̃₁ = f̃₁ π_λ` on `f` | `A₂`, `λ = ω₁ + ω₂`, `x = θ₂θ₁` | `π_λ(f̃₁x) = (v − v²)f₁^(2)f₂u_λ`; `f̃₁π_λ(x) = v(1 + v²)⁻¹f₁^(2)f₂u_λ` | false | repaired at this head |
| §3.3 new clause, same instance | the difference | `(v − v²) − v/(1 + v²) = −v²(1 − v + v²)/(1 + v²) ∈ v²A₀`; `f₁^(2)f₂u_λ = f̃₁²f̃₂u_λ ∈ L(λ)`, nonzero (`h₁`-weight of `f₂u_λ` is 2) | true | none |
| string decomposition in `f` (§3.1 Check) | `e'₁(θ₂θ₁)`, `e'₁(θ₁θ₂)` | `qθ₂`; `θ₂`; so `e'₁(θ₂θ₁ − qθ₁θ₂) = 0` and `f̃₁x = θ₁θ₂θ₁ − (1 + q²)θ₁^(2)θ₂ + qθ₁^(2)θ₂` | true | none |
| Serre reduction | `θ₁θ₂θ₁ = θ₁^(2)θ₂ + θ₂θ₁^(2)` | coefficient of `θ₁^(2)θ₂`: `1 − (1 + q²) + q = q − q²` | true | none |
| string decomposition in `V(λ)` | `f₂f₁u_λ = w₀ + f₁w₁`, `w₁ = [2]⁻¹f₂u_λ` | `e₁f₂f₁u_λ = f₂u_λ`; `e₁f₁f₂u_λ = [2]f₂u_λ`; `e₁w₀ = 0`; `h₁`-weight of `w₀` is `1 − 2 + 1 = 0`, so `f₁w₀ = 0` | true | none |
| §3.3 new clause, rank one | `U_q(sl₂)`, `λ = nω`, `P = θ^(m)` | `π(f̃θ^(m)) = f^(m+1)u = f̃(f^(m)u)` for `m < n`; both `0` for `m ≥ n` | true (exactly) | none |
| §3.3 new clause, kernel case | `A₂`, `λ = ω₂`, `x = θ₂θ₁` | `π(x) = f₂f₁u = 0`; `π(f̃₁x) = (v − v²)f₁^(2)f₂u = 0` (`h₁`-weight of `f₂u` is 1) | true | none |
| §3.3 `ẽ` clause of the same bullet | `A₂`, `λ = ω₁ + ω₂`, `b = θ₂θ₁` | `ẽ₁(θ₂θ₁) = vθ₂ ≡ 0`; `ẽ₁(f₂f₁u_λ) = w₁ = v(1 + v²)⁻¹f₂u_λ ≡ 0` | agree mod `v` | none |
| §3.5 (sample; needs §3.3) | `U_q(sl₂)`, `π(θ^(m)) ↦ θ^(m) ⊗ t_λ`, `m ≤ n` | uses the bijection on `{π_λ(b) ≠ 0}` and the `ẽ` clause only; `ẽ` gives the `m − 1` element on both sides | unaffected | none |
| §5.5 (sample), `κ(G(b))u_λ = G_λ(π_λ b)` | `U_q(sl₂)`, `G(θ^(m)) = θ^(m)` | `f^(m)u` for `m ≤ n`, `0` for `m > n`; `π_λ b` is the induced map on `B(∞)` | unaffected | none |
| §0.2 `A₀ ∩ A_∞ = ℚ` (C01, untouched) | `v/(1 + v²)` | order 1 at `0`, degree `−1`: in both rings, not constant | false | C01 |

The changed section cites no other roadmap (its Needs are 3.2, 2.3, 1.3, 1.4), so there is no supplier-citation table.

- Downstream use: §3.5's embedding `B(λ) ↪ B(∞) ⊗ T_λ`, 4 clauses: the induced map `L(∞)/vL(∞) → L(λ)/vL(λ)` → §3.3 (`π_λ(L(∞)) = L(λ)`); the bijection on `{π_λ(b) ≠ 0}` → §3.3; compatibility with `ẽᵢ` → §3.3, last clause of the bullet; `B(∞) ⊗ T_λ` → §0.3. GeometricKLRAlgebras §3.6 on main cites §3.3 for orthonormality only.
- Source locators checked against the text: Kashiwara 1991, Theorem 4 and Theorem 5(i)–(iv) (printed p. 488; Kashiwara1991 lines 739–750), Lemma 4.4.1 and Proposition 4.4.2 with (4.4.1) (printed p. 494; lines 964–975). Theorem 5(iii) is stated for the induced map on `L(∞)/qL(∞)`; Lemma 4.4.1 is itself modulo `qL(λ)`. Both support the new clause and not the old one.
- Library: `Suggested.lean` is unchanged and states nothing about `π_λ`; one Tau Ceti declaration opened at the pin for C01 (`LaurentRegular.lean`).
- Automatic checks: all passed at this head, none set aside. Rerun: `depcheck: 90 roadmaps, 371 edges, 0 problem(s)`; `sections: 0 finding(s) against b8c187ef6f48`; `lake env lean` on `Suggested.lean`: 14 `sorry` warnings and no other output.
- Fingerprints: one transition, `KacMoodyPartII.3.3`, recorded and read as `strengthened`; right, since the clause's conclusion changes and the old one was false. `metadata.toml` has `core = true`.
- Pull request text: title and every sentence of the description checked against the head (the bullet at line 549, the uses in §§3.5 and 5.5, each value of the counterexample); it states a correction to an existing roadmap; nothing changes outside the folder but the pull request's own record.
- Record: no layer, section or item removed or retitled; no Lean declaration changed.
- Filed text: none found.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and KacMoody on main, and searched every open head for the grand loop and `π_λ(L(∞))`; nothing shared: only this roadmap states them, QuantumEnvelopingAlgebras and KacMoody leave crystal bases to it, and QuantumGroupsAtRootsOfUnity cites it. The three other open revisions of this roadmap (#7743, #8000, #8023) leave the changed line alone and merge cleanly with this head.

Source independence: changed passages only; 1 passage compared with 1 source (Kashiwara 1991, Theorem 5(iii) and Proposition 4.4.2), none shared beyond the formula; largest share of locators Banff (not re-read this round, see below); no layer added, removed or reordered, so the arrangement was not compared.

Research link: §3.3 is Kashiwara's grand loop (Kashiwara 1991), which gives the crystal bases `B(∞)`, `B(λ)` under the global bases of Layer 5 (Kashiwara 1993) and the canonical bases of tensor products of Layer 7 (Bao–Wang 2016); from the README and Kashiwara 1991.

Scope: mainstream mathematics — the change is a correction and adds no target; the clause is Kashiwara 1991, Duke Math. J. 63 (1991), Theorem 5, read in the cached text (running head, printed pp. 488, 494); the roadmap's other headline sources are Kashiwara 1993 (Duke Math. J. 69) and Bao–Wang 2016, as the README gives them.

## Not verifiable

- Banff (8.2)–(8.6), the locator kept on the changed bullet: the author-page preprint is an image scan whose pages could not be rendered in this run. The clause was verified against Kashiwara 1991, Theorem 5 and Proposition 4.4.2 instead.
- The seeded sample other than §§3.5 and 5.5 lies in untouched text that the change does not affect and was not re-read.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
