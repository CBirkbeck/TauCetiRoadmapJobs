# Review of CharacterTheory (pull request #6792 at 9c01d3b)
Folder: `TauCetiRoadmap/RepresentationTheory/CharacterTheory/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 88 changed lines since `54914d7`. The three added sections (§§3.9, 3.10, 4.7) were read against Boyarchenko, arXiv:1006.2476v3 (§2.2, §§A.14–A.18), their statements and Checks were recomputed, and every supplier citation was resolved; the mathematics of all three is sound, including the twisted-conjugation convention of §3.10, which is the consistent one where the source's own statement is not. Changes are needed for two supplier defects: §3.9 builds the mass of a finite groupoid that WeilConjectures §1.7 already owns on `main`, and §4.7 cites InductionRestriction §0.1 for a route that does not use it, while the input the route does use (irreducibles of a `p`-group are monomial) is named nowhere although the pinned Tau Ceti proves it. There are four small corrections and three format notes, none blocking; nothing in this folder is left for a human to decide beyond the note on the single source below.

## R01 (P2) — §3.9 defines and checks the mass of a finite groupoid, which WeilConjectures §1.7 on `main` already owns.

Two roadmaps would each build the measure `1/|Aut(x)|` on isomorphism classes, its independence of the representative and its behaviour under equivalences and disjoint unions, and an implementer of §3.9 would not know that the definition exists. WeilConjectures §1.7 ("Finite groupoid mass") defines `mass(C) = ∑ 1/#Aut(x)` for a groupoid with finitely many isomorphism classes and finite automorphism groups, proves that equivalences preserve it and that disjoint unions add it, and has the Check that the one-object groupoid of a group `G` has mass `1/#G`, not `1`; its scope paragraph says "This roadmap owns finite groupoid mass". §3.9 (lines 578–597) uses the same weighting "with mass 1/|Aut(x)| on each isomorphism class", asks to "Prove invariance under equivalence of groupoids and disjoint-union decomposition", and repeats the Check "The mass of BH is 1/|H|, not 1" without citing it; its `*Needs:*` line names only §§0.1–0.2, 2.2–2.3, 3.1 and Mathlib.

The smallest change: add `WeilConjectures §1.7` to the `*Needs:*` line of §3.9 for the mass, its independence of representatives and its invariance, and keep here what is character theory (the characters on the inertia groupoid, their orthonormality for the weighted Hermitian product, and the invariance of that structure under equivalence). Both roadmaps are on `main`, and the dependency check run on a copy of the README with that citation added reports no cycle and no upward edge (147 edges, 0 problems).

## R02 (P2) — The `*Needs:*` line of §4.7 cites InductionRestriction §0.1, which states nothing the route uses, and omits the two inputs it does use.

An implementer who follows the line is sent to the wrong statement and is left to find the real prerequisite. InductionRestriction §0.1 on `main` is "Induction in stages through an intermediate subgroup": the generator formulas of the transitivity isomorphism `Ind_T^G Ind_S^T ≅ Ind_S^G`. The route of §4.7 (lines 791–798) never induces in stages. What it needs is that every irreducible representation of the `p`-group `Γ` over `ℚ̄_ℓ` is induced from a one-dimensional character of a subgroup, so that the lattice of functions `f(γh) = χ(h)⁻¹ f(γ)` exists at all (Boyarchenko, proof of Proposition A.12(a), p. 55, first sentence). No cited section states this. The pinned Tau Ceti does: `FDRep.exists_nonempty_iso_indFDRep_ofLinearCharacter_of_isNilpotent` in `TauCeti/RepresentationTheory/Induction/Monomial.lean` (algebraically closed, characteristic zero, finite nilpotent group), with Mathlib's `IsPGroup.isNilpotent`.

The second unnamed input is the element of norm `p`: the existence of a norm-one generator of each `(H,χ)`-eigenline rescales a generator of norm `pˢ` by `λ⁻ˢ` with `λ ∈ ℤ[μ_(pʳ)]`, `λ·conj(λ) = p`, which exists exactly when `pʳ > 2` (`1 + i` for `p = 2`, the quadratic Gauss sum for odd `p`; the source's Remark 1.11, p. 6); for `pʳ ≤ 2` the group is abelian and `H = Γ`. The smallest change: replace `TauCetiRoadmap.RepresentationTheory.InductionRestriction §0.1` in the `*Needs:*` line by the Tau Ceti declaration above with `IsPGroup.isNilpotent`, and add one sentence to the route naming the norm-`p` element and the separate case `pʳ ≤ 2` (Mathlib `gaussSum_mul_gaussSum_eq_card` is the nearest pinned statement for odd `p`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | InductionRestriction §0.1 | yes, on `main`: "0.1 Induction in stages through an intermediate subgroup" | no | it states transitivity of induction; the route uses monomiality of `p`-group irreducibles, proved at the pin by `FDRep.exists_nonempty_iso_indFDRep_ofLinearCharacter_of_isNilpotent` |

## C01 — §3.9 never says over which field its representations and functions live.

"Hermitian product" and `conj(g(h))` need a conjugation, and the section's only hint is the phrase "arbitrary complex class functions" in its last sentence; the Conventions reserve "Hermitian" for `ℂ`. The source takes representations over `ℚ̄_ℓ` and functions with values in `ℚ^ab` (Definitions 2.2 and 2.6, p. 10), and §4.7 and the consumer of these sections work over `ℚ̄_ℓ`. Say in the first sentence of §3.9 which is meant: representations over `ℂ`, or over an algebraically closed field of characteristic zero with functions valued in the subfield generated by roots of unity, where conjugation is inversion on roots of unity. The two readings give the same theorem after an embedding, so nothing stated is false either way.

## C02 — The three `Source:` lines locate the source by labels of its TeX file, which a reader of the arXiv PDF cannot find.

Labels such as `d:standard-inner-product` or `p:drinfeld-2` are printed nowhere in the paper. The statements are at: Definitions 2.1, 2.3, 2.5, 2.6, Remark 2.7 and Example 2.8, pp. 10–11 (for §3.9); Proposition A.7 and Proposition A.8, p. 51, their proof in §A.17 (Lemma A.10, Proposition A.11), pp. 52–53, and the averaging identity (A.11) in §A.14, pp. 49–50 (for §3.10); Proposition A.9, p. 51, and Proposition A.12 with its proof in §A.18, pp. 54–55 (for §4.7). Give these numbers, with or without the labels beside them.

## C03 — The README's own lists do not know the three new sections.

`## References` has no entry for Boyarchenko's paper although three sections cite it; `## Downstream consumers` has no entry for UnipotentCharacterSheavesOverFiniteFields, the roadmap these sections were written for (its §§0.2, 1.2, 2.2 cite §§3.9, 3.10, 4.7); and the `### Dependencies` of Layers 3 and 4 and the supplier tables name none of what §§3.9, 3.10, 4.7 need (after R01 and R02: WeilConjectures §1.7 and the Tau Ceti monomiality theorem). Add one line to each list.

## C04 — Untouched text: `README.md`, §2.1 line 216 and §2.3 line 246 name two Tau Ceti declarations that do not exist under those names.

`TauCeti.sum_sq_eq_card_of_algEquiv_pi_matrix` and `TauCeti.card_eq_card_conjClasses_of_algEquiv_pi_matrix` occur nowhere in the pinned Tau Ceti; `TauCeti/RepresentationTheory/CharacterTable/Wedderburn.lean` declares `sum_sq_eq_card_of_pi_matrix` and `card_eq_card_conjClasses_of_pi_matrix`. The new §§3.9, 3.10 cite §2.3, so a reader arrives there. For a separate pull request: use the names of the file.

## N01 — §§3.9–3.10 and §4.7 stand after the `### Examples` and `### Dependencies` that close Layers 3 and 4.

A reader of Layer 3 meets its Dependencies at line 569 and then two more units; a new unit belongs right after the layer's last unit (§3.8, §4.6), before `### Examples`.

## N02 — Three TeX subscripts in §4.7 (lines 789, 797, 810): `μ_{pʳ}` in prose.

Write `μ_(pʳ)` or put the ring in a code span, as `ℤ[μ_(pʳ), p⁻¹]`.

## N03 — Untouched text: `Suggested.lean`, two signatures of the Lean file use forms the project avoids.

`exists_ringOfIntegers_equiv_integralPowerBasis` (lines 204–207) has `letI` in its statement, and `simple_GL2PrincipalSeries_iff` (line 315) has `[Fintype F]` beside `[Field F]` where `[Finite F]` is the house form. Neither is changed by this pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.9 orthonormal basis of irreducible groupoid characters for the weighted Hermitian product | `A = BH`: inertia = conjugation groupoid, `Aut(h) = C_H(h)`; `H = C₃`; `H = S₃`; empty groupoid | class sum with weights `1/|C_H(h)|` equals `|H|⁻¹∑_h`; `C₃`: `3·(1/3) = 1`; `S₃`, `(2,0,−1)`: `4/6 + 2/6 = 1`; empty: dimension 0 | holds; agrees with Remark 2.7 and Example 2.8 of the source | field to be stated (C01) |
| §3.9 Checks | two copies of `BH`; mass of `BH` versus mass of its inertia | simples: `2·#Irr(H)`; `mass(BH) = 1/|H|`; `mass([H]) = ∑ 1/|C_H(h)| = 1` | all three true | mass is WeilConjectures §1.7's (R01) |
| §3.10 rescaling `φ^ord(F) = 1` and extension to `⟨F⟩ ⋉ Γ` | `F = id`; `Γ = C₃`, `F` = inversion | `φ^N` commutes with `ρ(Γ)`, scalar `c`, divide by an `N`-th root; `F = id`: `φ = 1` | holds (source Prop. A.7) | none |
| §3.10 invariance of `γ ↦ Tr(ρ(γ)φ)` under `γ ↦ aγF(a)⁻¹` | `Γ = S₃`, `F` = conjugation by a 3-cycle `c`, `ρ` standard, `φ = ρ(c)`; `a = t`, `γ = e` | README's action sends `e` to `c`: values `−1`, `−1`. The source's action sends `e` to `c²`: values `−1`, `2` | README's convention is right; the source's Prop. A.8 pairs the wrong action with this function | none; source issue recorded |
| §3.10 basis count | `S₃`, inner `F`; `C₃`, inversion; `(C₂)²`, `F` of order 3 | stable irreducibles against twisted classes: `3` and `3`; `1` and `1`; `1` and `1` (`a ↦ aF(a)⁻¹` is onto) | counts agree | none |
| §3.10 averaging identity `∑ Tr(ρ(γ)φ)/|C_Γ(γF)| = Tr(φ; V^Γ)` | general `V`; `Γ = C₂`, `V` regular, `F = id`, `φ = 1` | LHS `= |Γ|⁻¹∑_γ Tr(ρ(γ)φ) = Tr(Pφ)`, `P` commutes with `φ`; `C₂`: `(2+0)/2 = 1 = dim V^Γ` | holds for any `V` with an intertwiner (source (A.11)) | none |
| §3.10 Check on a cycle of inequivalent summands | `Γ = C₃`, `F` inversion, `V = χ ⊕ χ̄`, `φ` the swap | `ρ(γ)φ` is off-diagonal, trace `0` | true | none |
| §4.7 statement (values in `ℤ[μ_(pʳ), p⁻¹]`, finite image) | `Γ = 1` (`pʳ = 1`); `Γ` elementary abelian 2-group; `F = id` | `Γ = 1`: `A = ℤ[1/p]`, `φ = 1`; `pʳ = 2`: `E = ℚ`, `H = Γ`, eigenline all of `M`; `F = id`: values in `ℤ[μ_(pʳ)] ⊂ A` | holds (source Prop. A.9, A.12) | route inputs to be named (R02) |
| §4.7 norm-one scalars of `A` are roots of unity | `λ ∈ A`, `λ·conj(λ) = 1`; `E = ℚ` | one place over `p`, fixed by conjugation: `2v(λ) = 0`, so `λ` integral; all conjugates of modulus 1, so a root of unity; `E = ℚ`: `λ = ±1` | holds | none |
| §4.7 Check "an arbitrary root of unity can lie outside `ℚ(μ_(pʳ))`" | `Γ = (C₂)²`, `F` of order 3, `ρ` trivial, `φ = ζ₃` | `φ³ = 1` but `ζ₃ ∉ ℚ = ℚ(μ₂)` | true | none |
| §2.3 the count (sampled; untouched) | declaration names at the pin | named declaration absent; `card_eq_card_conjClasses_of_pi_matrix` present in `CharacterTable/Wedderburn.lean` | name out of date | C04 |

- Source locators checked against the text: 10 (Definitions 2.1–2.6, Remark 2.7, Example 2.8, Remark 1.11, Propositions A.7, A.8, A.9, A.11, A.12, identity (A.11)); `Boyarchenko1006` lines 393–421, 301–306, 2079–2105, 2127–2148, 2199–2244, 2247–2306.
- Sampled targets in changed text: §3.9 and §4.7 (both read against the source); the other sampled sections are untouched and unaffected, and were read only where §§3.9, 3.10, 4.7 cite them (§§0.2, 2.2, 2.3, 3.1, 4.2, 4.5).
- Library declarations opened at the pin: 5 (`FDRep.exists_nonempty_iso_indFDRep_ofLinearCharacter_of_isNilpotent` and `FDRep.exists_character_eq_indClassFun_of_isNilpotent` in `TauCeti/RepresentationTheory/Induction/Monomial.lean`; `IsPGroup.isNilpotent` in `Mathlib/GroupTheory/Nilpotent.lean`; `gaussSum_mul_gaussSum_eq_card` in `Mathlib/NumberTheory/GaussSum.lean`; `sum_sq_eq_card_of_pi_matrix`, `card_eq_card_conjClasses_of_pi_matrix` in `TauCeti/RepresentationTheory/CharacterTable/Wedderburn.lean`). Tau Ceti's `Induction/ShintaniDescent.lean` and `Induction/TwistedRoot.lean` were opened: they treat descent of class functions, not the twisted-character basis, so §3.10 duplicates nothing at the pin.
- Cross-roadmap citations resolved: 1 in changed text (InductionRestriction §0.1, on `main`); WeilConjectures §1.7 and its scope paragraph read on `main`; the consumer's citations of §§3.9, 3.10, 4.7 read at this head.
- Record: the README at the merge base has 12 layers; the head keeps all, removes no item, adds three sections; `Suggested.lean` is unchanged, so no declaration was removed or restated and the one-tactic probe and the binder comparison were not repeated.
- Dependency check: `depcheck: 40 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: only the pull request's own folders.
- Elaboration of `Suggested.lean`: exit 0, 19 warnings, all `declaration uses sorry`.
- Downstream use: integral twisted characters of a homogeneous space (UnipotentCharacterSheavesOverFiniteFields §2.2), 4 clauses: Frobenius-stable irreducible of the component group → §2.2 here; extension with finite image → §3.10; values in `ℤ[μ_(pʳ), p⁻¹]` → §4.7; basis of twisted class functions → §3.10. Downstream use: mass orthonormality on the rational points of `[G₀]` (its §0.2), 3 clauses: mass → WeilConjectures §1.7 (R01); inertia characters → §3.9; coefficient field → not fixed (C01).

Overlap check: read GlaubermanZStar, OddOrderTheorem, ModularCharactersAndBlocks, InductionRestriction (on `main`; its open revisions change nothing these sections cite), WeilConjectures; finite groupoid mass is shared with WeilConjectures, owner WeilConjectures §1.7 (R01); nothing else shared. The other open pull request that changes this roadmap (Arithmetic Nichols rigidity) merges cleanly with this one.

Source independence: changed passages only; 6 passages compared with 1 source (Boyarchenko, arXiv:1006.2476v3), none shared; it is the only source of the changed passages (3 of 3 source lines); the arrangement was not compared, since the change adds no layer.

Research link: The roadmap is ordinary character theory after Isaacs (1976) and Serre (1977) with the Dixon (1967)–Schneider (1990) table computation and Steinberg (2014) on Burnside–Brauer (README references); the added sections are the finite-group inputs of Boyarchenko's comparison of character sheaves and characters of unipotent groups over finite fields (arXiv:1006.2476, Appendix A, read).

## Not verifiable

- The correspondence between the TeX labels on the three `Source:` lines and the printed statements: only the PDF was read, so each label was matched to a statement by its content, not by the TeX file.

## Source issues

- **Misprint** in Boyarchenko1006 at Proposition A.8 and the paragraph after it, p. 51: the source says the functions `γ ↦ tr ρ̃(γ·F)` are invariant under `x ↦ F(γ)xγ⁻¹`; it should be `x ↦ γxF(γ)⁻¹`, or the functions `tr(ρ̃(F)⁻¹ρ(γ))` that §A.17 treats; affects nothing.

## For the human reviewers

- The three added sections rest on one source, cited as arXiv:1006.2476v3 by labels of its TeX file; its §§A.17–A.18 say they follow unpublished notes of V. Drinfeld (p. 51). No journal reference is given in the README.
