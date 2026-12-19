# Review of QuantumGroupsAtRootsOfUnity (pull request #7295 at 2955fbd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 187 changed lines since `1710116`. Accepted, with no findings: the new attributions to KacMoodyPartII Layer 7 (2.1, 5.1, 6.1, 6.2) were checked against that layer on main (identical at its open revision), and the normalisation `Θ = (ψ ⊗ ψ)(Θ^L)` with `Θ⁻¹ = Θ^L`, the new route to the `U`-linearity of `τ ∘ D ∘ Θ` and the based-module statements were recomputed and agree with the supplier. There are two small corrections and one format note, none blocking: 6.1's *Needs:* line no longer lists 5.5, although its statement uses 5.5's `𝐁(λ)`, and one sentence of the description is inexact. Nothing is left for a human to decide.

## C01 — 6.1's *Needs:* line no longer lists 5.5, although its statement uses `𝐁(λ)`, which 5.5 defines

Because the needs graph is read mechanically, 6.1 can now be scheduled before Layer 5, yet it cannot be stated without 5.5. The item at line 877 is "`(V(λ), 𝐁(λ)v_λ)` is a based module", and it identifies this basis with KacMoodyPartII's `{G⁻_λ(b)}` "(KacMoodyPartII §7.1, and 5.4 for `𝐁 = {G(b')⁻}`)". `𝐁(λ) := {b ∈ 𝐁 : b v_λ ≠ 0}` is defined in 5.5 (line 835). The *Needs:* line at line 881 reads "KacMoodyPartII §§7.4, 7.8". On main it began with "5.5", and this change dropped it. KacMoodyPartII §7.8 reaches §7.1 through §7.4, but nothing on the new line reaches 5.4 or 5.5. Smallest change: "*Needs:* 5.5; KacMoodyPartII §§7.1, 7.4, 7.8." This makes no cycle, because 5.5 rests only on 5.1–5.4, 2.1 and suppliers.

## C02 — The description says KacMoodyPartII "cites nothing in QuantumGroupsAtRootsOfUnity", but its References name §§5.1 and 6.1

The sentence reads "KacMoodyPartII cites nothing in QuantumGroupsAtRootsOfUnity, so the new edges make no cycle." KacMoodyPartII's References paragraph on Lusztig 1993 (its README, line 1619) gives Corollary 4.1.3 and 27.1.3 "as cited by QuantumGroupsAtRootsOfUnity §§5.1 and 6.1". Its overview and Downstream consumers also name this roadmap. None of these is a supplier edge: no *Needs:* line or supplier contract of KacMoodyPartII cites this roadmap, and the dependency check finds no cycle. The conclusion therefore stands, but the premise as written is not true. The change keeps both locators in 5.1 and 6.1, so that References line stays valid. Text that would be right: "No *Needs:* line or supplier contract of KacMoodyPartII cites QuantumGroupsAtRootsOfUnity (it names this roadmap as a consumer, and its §§5.1 and 6.1 as where two Lusztig locators were read), so the new edges make no cycle."

## N01 — The new 2.1 item on the `U`-linearity of `τ ∘ D ∘ Θ` (line 547) has a route but no locator

On main, this characterisation carried "Lusztig 1993, Theorem 4.1.2". That locator now stays only in 5.1, attached to the intertwining identity. The route given is complete, and I recomputed it (see the table below). Either cite a source for the braiding, or say that the item is derived from the first item by that route.

## Previous findings

The previous AI report on this roadmap reviewed another pull request (#6828, which adds 10.8–10.9). Its R01, C01–C03 and N02 concern text from that pull request, which this head does not contain. The two pull requests change disjoint parts of this README and merge cleanly. Its N01 (untouched text: 0.3, line 281, "with `ω₁` long") is not carried over. In `B₂` with `α₁ = ε₁ − ε₂` long, `ω₁ = ε₁` and `ω₂ = (ε₁ + ε₂)/2`, so `(ω₁, ω₁) = 2(ω₂, ω₂)`: `ω₁` is the longer fundamental weight exactly when `α₁` is the long simple root. The phrase therefore fixes the labelling correctly. With that labelling, `⟨λ + ρ, θ_s^∨⟩ = 2a + b + 3 < 7` gives the stated alcove `2a + b ≤ 3`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions: `Θ` is the inverse of KacMoodyPartII §7.5's `Θ` | degree `αᵢ` | inverse of `1 − (vᵢ−vᵢ⁻¹)Fᵢ⊗Eᵢ + ⋯` has `+(vᵢ−vᵢ⁻¹)Fᵢ⊗Eᵢ`, matching `Θ_(αᵢ)` of the Conventions | true |
| 2.1 item 1: `Θ = (ψ⊗ψ)(Θ^L)` unique with `ΘΔ(u) = Δ̄(u)Θ`; `Θ⁻¹ = Θ^L` | apply `ψ⊗ψ` to `Δ(u)Θ^L = Θ^LΔ̄(u)`; `sl₂` degree `α`, `2α` | `(ψ⊗ψ)Δ(u) = Δ̄(ψu)`, `(ψ⊗ψ)Δ̄(u) = Δ(ψu)`; degree 2 of `ΘΘ^L`: `(v+v⁻¹)(v−v⁻¹)²[2] − (v−v⁻¹)²[2]² = 0` | true; uniqueness transfers by the bijection |
| 2.1 item 2: `τ∘D∘Θ` is `U`-linear | `m ∈ M_μ`, `n ∈ N_ν`, generators | `D(Eᵢ⊗1)D⁻¹`: factor `q^((αᵢ,ν))` = `Eᵢ⊗Kᵢ`; `D(Kᵢ⁻¹⊗Eᵢ)D⁻¹`: `q^(−(μ,αᵢ)+(μ,αᵢ)) = 1`; `D(Fᵢ⊗Kᵢ)D⁻¹ = Fᵢ⊗1`, `D(1⊗Fᵢ)D⁻¹ = Kᵢ⁻¹⊗Fᵢ` = `τΔ(Fᵢ)τ` | true; N01 on the locator |
| 5.1: `ψ` preserves `U̇_A`, `ψ(u1_λ) = ψ(u)1_λ` | `u = K_y` | `ψ(K_y)1_λ = v^(−⟨λ,y⟩)1_λ = ψ(v^⟨λ,y⟩1_λ)`; KacMoodyPartII §7.3 states it for `U̇_(A_𝕜)` | true |
| 5.1: `V(λ)` based over `ℤ`, `ψ_M = ψ_λ` preserves `V_A(λ)` | `sl₂`, `V(ω)` | `B = {u₊, Fu₊}`, `ψ_λ(Fu₊) = Fu₊`; Kashiwara's `fu₊` gives `v⁻²fu₊` (fails); KacMoodyPartII §§7.4, 7.8 | true |
| 5.1: `Θ·(ψ⊗ψ)(Θ) = 1` | `sl₂` degree `α` | `(v−v⁻¹)F⊗E + (v⁻¹−v)F⊗E = 0`; 5.1 Check `c = v − v⁻¹` versus KacMoodyPartII §7.5's `c = −(v−v⁻¹)` | true |
| 6.1: definition equals KacMoodyPartII §7.4 over `ℤ`, finite-dimensional | conditions (a)–(d); `V(0)` | weight basis ⇔ `B ∩ M_μ` basis; `A_∞ = ℚ[[v⁻¹]] ∩ ℚ(v)`; Lusztig's operators at `∞`; `V(0)`, `B = {1}` based | true |
| 6.1: `(V(λ), 𝐁(λ)v_λ)` based | `sl₂`, `V(2ω)` | `𝐁(2ω)v = {v, Fv, F^(2)v}`; `G⁻_λ(f̃u₀) = v^(−2)·v²Fu₀ = Fu₀`; equals `{G⁻_λ(b)}` | true; C01 on *Needs:* |
| 6.2 item 1: `Θ⁻¹∘(ψ_M⊗ψ_(M'))` is KacMoodyPartII's `Ψ`; integral | `V(ω)⊗V(ω)` | `Θ^L(η⊗Fη) = η⊗Fη − (v−v⁻¹)Fη⊗η` (since `EFη = η`), as in KacMoodyPartII §7.5's Check; coefficient in `A` | true |
| 6.2 last item: `V(λ₁)⊗⋯⊗V(λ_r)` based, `A`-form | `V(ω)⊗V(ω)` | `η◇Fη = η⊗Fη + v⁻¹Fη⊗η`: `Ψ` gives `−(v−v⁻¹) + v = v⁻¹`; basis unitriangular, spans `V_A⊗_A V_A` | true |
| 6.3 (*Needs:* rewritten only) | `V(ω)⊗V(ω)` | `F(η⊗η) = η◇Fη`, `F^(2)(η⊗η) = ((v+v⁻¹)/[2])Fη⊗Fη = Fη⊗Fη`; `B ∩ M[≥2ω]` has 3 elements, quotient `Fη⊗η` | true |
| 6.4 (reference to 6.2's last item) | `r = 2`, `λ = μ = ω` | subquotients `Δ(2ω)`, `Δ(0)`, both multiplicity `1 = N` of 3.3 | true |
| 3.1, 3.2 (*Needs:* rewritten only) | `sl₂`, generic `q` | `dim Δ(nω) = n + 1 = dim V(nω)` (KacMoodyPartII §1.2); `V(ω)⊗V(ω) = V(2ω)⊕V(0)`, `4 = 3 + 1` (§1.3) | citations hold |
| 5.3, 5.5 (*Needs:* rewritten only) | `A₂`; `sl₂` | `T₁(F₂) = F₂F₁ − vF₁F₂`; `𝐁(nω) = {F^(m) : m ≤ n}`, an `A`-basis of `V_A(nω)` (contracts (P), (W) of KacMoodyPartII §§6.3, 6.4) | citations hold |
| Milestone A: KacMoodyPartII §7.5 "uses no crystal bases" | needs closure of §7.5 | §§0.1, 7.3 → §§1.1, 1.2; QuantumEnvelopingAlgebras §§1.0–1.3, 5.3; KacMoody §§3.1, 4.4, 6.2 (path crystal, classical) only | true |
| Scope and ownership, new split | KacMoodyPartII Scope (its line 1469) | both give the integrality of the `Θ_ν`, the two-factor based tensor product, the filtration theorem and base change to this roadmap, and 7.3–7.8 to KacMoodyPartII | one owner each |
| Contracts 7.1, 7.5 | `V(2ω)`; `Θ^LΘ̄^L` | `{G⁻_λ(b)} = 𝐁(λ)v_λ` as above; `Θ^LΘ̄^L = 1` is KacMoodyPartII §7.5's second item | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | QuantumEnvelopingAlgebras 1.2 | yes (main) | yes | coproduct |
| 2.1 | QuantumEnvelopingAlgebras 1.4 | yes | yes | pairing |
| 2.1 | QuantumEnvelopingAlgebras 3.1 | yes | yes | `U_A` |
| 2.1 | QuantumEnvelopingAlgebras 5.3 | yes | yes | `U̇_A` |
| 2.1 | KacMoodyPartII §0.1 | yes (main) | yes | `ψ` |
| 2.1 | KacMoodyPartII §7.5 | yes | yes | existence, uniqueness, `ΘΘ̄ = 1` |
| 3.1 | KacMoodyPartII §1.2 | yes | yes | `V(λ)` unique and simple |
| 3.1 | QuantumEnvelopingAlgebras 3.2 | yes | yes | unchanged |
| 3.1 | ReductiveGroups §10B | yes | yes | unchanged |
| 3.2 | KacMoodyPartII §1.3 | yes | yes | complete reducibility |
| 3.2 | KacMoodyPartII §1.5 | yes | yes | signed modules |
| 3.2 | ReductiveGroups Layer 6 | yes | yes | unchanged |
| 5.1 | KacMoodyPartII §0.1 | yes | yes | `ψ` |
| 5.1 | KacMoodyPartII §5.2 | yes | yes | `ψ_λ` |
| 5.1 | KacMoodyPartII §7.3 | yes | yes | `ψ` on `U̇_A` |
| 5.1 | KacMoodyPartII §7.4 | yes | yes | `ψ_M` preserves `M_A` |
| 5.1 | KacMoodyPartII §7.5 | yes | yes | intertwining identity |
| 5.1 | KacMoodyPartII §7.8 | yes | yes | `V(λ)` based over `ℤ` |
| 5.1 | QuantumEnvelopingAlgebras 3.1 | yes | yes | `U_A` |
| 5.1 | QuantumEnvelopingAlgebras 4.1 | yes | yes | `V_A(λ)` |
| 5.1 | QuantumEnvelopingAlgebras 5.3 | yes | yes | `U̇_A` |
| 5.2 | KacMoodyPartII §5.4 | yes | yes | relation to Kashiwara's form |
| 5.2 | QuantumEnvelopingAlgebras 1.0 | yes | yes | unchanged |
| 5.2 | QuantumEnvelopingAlgebras 1.3 | yes | yes | unchanged |
| 5.2 | QuantumEnvelopingAlgebras 1.4 | yes | yes | unchanged |
| 5.3 | KacMoodyPartII §6.3 | yes | yes | contract (P) |
| 5.3 | QuantumEnvelopingAlgebras 2.2 | yes | yes | unchanged |
| 5.3 | QuantumEnvelopingAlgebras 3.2 | yes | yes | unchanged |
| 5.4 | KacMoodyPartII §6.3 | yes | yes | (G1), (G2) |
| 5.5 | KacMoodyPartII §6.3 | yes | yes | (W) |
| 5.5 | KacMoodyPartII §6.4 | yes | yes | identification of `V_A(λ)` |
| 5.5 | QuantumEnvelopingAlgebras 4.1 | yes | yes | unchanged |
| 6.1 | KacMoodyPartII §7.4 | yes | yes | definition, morphisms |
| 6.1 | KacMoodyPartII §7.8 | yes | yes | `V(λ)` based over `ℤ`; 5.5 missing (C01) |
| 6.2 | KacMoodyPartII §7.5 | yes | yes | `Ψ`, for finite-dimensional factors |
| 6.2 | KacMoodyPartII §7.8 | yes | yes | `T^λ` with `r = 0` over `ℤ` |
| 6.3 | KacMoodyPartII §1.3 | yes | yes | isotypic components |
| 6.3 | QuantumEnvelopingAlgebras 5.3 | yes | yes | unchanged |
| 7.1 | KacMoodyPartII §2.2 | yes | yes | crystal lattices |
| 7.1 | KacMoodyPartII §3.2 | yes | yes | `B(λ)` |
| 7.1 | KacMoodyPartII §5.5 | yes | yes | string property, extremal vectors |
| 7.1 | KacMoodyPartII §6.3 | yes | yes | integrality |
| 7.1 | KacMoodyPartII §6.4 | yes | yes | `V_A(λ)` |
| 7.1 | QuantumEnvelopingAlgebras 3.2 | yes | yes | unchanged |
| 7.1 | QuantumEnvelopingAlgebras 5.3 | yes | yes | unchanged |
| 7.1 | ReductiveGroups §10B | yes | yes | unchanged |
| 7.1 | SchubertGeometry S3.2 | yes | yes | unchanged |
| 7.1 | SchubertGeometry S5.5–S5.6 | yes | yes | unchanged |

- Source locators: in Bao–Wang 2016 (arXiv 1403.0039v2), I checked Theorem 2.7 (generalising Lusztig 27.3.2), the paragraph before Theorem 2.9 (the iteration), §2.1's "basic example", Remark 2.1 (Lusztig Theorem 4.1.2) and Remark 2.14 (Lusztig Corollary 24.1.6). The seeded sample items 3.1, 3.2, 5.3, 5.5, 6.2 and 6.3 fall in changed lines; only 6.2 changes beyond its *Needs:* form.
- Library: `Suggested.lean` is unchanged at this head (no declaration added, removed or restated). It elaborates with 19 `sorry` warnings and nothing else, and has no `set_option`.
- Cross-roadmap citations resolved: 48 (table); inbound citations of 2.1, 5.1, 6.1 and 6.2 from GenericQuantumGroupTensorCategories, QuasiHopfAlgebrasAndTwists, QuantumTypeAWebs, TwoKacMoodyAlgebras and TensorProductAlgebrasAndKnotHomology still resolve (ids and subjects kept).
- Record: no layer, section or item of the README at the merge base is removed, renumbered or retitled. Each statement moved to KacMoodyPartII keeps its statement in place, with "Owned by".
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1710116a25b0 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. No file outside the roadmap folder is changed.
- KacMoodyPartII Layer 7 headings and text are identical on main and at its open revision #7243; the open #6828, which changes this README elsewhere, merges cleanly with this head.

Overlap check: read KacMoodyPartII (main and #7243), SpidersAndWebs, TemperleyLieb and GenericQuantumGroupTensorCategories (main), AffineLieAlgebraTensorCategories (#7192), and the based-module mentions across open heads. The quasi-R-matrix over `ℚ(v)`, `Ψ`, `ψ` on `U̇_A`, based modules and the canonical bases of tensor products are owned by KacMoodyPartII Layer 7 and cited here. The integrality of the `Θ_ν`, the braiding, the two-factor based tensor product and the filtration theorem are owned here, and both READMEs agree. GenericQuantumGroupTensorCategories and AffineLieAlgebraTensorCategories consume 2.1–2.3 here and own none of these objects.

Source independence: changed passages only. 9 passages (2.1 two items, 5.1 three items, 6.1, 6.2 two items, the Layer 6 introduction) were compared with 1 source read (Bao–Wang 2016, §§1–2), and no run of wording is shared beyond formulas. Lusztig 1993 could not be read. The largest share of the README's locators is Sawin 2006 (31 mentions, against 16 for Lusztig 1993), as in the earlier reviews. Contents were not compared, because no layer is added, removed or reordered.

Research link: Layers 5–6 are Lusztig's based-module route (Lusztig 1993, Chapter 27; extended by Bao–Wang 2016) to the Weyl filtrations of tensor products of Paradowski (1994) and Kaneda (1998). These feed the tilting theory behind the headline targets of Andersen (1992) and Sawin (2006). This line rests on the README's Layer 5 introduction and 6.4, and on Bao–Wang 2016 as read.

Scope: mainstream mathematics — the change adds no target or source; it cites KacMoodyPartII Layer 7 for statements already in 2.1, 5.1, 6.1 and 6.2, which rest on Lusztig, Introduction to Quantum Groups (Birkhäuser, 1993) and Bao–Wang, Amer. J. Math. 138 (2016), read on arXiv; venues as the README's references give them.

## Not verifiable

- Lusztig 1993 (a Birkhäuser book, not openly available): Theorem 4.1.2, 24.1.6, 27.1.2, 27.3.1–27.3.2 and 27.3.6 were checked only through Bao–Wang 2016's citations of them. Corollary 4.1.3 and 27.1.3 are cited by no text I read. No remark depends on them.
- The seeded sample items in text this change does not touch (1.2, 2.3, 3.3, 4.1, 4.3, 7.3, 8.1, 10.3, 10.6) were not re-verified against their sources in this review of the change.

## Source issues

- **Misprint** in Bao–Wang 2016 (arXiv 1403.0039v2) at Remark 2.8, p. 4: the source says no quasi-R-matrix variant lies in a completion of `U⁻ ⊗ U⁺`, "instead of `U⁺ ⊗ U⁻` as in Lusztig"; it should be the reverse, since its own Remark 2.1 places Lusztig's `Θ` in `U⁻ ⊗ U⁺`; affects nothing.
- **Misprint** in Bao–Wang 2016 (arXiv 1403.0039v2) at Remark 2.1, p. 2: the source names the factors `M₁` and `M₂` in its sufficient condition for `(⋆)`; it should name them `M` and `M′`, as in the condition itself; affects nothing.

## For the human reviewers

- none
