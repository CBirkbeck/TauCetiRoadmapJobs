# Review of PotentialAutomorphyInfrastructurePartII (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of 62 changed lines since `0bcebc6`: accepted, with no finding. The previous review's one small correction is repaired (the *Needs:* line of 0.10 and the Layer 0 dependencies now name AutomorphicFormsOnReductiveGroups §2.26 alone); the other changed lines are `main`'s text, brought in by merging `main`, and this folder differs from `main` only in the three lines that cite §2.26. I recomputed the new §5.10 and §8.18, the rank-one step of §8.12 and the supplier sections they cite, and found them sound. One format note on untouched text, not blocking; nothing is left for a human to decide.

## N01 — Untouched text: nine library citations in the Mathlib and Tau Ceti supplier contracts carry a file line number

In Exact supplier contracts, From Mathlib and From Tau Ceti, nine citations give a line number after the file (for example `Mathlib/FieldTheory/AbsoluteGaloisGroup.lean:42`); the number drifts with the next library commit, and the declaration's name and file suffice.

## Previous findings

The previous review (of `0bcebc6`) had no finding (no R01). Its other remarks:

- C01 — repaired: line 232 now reads "AutomorphicFormsOnReductiveGroups §2.26 (conjugate self-duality of unitary modules of `GL_n` with half-integral parameter)", and the Layer 0 dependencies (line 267) "AutomorphicFormsOnReductiveGroups §2.26". The repair introduces no new problem: §2.26 exists at this head with its own *Needs:* line.
- N01 — not repaired: nine line-numbered library citations remain; written again above as N01.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| *Needs:* of 0.10 (line 232) and Layer 0 dependencies (line 267) against AutomorphicFormsOnReductiveGroups §2.26 | `GL_1(ℂ)`, `π = (z/|z|)^m`; `GL_1(ℝ)`, `|x|^{1/2}` | `π^c = π^{−1} = π^∨`, parameter `(m/2, −m/2)`; non-unitary `|x|^{1/2}`: dual `|x|^{−1/2}`, excluded by unitarity | holds; §2.26 heading, statement and four Checks unchanged since `0bcebc6` |
| §5.10(1), `r̄(γ)r̄(γ′)` for `γ, γ′ ∉ G_F` | product in `𝒢_n` with `j(g, a)j^{−1} = (aᵗg^{−1}, a)` | `(µ̄(γ′)ψ(γ)J^{−1}·ᵗψ(γ′)^{−1}ᵗJ, µ̄µ̄′)`; `µ̄′ᵗψ′^{−1} = Jψ′J^{−1}`, `ᵗJ = J`: gives `(ψ(γ)ψ(γ′), µ̄(γγ′))` | homomorphism |
| §5.10(2), symmetry of `ψ(c_v)J^{−1}` | `ψ(c_v)² = 1`, `µ̄(c_v) = 1` | `ᵗψ = Jψ^{−1}J^{−1} = JψJ^{−1}`, so `J^{−1}ᵗψ = ψJ^{−1}` | symmetric |
| §5.10 Check, `n = 2`, `J = (0 1; 1 0)` | `ψ(c_v) = (1 1; 0 1)`; `ψ(c_v) = 1` | `ψJ = (1 1; 1 0)`, diagonal `(1, 0)`: odd; `J` diagonal `(0, 0)`: not odd; agrees with §5.2 Checks (`A = (1 1; 1 0)`, `A = Ψ₂`) | true |
| §5.10 Check, `n = 4`, antidiagonal `J` | `1 + E₁₄`, `1 + E₁₄ + E₂₃`, `1 + E₁₃ + E₂₄` | `ᵗNJ + JN`: `2E₄₄ = 0`; `2(E₄₄ + E₃₃) = 0`; `2(E₃₄ + E₄₃) = 0`; `ᵗNJN = 0`, `N² = 0` each; antidiagonals `(1,0,0,0)`, `(1,1,0,0)`, `(0,0,0,0)`; third has rank `2` | true |
| §8.12 route, block of rank one, against GlobalGaloisDeformations §8.8 | `F⁺ = ℚ`, `F` imaginary quadratic, `p` split | `Y = 1 + pℤ_p`, rank `1 = [F⁺ : ℚ]`; `X` the anticyclotomic quotient, rank `1`; §8.8(2)–(3): finite over `Λ₁`, `dim R/λ ≤ [F⁺ : ℚ] = n_i[F⁺ : ℚ]`; unramified at `v₀` gives the same ring | holds; `p > 2n` gives `p` odd |
| §8.12 statement against NT21, Proposition 5.6 (seeded sample) | hypotheses (1)–(5), bound | source: `p > 2n`; order `> 2n`; `[F_ṽ : ℚ_p] > n(n−1)/2 + 1`; `[F(ζ_p) : F] = p − 1`; unramified subquotients and factoring through `R(ṽ, Θ_ṽ, n)`; `dim A ≤ n[F⁺ : ℚ] + n − d_R` | agree (NT21 lines 3494–3506; printed pp. 70–72) |
| §8.18 against Tho24, Theorem 7.5 | hypotheses (1)–(9) | source (1)–(7) match README (1)–(8); README adds (9) and says the form without it is not claimed; `⊕ψε^{n−i}` is `ψε^{n−1}` times `⊕ε^{1−i}`, an unramified twist at `v₀ ∤ l` | README weaker than source, as stated (Tho24 lines 1965–1997, printed pp. 44–45) |
| §8.18(7), "implied by (9)" | quotient of order `l` of `ρ̄(G_F)` | `ρ̄(G_{F(ζ_l)})` has index dividing `[F(ζ_l) : F]`, prime to `l`, so it surjects onto any quotient of order `l` | implied |
| §8.18 Check, `n = 2`, Frobenius `diag(1, a)` | eigenvalues on `ad(1)` | `q, q, qa, qa^{−1}`; none is `1` iff `q ≢ 1` and `a ∉ {q, q^{−1}}` | true; `a ≠ 1` makes Frobenius non-scalar |
| Contract for LocalGaloisDeformationRings §1.25 | `n = 1, 2` | `R_v = O⟦x_{ij}, i ≤ j⟧`: relative dimension `1`, `3`; `n(n+1)/2 = 1, 3`; supplier allows every `p` | agree |
| Contract for LocalGaloisDeformationRings §4.16 against 1.4 route | split ordinary point | supplier: `ε ⊕ 1` on the single ordinary component; contract: dual lifts, `1 ⊕ ε_l^{−1}`, as the route of 1.4 uses | agree |

Rows for untouched statements stand as in the previous review, of `0bcebc6`.

- Change since `0bcebc6`: 62 lines. Two (lines 232, 267) are the repair of C01; the rest equal `main`'s text (a two-dot comparison of this folder with `main` shows 3 changed lines: 232, 267 and the §2.26 contract).
- Source locators checked against the text: 2 (NT21 Proposition 5.6 with Theorem 5.2 and the set-up, NT21 lines 3292–3549; Tho24 Theorem 7.5 and proof, Tho24 lines 1965–1997). Of the 15 seeded targets only 8.12 lies in changed text.
- Cross-roadmap citations resolved at this head: AutomorphicFormsOnReductiveGroups §2.26; GlobalGaloisDeformations §8.8; LocalGaloisDeformationRings §§1.25, 4.16, F.0.3; ModularityAndLanglandsExtensions §4.2; ModularityAndLanglandsExtensionsPartII §§11.6, 13.8 (both cite §8.18).
- Declared gaps: eleven `gap:` slugs remain in the README, each with a named supplier; the six the change turns into citations point at sections that exist. The board's design plan still lists the closed slugs.
- Library declarations opened: none; the change touches no Lean statement. `Suggested.lean` is unchanged and declares nothing, so the one-tactic probe and the `#check @name` comparison have nothing to run on.
- Automatic checks: all pass for this folder. Dependency check: `depcheck: 34 roadmaps, 175 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. `lake env lean` on `Suggested.lean` exits 0 with no message.
- Files changed by the pull request: 37 README files and 2 Lean files, all in roadmap folders of its own.
- Pull request text: the description lists §2.26 among the new units of AutomorphicFormsOnReductiveGroups and counts this roadmap's gap among those that become citations; no sentence contradicts this folder at the head, and it removes or renumbers nothing here. Another open pull request (#4629) conflicts with this one in eight other folders, not in this README.

Overlap check: read ModularityAndLanglandsExtensionsPartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure; conjugate self-duality of half-integral unitary modules of `GL_n` is owned by AutomorphicFormsOnReductiveGroups §2.26 and cited here; the lifting form of §8.18 is owned here and cited by ModularityAndLanglandsExtensionsPartII §§11.6, 13.8; nothing else shared.

Source independence: changed passages only; 4 passages (the *Needs:* line of 0.10, the statement of §8.18, the route of §8.12, the contract for §2.26) compared with 3 sources (BLGGT14, Tho24, NT21), none shared beyond lists of hypotheses the mathematics forces; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 0.10 is Lemma 2.2.4 of Barnet-Lamb–Gee–Geraghty–Taylor (2014); the roadmap's headlines are the lifting theorems of Thorne (2012, 2015, 2017), Allen–Newton–Thorne (2020), Newton–Thorne (2021, 2023) and the `R = T` theorem of Liu–Tian–Xiao–Zhang–Zhu (2021), used for symmetric power functoriality. Rests on the README's Summary and References.

## Not verifiable

- The fourteen seeded-sample locators other than 8.12 were not reopened: none lies in changed or affected text.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder lists 38 other files; all are in roadmap folders this pull request itself revises, each reviewed separately.

## Source issues

- **Gap** in NT21 at Proposition 5.6, proof, printed p. 71: the source says Theorem 5.2 bounds the dimension of both block deformation rings, although that theorem fixes rank at least two; it should treat a block of rank one separately, by finiteness of the rank-one polarized ring over its Iwasawa algebra; affects the proof.

## For the human reviewers

- none
