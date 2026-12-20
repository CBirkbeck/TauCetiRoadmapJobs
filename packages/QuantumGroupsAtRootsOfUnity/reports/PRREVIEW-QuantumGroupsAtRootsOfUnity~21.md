# Review of QuantumGroupsAtRootsOfUnity (pull request #7295 at 2955fbd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 187 changed lines since `1710116`. Accepted, with no findings: each statement now attributed to KacMoodyPartII Layer 7 (in 2.1, 5.1, 6.1 and 6.2) was read against that layer on main, and the normalisation `Θ = (ψ ⊗ ψ)(Θ^L)`, the new route to the `U`-linearity of `τ ∘ D ∘ Θ`, the braiding eigenvalues and the based-module statements were recomputed and agree with the supplier. There are four small corrections and one format note, none blocking: two *Needs:* lines omit a section their statements use, one sentence of the description is inexact, and one remark concerns citation lists the change did not write. Nothing is left for a human to decide.

## C01 — 6.1's *Needs:* line omits 5.5 and KacMoodyPartII §7.1, which its statement uses

The needs graph is read mechanically, so 6.1 can now be scheduled before Layer 5, although its item cannot be stated without it. The item at line 877 is "`(V(λ), 𝐁(λ)v_λ)` is a based module", and it identifies that basis with the supplier's `{G⁻_λ(b)}` by "(KacMoodyPartII §7.1, and 5.4 for `𝐁 = {G(b')⁻}`)". `𝐁(λ)` is defined in 5.5 (line 835) and `𝐁` in 5.4. The *Needs:* line at line 881 reads "KacMoodyPartII §§7.4, 7.8"; on main it began with "5.5". The supplier contract added by this change also says of §7.1 "Used in 6.1", while the paragraph after the milestones (line 116) and Layer 6's Dependencies list §§7.3–7.5 and 7.8 without it. Smallest change: "*Needs:* 5.5; KacMoodyPartII §§7.1, 7.4, 7.8." (5.5 already needs 5.4), with §7.1 added to the two lists. No cycle arises: 5.5 rests on 5.1–5.4, 2.1 and suppliers only.

## C02 — 6.2 states that `(M ⊗ M', B ◇ B')` is a based module, and nothing it cites gives condition (d) for it

With 6.1 now defining a based module by KacMoodyPartII §7.4, condition (d) for `B ◇ B'` is the statement that `(L ⊗ L', B ⊗ B')` is a basis at `v = ∞` for Lusztig's operators. KacMoodyPartII §7.2 proves this for any two integrable modules with bases at `∞`, and its own §7.7 obtains (d) from it ("condition (d) being 7.2"). The *Needs:* line of 6.2 (line 901) is "6.1, 5.1, 2.1; KacMoodyPartII §§7.5, 7.8", and §7.2 is cited nowhere in this README, so an implementer of the third item (line 896), which is for two arbitrary finite-dimensional based modules and so is not covered by §7.7, is not led to it. Adding §7.2 to that line, to Layer 6's Dependencies and to the supplier contract would close this.

## C03 — The description says KacMoodyPartII "cites nothing in QuantumGroupsAtRootsOfUnity", but its References name §§5.1 and 6.1

The sentence is "KacMoodyPartII cites nothing in QuantumGroupsAtRootsOfUnity, so the new edges make no cycle." KacMoodyPartII's References (its README, line 1619) give Lusztig's Corollary 4.1.3 and 27.1.3 "as cited by QuantumGroupsAtRootsOfUnity §§5.1 and 6.1", and its overview, Downstream consumers and Scope name this roadmap. None of these is a supplier edge, and the dependency check finds no cycle, so the conclusion holds; the premise does not. Both locators are still in 5.1 and 6.1 at this head. Text that would be right: "No *Needs:* line or supplier contract of KacMoodyPartII cites QuantumGroupsAtRootsOfUnity (it names this roadmap as a consumer, and its §§5.1 and 6.1 as where two Lusztig locators were read), so the new edges make no cycle."

## C04 — Untouched text: README, the QuantumEnvelopingAlgebras lists on the *Needs:* lines of 2.1, 5.1, 5.2, 5.3 and in the Dependencies of Layers 2, 5 and 6

The description says the KacMoodyPartII citations were rewritten "so that the section tooling reads them". The QuantumEnvelopingAlgebras lists on the same lines keep main's bare form, and the content repository's citation reader loses part of each: this roadmap has its own sections 1.3, 1.4, 3.1, 3.2, 4.1 and 5.3, so in "QuantumEnvelopingAlgebras 1.2, 1.4, 3.1, 5.3" (2.1, line 559) only 1.2 is kept as a supplier section, and likewise 4.1 and 5.3 are lost in 5.1 (line 774), 1.3 and 1.4 in 5.2 (line 793), 3.2 in 5.3 (line 814), and most of the lists in the Dependencies at lines 596, 848 and 955. I ran the reader on this head to confirm each. The roadmap-level edge survives, since each list's first id is kept; the section-level edges do not. The wording is main's, so this is for a separate change: "QuantumEnvelopingAlgebras §§1.2, 1.4, 3.1 and 5.3", and so on.

## N01 — The new item of 2.1 on the `U`-linearity of `τ ∘ D ∘ Θ` (line 547) has a route but no locator

On main this characterisation carried "Lusztig 1993, Theorem 4.1.2", which now stands only in 5.1 beside the intertwining identity. The route is complete (recomputed in the table), so either a locator for the braiding, or the words "derived from the previous item", would do.

## Previous findings

The previous report read this same head and had no findings. Its two small corrections and its format note are not repaired, the head being unchanged: they are C01, C03 and N01 above (C01 widened to §7.1). C02 and C04 are new.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions: `Θ` is the inverse of KacMoodyPartII §7.5's `Θ` | degree `αᵢ`, `u = Eᵢ` | terms `X ⊗ Eᵢ` of `ΘΔ(Eᵢ) − Δ̄(Eᵢ)Θ`: `(Kᵢ − Kᵢ⁻¹ − c[Eᵢ,Fᵢ]) ⊗ Eᵢ`, zero iff `c = vᵢ − vᵢ⁻¹`; §7.5 has `−(vᵢ − vᵢ⁻¹)` | true |
| 2.1 item 1: `Θ = (ψ⊗ψ)(Θ^L)`, unique with `ΘΔ(u) = Δ̄(u)Θ`, `Θ⁻¹ = Θ^L` | apply `ψ⊗ψ` to `Δ(u)Θ^L = Θ^LΔ̄(u)` | `(ψ⊗ψ)Δ(u) = Δ̄(ψu)`, `(ψ⊗ψ)Δ̄(u) = Δ(ψu)`, giving `Δ̄(u')Θ = ΘΔ(u')`; `Θ^LΘ̄^L = 1` gives `Θ⁻¹ = Θ^L` | true |
| 2.1 item 2: `τ∘D∘Θ` is `U`-linear | `m ∈ M_μ`, `n ∈ N_ν`, `u = Eᵢ` | `D(Eᵢ⊗1)D⁻¹`: `q^((μ+αᵢ,ν)−(μ,ν)) = q^((αᵢ,ν))`, so `Eᵢ⊗Kᵢ`; `D(Kᵢ⁻¹⊗Eᵢ)D⁻¹`: `q^(−(αᵢ,μ)+(μ,αᵢ)) = 1`; sum `= τΔ(Eᵢ)τ` | true; N01 |
| Conventions Check: eigenvalues of `c` on `V(ω)⊗V(ω)`, `SL₂` | weight 0, basis `η⊗Fη`, `Fη⊗η` | matrix has trace `s⁻¹(s² − s⁻²) = s − s⁻³`, determinant `−s⁻²`: eigenvalues `s`, `−s⁻³`; `c(η⊗Fη + q⁻¹Fη⊗η) = s·(same)` | true |
| 5.1: `ψ` preserves `U̇_A`, `ψ(u1_λ) = ψ(u)1_λ` | KacMoodyPartII §7.3, second item | supplier states both, for `U̇_(A_𝕜)`, `𝕜 = ℤ` gives `U̇_A` | true |
| 5.1: `V(λ)` based over `ℤ`, `M_A = V_A(λ)`, `ψ_M = ψ_λ` preserves it | `sl₂`, `V(ω)` | `B = {u₊, Fu₊}`, `ψ_λ(Fu₊) = Fu₊`; Kashiwara's `fu₊ = vFu₊` has `ψ_λ(fu₊) = v⁻²fu₊`; §§7.4 (first item), 7.8 | true |
| 5.1: `Θ·(ψ⊗ψ)(Θ) = 1` | `sl₂`, degree `α` | `(v − v⁻¹)F⊗E + (v⁻¹ − v)F⊗E = 0`; equals §7.5's `Θ̄^LΘ^L = 1` | true |
| 6.1: definition equals §7.4 over `ℤ`, finite-dimensional | conditions (a)–(d) | weight vectors; `A`-span stable under `U̇_A`; `ψ_M`; `A_∞ = ℚ[[v⁻¹]] ∩ ℚ(v)` span a basis at `∞` (§7.1); `V(0)`, `B = {1}` | true |
| 6.1: `(V(λ), 𝐁(λ)v_λ)` based | `sl₂`, `V(2ω)` | `G⁻_λ(f̃u₀) = v⁻²·v²Fu₀ = Fu₀`; `𝐁(2ω)v = {v, Fv, F^(2)v}`; §7.1: `G⁻_λ(b)` are the nonzero `G(b')⁻u_λ` | true; C01 |
| 6.2 item 1: `Θ⁻¹∘(ψ_M⊗ψ_(M'))` is §7.5's `Ψ`; integral | `V(ω)⊗V(ω)` | `Θ^L(η⊗Fη) = η⊗Fη − (v − v⁻¹)Fη⊗η` (using `EFη = η`), as §7.5's Check; `Θ⁻¹_ν = (ψ⊗ψ)(Θ_ν) ∈ U_A^-⊗U_A^+` by 5.1's own item | true |
| 6.2 item 3 (affected by 6.1's definition) | `V(ω)⊗V(ω)` | classes of `B◇B'` and `B⊗B'` agree mod `v⁻¹`; basis at `∞` of the tensor product is §7.2 | true; C02 |
| 6.2 last item: `V(λ₁)⊗⋯⊗V(λ_r)` based, `A`-form | `V(ω)⊗V(ω)` | `η◇Fη = η⊗Fη + cFη⊗η`, `c̄ − (v − v⁻¹) = c` gives `c = v⁻¹`; `= F(η⊗η)`; §7.8 with `r = 0` | true |
| 6.4 (reference to 6.2's last item) | `r = 2`, `λ = μ = ω` | subquotients `Δ(2ω)`, `Δ(0)`, dimensions `3 + 1 = 4` | true |
| Milestone A: §7.5 "uses no crystal bases" | needs closure of §7.5 | §§0.1, 7.3 → §§1.1, 1.2 → QuantumEnvelopingAlgebras and KacMoody's path crystals (classical); no section of Layers 2–5 | true |
| Scope and ownership, new split | KacMoodyPartII Scope, its line 1469 | both sides give `ψ` on `U_A`, integrality of `Θ_ν`, two-factor based tensor product, filtration theorem here; §§7.3–7.5, 7.7–7.8 there | one owner each |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | QuantumEnvelopingAlgebras 1.2 | yes (main) | yes | coproduct |
| 2.1 | QuantumEnvelopingAlgebras 1.4 | yes | yes | pairing; C04 on the form |
| 2.1 | QuantumEnvelopingAlgebras 3.1 | yes | yes | `U_A` |
| 2.1 | QuantumEnvelopingAlgebras 5.3 | yes | yes | `U̇_A` |
| 2.1 | KacMoodyPartII §0.1 | yes (main) | yes | `ψ` |
| 2.1 | KacMoodyPartII §7.5 | yes | yes | existence, uniqueness, `ΘΘ̄ = 1` |
| 3.1 | KacMoodyPartII §1.2 | yes | yes | `V(λ)` |
| 3.1 | QuantumEnvelopingAlgebras 3.2 | yes | yes | unchanged |
| 3.1 | ReductiveGroups §10B | yes | yes | unchanged |
| 3.2 | KacMoodyPartII §1.3 | yes | yes | complete reducibility |
| 3.2 | KacMoodyPartII §1.5 | yes | yes | signed modules |
| 3.2 | ReductiveGroups Layer 6 | yes | yes | unchanged |
| 5.1 | KacMoodyPartII §0.1 | yes | yes | `ψ` |
| 5.1 | KacMoodyPartII §5.2 | yes | yes | `ψ_λ`, `V_A(λ)` |
| 5.1 | KacMoodyPartII §7.3 | yes | yes | `ψ` on `U̇_A` |
| 5.1 | KacMoodyPartII §7.4 | yes | yes | `ψ_M` preserves `M_A` |
| 5.1 | KacMoodyPartII §7.5 | yes | yes | intertwining identity |
| 5.1 | KacMoodyPartII §7.8 | yes | yes | `V(λ)` based over `ℤ` |
| 5.1 | QuantumEnvelopingAlgebras 3.1 | yes | yes | `U_A` |
| 5.1 | QuantumEnvelopingAlgebras 4.1 | yes | yes | `V_A(λ)` |
| 5.1 | QuantumEnvelopingAlgebras 5.3 | yes | yes | `U̇_A` |
| 5.2 | KacMoodyPartII §5.4 | yes | yes | Lusztig's normalization |
| 5.2 | QuantumEnvelopingAlgebras 1.0 | yes | yes | unchanged |
| 5.2 | QuantumEnvelopingAlgebras 1.3 | yes | yes | unchanged |
| 5.2 | QuantumEnvelopingAlgebras 1.4 | yes | yes | unchanged |
| 5.3 | KacMoodyPartII §6.3 | yes | yes | contract (P) |
| 5.3 | QuantumEnvelopingAlgebras 2.2 | yes | yes | unchanged |
| 5.3 | QuantumEnvelopingAlgebras 3.2 | yes | yes | unchanged |
| 5.4 | KacMoodyPartII §6.3 | yes | yes | (G1), (G2) |
| 5.5 | KacMoodyPartII §6.3 | yes | yes | (W) |
| 5.5 | KacMoodyPartII §6.4 | yes | yes | the two `V_A(λ)` agree |
| 5.5 | QuantumEnvelopingAlgebras 4.1 | yes | yes | unchanged |
| 6.1 | KacMoodyPartII §7.4 | yes | yes | definition, morphisms |
| 6.1 | KacMoodyPartII §7.8 | yes | yes | `V(λ)` based over `ℤ`; C01 |
| 6.2 | KacMoodyPartII §7.5 | yes | yes | `Ψ`, finite-dimensional factors |
| 6.2 | KacMoodyPartII §7.8 | yes | yes | `T^λ`, `r = 0`, over `ℤ`; C02 |
| 6.3 | KacMoodyPartII §1.3 | yes | yes | isotypic components |
| 6.3 | QuantumEnvelopingAlgebras 5.3 | yes | yes | unchanged |
| 7.1 | KacMoodyPartII §2.2 | yes | yes | crystal lattices |
| 7.1 | KacMoodyPartII §3.2 | yes | yes | `B(λ)` |
| 7.1 | KacMoodyPartII §5.5 | yes | yes | properties of global bases |
| 7.1 | KacMoodyPartII §6.3 | yes | yes | integrality |
| 7.1 | KacMoodyPartII §6.4 | yes | yes | `V_A(λ)` |
| 7.1 | QuantumEnvelopingAlgebras 3.2 | yes | yes | unchanged |
| 7.1 | QuantumEnvelopingAlgebras 5.3 | yes | yes | unchanged |
| 7.1 | ReductiveGroups §10B | yes | yes | unchanged |
| 7.1 | SchubertGeometry S3.2 | yes | yes | unchanged |
| 7.1 | SchubertGeometry S5.5–S5.6 | yes | yes | unchanged |

- Source locators: 5 checked in Bao–Wang 2016 (arXiv 1403.0039v2): §2.1 "a basic example" (BaoWang2016 line 59), Remark 2.1 for Lusztig's Theorem 4.1.2 (line 65), §1 for 24.1.6 (line 45), Theorem 2.7 for 27.3.2 (line 157), the paragraph before Theorem 2.9 for 27.3.6 (lines 179–192).
- Seeded sample in changed text: 2.1, 5.1 (statements), 3.1, 3.2, 5.2, 5.3, 5.4 (citation form only); rows above.
- Library: `Suggested.lean` has no change; it elaborates with 19 `sorry` warnings and no other message, and has no `set_option`.
- Cross-roadmap citations resolved: 48 (table). Inbound citations of §§2.1, 5.1 and 6.1 from QuantumTypeAWebs, QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, TwoKacMoodyAlgebras and KacMoodyPartII still resolve: ids and subjects are kept.
- Record: no layer, section or item of the README at the merge base is removed, renumbered or retitled; each statement handed to KacMoodyPartII keeps its statement in place with "Owned by".
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1710116a25b0 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; no file outside the folder is changed; `metadata.toml` has `core = true`.
- KacMoodyPartII Layer 7 is the same text on main and at its open revision; the other open pull request that changes this README merges cleanly with this head.

Overlap check: read KacMoodyPartII (main and its open revision), SpidersAndWebs and TemperleyLieb (main), GenericQuantumGroupTensorCategories. The quasi-R-matrix over `ℚ(v)`, `Ψ`, `ψ` on `U̇_A`, based modules and the canonical bases of `V(λ₁) ⊗ ⋯ ⊗ V(λ_r)`: owner KacMoodyPartII Layer 7, cited here. The integrality of the `Θ_ν`, the braiding, the based tensor product of two arbitrary finite-dimensional based modules and the filtration theorem: owner this roadmap, as KacMoodyPartII's Scope also says. The other three share none of these.

Source independence: changed passages only. 9 passages (2.1 two items, 5.1 three items, 6.1's definition and item, 6.2's first and last items) compared with 1 source read (Bao–Wang 2016, §§1–2), none shared beyond formulas and the three quoted words "a basic example". Lusztig 1993 could not be read. By mentions, Sawin 2006 has 31 and Lusztig 1993 has 16 (several works of Andersen together 54); contents not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 are Lusztig's based-module route (Lusztig 1993, Chapter 27; extended by Bao–Wang 2016) to the Weyl filtrations of tensor products of Paradowski (1994) and Kaneda (1998), which feed the tilting theory behind the headline targets of Andersen (1992) and Sawin (2006). Rests on the README's Layer 5 introduction and 6.4, and on Bao–Wang 2016 as read.

Scope: mainstream mathematics — the change adds no target or source; it cites KacMoodyPartII Layer 7 for statements already in 2.1, 5.1, 6.1 and 6.2, which rest on Lusztig, Introduction to Quantum Groups (Birkhäuser, 1993) and Bao–Wang, Amer. J. Math. 138 (2016), read on arXiv; venues as the README's references give them.

## Not verifiable

- Lusztig 1993 (a Birkhäuser book with no open copy): Theorem 4.1.2, 24.1.6, 27.1.2, 27.3.1–27.3.2 and 27.3.6 were checked only through Bao–Wang 2016's citations of them; Corollary 4.1.3 and 27.1.3 are cited by no text I read. No remark depends on them.
- The seeded sample items in text the change neither touches nor affects (1.1, 1.2, 1.3, 4.2, 8.2, 8.3, 9.2, 10.6) were not checked against their sources in this review of the change.

## Source issues

- **Misprint** in Bao–Wang 2016 (arXiv 1403.0039v2) at Remark 2.8, p. 4: the source says no variant of the quasi-R-matrix lies in a completion of `U⁻ ⊗ U⁺`, contrasting it with `U⁺ ⊗ U⁻` in Lusztig; it should be the reverse, since its Remark 2.1 places Lusztig's `Θ` in a completion of `U⁻ ⊗ U⁺`; affects nothing.
- **Misprint** in Bao–Wang 2016 (arXiv 1403.0039v2) at Remark 2.1, p. 2: the source names the factors `M₁` and `M₂` in its sufficient condition for `(⋆)`; it should name them `M` and `M′`, as in the condition itself; affects nothing.

## For the human reviewers

- none
