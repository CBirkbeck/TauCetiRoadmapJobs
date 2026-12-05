# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 251 changed lines since `c5393aa`. The three new derivations (2.4 (a)–(c) from Schur theory on compact groups and Tau Ceti's rational Weyl modules, 4.4 (b), (c) from Green's cuspidal characters, 5.3 (a), (b) from the characteristic map of a label), the new standard-terms paragraph of 6.2 and the shortened routes of 7.1 and 7.3 were checked against the cited sections on `main` and the pinned Tau Ceti, and they are correct, including the placement of the conjugation in Schur orthogonality, the exceptional case `P = X − 1` of 4.4 (c), and the degree and bound of 5.3 (b). Accepted with no finding, two small corrections (*Needs:* lines and one remark not updated with the rewritten routes) and three format notes, two of them on untouched text. Left to the human reviewers: Green (1955), the literature source cited most, could not be read.

## C01 — Three dependency records still describe the routes that this change replaced

The progress tools read these lines, and a reader checking where a cited section is used finds nothing there.

- **7.1.** The *Needs:* line of 7.1 (lines 1736–1738) still lists RepresentationTheory/ClassicalGroups §0.4, §4.1, §4.2 and §4.3. Only the former route of 7.1 (a) used them. The new route uses step (1) of the route of 2.4 and §3.3. Nothing else in Layer 7 cites them: 7.9 needs only §6.1. The sentence opening "Layer 7 takes results from these general roadmaps" (line 2146) repeats them.
- **7.3.** The *Needs:* line of 7.3 (line 1814) lists 7.2 (a), which the new route ("(a) is step (2) of the proof route of 4.4 …") no longer uses.
- **5.3.** The closing paragraph says ReductiveGroups Layer 7c is used "in 4.4 and 5.3" (lines 2137–2138), but the *Needs:* line of 5.3 omits it. It enters 5.3 only through step (1) of the route of 4.4.

The smallest repair is to drop §§0.4, 4.1–4.3 from the 7.1 line and from line 2146, to drop 7.2 (a) from 7.3, and either to add ReductiveGroups Layer 7c to the 5.3 line or to write "(in 4.4, and in 5.3 through 4.4)".

## C02 — The revised remark of 5.2 says the lift is used in 5.4, while the method of 5.3 still uses it

The change shortened "the lift itself is used in 5.3 and 5.4" to "the lift itself is used in 5.4" (line 1168). The method line of 5.3 still obtains that `Ξ_c` is a character from the lifts of 5.2 (a), (d) (line 1188), and its formal-proof line names `New.lift_labelChar_self`. A reader of 5.2 would conclude that 5.3 no longer uses the lift in any form. Would "is used in the proof route of 5.4 and in the method of 5.3" say what is meant?

## N01 — In the new paragraph of 6.2, "the preimage of the upper triangular matrices" can be read as describing `I₁`

The sentence at line 1387 reads "`I₁` is the pro-unipotent radical of the Iwahori subgroup …, the preimage of the upper triangular matrices of `GL_N(𝓀)`". The phrase is meant for the Iwahori subgroup. `I₁` itself is the preimage of the upper unitriangular matrices (6.1 (a)). A parenthesis right after "Iwahori subgroup" would remove the ambiguity.

## N02 — Untouched text: the Origin of 7.4 gives Carter's identity without a proposition or page

The identity `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` (README, 7.4, line 1821) is attributed to "Carter (1985)" with no number. This is carried from the previous review, for a separate pull request.

## N03 — Untouched text: three sentences describe Tau Ceti's main branch beyond the pin

The sentences at lines 270 (1.2), 500 (2.3) and 1652 (6.8) begin "On Tau Ceti's main branch, later than the revision pinned here". I checked that the declarations they name are still absent at the pin. Restate them as `*In Tau Ceti:*` lines once the pin has them. This is carried from the previous review, for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 2.4 route (1): `ρ_{κ,e}` ≅ `rationalWeylRep(λ_κ + e·1)` | `N = 1`, `κ` empty; `N = 2`, `λ_κ = (1, 0)`, `e = 0` | `x^e` / `det^e` character `x^e`; `(x₁² − x₀²)/(x₁ − x₀) = x₀ + x₁` / `s_{(1)} = x₀ + x₁` | agrees |
| 2.4 route (1): last entry of `λ_κ + e·1` is `e` | 1.1 (b): `κ_τ(h)` for `1 ≤ h < N_τ` | `λ_κ(N − 1) = Σ_{N−1<h<N} κ(h) = 0` / `detShift = e` (Tau Ceti `rationalWeylRep`) | agrees |
| 2.4 route (2): `m = 1` from `‖χ_π‖² = ∏_τ‖χ_{π_τ}‖²` | `Φ` empty; control: trivial representation on `ℂ²` | `‖χ‖² = 1`, `m = 1`; control `‖χ‖² = 4`, excluded since each factor has norm `1` | holds |
| 2.4 (c) via CompactGroups §4.1 (`⟪m_{v₁w₁}, m_{v₂w₂}⟫ = d⁻¹conj⟪v₁,v₂⟫⟪w₁,w₂⟫`) | `N = 1`, `G = 1`, `ρ(u) = ū^e`; `a = i`, `b = c = ℓ₀ = 1` | LHS `ℓ₀c·conj(a)b = −i` / RHS `⟨a,c⟩ℓ(b) = −i`; wrong placement `⟨c,a⟩ℓ(b) = i` | agrees |
| 4.4 route (2): `C_η\|_{GL_n} = −R_{T_{(n)}}(θ̃)` | `n = 1`; `n = 2` at a central `a`, FRG §5.6 Check | `C\|₁ = −θ̃` / `−R_{T_{(1)}} = −θ̃`; `−2θ̃(a) + (q+1)θ̃(a) = (q−1)θ̃(a)` / `−(1−q)θ̃(a)` | agrees |
| 4.4 (b) via steps (3), (4) | `q = 3`, `d = 1`, `x ∈ {1, 2}`, `ω(2) = −1` | `θ₁` trivial, `θ₂` sign; `⟨τ_{X−1}, τ_{X−2}⟩₁ = (1 − 1)/2 = 0`, norms `1` | holds |
| 4.4 (c) and its hypothesis `P(1) ≠ 0` | `P = X − 1`; `q = 2`, `P = X² + X + 1` (`GL₂(𝔽₂) ≅ S₃`) | `⟨τ_{X−1}, 𝟙⟩₁ = 1 ≠ 0`, so the hypothesis is needed; `⟨sgn, 1⟩ = 0` | holds |
| 5.3 (a) via FRG §5.4 (b), (d) | `q = 3`, `c = X² − 1`; control `(X − 1)²` | `Ind_B(1 ⊠ sgn)` irreducible, degree 4; `Ind_B(1 ⊠ 1) = 1 + St` reducible, so squarefree is needed | holds |
| 5.3 (b): `Ξ_c(1) = ψ_r(q)/∏(q^{d_i} − 1)` and the bound | `q = 3`, `c = X² − 1`; `q = 2`, `c = X² + X + 1`; `r = 1` | `4 = q + 1`, `1/3 ≥ 16/243 ≥ 1/27`; `1`, `1/6 ≥ 0`; `1 ≥ (1 − 1/q)/q` | holds |
| 5.3 (b) exponent step | general `r` | `q^{r(r+1)/2 − r(r−1)/2 − 2r} = q^{−r}`; `∏(1 − q^{−i}) ≥ 1 − r/q` | holds |
| 6.2 standard terms: Iwasawa, residual Bruhat, Iwahori factorisation | `N = 1`; `N = 2`, `g = w` | `t·k`, `k ∈ 1 + 𝔭`; `u = t = 1`, `σ = w`; `I₁ = (lower, 𝔭)(diag 1+𝔭)(upper, 𝒪)` / RG2.4.2 | agrees (N01 wording) |
| 7.1 (a) route through 2.4 step (1) | as rows 1–2 | `V_{λ_κ+e·1}` = `rationalWeylFDRep` (ClassicalGroups §3.3) | agrees |
| 7.3 (c) degree against 5.3 route | `q = 3`, `c = X² − 1` | `(2·8)/(2·2) = 4` / `4` | agrees |
| 5.2 edited remark: FRG §5.6 (b) gives the last clause of (d) | FRG §5.6 (b) at main | "in particular `b_{θ̃}^{(n)}` is a virtual character" / 5.2 (d) last clause | agrees (C02 on the second clause) |
| Overview and Conventions: derived clauses `2.4 (a)–(c), 4.4 (b), (c), 5.3 (a), (b)` | Origins and proof routes at this head | the same clauses are in each Origin and route; 2.4 (d), (e), 4.4 (a), (d) and 5.3 (c)–(e) are called the route's own | agrees |
| 4.4 remark: FRG §5.2 gives (a) only on invertible classes | 7.2 (b) | Harish-Chandra cuspidality / 4.1 (b) on all classes, which is stronger | true |

- Supplier sections opened at main: CompactGroups §§0.1, 2.2, 2.3, 3.1, 4.1, 6.1, 6.2 and Conventions; FiniteReductiveGroups Conventions, §§5.1, 5.2, 5.4, 5.6; ReductiveGroups Layer 7c; ClassicalGroups §3.3; ReductiveGroupsPartII *classical-level-subgroups*, *iwahori-factorization*, *gl-n-decompositions*. All are present with the content used.
- FiniteReductiveGroups and ReductiveGroups at the head of open pull request #3027: §§5.2, 5.4 (a), (b), (d), 5.6 (b) and Layer 7c are kept with the same content.
- Tau Ceti declarations opened at the pin, ten in total: `IsRationalRep` (`Rational.lean`), `IsRationalRep.isIrreducible_comp_toUnits_iff` and `IsRationalRep.nonempty_equiv_of_forall_character_diagGL_eq` (`UnitaryTrick.lean`), `rationalWeylRep`, `isIrreducible_rationalWeylRep` (an instance; field of characteristic 0) and `char_rationalWeylRep` (`WeylModule/Rational.lean`), `char_weylRepOfShape_diagonal_eq_eval_diagramSchurPoly` (`WeylModule/Character.lean`), `diagramSchurPoly_mul_alternant` (`Bialternant.lean`, needs at most `N` rows), `isRationalRep_rationalWeylRep`, and `ContRepresentation.schur_orthogonality_self` (`Compact/SchurOrthogonality.lean`).
- Record against the merge base: Layers 1–7 keep their ids and titles, and the lettered statements are identical line for line. Only Origins, remarks, *Needs:* lines and routes change, and three route paragraphs are added.
- Automatic checks: all passed in the worker's run. Gate re-run: only `outside-folder` (false positive, below). Dependency check: `depcheck: 50 roadmaps, 243 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the family's folders.
- Elaboration of `Suggested.lean`: exit 0, no output. The file is unchanged by this pull request and declares nothing, so the `#check` comparison and the one-tactic probe do not apply. Its docstring still names each headline with the missing carriers.
- Previous review: no finding and no small correction; its two format notes lie in untouched text and are not repaired (N02, N03).
- Seeded sample in changed text: 4.4, 5.2, 5.3 and 7.1 checked through their FiniteReductiveGroups and ClassicalGroups citations. Green (1955) Theorems 2, 9, 12–14 could not be read. The other sampled sections are untouched.

Overlap check: read FiniteReductiveGroups (main and #3027), DeligneLusztigTheory (#3027), IntegralWeylModulesOfGeneralLinearGroups (main), LocalFactorsOfTwistsAndTypes and BaseChangeAndGaloisRepresentationsForUnitaryGroups (#3027), GaloisRepresentationsOfUnitaryEigenforms (main), CompactGroups (main). Owners of shared objects, all cited: Schur's lemma and orthogonality, CompactGroups §§2.3, 4.1; Green's cuspidal characters and the characteristic map, FiniteReductiveGroups §§5.2, 5.4 (their source DeligneLusztigTheory is still open); Harish-Chandra induction, ReductiveGroups Layer 7c; Iwasawa and Iwahori factorisation, ReductiveGroupsPartII (named only in a standard-terms paragraph). The change removes the earlier double statement of these results by deriving the route's clauses from their owners.

Source independence: changed passages only. I compared 7 changed passages (the 2.4, 4.4 and 5.3 routes, the 2.4 and 4.4 remarks, the 6.2 paragraph and the 5.3 Origin) with the supplier sections they restate (CompactGroups, FiniteReductiveGroups, ReductiveGroupsPartII). Nothing beyond formulas is shared. Their literature sources, Green 1955, Goodman–Wallach 2009 and Howe 1995, could not be read. The largest share is Green (1955), 7 dated citations. The change adds, removes or reorders no layer, so the arrangement was not compared.
Research link: Layer 7 ties the roadmap to Green's characters of `GL_n(𝔽_q)` (Green 1955), Shintani descent (Shintani 1976), Casselman's Iwahori comparison (Casselman 1980) and Tadić's unitary dual (Tadić 1986); it feeds the ShortGRH zero-free half-plane argument. Rests on the README's Summary and its paragraph on where it sits, and on Casselman1980 and Tadic1986 as read earlier.

## Not verifiable

- Green (1955), Trans. AMS 80 (Origins of 4.4 and 5.3): no legal copy; the sources service tried the DOI landing page and got HTTP 403.
- Goodman and Wallach (2009), ch. 5 and Howe (1995) (Origin of 2.4): books with no legal open copy, as in earlier reviews.
- Carter (1985) (7.4) and the other untouched sources: not part of this change.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (it keeps one roadmap's review from carrying edits to another), run by hand without the list of the family's folders, flags the 34 files of the sibling roadmaps and of the family index as changes outside the folder; they are this pull request's own.

## Source issues

- none

## For the human reviewers

- Not tested: Green (1955), the literature source cited most in the README (7 dated citations, including the Origins of 4.4 and 5.3 that this change rewrites), could not be read. Wording and arrangement were not compared with it.
