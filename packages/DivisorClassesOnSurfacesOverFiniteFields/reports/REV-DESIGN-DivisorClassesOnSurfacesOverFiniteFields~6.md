<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7932923056 -->
Review (codex) of dafeee0

Verdict: needs_changes

**Source independence:** 15 passage comparisons across 7 source keys and supplier texts were made in the source sample above. No copied non-mathematical passage was established in that sample. Largest share: OAI26TCD, 26 of 106 source-key occurrences before References. Its contents, lines 324–341, were compared: the classical layers precede the planar/joint layers, and the package comparisons have their own layer. The joint-to-assembly order is forced by §§7.3,8.4,8.5,9.1. The additional five-passages wording audit is not certified as complete.

**Research link:** Divisor Tate, Brauer finiteness and global function-field BSD are linked by the read OAI26TCD Proposition 13.2 and Corollary 14.1, Morrow (2019), Ambrosi (2018), Kahn (2023), and Geisser–Suzuki (2020), Corollary 4.5. The formal route is separately represented by the read OpenAI classes and comparator.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry. The read comparator carries both headline forms; the cited classical theory and native scheme, tensor and cohomology objects connect the programme to the pinned libraries.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The overview's one-cycle theorem needs the pure-dimension hypothesis of §3.4.

   The first headline promises a cycle-class surjectivity statement that is not defined uniformly on the varieties allowed by the conventions. In `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, lines 17–21 quantify over every smooth projective variety and put one-cycle classes in degree `2 dim X − 2`, whereas the conventions, lines 72–76, allow disconnected varieties without requiring equal component dimensions. Take `X = ℙ² ⊔ ℙ¹` over `𝔽₂`, with `ℓ = 3`. Its dimension is 2 and `H²(X_k̄, ℚ₃(1))^F = ℚ₃ ⊕ ℚ₃`. A line in the surface contributes `(1,0)` in degree two. The curve component itself has codimension zero and class in degree zero, not degree two; the missing `(0,1)` in degree two is the class of a point on that component, a zero-cycle. Thus the ordinary classes of one-cycles cannot supply the claimed fixed degree. Even a componentwise projection of their graded cycle classes to degree two has image `ℚ₃ ⊕ 0`, strictly smaller than the target.

   Qualify just the one-cycle clause by “when X has pure dimension e ≥ 2, in degree 2e − 2 with twist e − 1”. This is already the statement of §3.4, lines 556–558, and OAI26TCD, Corollary 14.1, printed p. 74 (lines 3679–3683). Keep the general divisor clause unchanged. On two copies of ℙ² the repaired one-cycle clause has two line classes, giving the full `ℚ₃²`; on the mixed-dimensional example it no longer asserts the ill-typed comparison. This is a correction to the overview, not a request to narrow §3.4 or the filed statement.

**Summary.** The overview overstates the one-cycle theorem by omitting its pure-dimension hypothesis. The previous dual-test ownership finding is repaired, and the supplier-delivery dispute is not re-raised because the design-fix lane really excludes those files. There is one P2 finding, no small corrections and no format notes; the limitations below prevent this report from certifying the entire design.

## Verified sound

### Previous findings and the repair

| Previous finding | Passage now present | Assessment |
|---|---|---|
| F01, supplier-unit delivery | Contracts: “Addition §2.26, Universe invariance of sheaf cohomology” and “Addition §E.8, Abelian varieties in Jacobians of curves”; `design/plan.json` contains complete proposed units in both details | Not delivered, but settled as not actionable in this lane. The installed worker's `writes_package` accepts package jobs, package fixes and board fixes; its design-fix branch allows the design files and manifest, not addition files. The repair's reason is correct. This is not an assertion that the units already exist in the suppliers. |
| F02, competing dual-test target | §6.3: “takes from Mathlib and does not state as a target”, followed by `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` | Repaired. The pinned declaration at `Mathlib/LinearAlgebra/Dual/Lemmas.lean:443` is exactly double-annihilator membership over a field. The specialized argument has ceased to be a separately owned target. |
| C01, colliding §2.26 | §10.2 names “universe invariance of sheaf cohomology” beside the id | The title disambiguates the intended addition. The eventual merger still needs to allocate an unused id and update its citations. This is the previous numbering correction, not a new dependency on another revision. |

The unchanged repairs concerning the allowed differential in §5.3, the finite-extension span in §3.3(c), and the coefficient and projection laws in §10.1 remain in the text. Their relevant controls are recomputed below. No design or plan file was edited.

### Adversarial computations

These are boundary and negative-control computations, not proofs of the general theorems. Rows from an earlier review are not represented as new computations here.

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| Overview, one-cycles | ℙ² ⊔ ℙ¹ over 𝔽₂, ℓ = 3 | Fixed H²(1) = ℚ₃²; degree-two part of one-cycle image = ℚ₃ × 0; curve-component fundamental class lies in H⁰ | R01 |
| §3.4, pure-dimensional version | ℙ² ⊔ ℙ²; ℙ³ | Two line classes give basis (1,0),(0,1) of H²(1); in ℙ³, η times the plane class is the line class generating H⁴(2) | Agrees |
| §1.1 | ℙ¹/𝔽₂; Spec 𝔽₄/𝔽₂ | cl O(1) = 1, twisted F(1) = 1; untwisted F(1) = 2. For the two geometric points H² = 0 and class image = 0 | Twist and dimension-zero control agree |
| §§1.2–1.3 | ℙ¹ over 𝔽₄ viewed over 𝔽₂ | F(a,b) = (b,a), fixed module = ℤ₃(1,1); projection sends (1,1) to 1 | Integral constant-field comparison agrees |
| §2.1 | ℙ²; J = [[1,1],[0,1]] | P₂ = 1 − qT, pole order = 1 = ρ. For J, fixed dimension = 1, multiplicity = 2 | Semisimplicity is a substantive additional conclusion |
| §2.3 | ℙ² | Removed factor leaves 1; #Br = 1, determinant = 1, torsion order = 1, α = 0; RHS = 1 | Agrees |
| §2.4 | Spec 𝔽₂ ⊔ Spec 𝔽₂, n = 1, d = 0 | H⁰ = H¹ = 𝔽₂²; trace (b₁,b₂) ↦ b₁+b₂; pairing matrix I₂, determinant 1 | Sum trace gives perfect pairing; top group is not cyclic |
| §2.4 | ℙ¹/𝔽₄ | F(ah) = 2σ(a)h; F = 2 solutions are ℚ₂h; F² = 4 on K₀h, multiplicity 1 = ρ | Semilinear and linear Frobenius conditions agree |
| §3.2 | ℙ¹ over 𝔽₂(t) | Pic ⊗ ℚ₃ = ℚ₃; H²(1) invariants = ℚ₃; degree sends O(1) to 1 | Base-extension test agrees, not a proof of reduction |
| §3.3(c) | Nonsplit quadric | F exchanges ruling classes; eigenvectors (1,1),(1,−1); F² = I. Original-field span is diagonal, quadratic-field span is ℚ_ℓ² | The repaired extension-field span is necessary |
| §4.2 | A = 0 | Global and every local H¹ are 0; restriction kernel 0; cardinal 1 | Agrees, including p-primary part |
| §§4.3–4.5 | Constant E/𝔽₂ of trace 1 over 𝔽₂(t) | N₀ = 2, L(1) = q/N₀² = 1/2; r = 0, Reg = 1, χ = 1, c_v = 1, #Ш = 1; RHS = 1/2 | q^χ normalization agrees |
| §5.3 | Same E, U = 𝔸¹ | Allowed ω₀ gives volume (2/2)/(1/2) = 2. Excluded tω₀ gives 4, while stated RHS is 2 | Generator condition excludes the old counterexample |
| §6.1 | Two points distance d > 0; three-point flattening | Matrix-rank spectral point gives F(w)=2, d log₂2=d. Flattening gives wire values (2,2,1), scaled logs (a,a,0) | Excludes that flattening for three positive distances |
| §6.3, repaired comparison | Q={e₁} in 𝔽₂²; Q empty | e₂* pairs 0 with e₁ and 1 with e₂. For Q empty all functionals are tested and only t=0 passes; span empty = {0} | Pinned annihilator theorem applies |
| §6.3, precision boundary | Entropy b=−1; empty coordinate set | #Q ≤ 1/2 forces Q empty and t=0. For empty coordinates K^∅ has one vector, 0 | No exceptional nonzero vector enters |
| §6.3, m=0 and wire law | z restricts from s; π=0 | Packet (1,z) yields one word, 1 ≤ 2^(εn). π=0 satisfies transaction inequality 0≤0 but gives wire value 0 instead of distance 1 | Covering boundary and negative control agree |
| §7.1 | diag(π₅,π₆) versus diag(π₈,π₈) in dimension 32 | Difference ranks 3+2=5; distance 5/32. rk(π₅⊗π₆)=30 in dimension 256; fraction 30/256=(5/16)(6/16) | Agrees |
| §7.2 | n=27, H=9ℤ/27 | H={0,9,18}, 24 charged values; ξ=9 belongs to neither required test class | Agrees |
| §8.1 | Trivial μ₅-gerbe, characters 2 and 4 | Product character ζ⁶=ζ; charge 2+4=1 mod 5. Pullback under square map sends charge 2 to 4 | Charge direction agrees |
| §8.3 | Square-root gerbe of O(1), p=3; trivial local system | L² descends to O(1), numerical degree 1/2; L⁴ descends to O(2), degree 2/4=1/2. Trivial local system gives O^r | Numerical class independent of chosen exponent in this example |
| §8.4 | p=2, ℓ=5, P=2 | Inverse of 2 mod 5 is 3, so pushforward charge of 1 is 3 and pullback returns 1; surface rank multiplier is 4 | Agrees |
| §8.5 and §9.1 | q=4, t=16, A=C=1, d=t¹⁴, R=t¹³, s=t² | d=2⁵⁶, R=2⁵², s=2⁸; qR=2⁵⁴ ≤ d; s/R=2⁻⁴⁴ ≤ t⁻¹⁰=2⁻⁴⁰ | Parameter bounds agree; existence of rank test remains a named input |
| §§10.1–10.3 | Identity on ℙ¹; empty scheme | proj₁(1)=1 mod ℓ, zero pullback instead gives 0; empty scheme image=fixed space=0 | Projection law excludes spurious zero pullback |
| §§10.7–10.8 | Zero abelian variety | Ш=0, each primary subgroup 0, rank 0, torsion cardinal 1, local polynomials 1, continuation (1,1), χ=0, formula 1, order 0 | Both joint conclusions and headline have expected boundary values |
| Proposed universe comparison | Separably closed point | H⁰(G)=G versus lifted G; positive cohomology 0 on both sides | Boundary test only |
| Proposed Jacobian embedding | Dimension 1 | Γ=A^∨; restriction is biduality A→A, dimensions 1=1 | Boundary test only |

### Source sample and locators

Source texts were read as data, including fetched Lean files. No external code was executed. The following table states the extent of verification rather than treating a locator match as a proof audit.

| Sample | Text opened | Outcome |
|---|---|---|
| 1.1 | EtaleCohomologyFoundations §0.9, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md:1832` | Supplies finite Kummer classes, coefficient reduction and projective-space normalization. The remaining finiteness supplier sections were not individually recertified. |
| 2.1 | MOR19 Proposition 4.1, printed pp. 24–25, lines 997–1017 | Smooth projective geometrically connected case has the stated equivalence and Frobenius convention. Other alternative locators not all reread. |
| 2.4 | MIL86 Corollary 1.12 and Proposition 1.15, printed pp. 309–310, lines 385–436; MOR19 Proposition 4.1 | Finite-field duality, flat weight-one interpretation and crystalline equivalence match. OCR reverses parts of the displayed exact sequence; its full formula is not newly certified from that OCR. |
| 3.2 | AMB18 Corollaries 1.2.2–1.2.3, pp. 1–2; KAH23 Théorème 1 and Proposition 3, p. 7 | The projective reduction and extension to smooth open varieties are supported. |
| 3.3 | OAI26TCD Corollary 14.1, p. 74 | Divisor, integral and root-of-unity statements occur there; the one-cycle statement explicitly requires pure dimension e≥2. |
| 4.2 | OAI26TCD Proposition 13.2, proof, pp. 62–63, lines 3124–3133; pinned Sha definition | The source uses the henselization/completion comparison and torsion of H¹. |
| 4.5 | GS20 Corollary 4.5, printed p. 11, lines 500–513 | q^χ and conversion between the two leading-term parameters agree. |
| 6.1 | OAI26TCD Definition 2.18 and Theorem 2.20, p. 15, lines 779–802 | Positive scale, finite placement and wire distances agree; roadmap retains named-input status. |
| 6.3 | OAI26lib, SpectralPrices/Spec.lean, `Prices.Existence`, lines 17–19; ArithmeticTensorPricesPartII §8.4 | Source quantifies over every Type-valued field of prime characteristic. Supplier defines shortness, dual tests, words and asymptotic order. Its existence clause is characteristic zero only. |
| 7.1 | OAI26TCD Definitions 2.1–2.3, p. 8, lines 357–396 | Common repertoire, simultaneous error rank and growth bounds agree. |
| 8.1 | OAI26TCD Definitions 3.2–3.4, p. 19, lines 973–997 | Pointing, relative class and charge conventions agree. |
| 8.3 | OAI26TCD Definitions 3.7–3.10, pp. 20–21, lines 1061–1098 | Roots prime to p, finite-field local systems, rational numerical class and filtration agree. |
| 8.5 | OAI26TCD Theorem 5.1, p. 25, lines 1315–1326 | Constants independent of P, d≥qAR and the two rank bounds agree. |
| 10.7 | OAI26lib, LFunctions/KatoTrihan.lean, lines 17–20; TateShafarevich/Spec.lean, lines 28–30 | First class allows any prime; second supplies a prime away from p. These are internal classes, as the README says, not the full transcribed package statements. |
| 10.8 | OAI26lib, Comparator.lean, lines 22–49 | Existential packages precede the bases; dual, height, regulator, polynomial, continuation and model choices are universal in the concluding formula. The named OAI26CC function-field file itself was not in its supplied cached extraction. |

KT03 remains uncertified and GAB83 waived; neither was requested again. KAH23 is cited in the arXiv v3 numbering actually read; the manifest does not claim to certify its published renumbering.

### Changed supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | SpectralPointsOfPlacedTensors §1.1 | yes | yes | Pull request 6836, `TauCetiRoadmap/SpectralPointsOfPlacedTensors/README.md:39`: grouping and restriction. |
| 6.3 | SpectralPointsOfPlacedTensors §1.2 | yes | yes | Same file, line 58: labels and wires, including single-site behavior. |
| 6.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | Same file, line 79: placed tensors, products and transport. |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Pull request 6991, `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md:777`: every element is short outside number fields, with the full dual-test definitions. |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes | yes | `TauCetiRoadmap/EtaleCohomologyFoundations/README.md:1832`: Kummer first Chern classes. |
| 10.2 | SchemeAndStackFoundations §2.1 | yes | yes | `TauCetiRoadmap/SchemeAndStackFoundations/README.md:4650`: exact coefficient pullback with its specified constant-sheaf map. |
| 10.2 | SchemeAndStackFoundations Layer 2, universe invariance | proposal in this design | not yet a supplier section | Complete unit specified in the contract and plan; settled delivery dispute above. |

The pinned declarations opened include `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` (`Mathlib/LinearAlgebra/Dual/Lemmas.lean:443`), `ContinuousCohomology.tateShafarevich` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean:72`), `CategoryTheory.Sheaf.H` (`Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60`), `AlgebraicGeometry.Scheme.smallEtaleTopology` (`Mathlib/AlgebraicGeometry/Sites/Etale.lean:51`), `TauCeti.CoordTensor` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99`) and `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32`). Sheaf.H is Ext from the constant lifted integer sheaf and does not itself assert universe invariance. CoordTensor permits zero dimensions. The spectrum definition has addition, multiplication, unit and monotonicity laws; it contains no planar existence assertion.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, LefschetzPencilsAndVanishingCycles and MordellLawrenceVenkateshPartII. Generic dual tests belong to ArithmeticTensorPricesPartII, their double-annihilator reading to Mathlib, placed tensors to SpectralPointsOfPlacedTensors, geometric prices to ArithmeticTensorPrices and pencils to LefschetzPencilsAndVanishingCycles. PlanarPricesInPositiveCharacteristic owns its existence theorems; this design only names the filed hypotheses. RankTestsAndBlockApproximation explicitly excludes the manuscript's forms at its Scope, line 922. The strong-property route of TwistedBundlesAndHermitianPencils and the Hodge–Deligne systems of MordellLawrenceVenkateshPartII are different from the joint inputs stated here. This is a scope comparison, not an exhaustive declaration-level overlap certification.

### Mechanical checks and design-stage Lean scope

Dependency check output:

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 282 edges, 0 problem(s)
```

Section check output:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against e16f8fe5984f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Elaboration: not available (this lane does not elaborate). This is a design with no Suggested.lean; no one-tactic probe or mechanical binder inspection was run. Its four overview headlines are the divisor/one-cycle reduction, the one-variety Brauer/pole/Artin–Tate consequences, function-field BSD from SurfaceTate, and SurfaceTate from planar and joint inputs. Sections 10.3, 10.5 and 10.8 retain the package forms. Missing acceptance signatures and padding are not certified here as package-stage checks.

Downstream use: surface divisor Tate, 6 clauses: finite fields and invertible ℓ → §§1.1–1.2; components and dimensions≤1 → §§1.3–1.4; planar input → §6.1; joints → §§7.3,8.4,8.5; assembly → §9.1; package comparison → §§10.1–10.3 and the proposed universe unit.

Downstream use: divisors and one-cycles, 5 clauses: SurfaceTate → §1.2; dimension reduction → §3.1; finitely generated fields and open varieties → §3.2; integral classes and semisimplicity → §3.3; pure-dimensional one-cycle comparison → §3.4. The overview drops the final clause's hypothesis, R01.

Downstream use: function-field BSD, 7 clauses: field and places → Conventions and §4.1; all-place Ш → §4.2; local factors and continuation → §4.3; points and regulator → §4.4; components and Lie factor → §4.5; finiteness and coefficient → §§5.1–5.4 and the proposed Jacobian unit; formal-route antecedents and package quantifiers → §§10.4,10.6–10.8. These provider assignments do not substitute for the uncompleted supplier audit below.

### Filed text

The filed text is board issue 40539. Its fourteen numbered sections were compared at the level of the statements and their placement; no new departure was established. The overview correction R01 agrees with the filed §14(c), which already requires pure dimension e≥2.

| Filed section | Design location | Carriage |
|---|---|---|
| 1 | §10.1 and Conventions | Reworded packages and cycle maps |
| 2 | §10.2 | Reworded existence and uniqueness |
| 3 | §10.4 | Reworded function-field objects and universal predicates |
| 4 | §§6.1–6.3 | Named planar inputs retained; supplier definitions cited |
| 5 | §10.6 | Named resolution input and implication retained |
| 6 | §§7.1–7.3 | Rank-test definitions and named exclusion retained |
| 7 | §§8.1–8.4 | Twisted-bundle definitions and named joint retained |
| 8 | §8.5 | Named cross-to-test joint retained |
| 9 | §§1.3–1.4,9.1,10.2 | Component argument and assembly moved |
| 10 | §1.2 | MotivesAndAlgebraicCycles §7.2 cited and compared |
| 11 | §§6.2,9.1,10.3 | Geometric-price implication and divisor headline composed |
| 12 | §10.7(a),(b) | Transcribed joint inputs retained; (c) added |
| 13 | §10.8 | Formal-route headline retained |
| 14 | Layers 2–5 | Consequences expanded; proper varieties are covered by the smooth-variety statement of §3.2(b) |

Filed text: 14 sections compared; departures: none established. Exact citation-by-citation and status-by-status certification remains limited as stated below.

### Beyond the filed text

Layers 1–5 supply the expanded classical theory and a separate published conditional BSD route; §3.5 expands the lifting argument; §5.3 fixes measures explicitly; §6.3 compares the filed covering law with supplier definitions; §10.7(c) gives a published route to the first joint's conclusion. The two supplier units and the additional boundary Checks are also additions.

Source independence: 15 passage comparisons across 7 source keys and supplier texts were made in the source sample above. No copied non-mathematical passage was established in that sample. Largest share: OAI26TCD, 26 of 106 source-key occurrences before References. Its contents, lines 324–341, were compared: the classical layers precede the planar/joint layers, and the package comparisons have their own layer. The joint-to-assembly order is forced by §§7.3,8.4,8.5,9.1. The additional five-passages wording audit is not certified as complete.

Research link: Divisor Tate, Brauer finiteness and global function-field BSD are linked by the read OAI26TCD Proposition 13.2 and Corollary 14.1, Morrow (2019), Ambrosi (2018), Kahn (2023), and Geisser–Suzuki (2020), Corollary 4.5. The formal route is separately represented by the read OpenAI classes and comparator.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry. The read comparator carries both headline forms; the cited classical theory and native scheme, tensor and cohomology objects connect the programme to the pinned libraries.

## Not verifiable

- This is not a complete semantic recertification of every unchanged supplier citation, library claim, proof route or plan target. The mechanical checks passed; they do not establish those semantic claims. Unchanged sections lacking computed rows in the prior report have not all received the full requested fresh audit.
- The sampled source checks are limited to the opened texts recorded above. Not every alternative locator within the sampled sections, every unverified manifest locator, or every hypothesis in a transcribed formal comparison was independently certified.
- KT03 remains uncertified and GAB83 waived. MIL86's OCR obscures part of Proposition 1.15's display. The full comparator comparison requires the function-field statement file and the statement-comparison modules, not merely the internal classes read here.
- No external formal library was built or its proof terms audited. No claim is made that a source's proof is independently verified.
- Exact filed-text citation/status fidelity, the additional five prose comparisons, and exhaustive declaration-level overlap remain uncertified. No acceptance is inferred from the absence of another finding.
- Elaboration, the one-tactic probe, import checking of Suggested.lean and mechanical binder checking are unavailable in this design lane.

Automatic checks set aside as false positives: none newly adjudicated. The previously identified supplier-number collisions remain distinct from the proposed universe comparison; this round does not treat matching numbers as evidence of matching content.

## Source issues

- none

## For the human reviewers

- The design-fix lane excludes supplier-unit files, while the review contract requests their delivery. The complete units remain in `design/plan.json` and the README contracts. The verified lane restriction settles the previous non-actionable finding; the delivery-stage policy still needs reconciliation.
- OAI26lib is an external formalization. Any future reuse of its declaration names, binders or expressions in Suggested.lean requires a licence assessment; this design contains no Suggested.lean.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "dafeee0e0fe33d8d7e4e132766b0332e4ad744ec", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~6", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
