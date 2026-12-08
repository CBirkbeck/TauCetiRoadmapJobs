# Review of HopfBraidingAndDoubles (pull request #4747 at 293d5a7)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new defect. Section 3.1 now obtains finiteness of the centre from the coordinate algebra on `H⊗H*cop` and exactness of the forgetful functor from exactness of the tensor product, over any field, and the Lean statement of the R-matrix/braiding dictionary pins the equivalence on pure tensors. There are one small correction and two format notes, none blocking. The newly added Kassel locators could not be read and are left to the human reviewers.

## C01 — In 2.1 the sentence introducing `RMat.antipode_sq` lists the coproduct identity for `u` among its contents, which the declaration does not state.

"Define `RMat.u` and prove `RMat.antipode_sq`: invertibility of `u`, `S²(h)=u h u⁻¹`, and the coproduct identity for `u`" (2.1, line 129) reads as if all three are the named theorem. The declaration in `Suggested.lean` states `IsUnit r.u` and `S(S(h)) * u = u * h` only; `Δ(u) = (R₂₁R)⁻¹(u⊗u)` is a prose target. Put the name after the first two items ("prove invertibility of `u` and `S²(h)=u h u⁻¹` (`RMat.antipode_sq`), and the coproduct identity for `u`").

## N01 — In 1.2 (line 101) "Its current signature uses `k,H : Type u`" dates the text; "Its signature takes `k` and `H` in one universe" says the same without a time.

## N02 — In 3.1 (lines 169–170) "the regular-module half-braiding argument of 1.2" points at a section that states the argument for braidings only. One clause would make the route self-contained: evaluating the half-braiding at the regular module on `1⊗z` gives the `H*cop`-action, and its `H`-linearity is the cross relation (7.46).

## Previous findings

- R01 — repaired: 3.1 reads "first construct the coordinate algebra on `H⊗H*cop` … This finite-dimensional coordinate algebra supplies finiteness of the centre over the same `k`. Prove exactness … directly"; TensorMoritaAndCentres §3.1 is kept "only for the algebraically closed-field comparison".
- R02 — repaired: `exists_equiv_rMat_braidedCategory` states `∃ e : RMat k H ≃ BraidedCategory (FiniteHopfModuleCat k H)` with the pure-tensor formula `Σ bᵢ·n ⊗ aᵢ·m`; 1.2 names it; it elaborates at the pins.
- C01–C03 and N01–N04 of that review are applied: 2.1 names `TauCeti.FiniteHopfModuleCat.unitEvalNatIso` and `unitEvalNatIso_isMonoidal` (both exist at the pin); the module docstring explains the ribbon headline; 2.2 says "its antipode is bijective by 2.1"; the centre conventions are in code spans; the two narrating passages are gone; the README names the four declarations; the *Needs:* lines of 1.3, 3.1 and 3.2 list their suppliers.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 / `exists_equiv_rMat_braidedCategory` | `H=k`; `k[C₂]`, char ≠ 2, super R; `ℂ[C₃]`, `R=⅓Σζ^(−ab)gᵃ⊗gᵇ` | `H=k`: `R=R²`, so `R=1`, one braiding, formula `n⊗m`. `C₂` on sign⊗sign: `½(1−1−1−1)=−1`. `C₃` on `χ₁⊗χ₁`: `ζ`, while `(R₂₁)⁻¹` gives `ζ⁻¹` | true; formula separates `R` from `(R₂₁)⁻¹` | none |
| 3.1 finiteness from the coordinate algebra | `k=ℚ`, `H=ℚ[C₂]`; `k=𝔽₂`, `H=𝔽₂[C₂]` | `H⊗H*cop` of dimension 4; over `ℚ` equal to `ℚ[C₂×C₂]`, 4 simples, matching `C₂`-graded `C₂`-modules; over `𝔽₂` non-semisimple, module category still finite | holds without algebraic closure | none |
| 3.1 exactness of `Z(Rep_fd(H)) → Rep_fd(H)` | kernel of a central morphism `f:(Z,e)→(Z',e')` | `X⊗ker f = ker(X⊗f)`, `ker f⊗X = ker(f⊗X)` over a field, so `e_X` restricts; same for cokernels | true over any field | none |
| 3.1 hypotheses of reconstruction | NonsymmetricTannakaReconstruction §1.3 (finite case), §§2.1–2.4 at its open head | supplier states `k` any field; needs finite abelian `C` and exact faithful fibre functor; both now provided in 3.1 | supplier resolves | none |
| 2.2 antipode bijective for quasitriangular `H` | `S²=Ad(u)`, `u` a unit | `S²` bijective, hence `S` injective and surjective | true | none |
| Conventions, centre directions (code spans only) | `e_{X,Z}=γ_{Z,X}⁻¹` | `c_{Z,W}=e_{Z,W}=γ_{W,Z}⁻¹`, inverse of the Mathlib braiding read in the other order | unchanged mathematics | none |
| 2.1 / `RMat.antipode_sq` (touched by C01) | super R-matrix on `k[C₂]` | `u=g`, unit, `S²=id`, `g` central: `S²(h)u=uh`; no coproduct clause in the declaration | true; prose attribution loose | C01 |

The rows for untouched statements stand as in the previous review, of `f0f710b`.

- Source locators checked against the text: EGNO (7.46), (7.47), Definition 7.14.5, Proposition 7.14.6, Exercise 7.14.7, Proposition 7.14.8 as cited in the rewritten 3.1 (unchanged from the previous round's reading); the nine new Kassel locators not read.
- Library declarations opened at the pin: Tau Ceti `Algebra/Category/FiniteHopfModuleCat/Pivotal.lean` (`unitEvalNatIso`, `unitEvalNatIso_isMonoidal`, namespace `TauCeti.FiniteHopfModuleCat`), `Rigid.lean` (`rigidCategory` is a `def`, as the module docstring says).
- Cross-roadmap citations resolved: NonsymmetricTannakaReconstruction §§1.3, 2.1–2.4, Layer 3, §5.4 (left-left Yetter–Drinfeld modules with braiding `v₋₁·w⊗v₀`) and TensorMoritaAndCentres §3.1 ("Supply the comparison with the existing half-braiding category", algebraically closed field) at their open heads.
- Dependency check: `depcheck: 50 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` on its two theorems as the only warnings; no `set_option`, no sorried data. Elaborated types of the four declarations compared with the README: every binder present. One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop_cat`) does not close the changed theorem.
- Automatic checks: all passed.
- The pull request's title and description read against this head: no sentence contradicted; the arbitrary-field construction, the supplier roles and the three files are described as they are.
- Overlap check: read GenericQuantumGroupTensorCategories, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction, BraidedFusionAndModularData, NonsymmetricTannakaReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity; shared objects as before: coquasitriangular structures and general Yetter–Drinfeld modules (owner NonsymmetricTannakaReconstruction, cited), the pivotal structure of a group-like (owner QuantumGroups §8.5, cited), the finite centre over an algebraically closed field (owner TensorMoritaAndCentres §3.1, now cited within its hypotheses). No other roadmap owns the Hopf-algebra double.
- Source independence: changed passages only; 4 passages (3.1 first two paragraphs, 1.2 addition, the TensorMoritaAndCentres contract, the Kassel reference entry) compared with 1 source (EGNO §7.14), none shared beyond formulas; largest share EGNO, about 20 of 33 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. Kassel could not be read.
- Research link: Drinfeld's quasitriangular Hopf algebras and quantum double, the Reshetikhin–Turaev ribbon element and the Drinfeld–Reshetikhin factorizability map, as in Etingof–Gelaki–Nikshych–Ostrik 2015, §§7.14, 8.3, 8.11; prerequisites of the open roadmaps on quasi-Hopf twists and generic quantum-group tensor categories. Rests on the EGNO text and the README's overview.

## Not verifiable

- Kassel, *Quantum Groups*: no legal copy (publisher's page paywalled; no restatement in the texts held). Not checked: Theorem VIII.2.4, Propositions VIII.3.1 and VIII.4.1, Definition IX.4.1, Lemma IX.4.2, Theorem IX.4.4, Propositions XIV.6.2–XIV.6.4, and the References' sentence that Kassel's double has factor order `(H^op)* ⊗ H`.

## Source issues

- **Error** in EGNO at the paragraph after Example 8.3.20, p. 201: the source says the comodule braiding applies the R-form to the two left coactions without transposition; it should be `x⊗y ↦ R(y₋₁,x₋₁) y₀⊗x₀`; affects a stated result; corrected in print at the authors' corrections list (November 8, 2026), entry for p. 201.
- **Error** in EGNO at Example 8.3.22, p. 201: the source says a symmetric bicharacter gives a cotriangular structure; it should be that cotriangularity holds exactly when `R(a,b)R(b,a) = 1` for all `a, b`; affects a stated result; corrected in print at the authors' corrections list, entry for p. 201.
- **Error** in EGNO at Proposition 8.11.2, p. 221: the source says the balancing transformation is the action of `v`; it should be the action of `v⁻¹`, given Definition 8.11.1; affects a stated result; corrected in print at the authors' corrections list, entry for p. 221.
- **Error** in EGNO at Example 8.10.2, p. 216: the source says the twist on representations of the double of a finite group is `u`; it should be `u⁻¹`; affects a stated result; corrected in print at the authors' corrections list, entry for p. 216.

## For the human reviewers

- **Licence.** The conventions of 1.3 and 2.2 rest on the authors' corrections list for EGNO, an unpublished document on an author's page dated November 8, 2026; both corrections were recomputed independently here.
- **Scope.** The README's authorship paragraph (lines 19–22) states that the draft was developed with an AI system and "Drafting was AI-assisted".
- **Not tested.** Kassel's text was not read: its nine theorem-level locators and the factor-order remark in the References are new at this head; the description says the author inspected their own copy. EGNO, the source with the largest share, was read.
