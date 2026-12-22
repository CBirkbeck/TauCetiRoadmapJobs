# Review of QuantumGroupsAtRootsOfUnity (pull request #7892 at 5e687f5)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 309 changed lines since `1fa9a99`. I checked every statement of the nine new sections (1.9, 1.10, 3.5, 3.6, 8.5, 8.6, 9.6–9.8) by computation, including all their Checks and the F₄, SL₂ and ℓ = 2 examples, and found no false mathematics. The one blocking finding is about citations, not mathematics: the new *Needs:* lines of 1.9, 1.10 and 3.6 list supplier sections in a form the repository's tools read only in part, so four of their seven QuantumEnvelopingAlgebras edges are silently lost. There are also four small corrections (one about untouched text) and two format notes, none blocking; nothing is left for a human to decide beyond one source that could not be read.

## R01 (P2) — The new *Needs:* lines of 1.9, 1.10 and 3.6 list QuantumEnvelopingAlgebras sections after a bare opener, and the repository's tools keep only the first one

The project schedules work and builds the merge order from these lines. As written, 1.9 loses its edge to QuantumEnvelopingAlgebras §3.2 (the base change and straightening that give `Eᵢ^(n) = Eᵢⁿ/[n]ᵢ!`), 1.10 loses §§3.1–3.2, and 3.6 loses §4.2 (the specialization `Φ_λ` at `v = 1`, which the sign computation rests on). Nothing warns about this, because the section and dependency checks still pass.

I ran the content repository's own citation reader (`Tree.refs` in `.github/scripts/gen_umbrella.py`) on this head:

- 1.9's line 568, "QuantumEnvelopingAlgebras 3.1, 3.2": it returns only §3.1.
- 1.10's line 622, "QuantumEnvelopingAlgebras 1.2, 3.1, 3.2.": it returns only §1.2.
- 3.6's line 821, "QuantumEnvelopingAlgebras 4.1, 4.2.": it returns only §4.1.

The cited sections exist and state what is used (table under Verified sound). The repair is to write the sign on each list:

- line 568: `QuantumEnvelopingAlgebras §§3.1, 3.2`
- line 622: `QuantumEnvelopingAlgebras §§1.2, 3.1, 3.2`
- line 821: `QuantumEnvelopingAlgebras §§4.1, 4.2`

## C01 — The classical quasi-minuscule rule of 3.5 belongs with LieHighestWeight's tensor multiplicities

3.5 says itself that it is a statement about the classical numbers `N_(λμ)^ν` and the companion of `TauCeti.minuscule_pieri`. Those numbers and that rule are LieHighestWeight §6.1's subject: its entry "Tensor multiplicities and the minuscule Pieri rule" records the Pieri rule as native. Placed here, the rule is hard to find for anyone working on classical highest-weight theory.

Two options. One is to move the classical statement (the weights and `V₀` of `Δ(θ_s)`, the multiplicities and the Racah–Speiser route) into LieHighestWeight as a new section at the end of its Layer 6, and cite it from 3.5 and 8.5. The other is to keep it here with one sentence saying it belongs beside LieHighestWeight §6.1. In both cases the final bullet of 3.5, on the hypothesis of 4.2, stays here.

## C02 — Four layer Dependencies paragraphs no longer list what the new sections need

The section-level *Needs:* lines are complete, but the layer summaries are not:

- Layer 1 (line 634) lacks QuantumEnvelopingAlgebras §1.2, needed by 1.10.
- Layer 3 (line 835) lacks QuantumEnvelopingAlgebras §§4.1–4.2 (needed by 3.6) and `TauCeti.minuscule_pieri` (needed by 3.5).
- Layer 8 (line 1389) lacks Layers 0 and 3: 8.5 needs 0.3 and 3.5, and 8.6 needs 3.6.
- Layer 9 (line 1604) lacks Layers 0 and 1: 9.6 and 9.7 need 0.3, 0.4, 1.4 and 1.5.

A reader who plans from the layer summaries misses these inputs. Add the entries.

## C03 — In 1.10's route, the reason given for `Fᵢ^(c)Eᵢ^(c) = id` on `Q_μ` is too weak at a root of unity

The route (lines 615–617) derives the identity from "`c = −⟨μ, hᵢ⟩ ≥ 0` and `μ − αᵢ` is not a weight". The identity needs every `Fᵢ^(n)` with `1 ≤ n ≤ c` to kill `Q_μ`. Knowing that `μ − αᵢ` is not a weight gives this only for `n < rᵢ`, because at a root of unity the weights need not form unbroken strings. 1.9's own Check shows this: `L(2)` at `q² = −1` has weights `±2` but not `0`.

The step is still true, for a different reason. Every weight of `Q` lies in the convex hull of `W(−λ)`, and `μ` is a vertex of that hull. So no `μ − nαᵢ` with `n ≥ 1` is a weight. Replace the hypothesis with that statement.

## C04 — Untouched text: the *Needs:* lines of 1.1 (line 341) and 1.8 (line 515) have the same bare-opener lists

These lines are untouched, so this is for a separate pull request, with the same repair as R01. On line 341 the tools keep QuantumEnvelopingAlgebras §§0.1, 3.2 and 3.3, and drop 3.1, 5.3 and 7.1. On line 515 they keep only §3.2, and drop 3.3, 4.2 and 7.1.

## N01 — 9.7's *Needs:* cites all of TemperleyLieb Layer 7, but uses only §§7.1–7.2

Those two sections are the envelope and the quotients by tensor ideals. Cite them by section.

## N02 — 1.9's last bullet reads as a procedure ("the following recursion … computes `L(λ)`")

Stating it as the theorem would keep it a statement rather than an algorithm: `L(λ)_μ ≅ im C_μ` compatibly with `Eᵢ` and `Fᵢ`, so `L(λ)` is determined by induction on the height of `λ − μ`, and `dim L(λ)_μ = rank C_μ`.

## Questions for the author

- The signs in 3.6 are Reshetikhin's theorem on the braiding of `V(λ) ⊗ V(λ)`; Gould proved it for general multiplicities (Lett. Math. Phys., 1993). The image statement of 1.10 is the root-of-unity form of the Zhelobenko–Parthasarathy–Ranga Rao–Varadarajan description of highest-weight vectors in a tensor product. Should the two sections say so, with locators? I could not open these texts from a legal copy (paywalled), so this is a question, not a required change.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.9 definition of `rᵢ` | SL₂ with `q² = −1`; B₂ with `ℓ = 2`, long root; `q = 1` in char 3 | `r = 2 = ord(q²)`; `ℓ_long = 2/gcd(2,2) = 1`, so `r = char k`; `r = 3 = p` | holds | none |
| 1.9 criterion for `Δ(λ)`, `λ ∈ C̄_ℓ` | SL₂ `λ = ℓ−1`; B₂ `ℓ = 2` | longest string `ℓ−1 < r = ℓ`; `⟨ρ, (ε₁+ε₂)^∨⟩ = 2 > 1`, so `C̄` is empty and the claim vacuous | holds | none |
| 1.9 `dim L_μ = rank C_μ` | SL₂ `q² = −1` `L(2)`; SL₂ `n < r` | `C₀ = [2] = 0` gives total dim 1 vs `dim L(2) = 2` (hypothesis needed); `C = [j][n−j+1]`, nonzero for `1 ≤ j ≤ n`, zero at `j = n+1` | holds; Checks true | none |
| 1.10 injectivity | SL₂ `q² = −1`, `A = Δ(2)`, `N = 𝟙` | `E·Fv = [2]v = 0`: `Fv` primitive of weight 0, killed by `τ` | holds; hypothesis necessary | none |
| 1.10 lowering operators | QuantumEnvelopingAlgebras §1.2 `Δ(Fᵢ^(n)) = Σ qᵢ^(ab) Fᵢ^(a) ⊗ Fᵢ^(b)Kᵢ^(−a)` | only the `a = 0` term, `1 ⊗ Fᵢ^(n)`, reaches `A_λ ⊗ N` | holds | none |
| 1.10 image | `λ = 0`; SL₂ `Δ(1)⊗Δ(1)`, any `q`; SL₂ `ℓ = 2`, `A = ∇(2)`, `N = 𝟙` | primitives of `N`; lines `N₁`, `N₋₁` (at `ℓ = 2`, socle of `T(2)`); `ν = 2`: dim 1, `ν = 0`: 0, whereas `Δ(2)` would give 1 at `ν = 0` | holds; `∇` is needed | C03 (route) |
| 1.10 presentation route | rank one, `ξ` of weight `−a` | `F^(n)E^(m)ξ = [a−m+n choose n] E^(m−n)ξ`, which vanishes for `0 ≤ a−m+n < n` | holds | none |
| 3.5 `dim V₀` | Bₙ, Cₙ, F₄, G₂, simply laced | 1, `n−1`, 2, 1, rank: the number of short simple roots each time | holds | none |
| 3.5 multiplicities | SL₂ `n = 0, 1, ≥2`; F₄ `λ = ω₄, ω₃+ω₄, ω₁` | `z = 0, 1, 1`; F₄ `ν ∈ {2ω₄, ω₃, ω₁, 0}` via `ε₁, ½(1,1,1,1), ε₂, −ε₁`; `z = 1, 2, 0`; `324+273+52+26+1 = 676` | holds | C01 |
| 3.5 hypothesis of 4.2 | `τ = −αᵢ` short with `⟨λ, hᵢ⟩ = 0` | `λ − αᵢ + ρ` is regular (its `sᵢ`-image is `λ+ρ`) and not dominant | holds | none |
| 3.6 exponent | `γ = 2λ − μ ∈ Q⁺` | `e = (λ,λ) − 2(λ,γ) + ½(γ,γ) − (γ,ρ)`; `(γ,γ)` even and `(γ,ρ) ∈ ℤ`, so `Le ∈ ℤ` | holds | none |
| 3.6 signs | SL₂ `λ = ω`; F₄ `λ = ω₄` | `e = 1/2, −3/2` → `s, −s⁻³`; `C = 0, 24, 52, 48, 36` → `q⁻²⁴, q⁻¹², q², −1, −q⁻⁶`; `S² = 351 = 324+26+1`, `Λ² = 325 = 273+52` | holds | R01 (citation) |
| 3.6 at `ℓ = ∞` | char 2 with `q` not a root of unity | `±q^e` coincide; characteristic polynomial `(t − q^e)^N`, consistent | holds | none |
| 3.6 route over `R = ℚ[s]_(s−1)` | idempotents `½(1 ± q^(−e)c)` | `(q^(−e)c)² = 1` on `H_μ,R`; ranks are preserved under base change over a local ring; flip at `s = 1` | holds | none |
| 8.5 semisimplicity | SL₂ `V = Δ(1)`, `n = ℓ−2` and `ℓ−1`; `V = Δ(2)` | `Δ(ℓ−1) ⊕ Δ(ℓ−3)`; `T(ℓ)` of dim `2ℓ = (ℓ+1)+(ℓ−1)`; `ℓ−1+2 = ℓ+1 > ℓ` | holds; Checks true | none |
| 8.5 criterion | roots `β` of the length of `θ'` | `β^∨ ≤ θ'^∨` in the dual order; weights W-stable; `ℓ_θ = ℓ/m`, `ℓ_(θ_s) = ℓ` | holds | none |
| 8.6 Check (non-diagonalizable) | SL₂ `λ = ω`, `ℓ = 2`, `s⁴ = −1` | weight-0 matrix `[[2qs⁻¹, s⁻¹],[s⁻¹, 0]]`; `(M−s)² = (q+q⁻¹)I = 0`, `M ≠ s` | Check true | none |
| 9.6 truncated rule | SL₂ `n = 0`, `1 … ℓ−3`, `ℓ−2`; F₄ `ℓ = 26`, `λ = ω₃+ω₄` | 0, 1, 0; `⟨λ, θ^∨⟩ = 3 ≤ 4`, multiplicity 2 | holds | none |
| 9.6 `z(λ) − 1 ≥ 0` | `m ∤ ℓ`: B₂, Cₙ, F₄, G₂ with `z = 0` | `⟨λ+ρ, θ_s^∨⟩` is odd, or `≡ 2 mod 3` for G₂, so never `ℓ − 1` | holds | none |
| 9.7 walls and discarded span | SL₂ `ℓ = 2`, `ℓ = 3` | coevaluation nonzero and negligible; `Hom(Δ(0), Δ(1)) = 0`; at `ℓ = 3`, one path and `Δ(1)⊗Δ(1) = Δ(0)` | holds | N01 |
| 9.7 finite semisimplicity | GL₂, `V = Δ(ε₁) ⊕ Δ(−ε₂)` | infinitely many `ν` reached; Tau Ceti's class asks only for finite biproduct decompositions | holds | none |
| 9.7 F₄ Check | `ℓ = 26`, `λ = 4ω₄` | `⟨5ω₄+ρ, θ^∨⟩ = 5+8 = 13 = ℓ/m`: on the wall | holds | none |
| 9.8 comparison | SL₂ `V = Δ(1)` | every `ν ∈ {0, …, ℓ−2}` is reached: the functor is an equivalence | holds | none |
| 9.5 (cited by 9.6) | untouched; formula applied at `μ = θ_s` | reflections in the upper wall computed as in 9.6 | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.9 | QuantumEnvelopingAlgebras §3.1 | yes | yes: `U_A` with toral binomials | |
| 1.9 | QuantumEnvelopingAlgebras §3.2 | yes | yes: `U_R` base change, `E^(a)E^(b) = [a+b choose a]E^(a+b)` | dropped by the tools (R01) |
| 1.10 | QuantumEnvelopingAlgebras §1.2 | yes | yes: `Δ(Eᵢ^(n))`, `Δ(Fᵢ^(n))` | |
| 1.10 | QuantumEnvelopingAlgebras §3.1 | yes | yes | dropped (R01) |
| 1.10 | QuantumEnvelopingAlgebras §3.2 | yes | yes: triangular PBW basis, `U_A^±` | dropped (R01) |
| 3.6 | QuantumEnvelopingAlgebras §4.1 | yes | yes: `V_A(λ)` free, base change to `R` | |
| 3.6 | QuantumEnvelopingAlgebras §4.2 | yes | yes: `Φ_λ : V₁(λ) ≅ V_ℤ(λ)` | dropped (R01) |
| 9.7 | TemperleyLieb Layer 7 | yes | yes: §7.1 envelope, §7.2 tensor-ideal quotients | whole layer cited (N01) |

- Source locators in the changed text: 1 (Andersen–Polo–Wen 1991, §1.20 and Proposition 1.22, in 1.10), not readable; Sawin2006 §§4–5 opened for the wording comparison (lines 812–1070).
- Library declarations opened at the pin: `TauCeti.minuscule_pieri` (TauCeti/Algebra/Lie/HighestWeight/Pieri.lean), `TauCeti.tensorMultiplicity_eq_sum_weylSign_mul_formalCharacter_coeff` (…/HighestWeight/RacahSpeiser.lean), `TauCeti.quantumInteger` (TauCeti/QuantumGroups/QuantumInteger/Basic.lean), `TauCeti.IsFiniteSemisimpleCategory` (TauCeti/CategoryTheory/Semisimple/Basic.lean), `TauCeti.SphericalCategory` (…/Monoidal/Pivotal/Spherical.lean).
- Cross-roadmap citations of the changed sections resolved: 8 (table above); the merge base and this head read the same in every untouched citation, and the new ids 3.5 and 8.5 do not capture `TemperleyLieb 3.5` or `QuantumGroups 8.5`.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 80 roadmaps, 295 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1fa9a990374e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` (unchanged by the change) elaborates at the pins; 19 warnings, all `declaration uses sorry`.
- Fingerprints: one unit, 3.5, recorded `strengthened`, which the check reads the same way; the id previously named the supplier-contract bullet at line 2252.
- Filed text: none found.
- Scope tests: the field is algebra (math.QA, `core = true`); no manuscript or repository of the pull request's author is cited; the additions concern the roadmap's own objects.

Downstream use: 9.8's functor `C_V → C(G, q, s)`, 5 clauses: `C_V` → 9.7; `V^⊗n` tilting → 8.2, 8.3; negligible ideal and quotient → 9.1, TemperleyLieb §§7.1–7.2; `C(G, q, s)` → 9.2; simple classes `C_ℓ` → 9.4.
Downstream use: 8.6's braiding on `Hom(Δ(μ), Δ(λ)⊗Δ(λ))` at a root of unity, 4 clauses: `e_μ` → 3.6; `a_μ^±` → 3.6, with the classical `S²` and `Λ²` decompositions from 3.2 at `q = 1`; semisimple decomposition → 8.5, 7.3; specialization from `ℤ[s, s⁻¹]` → 2.1 (through 2.2), QuantumEnvelopingAlgebras §4.1.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII, QuantumEnvelopingAlgebras (main and the open revision), AffineLieAlgebraTensorCategories (open), GenericQuantumGroupTensorCategories and LieHighestWeight. Only the classical quasi-minuscule rule of 3.5 is shared: it sits beside LieHighestWeight §6.1, has no owner yet, and is stated only here (C01). Nothing else is shared. The other open revisions of this folder (0.3 and 9.3) touch no new id.

Source independence: changed passages only; 6 passages compared with 1 source (Sawin2006: §5 opening, Proposition 5, Corollary 8, Remark 6, Lemmas 7–9), none shared; the changed passages' only external locator is Andersen–Polo–Wen 1991 (1 of 1), whose text could not be read; no layer added, removed or reordered, so contents were not compared.

Research link: 3.6 and 8.6 carry the braiding-eigenvalue theorem of Reshetikhin and Gould (Lett. Math. Phys., 1993) to roots of unity. 9.6–9.8 refine the fusion rules of Sawin (2006) and Andersen (1992), close to Wenzl's truncated construction (Comm. Math. Phys. 133, 1990). Rests on the README's sources and catalogue records.

Scope: mainstream mathematics — headlines from Sawin, J. Knot Theory Ramifications 15 (2006), and Andersen, Comm. Math. Phys. 149 (1992). The additions are standard theory of these categories: braiding eigenvalues (Gould, Lett. Math. Phys., 1993) and Wenzl's truncation (Comm. Math. Phys. 133, 1990). Venues verified on publisher, Project Euclid, repository and MaRDI records.

## Filed text

Filed text: none found.

## Not verifiable

- Andersen–Polo–Wen 1991, §1.20 and Proposition 1.22 (cited in 1.10 for the finite-dimensionality of `Q`): paywalled (Springer); the sources service found no open copy.
- Gould 1993, Reshetikhin's eigenvalue theorem, and Parthasarathy–Ranga Rao–Varadarajan 1967: not opened (paywalled or no legal copy found); used only for the Research link and the question to the author.

## Source issues

- none

## For the human reviewers

- Not tested: the only source locator in the changed passages, Andersen–Polo–Wen 1991 §1.20 and Proposition 1.22 (1.10), is paywalled, so wording was not compared against it; the passage is a route citation, not copied prose.
