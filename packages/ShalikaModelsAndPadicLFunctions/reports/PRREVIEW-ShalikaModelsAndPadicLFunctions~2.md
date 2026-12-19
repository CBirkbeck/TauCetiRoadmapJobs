# Review of ShalikaModelsAndPadicLFunctions (pull request #7238 at 897992e)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the Galois comparison of §2.5 rests on a quadratic base change to a CM field that no target states and no `*Needs:*` line cites, although a roadmap on main states it. The four findings of the previous review are repaired, and the formulas were recomputed against the sources (both local factors at p, the constant A, the Gauss sum, the archimedean factor, the slope bound, the narrow tower) and agree. There are three small corrections and two format notes, none blocking; one question on unpublished sources is left for the human reviewers.

## R01 (P2) — §2.5 obtains full local–global compatibility at Shalika points "by split CM base change and twisting", but the base change itself is neither a target nor a cited section

An implementer of the "Galois comparison and tame-level switching" paragraph (lines 435–438) has, from the `*Needs:*` line, the twist of a polarized pair over a CM field (AutomorphicGaloisRepresentationsPartII §AG2.2.3, whose input is already a CM pair), existence and the semisimplified comparison over F (§§AG2.4.1, AG2.5.2), and Caraiani's theorem over a CM field (§AG2.5.3). Nothing listed gives the step from the totally real F to the CM field: a quadratic CM extension K/F split at the bad place v, cuspidality of `BC_(K/F)(π)`, and the fact that the Galois representation of π restricted to `G_K` is the one attached to the twisted base change. The supplier contracts (lines 519–520) call "the split base-change deduction" a target here, which covers the deduction but not this input.

The input is stated on main: AutomorphicGaloisRepresentationsPartII §AG2.3.2 chooses quadratic CM extensions split at any specified finite places and avoiding the self-twist fields, so that the base change is cuspidal, twists by a character `ψ_K`, and proves that the restriction to each such K is the normalized polarized CM member (§AG2.2.5 states attachment under cuspidal solvable base change). §AG2.3.2 takes a polarized pair `(π,χ)` with `π^∨ ≅ π⊗χ⁻¹`; the README calls the Shalika points "essentially self-dual" (line 435) without a target or citation giving `π^∨ ≅ π⊗η⁻¹`.

The smallest change: add AutomorphicGaloisRepresentationsPartII §AG2.3.2 (and §AG2.2.5 if the route uses it) to the `*Needs:*` line of §2.5 and to the supplier contracts, and add one sentence saying where `π^∨ ≅ π⊗η⁻¹` for a representation with an (η,ψ)-Shalika model comes from.

## C01 — `metadata.toml` lacks `core = true`

The roadmap is number theory, which the repository README lists among the core areas; the file has only `topic = "math.NT"`. Workers that choose a roadmap for themselves pass over one without the key. Add the line `core = true` after the topic.

## C02 — §0.1 credits local uniqueness for the twisted character to Jacquet–Rallis and Nien, which treat trivial η only

Lines 74–76 say to use "Jacquet–Rallis and Nien as cited in GR Remark 3.8.2, and the archimedean twisted uniqueness theorem of Chen–Sun". GR Remark 3.8.2 says that Jacquet–Rallis and Nien establish nonarchimedean uniqueness for trivial η and that the general case is Chen–Sun, Theorem A. Here `η_v` is the local component of `η₀|·|^w` and is not trivial in general, so the nonarchimedean case needed is Chen–Sun's as well. Reword to "Jacquet–Rallis and Nien for trivial η, and Chen–Sun Theorem A for general η at every place".

## C03 — "Independent of j" in §0.3 presupposes a normalization of the branching functionals that is fixed only in §§1.3 and 2.2

Lines 138–141 say that the evaluations of "the critical branching functionals", divided by `i^(−jnd) L(π_∞⊗χ_∞, j+1/2)`, are one constant independent of j. Each functional spans a line (the first paragraph of the same section), so the claim has content only once the functionals for different j are normalized together. Jiang–Sun–Tian Theorem 3.12 assumes exactly this (the functionals take the value 1 on one common vector for all critical places), and BDW Theorem 5.17 uses the functionals of Definition 5.10, compared with Jiang–Sun–Tian's by Proposition 5.14. In the README that normalization appears in §1.3 (DJR equation (40)) and §2.2, both after §0.3. Say in §0.3 that the functionals are those normalized at the distinguished point ξ as in BDW Definition 5.10; the normalization is algebraic and needs nothing from Layers 1–2.

## N01 — One formula in running text uses TeX braces

Line 191 has `O_F^{×,+}` outside a code span; write it in a code span, as the display on line 197 does, or as `O_F^(×,+)`.

## N02 — A Check would pin the conversion between the two Gauss sums in §2.4

Lines 378–382 describe the conversion in words. Computed from the two definitions, with `ψ_v` of conductor exponent `δ_v` and the self-dual measure of volume `q_v^(−δ_v/2)` on `O_v`: `τ(χ_v,ψ_v) = q_v^(c_v/2) χ_v(ϖ_v)^(−c_v−δ_v) 𝔤(χ_v⁻¹,ψ_v)`, with 𝔤 the unitary Gauss sum of AutomorphicLFunctionsAndLocalFactors §AL.1.3.4. The factor `q_v^(c_v/2)` is not a change of measure alone, so stating the identity would help.

## Previous findings

- R01 (§2.1, the two non-Q-criticality notions): repaired. Lines 285–290 now read "specialization is an isomorphism on the generalized eigenspaces of compactly supported cohomology in every degree" at a fixed level, and "for every admissible K and for both compactly supported and ordinary cohomology", as BDW Definition 3.14; §2.4 says the lift used is "in degree t".
- R02 (archimedean period relation): repaired. §0.3 has the paragraph "One archimedean normalization for all critical points" with Sun Theorem 5.5, Jiang–Sun–Tian Theorem 3.12, Geng Theorem 8.6 and BDW Proposition 5.14 and Theorem 5.17; the three works are in the references (see C03 for the normalization it presupposes).
- R03 (narrow tower): repaired. §1.2 states the tower itself ("with every real place in its infinite part", the kernel as a quotient by totally positive units, the exact sequence) and cites ClassFieldTheory §13.1, which has ray class fields of moduli with real places and their Artin isomorphisms.
- R04 (unnamed Galois and analytic inputs): repaired for strong approximation (AdelicAlgebraicGroups §4.2), existence, the semisimplified comparison, the boundary nonvanishing and the pseudocharacter; one input of the new Galois paragraph is still uncited (R01 above).
- C01–C06, N01–N03: repaired (the five locators, the journal name, the module docstring and the sanity-check mark, the definitions of the source's conditions, the Gauss sum and A, the description, the layer titles, the references and the n = 1 Check).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: t = d(n²+n−1) | n = 1; general n | n = 1: t = d. General: two copies of `GLₙ(ℝ)/O(n)` of dimension n(n+1)/2, minus 1 for the centre, per place; DJR (23), BDW line 186 same | agrees | none |
| 0.1 Shalika character, criterion, Check | n = 1; GR Thm 3.1.1 | n = 1: S = Z·N, ∧² = det = η, twisted factor trivial, pole of `ζ^S` at 1. Source: any finite S ⊇ ramified and infinite places, pole at s = 1 | agrees | C02 (uniqueness credit) |
| 0.2 global and local integrals | GR Prop. 3.1.5, 3.3.1; BDW §2.6 | exponent s−1/2, `η⁻¹(det h₂)`, local `W(diag(g,1))`; twist gives ηχ² (DJR after Thm 4.1) | agrees | none |
| 0.2 unramified vector with different | ψ of conductor exponent δ, W(t^(−δ)) = 1 | substitution h = ϖ^(−δ)h′: ζ = χ(ϖ)^(−nδ) q^(nδ(s−1/2)) L(s,π⊗χ); README §2.4 has exponent −δ_v; BDW (2.15) prints +nδ | README agrees with the computation | source issue |
| 0.3 rational structure, periods | GR Thm 3.6.2, Lemma 3.8.1, Def./Prop. 4.2.1, Thm 5.2.1, Thm 6.6.2, Thm 7.1.2 | each at the cited number; Thm 7.1.2 has `G(χ_f)^n`, signed period, `ω(Π_∞,m)` | agrees | none |
| 0.3 branching criterion | n = 1, λ = (a,b) | Hom to `det₁^j det₂^(−w−j)` nonzero iff −a ≤ j ≤ −b, dimension 1 (symmetric pair, multiplicity ≤ 1); BDW Lemma 5.2 | agrees | none |
| 0.3 one archimedean normalization | JST Thm 3.12; Geng Thm 8.6 at p = n, q = 0, a > 0; n = 1, 2 | JST: `ε^j i^(−jn) P_j` independent of j when functionals are 1 on a common vector. Geng: ε = (−1)^(n(n−1)/2) = det(w_n): 1, −1 | agrees | C03 |
| 1.1 refinement, ramified factor | n = 1; BDW Cond. 2.8, 2.8′, Prop. 2.7, (6.22) | α = q^(n²/2)∏_(i>n)θ_i(ϖ); factor `q^((nj+n(n−1)/2)β)α^(−β)`: n = 1 gives p^(jβ)α^(−β); from Def. 5.19: βn(j+(n−1)/2) same | agrees | none |
| 1.2 narrow tower | F = ℚ | `Cl⁺(p^m) = (ℤ/p^m)^×`, limit `ℤ_p^×`, `χ_cyc(−1) = −1` defined; kernel to `Cl⁺` is `(O/p^β)^×` mod totally positive units | agrees with BDW (6.1), (6.3) | N01 |
| 1.2 components, evaluation, trace identity | DJR (22), (34)–(36), Thm 2.2, (37) | π₀ = `Cl⁺(p^β𝔪) × Cl⁺(𝔪)`; identity for all β_w ≥ 1 as README now assumes; n = 1: q cosets | agrees | none |
| 1.3 Manin relation, interpolation | DJR Thm 2.3, (39), Thm 4.7; BDW App. A(2) | `ε_cyc(μ_j) = μ_(j+1)` on the Q-ordinary part; DJR's `q^(n(j+1)β)` replaced by BDW's power | agrees | none |
| 2.1 weights, slope, criticality | n = 1; BDW Def. 3.3, 3.14, 3.15, Thm 3.16 | pure Q-weights of dimension d+1; `e_v v_p(α_v°) < min(1+λ_n−λ_(n+1))`: n = 1 gives slope < k−1 for k = λ₁−λ₂+2 | agrees | none |
| 2.2 branching line, evaluations | BDW Lemmas 5.7–5.8, Def. 5.10, Prop. 5.12, Rem. 5.13, Lemmas 6.10, 6.18 | sign (−1)^(dnj) needed; `∫χχ_cyc^j Ev_β = E^j_χ ∘ r_λ` for β_p > 0 | agrees | none |
| 2.3 unramified factor | n = 1 | numerator 1 − χ(p)⁻¹p^j/α, denominator 1 − αχ(p)p^(−j−1) with θ₂ = αp^(−1/2); denominator = half of the Euler factor at p | agrees with BDW (6.22) | none |
| 2.4 interpolation, A, growth | BDW Thm 5.22, Thm 6.23, (6.23), Prop. 6.20, 6.25; DJR (77) | from `e′_p`: δn(j−n/2−1/2) = δnj − δ(n²+n)/2, the split into N(𝔡)^(jn) and A; unramified: α·α⁻¹ = 1; `h_p = v_p(∏(α_v°)^(e_v))`; γ as DJR (77) | agrees | none |
| 2.4 Gauss sum | BDGJW §9.2 vs AL.1.3.4 | `τ = q^c(1−q⁻¹)∫χ(uϖ^(−c−δ))ψ(uϖ^(−c−δ))d×u`; equals `q^(c/2)χ(ϖ)^(−c−δ)𝔤(χ⁻¹,ψ)`; c = 0 factor χ(ϖ)^(−δ) | agrees | N02 |
| 2.5 family theorems | BDW Def. 7.3, 7.5, Lemma 7.4, Thm 7.6, Prop. 7.23, Lemma 7.24, Prop. 7.25, Def. 8.2, Hyp. 8.6, Thm 8.11 | (b) critical value, (c) H-regular, (d) ρ_π irreducible; 8.11 has no irreducibility hypothesis and needs Hyp. 8.6 on S; S empty at tame level one | agrees | R01 |
| 2.6 family L-function | BDW Thm 8.21 | `L_p^(C,ε)(y,−) = c_y^ε L_p^ε(π̃_y,−)`, `c_y^ε ∈ L^×`; printed condition β_p > 1 | agrees | none |
| `shalikaBlock_mul` | elaborated | (g b; 0 g)(h c; 0 h) = (gh, gc+bh; 0, gh); proved in the file, marked as a sanity check | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AutomorphicFormsOnReductiveGroups §§3.4, 4.2 | yes | yes | restricted tensor products; cuspidal occurrences |
| 0.1, 1.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | unramified L-group Euler factor |
| 0.2 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.4.1 | yes | yes | standard local factor; global standard L-function |
| 0.2 | AdelicAlgebraicGroups §§2.2–2.3 | yes | yes | homogeneous integration; rational quotients |
| 0.3 | ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.5a.3, ALS.5b.5–ALS.5b.6 | yes | yes | orientation, pairings, cuspidal cohomology |
| 0.3 | PeriodsAndSpecialValues §§PS.0.3, PS.1.3 | yes | yes | period class; critical integers |
| 1.1 | ArithmeticLocallySymmetricSpaces §§ALS.3.5, ALS.3.8 | yes | yes | Hecke correspondences, composition |
| 1.2 | ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.1.4, ALS.3.5, ALS.3.8–ALS.3.9, ALS.5a.3 | yes | yes | local systems, supports, pairings |
| 1.2 | ClassFieldTheory §13.1 | yes | yes | `rayClassField`, Galois group = ray class group, real places in the modulus |
| 1.2 | AdelicAlgebraicGroups §4.2 | yes | yes | strong approximation, simply connected case |
| 1.3 | LocallyAnalyticDistributions §§1.3, 3.1 | yes | yes | multiplication by a character; Mellin series of measures |
| 2.1 | ArithmeticLocallySymmetricSpaces §§ALS.1.4, ALS.3.3, ALS.3.9 | yes | yes | derived Hecke action |
| 2.1 | LocallyAnalyticDistributions §§4.1–4.2; CompactOperators §§3.4, 4.3 | yes | yes | Banach modules, Fredholm determinants, slope projectors |
| 2.1 | PadicFamilies §§2a.15–2a.17 | yes | yes | spectral variety of a complex; eigenmodule sheaf |
| 2.2 | LocallyAnalyticDistributions §§1.3, 3.3, 4.1–4.2 | yes | yes | Mellin transform of distributions |
| 2.4 | LocallyAnalyticDistributions §§2.1–2.3, 3.3 | yes | yes | order, uniqueness |
| 2.4 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes | yes | local Gauss sum, compared in N02 |
| 2.5 | PadicFamilies §§2a.8–2a.14, 2a.17 | yes | yes | eigenvariety from Hecke and slope data |
| 2.5 | AutomorphicGaloisRepresentationsPartII §§AG2.2.3, AG2.4.1, AG2.5.2–AG2.5.3 | yes | partly | CM and existence statements; base change from F not among them (R01) |
| 2.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | no zeros of `L^S(s,π₁×π₂)` on Re(s) ≥ 1 |
| 2.6 | LocallyAnalyticDistributions §3.3 | yes | yes | Mellin transform |

- Source locators checked against the text: 58 (BDW 33, DJR 13, GR 9, BDGJW 1, JST 1, Geng 1); all at the cited number.
- Library declarations opened: `Matrix.fromBlocks_multiply` (Mathlib, Data/Matrix/Block). A search of the pinned Mathlib and Tau Ceti for cuspidal automorphic representations and Shalika models finds no carrier, as the module docstring says.
- Cross-roadmap citations resolved on main: 21 groups, 49 section ids, all present; one group does not supply an input (R01).
- Dependency check: `depcheck: 51 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with no message; its one signature equals the block identity of §0.1, with no binder lost. No headline is statable at the pins, so no probe statement was written.
- Automatic checks: one form hit (N01); nothing else failed.
- No change outside the roadmap folder.

- Downstream use: BDW Theorem 6.23 (§2.4), 11 clauses: π cuspidal cohomological with Shalika model → §0.1, AutomorphicFormsOnReductiveGroups §4.2; spherical Shalika refinement → §1.1; non-Q-critical → §2.1; `L_p(π̃)` → §§2.2, 2.4; `Γ_p`, `χ_cyc` → §1.2, ClassFieldTheory §13.1; `τ(χ_f)`, A → §2.4, AutomorphicLFunctionsAndLocalFactors §AL.1.3.4; `E_v` → §§1.1, 2.3; `e_∞` → §0.3; `L^(p)` → AutomorphicLFunctionsAndLocalFactors §AL.2.4.1; `Ω_π^ε` → §0.3; growth → LocallyAnalyticDistributions §§2.1–2.3.
- Downstream use: BDW Theorems 8.11 and 8.21 (§§2.5–2.6), 8 clauses: eigenvariety → PadicFamilies §§2a.8–2a.17; strongly non-Q-critical → §2.1; H-regular, Deligne-critical value → §2.5; Shalika new vectors, Hypothesis 8.6 → §2.5; `ρ_π` and the pseudocharacter → §2.5, AutomorphicGaloisRepresentationsPartII §AG2.4.1; compatibility at Shalika points → §AG2.5.3 and a base change with no provider cited (R01); specialisation and `c_y^ε` → §2.6; boundary nonvanishing → AutomorphicLFunctionsAndLocalFactors §AL.3.6.3.
- Downstream use: DJR Theorem B (§1.3), 5 clauses: Q-ordinary spherical refinement → §1.1; evaluations and trace identity → §1.2; Manin relation → §1.3; bounded measure → LocallyAnalyticDistributions §3.1; interpolation → §§0.2–0.3, 1.1.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, PadicFamilies, ModularSymbolsPadicLFunctions, and also AutomorphicPadicLFunctionsPartII and OverconvergentAutomorphicForms; nothing shared (the case n = 1, F = ℚ of §2.4 specialises to the small-slope theorem of ModularSymbolsPadicLFunctions, which stays its owner; no roadmap on main states Shalika models, Friedberg–Jacquet integrals for GL₂ₙ or parahoric overconvergent cohomology; the open pull requests were searched by vocabulary only, and none drops a cited id).

Source independence: 12 passages compared with 5 sources (BDW, DJR, GR, BDGJW, JST), none shared beyond formulas and standard names; largest share BDW, about 35 of 62 locators; contents compared with BDW: independent (§2.2 draws on BDW §§4, 5.2 and 6.1–6.4, §2.3 on §5.4, §2.5 on §§7 and 8.1–8.3; the order of §§2.4–2.6 is forced by their `*Needs:*` lines). FJ and JS were not read.

Research link: the targets are the theorems of Grobner–Raghuram (2014), Dimitrov–Januszewski–Raghuram (2020) and Barrera Salazar–Dimitrov–Williams (2026) on critical values and p-adic L-functions for GL₂ₙ with Shalika models, continued by Barrera Salazar–Dimitrov–Graham–Jorza–Williams (2025); from the sources read.

Scope: mainstream mathematics — number theory; headline targets in Amer. J. Math. 136 (2014) and Compos. Math. 156 (2020), both read in BDW's bibliography, and Adv. Math. 486 (2026) and J. Assoc. Math. Res. 3 (2025), both verified through Crossref; no cited author is the pull request's author; built on roadmaps on main.

## Not verifiable

- FJ (Friedberg–Jacquet, *Linear periods*), Propositions 2.3, 3.1, 3.2: text not read; checked through GR Propositions 3.1.5 and 3.3.1, DJR Proposition 3.3 and BDW §2.6.
- JS (Jacquet–Shalika, *Exterior square L-functions*), Theorem 1, p. 213: book chapter, not readable; checked through GR Theorem 3.1.1 and DJR Theorem 4.1.
- Chen–Sun; Sun, Duke 2019, Theorems 5.1 and 5.5; Barrera Salazar–Williams, Theorem 4.4 and Remark 4.6; Chenevier 2004, Lemma 7.1.1; Bellaïche–Chenevier, Lemmas 4.3.7, 7.8.14, 7.8.17 and Proposition 7.8.19; Jacquet–Shalika 1976: not read; each number is the one BDW or GR cites for the same use.
- Jacquet–Rallis §6.1 and Nien: not opened.
- Published page numbers of GR and DJR: only the arXiv versions were read.

## Source issues

- **Misprint** in BDW at equation (2.15), printed p. 15: the source says the test-vector integral carries the factor `χ_v(ϖ_v)` to the power `+nδ_v`; it should be the power `−nδ_v`, as the substitution by `ϖ_v^(−δ_v)` and its own Definition 5.19 give; affects nothing.
- **Misprint** in BDW at Remarks 6.24, printed p. 46: the source says the theorem also holds under the weaker Conditions 2.8′ when every character is ramified; it should be Conditions 2.8, since 2.8′ is the stronger set under which the theorem is stated; affects nothing.
- **Misprint** in BDW at Proposition 5.20, printed p. 34: the source labels both parts of the proposition (i); it should be (i) and (ii), as its proof and later citations use; affects nothing.
- **Misprint** in BDW at Lemma 7.24, printed p. 54: the source says the family representation takes values in GL₂; it should be GL₂ₙ, as its proof constructs; affects nothing.

## For the human reviewers

- The archimedean factor of §2.4 rests, through BDW Theorem 5.17, on Jiang–Sun–Tian (arXiv:1909.03476) and Geng (arXiv:2501.11917), which the README cites as arXiv preprints; a Crossref search found no published record of the first.
