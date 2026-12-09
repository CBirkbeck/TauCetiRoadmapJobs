# Review of PotentialAutomorphyInfrastructurePartII (pull request #4867 at ad68709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `a0d9a08`. Checked: the two new units §5.10 (each identity and Check recomputed) and §8.18 (clause by clause against Thorne 2024, Theorem 7.5 and Allen–Newton–Thorne, Theorem 6.1); the citations that now point to LocalGaloisDeformationRings §§1.25, 4.16 and F.0.3 and to GlobalGaloisDeformations §8.8; and the consumers that use the new units. No finding: every changed statement is true, and every newly cited supplier section exists at this head and states what is used. Accepted with three small corrections (a route sentence of §8.18 that understates what the replaced hypothesis supplies, a hypothesis of §8.18 implied by another, and two slips in the pull request's text) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The route of §8.18 says the replaced clause only chooses an auxiliary place, but §§7.17 and 8.16 also use that place's scalar Frobenius in the Taylor–Wiles bound, and hypothesis (9) is there to replace it

A reader of the route (line 1664) would conclude that a place above `w` can take over everything the clause `F(ζ_l) ⊄ F̄^{ker ad(ρ̄^{ss})}` gave. Hypothesis (9) would then look superfluous, although the statement keeps it and §8.16 explains why.

In Allen–Newton–Thorne, the clause produces a place `ṽ₁` with scalar residual Frobenius and `q ≢ 1 mod l` (ANT20, proof of Theorem 6.1, p. 18). The places of `S_a` are then required to have scalar residual Frobenius and not to split in `L(ζ_l)` (ANT20 §4.2, assumptions 1 and 3, pp. 14–15). This roadmap's §7.17 records that this element `η` (with `ε̄_l(η) ≠ 1` and `ρ̄(η)` scalar) gives the second form of the Taylor–Wiles cotangent control. Its first form needs the no-`l`-power-quotient hypothesis instead (Tho15, proof of Lemma 5.6, p. 62). §8.16 states that (9) replaces the scalar element. By the first Check of §8.18, the place `w` need not have scalar Frobenius.

The smallest repair is one clause. For example: "…the route of ModularityAndLanglandsExtensions §4.2, in which the replaced clause chooses an auxiliary place with scalar residual Frobenius; here a place above `w` gives the level, and (9) gives the first form of §7.17 in place of that Frobenius (§8.16)."

## C02 — In §8.18 the last clause of (7), that `ρ̄^{ss}(G_F)` has no quotient of order `l`, follows from (9)

Put `H = ρ̄^{ss}(G_F)` and `N = ρ̄^{ss}(G_{F(ζ_l)})`. Then `N` is normal in `H`, and `[H : N]` divides `[F(ζ_l) : F]`, which divides `l − 1`. A surjection `H → ℤ/l` therefore stays surjective on `N`, which contradicts (9). Keeping the clause makes the comparison with ModularityAndLanglandsExtensions §4.2 clean, so the lightest repair is to add "(implied by (9))" after it (line 1662). Dropping it is the alternative.

## C03 — The pull request's text describes this roadmap's §8.17 as a source's numbering, and its title and description disagree on the number of gaps closed

The description says that this README "lists a source's §8.17 in a table". The row (Scope and ownership, line 2058) is this roadmap's own former §8.17, the Allen–Newton–Thorne lifting theorem with weak primitivity, now ModularityAndLanglandsExtensions §4.2. A wording that fits is: "PotentialAutomorphyInfrastructurePartII keeps its former §8.17 in its table of earlier identifiers." Separately, the title says "Close 24 declared supplier gaps", but the description says the pull request "closes 25 of these declarations" (24 through new units, 1 through existing sections). One of the two should change.

## N01 — The Dependencies paragraph of Layer 8 (line 1681) does not list §§0.3 and 7.1, which the Needs line of §8.18 names; "§§0.1, 0.3, … 7.1–7.19" would cover them.

## N02 — The References entry for Tho24 (line 2269) names only §8.16 as citing it; §8.18 now rests on it too ("§§8.16 and 8.18").

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §5.10(1): `r̄` is a homomorphism | `γ, γ′ ∉ G_F`; characteristic 2 versus 0 | `r̄(γ)r̄(γ′) = (µ̄(γ′)ψ(γ)J⁻¹ ᵗψ(γ′)⁻¹ ᵗJ, µ̄(γγ′))`; with `ᵗJ = J`, `= ψ(γγ′)`; in characteristic 0, `−ψ(γγ′)` | holds; characteristic 2 is needed, as stated |
| §5.10(1): `ν ∘ r̄ = µ̄` | `ν(j) = −1` (ArithmeticGaloisRepresentations §7.4) | `ν((A, a)j) = −a = a` in characteristic 2 | holds |
| §5.10(2): `µ̄(c_v) = 1`, `ψ(c_v)J⁻¹` symmetric | `c_v` | `µ̄(c_v)² = 1` gives `µ̄(c_v) = 1`; `ᵗ(ψJ⁻¹) = J⁻¹ ᵗψ = ψ⁻¹J⁻¹ = ψJ⁻¹` | holds |
| §5.10(2): diagonal test | `A = (1 1; 1 0)`, `A = J` | `ᵗxAx = x₁²` versus `0`; diagonals `(1, 0)` versus `(0, 0)` | both directions hold |
| §5.10(3): antidiagonal `J` | `n = 4` | `J² = 1`; `(gJ)_{ii} = g_{i,5−i}`; `J_{ii} = 0` since `2i ≠ 5` | holds |
| §5.10, first Check | `ψ(c_v) = (1 1; 0 1)` and `1` | square `1` in characteristic 2; `ψJ = (1 1; 1 0)`, diagonal `(1, 0)`; `J` has diagonal `0` | true |
| §5.10, second Check | `1+E₁₄`, `1+E₁₄+E₂₃`, `1+E₁₃+E₂₄` | `ᵗgJg = J + 2(…) = J`; antidiagonals `(1,0,0,0)`, `(1,1,0,0)`, `0`; ranks of `g − 1`: 1, 2, 2 | true |
| Sign of lifts (§5.2) against LocalGaloisDeformationRings §1.25 | `p = 2`, `S̄ = 1_n` | multiplier `−1` gives symmetric `S`; `+1` gives `S = −ᵗS`, so `2s_ii = 0` | consistent |
| §8.18 against Tho24 Thm 7.5 and ANT20 Thm 6.1 | clause by clause | (1)–(6) are Tho24 (1)–(6); (7)+(8) are Tho24 (7); "semisimple", `n ≥ 2` as in ANT20; (9) added and disclaimed | supported, weaker than source |
| §8.18: (9) implies the last clause of (7) | `H = ρ̄(G_F)`, `N = ρ̄(G_{F(ζ_l)})` | `[H : N]` divides `l − 1`, so a surjection `H → ℤ/l` stays onto on `N` | redundant clause (C02) |
| §8.18, first Check | `l = 5`, `q_w = 2`, `a = 4`; and `a = 3` | eigenvalues `2, 3, 3, 2`, none equal to 1; for `a = 3`, `q_w a = 6 ≡ 1` | true; the excluded case fails as it should |
| §8.18, second Check | `l = 5`, `q_w = 11` versus `2` | `ε̄(Frob_w) = 1` gives `H⁰ = k`; `2` gives `H⁰ = 0` | true |
| §1.4 needs LocalGaloisDeformationRings §4.16 | `K = ℚ_l(ζ_l)` | one ordinary component through `ε ⊕ 1`; its dual `1 ⊕ ε⁻¹` has weights `{0, 1}` with `HT(ε) = −1` | supports the route |
| §§4.4, 5.3 need LocalGaloisDeformationRings §1.25 | `n = 1, 2`; `p = 2` | `R_v = O⟦x_ij, i ≤ j⟧` of relative dimension 1 and 3, which is `n(n+1)/2` (Tho17 Lemma 2.17(i)) | matches |
| §8.12 needs GlobalGaloisDeformations §8.8 | rank-one block, Steinberg at `v₀` | Steinberg for `GL₁` is unramified; §8.8(2)–(3): finite over `Λ₁`, `dim ≤ [F⁺ : ℚ]` | matches |
| `gap:completed-product-components` sentence | LocalGaloisDeformationRings F.0.3 | hypotheses: `O`-flat, equidimensional, geometrically integral minimal-prime quotients, unique generalisation | accurate |
| Seeded §5.10: locators of §5.2 it rests on | Tho17 | Lemma 2.16 p. 11 (Tho17 line 462); Definition 3.3, Lemmas 3.4–3.5 p. 16 (lines 708–733) | correct |

- Source locators checked against the text: Tho24 Theorem 7.5, p. 44, and proof, p. 45 (Tho24 lines 1965–1998); ANT20 Theorem 6.1 (lines 804–829), its use of the clause (line 848) and §4.2 assumptions (lines 664–671); Tho17 Lemmas 2.16–2.17, Definition 3.3 and Lemmas 3.4–3.5; Tho15 Lemma 5.6 (line 3024).
- Cross-roadmap citations resolved at this head: LocalGaloisDeformationRings §§1.25, 4.10–4.16 and F.0.3; GlobalGaloisDeformations §8.8; ModularityAndLanglandsExtensions §4.2; ArithmeticGaloisRepresentations §7.4 (`ν(j) = −1`); ModularityAndLanglandsExtensionsPartII §§11.6 and 13.8 and its contract for §8.18; AbelianSurfacesModularity §2.3 and its `gap:strong-odd-symplectic-criterion` contract. All exist and match.
- Record: all 11 layers kept, no item removed, retitled or renumbered. §5.10 and §8.18 are added under unused ids, with §8.17 kept in the table of earlier identifiers. Declared gap slugs go from 15 to 12; the three closed ones cite LocalGaloisDeformationRings §§4.16 and 1.25 and GlobalGaloisDeformations §8.8.
- Library: no Lean change, and `Suggested.lean` declares nothing, so no library declarations were opened. No headline is added by the change (§§5.10 and 8.18 are not headlines).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 37 roadmaps, 188 edges, 0 problem(s)`.
- Seeded sample: only §5.10 falls in the changed text (row above). The other fourteen seeded targets are untouched and unaffected, so they were not re-checked.
- Open pull requests changing this roadmap: #4629 conflicts in the Layer 1 Dependencies paragraph, and the description states that #4629 goes first; #4856 has no conflict in this folder. No id this README cites is dropped.

Overlap check: read ModularityAndLanglandsExtensionsPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure, LocalGaloisDeformationRings and GL2ModularityLifting (scope, plus a search for the changed objects), and AbelianSurfacesModularity and ModularityAndLanglandsExtensions. Shared objects and their owners: Thorne's 2024 lifting variant is owned here (§8.18), and ModularityAndLanglandsExtensionsPartII §§11.6 and 13.8 cite it. The symplectic oddness test is owned here (§5.10), and AbelianSurfacesModularity §2.3 specialises it to `Sp₄` and cites it. The `𝒢_n` archimedean ring and the trivial-residual Barsotti–Tate components are owned by LocalGaloisDeformationRings §§1.25 and 4.16. Rank-one polarized finiteness is owned by GlobalGaloisDeformations §8.8.

Source independence: changed passages only; 6 passages compared with 3 sources (Tho24 Theorem 7.5 and its proof, Tho17 §§2.3 and 3, ANT20 Theorem 6.1), no wording shared beyond standard terms. Largest share of the README's locators: Tho15, about 65 of 447. Contents not compared, because no layer is added, removed or reordered.

Research link: the change serves Newton–Thorne's symmetric power functoriality (NT21, NT26) through Thorne's 2024 lifting variant (Tho24, Theorem 7.5; §8.18), and Thorne's 2017 `2`-adic lifting theorem through the symplectic oddness test (§5.10). This rests on the README Summary, §§8.16 and 8.18, and Tho24 §7.

## Not verifiable

- Kisin, Corollary (2.5.16), and Gee, Proposition 2.3, cited in the route of §1.4: that route is untouched (only its Needs line changed), and neither text is in this roadmap's source cache; not opened.

## Source issues

- **Misprint** in Tho24 at Theorem 7.5, p. 44: the source says `ρ` is only continuous, with `n ≥ 1` and `F` CM, while its proof (p. 45) calls the statement ANT20 Theorem 6.1 with one clause replaced; it should be continuous semisimple, `n ≥ 2`, `F` imaginary CM, as in ANT20 Theorem 6.1; affects nothing.

## For the human reviewers

- none
