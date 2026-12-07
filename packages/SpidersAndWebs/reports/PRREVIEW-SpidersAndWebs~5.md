# Review of SpidersAndWebs (pull request #4036 at a2362ed)

**Verdict:** needs changes

**Summary.** One finding needs a change: in Layer 8 the type `C` presentation theorem is stated against `Rep_q(Sp_2n)` for every `n ≥ 1`, but for `n = 1` the supplier's normalization makes `Rep_q(Sp_2)` the category `Rep_q(SL₂)`, whose standard representation has loop value `−[2]_q`, while `Web(sp_2)` has circle `−[2]_(q²)`; the statement is true for `n ≥ 2` and needs the parameter `q²` (or the form fixed explicitly) at `n = 1`. The three findings and four corrections of the previous review are all repaired. There are four small corrections and one format note, none blocking, and two facts for the human reviewers.

## R01 (P2) — For `n = 1` the type `C` theorem of Layer 8 compares `Web(sp_2)`, with circle `−[2]_(q²)`, to a category whose standard representation has dimension `−[2]_q`

An implementer who states Layer 8 with the suppliers as they are gets a false statement at `n = 1`, and the layer's own Check and its own parenthesis then point at two different parameters. Layer 8 (lines 874–879) defines `FRep(sp_2n)` "as the full subcategory of `Rep_q(Sp_2n)` on tensor products of the fundamental representations" and asks for an equivalence `Web(sp_2n) ⥤ FRep(sp_2n)` with no restriction on `n`; the generators are given for `1 ≤ k ≤ n − 1`, and the first Check treats `n = 1`.

The circle of `Web(sp_2n)` is `−[n][2n+2]/[n+1]`, which at `n = 1` is `−[4]/[2] = −(q² + q⁻²)`, as the Check says. On the other side, QuantumGroupsAtRootsOfUnity's Conventions normalize the symmetrizer on every simple factor by `dᵢ = 1` on the short simple roots, so for the one root of `C₁` it is `d = 1` and `Rep_q(Sp_2)` is `Rep_q(SL₂)`; its 10.2 gives the self-duality of `Δ(1)` the loop value `−[2]_q = −(q + q⁻¹)`, and Layer 8 cites exactly that section "for `n = 1`". Every exact pairing of `Δ(1)` with itself is a rescaling `(cη, c⁻¹ε)` of that one, so its loop value is `−[2]_q` whatever the scaling, and `q² + q⁻² ≠ q + q⁻¹` in `ℚ(v)`: no monoidal functor sends the generator of `Web(sp_2)` to `Δ(1)`. Bodish–Elias–Rose–Tatham work with the form `(εᵢ, εⱼ) = δᵢⱼ`, for which the root `2ε₁` of `C₁` is long, and they say so after their Proposition 2.5: their `U_q(sp_2)` is `U_(q²)(sl₂)`. For `n ≥ 2` the two normalizations agree (short roots `εᵢ − εⱼ` of square length `2`), and I recomputed `n = 2`: `−[2][6]/[3] = −(q⁴ + q² + q⁻² + q⁻⁴)`, the sum of `q^((2ρ, ±εᵢ))` for `2ρ = 4ε₁ + 2ε₂`.

Smallest change: say in Layer 8 (or in the Conventions, which fix the root data of `SL_n`, `GL_n` and `gl_m` only) that `Sp_2n` is the simply connected datum of type `C_n` with the form `(εᵢ, εⱼ) = δᵢⱼ`, which is the supplier's normalization for `n ≥ 2`, and that for `n = 1` the category meant is `Rep_(q²)(SL₂)` in the supplier's normalization; or state the theorem for `n ≥ 2` and keep `n = 1` as the Check, with `Rep_(q²)(SL₂)` on the representation side. The parenthesis citing 10.2 "for `n = 1`" then reads at the parameter `q²`.

## C01 — The comparison of `Web_R(GL_N)` with `N-Web_g` in §6.1 makes sense only over `ℚ(v)` and uses §6.2

§6.1 (lines 732–734) asks to prove that `Web_R(GL_N)` "is Tubbenhauer–Vaz–Wedrich's exterior web category `N-Web_g`" for the ring `R` of the section, with `*Needs:* §§0.3, 2.1, 2.3; Foams 0.9`. `N-Web_g` is a subcategory of `N-Web_gr`, which the roadmap defines in §6.2 and only over `ℚ(v)`; and the identification is their Corollary 2.16, whose faithfulness rests on their Lemma 3.13, proved with the Howe duality of §6.2. As written an implementer cannot state the target for a general `R`, and for `ℚ(v)` cannot prove it from the listed needs. Moving the sentence to §6.2 as an item over `ℚ(v)` (citing Corollary 2.16), or restricting it here to `R = ℚ(v)` and adding §6.2 to the needs, would settle it.

## C02 — The module categories `Web_D` and `Web_C` of §9.2 need one-sided ideals, which Layer 0 does not build

§9.2 (lines 906–908) defines them "as quotients of upward presentations (§0.3) acted on by `Web_A`". Sartori–Tubbenhauer (§3A, after Definition 3.1) define a presented `M`-category as the free `M`-category on the generators modulo the *left* `M`-ideal spanned by the relations: closed under composition and under the action of `Web_A`, not under tensoring on the other side. §0.2 builds two-sided tensor ideals and §0.3 presented monoidal categories, so neither gives this object directly, and a reader cannot tell from §9.2 which construction is meant. One sentence would do: either add to §§0.2–0.3 the ideal generated under composition and left whiskering only, with the presented module category and its universal property, or say in §9.2 how the module category is cut out of a monoidal presentation.

## C03 — The pivotal structure "of Snyder–Tingley's ribbon element" is used in §7.3 and Layer 8 but is not defined in the roadmap's terms

§7.3 (line 842) and Layer 8 (line 877) put on `Rep_(t³)(B₂)` and `Rep_q(Sp_2n)` a pivotal structure other than that of `g`, the only one QuantumGroupsAtRootsOfUnity 1.1 supplies, and §§3.1 and 4.3 speak of `g` "twisted by a character" of the weight lattice modulo the root lattice. No target constructs the twisted structure or says which character gives Snyder–Tingley's (for `SL₂` the supplier's 10.2 names `λ ↦ (−1)^⟨λ,h⟩`). Stating once, for instance in §0.4 or the Conventions, that a character `χ` of `X` modulo the root lattice twists the pivotal structure of `g`, and naming the `χ` used in types `B₂` and `C_n`, would give the two theorems a defined target.

## C04 — The stabilization item of §6.2 does not name the category that is equivalent to `Mat(Ȟ)`

Lines 762–763: "for large `N` the functors stabilize to an equivalence with the Hecke category `Mat(Ȟ)`". Their Theorem 3.22 is an equivalence of braided monoidal categories `Mat(∞-Web_gr) ≃ Mat(Ȟ)`, where `∞-Web_gr` is the category of their Definition 2.3 without the exterior relations; the item names neither. Writing "an equivalence `Mat(∞-Web_gr) ≃ Mat(Ȟ)` of braided monoidal categories" makes it a statement.

## N01 — Three points of wording

In §3.2 (line 498) `x_λ` is called a "reduced word", a term the roadmap does not define and Elias does not use (his `x_λ` is a chosen sequence of fundamental weights of weight `λ`, Definition 2.37). In §6.2 (line 757) the Howe duality is written on `Λ_q(ℂ^N ⊗ ℂ^(m|m'))` in a section stated over `ℚ(v)`. In §1.1 (line 249) the convention `[m choose k] = 0` for `k < 0` follows a definition with `k ∈ ℕ`.

## Verified sound

Previous review (head `bdd01d1`), finding by finding:

- R01 (skew Howe between different totals): repaired. §5.3 now reads "for `n`-bounded weights `λ`, `μ` with `λ₁ + ⋯ + λ_m = μ₁ + ⋯ + μ_m`, it maps `1_μ U̇^n(gl_m) 1_λ` isomorphically onto" the Hom space, with the `m = 1` Check; §5.4 and the second Summary bullet are stated for equal totals.
- R02 (fullness of `Web_R(GL_N) ⥤ Sp^+_R(SL_N)`): repaired. §6.1 now states surjectivity "between words obtained from `w` and `y` by inserting labels `N`", with the Check `Hom((N), ∅) = 0`.
- R03 (gradedness in positive characteristic): repaired. §1.3 has the target "every `U_R`-linear map `f : M → N` between weight modules preserves weights" with a route, cited in §§1.5 and 4.1; recomputed below.
- C01–C04 and N01: repaired (the `GL_N` tilting sentence is cut; the Conventions have "Fields of the sources"; `FGPHopfModuleCat` is a full subcategory of `ModuleCat H` with its `Category` instance; "stands for the determinant representation"; Snyder–Tingley is in the References, `Mat(Ȟ)`, the circle Check placed in the pivotal extension).

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1 Check | one-object category of `(ℕ, +)` | `End(𝟙) = R[X]`; `(1+X)⊗(1+X) = 1 + 2X + X²` | true | none |
| 0.2 `tensorIdealSpan_le_kerIdeal_iff` | `F s = 0`, `D` without `MonoidalPreadditive` | `FW ◁ F s = FW ◁ F 0 = μ ≫ F(W ◁ 0) ≫ δ = 0` using `MonoidalPreadditive C` | true | none |
| 0.2 `tensorIdealSpan_hom_eq` | whisker `Z ◁ (a ≫ (W ◁ s ▷ W') ≫ b)`; `s` itself | associator conjugate of `(Z ⊗ W) ◁ s ▷ W'`; `s` from `𝟙 ◁ s ▷ 𝟙` | true | none |
| 0.3 Check 2 | `B = [[1,1],[0,1]]` | `B⁻¹Bᵀ = [[0,−1],[1,1]]`, not scalar; `End(of 1) = ℚ` in `TL` | true | none |
| 0.3 universal property | TemperleyLieb §§2.5, 3.1a, 7.2; DiagrammaticCoherence §§0.1–0.3, Layer 5 | sections exist with the cited content (presented monoidal categories; `TLCat.lift_unique`; descent of pivotal structure) | resolved | none |
| 1.1, `existsUnique_deltaBinomial` | `[4 choose 2]`, `[−1 choose 2]`, `k = 0` | `(δ²−2)(δ²−1) = δ⁴−3δ²+2`; `(−1)(−δ)/δ = 1`; `p·1 = 1`; `[j] = S_(j−1)`, `∏_(i<k) S(i) = [k]!` | true; Elias Definition 2.3 | none |
| 1.2 Check 1 | `n = 2`, `Δ(E) = E⊗1 + K⊗E` | `E(x₁⊗x₂) = q x₁⊗x₁`, `E(q x₂⊗x₁) = q x₁⊗x₁`; difference `0` | true | none |
| 1.3 weight preservation | `⟨μ,y⟩ = b`, `⟨ν,y⟩ = a < b`; `GL_n` at `q = 1` | `[b−a choose b−a] = 1`, `[0 choose b−a] = 0`; full-`Y` binomials are in QuantumEnvelopingAlgebras 3.1, action in 4.1 | true | none |
| 1.4, `MinusculePath`, `card_minusculePath_two` | `n = 3`, `(1,1,1)`; `n = 2`, `m = 0, 1, 2` | endpoints `(3,0,0)`, `(2,1,0)`², `(1,1,1)`: `1+4+1 = 6`; `1, 1, 2 = catalan m` | true; Elias Definition 2.25 | none |
| 2.2 | `n = 2, 3` | `[2 choose 1] = δ`, `[3] = δ² − 1`; CKM Lemma 2.2.1, (2.13) is the Serre relation | true | none |
| 2.3 rungs | Elias Example 2.12, Proposition 2.16 | outward when `{a,b}` inside `{c,d}`; lowers the weight | true | none |
| 3.2 | Elias Definition 2.37, Theorems 2.39, 2.57 | spanning in `Fund⁺`; independence with unit leading coefficient, kept over every field | supported | N01 |
| 3.3 headline | Elias Theorem 2.58; zero ring | any `ℤ[q,q⁻¹]`-algebra; equal free ranks, injective over fields, Nakayama; trivial for `R = 0` | supported (source sketches) | none |
| 3.4 | `TauCeti.CellularBasis` fields | basis on `Σ μ, M μ × M μ`, anti-involution, `a·C ≡ Σ r_u C` modulo lower cells; `E(w, λ)` finite | fits | none |
| 4.1 | supplier 8.1, 8.2 | `T(λ)` summand of `Λ^(x_λ)` (maximal weight, multiplicity one); closure under `⊗` | true | none |
| 4.2 | supplier 8.4, 9.1, 9.2 | `ℓ = ∞` includes `q = ±1` in characteristic `0`; `Ver_p` for `p ≥ h = n` | true | none |
| 5.3, 5.4 | `m = 1`, `(n)` and `(0)`; CKM map (4.7) | source Hom `0`, target `ℚ(v)`; (4.7) defined for equal totals only | repaired, true | none |
| 6.1 | `(N)`, `∅` | `Hom_Web = 0` (total label), `End_Sp(∅) = R` | true | C01 |
| 6.2 | TVW Definitions 2.5, 2.7, Proposition 2.15, Corollary 2.16, Theorems 3.6, 3.20, 3.22 | `Γ_N` braided equivalence on `Mat(N-Web_gr)`; `Mat(∞-Web_gr) ≃ Mat(Ȟ)` | supported | C01, C04 |
| 6.2 Check | `N = 1` | green `[1 choose 2] = 0`; red `[2 choose 2] = 1` | true | none |
| 7.2 | SW Corollaries 5.1–5.2, Theorem 6.2, Proposition 6.3, Theorem 7.2 | `S₃` coefficient `−(q^(1/2) + q^(−1/2))`; `S₈` denominators `q²−1+q⁻²`, `q+1+q⁻¹`; annulus rules absent in the disk | supported | none |
| 7.3 | Kuperberg Theorems 5.1, 5.3, 6.1, 6.9, 6.10; `G₂` circle | surjective at `q = 1`, hence generic; equal dimensions; `Σ p^((2ρ,β)) = p^(±10) + p^(±8) + p^(±2) + 1` at `p² = q` | supported | C03 |
| Layer 8 | `n = 1`, `n = 2` | `n = 1`: web circle `−(q²+q⁻²)`, supplier loop `−(q+q⁻¹)`; `n = 2`: `−(q⁴+q²+q⁻²+q⁻⁴)` both sides | false at `n = 1` | R01 |
| 9.2 | Sartori–Tubbenhauer Definitions 2.3, 3.1, 3.2, 4.1 | `Web_A` monoidal on objects `a > 0`; `Web_D`, `Web_C` left `Web_A`-categories modulo a left ideal | supported | C02 |
| 9.3 | Theorems A, B, 7.1–7.4 | pairs `(sp_n, sp_2k)`, `(sp_n, so_2k)`, `(so_n, so_2k)`, `(so_n, sp_2k)`; centralizer for `n` odd or after Remark 1.2 | true | none |

- Source locators read in the text, arXiv versions: about 45 (Elias 12, Cautis–Kamnitzer–Morrison 9, Tubbenhauer–Vaz–Wedrich 9, Sikora–Westbury 6, Kuperberg 5, Sartori–Tubbenhauer 9, Bodish–Elias–Rose–Tatham 5, Snyder–Tingley 2); every sampled target was read at its locator.
- Library declarations opened at the pins: Tau Ceti `TauCeti.FiniteHopfModuleCat` (`Algebra/Category/FiniteHopfModuleCat/Basic.lean`), `TauCeti.MonoidalIdeal` (`CategoryTheory/Monoidal/Envelope/Quotient.lean`), `TauCeti.CellularBasis` (`Algebra/Cellular/Basic.lean`); Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `DyckWord.card_dyckWord_semilength_eq_catalan`. No generated tensor ideal and no monoidal instance on `CategoryTheory.Free` at the pins.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras Conventions, 3.1, 3.2, 4.1 (main); QuantumGroupsAtRootsOfUnity Conventions, 1.1, 1.3, 1.4, 4.2, 4.3, 8.1, 8.2, 8.4, 9.1, 9.2, 10.2 (open head); TemperleyLieb §§2.5, 3.1a, 7.2 (main); DiagrammaticCoherence §§0.1–0.3 and Layer 5, Foams 0.9, TypeAHeckeAlgebras, PivotalSpherical (main).
- Dependency check: `depcheck: 50 roadmaps, 221 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates against the pins, `sorry` the only warning (four theorems). Elaborated types compared with the README: the two sorried ideal theorems carry `MonoidalPreadditive C`; the definition and the two proved lemmas do not need it; no needed binder is lost. No `set_option`, no sorried data. The four sorried statements were read against the library and none follows from a single lemma.
- Automatic checks on this head: all passed.
- Pull request text: the title and description agree with the head (a new roadmap; one supplier still open, QuantumGroupsAtRootsOfUnity, named).

Downstream use: the integral presentation theorem (§3.3), 7 clauses: commutative `A`-algebra `R` → Conventions; `Sp_R(SL_n)` → §2.1 through §0.3; `FundRep_R(SL_n)` → §1.3 through §0.4 and QuantumEnvelopingAlgebras 3.2; `Λ^k_R` → §1.2 and QuantumEnvelopingAlgebras 4.1; `Γ_n` → §3.1; pivotal for `g` → §3.1; equivalence → §§1.5, 3.2, weight preservation of §1.3, Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`.

Downstream use: the tilting equivalence (§4.1), 5 clauses: field `k`, `q ∈ kˣ` → Conventions; `Mat_`, `Karoubi` → Mathlib with Tau Ceti's monoidal instances (TemperleyLieb §7.1); `Sp_k(SL_n)` → §2.1; `Tilt_q(SL_n)` → QuantumGroupsAtRootsOfUnity Layer 8; `FundRep_k` full in `Rep_q` → §1.3; equivalence → §3.3 with the supplier's 8.1–8.2.

Downstream use: quantum skew Howe duality (§5.4), 5 clauses: `U̇(gl_m)` over `ℚ(v)` → QuantumEnvelopingAlgebras 5.3; `n`-bounded quotient → §5.1; `Sp^+` → §2.2; `Ψ^n_m` → §5.4 with §2.3; bijection for equal totals → §§5.3, 3.3.

Not written in Lean: none of the three is statable at the pins (no spider, no `FundRep_R`, no `U̇`), as the module docstring says; its reasons hold against the suppliers as they are.

Overlap check: read TemperleyLieb (main and its open revision), QuantumGroupsAtRootsOfUnity, TwoKacMoodyAlgebras, EquivariantGlNLinkHomology, TensorProductAlgebrasAndKnotHomology, Foams, QuantumGroups. Shared objects: the `n = 2` comparison with tilting modules, owner QuantumGroupsAtRootsOfUnity 10.2–10.7 (cited); categorified skew Howe duality, owner TwoKacMoodyAlgebras (named, not a supplier); the raw web syntax, owner Foams 0.9 (cited); the `SL_n` spiders for `n ≥ 3`, which TemperleyLieb's Scope leaves out, owner this roadmap. A search of the open heads for generated tensor ideals, Hopf modules over a ring, light ladders, rank two spiders and coideal subalgebras found no second owner.

Source independence: 14 passages compared with 8 sources, none shared beyond a definition of about ten words (the classification of rungs, Elias §2.3) and standard names; largest shares Cautis–Kamnitzer–Morrison and Elias, each roughly a third of the locators (rough count); contents compared with both: independent (Cautis–Kamnitzer–Morrison §§2–6 are spread over Layers 1, 2, 3 and 5 in another order; Elias §§2.4–2.8 are one subsection, §3.2; Layers 0, 4 and 6–9 have no counterpart in either).

Research link: Layers 2–5 are Cautis–Kamnitzer–Morrison's presentation theorem and skew Howe duality (2014) and Elias's light ladder basis (2015); Layers 6–9 are Tubbenhauer–Vaz–Wedrich (2017), Kuperberg (1996) with Sikora–Westbury (2007), Bodish–Elias–Rose–Tatham (2021) and Sartori–Tubbenhauer (2019). Rests on the README's Summary and References and on the texts read.

## Not verifiable

- Doty 2003, Theorem 4.2; Berenstein–Zwicknagl, Propositions 2.28 and 2.33; Andersen–Stroppel–Tubbenhauer; Robert–Wagner, Theorem 3.30: not opened; they are cited for steps inside the proofs of the sources read, or in the Scope.
- Numbering in the published versions was not compared: the arXiv versions were read.
- Which character of the weight lattice gives Snyder–Tingley's pivotal structure in types `B₂` and `C_n` was not computed (C03 asks the roadmap to name it).

## Source issues

- **Error** in Cautis–Kamnitzer–Morrison (arXiv:1210.6437) at Theorem 4.4.1, §4.4, printed page 21: the source says the functor from the `n`-bounded quotient to `Rep(SL_n)` is fully faithful; it should be bijective on Hom spaces between weights of equal total, as its map (4.7) and proof are; affects a stated result.
- **Error** in Kuperberg (arXiv:q-alg/9712003) at §4, the `G₂` pentagon relation: Sikora–Westbury report that its signs are wrong (not recomputed here); it should be as their rule `S₇`; affects a stated result; corrected in print at Sikora–Westbury, Definition 7.1, rule `S₇`, printed page 25.
- **Misprint** in Sartori–Tubbenhauer (arXiv:1701.02932) at Definition 7.9: the category is called the "q-Bauer" category; it should be the `q`-Brauer category; affects nothing.

## For the human reviewers

- Scope: the integral presentation theorem of Layer 3 rests on Elias, arXiv:1510.06840, for which the README gives no journal reference; the source calls its proof of Theorem 2.58 a sketch quoting standard facts (README References, Elias entry).
- Licence: the README gives no journal reference for Bodish–Elias–Rose–Tatham, arXiv:2103.14997; both texts were read on arXiv.
