# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1039 changed lines since `c5393aa`. Every passage the change adds or alters was read and recomputed: the identification of the semi-invariant polynomials with the induced module and of their contravariant dual with the Weyl module (1.1, 1.2 (f), (g)), the representation over `ℂ` (1.3 (g)), the uniqueness of the contravariant form and the Weyl lattice (2.1 (b), (f)), the proof routes of 2.4, 3.4 (d), 4.4 and 5.3, the lists that 7.1 and 7.9 have become, and the closing sections; the supplier sections and library declarations they cite were opened. Accepted with no finding; one small correction (two links from a roadmap on `main` break when the headings of 1.1 and 1.2 change) and five format notes, none blocking. Left to the human reviewers: the decision on Weyl and dual Weyl modules was applied, and Green (1955) could not be read.

## C01 — The new headings of 1.1 and 1.2 break the two links that ModularSchurWeyl on `main` makes to them

A reader of ModularSchurWeyl who follows its links to this roadmap lands at the top of the README once this change merges. `TauCetiRoadmap/ModularSchurWeyl/README.md` on `main` (line 420, under "From IntegralRepresentationsOfGeneralLinearGroups") links to `#11-the-polynomial-model` and `#12-a-basis-of-products-of-minors-over-every-ring-and-its-character`. The head retitles the two sections "1.1 The dual Weyl and Weyl modules in the polynomial model" and "1.2 Bases of products of minors over every ring, the character, and the induced module", so both anchors disappear; the README has no `<a id=…>` line. The numbers and subjects are unchanged, and what ModularSchurWeyl takes from them (§§1.1–1.2, §1.2 (d) with further full-height columns) is still stated there.

The smallest repair: before each of the two headings, a line `<a id="11-the-polynomial-model"></a>`, respectively `<a id="12-a-basis-of-products-of-minors-over-every-ring-and-its-character"></a>`, followed by a blank line.

## N01 — The Conventions say that the derivation of 1.3 (g) cites "only earlier sections and other roadmaps", but it cites library declarations

In the *Labels* bullet (lines 85–89) 1.3 (g) is listed among the statements that are "a consequence of a theorem of another roadmap", with a route "citing only earlier sections and other roadmaps". The route of 1.3 (g) (lines 415–429) uses 1.3 (a), (b), (d) and Tau Ceti declarations only, and the closing section says that 1.3 (g) names RepresentationTheory/ClassicalGroups §3.3 for the notation `V_ν`. "other roadmaps and the library" in the bullet, or 1.3 (g) moved to the list of the sentence that follows, would agree with the route.

## N02 — Untouched text: in the standard-terms paragraph of 6.2, "the preimage of the upper triangular matrices" can be read as describing `I₁`

Carried, unchanged (README, 6.2, line 1631): the phrase belongs to the Iwahori subgroup, while `I₁` is the preimage of the upper unitriangular matrices (6.1 (a)). A parenthesis right after "Iwahori subgroup" would remove the ambiguity. For a separate pull request.

## N03 — Untouched text: the Origin of 7.4 gives Carter's identity without a proposition or page

Carried, unchanged (README, 7.4, line 2027): `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` is attributed to "Carter (1985)" with no number. For a separate pull request.

## N04 — Untouched text: three sentences describe Tau Ceti's main branch beyond the pin

Carried, unchanged (README, lines 370, 710 and 1895, in 1.2, 2.3 and 6.8): "On Tau Ceti's main branch, later than the revision pinned here". Restate them as `*In Tau Ceti:*` lines once the pin has the declarations. For a separate pull request.

## N05 — The *Needs:* line of 5.3 omits 5.2, which the remark of 5.2 says the method of 5.3 uses

Carried: the remark of 5.2 reads "the lift itself is used in 5.4 and in the method line of 5.3", and the *Needs:* line of 5.3 (line 1489) lists "4.2, 4.3, 4.4" and the FiniteReductiveGroups sections, where the README on `main` has "4.2, 4.3, 4.4, 5.1 (a), 5.2". The line is right as the needs of the *Proof route*. If the method of the formal proof is meant to be covered too, "5.2 (a) (method of the formal proof only)" would say so.

## Previous findings

The previous report (of `803f4cc`) had no finding and no small correction; its format notes are accounted for here.

- N01 — not repaired: "the pro-unipotent radical of the Iwahori subgroup at the barycentre of the standard alcove, the preimage of the upper triangular matrices"; untouched text, carried as N02.
- N02 — not repaired: "(Carter (1985);" with no proposition or page; untouched text, carried as N03.
- N03 — not repaired: "On Tau Ceti's main branch, later than the revision pinned here" at three places; untouched text, carried as N04.
- N04 — not repaired: "*Needs:* 4.2, 4.3, 4.4; FiniteReductiveGroups §5.2 …"; carried as N05.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 1.1 (c), 1.2 (g): `f ↦ det(g)^{−e}·f(g^{−ᵀ})` maps `∇_R(κ)` onto `Ind_{B⁻}^G(R_{λ_κ+e})`, equivariantly | `GL_1`, `κ` empty; `GL_2`, `κ(1) = 1`, `e = 0, −1`; general `b ∈ B⁻` | `1 ↦ g^{−e}`, `a` acts by `a^e`; `y_{0,0}, y_{1,0} ↦ d/det, −b/det`, torus weights `(1,0), (0,1)`; for `e = −1`: `(0,−1), (−1,0)`; `F(gb) = ∏ b_ii^{−(λ_i+e)}F(g)` | agrees; `B⁺` would give `0` since `(1,0)`, `(0,−1)` are not antidominant |
| 1.1 (c): `∇_R(κ)` for `GL_2`, `κ(1) = k` is the dual Weyl module | `a·y_{b,0} = Σ_c a(c,b)·y_{c,0}` | polynomials of degree `k` in the first column = `Sym^k` of the standard representation, highest vector `y_{0,0}^k` of weight `(k,0)` | `H⁰(kε_1) = S^k(V)`, agrees |
| 1.1 (b): every dominant `ν` named once | `κ(h) = ν_{h−1} − ν_h`, `e = ν_{N−1}` | `λ_κ(i) = Σ_{h=i+1}^{N−1}(ν_{h−1} − ν_h) = ν_i − ν_{N−1}` | agrees |
| 1.1 (e): action on `W_R(κ)`, `v⁺_κ` | `(g·φ)(f) = φ(f(g·))`; `ev_y`; diagonal `t`, upper unitriangular `u` | `g·(h·φ) = (gh)·φ`; `g·ev_y = ev_{gy}`; `t·v⁺ = t^{λ_κ}v⁺`; `u·v⁺ = v⁺` | left action; highest weight vector of weight `λ_κ` |
| 1.1 (g): kernel, form, `P_κ` | `x = y_p`; contravariance | `K_κ(gx, y) = v_κ(yᵀgx) = K_κ(x, gᵀy)`; `K_κ(y_p, y_p) = 1`; `P_κ(v⁺) = K_κ(y_p, ·) = v_κ` | agrees |
| 1.1 (i): hook number | `(k)`; `(1,1)`; `(2,1)` | Fock norms `k!`; `2`; `2! + 1 = 3` / hook products `k!`; `2`; `3` | agrees |
| 1.2 (c), (f): character for the semistandard family | `M = 2`, `l = (1, 0)` | `(u_0 + u_1)(u_1 − u_0)` / `det[[1, u_0²],[1, u_1²]] = u_1² − u_0²` | agrees |
| 1.2 (f) route: leading monomials | minor on rows `I(0) < ⋯`, initial columns, row-by-row lexicographic order | leading monomial `∏ y_{I(s),s}`, coefficient `1`; exponents in column `s` = multiset of row `s` of `T` | distinct for distinct semistandard `T` |
| 1.3 (d), (g) | `N = 2`, `κ(1) = 1` | `tr = x_0 + x_1`; times `x_1 − x_0` / `x_1² − x_0²`; character `s_{(1,0)}` | agrees with `TauCeti.diagramSchurPoly_mul_alternant` (`s_μ·a_δ = a_{μ+δ}`) |
| 2.1 (b) uniqueness | `x = (ut)ᵀ`, `z = β` | `B(ev_x, ev_z) = f(xᵀz)`; `f(utβ) = t^{λ}f(y_p)`; `v_κ(utβ) = ∏_h(t_0⋯t_{h−1})^{κ(h)} = t^{λ}` | `f = v_κ`, form unique |
| 2.1 (f): `P_κ(W_ℤ(κ)) = Δ_ℤ(λ)`, dual of `∇_ℤ(κ)` | `N = 2`, `κ(1) = 2`; `N = 3`, `λ = (2,1,0)`; `𝔽_2` | `G = diag(1,2,1)`, image `u², 2uw, w²`, index `2`; `ι` = identity plus the row `(1, −1)` from `Δ_{12}y_0 = Δ_{02}y_1 − Δ_{01}y_2`, block `[[2,−1],[−1,2]]`, `det = 3`; over `𝔽_2`: `dim W = 3`, image `⟨u², w²⟩` | agrees; `S_κ([[1,t],[0,1]])` columns `e_0`, `2te_0 + e_1`, `t²e_0 + te_1 + e_2` = `exp(tE)` on `v, Fv, F^{(2)}v` |
| 2.1 (f) route: adjoint of `E_{ab}^{(k)}`, the space `S` | `z = 1 + T·e_{ba}`, `zᵀ = 1 + T·e_{ab}`; `N = 2`, `κ(1) = 2`, `𝔽_2` | adjoint is `E_{ba}^{(k)}`; `E_{01}^{(1)}(a·uw + b·w²) = a·u² + 2b·uw`, `E_{01}^{(2)} = b·u²`, so `a = b = 0` | vectors killed by the raising operators: the line of `u²`; `S = 0` |
| 2.4 (c) route | sesquilinearity in `a, c, b, ℓ̃`; dimension `1` | `∫ conj(m_{c,ℓ̃})·m_{a,b} = d^{−1}⟨a,c⟩⟨ℓ̃,b⟩`; `d = 1`: `l·c·ā·b·g` on both sides | agrees |
| 2.4 (f) | `diag(x)·y_p` | `= y_p·diag(x∘p^{−1})`, weight `∏_a x_a^{λ_κ(p(a))}` | agrees |
| 3.4 (d) interlacing | general `i < N_τ` | `λ_κ(i) − λ_{κ₀}(i) − κ′(N) = γ(i+1)`; `λ_{κ₀}(i) + κ′(N) − λ_κ(i+1) = κ′(i+1)` | both `≥ 0` |
| 4.4 route, step (2) | `n = 1` | `C_η|_{GL_1} = −θ̃ = −R_{T_{(1)}}(θ̃)`; `τ_{X−x} = θ_x` | agrees with 5.3 (c) |
| 5.3 (b) route | `q = 2`, `c = X² + X + 1`; general | `ψ_2(2)/(4 − 1) = 1`; index `ψ_r/∏ψ_{d_i}` (the powers of `q` cancel: `(r² − Σd_i²)/2` on both sides); `Ξ_c(1)²/|GL_r| ≥ q^{−r}∏(1 − q^{−i})` | agrees |
| 7.1 (a)–(d), 7.9 (a), (b) as lists | each item of the README at the merge base | 7.1 (a) → 1.3 (g); (b) → 2.1 (b), 2.3 (a), (c), 2.4 (d), (f); (c) → 1.1 (c), (e), 1.2 (g), 2.1 (f); (d) → 1.1 (i); 7.9 (a) → 3.4 (d); (b) → 3.4, In standard terms | every statement of the base is stated in full at the place named |

Downstream use: the values of algebraic modular forms lie in the Weyl module `ρ_{κ,e}` with its lattice and norm, 4 clauses: representation → 1.1 (f), 1.3 (g); lattice → 1.1 (e), 2.1 (f); norm → 1.1 (g), 2.1 (b); unitary invariance → 2.3 (c), (d).

- Source locators checked against the text: 1 (Molev, arXiv math/0211289v2, the multiplicity-free restriction `gl_n ↓ gl_{n−1}`, Molev line 181, for the Origin of 3.4); the other sources of the changed passages could not be read (below). Of the seeded sample, 1.3, 2.1, 2.2, 2.3, 2.5, 3.1, 3.2 and 3.4 fall in changed text and were checked as above; 4.2, 4.3, 5.1, 6.1, 6.3, 6.5 and 7.5 are untouched.
- Library declarations opened at the pinned Tau Ceti: 14 (`TauCeti.Comodule.induced`, with the convention `F(hg) = h·F(g)` and right translation in its module docstring; `TauCeti.DominantWeight`; `TauCeti.rationalWeylRep`, `isIrreducible_rationalWeylRep`, `char_rationalWeylRep`; `char_weylRepOfShape_diagonal_eq_eval_diagramSchurPoly`; `weightSpace_rationalWeylRep_self_ne_bot`, `sum_le_sum_of_weightSpace_rationalWeylRep_ne_bot`; `IsRationalRep.nonempty_equiv_of_forall_character_diagGL_eq`, `IsRationalRep.isIrreducible_comp_toUnits_iff`; `diagramSchurPoly`, `diagramSchurPoly_mul_alternant`; `BoundedSSYT`; `ContRepresentation.schur_orthogonality_self`), and the three files named under "What the library already provides" for the complementary minors, virtual characters and hook lengths.
- Cross-roadmap citations resolved on `main` (at `f5d7192`): ReductiveGroups §1.1, §10B (`f(gb) = λ(b)^{−1}f(g)`, `Δ(λ) = ∇(−w₀λ)*`, `D_τΔ(λ) ≃ ∇(λ)`, the top-normalised contravariant form), §10D (Cartan inclusion), Layer 7c; IntegralWeylModulesOfGeneralLinearGroups Conventions (action `det(g)^{λ_{N−1}}·f(gᵗx)`, row operation, Fischer form conjugate-linear in the first argument), §§0.1, 0.3, 1.1, 3.1, 3.2 (b); RepresentationTheory/CompactGroups §§0.1, 2.2, 2.3, 3.1, 4.1, 6.2; RepresentationTheory/ClassicalGroups §§3.3, 4.2, 6.1; FiniteReductiveGroups §§5.2, 5.4 (b), (d), 5.6 (b), 5.11. All present and stating what is cited.
- Record against the merge base: 7 layers, none removed, retitled or added; four sections retitled under their numbers (1.1, 1.2, 1.3, 2.1; C01 for the anchors); no lettered statement of Layers 1–6 removed; 7.1 and 7.9 as in the last row of the table.
- Dependency check re-run: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changed outside the family's folders.
- Automatic checks: all passed in the worker's run. Elaboration of `Suggested.lean`: exit 0, no output; the file has the single import `Mathlib`, declares nothing (only its module docstring changed), so the `#check` comparison and the one-tactic probe have no object.
- The pull request's text: the row for this roadmap in the table of newly cited general roadmaps agrees with the *Needs:* lines of 2.4, 4.4 and 5.3; the bullet "Weyl and dual Weyl modules" of the reviewers' list describes 1.1, 1.2, 2.1 (f), 7.1 and 7.9 as they are at this head, and the three citing sections it names in sibling roadmaps were not re-read here.
- Overlap facts: no id this README cites is dropped by an open pull request; the open pull requests that conflict with this one do so in sibling folders; the two renamed anchors are C01.

Overlap check: read IntegralWeylModulesOfGeneralLinearGroups (main), FiniteReductiveGroups (main), GaloisRepresentationsOfUnitaryEigenforms (this pull request); owners of shared objects, all cited: the dual Weyl and Weyl lattices of one `GL_N` over integral domains and the Fischer norm of `v_λ`, IntegralWeylModulesOfGeneralLinearGroups Conventions, §§0.1, 3.1 (this roadmap states the several-place form over every commutative ring and says so); induced and Weyl modules over a field, ReductiveGroups §10B; Green's cuspidal characters and the characteristic map, FiniteReductiveGroups §§5.2, 5.4; Harish-Chandra induction, ReductiveGroups Layer 7c.

Source independence: changed passages only. 6 changed passages (1.1 (c), 1.1 (e), the routes of 1.2 (f), (g), 2.1 (f), the Origin of 3.4, the route of 5.3) compared with 1 literature source (Molev, arXiv math/0211289v2) and the supplier roadmaps they name; nothing shared with the source, and the supplier roadmaps are the project's own text. Largest share: Green (1955), 7 dated citations, not readable. The change adds, removes or reorders no layer, so the arrangement was not compared.
Research link: Layers 1–3 are the Weyl and dual Weyl modules of `GL_N` with their contravariant form (De Concini–Eisenbud–Procesi 1980; Akin–Buchsbaum–Weyman 1982; Jantzen 2003); Layers 4–7 tie to Green (1955), Shintani (1976), Casselman (1980) and Tadić (1986); it feeds the ShortGRH family's algebraic modular forms and Galois representations. Rests on the README's Summary and sources list.

## Not verifiable

- De Concini, Eisenbud and Procesi (1980), Akin, Buchsbaum and Weyman (1982), Jantzen (2003), Goodman and Wallach (2009), Howe (1995), Fulton and Harris (1991) (Origins of 1.2, 1.3, 2.1–2.5, 3.2, 3.4): journal articles and books with no legal open copy in the worker's sources; the statements adapted from them were checked by computation and against the supplier roadmaps, not against the texts.
- Green (1955), Trans. AMS 80 (Origins of 4.4, 5.3 and 7.3): no legal open copy known to the sources service.
- Carter (1985) (7.4): a book with no legal open copy; untouched by this change.

## Source issues

- none

## For the human reviewers

- Decision applied (the reviewers' list, second part): Weyl and dual Weyl modules are identified in 1.1, 1.2 (g) and 2.1 (f); the explicit model, bases and matrices stay as results; the former formulation is not restored.
- 7.1 (a)–(d) and 7.9 (a), (b) keep their letters and now name the statements of Layers 1–3 that carry their content (README lines 1933–1946, 2319–2321); 7.9 concerns branching, which the decision does not name word for word.
- Not tested: Green (1955), the literature source cited most (7 dated citations, Origins of 4.4, 5.3 and 7.3), could not be read; wording and arrangement were not compared with it.
