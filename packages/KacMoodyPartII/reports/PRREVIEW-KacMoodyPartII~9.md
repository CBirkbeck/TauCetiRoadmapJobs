# Review of KacMoodyPartII (pull request #7176 at eb1b299)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 553 changed lines since `18f1497`. I checked that this head repairs every finding and small correction of the previous review, recomputed the Checks and exponents of Layer 7 that the repair touched, reread the changed passages against Bao–Wang 2016, Bao–Wang 2018 and Watanabe at their locators, resolved the supplier citations against QuantumEnvelopingAlgebras and QuantumGroupsAtRootsOfUnity on main, and elaborated `Suggested.lean`. The mathematics of Layer 7 holds and both earlier findings are repaired. One finding remains, of one line: the Dependencies paragraph of Layer 7 cites QuantumEnvelopingAlgebras 5.3 in a form the repository's tools read as this roadmap's own 5.3, so that supplier citation is dropped. There are no small corrections and two format notes on untouched text. Two points of coordination are left to the human reviewers.

## R01 (P2) — The Dependencies paragraph of Layer 7 cites QuantumEnvelopingAlgebras 5.3 without a sign, and the citation is read as this roadmap's own 5.3

The layer's supplier edge to the modified algebra `U̇` is lost from its Dependencies paragraph: the merge order and the layer graph are built from these lines, and this roadmap has a section 5.3 of its own (the global basis of `V(λ)`), so the bare id after "and" is taken for it.

The line is "Layers 0–3 and 5; QuantumEnvelopingAlgebras 1.0–1.3 and 5.3. §7.8 also uses 6.3–6.4." (README line 1331). Reading it with the repository's own citation reader (`.github/scripts/gen_umbrella.py`, `read_citations` then `drop_ambiguous` with this README's ids) gives QuantumEnvelopingAlgebras 1.0 and 1.3 and drops 5.3. The Needs lines of 7.3–7.6, which write `QuantumEnvelopingAlgebras §§1.0–1.3, §5.3` and `§1.2, §5.3`, are read in full.

Smallest change: write the line as "Layers 0–3 and 5; QuantumEnvelopingAlgebras §§1.0–1.3 and 5.3. §7.8 also uses 6.3–6.4." With that wording the same reader returns 1.0, 1.3 and 5.3.

## N01 — Untouched text: README 4.1 (line 622) and 6.3 (line 968)

The locator "(Joseph 1995, §6.4)" stands alone on line 622, and line 968 runs to 118 characters.

## N02 — Untouched text: README 1.4 (line 373)

Lusztig's form on `V(λ)` is cited as "(Lusztig 1993)" with no chapter or section.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 7.1 `f̃ᵢ = qᵢ^⟨μ,hᵢ⟩F̃ᵢ`, `ẽᵢ = qᵢ^(−⟨μ,hᵢ⟩−2)Ẽᵢ` | general `n`, `m = ⟨μ,hᵢ⟩`; `V(ω)`; `V(2ω)` | `(FK)ⁿ = q^(−n(n−1))FⁿKⁿ`; exponent on `M_(μ+nα)`: `−n²+n+nm+2n² = n(n+1+m)`; `(n+1)(n+m)−n(n+1+m) = m`; `(n−1)(n+m+2)−n(n+1+m) = −m−2`; `fu₊ = vFu₊`; `ẽ(Fu₀) = v⁻²u₀` | holds | none |
| 7.1 `G⁻_λ(b) = v^(−c(β)−⟨λ,κβ⟩)G_λ(b)` (changed) | 0.1's `κ(x) = q^(c(β))x⁻K_(κβ)`; `V(2ω)`, `β = α`; step `β → β+αᵢ` | `κ(x)u_λ = v^(c(β)+⟨λ,κβ⟩)x⁻u_λ`; `c(α) = 1−1 = 0`, `⟨2ω,κα⟩ = 2`, sum 2 = exponent in `κ(θ)u₀ = v²Fu₀`; growth `−(β,αᵢ)+dᵢ⟨λ,hᵢ⟩ = dᵢ⟨λ−β,hᵢ⟩` | holds; no clash with 1.4's `N(β)` | none |
| 7.2 reversed tensor rule | `V(ω)⊗V(ω)`; `V(ω)⊗V(2ω)` | highest vectors `η⊗Fη − vFη⊗η`, `η⊗Fη₂ − v[2]Fη⊗η₂`; components `[2]⁻¹ ∈ v⁻¹A_∞`, `(v²+1+v⁻²)⁻¹ ∈ v⁻²A_∞`; Watanabe (3): same inequalities | holds | none |
| 7.3 `^ωV(λ) ∈ O_int` exactly when `V(λ)` is finite-dimensional (changed) | `⟨λ,hᵢ⟩ = 0` all `i`; `V(λ)` infinite-dimensional | `Fᵢu_λ = 0`, `dim = 1`; if all `F`-words of length `N` kill `u_λ`, weights have height `< N` and `I` is finite, so `dim < ∞` | holds in both directions | none |
| 7.5 `Θ_(αᵢ)` | degree `αᵢ` | `cEF⊗E + K⊗E − cFE⊗E − K⁻¹⊗E = (c/(vᵢ−vᵢ⁻¹)+1)(K−K⁻¹)⊗E`; zero iff `c = −(vᵢ−vᵢ⁻¹)` | holds | none |
| 7.5 negative control `U⁺⊗U⁻` | second factor of degree `αᵢ` | `(K⊗E)(x⁺_ν⊗y⁻_(−ν))` has second degree `αᵢ−ν`: only `ν = 0`; leaves `(K−K⁻¹)⊗E ≠ 0` | holds | none |
| 7.5 remark on `V(λ)⊗^ωV(μ)` (changed) | `V(μ)` finite-dimensional; `V(λ)` finite-dimensional | `U⁺_ν` acts on `^ωV(μ)` as `U⁻_(−ν)` on `V(μ)`: zero for large `ν`; `U⁻_(−ν)V(λ) = 0` for large `ν`; either meets the action item | holds | none |
| 7.5 Check `Ψ(η⊗Fη)` | `V(ω)⊗V(ω)` | `η⊗Fη − (v−v⁻¹)Fη⊗EFη`, `EFη = η` | holds | none |
| 7.5 `ΘΘ̄ = 1` locators (changed) | Bao–Wang 2018 (2.6); QuantumGroupsAtRootsOfUnity 5.1 | (2.6) on finite-dimensional modules, citing Lusztig §4.1; 5.1 cites Theorem 4.1.2 and Corollary 4.1.3 | as the README now says | none |
| 7.7 canonical basis | `V(ω)⊗V(ω)`; `V(ω)⊗V(2ω)` | `c = v⁻¹`: `v − (v−v⁻¹) = v⁻¹`; `F(η⊗η) = η⊗Fη + v⁻¹Fη⊗η`; `(v−v⁻¹)[2] = v²−v⁻²`, `c = v⁻²`: `v² − (v²−v⁻²) = v⁻²`; Bao–Wang Theorems 2.7, 2.9 match | holds | none |
| `BasedModule` (changed: field `integrable`) | README 7.4 against the structure | `IsIntegrable` = type-1 weight module with `Eᵢ`, `Fᵢ` locally nilpotent; fields (a)–(d) present; `psi_K` sends `K_y` to `K_(−y)` | agrees with 7.4 | none |
| Scope bullet for QuantumGroupsAtRootsOfUnity (changed) | its 2.1, 5.1, 6.1, 6.2 on main | 2.1 item 1: existence and uniqueness; 5.1: `ψ` on `U_A`, `U_A^±`, `U̇_A`, `ψ_λ`, `ΘΘ̄ = 1`; 6.2 has four items, the first three for arbitrary pairs using integral `Θ`, the last `V(λ₁)⊗⋯⊗V(λ_r)` | bullet and Downstream (B) match | none |
| Layer 7 Dependencies line | repository's citation reader | reads QuantumEnvelopingAlgebras 1.0, 1.3; drops 5.3 (this README defines 5.3); with `§§` reads 1.0, 1.3, 5.3 | citation lost | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.3 | QuantumEnvelopingAlgebras §1.1 | yes (main) | yes: presentation of `U` | relations for `ω` |
| 7.3 | QuantumEnvelopingAlgebras §5.3 | yes | yes: `U̇`, `1_λ`, `U̇_A` generated by `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` | |
| 7.4 | QuantumEnvelopingAlgebras §5.3 | yes | yes | |
| 7.5 | QuantumEnvelopingAlgebras §§1.0–1.3 | yes | yes: pairing perfect in each degree (1.0), `[Eᵢ, x⁻]` (1.1), `Δ` (1.2), triangular decomposition (1.3) | |
| 7.5 | QuantumEnvelopingAlgebras §5.3 | yes | yes | |
| 7.6 | QuantumEnvelopingAlgebras §1.2 | yes | yes: `Δ(Fᵢ^(n)) = Σ qᵢ^(ab)Fᵢ^(a)⊗Fᵢ^(b)Kᵢ^(−a)` | |
| 7.6 | QuantumEnvelopingAlgebras §5.3 | yes | yes | |
| Layer 7 Dependencies | QuantumEnvelopingAlgebras 1.0–1.3 and 5.3 | yes | yes | 5.3 written without a sign: R01 |
| Downstream (Θ), (B); Scope | QuantumGroupsAtRootsOfUnity 2.1, 5.1, 6.1, 6.2 | yes (main) | yes, as now described | consumer |

- Previous review (of 7b732c4), finding by finding:
  - R01 (two owners of `Θ`, `ψ` on `U̇_A`, based modules): repaired in this folder. The Scope bullet now reads "The first item of its 2.1 … its 5.1 apart from `ψ` on `U_A` and `U_A^±` … its 6.1 and the last item of its 6.2 are the finite-type cases of 7.3–7.8 … and are owned here", and Downstream (B) says "the last item of its 6.2". The matching citation inside QuantumGroupsAtRootsOfUnity is outside this folder (human reviewers).
  - R02 (remarks false at `λ = 0`): repaired; 7.3 "in general not in `O_int` (it is exactly when `V(λ)` is finite-dimensional …)", 7.5 "does not in general carry such a `Ψ` (it does when `V(λ)` or `V(μ)` is finite-dimensional …)".
  - C01 repaired (Corollary 4.1.3 and 27.1.3 attributed to QuantumGroupsAtRootsOfUnity 5.1 and 6.1, both verified there). C02 repaired ("follows Bao–Wang" removed). C03 repaired (`c(β) + ⟨λ, κβ⟩` of 0.1). C04 repaired ("no Tau Ceti roadmap states"). C05 repaired (field `integrable`). C06 repaired (description rewritten).
  - N01 repaired (no changed line over 100 characters). N02 repaired (7.6 Needs lists §5.2). N03, N04: untouched text, kept as N01, N02 here.
- Source locators checked this round: 14.
  - Bao–Wang 2016: §2.1 (basic example), Remark 2.1, §2.2 (`ω`, Lemma 24.1.2 as cited), Propositions 2.4, 2.6, §2.3, Theorems 2.7, 2.9, Remark 2.8 and the paragraph after it (BaoWang2016 lines 56–204).
  - Bao–Wang 2018: §2.3, (2.4), (2.6) (BaoWang2018 lines 431, 484–512).
  - Watanabe: §2.5 (3) (Watanabe2021 lines 443–468).
- Library and supplier declarations opened: `IsIntegrable`, `IsTypeOneWeightModule`, `weightSpace`, `InOint` in `TauCetiRoadmap/KacMoodyPartII/Suggested.lean`; QuantumEnvelopingAlgebras 1.0, 1.2, 5.3 and QuantumGroupsAtRootsOfUnity 2.1, 5.1, 6.1, 6.2 on main.
- Record: the change removes no heading, layer id or item; Layers 0–6 keep every item (the only removed lines are in the overview, Conventions, Scope and References).
- Dependency check: `depcheck: 47 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else; no `set_option`. The 8 new declarations carry their binders explicitly; the two binders reported lost belong to untouched declarations whose types do not use them. One-tactic probe, by reading: none of the 4 new theorems closes in one tactic (each asserts existence of operators or of a based module).
- Automatic checks: all passed; the only note is the bare `import Mathlib` (form).
- Downstream use: canonical basis of `T^λ` (7.7), 7 clauses: datum → QuantumEnvelopingAlgebras 0.1; `λⱼ ∈ X⁺` → Conventions; `V(λ)` → 1.2; `^ωV(λ)` → 7.3; module structure on `T^λ` → QuantumEnvelopingAlgebras 1.2; `Ψ` → 7.5; uniqueness, existence and bases → 7.7 with 7.4, 7.6, 7.8. Not statable in Lean (coproduct), as the module docstring says.

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity (main and its open revision, same 2.1, 5.1, 6.1, 6.2), KLRAlgebras, TensorProductAlgebrasAndKnotHomology, GeometricKLRAlgebras, CyclotomicHeckeAlgebras. `U̇`, `Δ`, the form on `f`: QuantumEnvelopingAlgebras, cited. `Θ`, `ψ` on `U̇_A`, based modules and `V(λ₁)⊗⋯⊗V(λ_r)` in finite type: owned here by the Scope bullet, still stated in QuantumGroupsAtRootsOfUnity (human reviewers). TensorProductAlgebrasAndKnotHomology and CyclotomicHeckeAlgebras consume these through QuantumGroupsAtRootsOfUnity and Lusztig and own none. Integrality over `ℤ[v, v⁻¹]` in symmetric type: GeometricKLRAlgebras 3.6, not claimed here.

Source independence: changed passages only: 8 passages compared with 3 sources (Bao–Wang 2016, Bao–Wang 2018, Watanabe); none shared beyond formulas, standard names and statements the mathematics forces (the lists of Theorems 2.7 and 2.9). Largest share: Lusztig 1993 (not read), then Bao–Wang 2016. Contents compared with Bao–Wang 2016 §§2.1–2.4: independent; Layer 7's order is forced by its Needs lines.

Research link: Layer 7 states Bao–Wang 2016's canonical bases of `^ωV(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` (Theorems 2.7, 2.9), extending Lusztig 1992/1993, Chapter 27, beyond finite type. These are the bases Webster's categorification realises (Bao–Wang 2016, Theorem 2.12), and Bao–Wang 2018 builds its ıcanonical bases on based modules. Rests on Bao–Wang 2016 §§1, 2.4 and the README.

Scope: mainstream mathematics — Layer 7 states Bao–Wang, Amer. J. Math. 138 (2016), 1731–1738, extending Lusztig, Introduction to Quantum Groups, Birkhäuser (1993), Ch. 27, with `Θ` as in Bao–Wang, Invent. Math. 213 (2018); both journal venues were verified from their arXiv journal references; no source author matches the pull request's author.

## Not verifiable

- Lusztig 1993, all Layer 7 locators (3.1.3, Theorem 4.1.2, §4.1, Corollary 4.1.3, 24.1.2, 24.1.6, 24.3.3, 27.1.2–27.1.3, 27.3.1–27.3.2, 27.3.6): no legal copy; checked only against the citations in Bao–Wang 2016, Bao–Wang 2018 and QuantumGroupsAtRootsOfUnity, as the README itself says.
- Lusztig 1992 (PNAS) and Webster 2015: not read; cited only for scope.

## Source issues

- **Misprint** in BaoWang2016 at Remark 2.8, p. 4: the source says no quasi-R-matrix variant exists in a completion of `U⁻ ⊗ U⁺`, "instead of" Lusztig's `U⁺ ⊗ U⁻`; it should be the reverse, as Remark 2.1 places Lusztig's `Θ` in `U⁻ ⊗ U⁺`; affects nothing.
- **Misprint** in BaoWang2016 at Remark 2.1, p. 2: condition (⋆) is said to hold when `M1 = ωL(λ)` or `M2 = L(λ)`; it should name the factors `M` and `M′` of the preceding paragraph; affects nothing.

## For the human reviewers

- Coordination: QuantumGroupsAtRootsOfUnity on main (2.1, 5.1, 6.1, last item of 6.2) still states as its own targets what this roadmap's Scope now records as owned by Layer 7, and cites no Layer 7 section. Removing the second owner needs a revision of that roadmap.
- Coordination: #7243 also revises this folder (integrality of the global basis over `ℤ[v, v⁻¹]` for every symmetrizable datum) and conflicts in both files. Once both are merged, Layer 7's restriction of `𝕜 = ℤ` to finite type (7.8, and the Scope's "would need them") is to be reconciled by whichever is rebased second.
- Not tested: Lusztig 1993, the most cited source of Layer 7, could not be read. Wording and arrangement of the changed passages were compared with Bao–Wang 2016, Bao–Wang 2018 and Watanabe only.
