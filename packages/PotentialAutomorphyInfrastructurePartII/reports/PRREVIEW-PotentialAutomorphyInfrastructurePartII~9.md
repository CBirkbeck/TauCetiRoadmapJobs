# Review of PotentialAutomorphyInfrastructurePartII (pull request #4867 at 0274a6a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `a0d9a08`. The folder is the same as at the previously reviewed head, which had no finding; the two new units §5.10 and §8.18 were recomputed and re-read against Thorne 2017, Thorne 2024 (Theorem 7.5) and Allen–Newton–Thorne (Theorem 6.1), and every supplier section the change cites (LocalGaloisDeformationRings §§1.25, 4.16, F.0.3; GlobalGaloisDeformations §8.8; ModularityAndLanglandsExtensions §4.2) was resolved again at this head, where other folders of the pull request have moved. No finding: accepted, with three small corrections (two sentences of §8.18 and the pull request's text, none of them repaired since the last review) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The route of §8.18 says the replaced clause "serves only to choose an auxiliary place", but §§7.17 and 8.16 also use that place's scalar Frobenius in the Taylor–Wiles bound, which is why hypothesis (9) is there

Not repaired since the previous review. A reader of the route (line 1664) concludes that a place above `w` takes over everything the clause `F(ζ_l) ⊄ F̄^{ker ad(ρ̄^{ss})}` gave, so hypothesis (9) looks superfluous, although the statement keeps it and §8.16 explains why.

In Allen–Newton–Thorne the clause produces a place `ṽ₁` with scalar residual Frobenius and `q ≢ 1 mod l` (ANT20, proof of Theorem 6.1, p. 18), and §8.16 of this README says that the cyclotomic hypothesis "replaces the scalar Frobenius element that the old clause provides for the Taylor–Wiles argument (§7.17, second form)". By the first Check of §8.18 the place `w` need not have scalar Frobenius.

One clause repairs it, for example: "…the route of ModularityAndLanglandsExtensions §4.2, in which the replaced clause chooses an auxiliary place with scalar residual Frobenius; here a place above `w` gives the level, and (9) gives the first form of §7.17 in place of that Frobenius (§8.16)."

## C02 — In §8.18 the last clause of (7), that `ρ̄^{ss}(G_F)` has no quotient of order `l`, follows from (9)

Not repaired since the previous review. Put `H = ρ̄^{ss}(G_F)` and `N = ρ̄^{ss}(G_{F(ζ_l)})`: `N` is normal in `H` and `[H : N]` divides `[F(ζ_l) : F]`, which divides `l − 1`, so a surjection `H → ℤ/l` stays surjective on `N`, contradicting (9). ModularityAndLanglandsExtensionsPartII §13.8 already says so ("and with it the order-`p` clause of its (7)"). Keeping the clause keeps the comparison with ModularityAndLanglandsExtensions §4.2 clean, so the lightest repair is "(implied by (9))" after it (line 1662).

## C03 — The pull request's text calls this roadmap's own former §8.17 "a source's §8.17", and its counts of closed and remaining contracts describe an earlier head

The description says that this README "lists a source's §8.17 in a table". The row (Scope and ownership, line 2058) is this roadmap's own former §8.17, the Allen–Newton–Thorne lifting theorem with weak primitivity, now ModularityAndLanglandsExtensions §4.2. A wording that fits: "PotentialAutomorphyInfrastructurePartII keeps its former §8.17 in its table of earlier identifiers."

The title and description now agree on 24 closed declarations, but the head has moved: the description lists `gap:quadratic-analytic-factorization` (RankZeroOneBSDPartII) and `gap:hecke-finite-support` (SelmerIwasawaCohomologyPartII) under "Gaps that stay declared", and neither token occurs in its README at this head (4 and 1 occurrences at the merge base). So "10 contracts stay declared" is 8, the two bullets go, and the 24 of the title and the first paragraphs becomes 26. For this folder the text is right: three contracts closed, `gap:completed-product-components` kept with what §F.0.3 leaves open.

## N01 — The Dependencies paragraph of Layer 8 (line 1681) does not list §§0.3 and 7.1, which the Needs line of §8.18 names; "§§0.1, 0.3, … 7.1–7.19" would cover them.

## N02 — The References entry for Tho24 (line 2269) names only §8.16 as citing it; §8.18 now rests on it too ("§§8.16 and 8.18").

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §5.10(1): `r̄` multiplicative | `g ∈ G_F`, `γ, γ′ ∉ G_F` | `r̄(γ)r̄(g) = (ψ(γ)J⁻¹·Jψ(g)J⁻¹, µ̄)j = r̄(γg)`; `r̄(γ)r̄(γ′) = (ψ(γγ′)J⁻¹ᵗJ, µ̄(γγ′))`, equal to `ψ(γγ′)` iff `ᵗJ = J` | holds in characteristic 2; fails for `ᵗJ = −J ≠ J` |
| §5.10(1): `ν ∘ r̄ = µ̄` | `ν(j) = −1` | `ν((A, a)j) = −a = a` in characteristic 2 | holds |
| §5.10(2): `ψ(c_v)J⁻¹` symmetric | `ψ(c_v)² = 1`, `ᵗψ = Jψ⁻¹J⁻¹` | `ᵗ(ψJ⁻¹) = J⁻¹·Jψ⁻¹J⁻¹ = ψ⁻¹J⁻¹ = ψJ⁻¹` | holds |
| §5.10(2): alternating iff zero diagonal | `A = (1 1; 1 0)`, `A = (0 1; 1 0)` | `ᵗxAx = x₁²` (not alternating) versus `2x₁x₂ = 0` | both directions hold |
| §5.10(3) | `n = 4`, `n = 3` | `(gJ)_{ii} = g_{i,5−i}`; `J_{ii} = 0` iff `2i ≠ n + 1`, so `n` even is needed | holds for `n` even, as stated |
| §5.10 Check, `n = 2` | `ψ(c_v) = (1 1; 0 1)`, `1` | `ᵗgJg = det(g)J`; `ψJ = (1 1; 1 0)`, diagonal `(1, 0)`; `J` diagonal `(0, 0)` | true |
| §5.10 Check, `n = 4` | `N = E₁₄`, `E₁₄+E₂₃`, `E₁₃+E₂₄` | `ᵗNJ + JN = 2E₄₄`, `2(E₃₃+E₄₄)`, `2(E₃₄+E₄₃)`, all `0`; `ᵗNJN = 0`; antidiagonals `(1,0,0,0)`, `(1,1,0,0)`, `0`; ranks 1, 2, 2 | true |
| §5.10 Check, `ψ(c_v) = 1` | `A = J⁻¹` | `ᵗxJ⁻¹x = ᵗyJy = 0` with `y = J⁻¹x` | true |
| §8.18 against Tho24 Thm 7.5 and ANT20 Thm 6.1 | clause by clause | (1)–(6) as Tho24 (1)–(6), `ψε^{n−i}` an unramified twist of `ε^{1−i}`; (7)+(8) are Tho24 (7); semisimple, `n ≥ 2`, imaginary CM as ANT20; (9) extra | supported; weaker than the source |
| §8.18: (9) implies last clause of (7) | `H ⊇ N`, `[H:N]` divides `l − 1` | image of `N` in `ℤ/l` has index dividing `gcd(l, l − 1) = 1` | redundant (C02) |
| §8.18, first Check | `l = 5`, `q_w = 2`, `a = 4`; then `a = 3` | eigenvalues `q, qa, qa⁻¹, q` = `2, 3, 3, 2`; for `a = 3 = q⁻¹`, `qa = 1` | true; excluded case fails as it should |
| §8.18, second Check | `q_w = 11`, `2` mod 5 | `H⁰(k(1)) = k` versus `0`; `H⁰(k) = k` always | true |
| §1.4 (seeded) and its new Needs entry | GK14 Lemma 4.4.1; LocalGaloisDeformationRings §4.16 | GK14 pp. 19–20: trivial residual, `ζ_p ∈ L`, lifts `1 ⊕ ε⁻¹` and Lubin–Tate; §4.16: one ordinary component, at most one nonordinary, dual point `1 ⊕ ε⁻¹` | locator and supplier match |
| §§4.4, 5.3 Needs LocalGaloisDeformationRings §1.25 | `n = 1, 2`, `p = 2` | `R_v = O⟦x_ij, i ≤ j⟧`, relative dimension `1`, `3` = `n(n+1)/2`; multiplier `+1` would give `2s_ii = 0` | matches |
| §8.12 Needs GlobalGaloisDeformations §8.8 | rank-one block, `Σ = {v₀}` | §8.8(2): unramified at `Σ` gives the same ring, finite over `Λ₁`; (3): `dim R/λ ≤ Σ_{v∣p}[F_ṽ:ℚ_p] = [F⁺:ℚ]` | matches |
| Contract `gap:completed-product-components` | LocalGaloisDeformationRings §F.0.3 | hypotheses there: `O`-flat, equidimensional, geometrically integral minimal-prime quotients, unique generalisation; conclusion as the contract asks | sentence accurate; remainder precise |

- Source locators checked against the text: 6 (Tho24 Theorem 7.5, p. 44, and proof, p. 45, lines 1965–1998; ANT20 Theorem 6.1, lines 804–829, and the scalar place, line 848; GK14 Lemma 4.4.1, pp. 19–20, lines 906–916; the Tho17 locators of §5.2 as recorded by the previous review, not re-opened).
- Cross-roadmap citations resolved at this head: LocalGaloisDeformationRings §§1.25, 4.16, F.0.3; GlobalGaloisDeformations §8.8; ModularityAndLanglandsExtensions §4.2; PotentialAutomorphyInfrastructure §3.44; and the consumers ModularityAndLanglandsExtensionsPartII §§11.6, 13.8 and AbelianSurfacesModularity §2.3 with its contract. All exist and say what is used.
- Earlier review: no findings to repair; its three small corrections and two format notes stand unrepaired (the folder is unchanged since that head), and the title/description mismatch it noted is repaired.
- Record: 11 layers kept, no item removed, retitled or renumbered; §§5.10 and 8.18 added under unused ids; declared gap slugs 15 → 12.
- Library: no Lean change; `Suggested.lean` declares nothing, so no declaration was opened, no signature compared and no one-tactic probe applies. No headline is added.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 36 roadmaps, 175 edges, 0 problem(s)`. Changes outside the listed folders: none.
- Seeded sample: §1.4 falls in the changed text (row above); the other fourteen targets are untouched and unaffected and were not re-checked.
- Open pull requests changing this roadmap: #4629 conflicts in this README (Layer 1 Dependencies), and the description states that #4629 goes first; #4856 does not conflict in this folder. No cited id is dropped.

Overlap check: read ModularityAndLanglandsExtensionsPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure, LocalGaloisDeformationRings and GL2ModularityLifting (searched for the changed objects), with AbelianSurfacesModularity, GlobalGaloisDeformations and ModularityAndLanglandsExtensions. Owners: Thorne's 2024 lifting variant here (§8.18), cited by ModularityAndLanglandsExtensionsPartII §§11.6, 13.8; the symplectic oddness test here (§5.10), cited by AbelianSurfacesModularity §2.3; the `𝒢_n` archimedean ring and trivial-residual Barsotti–Tate components in LocalGaloisDeformationRings §§1.25, 4.16; rank-one polarized finiteness in GlobalGaloisDeformations §8.8.

Source independence: changed passages only; 6 passages compared with 4 sources (Tho24 Theorem 7.5 and proof, ANT20 Theorem 6.1, Tho17 §§2–3, GK14 Lemma 4.4.1), none shared beyond the numbered hypotheses the mathematics forces; largest share Tho15, about 65 of 447 locators; contents not compared, since no layer is added, removed or reordered.

Research link: the change serves Newton–Thorne's symmetric power functoriality (NT21, NT26) through Thorne's 2024 lifting variant (Tho24, Theorem 7.5; §8.18), and Thorne's 2017 `2`-adic lifting theorem through the symplectic oddness test (§5.10); from the README Summary, §§8.16 and 8.18, and Tho24 §7.

## Not verifiable

- Kisin, Corollary (2.5.16), and Gee, Proposition 2.3, in the untouched route of §1.4: neither text is among this roadmap's cached sources; GK14 (proof of Lemma 4.4.1, p. 20) cites both for the same step.

## Source issues

- **Misprint** in Tho24 at Theorem 7.5, p. 44: the source says `ρ` is only continuous, with `n ≥ 1` and `F` CM, while its proof calls the statement ANT20 Theorem 6.1 with one clause replaced; it should be continuous semisimple, `n ≥ 2`, `F` imaginary CM; affects nothing.

## For the human reviewers

- none
