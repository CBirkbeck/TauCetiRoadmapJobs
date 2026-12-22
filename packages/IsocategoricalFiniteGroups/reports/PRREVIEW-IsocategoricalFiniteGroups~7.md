# Review of IsocategoricalFiniteGroups (pull request #7021 at 82390a6)
**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review is repaired, and the rewritten supplier paragraph agrees with the `*Needs:*` line of §3.3 and with InductionRestriction §§7.2–7.3 as they are on main. No finding, no small correction and no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

- C01 — repaired: the paragraph under "From InductionRestriction" now reads "Section 7.2 supplies the projective representations and factor sets consumed in §3.3. Section 7.3 is cited only for comparison", matching the `*Needs:*` line of §3.3, which cites §7.2 alone.

The description was read against this head: it lists InductionRestriction §7.2 among the consumed suppliers and says of §7.3 that it "is cited only to distinguish twisted group-algebra multiplication from a Drinfeld twist; no section consumes it", as the README now has it; no sentence is contradicted and no change is left unstated.

## Verified sound

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Supplier paragraph: twisted group-algebra multiplication differs from a Drinfeld twist of the coproduct | `G=(ℤ/2)²`, `α(v,w)=(−1)^(v₁w₂)`, `k=ℂ` | twisted group algebra: `x_v x_w=−x_w x_v` for `ω(v,w)=1`, so `≅M₂(ℂ)`, noncommutative; Drinfeld twist: algebra stays `ℂ[G]≅ℂ⁴`, only `Δ^J=J⁻¹ΔJ` changes | different objects, as stated | none |
| 3.3 projective Weil representation, as a consumer of §7.2 | `n=1`, `V=𝔽₂²`, Pauli lift `ρ(1,0)=X`, `ρ(0,1)=Z` | `XZ=−ZX`: factor-set commutator `α(v,w)/α(w,v)=(−1)^(ω(v,w))`, nondegenerate; degree `2=2^n=√|V|`; class nonzero, so not linearizable | a projective representation with factor set in the sense of §7.2 | none |

The rows for untouched statements stand as in the previous review, of `97bd4cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| supplier contracts (used by 3.3) | InductionRestriction §7.2 | yes, main (`TauCetiRoadmap/RepresentationTheory/InductionRestriction/README.md`, "7.2 Projective representations, the projective linear group and cocycles") | yes | projective representations with normalized factor sets over a commutative ring, classes in `H²(G, kˣ)`; covers the degree-`2^n` Weil representation over the coefficient field |
| supplier contracts | InductionRestriction §7.3 | yes, main ("7.3 Coordinates on the twisted group algebra") | named for comparison only; nothing consumed | consistent with every `*Needs:*` line |

- Change audit: 6 lines of `TauCetiRoadmap/IsocategoricalFiniteGroups/README.md` (one paragraph of the supplier contracts), nothing outside the folder; no section, target, source, layer or Lean statement added or changed.
- Source locators checked this round: none; the changed paragraph cites no source and the seeded sample does not fall in it.
- Library declarations opened: none new; the changed paragraph names none.
- Cross-roadmap citations resolved: 2 (table above), both on main.
- Automatic checks: every check of the worker passed at this head. Run again: `depcheck: 75 roadmaps, 264 edges, 0 problem(s)`; `sections: 0 finding(s) against cb366628780b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else; the diff does not touch it.
- Filed text: none found.

Overlap check: read TriangularHopfClassification, HopfCentralQuotients, FusionArithmeticAndLifting, FiniteGroupDoubleSubcategories, ExteriorBosonizationTensorCategories, QuasiHopfAlgebrasAndTwists, HopfBraidingAndDoubles, TensorFibreFunctorsAndReconstruction as in the previous review; the change adds no object, so ownership is unchanged: general twists belong to QuasiHopfAlgebrasAndTwists, R-matrices to HopfBraidingAndDoubles, reconstruction to TensorFibreFunctorsAndReconstruction, and the general minimal-support and symmetric-twist lemmas to TriangularHopfClassification §§2.1 and 2.3.

Source independence: changed passages only; 1 passage compared, with the supplier text it describes and no source (it cites none), nothing shared; largest share EG, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Etingof–Gelaki (2001), Theorems 1.2, 1.3 and 5.2, connect finite-group tensor equivalence to triangular Hopf-algebra isomorphisms. EGNO (2015), §9.18.1, incorporates the classification and counterexamples in fusion-category theory alongside Davydov and Izumi–Kosaki; this link rests on the source texts read.

Scope: mainstream mathematics — finite-group tensor equivalence and Hopf classification: Etingof–Gelaki, IMRN 2001(2), 59–76 (publisher record); Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015 (author-hosted title/copyright pages). These algebraic research targets begin at native representation categories; no mathematical source author matches jcguu95.

## Filed text

Filed text: none found.

## Not verifiable

- Published numbering of EG was not compared; the roadmap cites the arXiv version that was read.
- Radford [R] and Landazuri–Seitz [LS] remain paywalled, as in the previous review; the change does not touch what is cited to them.

## Source issues

- none

## For the human reviewers

- none
