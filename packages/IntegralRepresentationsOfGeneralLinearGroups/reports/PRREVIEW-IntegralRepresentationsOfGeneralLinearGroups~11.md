# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3533 at a182f34)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 251 changed lines since `c5393aa`. The folder's text is the one the previous review read; the three derivations it adds (2.4 (a)–(c) from Schur theory on compact groups and Tau Ceti's rational Weyl modules, 4.4 (b), (c) from Green's cuspidal characters, 5.3 (a), (b) from the characteristic map of a label), the standard-terms paragraph of 6.2 and the shortened routes of 7.1 and 7.3 were recomputed against the cited sections as they are on `main` now and against the pinned Tau Ceti, and they are correct. Accepted with no finding, two small corrections (dependency records and one remark not updated with the rewritten routes, both carried from the previous review and not repaired) and three format notes, two of them on untouched text. Left to the human reviewers: Green (1955), the literature source cited most, could not be read.

## C01 — Three dependency records still describe the routes that this change replaced

A reader who looks up where a cited section is used finds nothing there, and the progress tools read these lines.

- **7.1.** The *Needs:* line of 7.1 (lines 1736–1738) still lists RepresentationTheory/ClassicalGroups §0.4, §4.1, §4.2 and §4.3. Only the former route of 7.1 (a) used them; the new route uses step (1) of the route of 2.4 and §3.3. The sentence opening "Layer 7 takes results from these general roadmaps" (line 2146) repeats them.
- **7.3.** The *Needs:* line of 7.3 (line 1814) lists 7.2 (a), which the new route ("(a) is step (2) of the proof route of 4.4 …") no longer uses.
- **5.3.** The closing section says ReductiveGroups Layer 7c is used "in 4.4 and 5.3" (lines 2137–2138), while the *Needs:* line of 5.3 omits it; it enters 5.3 only through step (1) of the route of 4.4.

The smallest repair: drop §§0.4, 4.1–4.3 from the 7.1 line and from line 2146, drop 7.2 (a) from the 7.3 line, and either add ReductiveGroups Layer 7c to the 5.3 line or write "(in 4.4, and in 5.3 through 4.4)".

## C02 — The revised remark of 5.2 says the lift is used in 5.4, while the method of 5.3 still uses it

The change shortened "the lift itself is used in 5.3 and 5.4" to "the lift itself is used in 5.4" (line 1168). The method line of 5.3 still obtains that `Ξ_c` is a character from the lifts of 5.2 (a) (line 1188). A reader of 5.2 would conclude that 5.3 no longer uses the lift in any form. Would "is used in the proof route of 5.4 and in the method of 5.3" say what is meant?

## N01 — In the new paragraph of 6.2, "the preimage of the upper triangular matrices" can be read as describing `I₁`

The sentence at lines 1387–1388 reads "`I₁` is the pro-unipotent radical of the Iwahori subgroup …, the preimage of the upper triangular matrices of `GL_N(𝓀)`". The phrase belongs to the Iwahori subgroup; `I₁` is the preimage of the upper unitriangular matrices (6.1 (a)). A parenthesis right after "Iwahori subgroup" would remove the ambiguity.

## N02 — Untouched text: the Origin of 7.4 gives Carter's identity without a proposition or page

The identity `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` (README, 7.4, line 1821) is attributed to "Carter (1985)" with no number. For a separate pull request.

## N03 — Untouched text: three sentences describe Tau Ceti's main branch beyond the pin

The sentences at lines 270 (1.2), 500 (2.3) and 1652 (6.8) begin "On Tau Ceti's main branch, later than the revision pinned here". The declarations they name (`TauCeti.pluckerBasisSubalgebra`, `TauCeti.weylForm`, `TauCeti.glnHeckePolynomial`) are still absent at the pin. Restate them as `*In Tau Ceti:*` lines once the pin has them. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 2.4 route (1): character of `ρ_{κ,e}` via 1.3 (d) and the bialternant | `N = 2`, `λ_κ = (1, 0)`, `e = 0`; `N = 1` | `det(x_a^{λ(1−b)+b}) = x₁² − x₀²`, alternant `x₁ − x₀`, quotient `x₀ + x₁` / `s_{(1)} = x₀ + x₁`; `x^e` / `det^e` | agrees |
| 2.4 route (2): `m = 1` from `‖χ_π‖² = ∏_τ ‖χ_{π_τ}‖²` | `Φ` of two places; control `π = 1 ⊕ 1` | `‖χ_π‖² = 1·1 = 1 ≥ m`, so `m = 1`; control `‖χ‖² = 4`, excluded as each factor has norm `1` | holds |
| 2.4 (b) via route (3) | `ρ(u) = ρ_{κ,e}(ū)` | `u ↦ ū` bijective on `U(n)^Φ`, twist scalar: invariant subspaces of `ρ` = those of `π` = `0`, `ℂ^{B(κ)}` | holds |
| 2.4 (c) via CompactGroups §4.1 (`⟪m_{v₁w₁}, m_{v₂w₂}⟫ = d⁻¹conj⟪v₁,v₂⟫⟪w₁,w₂⟫`, `m_{v,w}(g) = ⟪π g v, w⟫`) | dimension 1, `ρ = χ`, `ℓ̃ = 1`, `a = i`, `b = c = 1` | LHS `∫ χ(u)·conj(i)·χ(u⁻¹) = −i` / RHS `⟨i, 1⟩_G·ℓ(1) = −i`; the placement `⟨c, a⟩` gives `i` | agrees |
| 4.4 route (2): `C_η\|_{GL_n} = −R_{T_{(n)}}(θ̃)` | `n = 1`; induction step, term `a = n` | `C_η\|₁ = −β_η = −θ̃` / `−R_{T_{(1)}}(θ̃) = −θ̃`; `Ind_{n,0}(C\|_n) = C\|_n` / `−R_{T_{(n)}}` (FRG §5.6 (b), term `a = n`) | agrees |
| 4.4 route (4): sign | general `d` | `τ_P = (−1)^d C_{θ_x}\|_d = (−1)^{d−1}R_{T_{(d)}}(θ_P)` / `σ_θ = (−1)^{n−1}R_{T_{(n)}}(θ)` (FRG §5.2) | agrees |
| 4.4 route (3): `θ_P` regular, orbit determines `P` | `Q = q^d`, `z₀ ↦ ω(x)` | `θ_{x^q} = θ_x^q`; `x ↦ θ_x` injective, so `d` distinct conjugates for `d` distinct roots | holds |
| 4.4 (b) | pairing of 4.1 (b) is over `GL_d(k)` only; `q = 3`, `d = 1`, `x ∈ {1, 2}` | `θ₁` trivial, `θ₂` sign: `⟨τ_{X−1}, τ_{X−2}⟩₁ = (1 − 1)/2 = 0`, norms `1` | holds |
| 4.4 (c) and its hypothesis `P(1) ≠ 0` | `P = X − 1`; `d = 1`, `x ≠ 1`; `d ≥ 2` | `∂_{d,τ_P}𝟙 = ⟨τ_P, 𝟙⟩_d`; `⟨τ_{X−1}, 𝟙⟩₁ = 1 ≠ 0` (hypothesis needed); `ω(x) ≠ 1` so `0`; cuspidal vs trivial `0` | holds |
| 5.3 (a) via FRG §5.4 (a), (b), (d) | `c = P₁P₂`; control `c = (X − 1)²` | `Ξ_c = R_{L_m}^G(σ_m) = ch_m(p₁ ⊗ p₁) = χ_λ`, irreducible; control `Ind_B(1 ⊠ 1) = 1 + St`, so squarefree is needed | holds |
| 5.3 (b): degree and bound | `q = 3`, `c = X² − 1`; `q = 2`, `c = X² + X + 1`; general `r` | index `ψ_r/∏ψ_{d_i}` times `∏ψ_{d_i−1}` = `ψ_r/∏(q^{d_i} − 1)`: `8·2/(2·2) = 4`, `16/48 ≥ 1/27`; `3/3 = 1`, `1/6 ≥ 0`; exponent `r(r+1)/2 − r(r−1)/2 − 2r = −r` | holds |
| 6.2 standard terms | `N = 1`; `N = 2` | `GL₁(F) = F^×·𝒪^×`; `I₁ = (lower, 𝔭)(diag, 1 + 𝔭)(upper, 𝒪)` / ReductiveGroupsPartII *iwahori-factorization*, *gl-n-decompositions* | agrees (N01 wording) |
| 7.1 (a), 7.3 (a)–(c) shortened routes | the steps they point to | 2.4 step (1) uses only 1.3 (a), (b), (d); 4.4 steps (2)–(4) and the 5.3 route give the three formulas and the degree | agrees (C01 on the *Needs:* lines) |
| Overview and Conventions: "2.4 (a)–(c), 4.4 (b), (c), 5.3 (a), (b)" are derived | Origins and routes at this head | the same clauses in each Origin and *Proof route*; 2.4 (d), (e), 4.4 (a), (d), 5.3 (c)–(e) called the route's own | agrees |

- Supplier sections opened on `main`: CompactGroups §§0.1, 2.2, 3.1, 4.1, 6.2 and its convention on the inner product; FiniteReductiveGroups §§5.2, 5.4, 5.6; ReductiveGroups Layer 7c; ClassicalGroups §3.3; ReductiveGroupsPartII §§RG2.4.2, RG2.4.4, *classical-level-subgroups*, *iwahori-factorization*, *gl-n-decompositions*. All present with the content used. FiniteReductiveGroups §§5.2, 5.4, 5.6 and ReductiveGroups Layer 7c are kept, with the same statements, at the head of the open revision of those roadmaps.
- Tau Ceti declarations found at the pin: `IsRationalRep` (`RepresentationTheory/ClassicalGroups/Rational.lean`), `IsRationalRep.isIrreducible_comp_toUnits_iff` and `IsRationalRep.nonempty_equiv_of_forall_character_diagGL_eq` (`UnitaryTrick.lean`), `rationalWeylRep`, `isIrreducible_rationalWeylRep`, `char_rationalWeylRep`, `char_weylRepOfShape_diagonal_eq_eval_diagramSchurPoly`, `diagramSchurPoly_mul_alternant`, `ContRepresentation.schur_orthogonality_self`, `exists_eq_irreducibleCharacter_or_neg`.
- Record against the merge base: 7 layers, none removed, renamed or added; 0 headings removed or added; the lettered statements are unchanged, only Origins, remarks, *Needs:* lines and routes change.
- Automatic checks: all passed in the worker's run. Dependency check re-run: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changed outside the family's folders.
- Elaboration of `Suggested.lean`: exit 0, no output. The file is unchanged by this pull request, has the single import `Mathlib` and declares nothing, so the `#check` comparison and the one-tactic probe have no object; its docstring names each headline with the missing carriers.
- Previous review (accepted, no finding): its small corrections C01, C02 and its format notes N01–N03 are not repaired at this head, the folder being unchanged; they are carried above under the same numbers and do not block.
- The pull request's text: its row for this roadmap ("2.4: CompactGroups; 4.4, 5.3: FiniteReductiveGroups; 4.4: ReductiveGroups") agrees with the *Needs:* lines at this head; it describes a revision and no section, declaration or supplier removed here.
- Seeded sample in changed text: 4.4, 5.2, 5.3, 6.2, 7.1, 7.3 checked through their supplier citations; the other sampled sections are untouched. Green (1955) could not be read.

Overlap check: read FiniteReductiveGroups (main and its open revision), DeligneLusztigTheory (open), IntegralWeylModulesOfGeneralLinearGroups (main), GaloisRepresentationsOfUnitaryEigenforms (this pull request), CompactGroups (main). Owners of shared objects, all cited: Schur's lemma and orthogonality, CompactGroups §§2.3, 4.1; Green's cuspidal characters and the characteristic map, FiniteReductiveGroups §§5.2, 5.4; Harish-Chandra induction, ReductiveGroups Layer 7c; Iwasawa decomposition and Iwahori factorisation, ReductiveGroupsPartII (named in a standard-terms paragraph only). The open pull requests that conflict with this one do so in a sibling folder, not in this roadmap.

Source independence: changed passages only. 7 changed passages (the routes of 2.4, 4.4 and 5.3, the remarks of 2.4 and 4.4, the paragraph of 6.2 and the Origin of 5.3) compared with the 3 supplier roadmaps they restate (CompactGroups, FiniteReductiveGroups, ReductiveGroupsPartII); nothing beyond formulas is shared. Their literature sources, Green 1955, Goodman–Wallach 2009 and Howe 1995, could not be read. Largest share: Green (1955), 7 dated citations. The change adds, removes or reorders no layer, so the arrangement was not compared.
Research link: Layer 7 ties the roadmap to Green's characters of `GL_n(𝔽_q)` (Green 1955), Shintani descent (Shintani 1976), Casselman's Iwahori comparison (Casselman 1980) and Tadić's unitary dual (Tadić 1986); it feeds the ShortGRH family's Galois representations. Rests on the README's Summary and sources list.

## Not verifiable

- Green (1955), Trans. AMS 80 (Origins of 4.4 and 5.3): no legal open copy known to the sources service (the publisher's host is not one it reads); its theorems were checked only through FiniteReductiveGroups §§5.2, 5.4, 5.6.
- Goodman and Wallach (2009), ch. 5, and Howe (1995) (Origin of 2.4): books with no legal open copy.
- Carter (1985) (7.4) and the other untouched sources: not part of this change.

## Source issues

- none

## For the human reviewers

- Not tested: Green (1955), the literature source cited most in the README (7 dated citations, including the Origins of 4.4 and 5.3 that this change rewrites), could not be read; wording and arrangement were not compared with it.
