# Review of KacMoodyPartII (pull request #8023 at b798c12)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 138 changed lines since `d6212b7`. In this folder the change only adds section signs to citations of QuantumEnvelopingAlgebras and reflows four lines. I checked every changed citation against QuantumEnvelopingAlgebras on main, how the repository reads the changed *Needs:* and Dependencies lines, the fingerprint record (58 units, all editorial), the consumers' new citations of §§5.5–5.6 against what those sections state, and the sampled targets the change touches against Kashiwara 1993 and Bao–Wang 2016, and I elaborated `Suggested.lean`. Accepted: no findings, no small corrections, one format note on untouched text, and nothing left for the human reviewers.

## N01 — Untouched text: README 4.3 (line 644) and Scope and ownership (lines 1495–1498)

A few supplier ids still carry no section sign. They are "KacMoody 6.2–6.3" on the *Needs:* line of 4.3, and "forms of 1.0 and 1.4", "(2.3)" and "(2.1–2.2)" in the QuantumEnvelopingAlgebras bullet of Scope and ownership, where this roadmap's own 1.4 is also a form. The repository's citation reader already parses the 4.3 range as KacMoody's. Writing `KacMoody §§6.2–6.3` and `§1.0 and §1.4` and so on would finish what this change does elsewhere.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1 `κ(x) = q^(c(β))x⁻K_(κβ)` (sampled; changed *Needs:*) | rank one `β = 2αᵢ`; `A₂`, `β = α₁+α₂` | `fᵢ² = qᵢ⁻²Fᵢ²Kᵢ²`, `c = 2dᵢ − 4dᵢ = −2dᵢ`; `f₂f₁ = vF₂F₁K₁K₂`, `c = 2 − 1 = 1` | holds | none |
| 0.1 `¯`, `*`, `φ` (Kashiwara 1993 (1.2.1)–(1.2.3)) | source at its locator (Kashiwara1993 lines 85–91) | source: `¯` ring automorphism, `*`, `φ` anti-automorphisms, pairwise commuting, squares 1; README: same | holds | none |
| Conventions: `e'ᵢ` is the left skew derivative of QuantumEnvelopingAlgebras §1.0 for `q^(−(αᵢ,αⱼ))` | `x = θⱼy` | QEA: `Lᵢ(θⱼy) = δᵢⱼy + χ(αᵢ,αⱼ)θⱼLᵢ(y)`, `χ = q^(−dᵢaᵢⱼ) = qᵢ^(−aᵢⱼ)`; README: same | holds | none |
| 5.2 `[Kᵢ; c choose t] = Σ_j vᵢ^(c(t−j))[c choose j]ᵢKᵢ^(−j)[Kᵢ; 0 choose t−j]` (sampled) | `t = 1`, `c = 1`, weight `n` | LHS `[n+1]ᵢ`; RHS `vᵢ[n]ᵢ + vᵢ^(−n) = [n+1]ᵢ` | holds | none |
| 5.2: QuantumEnvelopingAlgebras §3.1 has the binomial only for `c = 0`, full lattice in base `v` (changed citation) | `dᵢ = 2`, `⟨μ,hᵢ⟩ = 1` | `[Kᵢ; 0 choose 1]` acts by `1`; `[K_(2hᵢ); 0 choose 1]_v` by `v + v⁻¹`; QEA §3.1 defines both so | holds | none |
| 5.2 bar of `V(λ)` (Kashiwara 1993 (4.2.2)) | source (Kashiwara1993 lines 429–431) | source: bar on `V(λ)` sends `Pu_λ` to `P̄u_λ`; README: `κ(P)u_λ ↦ κ(P̄)u_λ` | holds | none |
| 5.2 Check `fu₀ = q²Fu₀`, `f^(2)u₀ = q²F^(2)u₀` | `U_q(sl₂)`, `V(2ω)` | `Ku₀ = q²u₀`; `f^(2) = q^(−2)F^(2)K²`, `K²u₀ = q⁴u₀`, product `q²` | holds | none |
| 5.5 integrality over `A` (cited by the three consumers) | `U_q(sl₂)`, `λ = nω` | `G_λ(θ^(m)) = f^(m)u_λ`, `m ≤ n`, an `A`-basis of `V_A(nω)`; kernel spanned by `θ^(m)`, `m > n` | holds | none |
| 5.6 `r(θᵢ^(n)) = Σ vᵢ^(ab)θᵢ^(a) ⊗ θᵢ^(b)` from QuantumEnvelopingAlgebras §1.0 (changed citation) | `n = 2` | QEA Check `r(θ²) = θ²⊗1 + (1+qᵢ²)θ⊗θ + 1⊗θ²`; `(1+qᵢ²)/(qᵢ+qᵢ⁻¹) = qᵢ = qᵢ^(1·1)` | holds | none |
| 5.6 characterization fails over `A_ℚ` | `A₂`, `x = (3θ₁θ₂ + 4θ₂θ₁)/5` | `(9 + 16)/25 = 1`; `x` bar-invariant, not `±G(b)` | holds | none |
| 6.1, 6.4: `V_A(λ)` is that of QuantumEnvelopingAlgebras §4.1 (sampled; changed citation) | `U_q(sl₂)`, `V(2ω)` | `u₀, fu₀, f^(2)u₀ = u₀, q²Fu₀, q²F^(2)u₀`: same `A`-span as `b₀, Fb₀, F^(2)b₀` | holds | none |
| 6.2–6.3 PBW for `w₀` (QEA §2.2; RootSystems §2.2) (sampled) | `A₂`, words `121`, `212` | `ℓ(w₀) = 3 = |Φ⁺|`; three root vectors per word | holds | none |
| 6.3 `ε(U_A) ⊂ A` (QEA §3.1, changed citation) | generators of `U_A` | `ε(Eᵢ^(m)) = ε(Fᵢ^(m)) = 0`, `ε(K_y) = 1`, `ε([Kᵢ; 0 choose m]) = 0` (factor `s = 1` vanishes) | holds | none |
| 7.5 `Θ_(αᵢ) = −(vᵢ − vᵢ⁻¹)Fᵢ ⊗ Eᵢ` (sampled) | degree `αᵢ` | `(Kᵢ − Kᵢ⁻¹ + c[Eᵢ, Fᵢ]) ⊗ Eᵢ = 0` iff `c = −(vᵢ − vᵢ⁻¹)` | holds | none |
| 7.5 Check `Ψ(η ⊗ Fη)` | `U_q(sl₂)`, `V(ω) ⊗ V(ω)` | `η⊗Fη + cFη⊗EFη = η⊗Fη − (v − v⁻¹)Fη⊗η` | holds | none |
| 7.5 action on modules (Bao–Wang 2016 Remark 2.1) | source (BaoWang2016 lines 65–68) | source: `Θ` well defined when `M₁ = ^ωL(λ)` or `M₂ = L(λ)`; README: the same two cases | holds | none |
| 7.6 `Δ(Fᵢ^(n)) = Σ qᵢ^(ab)Fᵢ^(a) ⊗ Fᵢ^(b)Kᵢ^(−a)` (QEA §1.2, changed citation) | `n = 2`, `Δ(Fᵢ) = Fᵢ⊗Kᵢ⁻¹ + 1⊗Fᵢ` | `XY = qᵢ²YX`; `Fᵢ^(2)⊗Kᵢ⁻² + qᵢFᵢ⊗FᵢKᵢ⁻¹ + 1⊗Fᵢ^(2)` | holds | none |
| 7.6 `Θ` preserves integral forms (Bao–Wang 2016 Lemmas 2.2–2.3, Propositions 2.4, 2.6) | source (BaoWang2016 lines 73–149) | source: `Θ` preserves `_AM ⊗ _AL(λ)` and `^ω_AL(λ) ⊗ _AM`; README: same, over `A_𝕜` | holds | none |
| 4.3 `KacMoody 6.2–6.3` (N01) | repository reader `read_citations`, `drop_ambiguous` | bare form: KacMoody 6.2, 6.3 kept; `§§` form: same | holds; sign missing | N01 |
| Fingerprint record, 58 units of this folder `editorial` | head against merge base, every `§` deleted | four reflowed lines, no other difference | editorial is right | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | QuantumEnvelopingAlgebras §§1.0–1.3a | yes | yes | `f`, presentation, Hopf structure, triangular decomposition, Serre theorem |
| 1.1 | QuantumEnvelopingAlgebras §§1.1, 2.3 | yes | yes | `U`; category `O(U)` |
| 1.2 | QuantumEnvelopingAlgebras §§1.1, 1.3, 2.3 | yes | yes | `[Eⱼ, x⁻]`, triangular decomposition, character formula |
| 1.2 | KacMoody §§3.1, 4.4, 6.2 | yes | yes | `L(λ)`, Weyl–Kac, path multiplicities |
| 1.3 | QuantumEnvelopingAlgebras §2.3 | yes | yes | quantum Casimir |
| 1.3 | KacMoody §§3.3, 6.3 | yes | yes | complete reducibility; Littlewood–Richardson |
| 1.5 | QuantumEnvelopingAlgebras §2.3 | yes | yes | Casimir scalars |
| 3.1 | QuantumEnvelopingAlgebras §§1.0–1.1 | yes | yes | skew derivatives, form, `[Eⱼ, x⁻]` |
| 5.2 | QuantumEnvelopingAlgebras §§0.3, 3.1 | yes | yes | signed Laurent binomials for `m ∈ ℤ`; `U_A` torus |
| 5.6 | QuantumEnvelopingAlgebras §1.0 | yes | yes | `r`, form |
| 6.1 | QuantumEnvelopingAlgebras §§2.1–2.3 | yes | yes | `Tᵢ`, root vectors, `O(U)` |
| 6.2 | QuantumEnvelopingAlgebras §§2.2, 3.2 | yes | yes | root vectors, integral PBW |
| 6.3 | QuantumEnvelopingAlgebras §§1.2–1.3, 2.2, 3.1–3.2 | yes | yes | `ε`, decomposition, root vectors, `U_A`, PBW |
| 6.4 | QuantumEnvelopingAlgebras §§3.2–3.3, 4.1–4.2 | yes | yes | PBW, `v = 1`, `V_A(λ)`, `Φ_λ` |
| 7.3 | QuantumEnvelopingAlgebras §1.1, §5.3 | yes | yes | presentation; `U̇_A` |
| 7.5 | QuantumEnvelopingAlgebras §§1.0–1.3, §5.3 | yes | yes | nondegenerate form, `[Eᵢ, y]`; `U̇` |
| 7.6 | QuantumEnvelopingAlgebras §1.2, §5.3 | yes | yes | `Δ(Fᵢ^(n))`; `U̇_A` |
| Layer 6 Dependencies | RootSystems §2.2 | yes | yes | `ℓ(w₀) = |Φ⁺|` |

Downstream use: integrality of the global basis over `A` in every symmetrizable type, as KLRAlgebras, GeometricKLRAlgebras and QuantumGroupsAtRootsOfUnity now cite it, 6 clauses: symmetrizable datum → Conventions, QuantumEnvelopingAlgebras §0.1; `f_A`, `V_A(λ) = U⁻_A u_λ` → 5.2; `G(b) ∈ f_A`, `A`-basis → 5.5; nonzero `G_λ(b)` an `A`-basis of `V_A(λ)`, kernel → 5.5; transport to `U⁻_A` with `ψ`, `ψ_λ`-invariance → 5.6, 0.1; Lusztig's characterization → 5.6 with QuantumEnvelopingAlgebras §1.0.

Overlap check: read QuantumEnvelopingAlgebras (main), QuantumGroupsAtRootsOfUnity (main and this head) and KacMoody (main). `f`, `U`, `U_A` and `V_A(λ)` are QuantumEnvelopingAlgebras' and cited here. `Θ` over `ℚ(v)`, `ψ` on `U̇_A` and finite-type based modules are owned here, and QuantumGroupsAtRootsOfUnity 5.1 and 6.1–6.2 say so. The path crystal is KacMoody's. The change alters no ownership.

Dependency check: `depcheck: 84 roadmaps, 333 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.

Source independence: changed passages only; 6 passages (0.1, 5.2, the action item of 7.5, both items of 7.6, the 5.6 coproduct line) compared with 2 sources (Kashiwara 1993, Bao–Wang 2016), none shared beyond formulas; largest share Banff, 70 of about 195 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Layers 5–7 state Kashiwara's global bases (Kashiwara, Duke 1991 and 1993), Lusztig's characterization of the canonical basis and Bao–Wang's canonical bases of tensor products (Amer. J. Math. 2016), which KLR categorification and the root-of-unity theory consume; README Summary and Downstream consumers, Bao–Wang 2016 §2.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines rest on Kashiwara, Duke Math. J. 63 (1991) and 69 (1993) (venues read on the scans' first pages), Saito, Publ. RIMS 30 (1994), Lusztig, Birkhäuser 1993, and Bao–Wang, Amer. J. Math. 138 (2016), as the README gives them.

- Text change: with every `§` deleted, head and merge base differ only by four reflowed lines (README lines 516–517, 954–956, 1152–1153, 1594–1595). No heading, layer, item or Lean declaration was removed or renumbered.
- Source locators checked against the text: 11 (Kashiwara 1993 (1.2.1)–(1.2.3), (4.2.2); Bao–Wang 2016 Remark 2.1, Lemmas 2.2–2.3, Propositions 2.4 and 2.6, Remark 2.14, with Lusztig 1993 Lemma 24.1.2 and Corollary 24.1.6 as cited there).
- Cross-roadmap citations resolved at the merge base: 16 QuantumEnvelopingAlgebras ids (0.1, 0.3, 1.0–1.3, 1.3a, 2.1–2.3, 3.1–3.3, 4.1–4.2, 5.3), 6 KacMoody ids, RootSystems §2.2. The consumers' citations of §§5.5, 5.6 and 6.4 in the three sibling folders match what those sections state.
- Library: `Suggested.lean` is unchanged. Of the two signature leads, `halfWord` and `halfToFree` need none of the dropped binders.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 14 `sorry` warnings and no error.
- Automatic checks: the worker's run passed every check. My run of the same gate flags only the changes in the three sibling folders the pull request owns, which the worker's run excludes. Supplier gaps: 0.
- Fingerprints: 58 units of this folder are recorded `editorial` and the check reads them so. That is correct for a sign-only change.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- Banff (Kashiwara, CMS Conf. Proc. 16, 1995), Saito (Publ. RIMS 30, 1994) and Lusztig 1993 are not in the sources cache, so their locators in 5.2, 6.1–6.4 and 7.5 were not read. The change does not touch those locators.
- The venue of Bao–Wang 2016 was not checked: the arXiv version 2 text was read, and the README gives the journal.

## Source issues

- none

## For the human reviewers

- none
