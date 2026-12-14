# Review of ClassicalGroups (pull request #6060 at abb8baf)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 408 changed lines since `d091f12`. The new §3.6 and §§4.4–4.8, their Checks, their *Needs:* lines and supplier citations, the 21 new declarations of `Suggested.lean`, the dependency check, the elaboration and the pull request's text were checked; every statement and Check was recomputed in small cases and none is false, so the folder is accepted with no finding. There are seven small corrections (three on the new text, two on the description, two on untouched text) and three format notes, none blocking. Stanley's *Enumerative Combinatorics* vol. 2 could not be read, so its locators rest on second-hand agreement only; that is flagged for the human reviewers.

## C01 — §4.7 takes "the class in `Ξₙ`" of a torus character that need not be a polynomial.

§4.7 defines `Ξₙ` as a quotient of the symmetric polynomials, then says the class of ρ "is the class of the torus character of any rational representation of `GL n ℂ` restricting to ρ" (line 965). The torus character of a rational representation is a Laurent polynomial: for n = 2 and ρ trivial, `det⁻¹` restricts to ρ and has torus character `(t₁t₂)⁻¹`, which has no class in `Λ₂/(e₂ − 1)` as defined. Either say "any polynomial representation restricting to ρ" (one always exists, a sum of Schur modules), or say that the class is that of `eₙᵐ` times the torus character for m large, which does not depend on m because `[eₙ] = 1`.

## C02 — The *Needs:* line of §4.5 cites a finite-group orthogonality lemma that cannot be applied to `GL n ℂ`.

Mathlib's `FDRep.scalar_product_char_eq_finrank_equivariant` (`Mathlib/RepresentationTheory/Character.lean`) is stated under `[Fintype G] [Invertible (Nat.card G : k)]` and its left side is a sum over the group, so an implementer cannot use it for the multiplicity in §4.5 (line 926; it is repeated in the *From Mathlib* list, line 1961). The other items of the line already give the statement: complete reducibility (§0.4), the classification (§3.3), the character identity (§§4.2–4.3) and the independence of the Schur polynomials of height at most n (`TauCeti.schurPolyBasis`). Dropping the lemma from both places repairs it.

## C03 — Four new declarations of `Suggested.lean` put two carriers in one universe, so the character of a composite cannot be applied to a Schur module.

`character_comp_matrixHom_diagGL`, `IsRationalRep.comp_matrixHom` and `IsPolynomialRep.comp_matrixHom` take `{W U : Type u}`, and `IsRationalSLRep.nonempty_equiv_of_character_diagSL_eq` takes `{W W' : Type u}` (lines 151, 159, 176, 252). The carrier of `TauCeti.schurFunctor N μ` lies in `Type`, so applying the composite formula to it, with W in `Type u`, fails with a type mismatch ("of sort `Type` but is expected … of sort `Type u`"); the pinned analogue `TauCeti.IsRationalRep.nonempty_equiv_of_forall_character_diagGL_eq` keeps its two carriers in separate universes. A second universe variable for U and W' repairs it. Once it is in place, `character_schurFunctor_comp_matrixHom_diagGL` follows from `character_comp_matrixHom_diagGL` and `schur_character` in one line (a rewrite and an `exact`; checked with W in `Type`), so it could be marked as the corollary §4.4 says it is.

## C04 — The description does not say that ClassicalGroups gains a supplier.

The bullet for this folder lists the new sections "from EC2 Appendix 2" but not that §4.4 and §4.8 now rest on SymmetricFunctions §§4.4–4.5, a roadmap this folder did not consume before (the new subsection `### From TauCetiRoadmap.SymmetricFunctions`). A clause would do: "…; §4.4 and §4.8 consume SymmetricFunctions §4.4 (plethysm by monomials) and §4.5 (Littlewood's identity)".

## C05 — Another open pull request edits the same README and the two heads conflict, with no order stated.

Pull request #3027 (at `bc61eb1`) also changes `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/README.md`; merging the two heads reports a content conflict in that file. The one conflicting hunk is the ownership sentence of the scope section (line 1892 here): this head appends "It also owns … (§§4.4–4.8)" to it, and the other inserts "the Capelli identity and the quantum minors of `u + E` (§§6.6a–6.6b)" into it. The two change different targets, so either order works and the resolution keeps both insertions; the description should say which is rebased on the other.

## C06 — Untouched text: README §0.4 (lines 183–194) does not name the pinned theorem that proves it, and describes its route as not chosen.

`TauCeti.IsRationalRep.isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/ClassicalGroups/Unitary/Trick.lean`) proves complete reducibility of rational representations of `GL n ℂ` at the pin, by restriction to `U(n)`; the new §3.6 and the *From Tau Ceti* list cite it. §0.4 still has no `*In Tau Ceti:*` line and says that the unitarian trick "is not the chosen route". For a separate pull request: add the line, and reword the parenthesis.

## C07 — Untouched text: the *From Tau Ceti* list and §4.2 point to three names and one file that the pin does not have.

`TauCeti.char_weylFDRepOfShape_diagramOf_diagonal_eq_sum_spechtChar` (lines 854, 2045), `TauCeti.char_weylFDRepOfShape_diagonal_of_colLen_le_one` and `…_of_rowLen_le_one` (lines 2041–2042) occur nowhere at the pin; `TauCeti.char_weylFDRepOfShape_ofPartition_diagonal_eq_sum_spechtChar` (`WeylModule/SchurWeyl.lean`) appears to be the first under another name. `TauCeti.char_tensorPowerRep` is in `TensorPower/Basic.lean`, not `TensorPower.lean` (lines 2014, 2031). For a separate pull request.

## N01 — None of the 21 new Lean names appears in the README.

The older sections name their formal statements (`schur_character` in §4.2, `rationalRep_isSemisimple` in §0.4); §3.6 and §§4.4–4.8 name none, so a prose target cannot be matched to its declaration. One name per section would do (for instance `character_comp_matrixHom_diagGL` in §4.4, `finrank_hom_schurFunctor_symmetricPower_modelRep` in §4.8).

## N02 — The `### Dependencies` paragraphs of Layers 3 and 4 do not mention the new sections.

Layer 4's (line 1027) could add that §§4.4 and 4.8 use SymmetricFunctions §§4.4–4.5, and Layer 3's that §3.6 uses the extension from `SLₙ` to `GLₙ`.

## N03 — The docstring of `IsRationalSLRep.nonempty_equiv_of_character_diagSL_eq` promises more than the statement.

It is headed "exists, is unique and determines the representation" (`Suggested.lean` line 249); the statement is only the last of the three.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §3.6 scalar law, `apply_scalar_of_mem_homogeneousComponent` | n = 0; GL₂, std ⊕ det⁻¹, z = 2 | n=0: only degree 0, `z⁰ = 1` / scalar is 1; degrees 1, −2: 2 and `2⁻² = 1/4` | holds; no rationality needed | none |
| §3.6 homogeneous decomposition | V ⊗ V for GL₂ | weights (2,0), (1,1)×2, (0,2) all of sum 2 / one component of dimension 4 | holds | none |
| §3.6 `SLₙ` semisimple, `IsRationalSLRep.isSemisimpleRepresentation` | n = 0, 1; SL₂ `Sym²V ⊗ V`; infinite-dimensional W | n ≤ 1: trivial group; 3·2 = 4 + 2; `IsRationalSLRep` forces `Module.Finite` (basis indexed by `Fin (finrank)`) | holds; not at the pin | none |
| §4.4 composite character, `character_comp_matrixHom_diagGL` | std GL₂ then Sym²; trivial on ℂ² then Sym²; ψ = det | `h₂(2,3) = 4+6+9 = 19`; `h₂(1,1) = 3` (not `h₂(1) = 1`); `∏_j t^(aʲ)` | holds; `matrixHom ρ b (diag t) = diag(t^(aʲ))` on weight vectors | C03 |
| §4.4 plethystic form | F = `x₁+x₂`, G = `h₂` | `h₂[x₁+x₂] = h₂(x₁,x₂)`; G fixed by its N-variable image since `F(1ⁿ) = N` | holds; uses SymmetricFunctions §4.4 | none |
| §4.5, `finrank_hom_schurFunctor` | n = 0; n = 1, `2x²`; height > n | n=0: `c_∅ = dim V` / Hom dimension `dim V`; `2x² = 2s_(2) + 5s_(1,1)` in one variable, excluded by the height bound; tall μ: 0 / 0 | holds | C02 |
| §4.6, `charpoly_eq_finprod`, `character_eq_finsum` | `[[1,1],[0,1]]` on Sym²; `[[0,1],[1,0]]` on V⊗V and Λ²V; n = 0 | `(X−1)³`, trace 3; θ = (1,−1): 1 − 2 + 1 = 0 = `(tr g)²`; −1 = det g; n=0: `(X−1)^(dim W)` both sides | holds; weight multiplicities are symmetric, so the order of θ is immaterial | none |
| §4.7 `Ξₙ` and its basis, `exists_basis_xi` | n = 0, 1, 2 | n=0: `Ξ₀ = ℂ` but no shape has < 0 rows, so `n ≠ 0` is needed and present; n=1: `ℂ[x]/(x−1) = ℂ`, basis `[s_∅]`; n=2: `[s_(1,1)] = [e₂] = [1]`, `[s_(2,1)] = [e₂s₁] = [s₁]` | holds | none |
| §4.7 vanishing on `t₁⋯tₙ = 1` implies membership | n = 1, general n | `eₙ − 1` irreducible, quotient by it symmetric because `Λₙ` is a domain | holds | none |
| §4.7 class of the character | trivial ρ of SL₂, extension `det⁻¹` | torus character `(t₁t₂)⁻¹`, not in `Λ₂` | clause undefined as written | C01 |
| §4.7, `IsRationalSLRep.nonempty_equiv_of_character_diagSL_eq` | n = 0, 1; SL₂ `Sym^m` | trivial group: equal characters = equal dimensions; `h_m(t,t⁻¹) = t^m + ⋯ + t^(−m)` | holds | C03, N03 |
| §4.8, `finrank_hom_schurFunctor_symmetricPower_modelRep` | n = 0, 1, 2, 4; d = 1, 2, 3 | d=2: shapes with `\|μ\|+c(μ) = 4` are (2), (2,1), (1,1,1), (2,2), (1⁴) and no other; n=4: 10+20+4+20+1 = 55 = `dim Sym²(ℂ¹⁰)`; (3): 3+3 = 6, d = 3; n=1: `2d = d+d`; n=0: 1 iff d = 0 on both sides; n=2, (2,2): `Sym²(Λ²V) = det²` | holds; `hμ` needed (tall μ gives 0 / possibly 1) | none |
| §4.8 route | μ = (2,1), (3) | unique even-column ν with μ/ν a horizontal strip: (1,1), ∅; `i = c(μ)`, `2j = \|μ\| − c(μ)`, so `2d = \|μ\| + c(μ)` | holds; uses SymmetricFunctions §4.5 and the pinned Pieri rule | none |
| §4.8 negative weights | `t⁻¹` for n = 1 | `Sym^d U` has character `t^d`, d ≥ 0 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4 | SymmetricFunctions §4.4 | yes (on `main` and at this head, text unchanged by this pull request) | yes: `f[P]` for an alphabet of monomials with nonnegative multiplicities is evaluation at the repeated letters, and `f[g]` in d variables is `f[P]` for P the specialization of g | none |
| §4.8 | SymmetricFunctions §4.5 | yes (on `main` and at this head, text unchanged) | yes: `Σ s_λ = Ω[e₂]` over λ whose conjugate has even parts, and its d-variable form `∏_(i<j) (1 − x_i x_j)⁻¹` | none |

- Record: against the README at `d091f12` no heading, layer, item or Check is removed and no id changes; the three deleted lines are lines extended at their ends. `Suggested.lean` removes no declaration.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`), 16: `TauCeti.IsRationalSLRep` and `.finite`, `TauCeti.IsRationalRep`, `TauCeti.IsPolynomialRep`, `TauCeti.IsRationalRep.isSemisimpleRepresentation`, `TauCeti.IsRationalRep.nonempty_equiv_of_forall_character_diagGL_eq`, `TauCeti.IsRationalRep.isInternal_weightSpace`, `TauCeti.weightSpace`, `Representation.extendToGL`, `TauCeti.char_symPowerRep_diagonal`, `TauCeti.char_extPowerRep_diagonal`, `TauCeti.hsymm_mul_diagramSchurPoly`, `TauCeti.isSymmetric_diagramSchurPoly`, `TauCeti.schurFunctor`; Mathlib `FDRep.scalar_product_char_eq_finrank_equivariant`, `Representation.prod`. No pinned file mentions plethysm, as the module docstring says; the pin has no semisimplicity theorem for `IsRationalSLRep` and none of the other new statements.
- Cross-roadmap citations resolved: 2 (table). SymmetricFunctions §6.4 at this head names ClassicalGroups §4.4 for a second proof, outside its *Needs:* line; §4.4 here rests on SymmetricFunctions §4.4 only, so no loop of sections.
- Dependency check output: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`. Changes outside the folder all lie in folders named as the pull request's own; the family index is unchanged.
- Elaboration of `Suggested.lean`: 26 `declaration uses sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp` with the new definitions unfolded, `infer_instance`) on the 15 new theorems: none closes. Elaborated types of the new declarations compared with the README statements: no binder lost; the only difference from the prose is the shared universe of C03.
- Headlines of the change: the composite character and the model multiplicity are stated; the plethystic form is named in the module docstring as not statable, correctly.
- Source locators checked against a text: 0 (see Not verifiable). Of the seeded sample only §3.6 and §4.7 lie in changed text. Second-hand: the nine files of the Axiom formalization named on the *Source:* lines exist at commit `21382f1`, and their headers and tags give the same numbers and pages (A2.3, A2.4 (III), A2.5 fourth part, (A2.153), (A2.159), pp. 441–448).
- Automatic checks: all passed. Pull request text: the bullet for this folder agrees with the head apart from C04 and C05.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; nothing shared with the new sections. Plethysm and Littlewood's identities are owned by SymmetricFunctions (Layer 4) and cited, not restated; no roadmap on `main` or in an open pull request states `SLₙ` complete reducibility, composites of rational representations, `Ξₙ` or the model `S(V ⊕ Λ²V)`.

Source independence: changed passages only; 6 passages compared with 1 source (the headers of the Axiom files for §§3.6, 4.4, 4.5, 4.7, the only readable text), none shared; Stanley's EC2, which carries every locator of the changed passages (8 of the README's 54 named-source citations; Molev has the largest share, 26), could not be read; no layer added, removed or reordered, so contents not compared.

Research link: the new sections state the character theory of `GLₙ(ℂ)` of Stanley (1999), Appendix 2 to Chapter 7: characters of composites as plethysm, which SymmetricFunctions §6.4 uses for Schur positivity of plethysm, and the model `S(V ⊕ Λ²V)`. Rests on the README's References and on SymmetricFunctions' README.

## Not verifiable

- Stanley, *Enumerative Combinatorics* vol. 2, Appendix 2 to Chapter 7 (Proposition A2.3, Theorem A2.4(III), Theorem A2.5(d), (A2.153), (A2.159), pp. 441–449), cited in §§3.6 and 4.4–4.8: no legal copy; not in the sources cache and not on the author's page.
- §4.8's "p. 448, where it is stated without proof": no second-hand witness either, since the Axiom formalization has no file for it.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's EC2 carries every locator of the changed passages and could not be read; wording and locators of §§3.6 and 4.4–4.8 were compared only with the Axiom files' headers.
- Licence: the *Source:* lines and References cite file paths of `AxiomMath/EnumerativeCombinatorics` at `21382f1` (its `LICENSE` is Apache-2.0). Of 15 new Lean names none equals an Axiom name; two share a stem (`isInternal_homogeneousComponent`, `exists_basis_xi`).
