# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at c7633b6)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 348 changed lines since `c5393aa`. Every added or changed passage was read in full and recomputed: the presentation of charts as Kummer frames (2.1), the definition of a Breuil–Kisin module of `L` restricted to `Γ'` and the three-step route that `N(L) = M(L)^𝒦` is one (5.6, 5.8, with the second inclusion of (h)), uniqueness, Kisin's functor, the Breuil–Kisin–Fargues comparison and the de Rham lattice (7.6 (d)), and the new remarks in 1.3 and 5.1; the cited supplier sections were read on `main`. Accepted with no finding; one small correction (the description) and two format notes, none blocking. Three facts are recorded for the human reviewers, among them that the description itself calls the pull request a draft.

## C01 — The description leaves out the new title of 7.6 and says more than the head does about what 5.6 cites

A reader of the description expects the retitled headings to be "the title, Layer 5, 5.1, 5.6–5.9"; the head also retitles 7.6, from "Kummer charts and the Breuil–Kisin embedding" to "Kummer charts, the Breuil–Kisin embedding and Kisin's functor" (5.1 keeps its heading; only its Origin line changes). Add 7.6 to that list.

Under "Dependencies and the target list" the description says "5.6 cites only the supplier's sections on frames, Kisin modules of finite height and étale φ-modules". That is true of the `*Needs:*` line of 5.6 (line 1421). The body of 5.6 also cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 and AInfCohomology §AI.2.2 (lines 1393–1399, 1417), each with a pointer to 7.6 (d) where the statement is proved. The sentence would be right as "The `*Needs:*` line of 5.6 lists only …; what 5.6 says about Kisin's functor and Breuil–Kisin–Fargues modules is cited from 7.6 (d)".

## N01 — Untouched text: README, table of notation, the row for `ι` (line 106)

The row gives `ι` only as the inclusion of `B_cris` in `B_max`; with `ι_a` (5.1) and the new `ι₀`, `ι₁` in the same table, "(Layer 7)" in that row would remove the ambiguity.

## N02 — In 7.6 the letter `k` now names both the residue field and a Kummer chart

Statements (a)–(c) of 7.6 use `k = 𝔽_{p^f}` and `W(k)`; the new (d) begins "Let `k` be a Kummer chart" (as 5.6 does) and then writes `𝔐 ⊗_{𝔖,ι₁} …` with `𝔖 = W(k)⟦u⟧`. Another letter for the chart in (d), or "the Kummer chart of 5.6", would do.

## Previous findings

The previous review (of `0310cfa`) had no finding and no small correction; its one format note is on untouched text.

- N01 — not repaired: the row for `ι` is unchanged (now line 106); raised again above as an untouched-text format note.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 2.1, a chart gives the formal proof's data | any `K'`, `π`, `A` with `θ(A(z)) = −p/π^e` | `θ(E) = π^e·(−p/π^e) + p = 0`; image of `E` in `O♭` has valuation `e·(1/e) = 1` | `ξ` mod `p` has valuation `p/(p−1) − 1/(p−1) = 1`; so `E = ξ·unit` | true |
| 2.1, converse (presentation) | `e = 0`; `z = 0`; `e ≥ 1` | `e = 0`: series is a unit, not in `ker θ`; `z = 0`: image `p` or a unit, not `ξ·unit` | `e ≥ 1`: `p = c(0)P(0)`, so `P(0) ∈ pΛ^×`, `P` Eisenstein, `θ(A(z)) = −p/π^e` | true; `e ≥ 1`, `z ≠ 0` forced |
| 2.1, `j(Γ') = G_{K'}`, `[K' : K_Γ]` prime to `p` | fixing `Λ` and `θ(z)` | fixes unramified field of degree `f` and `π`, hence `K'` | `[j(Γ) : j(Γ')] = [Γ : Γ'·ker j]` divides `[Γ : Γ']` | true |
| 5.6, `(N, E^bφ)` has `E`-height `≤ 2b` | `F = E^bφ` | `F(N) ⊆ N`; `S·F(N) = E^b S·φ(N) ⊇ E^{2b}N` | §R07.4.2: cokernel of the linearisation killed by `E^{2b}` | true |
| 5.8 (h), second inclusion, route step (1) | `L = ℤ_p(1)`, `a = 1`, `n = vτ^{−1}⊗e` | `φ(n) = (s/E)n`, `s = Eφ(v)/(vξ)` a unit of `A_inf` in `S`, hence of `S` | `E·n = (E²/s)φ(n) ∈ S·φ(n)` | true |
| 5.8 route step (1), `E^a M(L) ⊆ φ(M(L))` | `y = φ^{−1}(E^a x)` | `τ^a y ∈ A_inf ⊗ L` as `φ^{−1}(τ)` divides `τ`; `λ(φy) = E^aλ(x) ∈ B_dR⁺` | `n ≥ 1`: `φ^n(E)^a λ(φ^n x) ∈ B_dR⁺` by `x ∈ M(L)` | true |
| 5.8 route step (2), `Γ'_∞` fixes `N` | `g` with `j(g)(z) = z` | `g` fixes `S`; fixes `S_B`: difference lies in `p^nA_max` for all `n`, so is `0` | `λ(gx − x) = 0` for all forms; (e) with `δ = 0` gives `gx = x` | true |
| 5.8 route step (3), `𝒪_ℰ·N = (𝒪̂_{ℰ^ur} ⊗ L)^{Γ'_∞}` as submodules | `φ`-fixed vectors | `(W(C♭) ⊗ L)^{φ=1} = L`, so `T_D = L` inside `W(C♭) ⊗ L` | `g` acts on `𝒪̂_{ℰ^ur}·D` as `j(g) ⊗ 1`; Fontaine's quasi-inverse (§R07.4.5) | true; action through `j` follows |
| 7.6 (d), uniqueness | two modules `N`, `N'`, common `b` | both `E^bφ`-stable lattices of height `≤ 2b` in the same étale `φ`-module | §R07.4.12 (1): at most one lattice of finite `E`-height | true |
| 7.6 (d), `c(𝔐 ⊗ 1) = φ(N(L))` | `L = ℤ_p(1)`; `L = ℤ_p` | `M(L) = τ^{−1}A_inf`, `φ(M(L)) = μ^{−1}A_inf`; `ℤ_p`: `A_inf` both | §R07.4.16 Checks: `ι₁` lattice `μ^{−1}`, `ι₀` lattice `φ^{−1}(μ)^{−1} = τ^{−1}` | agrees, twist included |
| 7.6 (d), `M(L)` is a Breuil–Kisin–Fargues module iff `φ(M(L)) = M(L)` | `ℤ_p(1)`: Frobenius matrix `unit/ξ` | matrix over `A_inf[1/ξ] ∩ A_inf[1/φ(ξ)]`; `θ(φ(ξ)) = p ≠ 0`, so the intersection is `A_inf` | `unit/ξ ∉ A_inf`: `M(L)` is not one; `φ(M(L))` has matrix over `A_inf[1/φ(ξ)]` | true |
| 7.6 (d), de Rham lattice | `δ = φ^{−1}(ξ)` in 2.3 (e); `ℤ_p(1)` | `p ∤ δ`, `θ(δ) = Σ ζ_{p²}^i ≠ 0`, `ξ ≡ p` mod `δ`; so `V` invertible mod `ξ` | `ℤ_p(1)`: `Ξ = t^{−1}B_dR⁺e = μ^{−1}B_dR⁺e = B_dR⁺ ⊗ D_dR` | true |
| 1.3, `p^n` divides `(p, ξ)^n` in `A_max`; not so in `A_cris` | `n = 1` | `ξ = p·(ξ/p)` in `A_max` | mod `p`, `ξ ≠ 0` in `A_cris/p` (truncated in degree `p` only) | true |
| 5.1, In standard terms | `e = 1`; `e > 1` | `p^d` has `K'`-valuation `e(v_p(e) + 1)` | exponent bound `e − 1 + e·v_p(e) ≤ e(v_p(e) + 1)`; `e = 1`: `0` | consistent with (a) |

- Changed passages: all hunks of the README (overview, notation table, 1.3, 2.1, 2.3, 5.1, 5.4, 5.6, 5.7 Origin, 5.8, 5.9 title, 7.6, library, supplier, ownership lists) and the module docstring of `Suggested.lean`; read with 1.2, 1.4, 2.2–2.4, 5.1–5.3, 5.9 and 7.2 (e), which the new routes use. The seeded sample falls in the changed text at 1.3, 2.1, 2.3 and 7.6, checked above.
- Record: 7 layers and 58 headings at the merge base and at the head; no layer or item removed; Layer 5, 5.6, 5.8, 5.9, 7.6 retitled with ids and subjects kept; no other roadmap links to their anchors. The former definitions of charts and of `N(L)` stay as stated theorems (2.1, 5.6).
- Source locators and formal-proof pointers checked: Caruso2019 Proposition 3.3.1 (line 1931, the kernel of `θ` on `B_max⁺` is principal); [ShortProof] `FrameProperties` (only the first inclusion of (h), as the README says) and the `Chart` structure (the data of the presentation in 2.1).
- Library declarations opened at the pin: Mathlib `differentIdeal` and `conductor_mul_differentIdeal` (`Mathlib/RingTheory/DedekindDomain/Different.lean`); `TauCeti.differentExponent` (`TauCeti/NumberTheory/LocalField/Different/Basic.lean`), `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` (`TauCeti/NumberTheory/LocalField/Different/Wild.lean`).
- Cross-roadmap citations resolved on `main`: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.5, R07.4.12, R07.4.16 (titles and statements as cited, `ι₀`, `ι₁`, `π̃`, "Kummer frame" included); AInfCohomology §AI.2.2 (inverting `ξ̃ = φ(ξ)`); PadicPeriodRings §4.2. All are roadmaps on `main`.
- Direction check: `depcheck: 22 roadmaps, 103 edges, 0 problem(s)`. Automatic checks: all passed. Outside the folder the pull request changes only SelmerBoundsForAnticyclotomicTwists and the family index, both its own; their sentences on §§5.6, 5.8 agree with this head.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; single `import Mathlib`, no `set_option`, no declaration, so no signature comparison and no one-tactic probe apply. Headlines: none statable; the docstring names 5.8 with its new first statement.
- Downstream use: the first statement of 5.8 as SelmerBoundsForAnticyclotomicTwists 3.3a cites it, 4 clauses: Kummer chart and `Γ'` → 2.1; jump lattice, forms, `M(L)^𝒦` → 5.6; Breuil–Kisin module of `L` restricted to `Γ'` → 5.6 with §§R07.4.1, R07.4.2, R07.4.5; properties (a)–(i) → 5.8.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory (Layer R07.4), AInfCohomology (§AI.2.2), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings (`main`) and the scope read in the previous round of WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, PadicComparisonForFunctorCohomology; Kummer frames, Kisin modules, uniqueness of lattices of finite `E`-height and Kisin's functor are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory and Breuil–Kisin–Fargues modules by AInfCohomology, both cited and listed under "Not owned here"; `N(L)`, its description by forms and its comparison (7.6 (d)) are owned here; nothing owned twice.

Source independence: changed passages only: 8 passages (2.1 presentation, 5.6 definition, the three steps of 5.8, 7.6 (d) uniqueness and de Rham lattice, 1.3) compared with 2 sources ([ShortProof] `Charts.lean` and `FrameTheorem.lean` docstrings, Caruso2019 §3.3) and with the supplier sections, none shared; largest share of the README's source references is [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 5.6, 5.8 and 7.6 (d) identify the route's module with the Breuil–Kisin module of a crystalline lattice (Kisin 2006) and its Frobenius twist with the Breuil–Kisin–Fargues module (Bhatt–Morrow–Scholze 2018); Layer 7 ties the rest to Fontaine's and Colmez's period rings (Caruso 2019). Rests on the README's Origin lines and References.

## Not verifiable

- 1.3, "the kernel of `θ` on `B_cris⁺` is not `ξB_cris⁺`": no cached text states it at a locator (Caruso2019 Proposition 3.3.1 gives only the principal kernel for `B_max⁺`); the companion clause on `A_cris` was computed.
- The description's counts of umbrella items (3,013, 3,008, 3,158) and its account of three independent readings: not reproducible from the files reviewed.
- Kisin 2006, 2008 and Bhatt–Morrow–Scholze 2018 at their locators: read only through the supplier's sections, which this roadmap cites instead of the papers.

## Source issues

- none

## For the human reviewers

- The description says "It is a draft for the experts to read; it is not ready to merge", and leaves open whether uniqueness is cited from the definition (5.6) or from 7.6 (d).
- The first statement of 5.8, the second inclusion of 5.8 (h) and 7.6 (d) are not in the formal proof (README, 5.8, Method of the formal proof); they rest on the README's proof routes, recomputed in this review.
- Licence: [ShortProof], cited throughout, is a public repository the sources service places in no licence class; its status was not re-examined here.
- `umbrellas/GRH-targets.md` on the branch still prints the old section titles ("value-field"); the description says it follows when regenerated on `main`.
