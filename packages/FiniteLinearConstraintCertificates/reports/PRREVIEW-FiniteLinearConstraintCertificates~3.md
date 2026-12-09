# Review of FiniteLinearConstraintCertificates (pull request #4976 at bcf15de)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The folder has no `Suggested.lean` although its end-to-end theorem is statable at the pins; §1.2 plans as new work the certificate soundness and Farkas statements that the pinned Tau Ceti already proves; Layer 4 names as a supplier a roadmap that itself lists this roadmap's §3.3 among what it consumes; and part of the text specifies software (decoding, timeouts, a reporting policy, a module table) rather than mathematics. No computed instance refuted a stated inequality or example. There are four small corrections and three format notes, and one scope question is left for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, and the end-to-end theorem of §4.6 is statable at the pins.

A roadmap is accepted against its Lean statements; without the file nothing fixes the quantifiers of the theorems the README is written for, and the four names the README sets in code font (`checkFeasible`, `checkUpper`, `actual_key_mem_checked_candidates`, `actual_key_orbit_covered`) are declared nowhere.

The folder at this head holds `README.md` and `metadata.toml` only. The carriers of §4.6 all exist at the pins: `Matrix ρ ι ℚ`, `*ᵥ`, `ᵥ*`, `⬝ᵥ`, `Fintype.piFinset`, `Finset.Icc` on `ℤ`. I wrote the candidate-inclusion statement (admissible objects, integer key, outer inclusion of every admissible key, an upper and a lower witness for every coordinate, and a finite set `C` containing every feasible point of the box, concluding `∀ F, Adm F → key F ∈ C`) in fourteen lines against `TauCeti.Geometry.Convex.Cone.Farkas`, `Mathlib.Data.Fintype.Pi` and `Mathlib.Data.Int.Interval`; it elaborates with `sorry` as the only warning.

Add `TauCetiRoadmap/FiniteLinearConstraintCertificates/Suggested.lean` stating, each with `sorry`: the box theorem of §§2.1–2.2 (complete witnesses put every integer solution in the box), the candidate-inclusion theorem of §4.6, and its orbit form with a subgroup of `Equiv.Perm ι`. Write the two proposed names of §4.6 in prose until they are declared.

## R02 (P2) — §1.2 plans as new work what the pinned Tau Ceti already proves, and the supplier contracts have no Tau Ceti entry.

An implementer following §1.2 and the `Witness.lean` row of the module table would prove again, over `ℚ` only, statements the library has over every ordered ring or field; and the sentence that witness existence "belongs to the existing finite-rational-polyhedron supplier" sends the reader to a roadmap for a theorem that is already a library declaration.

In `TauCeti/Geometry/Convex/Cone/Farkas.lean` at the pin, in namespace `Matrix`: `vecMul_add_vecMul_dotProduct_le` is the upper-witness soundness of §1.2 exactly (nonnegative `y`, arbitrary `z`, every solution of `A *ᵥ x ≤ b`, `E *ᵥ x = d` satisfies `(y ᵥ* A + z ᵥ* E) ⬝ᵥ x ≤ y ⬝ᵥ b + z ⬝ᵥ d`), over an ordered semiring, so the real-cast version needs no separate proof; `not_exists_mulVec_le_and_mulVec_eq_iff` is the infeasibility witness as an equivalence; `forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` is existence of upper witnesses on a nonempty system; `exists_mulVec_le_and_mulVec_eq_map_iff` is the rational–real transfer of feasibility. The contradiction between an upper witness and a recession direction in part 3 of §3.4 is one application of the first.

Cite these four by name in §1.2 and in a `### From Tau Ceti` subsection of the supplier contracts, and keep as this roadmap's own target only what they do not give: the decidable validator on `ℚ` and its equivalence with the witness conditions. The reference to TensorProductCombinatorics §1.3 can stay as the roadmap that planned them.

## R03 (P2) — Layer 4 lists CertifiedModularFunctionComputation as a supplier, and that roadmap lists this roadmap's §3.3 among what it consumes.

Two roadmaps that each name the other as a supplier cannot be put in a merge order; one of the two citations has to become a consumer reference.

Here, §4.8 is headed "Suppliers" and says CertifiedModularFunctionComputation §§1.1–3.5 and CertifiedFourierApproximation "supply analytic hypotheses", and the closing paragraph of the README says the actual-object branch "consumes uniform affine bounds from CertifiedModularFunctionComputation §3.5". At the head of that roadmap's open pull request, part 5 of its §3.5 has a paragraph beginning "Consumption:" that ends with "FiniteLinearConstraintCertificates §3.3 owns outward rational row soundness", and its dependency section says §3.5 "supplies actual-object error inputs to FiniteLinearConstraintCertificates".

The statements of Layer 4 do not need the citation: §4.1 takes the pointwise bound, the key and its integrality as hypotheses on an arbitrary type `X`. The smallest repair is to say so: move the last three bullets of §4.8 and the closing paragraph under a heading for downstream consumers ("roadmaps whose results are intended instances of the hypotheses of §4.1"), and keep under suppliers only what a proof here uses. VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms and ModularRepresentationCertificates are in the same position; the latter two and CertifiedFourierApproximation are also cited without a section.

## R04 (P2) — Several passages specify a program rather than state mathematics.

Roadmaps here plan mathematical statements; procedures, input handling and implementation layout are outside them, and an implementer cannot turn these passages into theorems.

The passages: in §1.1, the serialized-data adapter that "must reject malformed dimensions, invalid rational encodings and incomplete index data", with the JSON field; in §2.2 and §4.4, timeouts, "not visited", missing records and advertised candidate counts; in part 3 of §3.4, the four reporting labels and "a reporting policy can prioritize infeasibility"; under "Exact examples and rejection controls", the controls on malformed, interrupted and tampered input; and the section "Dependency DAG and implementation files" with its table of ten planned library modules.

Each has a mathematical core that is already stated beside it and can stay: a decidable predicate with its equivalence (§§1.1, 1.2), the equality `C = S` (§§2.2, 4.4), the three implications behind the labels (complete witnesses give a box; a zero-objective witness of negative value gives emptiness; a feasible base point with a direction gives an unbounded coordinate). Remove the sentences about decoding, timeouts, reporting and tampering, and replace the module table by the dependency statements it encodes.

## C01 — Layer 4 cites §3.3 for an inequality that §3.3 does not state at that generality.

§4.1 says the "pointwise inequality of FiniteLinearConstraintCertificates §3.3 applies to each actual F", and §4.2 and the first bullet of §4.8 cite §§1.1, 3.3 for the outer row. §3.3 assumes a coefficient function `g_j` on the whole orthant and a bound for every `p ≥ 0`; in Layer 4 two objects with one key may have different `z_j`, so no such function exists. The statement that applies is part 1 of §3.4, which is quantified over admissible objects. Cite §3.4 there.

## C02 — In §2.3 the hypothesis that the group preserves `B` and feasibility is used by neither stated conclusion.

The coverage conclusion is the checked condition `∀ z ∈ S, ∃ r ∈ R, ∃ g ∈ G, g • r = z` read with the equivalence of §2.2, and the transport of an invariant predicate uses only that condition and `Q z ↔ Q (g • z)`. Preservation is what gives the converse (every `g • r` lies in `S`) and what makes "one representative per orbit" a statement about orbits inside `S`. Say which conclusion it is for; §4.5 already notes that an explicitly checked cover proves forward coverage without it.

## C03 — The description reads as a revision and does not say what the pull request adds.

"Adds family-relative outer inclusion without realization at every parameter, complete coordinate dual-bound gates and checked recession alternatives" describes §3.4 and Layer 4 only. The pull request adds the whole roadmap: a new folder with a README of four layers and a `metadata.toml`, and no `Suggested.lean`. Text that would be right: "Adds the roadmap FiniteLinearConstraintCertificates (README only): Layers 1–2 on supplied rational witnesses and finite integer enumeration, Layer 3 on outer relaxations, Layer 4 on coverage of the integer keys of admissible objects." The sentence "No local Lean/Lake … verification is claimed" should then say that no Lean file is included.

## C04 — Two Mathlib pointers name files that do not hold the object.

§2.3 and the supplier contracts cite `Algebra/Group/Action/Defs.lean` for the permutation action on vectors. The action `(g • F) a = F (g⁻¹ • a)` on functions is `arrowAction` in `Mathlib/Algebra/Group/Action/Basic.lean`, and it is a definition made a local instance there, not a global instance, so a statement has to introduce it. `dotProduct`, `mulVec` and `vecMul` are defined in `Mathlib/Data/Matrix/Mul.lean`; `LinearAlgebra/Matrix/DotProduct.lean` holds lemmas on vanishing dot products.

## N01 — Process residue in the README.

Pull-request numbers in "Scope and ownership" ("PR #4685", "#4756"); links pinned to a commit; "existing §3.3", "The new", "separately drafted", "optional"; the closing credit line naming drafting tools. Cite roadmaps by name and section and keep the text timeless.

## N02 — Layer 4 speaks of this roadmap as if it were another one.

"FiniteLinearConstraintCertificates §2.3 yields", "the existing supplier", "These remain their existing owner" (first bullet of §4.8): a reader cannot tell these are references to Layers 1–3 above. "§2.3 above" would do.

## N03 — The sections of Layer 4 have no `*Needs:*` lines.

§4.8 carries them collectively; a line per section (§4.2: §3.4 part 1; §4.3: §§1.2, 2.1; §4.4: §2.2; §4.5: §2.3) would let each be built alone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 feasibility check | empty rows; zero coordinates | empty sums 0; one empty vector, feasible unless a constant row fails | consistent | R04 (adapter sentences) |
| 1.2 upper witness | triangle, objective x, multipliers (0,1,1) | −y+(x+y)=x; value 0+2=2 | sound | R02 |
| 1.2 infeasibility | x≤0, −x≤−1, multipliers (1,1); x=1 with μ=−1 | 1−1=0, value −1<0; μ·1=−1=c, value −1 | sound | R02 |
| 2.1 coordinate bounds | triangle; x≤0,x≥1 (empty set, witness λ=(1,0)) | box [0,2]²; upper bound 0 coexists with emptiness | sound | none |
| 2.2 enumeration | triangle; x=1/2; zero coordinates; L>U | 6 points of 9; S=∅ with P≠∅; one empty vector; empty box | sound | R04 (timeouts) |
| 2.3 orbit coverage | swap on triangle; trivial group | orbits {00},{01,10},{02,20},{11}: 4 representatives cover; (1,0) uncovered | sound | C02, C04 |
| 3.1 perturbation | 0≤x≤2, q=1, v=1, ε=1/10, δ=0 | R=0.2, x≤6/5; a=9/10, x=10/9 gives ax=1 and x>1 | sound | none |
| 3.2 inclusion transport | same example | x=6/5 lies in relaxation, violates a=1 row | sound | none |
| 3.3 affine uncertainty | ell=1−p, g=1−3p/4, e=1/4; e=1; p=−1 | row 3p/4≤1, p≤4/3, g(4/3)=0; coefficient 0; sup norm 1 > sum −1 | sound | none |
| 3.4 part 1 | empty family; two objects one key | vacuous; both satisfy row | sound | C01 |
| 3.4 part 3 recession | p≥0; p=0; 0·p≤−1,p≥0; p≤1 | ray from 0; Ed=1≠0; Ad=(0,−1)≤0 but no base point; Ad=1>0; d_t=λAd+μEd≤0 | sound | R02, R04 |
| 4.1–4.2 outer inclusion | row sign | 0≤Re z≤Σ(q+e)p+v+δ gives −Σ(q+e)p≤v+δ | sound | C01 |
| 4.3 box | lower endpoint from −p_t≤0 | witness λ=e_row, value 0 | sound | none |
| 4.4 checker contract | C⊆B∩P and every p∈B∖C fails P | gives S⊆C and C⊆S; C=∅ gives no admissible F | sound | R04 |
| 4.5 orbit form | realization of r | key(g⁻¹•F)=g⁻¹•(g•r)=r | sound | N02 |
| 4.6 end-to-end | scratch Lean statement | elaborates, `sorry` only | statable | R01 |
| 4.7 controls | delete (1,1); x=1/2 | C≠S; S=∅, P≠∅ | sound | none |
| 4.8 suppliers | cited roadmaps opened at their heads | CertifiedModularFunctionComputation §3.5 part 5 names this roadmap's §3.3 under "Consumption" | mutual citation | R03 |


Downstream use: candidate inclusion of §4.6, 7 clauses: X, Adm, key → hypotheses of §4.1; pointwise bound → hypothesis of §4.1; outer rows → §3.4 part 1 (§4.2); witness soundness → `Matrix.vecMul_add_vecMul_dotProduct_le`; integer endpoints → §2.1; box and filter → §2.2 with `Fintype.piFinset`; C=S → §4.4. Not in Lean (R01).

Downstream use: orbit form of §4.6, 2 further clauses: subgroup of `Equiv.Perm ι` with the arrow action → Mathlib `arrowAction`; cover check → §2.3.
- Source locators checked against the text: 1 (Kaibel, Theorem 1(i); Kaibel2010 lines 105–110 and 637–638 for the attribution). Boyd–Vandenberghe is cited without a locator and was not opened.
- Library declarations opened at the pin: 4 in `TauCeti/Geometry/Convex/Cone/Farkas.lean`; `arrowAction` in `Mathlib/Algebra/Group/Action/Basic.lean`; `dotProduct` in `Mathlib/Data/Matrix/Mul.lean`; `Finset.pi` in `Mathlib/Data/Finset/Pi.lean`.
- Cross-roadmap citations resolved: TensorProductCombinatorics §§1.3, 1.5, ConvexAnalysisAndDuality §§1.4, 5.3, IntegerPolyhedraAndTotalUnimodularity (main); VectorValuedModularFunctions §3.2, CertifiedModularFunctionComputation §§1.1–3.5, CertifiedFourierApproximation, ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms, IntegerHullsAndChvatalGomoryCuts, ParetoEfficiencyAndScalarization (open heads). All exist.
- Dependency check output: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. The mutual citation of R03 was read in the two READMEs.
- Automatic checks: one failed (the folder lacks its Lean file), confirmed as R01. No `Suggested.lean` exists, so there was no targeted build and no one-tactic probe; the scratch statement of R01 elaborated after building `TauCeti.Geometry.Convex.Cone.Farkas`.

Overlap check: read FiniteAffineBoundTightening, ConvexAnalysisAndDuality, TensorProductCombinatorics, CertifiedModularFunctionComputation; Farkas certificates and their soundness are shared, owner TensorProductCombinatorics §1.3 as realized in Tau Ceti (R02); bound tightening by interval propagation (FiniteAffineBoundTightening) is a different object; nothing else shared. ConvexLifting, IntegerHullsAndChvatalGomoryCuts and CertifiedPermutationComputation were searched by object only.

Source independence: 3 passages compared with 1 source (the reference entry, the infeasibility witness of §1.2 and the attribution sentence, against Kaibel Theorem 1 and §3), none shared; largest share Kaibel2010, 1 of 1 locators; contents compared with Kaibel2010 (Farkas, Cramer, Carathéodory, Weyl–Minkowski): independent. Fewer than five further passages could be compared because no other section cites a source.

Research link: none found. The README rests on Farkas' lemma as surveyed by Kaibel (2010) and names as intended use the enumeration of integer keys in sibling roadmaps on vector-valued modular functions; no published result is named as using these statements (README only).

## Not verifiable

- Boyd–Vandenberghe, *Convex Optimization*: cited as background with no locator; nothing to verify against it.

## Source issues

- none

## For the human reviewers

- Scope: the stated results are finite algebra (certificate soundness, box enumeration, orbit cover) and checker specification; no refereed source is cited as stating them; sources are one arXiv survey (Kaibel2010) and a textbook without locator (README, References).
- Scope: the README's last lines credit drafting and source review to named AI tools (README, References, closing paragraphs).
