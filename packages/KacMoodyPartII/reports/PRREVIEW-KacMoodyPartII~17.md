# Review of KacMoodyPartII (pull request #7840 at 06741ea)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `b8c187e`. The old clause of §3.3 claimed that `π_λ` commutes with `f̃ᵢ` as maps `f → V(λ)`. That is false: the description's counterexample (`A₂`, `λ = ω₁ + ω₂`, `x = θ₂θ₁`) recomputes exactly, with difference `−v²(1 − v + v²)/(1 + v²) · f₁^(2)f₂u_λ ≠ 0`. The new clause, commutation on `L(∞)` modulo `vL(λ)`, is Kashiwara 1991, Theorem 5(iii) and Proposition 4.4.2, and Banff (8.4) on `B(∞)`. Every section that uses the clause (§§3.5, 5.3, 5.5, 7.1 here, and GeometricKLRAlgebras §3.6 on main) uses only this form. The `strengthened` classification is right. Accepted, with no findings, two small corrections (both about untouched text) and two format notes. Nothing is left for a human to decide.

## C01 — Untouched text: README §0.2, line 198, states `A₀ ∩ A_∞ = ℚ`, which is false at this head

`v/(1 + v²)` has a simple zero at `0` and degree `−1`, so it lies in `A₀ ∩ A_∞` without being a constant. §0.2's own Check at line 209 says as much (`v/(1 + v²) ∈ vA₀ ∩ v⁻¹A_∞`). The pinned Tau Ceti proves that the inclusion is strict, `TauCeti.range_algebraMap_lt_regularSubring_zero_inf_integers_infty` in `TauCeti/FieldTheory/RatFunc/LaurentRegular.lean`. The other open revision of this roadmap (#7743) replaces the claim with `A_ℚ ∩ A₀ ∩ A_∞ = ℚ`, which is the form §7.7 cites. Its review suggested naming the Tau Ceti theorems of the same file that prove the corrected intersections for Tau Ceti's carriers. This pull request leaves §0.2 alone, and the two heads touch disjoint lines, so nothing is asked of it here.

## C02 — Untouched text: README, Needs lines of §§1.1, 1.2, 3.1, 5.2 and 6.3 and the Dependencies of Layers 5 and 6 cite QuantumEnvelopingAlgebras sections without a section sign

This roadmap has sections of its own with the same numbers (§§1.1, 2.2, 3.1, 3.2). The repository's tools can read an id written after a bare roadmap name as one of this roadmap's own sections, which loses the supplier edge or adds a false internal one. Examples: `QuantumEnvelopingAlgebras 1.1, 2.3` (line 277, §1.1), `QuantumEnvelopingAlgebras 1.1, 1.3, 2.3` (lines 309–310, §1.2), `QuantumEnvelopingAlgebras 1.0–1.1` (line 517, §3.1), `QuantumEnvelopingAlgebras 0.3, 3.1` (line 719, §5.2), `QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2` (line 1008, §6.3), and the Dependencies at lines 877 and 1044. The fix is `QuantumEnvelopingAlgebras §§1.1 and 2.3`, `QuantumEnvelopingAlgebras §§1.2–1.3, 2.2 and 3.1–3.2`, and so on. The previous review raised this too. It belongs in a separate pull request.

## N01 — The counterexample in the description would make a negative-control Check for §3.3

For example: in `A₂` with `λ = ω₁ + ω₂`, `π_λ(f̃₁θ₂θ₁) = (v − v²)f₁^(2)f₂u_λ` while `f̃₁π_λ(θ₂θ₁) = [2]⁻¹f₁^(2)f₂u_λ`. The two differ by an element of `v²L(λ)`, so the commutation holds only modulo `v`. This is optional.

## N02 — The corrected clause could cite Kashiwara 1991, Theorem 5(iii) (p. 488) and Proposition 4.4.2 (p. 494)

These state the congruence on `L(∞)` modulo `qL(λ)` in exactly the new form. Banff (8.4) states it for the map on `B(∞)`.

## Previous findings

The previous review of this roadmap was of the other open revision (#7743, at `81ffe7c`) and had no R findings.

- Its C01 (name the pinned Tau Ceti `LaurentRegular` theorems in §0.2) concerns the rewrite of §0.2 that only that revision makes. It is not repaired here; §0.2 is untouched text and the change does not affect it. It is carried in C01 above.
- Its C02 (unsigned QuantumEnvelopingAlgebras lists) is not repaired. Those lines are untouched and the change does not affect them. It is carried as C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.3 old clause, `π_λ ∘ f̃₁ = f̃₁ ∘ π_λ` on `f` | `A₂`, `λ = ω₁ + ω₂`, `x = θ₂θ₁ = f̃₂f̃₁1 ∈ L(∞)` | `π_λ(f̃₁x) = (v − v²)f₁^(2)f₂u_λ`; `f̃₁π_λ(x) = v(1 + v²)⁻¹f₁^(2)f₂u_λ`; `f₁^(2)f₂u_λ ≠ 0` (`f₂u_λ` generates `V₁(2)`) | false | repaired by this head |
| §3.3 new clause, same instance | difference modulo `vL(λ)` | `−v²(1 − v + v²)/(1 + v²) ∈ v²A₀`, times `f₁^(2)f₂u_λ = f̃₁²f̃₂u_λ ∈ L(λ)` | true | none |
| string decompositions used | `f`: `θ₂θ₁ = (θ₂θ₁ − vθ₁θ₂) + θ₁(vθ₂)`; `V(λ)`: `f₂f₁u_λ = w₀ + f₁w₁` | `e'₁(θ₂θ₁ − vθ₁θ₂) = vθ₂ − vθ₂ = 0`; `e₁f₂f₁u_λ = f₂u_λ = [2]w₁`, `f₁w₀ = 0` (weight 0) | true | none |
| Serre relation used, `θ₁θ₂θ₁ = θ₁^(2)θ₂ + θ₂θ₁^(2)` | `e'₁`, `e'₂` of `S = θ₁^(2)θ₂ − θ₁θ₂θ₁ + θ₂θ₁^(2)` | `e'₁S = q⁻¹θ₁θ₂ − θ₂θ₁ − q⁻¹θ₁θ₂ + θ₂θ₁ = 0`; `e'₂S = (q² − q[2] + 1)θ₁^(2) = 0` | `S` in the radical, so `0` in `f` | none |
| §3.3 new clause, rank one | `U_q(sl₂)`, `λ = nω`, `P = θ^(m)` | `π(f̃θ^(m)) = f^(m+1)u = f̃(f^(m)u)` for `m < n`; both `0` at `m = n` | true, even exactly | none |
| §3.3 new clause, kernel case | `A₂`, `λ = ω₂`, `x = θ₂θ₁` | `π(x) = f₂f₁u = 0`; `π(f̃₁x) = (v − v²)f₁^(2)f₂u = 0`, since `f₂u` has `h₁`-weight `1` | true (`0 = 0`) | none |
| §3.3, `ẽ` clause of the same bullet | `A₂`, `λ = ω₁ + ω₂`, `b = f̃₂f̃₁u_∞` | `ẽ₁(θ₂θ₁) = vθ₂ ≡ 0`; `ẽ₁(f₂f₁u_λ) = w₁ = v(1 + v²)⁻¹f₂u_λ ≡ 0` | agree modulo `v` | none |
| §3.1 Check cited by the description | `A₂`, `e'₁(θ₂θ₁)`, `e'₁(θ₁θ₂)` | `q^(−a₁₂)θ₂ = qθ₂`; `θ₂ + q⁻²θ₁·0 = θ₂` | true | none |
| §3.5 (sample; uses §3.3) | `U_q(sl₂)`, `λ = nω`, `π(θ^(m)) ↦ θ^(m) ⊗ t_λ`, `m ≤ n` | `ẽ` sends both sides to the `m − 1` element; only (8.6) and the `ẽ` clause are used | unaffected | none |
| §5.5 `κ(G(b))u_λ = G_λ(π_λ b)` (affected through §5.3) | `U_q(sl₂)`, `G(θ^(m)) = θ^(m)` | `κ(θ^(m))u = f^(m)u = G_λ(θ^(m))` for `m ≤ n`, `0` for `m > n`; only the induced map on `B(∞)` is used | unaffected | none |
| §5.4 rank-one Check (sample; cites §§3.1–3.3) | `x = y = θ^(2)` | `(1 − v⁻²)⁻²(1 + v⁻²)⁻¹ = ((1 − v⁻²)(1 − v⁻⁴))⁻¹` | true | none |
| §0.2 `A₀ ∩ A_∞ = ℚ` (C01, untouched) | `v/(1 + v²)` | `ord₀ = 1`, `deg = −1`; in both rings, value `0` at `0`, `1/2` at `1` | false; repaired by the other revision | C01 |

The changed section cites no other roadmap (*Needs:* 3.2, 2.3, 1.3, 1.4), so there is no supplier-citation table.

- Downstream use: §3.5's embedding `B(λ) ↪ B(∞) ⊗ T_λ`, `π_λ(b) ↦ b ⊗ t_λ`, commuting with `ẽᵢ`, 4 clauses: the induced map `L(∞)/vL(∞) → L(λ)/vL(λ)` → §3.3 (`π_λ(L(∞)) = L(λ)`); the bijection on `{π_λ(b) ≠ 0}` → §3.3 (Banff (8.6)); the `ẽᵢ`-compatibility → §3.3, last clause of the bullet; the crystal `B(∞) ⊗ T_λ` → §0.3. GeometricKLRAlgebras §3.6 on main uses §3.3 only for orthonormality and KacMoodyPartII §5.5's `κ(G(b))u_Λ = G_Λ(π_Λ b)`; neither needs the old identity.
- Source locators checked: Kashiwara 1991, Theorem 5(i)–(iv) (p. 488), statement (C_l.6) of §4.2 (p. 489), Lemma 4.4.1 and Proposition 4.4.2 (p. 494); Banff, Theorem 8.1 with (8.2)–(8.6) and the paragraph after it (p. 29), Theorem 8.2 (pp. 29–30), Theorem 8.3 and Proposition 8.1 (pp. 30–31). Read in the cached author-page scans; all match. Kashiwara's Lemma 4.4.1 is itself only modulo `qL(λ)` when `⟨hᵢ, λ⟩ > 0`, which agrees with the counterexample, where `⟨h₁, λ⟩ = 1`.
- Library: `Suggested.lean` is unchanged by the pull request and states nothing about `π_λ`. Three theorems opened in Tau Ceti's `LaurentRegular.lean` at `f98bd9c` (for C01). The two binders the signature report flags (`DecidableEq ι` on `halfWord`; the lattice and index instances on `halfToFree`) are not used by those definitions' types, so they are harmless.
- Automatic checks: every check the worker ran passed, and none was set aside. Dependency check rerun: `depcheck: 77 roadmaps, 272 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against b8c187ef6f48`. `lake env lean` on `Suggested.lean`: 14 `sorry` warnings and nothing else.
- Fingerprints: one transition, `KacMoodyPartII.3.3`, recorded and read as `strengthened`. This is right: the clause's conclusion changes, so the edit is not a rewording, and since the old clause was false no completion could carry over. `metadata.toml` keeps `core = true`.
- Pull request text: every sentence of the description was checked against the head (the third bullet of §3.3 at line 549, the uses in §§3.5 and 5.5, every value of the counterexample). There is no change outside the folder apart from the pull request's own record.
- Filed text: none found.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and KacMoody on main, and QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity (both heads), KLRAlgebras and TensorProductAlgebrasAndKnotHomology at their open heads. None of them states the grand loop, `π_λ` or `L(∞)`, which stay with this roadmap's §3.3. GeometricKLRAlgebras on main cites §3.3 as a consumer. The other open revision of this roadmap changes only §0.2, and the two heads merge cleanly. A progress pull request's older copy of main also carries the old clause; it is not a revision of this roadmap.

Source independence: changed passages only. The one changed passage was compared with Banff (8.4) and Kashiwara 1991, Theorem 5(iii) and Proposition 4.4.2; they share no wording beyond "commutes with" and the formula. The largest share of locators is Banff, 70 of about 198 source mentions. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §3.3 is Kashiwara's grand loop (Kashiwara 1991, Theorems 2, 4 and 5). It gives the crystal bases `B(∞)`, `B(λ)` on which the global bases of Layer 5 (Kashiwara 1993) and the canonical bases of tensor products of §7.7 (Bao–Wang 2016) are built. This rests on the README and on Kashiwara 1991.

Scope: mainstream mathematics — the change corrects a target. The roadmap's sources are Kashiwara 1991 (Duke Math. J. 63, no. 2, 1991) and Kashiwara 1993 (Duke Math. J. 69, no. 2, 1993), both venues read on the scans' first pages, and Bao–Wang 2016 (Amer. J. Math. 138, 2016, as the README and arXiv 1403.0039 give it).

## Not verifiable

- Lusztig 1993, 27.1.2, cited in §7.1 (which cites §3.3): no legal copy. The change does not bear on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
