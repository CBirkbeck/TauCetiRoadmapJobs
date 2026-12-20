# Review of ClassicalGroups (pull request #6060 at 4610b53)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 420 changed lines since `04537b0`. The new §3.6 and §§4.4–4.8 with their Checks, *Needs:* lines and supplier citations, the 21 new declarations of `Suggested.lean`, the repairs of the seven small corrections and three format notes of the earlier review, the dependency and section checks, the elaboration and the pull request's text were checked; every statement and Check was recomputed in small cases and none is false, so the folder is accepted with no finding. All earlier remarks are repaired except the unstated order with another open pull request, which stays as the one small correction; there is one format note. Stanley's *Enumerative Combinatorics* vol. 2 could not be read, so its locators rest on second-hand agreement only; that is flagged for the human reviewers.

## C01 — Pull request #3027 changes the same README and its head conflicts with this one; no order is stated.

A reader of either pull request cannot tell which is rebased. Merging #3027 (at `5181fd7`) into this head reports a content conflict in `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/README.md`. Its change there is an earlier form of §§6.6a–6.6b, which `main` has since gained in another form and this head carries; #3027 conflicts with `main` in the same file as well, so the rebase is #3027's whichever merges first, and nothing in this folder needs to change. A sentence in the description would settle it: "#3027 also edits ClassicalGroups (§§6.6a–6.6b, now on `main`); it is rebased after this one".

## N01 — The *Needs:* line of §4.4 omits four pinned declarations its statement names.

§4.4 states the equivalences for `ρ.tensorPower d` and for the composites with `TauCeti.symPowerRep`, `TauCeti.extPowerRep` and `TauCeti.tensorPowerRep` (line 885), but its *Needs:* line lists only `Representation.symmetricPower` and `Representation.exteriorPower`. Adding `Representation.tensorPower` and the three standard power representations would complete it.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §3.6 scalar law, `apply_scalar_of_mem_homogeneousComponent` | GL₂, std ⊕ det⁻¹, z = 2; n = 0 | degrees 1 and −2: 2 and 2⁻² = 1/4; n = 0: only degree 0, scalar matrix is 1 / z⁰ = 1 | holds | none |
| §3.6 homogeneous decomposition | V ⊗ V for GL₂ | weights (2,0), (1,1) twice, (0,2), all of sum 2 / one component of dimension 4 | holds | none |
| §3.6 `SLₙ` semisimple | SL₁; SL₂, Sym²V ⊗ V | trivial group; 3·2 = 6 = 4 + 2 | holds; not proved at the pin | none |
| §4.4 `character_comp_matrixHom_diagGL` | std GL₂ then Sym²; trivial on ℂ² then Sym²; ψ = det; U infinite-dimensional | h₂(2,3) = 4+6+9 = 19; h₂(1,1) = 3; ∏_j t^(aʲ); both sides are the trace of one operator, since `ρ_b(diag t) = diag(t^(aʲ))` | holds without rationality | none |
| §4.4 Schur corollary | W in `Type u`, Schur carrier in `Type` | follows by one rewrite and `schur_character` (elaborated on a scratch copy, no error) | holds; universes now separate | none |
| §4.4 plethystic form | F = x₁+x₂, G = h₂ | h₂[x₁+x₂] = h₂(x₁,x₂); F has natural coefficients, so the monomial alphabet has repeated letters | holds by SymmetricFunctions §4.4 | none |
| §4.5 `finrank_hom_schurFunctor` | n = 1, 2x²; GL₂, V ⊗ V; n = 0 | 2x² = 2s_(2) + 5s_(1,1) in one variable, excluded by the height bound; s_(2) + s_(1,1); c_∅ = dim V | holds | none |
| §4.6 `charpoly_eq_finprod`, `character_eq_finsum` | [[1,1],[0,1]] on Sym²; [[0,1],[1,0]] on V⊗V, Λ²V | (X−1)³, trace 3 = h₂(1,1); θ = (1,−1): 1 − 2 + 1 = 0 = (tr g)²; −1 = det g | holds | none |
| §4.7 `Ξₙ`, `exists_basis_xi` | n = 1, 2; n = 0 | ℂ[x]/(x−1) = ℂ, basis [s_∅]; [s_(1,1)] = [e₂] = [1], [s_(2,1)] = [e₂s₁] = [s₁]; n = 0: no shape has < 0 rows but Ξ₀ = ℂ, excluded by `n ≠ 0` | holds | none |
| §4.7 class of the character | trivial ρ of SL₂ | polynomial extensions detᵐ, m ≥ 0: e₂ᵐ, class [1] for every m; det⁻¹ no longer admitted | holds as reworded | none |
| §4.7 `IsRationalSLRep.nonempty_equiv_of_character_diagSL_eq` | SL₁; SL₂, Sym^m | equal characters = equal dimensions; h_m(t,t⁻¹) = t^m + ⋯ + t^(−m), distinct for distinct m | holds | none |
| §4.8 `finrank_hom_schurFunctor_symmetricPower_modelRep` | d = 1, 2; n = 4, 1, 0 | shapes with \|μ\|+c(μ) = 4: (2), (2,1), (1³), (2,2), (1⁴) only ((3): 6, (3,1): 6, (2,1,1): 6); 10+20+4+20+1 = 55 = dim Sym²(ℂ¹⁰); n = 1: 2d = d+d; n = 0: 1 iff d = 0 both sides | holds | none |
| §4.8 route | μ = (2,1), (3) | even-column ν with μ/ν a horizontal strip: (1,1), ∅; i = c(μ) = 1, 3; 2j = \|μ\| − c(μ) = 2, 0 | holds by SymmetricFunctions §4.5 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4 | SymmetricFunctions §4.4 | yes, on `main` and at this head | yes: `f[P]` for nonnegative multiplicities is evaluation at repeated letters, and the d-variable specialization of `f[g]` is `f[P]` for P the specialization of g | none |
| §4.8 | SymmetricFunctions §4.5 | yes, on `main` and at this head | yes: `Σ s_λ = Ω[e₂]` over λ with even conjugate parts, and its d-variable form `∏_(i<j) (1 − x_i x_j)⁻¹` | none |

| Earlier remark | Passage at this head | Status |
|---|---|---|
| class of a non-polynomial torus character (§4.7) | "any polynomial representation of `GL n ℂ` restricting to ρ (one exists, a direct sum of Schur modules)" | repaired |
| finite-group orthogonality lemma in §4.5 | "*Needs:* §§0.4, 3.3, 4.2–4.3; `TauCeti.schurPolyBasis`."; also gone from the Mathlib list | repaired |
| shared universe in four declarations | `{W : Type u} {U : Type v}`, `{W' : Type v}`; corollary marked in its docstring | repaired |
| description silent on the new supplier | "§§4.4 and 4.8 consume SymmetricFunctions §§4.4–4.5 (a new supplier)" | repaired |
| order with #3027 | no sentence in the description | not repaired: C01 |
| §0.4 names no pinned theorem; three absent names and a file | `*In Tau Ceti:* TauCeti.IsRationalRep.isSemisimpleRepresentation`; names and file corrected (text now on `main`) | repaired |
| new Lean names absent from the README; Dependencies paragraphs; docstring of the `SLₙ` theorem | names given in §§3.6, 4.4–4.8; both paragraphs extended; docstring states only what is proved | repaired |

- Record: against the README at `04537b0` no heading, layer, item or Check is removed and no id changes; the five deleted README lines are lines that gained text, their old words kept. `Suggested.lean` removes no declaration (its sixth deleted line is `universe u`, now `universe u v`).
- Library declarations located at the pin, 18: the 14 Tau Ceti names of the new *Needs:* lines and supplier list, `Representation.tensorPower`, Mathlib `Representation.prod`, `Matrix.GeneralLinearGroup.toLin`, `LinearMap.GeneralLinearGroup.congrLinearEquiv`. The pin has no semisimplicity theorem for `TauCeti.IsRationalSLRep`, no homogeneous component of a GL representation and no plethysm.
- Cross-roadmap citations resolved: 2 (table). SymmetricFunctions §§4.4–4.5 need SchurWeyl §§7.2, 7.5, 7.7, whose needs are pinned declarations and SchurWeyl's own sections: no loop through this roadmap. SymmetricFunctions §6.4 names ClassicalGroups §4.4 outside its *Needs:* line.
- Dependency check output: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 04537b094da9`.
- Elaboration of `Suggested.lean`: 25 `declaration uses sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp` with the new definitions unfolded, `infer_instance`) on the 15 new theorems: none closes. Elaborated types compared with the README statements: no binder lost.
- Headlines of the change: the composite character and the model multiplicity are stated; the plethystic form is named in the module docstring as not statable, correctly.
- Source locators checked against a text: 0 (see Not verifiable); of the seeded sample §§4.5, 4.6 and 4.8 lie in changed text. Second-hand: the nine Axiom files named on the *Source:* lines exist at commit `21382f1` and their docstrings give the same numbers and pages (Proposition A2.3, (A2.153), p. 442; Theorem A2.4(III); (A2.159), pp. 446–448; p. 445).
- Fingerprint record: Layers 3 and 4 are classified `strengthened`, the remaining sections of this roadmap `editorial`; the repository's check reports no problem with the record file. Pull request text: the bullet for this folder agrees with the head; the family index is unchanged; the parent's `metadata.toml` has `core = true`.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; nothing shared with the new sections. Plethysm and Littlewood's identities are owned by SymmetricFunctions (Layer 4) and cited; no roadmap on `main` or in an open pull request states `SLₙ` complete reducibility, composites of rational representations, `Ξₙ` or the multiplicities in `S(V ⊕ Λ²V)`.

Source independence: changed passages only; 6 passages compared with 1 source (the docstrings of the nine Axiom files, the only readable text), none shared beyond forced phrases; Stanley's EC2 carries every locator of the changed passages (13 of the README's 60 lines citing a named source; Molev has the largest share, 26) and could not be read; no layer added, removed or reordered, so contents not compared.

Research link: the new sections state the character theory of `GLₙ(ℂ)` of Stanley (1999), Appendix 2 to Chapter 7: characters of composites as plethysm, which SymmetricFunctions §6.4 names for Schur positivity of plethysm, and the model `S(V ⊕ Λ²V)`. Rests on the README's References and on SymmetricFunctions' README.

Scope: mainstream mathematics — the added sections are stated in R. P. Stanley, *Enumerative Combinatorics* vol. 2, Cambridge University Press, 1999 (venue from the publisher's landing page of the book and the Axiom files' headers; text not read); Littlewood's identity in Macdonald's monograph via SymmetricFunctions. No cited author or repository owner matches the pull request's author; the lowest rung is pinned Tau Ceti.

## Not verifiable

- Stanley, *Enumerative Combinatorics* vol. 2, Appendix 2 to Chapter 7 (Proposition A2.3, Theorem A2.4(III), Theorem A2.5(d), (A2.153), (A2.159), pp. 441–448), cited in §§3.6 and 4.4–4.8: no legal copy; not in the sources cache, and the sources service found only the publisher's paywalled page.
- §4.8's "p. 448, where it is stated without proof": no second-hand witness either, since the Axiom formalization has no file for it.

Automatic checks set aside as false positives: the report that the pull request changes a file outside the roadmap folders names `goals/fingerprint-changes/EnumerativeCombinatorics.toml`, the record of changed sections that the repository's rules require in the same pull request; the eleven Lean names reported as found nowhere are declared in this folder's `Suggested.lean` (ten in its `DiagonalOvergroups` namespace, one new).

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's EC2 carries every locator of the changed passages and could not be read; wording and locators of §§3.6 and 4.4–4.8 were compared only with the docstrings of the Axiom files.
- Licence: the *Source:* lines and References cite file paths of `AxiomMath/EnumerativeCombinatorics` at `21382f1` (stated as Apache-2.0); the new Lean statements are on Tau Ceti carriers and none was found copied from it.
