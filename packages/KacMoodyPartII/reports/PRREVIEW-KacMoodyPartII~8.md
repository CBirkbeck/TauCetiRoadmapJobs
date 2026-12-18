# Review of KacMoodyPartII (pull request #7176 at 7b732c4)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 538 changed lines since `18f1497`. I checked the new Layer 7 and every changed passage against Bao–Wang 2016, Bao–Wang 2018 and Watanabe at their locators, recomputed every Check of Layer 7, and checked the supplier citations against QuantumEnvelopingAlgebras on main. The mathematics of Layer 7 holds up: the operator comparison, the reversed tensor rule, `Θ_(αᵢ)`, `Ψ` and the `sl₂` canonical bases all recompute correctly. Two findings block. First, Layer 7 now owns `Θ`, `ψ` on `U̇_A`, and based modules with `V(λ)` and its tensor powers in finite type. QuantumGroupsAtRootsOfUnity on main still states these as its own targets, and this roadmap's Scope still assigns part of them to it. Second, two remarks in 7.3 and 7.5 are false for `λ = 0`. There are also six small corrections and four format notes, none blocking. Three points are left to the human reviewers: coordination with QuantumGroupsAtRootsOfUnity and GeometricKLRAlgebras, and the unread Lusztig 1993.

## R01 (P2) — Layer 7 and QuantumGroupsAtRootsOfUnity now both own `Θ`, `ψ` on `U̇_A`, and based modules with `V(λ)` and its tensor products in finite type

This leaves two owners on main for the same statements, so an implementer cannot tell which roadmap's target to formalise. The Scope section also contradicts itself. Its bullet for Layer 7 (lines 1444–1451) claims "`ψ` and `ω` on `U̇`" and Lusztig's `Θ`, and 7.3 and 7.5 state that `ψ` preserves `U̇_(A_𝕜)` and that `ΘΘ̄ = 1`. The bullet for QuantumGroupsAtRootsOfUnity a few lines below (lines 1464–1465), which this change rewrote, still says that roadmap "owns the bar involution on the integral and modified forms, the relation of its quasi-R-matrix with `ψ`".

QuantumGroupsAtRootsOfUnity on main states all of the following as its own targets and cites nothing of Layer 7:

- 2.1: existence and uniqueness of `Θ` over `ℚ(v)`.
- 5.1: "`ψ` preserves `U_A`, `U_A^±` and `U̇_A`", and `Θ·(ψ ⊗ ψ)(Θ) = 1`.
- 6.1: the definition of based modules, their morphisms, and `V(λ)` as a based module.
- 6.2, last item: `V(λ₁) ⊗ ⋯ ⊗ V(λ_r)` based with `A`-form `V_A(λ₁) ⊗_A ⋯ ⊗_A V_A(λ_r)`.

Downstream consumers (B) (lines 1380–1382) also says more than Layer 7 gives. The first three items of QuantumGroupsAtRootsOfUnity 6.2 concern two arbitrary finite-dimensional based modules and use the integrality of `Θ` (its 2.1). 7.7 needs one factor to be `^ωV(λ)` or `V(λ)`, so those items are not cases of 7.7.

This roadmap supplies QuantumGroupsAtRootsOfUnity, so it is the right owner of the general statements. The smallest repair:

- In the QuantumGroupsAtRootsOfUnity bullet of Scope and ownership, keep only what Layer 7 does not state: `ψ` on `U_A` and `U_A^±`, the integrality of the `Θ_ν`, the braiding, 6.2 for arbitrary pairs of based modules, the filtration theorem, and roots of unity.
- Say in that bullet that its 2.1 (existence and uniqueness), its 5.1 (`ΘΘ̄ = 1` and `ψ` on `U̇_A`), its 6.1 and the last item of its 6.2 are the finite-type cases, with `𝕜 = ℤ`, of 7.3–7.8 and are owned here.
- In Downstream consumers (B), write "the last item of its 6.2" for "6.2".

The matching citation in QuantumGroupsAtRootsOfUnity is a revision of that roadmap (see the human reviewers' section).

## R02 (P2) — Two remarks in 7.3 and 7.5 are false when `V(λ)` is finite-dimensional, for instance at `λ = 0`

A reader who takes these remarks at face value excludes cases that the theory covers.

- 7.3, lines 1126–1127, says that `^ωV(λ)` "outside finite type … is not in `O_int`". For `λ = 0`, `^ωV(0)` is the trivial one-dimensional module, which is in `O_int` in every type. The same holds for any `λ` with `V(λ)` finite-dimensional, for instance a decomposable datum with `λ` supported on a component of finite type.
- 7.5, lines 1209–1211, says that `V(λ) ⊗ ^ωV(μ)` "carries no such `Ψ` outside finite type". For `μ = 0`, every `Θ_ν` with `ν ≠ 0` has a factor in `U⁺_ν`, which kills `^ωV(0)`. So `Θ` acts as the identity and `Ψ = ψ_λ ⊗ ψ` exists. The same argument with `U⁻_(−ν)` works for `λ = 0`.

Smallest change:

- In 7.3: "outside finite type it is in general not in `O_int` (it is when `V(λ)` is finite-dimensional, e.g. `λ = 0`)".
- In 7.5: "does not in general carry such a `Ψ` outside finite type".

## C01 — Two Lusztig locators are said to be "as cited by Bao–Wang", but neither paper cites them

The References (lines 1608–1610, and the Lusztig entry at lines 1621–1624) say that all Layer 7 locators of Lusztig 1993 are as cited by Bao–Wang 2016 and 2018. Corollary 4.1.3 and 27.1.3 occur in neither paper:

- Bao–Wang 2016 cites Theorem 4.1.2, Lemma 24.1.2, 24.1.6, Theorem 24.3.3, 27.1.2, 27.3.1–27.3.2 and 27.3.6.
- Bao–Wang 2018 §2.3 cites §4.1, 27.1.2 and 27.1.7.

The two locators appear in QuantumGroupsAtRootsOfUnity 5.1 and 6.1, which also did not read Lusztig. Would the sentence say "… except Corollary 4.1.3 and 27.1.3, as cited by QuantumGroupsAtRootsOfUnity 5.1 and 6.1"? For `ΘΘ̄ = 1` in finite type, Bao–Wang 2018, (2.6) in §2.3, citing Lusztig §4.1, is a locator that was read.

## C02 — "The layer follows Bao–Wang 2016" (line 1035) says the layer follows a source

The project's principles rule this wording out, and here it is also inaccurate:

- 7.1–7.3 and 7.8 have no counterpart in Bao–Wang.
- 7.6 joins two sections of the paper.
- The order 7.3 → 7.5 → 7.6 → 7.7 is forced by the Needs lines.

Suggested wording: "Its tensor-product results 7.6–7.7 are Bao–Wang 2016's extension, beyond finite type, of the parts of Lusztig 1993, Chapter 27 on tensor products".

## C03 — `N(β)` means two different numbers in 1.4 and 7.1

1.4 (line 375) sets `N(β) = ⟨λ, κβ⟩ + 2Σᵢ nᵢdᵢ − (β, β)/2`. 7.1 (line 1061) sets `N(β) = Σᵢ nᵢdᵢ − (β, β)/2 + ⟨λ, κβ⟩`. The 7.1 value is the right one for its purpose: `V(2ω)`, `β = α`, gives 2, matching `κ(θ)u₀ = v²Fu₀`. The 1.4 formula would give 3. Would 7.1 write the exponent as `c(β) + ⟨λ, κβ⟩` with the `c(β)` of 0.1, or use another letter?

## C04 — Positivity is placed with a roadmap that does not state it

Scope and ownership (lines 1491–1494) says the positivity of Bao–Wang 2016, Theorem 2.12(2)–(3) "belongs with that categorification (TensorProductAlgebrasAndKnotHomology)". The pull request's description says it "is placed with it". At its open head, TensorProductAlgebrasAndKnotHomology states neither item. Its Layer 10 identifies Lusztig's basis only for finite-dimensional `𝔤` or `ℓ = 1`. Would the sentence say that no roadmap owns this positivity, and that it would rest on that categorification together with the canonical bases of 7.7?

## C05 — `BasedModule` in `Suggested.lean` omits the integrability that its docstring and README 7.4 require

The docstring says "with integrability in place of finite dimension", and README 7.4 defines a based module as an integrable type-1 weight module. The structure has no integrability field, so on a non-integrable module, where Lusztig's operators need not be defined, it admits structures that are not based modules. Nothing stated changes, since both theorems are about `V(λ)`. Add a field `integrable : IsIntegrable D v M`, or drop the clause from the docstring.

## C06 — The description says more about QuantumGroupsAtRootsOfUnity and Lusztig's locators than the head supports, and lists only part of the supplier sections used

- "the new 7.4, 7.5, 7.7 and 7.8 contain QuantumGroupsAtRootsOfUnity 6.1–6.2 and the existence part of its 2.1". Would read: "In finite type with `𝕜 = ℤ`, 7.3–7.8 contain QuantumGroupsAtRootsOfUnity 2.1 (existence and uniqueness of `Θ`), 5.1 (`ΘΘ̄ = 1`, `ψ` on `U̇_A`), 6.1 and the last item of 6.2; its 6.2 for two arbitrary based modules stays its own".
- "its locators (… 4.1.2–4.1.3, … 27.1.2–27.1.3 …) are as cited by Bao–Wang 2016 … and Bao–Wang 2018": see C01.
- "Suppliers are this roadmap's Layers 0–6 and QuantumEnvelopingAlgebras (… its 5.3, … 1.2)". 7.5 also uses QuantumEnvelopingAlgebras 1.0, 1.1 and 1.3. Would read "QuantumEnvelopingAlgebras 1.0–1.3 and 5.3".
- The description does not say that the change rewrites the Scope bullet for QuantumGroupsAtRootsOfUnity. That bullet on main gave that roadmap "based modules and the filtration of `V(λ) ⊗ V(μ)`".

## N01 — Five new lines exceed 100 characters

Line 1490 has 108 characters, and lines 1056, 1058 and 1068 have 101.

## N02 — The Needs line of 7.6 (line 1249) omits 5.2

7.6's statement uses 5.2 for `V_(A_𝕜)(λ) = U⁻_(A_𝕜)u_λ`. It is reached only through 7.4.

## N03 — Untouched text: README 4.1 (line 622) and 6.3 (line 968)

The locator "(Joseph 1995, §6.4)" still stands alone on line 622, and line 968 runs to 118 characters.

## N04 — Untouched text: README 1.4 (line 373)

Lusztig's form on `V(λ)` is still cited as "(Lusztig 1993)" with no chapter or section.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 7.1 `f̃ᵢ = qᵢ^⟨μ,hᵢ⟩F̃ᵢ`, `ẽᵢ = qᵢ^(−⟨μ,hᵢ⟩−2)Ẽᵢ` | general `n`; `V(ω)`, `V(2ω)` | `fᵢ^(n)w = qᵢ^(n(n+1+m))Fᵢ^(n)w`; `(n+1)(n+m)−n(n+1+m) = m`, `(n−1)(n+m+2)−n(n+1+m) = −m−2`; `fu₊ = vFu₊`; `ẽ(Fu₀) = v⁻²u₀` | holds | none |
| 7.1 `G⁻_λ(b) = v^(−N(β))G_λ(b)` | `V(2ω)`, `β = α`; general `β` | `N(α) = 1−1+2 = 2`, `κ(θ)u₀ = v²Fu₀`; `N(β+αᵢ)−N(β) = dᵢ⟨λ,hᵢ⟩−(β,αᵢ) = dᵢ⟨λ−β,hᵢ⟩` | holds; 1.4's `N(α) = 3` | C03 |
| 7.2 reversed tensor rule | `V(ω)⊗V(ω)`; `V(ω)⊗V(2ω)` | coefficient `[2]⁻¹ ∈ v⁻¹A_∞`, `F̃(b₁⊗b₀) = Fη⊗Fη/[2] ≡ 0`; `(v²+1+v⁻²)⁻¹ ∈ v⁻²A_∞`; Watanabe (3), same `Δ`, same inequalities | holds | none |
| 7.3 `ω`, `ψ` on `U̇` | `[E,F]`; `K_y − v^⟨λ,y⟩`; `λ = 0` | `ω([E,F]) = (K⁻¹−K)/(q−q⁻¹)`; `ψ(K_y−v^⟨λ,y⟩) = −v^(−⟨λ,y⟩)K_(−y)(K_y−v^⟨λ,y⟩)`; `^ωV(0)` trivial, in `O_int` | identities hold; `O_int` remark false at `λ = 0` | R02 |
| 7.4 crystal of `^ωM` | `Vᵢ(l)` | `EF^(k)u₀ = [l−k+1]F^(k−1)u₀` ⇒ `E^(l−k)u_l = u_k`; `F̃` of `^ωM` is `Ẽ` of `M` | holds | none |
| 7.4 Check `{u₊, fu₊}` fails (c) | `V(ω)` | `ψ_λ(FKu₊) = FK⁻¹u₊ = v⁻¹Fu₊ = v⁻²fu₊` | holds | none |
| `exists_basedModule_irreducible` vs README | does `u_λ ∈ B` pin `B`? | `ψ_M = ψ_λ` (fixes `u_λ`, commutes with `Fᵢ`); 7.4 uniqueness with `G⁻_λ(b) ∈ U⁻_(A_ℚ)u_λ ⊆ M_(A_ℚ)` ⇒ `B = {G⁻_λ(b)}` | as strong as README | none |
| 7.5 `Θ_(αᵢ)` | degree `αᵢ` | `(Kᵢ−Kᵢ⁻¹+c[Eᵢ,Fᵢ])⊗Eᵢ = 0` ⇔ `c = −(vᵢ−vᵢ⁻¹)`; QGARU 5.1's `Θ = 1⊗1+(v−v⁻¹)F⊗E+⋯` is its `Θ̄` | holds | none |
| 7.5 negative control `U⁺⊗U⁻` | second-factor weight `αᵢ` | only `ν = 0` contributes: `(Kᵢ−Kᵢ⁻¹)⊗Eᵢ ≠ 0` | holds | none (source misprint) |
| 7.5 24.1.2 identity; `Ψ` | derivation | `Θ(ψ⊗ψ)(ψ(x)(ψm⊗ψm')) = ΘΔ̄(x)(m⊗m') = Δ(x)Θ(m⊗m')`; `Ψ² = ΘΘ̄ = 1` | holds | none |
| 7.5 "no such `Ψ`" on `V(λ)⊗^ωV(μ)` | `μ = 0`; `λ = 0` | `U⁺_ν·^ωV(0) = 0` and `U⁻_(−ν)·V(0) = 0` for `ν ≠ 0` ⇒ `Θ = 1`, `Ψ` exists | false | R02 |
| 7.5 Check `Ψ(η⊗Fη)` | `V(ω)⊗V(ω)` | `η⊗Fη−(v−v⁻¹)Fη⊗EFη`, `EFη = η` | holds | none |
| 7.6 `Θ` preserves `M_A⊗V_A(λ)` | `Δ(F^(2))`; route | `F^(2)⊗K⁻² + qF⊗FK⁻¹ + 1⊗F^(2)` = QEA 1.2 formula at `n = 2`; route = BW Prop. 2.4 with divided-power words | holds for `𝕜 ∈ {ℤ, ℚ}` | none |
| 7.7 canonical basis | `V(ω)⊗V(ω)`; `V(ω)⊗V(2ω)` | `c̄−(v−v⁻¹) = c` ⇒ `c = v⁻¹`; `c̄−(v²−v⁻²) = c` ⇒ `c = v⁻²`; both equal `F(η⊗η)`, `F(η⊗η₂)` | holds; BW Thm 2.7, 2.9 match | none |
| 7.7 balanced triple | coefficient rings | `A_ℚ ∩ A₀ ∩ A_∞ = ℚ`; `Ψ(A_∞𝓛)` is an `A₀`-lattice | holds | none |
| 7.8, `hfin` (PosDef) | `A₁`; `A₁^(1)` | `(2)` positive definite; `[[2,−2],[−2,2]]` has det 0, not PosDef | holds | none |
| Downstream (B) vs QGARU 6.2 | two arbitrary finite-dimensional based modules | 7.7 needs a factor `^ωV(λ)` or `V(λ)`; QGARU 6.2 uses integral `Θ` (its 2.1) | overstated | R01, C06 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.3 | QuantumEnvelopingAlgebras §1.1 | yes (main) | yes: presentation on `Eᵢ`, `Fᵢ`, `K_y` | relations for `ω` |
| 7.3 | QuantumEnvelopingAlgebras §5.3 | yes | yes: `U̇`, `1_λ`, `U̇_A` generated by `Eᵢ^(n)1_λ`, `Fᵢ^(n)1_λ` | |
| 7.4 | QuantumEnvelopingAlgebras §5.3 | yes | yes | |
| 7.5 | QuantumEnvelopingAlgebras §1.0 | yes | yes: pairing perfect in each degree | |
| 7.5 | QuantumEnvelopingAlgebras §1.1 | yes | yes: `[Eᵢ, x⁻] = (KᵢLᵢ(x)⁻ − Rᵢ(x)⁻Kᵢ⁻¹)/(qᵢ − qᵢ⁻¹)` | |
| 7.5 | QuantumEnvelopingAlgebras §§1.2–1.3 | yes | yes: `Δ`, triangular decomposition | |
| 7.6 | QuantumEnvelopingAlgebras §1.2 | yes | yes: `Δ(Fᵢ^(n)) = Σ qᵢ^(ab)Fᵢ^(a)⊗Fᵢ^(b)Kᵢ^(−a)` | |
| 7.6 | QuantumEnvelopingAlgebras §5.3 | yes | yes | |
| Downstream (Θ), (B) | QuantumGroupsAtRootsOfUnity 2.1, 5.1, 6.1, 6.2 | yes (main) | partly: 6.2 for arbitrary pairs not contained | consumer; R01 |

- Downstream use: canonical basis of `T^λ` (7.7), 7 clauses: datum → QEA 0.1 (`CartanDatum`); `λⱼ ∈ X⁺` → Conventions; `V(λ)` → 1.2; `^ωV(λ)` → 7.3; module structure on `T^λ` → QEA 1.2; `Ψ` → 7.5; factor bases → 7.4/7.8; uniqueness, existence and bases → 7.7. Not statable in Lean (coproduct), as the module docstring says.
- Source locators checked: 22, as follows:
  - Bao–Wang 2016: Remark 2.1, Lemmas 2.2–2.3, Propositions 2.4 and 2.6, Theorems 2.7 and 2.9, Remarks 2.8, 2.10 and 2.14, Proposition 2.11, Theorem 2.12, the paragraph after Remark 2.8, §2.2 for `ω` (BaoWang2016 lines 52–262).
  - Bao–Wang 2018: Proposition 2.1, §2.3, (2.4), (2.6) (BaoWang2018 lines 429–533).
  - Watanabe: §2.5 (3) and §2.6 (Watanabe2021 lines 328–331, 443–557).
- Lusztig locators cross-checked against the Bao–Wang citations: 3.1.3, Theorem 4.1.2, 24.1.2, 24.1.6, 24.3.3, 27.1.2, 27.3.1, 27.3.2 and 27.3.6 are found; 4.1.3 and 27.1.3 are not (C01).
- Cross-roadmap citations resolved:
  - QuantumEnvelopingAlgebras on main: 1.0, 1.1, 1.2, 1.3, 5.3.
  - QuantumGroupsAtRootsOfUnity on main, and at the head of #6828, which only adds 10.8–10.9: 2.1, 5.1, 6.1, 6.2.
  - TensorProductAlgebrasAndKnotHomology (#4041) Layer 10.
  - GeometricKLRAlgebras (#7184) 3.6.
- Layers 0–6 are unchanged item by item: the diff removes only lines of the overview, Conventions, Scope and References. No heading, layer id or completed item is touched.
- Dependency check: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else; no `set_option`.
  - Elaborated types of the 8 new declarations carry all the binders they need.
  - The 2 binders flagged by the signature tool belong to untouched declarations (`halfWord`, `halfToFree`) whose types do not need them.
  - One-tactic probe (by reading): none of the 4 new theorems closes in one tactic.
- Automatic checks: all passed. The only note is the bare `import Mathlib` (form).

Overlap check: read QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity (main, and the head of #6828), KLRAlgebras, TensorProductAlgebrasAndKnotHomology (#4041), GeometricKLRAlgebras (#7184).
- `U̇`, `U̇_A`, `Δ`, the form: owned by QuantumEnvelopingAlgebras and cited here.
- `Θ`, `ψ` on `U̇_A`, based modules, `V(λ)` and `V(λ₁)⊗⋯⊗V(λ_r)` based in finite type: owned by both QuantumGroupsAtRootsOfUnity (README lines 534–548, 743–754, 840–877) and this roadmap (R01).
- Integrality of `G_Λ(b)` over `ℤ[v, v⁻¹]` in symmetric type: GeometricKLRAlgebras 3.6 (open); not claimed here.
- Positivity (Bao–Wang Thm 2.12): owned by no roadmap (C04).
- #5417 also touches this folder and merges cleanly with this pull request.

Source independence: changed passages only: 11 passages compared with 3 sources (Bao–Wang 2016, Bao–Wang 2018, Watanabe); none shared beyond formulas, standard names and dozen-word statements forced by the mathematics (Thm 2.7, 2.9 lists). Largest share: Lusztig 1993, 17 of 32 Layer 7 locators (not read); Bao–Wang 2016, 12. Contents compared with Bao–Wang 2016 §§2.1–2.4 and with Lusztig's cited chapter numbers (3, 4, 24, 27): independent. Layer 7's order is forced by its Needs lines.

Research link: Layer 7 states Bao–Wang 2016's canonical bases of `^ωV(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` (Theorems 2.7, 2.9), extending Lusztig 1992/1993, Chapter 27, beyond finite type. These are the bases that Webster's categorification realises (Bao–Wang 2016, Theorem 2.12), and Bao–Wang 2018 builds its ıcanonical bases on based modules. Rests on Bao–Wang 2016 §§1, 2.4 and the README.

Scope: mainstream mathematics — Layer 7 states Bao–Wang, Amer. J. Math. 138 (2016), 1731–1738, extending Lusztig, Introduction to Quantum Groups, Birkhäuser (1993), Ch. 27, with `Θ` as in Bao–Wang, Invent. Math. 213 (2018); both journal venues were verified from their arXiv journal references; no source author matches the pull request's author.

Previous review (of 9d47f32, no findings): N01 not repaired (lines 622 and 968; now N03); N02 not repaired (line 373; now N04); its question on the Scope's geometric hedge is not asked again, since the second half of that sentence was rewritten here.

## Not verifiable

- Lusztig 1993, all Layer 7 locators (3.1.3, Thm 4.1.2, Cor. 4.1.3, 24.1.2, 24.1.6, 24.3.3, 27.1.2–27.1.3, 27.3.1–27.3.2, 27.3.6): no legal copy; checked only against the Bao–Wang citations.
- Lusztig 1992 (PNAS) and Webster 2015: not read; cited only for scope.

## Source issues

- **Misprint** in BaoWang2016 at Remark 2.8, p. 4: the source says no quasi-R-matrix variant exists in a completion of `U⁻ ⊗ U⁺`, "instead of" Lusztig's `U⁺ ⊗ U⁻`; it should be the reverse, as Remark 2.1 places Lusztig's `Θ` in `U⁻ ⊗ U⁺`; affects nothing.
- **Misprint** in BaoWang2016 at Remark 2.1, p. 2: condition (⋆) is said to hold when `M1 = ωL(λ)` or `M2 = L(λ)`; it should name the factors `M` and `M′` of the preceding paragraph; affects nothing.

## For the human reviewers

- Coordination: QuantumGroupsAtRootsOfUnity on main (2.1, 5.1, 6.1, 6.2) still states as its own what Layer 7 now states in general, and cites no Layer 7 section. Settling R01 fully needs a revision of that roadmap. TwoKacMoodyAlgebras (README line 1111) also attributes based modules to it.
- Coordination: GeometricKLRAlgebras 3.6 (open) proves `{G_Λ(b)}` an `A`-basis of `V_A(Λ)` in every symmetric type. That is the input Layer 7 lacks over `ℤ` outside finite type, which Scope and ownership says no roadmap owns.
- Not tested: Lusztig 1993, the most cited source of Layer 7 (17 of 32 locators), could not be read. The wording and arrangement of the changed passages were checked against Bao–Wang 2016, Bao–Wang 2018 and Watanabe only.
