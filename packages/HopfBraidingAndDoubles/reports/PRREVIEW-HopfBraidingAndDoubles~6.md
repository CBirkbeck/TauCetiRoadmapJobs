# Review of HopfBraidingAndDoubles (pull request #4747 at 620998d)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no findings, and its one small correction and two format notes are all applied correctly in the 14 changed lines of the README; the changes introduce no new defect and the Lean file is unchanged. This review has no findings, no small corrections and no format notes. The Kassel locators remain unread and are left to the human reviewers.

## Previous findings

- The previous review (of `293d5a7`) had no finding R01, R02, ….
- C01 — repaired: 2.1 reads "prove invertibility of `u` and `S²(h)=u h u⁻¹` (`RMat.antipode_sq`), and separately the coproduct identity for `u`", which matches the declaration (`IsUnit r.u` and `S(S(h)) * u = u * h`).
- N01 — repaired: 1.2 reads "Its signature takes `k` and `H` in one universe; the general carriers allow independent universes".
- N02 — repaired: 3.1 reads "evaluating at `1⊗z` gives the `H*cop`-action, and `H`-linearity gives the cross relation (7.46)", consistent with the EGNO direction `X⊗Z → Z⊗X` fixed in the Conventions.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 prose / `RMat.antipode_sq` | `k[C₂]`, char ≠ 2, `R=½(1⊗1+1⊗g+g⊗1−g⊗g)`; Sweedler `H₄` with the same `R` | `u=½(1+g+g−1)=g`, a unit. `C₂`: `S²=id`, `g` central. `H₄`: `S²(x)=−x`, `gxg⁻¹=−x`. Both sides agree | true; name now covers only what the declaration states | none |
| 2.1 coproduct identity for `u` (prose target, now separate) | `k[C₂]`, super `R` | `R₂₁R=R²=1`, `Δ(u)=g⊗g=(R₂₁R)⁻¹(u⊗u)` | true | none |
| 3.1 regular-module half-braiding route | `H=k[G]`, `e:H⊗Z→Z⊗H`, `e(1⊗z)=Σ z_g⊗g` | naturality: `e(h⊗z)=Σ z_g⊗gh`; `H`-linearity: `(hz)_{hgh⁻¹}=h z_g`; (7.46) for `f=δ_x`: `δ_x h=h δ_{h⁻¹xh}`; same relation | route correct; direction matches Conventions | none |
| 1.2 universe sentence / `exists_equiv_rMat_braidedCategory` | signature read | `(k H : Type u)`, one universe; `RMat` takes `Type*` twice | prose matches Lean | none |

The rows for untouched statements stand as in the previous review, of `293d5a7`.

- Source locators checked against the text: EGNO (7.46) (EGNO line 8257), Definition 7.14.5, Proposition 7.14.6, Exercise 7.14.7 and (7.47) (EGNO lines 8260–8283), as cited in the changed sentence of 3.1; the half-braiding evaluation there is the route of §7.14.
- Library declarations opened at the pin: none new; the Lean file is byte-identical to the one read at `293d5a7`.
- Cross-roadmap citations resolved: none in the changed passages; the citation scan reports no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 51 roadmaps, 207 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates; `sorry` on the two theorems (lines 53 and 61) are the only warnings; no `set_option`, no sorried data. The signatures are unchanged, so the binder comparison of the previous review stands.
- Automatic checks: all passed.
- The pull request's title and description read against this head: the follow-up paragraph states the three changes of this head and that only the README changed; no sentence contradicted.
- Overlap check: read GenericQuantumGroupTensorCategories, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction, BraidedFusionAndModularData, NonsymmetricTannakaReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (as in the previous review; the change touches no ownership); shared objects as before: coquasitriangular structures and general Yetter–Drinfeld modules (owner NonsymmetricTannakaReconstruction, cited), the pivotal structure of a group-like (owner QuantumGroups §8.5, cited), the finite centre over an algebraically closed field (owner TensorMoritaAndCentres §3.1, cited). No other roadmap owns the Hopf-algebra double.
- Source independence: changed passages only; 3 passages (the changed sentences of 1.2, 2.1 and 3.1) compared with 1 source (EGNO §7.14 and §8.9), none shared beyond formulas; largest share EGNO, about 20 of 33 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. Kassel could not be read.
- Research link: Drinfeld's quasitriangular Hopf algebras and quantum double, the Reshetikhin–Turaev ribbon element and the Drinfeld–Reshetikhin factorizability map, as in Etingof–Gelaki–Nikshych–Ostrik 2015, §§7.14, 8.3, 8.11; prerequisites of the open roadmaps on quasi-Hopf twists and generic quantum-group tensor categories. Rests on the EGNO text and the README's overview.

## Not verifiable

- Kassel, *Quantum Groups*: no legal copy (publisher's page paywalled; no restatement in the texts held). Not checked: Theorem VIII.2.4, Propositions VIII.3.1 and VIII.4.1, Definition IX.4.1, Lemma IX.4.2, Theorem IX.4.4, Propositions XIV.6.2–XIV.6.4, and the References' sentence that Kassel's double has factor order `(H^op)* ⊗ H`. None is in a changed passage.

## Source issues

- none

## For the human reviewers

- **Licence.** The conventions of 1.3 and 2.2 rest on the authors' corrections list for EGNO, an unpublished document on an author's page dated November 8, 2026; both corrections were recomputed independently in the previous review.
- **Scope.** The README's authorship paragraph (lines 19–22) states that the draft was developed with an AI system and "Drafting was AI-assisted".
- **Not tested.** Kassel's text was not read: its nine theorem-level locators and the factor-order remark in the References are unchecked; the description says the author inspected their own copy. EGNO, the source with the largest share, was read.
