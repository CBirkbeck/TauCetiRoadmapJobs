# Review of IsocategoricalFiniteGroups (pull request #7021 at 97bd4cd)
**Verdict:** accepted

**Summary.** Accepted: both cocycle findings of the previous review are repaired, and recomputing the repaired passages (the source/native differential conversion of §1.3, the order-four Check, the full parabolic cochain of §3.2 and its `n=3` negative control) found no error. The three earlier small corrections and the format note are repaired as well. One small correction remains, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — The supplier paragraph now lists InductionRestriction §7.3 as supplied, but no section needs it

In `TauCetiRoadmap/IsocategoricalFiniteGroups/README.md`, lines 582–583, the paragraph under "From InductionRestriction" says that §§7.2–7.3 supply projective representations and factor sets (§7.2) and twisted group algebras (§7.3). The only `*Needs:*` line that cites this supplier is that of §3.3 (line 431), and it cites §7.2 alone; no layer uses the supplier's twisted group algebra, and the next sentence of the paragraph only contrasts it with a Drinfeld twist. A reader of the contracts would look for a use of §7.3 that is not there.

Either add `InductionRestriction` §7.3 to the `*Needs:*` line of §3.3 if the projective Weil representation is to be built as a module over that twisted group algebra, or say in the paragraph that §7.2 is what is consumed and §7.3 is named only for the contrast.

## Previous findings

- R01 — repaired: §3.2 now takes `β̃(p,q)=z(pq)/(z(p)z(q)^p)` with exponent `Q_{u+t}(y)−Q_u(y)−Q_{u′}(l⁻¹y)`, keeps the diagonal carry for `l=1` only, and records the source error with the `n=3` control.
- R02 — repaired: §1.3 defines `d_source z(x,y)=z(xy)/(z(x)z(y))`, states `d_source=(d_native)⁻¹` for Mathlib's `groupCohomology.d₁₂`, chooses `d_source z(g)=J^gJ⁻¹`, and the order-four Check fixes the choice.
- C01 — repaired: `exists_nonrigid` is proved from `affineSymplectic_nonrigid 3` and its docstring and the README call it a consequence/sanity check; six admitted contracts remain.
- C02 — repaired as to the pointer: the paragraph now assigns factor sets to §7.2 and twisted group algebras to §7.3; what it leaves open is C01 above.
- C03 — repaired: the description opens "This pull request adds the new IsocategoricalFiniteGroups roadmap, including its README, Suggested.lean and algebra metadata."
- N01 — repaired: the module docstring now names §§4.2–4.3 and the twisted-Hopf and categorical-isomorphism carriers they lack.

The description was read against this head: it states the new roadmap, the six admitted contracts, the proved existence consequence, the differential convention, the parabolic correction and the suppliers as the README has them; no sentence is contradicted.

## Verified sound

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Conventions: Fourier idempotent `e_χ` | evaluate `ψ` on `e_χ`; the source's formula without the inverse | `|A|⁻¹∑χ(a)⁻¹ψ(a)=δ_{ψ,χ}`; without the inverse `δ_{ψ,χ⁻¹}` | README formula right; source remark true | none |
| 1.3 differential conversion | Mathlib `d₁₂ f (g,h)=ρ(g)f(h)−f(gh)+f(g)`, trivial action, multiplicative | native `z(x)z(y)/z(xy)`; source `z(xy)/(z(x)z(y))` | inverse of each other, as stated | none |
| 1.3 choice against 1.4 grouplikes | `Δ^J=J⁻¹ΔJ` on `z⁻¹γ` | `Δ^J(z⁻¹γ)=J⁻¹J^γΔ(z)⁻¹(γ⊗γ)`; equals `(z⁻¹γ)⊗(z⁻¹γ)` iff `J^γJ⁻¹=Δ(z)(z⁻¹⊗z⁻¹)=d_source z` | choice gives the grouplikes of 1.4 | none |
| 1.3 character calculation | action with `(z^h)^g=z^(gh)` | `(J^(gh)J⁻¹)/((J^gJ⁻¹)(J^(gh)(J^g)⁻¹))=1` | `b̃(g,h)` is a character | none |
| 1.3 cocycle law | general `g,h,r` | both sides `z(ghr)/(z(g)z(h)^g z(r)^(gh))` | holds | none |
| Check: order four | `x=y=(0,1)`; general pair | ratio `J(Tx,Ty)/J(x,y)=i^(x₂y₂)`; `d_native z₊=i^(−x₂y₂)`, `d_native z₋=i^(x₂y₂)`; `z₋`: `−i` vs `i`; `z₊`: `−i` vs `−i` | as stated; `x₂²` mod 8 well defined on ℤ/4 | none |
| Worked D₈ example, differential sentence | `(χ₁,ψ₁)=(1,1)` and the other three | `i·i/1=−1` and its inverse `−1`; else `1` | equals both differentials | none |
| 3.2 `z(ul)` | `Q_u` on lifts changed by `2w` | `Q_u` changes by a multiple of 4; polar form `2u(y,y′)`; `d z(u)=(−1)^(u(y,y′))=J^uJ⁻¹` | valid cochain, same as source's | none |
| 3.2 full exponent | general `p=ul`, `q=u′l′` | `Q_{u+t}−Q_u−Q_t=−2∑u_jj t_jj y_j`; `Q_t(y)−Q_{u′}(l⁻¹y)=2∑S_jj y_j` with `2S=t̃−L̃ᵀũ′L̃` | a character of `Y`, independent of `f` | none |
| 3.2 restriction to `U×U` | `l=1` | `S=0`; exponent `−2∑u_jj u′_jj y_j`, i.e. `β̃(u,u′)_j=u_jj u′_jj` | diagonal carry, as stated | none |
| 3.2 negative control | `n=3`, `l=I+E₁₂`, `u=E₁₁`, `v=E₂₂` | truncated: `diag(l·u)=(1,1,0)`, `diag(l·v)=(0,1,0)`, sides `e₂*` and `0`; full: `L̃ᵀ diag(1,1,0) L̃` has entry `2` at `(2,2)`, so `β̃(l,u+v)=e₂*`, sides `e₂*` and `e₂*` | as stated | none |
| 3.2 nonvanishing on the first diagonal form | subgroup generated by `E₁₁` | `β̃(u,u)=e₁*`; uses only the `U×U` formula | unaffected by the correction | none |
| `exists_nonrigid` | witness `AffineSymplectic 3` | term elaborates; depends on the admitted family theorem | sanity check, marked so | none |

The rows for untouched statements stand as in the previous review, of `8b49b62`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| supplier contracts | InductionRestriction §7.2 | yes, main | yes | projective representations and factor sets, used by §3.3 |
| supplier contracts | InductionRestriction §7.3 | yes, main | exists; not used by any section | C01 |

- Source locators checked against the text this round: 5, all in EG arXiv v1 (equations (1)–(2) p. 3; §2.2 idempotent p. 5; proof of Theorem 1.3 p. 8; equations (8)–(9) p. 10; proof of Lemma 4.2 p. 11).
- Library declarations opened: `groupCohomology.d₁₂` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`).
- Cross-roadmap citations resolved: 2 (table above); the changed sections 1.3 and 3.2 cite no other roadmap.
- Automatic checks: every check of the worker passed at this head. Run again: `depcheck: 67 roadmaps, 240 edges, 0 problem(s)`; `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the diff changes no signature.
- Change audit: 89 lines in two files of the folder, nothing outside it; no section, target or source added; no layer added, removed or reordered.
- Filed text: none found.

Overlap check: read TriangularHopfClassification, HopfCentralQuotients, FusionArithmeticAndLifting, FiniteGroupDoubleSubcategories, ExteriorBosonizationTensorCategories, QuasiHopfAlgebrasAndTwists, HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction as in the previous review; the change adds no object, so ownership is unchanged: general twists belong to QuasiHopfAlgebrasAndTwists, R-matrices to HopfBraidingAndDoubles, reconstruction to TensorFibreFunctorsAndReconstruction, and the general minimal-support and symmetric-twist lemmas to TriangularHopfClassification §§2.1 and 2.3.

Source independence: changed passages only; 6 passages compared with one source (EG arXiv v1), none shared beyond the formulas the mathematics forces; largest share EG, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Etingof–Gelaki (2001), Theorems 1.2, 1.3 and 5.2, connect finite-group tensor equivalence to triangular Hopf-algebra isomorphisms. EGNO (2015), §9.18.1, incorporates the classification and counterexamples in fusion-category theory alongside Davydov and Izumi–Kosaki; this link rests on the source texts read.

Scope: mainstream mathematics — finite-group tensor equivalence and Hopf classification: Etingof–Gelaki, IMRN 2001(2), 59–76 (publisher record); Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015 (author-hosted title/copyright pages). These algebraic research targets begin at native representation categories; no mathematical source author matches jcguu95.

## Filed text

Filed text: none found.

## Not verifiable

- Published numbering of EG was not compared; the roadmap cites the arXiv version that was read.
- Radford [R] and Landazuri–Seitz [LS] remain paywalled, as in the previous review; the change does not touch what is cited to them.

## Source issues

- **Error** in EG at equations (8)–(9) and the proof of Lemma 4.2, printed pp. 10–11: the source says the diagonal carry of the two unipotent parts gives the cochain ratio on the whole parabolic; it should keep the extra character coming from conjugation by the Levi part; affects the proof.
- **Error** in EG at §2.2, printed p. 5: the source says its idempotent formula and character evaluation are inverse assignments; it should use inverse character values in the idempotent; affects the proof.

## For the human reviewers

- none
