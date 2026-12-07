# Review of SpidersAndWebs (pull request #4036 at 9da3048)

**Verdict:** needs changes

**Summary.** One finding needs a change, and it is one clause: the fifth headline of the Summary says that Sartori–Tubbenhauer's webs give full functors to the representations of `U'_q(so_n)`, which is false for `n` even (type `D`) without the extra intertwiner that §9.3 itself requires. The finding and the four corrections of the previous review are all repaired, and the recomputed values agree (type `C` at `n = 1, 2`, the twist `χ_ST`, the module categories of §9.2). There are three small corrections and one format note, none blocking, and two facts for the human reviewers.

## R01 (P2) — The Summary states fullness of the type `BCD` presentation functors for every `U'_q(so_n)`, but it fails for `n` even

A reader who stops at the Summary takes away a headline theorem that the source disclaims and that Layer 9 does not make. The fifth bullet of the Summary (lines 37–39) reads: "Sartori–Tubbenhauer's type `BCD` webs give full functors to the representations of the coideal subalgebras `U'_q(so_n)` and `U'_q(sp_n)` of `U_q(gl_n)`, with four quantum Howe dualities."

Sartori–Tubbenhauer's Theorem B says the functors are full in types `B` and `C`, and that fullness in type `D` needs a modification; their Remark 1.2 gives the reason: for `n` even, `End_(O_n)(V^⊗k) = End_(SO_n)(V^⊗k)` only when `n ≥ 2k + 1`, so one generator is missing and surjectivity fails in general. §9.3 (lines 964–966) states it correctly: "full in types `B` and `C`, and in type `D` after the same modification", and so does the double centralizer clause before it.

Smallest change: add the hypothesis to the bullet, for instance "give functors to the representations of the coideal subalgebras `U'_q(so_n)` and `U'_q(sp_n)` of `U_q(gl_n)` that are full for `sp_n` and for `so_n` with `n` odd (for `n` even after adding one intertwiner), with four quantum Howe dualities".

## C01 — "It multiplies the dimension of `Δ(λ)` by `χ(λ)`" holds for one of the two dimensions only, unless `χ(λ) = ±1`

In the Conventions, "Twisted pivotal structures" (lines 101–106), `χ` is any character `X → kˣ` trivial on the root lattice. The twist replaces the pivotal isomorphism `j` by `j` precomposed with `χ`; one of the two traces is formed with `j` and the other with `j⁻¹`, so the left and right dimensions of `Δ(λ)` are multiplied by `χ(λ)` and `χ(λ)⁻¹` (equivalently, `Δ(λ)^*` has weights in `−λ + Q`). For `SL₃` and `χ` of order `3` they differ, and the twisted structure is not spherical. Every twist the roadmap uses (`χ_ST`, and `λ ↦ (−1)^⟨λ,h⟩`) has values `±1`, where the sentence is right. Restricting the paragraph to characters with values in `{±1}`, or saying "the left dimension by `χ(λ)` and the right by `χ(λ)⁻¹`", would make it exact.

## C02 — At `n = 1` the ribbon statement of Layer 8 also needs the root `s = q`

Layer 8 (line 900) sets the category at `n = 1` to be `Rep_(q²)(SL₂)` in the supplier's normalization, and the theorem is an equivalence of ribbon categories. For `n ≥ 2` the supplier has `L = 1` in type `C_n`, so `s = q` is forced; for `SL₂` it has `L = 2`, and at the parameter `q²` the braiding needs `s` with `s² = q²`, so `s = ±q`, two different braidings. The form `(ε₁, ε₁) = 1` gives `c(v ⊗ v) = q · v ⊗ v` on the highest weight vector of `V₁ ⊗ V₁`, and the supplier gives `s^(2(ω, ω)) = s`, so the choice is `s = q`. One clause after "in the supplier's normalization" would settle it: "with `s = q`".

## C03 — The type `C` web category `Web_C` of §9.2 is also defined over `ℚ(v)[z^(±1)]`

The Conventions ("Fields of the sources", lines 114–116) and §9.2 (lines 942–943) give the ring `ℚ(v)[z^(±1)]` for the type `BD` webs only, which reads as if `Web_C` were over `ℚ(v)`. Sartori–Tubbenhauer's Definition 4.1 defines the type `C` web category as a `ℂ(q)[z^(±1)]`-linear category as well (the barbell is `[z; 0]₂`), and §9.3 specializes `z = qⁿ` and `z = −q^(−n)` for both `Web_D` and `Web_C`. Writing "type `BD` and type `C` webs over `ℚ(v)[z^(±1)]`" in both places would agree with §9.3.

## N01 — The `*Needs:*` line of Layer 8 omits what its text and Checks use

Layer 8 cites QuantumGroupsAtRootsOfUnity 10.2 in its statement (the indicator of `V₁` under `g`) and, in its Checks, TemperleyLieb §3.1 and the `B₂` spider of §7.1; its `*Needs:*` line lists none of them. They could be added, the last two marked as used by the Checks only.

## Verified sound

Previous review (head `a2362ed`), finding by finding:

- R01 (type `C` at `n = 1`): repaired. Layer 8 now fixes the form `(εᵢ, εⱼ) = δᵢⱼ` and says "So for `n = 1` the category `Rep_q(Sp_2)` below is `Rep_(q²)(SL₂)` in the supplier's normalization"; the first Check states that the theorem fails for the supplier's `Rep_q(SL₂)`. Recomputed below.
- C01 (`N-Web_g`): repaired. The identification is now an item of §6.2 over `ℚ(v)`, "colouring webs green is an equivalence of monoidal categories from `Web_(ℚ(v))(GL_N)` of §6.1 onto `N-Web_g`", citing Corollary 2.16 and Lemma 3.13, with §3.3 in the needs.
- C02 (module categories): repaired. §9.2 cuts `Web_D` and `Web_C` out of a monoidal presentation with a marker object `∗` kept at the left end; checked below.
- C03 (twisted pivotal structures): repaired. The Conventions define the twist by `χ` through `TauCeti.PivotalCategory.instMulAction` and name `χ_ST(μ) = (−1)^⟨μ, 2ρ^∨⟩`; §7.3 and Layer 8 cite it.
- C04 (stabilization): repaired: "an equivalence `Mat(∞-Web_gr) ≌ Mat(Ȟ)` of braided monoidal categories".
- N01: repaired (`x_λ` is "a sequence of fundamental weights"; `Λ_q(ℚ(v)^N ⊗ ℚ(v)^(m|m'))`; `[m choose k]` defined for `m, k ∈ ℤ`).

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, twist by `χ` | `SL₃`, `χ` of order 3; `χ = χ_ST` | `Δ(λ)` weights in `λ + Q`, `Δ(λ)^*` in `−λ + Q`: factors `χ(λ)`, `χ(λ)⁻¹`; equal iff `χ(λ)² = 1` | exact for `±1` only | C01 |
| Conventions, `χ_ST` | `SL_n`, `C_n`, `B₂`, `A₂`, `G₂` | `⟨ωₖ, 2ρ^∨⟩ = k(n−k)`; `C_n`: `2ρ^∨ = Σ (2n−2i+1) εᵢ`, parity `Σ μᵢ`; `A₂`: `⟨ω₁, 2ρ^∨⟩ = 2`; `⟨αᵢ, 2ρ^∨⟩ = 2` | true; Snyder–Tingley proof of Theorem 5.2 | none |
| 0.2 `tensorIdealSpan_le_kerIdeal_iff` | `F s = 0`, `D` without `MonoidalPreadditive` | `FW ◁ F s = FW ◁ F 0`, conjugate of `F(W ◁ 0) = F 0 = 0` by `MonoidalPreadditive C` | true | none |
| 0.2 `tensorIdealSpan_hom_eq` | `Z ◁ (a ≫ (W ◁ s ▷ W') ≫ b)` | associator conjugate of `(Z ⊗ W) ◁ s ▷ W'`; sums by `MonoidalPreadditive C` | true | none |
| 0.2 Check; 0.3 Checks 2, 3 | discrete `ℕ`; `B = [[1,1],[0,1]]`; relation `2·𝟙_X` | `n ◁ 2𝟙₀ = 2𝟙ₙ`; `B⁻¹Bᵀ = [[0,−1],[1,1]]`; ideal `⊆ 2·Hom`, `𝟙_X ∉` it | true | none |
| 1.1, `existsUnique_deltaBinomial` | `[4 choose 2]`, `[−1 choose 2]`, `k = 0` | `(δ²−2)(δ²−1) = δ⁴−3δ²+2`; `(−1)(−δ)/δ = 1 = signedGaussian (−1) 2`; `p = 1`; `∏_(i<k) S(i) = [k]!` | true; Elias Definition 2.3, Remark 2.4 | none |
| 1.2 Checks | `n = 2`; `k = l = 1` | `E(x₁⊗x₂) = q x₁⊗x₁ = q·E(x₂⊗x₁)`; `p₁ = −q·`cap of supplier 10.2 (`−q·−q⁻¹ = 1`, `−q·1`); `M∘M' = Σ q^(kl−2ℓ)`; wrong sign gives `2q` | true | none |
| 1.3 weight preservation | `⟨μ,y⟩ = b`, `⟨ν,y⟩ = a < b` | `[b−a choose b−a] = 1`, `[0 choose b−a] = 0` | true; supplier 1.1 states it in characteristic `0` only | none |
| 1.4, `MinusculePath`, `card_minusculePath_two` | `n = 3`, `(1,1,1)`; `n = 2`, `m = 0, 1, 2` | `(3,0,0)`, `(2,1,0)`², `(1,1,1)`: `1+4+1 = 6`; `1, 1, 2 = catalan m` | true; Elias Definition 2.25 | none |
| 1.5 | Elias, proof of Theorem 2.58 | Hom free of rank 1 or 0, `Ext¹ = 0`, tilting filtrations, rank `= #{(e, f)}`: quoted there, targets here | supported (source sketches) | none |
| 2.2 | `n = 2, 3` | `[2 choose 1] = δ`, `[3] = δ² − 1`; CKM Lemma 2.2.1; Elias §2.2 opening defines `Fund^+` | true | none |
| 2.4, 4.3 | loop | oriented circle `δ`, one tag flip `(−1)^(1·1)`: `−δ`; supplier 10.2 starts from `TL(k, −[2]_q)` | true | none |
| 3.1 | circle; `n = 2` twist | `Σ_(|S|=k) q^((2ρ, ε_S)) = [n choose k]`; twist gives `−[2]` | true; CKM Theorem 3.2.1 | none |
| 3.2, 3.3 headline | Elias Definition 2.37, Theorems 2.39, 2.57, 2.58; `R = 0` | unit leading coefficient kept over every field; equal free ranks, Nakayama; trivial for the zero ring | supported | none |
| 4.1, 4.2 | supplier 8.1, 8.2, 8.4, 9.1, 9.2 | `T(λ)` unique maximal weight, multiplicity one; `ℓ = ∞` includes `q = ±1` in characteristic `0`; `Ver_p` for `p ≥ h = n` | true | none |
| 5.1, 5.2 | CKM §4.1, Theorem 4.2.2, §6.1 | quotient by `1_k`, `k ∉ [0,n]^m`; four parts of 4.2.2; Berenstein–Zwicknagl cited in its proof | supported | none |
| 5.3 | `m = 1`, `(n)` and `(0)`; CKM (4.7), Theorem 4.4.1, Lemma 4.4.2 | source Hom `0`, target `ℚ(v)`; (4.7) stated for equal totals; `Hom(k, l) = 0` unless totals agree | true as restricted | none |
| 5.4 | `m = 2`, `λ = (1,1)`, `n = 2`; CKM (1.4), Propositions 5.2.1–5.2.2 | `(FE)² = F(FE + [2])E = [2]FE` since `E1_(2,0) = 0`; `(−e₁)² = [2](−e₁)` | true | none |
| 5.5 | `n = 2`, `k = l = 1`; CKM Corollary 6.2.3 | prefactor `(−1)² q^(1/2) = s`; `s(1 − q⁻¹[2]) = −s⁻³`; `s − s⁻¹(s² + s⁻²) = −s⁻³` | true | none |
| 6.1, 6.2 | TVW Definitions 2.5, 2.7, Remark 2.8, Corollary 2.16, Lemma 3.13, Theorems 3.20, 3.22; `N = 1` | faithfulness from CKM 3.3.1 as cited; `[1 choose 2] = 0`, `[2 choose 2] = 1` | supported | none |
| 7.2 | SW Corollaries 5.1–5.2, Theorem 6.2, Proposition 6.3, Theorem 7.2 | `S₃ = −(q^(1/2) + q^(−1/2))`; crossing rules have `q^(±1/6)`, `q^(±1/3)`; `R[t]/(t³ − q^(1/2))` free over `R` | supported | none |
| 7.3 | Kuperberg Theorems 5.1, 5.3, 6.1, 6.9, 6.10; `B₂`, `G₂` circles | `B₂`: `−(q⁴+q²+q⁻²+q⁻⁴) = χ_ST·`(`g`-dimension), five-dimensional `q^(±6)+q^(±2)+1`, `χ_ST = 1`; `G₂` at `q = 1`: `7` | supported | none |
| Layer 8 | `n = 1`, `n = 2` | `n = 1`: `−[4]/[2] = −(q²+q⁻²) = χ_ST(ε₁)·[2]_(q²)`; supplier loop at `q`: `−(q+q⁻¹)`; `n = 2`: `−[2][6]/[3] = −(q⁴+q²+q⁻²+q⁻⁴)`, `2ρ = 4ε₁+2ε₂` | repaired, true; `s` at `n = 1` | C02 |
| 9.2 | Sartori–Tubbenhauer §3A, Definitions 3.2, 4.1 | generators at the end carrying `∅`; one `∗` stays leftmost, so whiskering is `∗ ◁ −` of a `Web_A` relation or `− ▷ Y` of a new one; both types over `ℂ(q)[z^(±1)]` | construction sound | C03 |
| 9.3, Summary bullet 5 | `n` even | Theorem B: full in types `B`, `C`; Remark 1.2: `End_(O_n) = End_(SO_n)` iff `n ≥ 2k+1` | §9.3 true, Summary not | R01 |
| 9.4 | Definitions 7.8, 7.9, Proposition 7.11; TVW Lemma 2.25 | `H_K(q) ≅ End(1^K)`; `β` fully faithful as stated | supported | none |

- Source locators read in the text, arXiv versions: about 60 (Cautis–Kamnitzer–Morrison 16, Elias 12, Tubbenhauer–Vaz–Wedrich 10, Sartori–Tubbenhauer 10, Sikora–Westbury 5, Kuperberg 5, Bodish–Elias–Rose–Tatham 7, Snyder–Tingley 2); every sampled target was read at its locator.
- Library declarations opened at the pins: Tau Ceti `TauCeti.PivotalCategory.instMulAction` (`CategoryTheory/Monoidal/Pivotal/Torsor.lean`, action by precomposition), `TauCeti.qInt` (`QuantumGroups/QuantumInteger/Chebyshev.lean`), `TauCeti.laurentQuantumInteger`; Mathlib `CategoryTheory.MonoidalCategory.MonoidalRightAction` (`CategoryTheory/Monoidal/Action/Basic.lean`), `Polynomial.Chebyshev.S`. No generated tensor ideal and no monoidal instance on `CategoryTheory.Free` at the pins.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras 0.1, 0.3, 1.1–1.2, 3.1–3.2, 4.1, 5.3 (main); QuantumGroupsAtRootsOfUnity Conventions, 1.1, 1.3–1.5, 1.7, 2.2–2.3, 3.2, 4.2, 4.3, 6.3, 6.4, 8.1, 8.2, 8.4, 9.1, 9.2, 10.2 (open head); TemperleyLieb §§2.5, 3.1, 3.1a, 3.5, 5.1, 7.1, 7.2, Foams 0.9, DiagrammaticCoherence §§0.1–0.3 and Layer 5, TypeAHeckeAlgebras, PivotalSpherical (main).
- Dependency check: `depcheck: 52 roadmaps, 230 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates against the pins, `sorry` the only warning (four theorems). Elaborated types compared with the README: the two sorried ideal theorems carry `MonoidalPreadditive C`, the definition and the two proved lemmas do not need it; no needed binder is lost. No `set_option`, no sorried data. One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`): none of the four closes.
- Automatic checks on this head: all passed.
- Pull request text: the title and description agree with the head (a new roadmap; one supplier still open, QuantumGroupsAtRootsOfUnity, named).

Downstream use: the integral presentation theorem (§3.3), 7 clauses: commutative `A`-algebra `R` → Conventions; `Sp_R(SL_n)` → §2.1 through §0.3; `FundRep_R(SL_n)` → §1.3 through §0.4 and QuantumEnvelopingAlgebras 3.2; `Λ^k_R` → §1.2 and QuantumEnvelopingAlgebras 4.1; `Γ_n` → §3.1; pivotal for `g` → §3.1 and the supplier's Conventions; equivalence → §§1.5, 3.2, weight preservation of §1.3, Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`.

Downstream use: the tilting equivalence (§4.1), 5 clauses: field `k`, `q ∈ kˣ` → Conventions; `Mat_`, `Karoubi` → Mathlib with TemperleyLieb §7.1; `Sp_k(SL_n)` → §2.1; `Tilt_q(SL_n)` → QuantumGroupsAtRootsOfUnity Layer 8; equivalence → §§1.3, 3.3 with the supplier's 8.1–8.2.

Downstream use: quantum skew Howe duality (§5.4), 5 clauses: `U̇(gl_m)` over `ℚ(v)` → QuantumEnvelopingAlgebras 5.3; `n`-bounded quotient → §5.1; `Sp^+` → §2.2; `Ψ^n_m` → §5.4 with §2.3; bijection for equal totals → §§5.3, 3.3.

Not written in Lean: none of the three is statable at the pins (no spider, no `FundRep_R`, no `U̇`), as the module docstring says; its reasons hold against the suppliers as they are (QuantumEnvelopingAlgebras and QuantumGroupsAtRootsOfUnity are roadmaps, not pinned modules).

Overlap check: read TemperleyLieb (main and its open revision), QuantumGroupsAtRootsOfUnity, TwoKacMoodyAlgebras, EquivariantGlNLinkHomology, TensorProductAlgebrasAndKnotHomology, Foams, QuantumGroups. Shared objects: the `n = 2` comparison with tilting modules, owner QuantumGroupsAtRootsOfUnity 10.2–10.7 (cited); categorified skew Howe duality, owner TwoKacMoodyAlgebras (named, not a supplier); the raw web syntax, owner Foams 0.9 (cited); the `SL_n` spiders for `n ≥ 3`, which TemperleyLieb's Scope leaves out, owner this roadmap. A search of main and the open heads for generated tensor ideals of preadditive monoidal categories, Hopf modules over a ring, light ladders, rank two spiders, type `C` webs and coideal subalgebras found no second owner.

Source independence: 12 passages compared with 8 sources, none shared beyond standard names and formulas (the route of §1.5 states the facts Elias's proof of Theorem 2.58 quotes, in the roadmap's words and with supplier citations); largest share Elias, about 25 of 105 source citations, then Cautis–Kamnitzer–Morrison, about 21; contents compared with both: independent (Elias §§2.1–2.8 and 3.1–3.2 fall in §§2.1, 2.3, 3.2, 3.5; Cautis–Kamnitzer–Morrison §§2–6 are spread over Layers 1, 2, 3 and 5, with their §5 ladders moved before the functor; the order inside Layer 5 is forced by its `*Needs:*` lines; Layers 0, 4 and 6–9 have no counterpart in either).

Research link: Layers 2–5 are Cautis–Kamnitzer–Morrison's presentation theorem and skew Howe duality (2014) and Elias's light ladder basis (2015); Layers 6–9 are Tubbenhauer–Vaz–Wedrich (2017), Kuperberg (1996) with Sikora–Westbury (2007), Bodish–Elias–Rose–Tatham (2021) and Sartori–Tubbenhauer (2019). Rests on the README's Summary and References and on the texts read.

## Not verifiable

- Doty 2003, Theorem 4.2; Berenstein–Zwicknagl, Propositions 2.28 and 2.33; Andersen–Stroppel–Tubbenhauer; Robert–Wagner, Theorem 3.30: not opened at their locators; they are cited for steps inside the proofs of the sources read, or in the Scope.
- Numbering in the published versions was not compared: the arXiv versions were read.
- That the full subcategory on the words `∗ ⊗ X` of §9.2 is equivalent to Sartori–Tubbenhauer's presented `Web_A`-category was checked on the generators and the ideal only (their §3A leaves the free construction to the reader).

## Source issues

- **Error** in Cautis–Kamnitzer–Morrison (arXiv:1210.6437) at Theorem 4.4.1, §4.4, printed page 21: the source says the functor from the `n`-bounded quotient to `Rep(SL_n)` is fully faithful; it should be bijective on Hom spaces between weights of equal total, as its map (4.7) and proof are; affects a stated result.
- **Error** in Kuperberg (arXiv:q-alg/9712003) at §4, the `G₂` pentagon relation: Sikora–Westbury report that its signs are wrong (not recomputed here); it should be as their rule `S₇`; affects a stated result; corrected in print at Sikora–Westbury, Definition 7.1, rule `S₇`, printed page 25.
- **Misprint** in Sartori–Tubbenhauer (arXiv:1701.02932) at Definition 7.9: the category is called the "q-Bauer" category; it should be the `q`-Brauer category; affects nothing.

## For the human reviewers

- Scope: the integral presentation theorem of Layer 3 rests on Elias, arXiv:1510.06840, for which the README gives no journal reference; the source calls its proof of Theorem 2.58 a sketch quoting standard facts (README References, Elias entry).
- Licence: the README gives no journal reference for Bodish–Elias–Rose–Tatham, arXiv:2103.14997; both texts were read on arXiv.
