# Review of TwoKacMoodyAlgebras (pull request #4043 at 5f01bf7)

**Verdict:** needs changes

**Summary.** The five findings of the previous review are repaired, but the roadmap still needs changes for two new findings. In 6.2 the degree-zero trace theorem is stated for every field and every symmetrizable datum, while the proof it cites needs a perfect field and, for the identification with `U̇_𝒜`, the invertibility of the `dᵢ` that the roadmap's own 2.4 assumes. In 0.7 the cyclicity isomorphisms of a twisted horizontal trace are written with the twist on the wrong 1-morphism, so the formula is not composable, and they are isomorphisms only when duals exist. There are three small corrections and one format note, none blocking, and one question; nothing is left for a human to decide.

## R01 (P2) — The degree-zero trace theorem of 6.2 is stated for every field and every symmetrizable datum, but its cited proof needs a perfect field and invertible `dᵢ`

A consumer who takes the first bullet of 6.2 (lines 1002–1005) gets `K₀(𝒰̇) ⊗_ℤ k ≅ k[q, q⁻¹] ⊗_𝒜 U̇_𝒜 → vTr(𝒰⁰)` as an isomorphism "for every symmetrizable datum with finite `I` … and every choice of parameters", under the section's standing hypothesis "over a field `k`". The Summary repeats it (lines 55–56). Neither clause is supported at that generality.

Beliakova–Habiro–Lauda–Webster prove Thm. 8.1 in two steps. Injectivity of the Chern character is their Prop. 2.4, whose hypothesis is a perfect field (the proof uses that the dimension of a division algebra over its centre is prime to the characteristic). The identification `K₀(𝒰̇) ≅ U̇` is quoted from Webster's Theorem A, which assumes every `dᵢ` invertible; this roadmap's 2.4 (line 623) assumes the same, "a field in which every `dᵢ` is nonzero". So for `B₂` (`d = (1, 2)`) over `𝔽₂` the left-hand isomorphism has no supplier in this roadmap or in the source, and over an imperfect field such as `𝔽_p(t)` the injectivity has none. Their paper defines its Cartan data as simply laced, where `dᵢ = 1`, so the sentence before Thm. 8.1 that extends it to all symmetrizable data does not address the `dᵢ`.

The smallest repair: in the first bullet of 6.2 add "`k` perfect, and every `dᵢ` nonzero in `k`" (the second is 2.4's hypothesis), and say the same in the Summary bullet. If the Chern character isomorphism `K₀(𝒰̇) ⊗ k → vTr(𝒰⁰)` is wanted without the condition on the `dᵢ`, state it separately without the identification with `U̇_𝒜`.

## R02 (P2) — The cyclicity isomorphisms of 0.7 put the twist on the wrong 1-morphism, and are isomorphisms only when duals exist

The trace-class bullet of 0.7 (lines 343–345) asks for "the cyclicity isomorphisms `[Σ(G) ∘ F] ≅ [F ∘ G]` for `F : a → b`, `G : b → Σa`". With the objects of 0.7, pairs `(a, X : a → Σa)`, neither side is defined for a general `Σ`: `Σ(G) : Σb → Σ²a` cannot follow `F : a → b`, and `F` cannot follow `G`. The composable pair is `G ∘ F : a → Σa` and `Σ(F) ∘ G : b → Σb`, which is how AnnularKhovanovHomology §5.1 states what it consumes from this section (`[G ∘ F] → [Σ(F) ∘ G]`, the class of `(F, id)`), and what Beliakova–Putyra–Wehrli's `θ` is in their convention.

The map is also not invertible in general. Beliakova–Putyra–Wehrli Prop. 3.4 makes the horizontal trace a preshadow, and a shadow only when the bicategory has right duals. Witness: the `k`-linear bicategory with one object, 1-morphisms `xⁿ` and only scalar 2-morphisms. In `hTr(𝒞, id)` the endomorphisms of `[xⁿ]` are `⊕_p k·[xᵖ, id] = k[r]` with `r = [x, id]`, since sliding only relates pairs with the same `Z`; the cyclicity morphism for `F = x`, `G = xⁿ⁻¹` is `r`, which is not a unit of `k[r]`.

Repair: write the bullet as cyclicity morphisms `[G ∘ F] → [Σ(F) ∘ G]`, isomorphisms when `F` has a left adjoint (Beliakova–Putyra–Wehrli Prop. 3.4), and make the same change in the bullet on complexes (lines 348–351), which calls them chain isomorphisms.

## C01 — In 2.1, "`End(1_λ)` … is `k` in degree `0`" does not follow from the surjection

The sentence (lines 569–570) begins "Hence", but the surjection `Π_λ → End(1_λ)` of Khovanov–Lauda III Prop. 3.6 only shows that degree `0` is spanned by the identity and that negative degrees vanish. That `id_(1_λ) ≠ 0`, at the generality of 2.1 (any ring, any root datum), is part of nondegeneracy (2.3), which has hypotheses. "is spanned by `id_(1_λ)` in degree `0`" is what 2.1 proves; the equality with `k` belongs to the consequences in 2.3, where `Π_λ ≅ End(1_λ)` is already stated.

## C02 — The gloss of Cautis–Lauda's `Q`-strong 2-representations in 3.2 omits two of their conditions and uses "integrable" in another sense

The parenthesis (lines 694–697) lists the conditions of their Def. 1.2 but leaves out that every space of 2-morphisms is finite-dimensional (part of their condition (2)) and that each `Eᵢ1_λ` has a left and a right adjoint in an idempotent complete 2-category. Their integrability, `1_(λ+rαᵢ) = 0` for `|r|` large, is also not the local nilpotence that "integrable" means in 3.1. Since Thm. 1.1 is stated here for the glossed notion, either complete the gloss or cite the definition by its locator alone.

## C03 — The Summary calls the vertical trace "the idempotented current algebra `U̇(𝔤[t])`" over any field

The trace bullet of the Summary (lines 56–58) opens "Over a field" and then identifies the trace in simply laced finite type with `U̇(𝔤[t])`. Section 6.2 states the isomorphism with `Ċ_k𝔤`, and 6.1 says that `C_k𝔤 = C_ℤ𝔤 ⊗ k` is built from divided powers and is `U(𝔤 ⊗ k[t])` only in characteristic zero. In characteristic `p` the two differ, so the Summary would read better as "`Ċ_k𝔤`, which is `U̇(𝔤[t])` in characteristic zero".

## N01 — The module docstring of `Suggested.lean` attributes Drinfeld's presentation to the README Summary, which does not list it

Lines 15–20 of the docstring list "the headline theorems (README Summary)" and end with Drinfeld's presentation; the Summary's seven bullets do not mention it. A clause in the Summary's trace bullet, or "and, from §6.1," in the docstring, would make the two agree.

## Questions for the author

- The Theorem of 5.3 has no locator for the identification itself, only for its ingredients (Ehrig–Tubbenhauer–Wedrich Def. 3.3, EquivariantGlNLinkHomology §2.2). Which source shows that the image of the Rickard differential is the differential of the crossing complex over `Λ_N`, up to a unit, for all labels? Queffelec–Rose §4.1 defines its crossing complexes as the images of its shifted complexes, so it does not compare the two; I could check the terms and the degrees (they agree), not the differentials.

## Earlier findings

- R01 (shifts in 5.3): repaired. 5.3 now reads "these complexes need no homological shift" and matches `Θᵢ` with the negative crossing; for `(1, 1)` the terms sit in degrees `−1`, `0`, as in EquivariantGlNLinkHomology §2.2.
- R02 (structure theorem of 4.2): repaired. The hypothesis is now "killed by long enough products of `F`'s" and the conclusion "an exhaustive filtration … `⋃_r V{r} = V`", with finiteness only under the bounded-chain hypothesis of Rouquier Thm. 5.8.
- R03 (boundedness in 3.4): repaired. "The complex is bounded above but not below … On each object of an integrable 2-representation only finitely many terms are nonzero"; 5.3 places both complexes in `𝒰̇(gl_m)^(≥0)`.
- R04 (cyclicity after rescaling in 1.4): repaired. 1.4 states cyclicity "when `tᵢⱼ = tⱼᵢ` for all pairs with `dᵢⱼ > 0`", the invariance of the cycle product, and the affine `A₂^(1)` Check; 6.2 cites Prop. 9.2 for the other biadjoint structure.
- R05 (2-cell dual in 0.1): repaired. 0.1 cites MatesDoubleCategories §M3.2, which is on main and constructs the 2-cell dual, and says that Mathlib's opposite "is the 1-cell dual".
- C01–C06, N01, N02: all applied (Rickard attribution; bubble index; `Suggested.lean` reduced to the current algebra and `drinfeld_presentation`; no symmetrizer in the Lean statement; the equivalence for 2-representations generated by lowest weight objects stated in 4.2; the three locators; the single `import Mathlib`; no `comm`).
- Questions: the generality of Layer 4 is now argued through the free datum `X′`; I recomputed `hᵢ(αⱼ) = aᵢⱼ` and `⟨hᵢ, λ₀′ + β⟩ = ⟨hᵢ, λ₀⟩ + Σⱼ βⱼaᵢⱼ` there. The `N = 1` case of foamation is now given its own route through Robert–Wagner Prop. 4.2.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
|---|---|---|---|
| 0.1 linear bicategories, opposite | Brundan §2; Mathlib `Bicategory/Opposites.lean`; MatesDoubleCategories §M3.2 | Brundan: hom-categories opposed, horizontal composition kept; Mathlib: 1-cell dual, 2-cell dual a TODO; M3.2 constructs it | sound |
| 0.3 presentations, Check | `x² = 1`, `deg x = 2` | `deg x² = 4`, `deg 1 = 0`; quotient `k[x]/(x² − 1) ≠ 0`, so no such grading | sound |
| 0.6 traces, Checks | `Mat₂(k)`; `k[x]/(x²)` | `[E₁₁] = [E₂₂]`, `Tr = k`; `Tr(𝒞⁰) = ⊕_a k = k[q^±]`, `[x]` in degree 2 outside the image | sound |
| 0.7 horizontal trace | one object, 1-morphisms `xⁿ`, scalar 2-morphisms | `End([xⁿ]) = k[r]`; cyclicity morphism `= r`, not a unit; types: `Σ(G) ∘ F` not composable | R02 |
| 1.1 data | `αᵢ = 0` allowed? | `hᵢ(αᵢ) = 2 ≠ 0`, so `αᵢ ≠ 0`; `sl₂`: `h(α) = 2`; `gl_m`: `hᵢ(αᵢ₊₁) = −1` | sound |
| 1.2 Rouquier's definition | Brundan Def. 1.1, (1.5)–(1.9); `sl₂`, `n = 0, ±1, 2` | `deg σ = dᵢ(n − 1 + aᵢⱼ) + dᵢ(1 − n) − dᵢaᵢⱼ = 0`; summand `r`: `dᵢ(1 − n + 2r)`, shifts `±1` at `n = 2` | sound |
| 1.3 Khovanov–Lauda presentation, Check | Brundan (1.20)–(1.22), `λ = 0`, `t = 1` | bubbles with `−1` dots `= id`; terms `(r, s) = (−1, 0), (0, −1)`; undotted bubbles opposite, degree 2 | sound |
| 1.4 Brundan's theorem, cyclicity | forest with one double edge; `A₂^(1)`, `t₁₂ = −1` | ratio moves by `μᵢ^(aᵢⱼ)μⱼ^(−aⱼᵢ)`; child with `aⱼᵢ = −1` solvable; cycle product stays `−1` | sound |
| 1.4 bubbles | degrees from Conventions | `η′, ε`: `2dᵢ(r + 1 − n)`; `η, ε′`: `2dᵢ(r + 1 + n)`; zero at `r = ±n − 1`, as (1.20)–(1.21) | sound |
| 1.5 symmetries | primed parameters twice | `′′tᵢⱼ = tᵢⱼ`, `′′s = s`, so `T² = id` as Brundan notes; rescaling of the Check is the identity | sound |
| 1.6 quiver Hecke action, relations | sign dictionary; `a = b = 1` | `ψ = −τ`: `ψyᵣ − yᵣ₊₁ψ = −δ` both sides; one same-colour crossing per triple; `EF1_n = FE1_n + [n]1_n` | sound |
| 2.1 endomorphisms of `1_λ` | Khovanov–Lauda III Prop. 3.6 | surjection `Π_λ → End(1_λ)`; degree 0 spanned by `id`, equality with `k` not shown | C01 |
| 2.2 spanning, form, bound | Khovanov–Lauda III Prop. 2.4, 3.11, 3.12, Cor. 3.14; `sl₂` | `τ(Eᵢ1_λ) = qᵢ^(−1−n)Fᵢ`; `⟨E, E⟩ = (1 − q²)⁻¹`; rank of `End(E1_λ)` is `π/(1 − q²)` | sound |
| 2.4 categorification of `U̇` | Lusztig's indexing for `sl₂` | `E^(a)1_(−n)F^(b)`, `n ≥ a + b` ⇔ weight `≤ b − a`; `F^(b)1_nE^(a)` ⇔ weight `≥ b − a` | sound |
| 3.1 2-representations, Checks | one nonzero weight with `n = 0`; with `n = 1` | `ρ : 0 → 0` invertible; `ρ : 0 → 0 ⊕ Id` not | sound |
| 3.2 control theorems | Cautis–Lauda Def. 1.2 conditions (1)–(5) | gloss lacks finite-dimensional Homs and adjoints of `Eᵢ`; their integrability is vanishing of `1_(λ+rαᵢ)` | C02 |
| 3.4 Rickard complexes | Chuang–Rouquier §6.1 at `λ_CR = −n`; Rouquier §5.3.2 | theirs: `E^(λ+r)F^(r)` in degree `−r` on weight `−λ`, equals the README's for `n ≤ 0`; Rouquier: degree `+r` | sound |
| 4.2 structure and universality | Rouquier Cor. 5.7, Thm. 5.8; *Quiver Hecke* Thms. 4.19, 4.22, §4.4.1; free datum `X′` | exhaustive filtration, finite under bounded chains; `hᵢ(αⱼ) = aᵢⱼ` in `X′`; `H₁ = k[z]`, `H₂ = 0` | sound |
| 5.2 foamation | Queffelec–Rose Lemma 3.7 (`m, n ≥ 2`), Thm. 3.9; Queffelec–Rose–Sartori Thm. 4.1; `N = 1` | attributions match; `aᵢ = 1`: `Eᵢ` creates label 2, zero at `N = 1` | sound |
| 5.3 crossing complexes | `(1, 1)`; `n ≥ 0` and `n ≤ 0` | terms vanish for `s > min`; degrees `−1, 0`, `FE⟨1⟩ → 1`; supplier §2.2: negative crossing in degrees `−k`; rungs `|a − b| + s`, `s` | sound (question) |
| 6.2 traces of `𝒰` | `B₂` over `𝔽₂`; `𝔽_p(t)`; Thms. 8.4, 6.1–6.2, Cor. 6.3, Props. 9.1–9.2 | Prop. 2.4 needs perfect `k`; Webster Thm. A needs `dᵢ` invertible; the other statements match | R01 |
| H1 Brundan's isomorphism | Main Theorem, Def. 1.1 | any ground ring, parameters not assumed homogeneous | sound |
| H2 nondegeneracy | Webster Theorem A | any commutative ring with `dᵢ` invertible, homogeneous `Q`, any Cartan datum | sound |
| H3 `U̇_𝒜 ≅ K₀(𝒰̇)` | Khovanov–Lauda III Thms. 1.1, 1.2 | surjective over any field; injective when nondegenerate | sound |
| H4 2-representations | as 3.1–3.4 | as above | sound (C02) |
| H5 cyclotomic universality | *Quiver Hecke* Thms. 4.24, 4.25; `sl₂`, `Λ = 1` | `Z_Λ ≅ k_Λ`; `R^Λ(α) = k`, `R^Λ(2α) = 0` | sound |
| H6 skew Howe duality | as 5.1–5.3 | as above | sound (question) |
| H7 traces | as 6.2; characteristic `p` | `Ċ_k𝔤` is the divided-power form, not `U̇(𝔤_k[t])` | R01, C03 |
| `drinfeld_presentation` | empty `ι`; `A = [[2]]`; relations against (C1)–(C6b) | both sides `k` for empty `ι`; `c3` at `r = 0` is (C2); `[Hᵢ, Eⱼ] = Aᵢⱼ Eⱼ` in Mathlib; `PosDef` includes symmetry | sound |

- Downstream use: `K₀(𝒰̇) ≅ U̇_𝒜`, 7 clauses: finite `I`, `CartanDatum` → QuantumEnvelopingAlgebras §0.1; field with `dᵢ ≠ 0`, homogeneous parameters → KLRAlgebras `IsHomogeneous`; `𝒰(P)` → 1.2 with 0.2–0.3; Karoubi envelope → 0.4; graded `K₀` → 0.5, `TauCeti.LaurentK0`; `U̇_𝒜` → QuantumEnvelopingAlgebras §5.3; divided powers and relations → 1.6; nondegeneracy → 2.3.
- Downstream use: annular traces (AnnularKhovanovHomology §§5.1, 5.7), 7 clauses: `hTr(𝒞, Σ)`, `Σ_q`, complexes → 0.7; cyclicity morphisms `[G ∘ F] → [Σ(F) ∘ G]` → 0.7, stated there with other types and as isomorphisms (R02); `𝒰(gl_m)^(≥0)` → 5.1; foamation, eventual fullness → 5.2; `U̇(gl_m[t])^(≥0)` → 6.1; `vTr^•` isomorphism over `ℂ` → 6.2; comparison of `vTr` with `hTr` → 0.7.
- Downstream use: `𝒰(𝔤)` acting on `T^λ`-modules (TensorProductAlgebrasAndKnotHomology 2.2, 5.1), 5 clauses: `𝒰(𝔤)` → 1.2–1.3; 2-representations and their morphisms → 3.1; strong 2-representations → 3.2; cyclotomic action → 4.1; universality and the equivalence for lowest-weight-generated 2-representations → 4.2.
- Overlap check: read KLRAlgebras, KacMoodyPartII, Foams (main), TensorProductAlgebrasAndKnotHomology, EquivariantGlNLinkHomology, AnnularKhovanovHomology, SpidersAndWebs (open); `𝒰`, 2-representations, universality, horizontal traces and categorified skew Howe duality are owned here and cited by the others; KLR algebras by KLRAlgebras; crossing complexes by EquivariantGlNLinkHomology §2.2; `𝔤[t]` by CohomologyOfGroupSchemesAndCurrentAlgebras §4.1; the 2-cell dual by MatesDoubleCategories §M3.2. No object has two owners; no other roadmap states Drinfeld's presentation.
- Source locators checked against the text this round: about 95, in 19 arXiv texts (Brundan; Rouquier, both papers; Khovanov–Lauda III; Cautis–Lauda; Chuang–Rouquier; Khovanov–Lauda–Mackaay–Stošić; Lauda; Webster, *Unfurling*; Queffelec–Rose; Queffelec–Rose–Sartori; Lauda–Queffelec–Rose; Ehrig–Tubbenhauer–Wedrich; Robert–Wagner; Beliakova–Habiro–Lauda–Webster; Beliakova–Putyra–Wehrli; Beliakova–Habiro–Lauda–Živković; Beliakova–Guliyev–Habiro–Lauda; Cautis–Kamnitzer).
- Library declarations opened at the pins: 14 Mathlib (`Bicategory/Opposites.lean`, `FreeBicategory`, `StrictPseudofunctor`, `Bicategory.Strict`, `EndMonoidal`, `Paths`, `Mat_`, `Karoubi`, `Linear.oppositeCategory`, `LieAlgebra.ExtendScalars.instBaseLieAlgebra`, `LieRing.ofAssociativeRing`, `Matrix.ToLieAlgebra`, `Matrix.PosDef`, `UniversalEnvelopingAlgebra`); 8 Tau Ceti (`SplitK0`, `SplitK0.BiadditiveInvariant`, `LaurentK0`, `GradedExactStructure.split`, `Linear/Mat.lean`, `Linear/Karoubi.lean`, `exists_equiv_iso_of_iso_biproduct`, `PivotalCategory`); `TauCeti.currentAlgebra` is Laurent currents, not the presented algebra.
- Cross-roadmap citations resolved: 26 (KLRAlgebras §§1.1–1.3, Layer 3, §§6.1–6.2 and its `Suggested.lean` names; QuantumEnvelopingAlgebras §§0.1, 5.3; Foams §§1.1, 2.2, 2.3, 3.1–3.3, 4.1, 4.3, 6.6; MatesDoubleCategories §M3.2; DGAInfinity §§1.2, 5.4; HochschildHomologyAndHKR §3.1; PivotalSpherical Conventions on main; EquivariantGlNLinkHomology §2.2, QuantumGroupsAtRootsOfUnity §5.1, CohomologyOfGroupSchemesAndCurrentAlgebras §4.1 at their open heads).
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning of `drinfeld_presentation` only. The `#check @` types of the 8 declarations agree with README 6.1 (`Fintype`, `DecidableEq`, `Field`, `CharZero` present). One-tactic probe on `drinfeld_presentation` (`simp`, `rfl`, `infer_instance`, `exact` with the identity equivalence): none closes it.
- Automatic checks: all passed. Dependency check: `depcheck: 49 roadmaps, 216 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder. Pull request text read against the head: no sentence contradicted.
- Source independence: 21 passages compared with 11 sources, none shared beyond what the mathematics forces (generator and relation lists, the hypotheses of Rouquier Cor. 5.7); largest share Brundan, about 32 of about 200 locators; contents compared with Brundan §§1–5 and Rouquier, *2-Kac–Moody algebras*, §§3–5: independent (Brundan's sections all fall inside 1.4–1.5).
- Research link: Layers 1–4 are the categorified quantum groups of Rouquier (2008), Khovanov–Lauda (2010) and Brundan (2016) that Webster (2017) builds knot invariants on; Layers 5–6 are the skew Howe and trace theorems of Queffelec–Rose (2016) and Beliakova–Habiro–Lauda–Webster (2017) used by Queffelec–Rose–Sartori (2018) for annular link homology. Rests on the README and on these texts as read.

## Not verifiable

- The diagrammatic relations Brundan (1.2)–(1.4), (1.12)–(1.19) and (1.26): the text of the arXiv file loses strand positions, so the sign dictionary of Conventions was checked algebraically (against KLRAlgebras §1.1), not against the pictures.
- Lusztig, *Introduction to quantum groups*, §§23.2, 26.1.1: no legal copy; cited only as quoted by Khovanov–Lauda III and Rouquier, which were read.
- Kang–Kashiwara, Kashiwara, Webster (*Knot invariants*), Mackaay–Stošić–Vaz, Cautis (*Clasp technology*) and Cautis–Kamnitzer–Morrison were not reopened this round; they lie outside the sample and their locators were checked in the previous review.
- The arXiv versions read for Brundan, Khovanov–Lauda III, Queffelec–Rose and Rouquier (*Quiver Hecke algebras*) are the first versions; every number the README cites exists there with the cited content, but agreement with the journal numbering was not checked.

## Source issues

- **Gap** in Beliakova–Habiro–Lauda–Webster, *Current algebras and categorified quantum groups* (arXiv:1412.1417) at Thm. 8.1 and the sentence before it: the source says the theorem holds for all symmetrizable data, with no condition on the field; it should be assumed that the field is perfect (its Prop. 2.4) and that the `dᵢ` are invertible (Webster's Theorem A, which the proof quotes); affects a stated result.
- **Misprint** in Rouquier, *2-Kac–Moody algebras* (arXiv:0812.5023) at §5.1.2: the source orders `X` by differences in the nonnegative span of the coroots; it should be the nonnegative span of the simple roots `αᵢ ∈ X`; affects nothing.

## For the human reviewers

- none
