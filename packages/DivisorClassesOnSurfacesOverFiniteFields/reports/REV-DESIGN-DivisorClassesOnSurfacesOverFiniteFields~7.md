<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7935127723 -->
Review (codex) of 970c840

Verdict: needs_changes

**Source independence:** 17 passage comparisons across 6 source keys, with no copied non-mathematical passage established; largest share OAI26TCD, 26 of 106 source-key occurrences before References. Contents compared with OAI26TCD, lines 324–341: the roadmap places classical consequences first and isolates package comparisons; §§7.3,8.4,8.5,9.1 force the joint-to-assembly order. Full wording certification of every unexamined passage remains incomplete.

**Research link:** The read Morrow variational theorem, Milne's Brauer finiteness and Artin–Tate formulas, and Geisser–Suzuki's BSD normalization connect the design to divisor Tate and global function-field arithmetic. OAI26TCD Proposition 13.2 and Corollary 14.1 link its surface argument to both headlines.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication and personal-mathematics tests. The subject is arithmetic geometry; both read comparator files carry the headlines. Milne's finite-field theory, Morrow's variational theorem and Geisser–Suzuki's BSD formulas supply research context, and native sheaf cohomology, schemes and linear algebra supply the lowest interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The concrete atlas definitions filed for the Picard packages are missing.

   The statement-file comparison cannot be read with the filed definitions of its inputs: “lines”, their “ratio” and “coboundary” are used without specifying the atlases and transition direction that the filing supplies. In `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, §10.1, lines 1361–1365, these are compressed to “atlases of units satisfying the cocycle condition”. Filed §1(b), board issue 40539, instead defines a chart containing each indexing point, transitions on the pairwise intersections, their direction (frame j divided by frame i), the stalkwise cocycle and coboundary equations, the common-refinement ratio, and the inverse-image atlas. None of those definitions appears elsewhere in the README; target 10.1 of `design/plan.json`, line 1278, also starts with packages rather than supplying them. This is a departure from a filed definition, not an objection to the README's layout. OAI26CC, TateDivisorsSurface.lean, `Atlas`, `Line`, `Coboundary`, `ratio` and `inverseImage` (extraction lines 52–80), confirms the precise objects.

   Add a short paragraph before the packages in §10.1 carrying those definitions, and include them in plan target 10.1. In the author's notation: choose U_i containing i and units g_ij on U_i∩U_j, representing frame j divided by frame i; impose g_ij g_jk=g_ik in stalks; a coboundary has g_ij=u_j/u_i; form the ratio on U_i^L∩U_i^M by dividing the restricted transitions; pull back the chart at f(i) and its transitions along f. This fixes a convention that §10.4's degree formula actually uses. On ℙ¹, with coordinate t, the O(1) frames X₀ and X₁ have transition t; reversing it gives t⁻¹ and reverses orders, 1 versus −1 at t=0. The two Picard-group quotients are abstractly isomorphic, but that does not specify the filed map from these particular atlases. No change to the package laws or headline hypotheses is needed.

**Summary.** The previous pure-dimension finding is repaired. One P2 finding remains: the statement-file layer omits the concrete atlas definitions filed for its Picard packages. There are no small corrections or format notes. The checks below provide evidence for the repaired passage and the sampled targets, but do not certify the unfinished parts of the full semantic audit.

## Verified sound

The README, corresponding plan targets and source manifest were read without modifying them. No Suggested.lean exists at this design stage. No maintainer notes were supplied.

### Previous finding and changed passage

| Previous finding | Repaired passage | Result |
|---|---|---|
| F01 in the preceding report (called R01 in its computation table) | Overview, lines 19–20: “when `X` has pure dimension `e ≥ 2` one-dimensional cycles span the invariants of `H^(2e−2)(X_{K^sep}, ℚ_ℓ(e − 1))`” | Repaired. This is the hypothesis of §3.4 and OAI26TCD Corollary 14.1, p. 74. |
| New negative control in that repair | §3.4, lines 574–579: the mixed-dimensional union contributes only the first summand in degree two, whereas the two surface components give two generators | Repaired and recomputed below. |

A search of the overview, the one-cycle statements, the plan and the pairing arguments found no further omission of pure dimension in a one-cycle headline. The pairings in §2.1 are taken after reduction to a connected smooth variety. The prior supplier-unit delivery dispute is not re-raised: the previous review settled the design-lane restriction. This does not certify that the proposed units already exist in the suppliers. The previous double-annihilator repair remains present and agrees with the pinned Mathlib declaration opened below.

### Adversarial computations

These computations check boundary cases and conventions; they are not proofs of the general theorems. The earlier report's computed rows remain evidence for unchanged passages; its general assurances are not treated as verification.

| Statement | Instances tried | Computed values on the two sides | Result / change |
|---|---|---|---|
| Overview and §3.4 | ℙ² ⊔ ℙ¹ over 𝔽₂, ℓ=3 | H²(1)^F=ℚ₃²; degree-two part of one-cycle classes=ℚ₃×0; the second component's fundamental class is in H⁰ | Excluded by repaired pure-dimension hypothesis |
| §3.4 | ℙ² ⊔ ℙ²; ℙ³ | Line classes (1,0),(0,1) span ℚ₃²; in ℙ³, η times the plane class is η², generating H⁴(2)=ℚ₃ | Agrees |
| §1.3(a),(b) | ℙ¹ over 𝔽₄ viewed over 𝔽₂ | F(a,b)=(b,a); invariants=ℤ₃(1,1); projection sends (1,1) to 1 in ℤ₃ | Integral comparison agrees |
| §1.3(c) | Same geometric permutation representation after quadratic extension | F²=I; norm of (1,0) is (1,1); norm of invariant (a,a) is (2a,2a) | Rational division by extension degree gives descent |
| §1.4 | Spec 𝔽₂; divisors of degrees 2 and 3 on a curve | H² of the point=0 and image=0; degree of D₃−D₂=3−2=1 | Both low-dimensional cases agree |
| §2.1 | ℙ² and a 2×2 unipotent Jordan block | P₂=1−qT and ρ=1; Jordan block has fixed dimension 1 but generalized dimension 2 | Semisimplicity is substantive |
| §2.2 | ℙ² and Spec 𝔽₂ | Brauer group=0, cardinality=1 in each case; all primary parts=0 | Boundary agrees |
| §2.3 | ℙ²; ℙ¹×ℙ¹ | Removed zeta factor=1 in both; determinants 1 and −1, absolute values 1; α=0, torsion orders=1, Brauer orders=1 | Both sides=1 |
| §2.3 | E×E′ over 𝔽₂ with traces 1 and 0 | Resultant=2(1−0)²=2; remaining factor=1/2; determinant absolute value=1, α=1, predicted Brauer order=1 | 1/2=1/2 |
| §2.4 | Spec 𝔽₂ ⊔ Spec 𝔽₂, n=1 | H⁰=H¹=𝔽₂²; trace (b₁,b₂)↦b₁+b₂; pairing matrix I₂ has determinant 1 | Sum trace is essential |
| §3.3(c) | Nonsplit quadric | F exchanges ruling classes; eigenvectors (1,1),(1,−1), eigenvalues 1,−1; F²=I | Extension-field span retains the second class |
| §3.5(a),(b) | ℙ² and a line | Restriction sends c₁(O(1)) to generator 1 of H²_crys(ℙ¹); F(1)=p; O(m) gives m on both sides | Three conditions agree |
| §3.5(c) | The two displayed conics over 𝔽₅ | Subtract equations: y²=z²; then x²=z²; four points (±1,±1,1). Blow-up Picard rank=1+4=5; exceptional restrictions have degree 1 versus degree 4 for O(Y) | Four exceptional coefficients and ratio 1/4 are needed |
| §4.1 | Zero abelian variety; constant elliptic curve | Fixed points of the zero module=0=A(K); E(𝔽̄₂(t)) fixed by G_K gives E(K), and for K=𝔽₂(t) these are E(𝔽₂) | No extra points in the constant example |
| §§4.2–4.5, 5.4 | Constant elliptic curve of trace 1 over 𝔽₂(t) | #E(𝔽₂)=2; rank=0; Reg=1; χ=1; all c_v=1; L(1)=2/2²=1/2; with #Ш=1 the RHS=1/2 | Sign of χ agrees |
| §5.3 | Same curve, U=𝔸¹, invariant form ω₀ | Local volume=2/2=1; adelic quotient volume=1/2; normalized volume=2. Excluded tω₀ instead gives 4 | Generator hypothesis retains the repaired value |
| §6.1 | Two points distance d; three-point flattening | F(w)=2 and d log₂2=d; three wire values 2,2,1 yield a,a,0 | Flattening cannot realize three positive distances |
| §6.3 | Q={e₁} in 𝔽₂²; Q empty | e₂* gives 0 on e₁ and 1 on e₂; empty span={0}, and only 0 is killed by all functionals | Pinned dual-annihilator lemma applies |
| §7.1 | Diagonal projections in the displayed example | Difference ranks 3+2=5 in dimension 32, distance 5/32; tensor rank 5·6=30 in dimension 256, fraction 30/256 | Agrees |
| §7.2 | n=27, H=9ℤ/27; identity-only test | H={0,9,18}; complement size=24; ξ=9 neither class. Identity test has rank fraction 1 on both classes | Distinguishes inputs, no false separating test |
| §8.1 | μ₅ characters 2 and 4 | Product charge=6=1 mod 5; square-band pullback sends charge 2 to 4 | Direction agrees |
| §8.2 | d=2 transition in README | Coefficients are I,E₂₁,0,E₁₂; xy survives in κ[x,y]/(x²,y²), vanishes on either reduced branch | Thickening matters |
| §8.3 | Square-root gerbe of O(1), p=3 | Degree from L² is 1/2; from L⁴ is 2/4=1/2 | Numerical class independent of power |
| §§8.4–9.1 | p=2, ℓ=5, P=2; q=4, t=16, A=C=1 | Charge 1/P=3 mod 5, multiplied back by P gives 1. d=2⁵⁶, R=2⁵², s=2⁸; qR=2⁵⁴≤d and s/R=2⁻⁴⁴≤t⁻¹⁰=2⁻⁴⁰ | Charge and assembly bounds agree |
| §10.1, R01 | Transition t versus t⁻¹ on the standard ℙ¹ overlap | ord₀(t)=1; ord₀(t⁻¹)=−1; ratio of t with itself=1 and its class=0 | Restore filed atlas direction |
| §§10.1–10.2 | Identity pullback on ℙ¹, ℓ=3 | proj₁(1)=1 mod 3; zero pullback would give 0; compatible projections force pullZ(id)(1)=1 | Zero pullback excluded |
| §10.3 | Empty scheme and ℙ¹ | Empty image=fixed space=0; ℙ¹ image=ℤ₃ and twisted fixed module=ℤ₃ | Rational and integral boundary forms agree |
| §§10.5,10.7,10.8 | A=Spec K | Ш=0, rank=0, torsion cardinalities=1, Reg=1, χ=0, every local polynomial=1; continuation (1,1), order 0, coefficient 1 | All nine clauses have expected boundary values |
| Proposed Jacobian unit | dim A=1 | Γ=A^∨, Pic⁰(Γ)=A, restriction is biduality, dimensions 1=1 | Boundary agrees |

### Sources and the seeded sample

The source service fetched the second file under the existing key OAI26CC with add-only semantics; the author's manifest entry was kept. The initial classification refusal was resolved by identifying the author's own repository, and no reference request remains pending. All sources were treated as data; no fetched code was executed.

| Sample | Source or supplier opened | Verification obtained |
|---|---|---|
| 1.3 | MotivesAndAlgebraicCycles §7.2, README line 1449; OAI26TCD Lemma 13.1, p. 62, lines 3084–3093 | Finite-extension restriction/norm is explicit; the source's component argument identifies invariants under the corresponding Frobenius power. Integral induced-module comparison checked directly above. |
| 1.4 | FunctionFieldArithmetic §0.2, README line 162; EtaleCohomologyFoundations §0.11, line 1899 | Degree-one divisors, not necessarily rational points, and normalized curve trace are supplied. |
| 2.2 | MIL86 Lemma 9.1, p. 349, lines 1556–1564; OAI26TCD Lemma 13.1 | The source concludes finiteness of H²(G_m), including the characteristic part, under divisor Tate. GAB83 remains waived. The complete prime-by-prime proof route was not re-proved. |
| 2.3 | MIL88 Proposition 6.4 and Remarks 6.5, 6.7, pp. 94–95, lines 930–968 | Semisimplicity hypothesis and the exponent χ(O)−1+dim PicVar match. Extraction drops parts of displayed formulas; the complete display is not certified from that extraction alone. |
| 3.4 | OAI26TCD Corollary 14.1, p. 74, lines 3679–3687; MIL86 Remark 8.7, p. 348 | Source explicitly requires pure dimension e≥2 for one-cycles. Hard Lefschetz route and twist agree. GEI21's alternative locator was not freshly checked. |
| 3.5 | MOR19 Theorem 1.4 and Corollary 1.5, pp. 7–9, lines 253–258, 325–353 | Smooth/projective, perfect-field, rational-line-bundle and ample-divisor hypotheses match. The two proof issues noted by the design are visible in the source; see Source issues. The cyclic-cover replacement is additional mathematics, not the source's proof. |
| 4.1 | JacobianChallenge §§E.3–E.4, README lines 955–993 | Dual, universal normalized Poincaré bundle, base change and biduality are supplied. All other suppliers of §4.1 have not been semantically recertified this round. |
| 5.4 | OAI26TCD Proposition 13.2, pp. 62–63; GS20 Corollary 4.5, p. 11, lines 500–513 | Finiteness route and normalized coefficient agree. KT03 remains uncertified and was not requested again. |
| 6.1 | OAI26TCD Definition 2.18 and Theorem 2.20, p. 15, lines 779–802 | Nonnegative additive/multiplicative spectral point, positive scale and wire distances match. Named-input status retained. |
| 7.1 | OAI26TCD Definitions 2.1–2.3, p. 8, lines 357–396 | Common stock, one simultaneous conjugation, combined error rank and growth conditions match. |
| 7.2 | OAI26TCD Definitions 2.5–2.6, p. 9, lines 408–425 | Symbol-independent workspace/summands and the zero/charged distinction match. |
| 10.1 | OAI26CC TateDivisorsSurface.lean, package and atlas definitions | Package comparison read; the concrete line definitions are omitted in the design, R01. |
| 10.2 | Same package definitions; Mathlib Sheaf.H; ECF §0.9 | Projection laws exclude arbitrary pullback and coefficient maps. Existence through the proposed universe unit is not an existing pinned theorem. All StatementComparison proofs were not fetched or audited. |
| 10.3 | OAI26CC TateDivisorsSurface.lean, the two Comparator theorems, lines 331–350 | Existential Picard package precedes primes and Kummer packages; finite fields, dimension≤2, closures and invertibility match. |
| 10.5 | OAI26CC FunctionFieldBSD.lean, Comparator theorem, lines 725–752; OAI26lib Comparator.lean, lines 22–49 | Existential packages precede bases and A; duals, heights, regulators, polynomials, continuations and Néron models are universally quantified in the conclusion. The library comparator supplies a term; its imported proof was not built. |

Additional wording comparisons used §4.5 against GS20 Corollary 4.5, the proposed Jacobian route against OAI26TCD Proposition 13.2, and §§8.1–8.3 against OAI26TCD Definitions 3.2–3.10, pp. 19–21. No copied non-mathematical passage was established in these comparisons. Mathematical formulas and compulsory terminology were not counted as copied expression.

### Supplier citations and ownership

The changed §3.4 has the following external Needs citations; each was opened at main. The additional rows record selected suppliers independently read this round, not a claim to have resolved every citation semantically.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | DeligneWeightsAndPurity §9.6 | yes | yes | README line 2649: rational hard Lefschetz for pure-dimensional smooth projective schemes, with Galois equivariance. |
| 3.4 | EtaleCohomologyFoundations §F.0.4 | yes | yes | README lines 442–459: equivalence for universal homeomorphisms, including cohomology and coefficients. |
| 3.4 | MotivesAndAlgebraicCycles §2.7 | yes | yes | README line 482: cup products and compatible cycle classes through the étale realization. |
| 1.3 | MotivesAndAlgebraicCycles §7.2 | yes | yes | README line 1453: finite-extension restriction/norm. |
| 1.4 | FunctionFieldArithmetic §0.2 | yes | yes | README line 162: degree-one divisor for exact constants. |
| 1.4 | EtaleCohomologyFoundations §0.11 | yes | yes | README line 1899: trace and normalized curve duality. |
| 4.1 | JacobianChallenge §E.3 | yes | yes | README line 955: dual representing algebraically trivial normalized families. |
| 4.1 | JacobianChallenge §E.4 | yes | yes | README line 976: pullback, base change and biduality. |
| 6.3 | SpectralPointsOfPlacedTensors §§1.1–1.3 | yes | yes | Pull request 6836: grouping, wires and placed tensors. |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Pull request 6991, README line 777: every scalar is short outside number fields; full dual-test and price laws. |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes | yes in its stated scope | README line 1832: normalized Kummer classes on qcqs schemes; full arbitrary-scheme package construction is not thereby certified. |

Pinned library text opened:

- `Mathlib/LinearAlgebra/Dual/Lemmas.lean:443`, `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`: membership is exactly annihilation by all functionals annihilating the subspace.
- `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60`, `CategoryTheory.Sheaf.H`: Ext from the constant lifted integer sheaf; its definition is not a universe-invariance theorem.
- `Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean:72`, `ContinuousCohomology.tateShafarevich`: intersection of kernels for a family of field extensions, in arbitrary degree. It does not identify the local coefficients with A(K_v^s); that is the extra comparison of §4.2.
- `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51`, `AlgebraicGeometry.Scheme.smallEtaleTopology`: the native small étale topology exists.

The board-package index contains no additional package entries. The closest-roadmap comparison includes the open scopes and the main scopes. RankTestsAndBlockApproximation explicitly excludes the manuscript's simultaneous approximation and rank-test forms at README line 922. Its library-shaped theorem therefore is not a second copy of §§7.1–7.3. ArithmeticTensorPricesPartII §8.4 owns the general dual-test definitions; the pinned Mathlib owns the annihilator equivalence. Those are cited in §6.3. PlanarPricesInPositiveCharacteristic proves the planar existence results; this design preserves the filed use as named hypotheses. No dependency on that later roadmap is introduced.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, LefschetzPencilsAndVanishingCycles and MordellLawrenceVenkateshPartII; geometric prices belong to ArithmeticTensorPrices, general dual-test prices to ArithmeticTensorPricesPartII, grouping and wires to SpectralPointsOfPlacedTensors, planar existence to PlanarPricesInPositiveCharacteristic, and pencils to LefschetzPencilsAndVanishingCycles. The manuscript rank-test form remains here; the strong-Brauer-property route and Hodge–Deligne systems of the other two comparisons are distinct. This is a scope audit, not exhaustive declaration-level certification.

The three reported §2.26 overlaps concern competing supplier additions rather than evidence that the universe-comparison statement is present in those revisions. The previous numbering disposition remains: the second addition to merge must receive a free id and update its citations. No new finding is based merely on those matching numbers.

Dependency check output:

```
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 282 edges, 0 problem(s)
```

Section check output:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 9339924243d6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Elaboration: not available (this lane does not elaborate). No one-tactic probe, import elaboration or mechanical binder check was performed. The four overview headlines are divisors/one-cycles, one-variety Brauer/pole/Artin–Tate consequences, function-field BSD conditional on SurfaceTate, and the surface statement conditional on the planar input and joints. Sections 10.3, 10.5 and 10.8 supply the package forms in prose. No absence or padding finding is inferred from the lack of a design-stage Lean file.

Downstream use: divisor headline, 6 clauses: finite field and ℓ invertibility → §§1.1–1.2; components and dimension≤1 → §§1.3–1.4; planar input → §6.1; joints → §§7.3,8.4,8.5; surface conclusion → §9.1; existential package comparison → §§10.1–10.3, with R01 for the omitted atlas definitions.

Downstream use: divisor and one-cycle consequences, 5 clauses: SurfaceTate → §1.2; arbitrary dimension → §3.1; finitely generated fields → §3.2; integral and root-of-unity forms → §3.3; one-cycles in pure dimension e≥2 → §3.4 and DeligneWeightsAndPurity §9.6.

Downstream use: function-field BSD, 7 clauses: base/places → Conventions and §4.1; all-place Ш → §4.2; Euler factors and continuation → §4.3; points/heights/regulator → §4.4; components and χ → §4.5; finiteness and coefficient → §§5.1–5.4; universal package quantifiers → §§10.4–10.5 and §§10.7–10.8. These provider assignments do not certify every comparison proof.

### Filed text

The fourteen numbered sections of board issue 40539 were compared for placement and statement carriage. This is not a new certification of every cited formal proof status; those limits are below.

| Filed section | Design location | Assessment |
|---|---|---|
| 1 | §10.1 | R01: concrete atlas definitions in (b) not carried; package laws retained. The projectivity presentation of (a) is not explicitly compared with the native convention. |
| 2 | §10.2 | Package existence/uniqueness retained, with added universe comparison. |
| 3 | §10.4 | Function-field objects and predicates retained in expanded prose. |
| 4 | §§6.1–6.3 | Named planar inputs and geometric-price implication retained. |
| 5 | §10.6 | Resolution input and implication retained. |
| 6 | §§7.1–7.3 | Definitions and conditional joint retained. |
| 7 | §§8.1–8.4 | Twisted-bundle definitions and joint retained. |
| 8 | §8.5 | Cross-to-test joint retained. |
| 9 | §§1.3–1.4,9.1,10.2 | Component argument and assembly distributed across these sections. |
| 10 | §1.2 | MotivesAndAlgebraicCycles §7.2 cited. |
| 11 | §§6.2,9.1,10.3 | Geometric-price implication and divisor headline compose. |
| 12 | §10.7(a),(b) | Two formal-route transcriptions retained; (c) is additional. |
| 13 | §10.8 | Conditional function-field headline retained. |
| 14 | Layers 2–5 | Classical consequences expanded; pure-dimension correction agrees with filed (c). |

Filed text: 14 sections compared; departures: R01.

### Beyond the filed text

Layers 1–5 expand the classical theory and add a published conditional BSD route; §3.5 supplies the cyclic-cover and corrected pencil arguments; §5.3 fixes measures; §6.3 compares the covering law with its general supplier; §10.7(c) removes the resolution hypothesis from the first joint's conclusion. The two proposed supplier units and extra boundary Checks are additions.

Source independence: 17 passage comparisons across 6 source keys, with no copied non-mathematical passage established; largest share OAI26TCD, 26 of 106 source-key occurrences before References. Contents compared with OAI26TCD, lines 324–341: the roadmap places classical consequences first and isolates package comparisons; §§7.3,8.4,8.5,9.1 force the joint-to-assembly order. Full wording certification of every unexamined passage remains incomplete.

Research link: The read Morrow variational theorem, Milne's Brauer finiteness and Artin–Tate formulas, and Geisser–Suzuki's BSD normalization connect the design to divisor Tate and global function-field arithmetic. OAI26TCD Proposition 13.2 and Corollary 14.1 link its surface argument to both headlines.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication and personal-mathematics tests. The subject is arithmetic geometry; both read comparator files carry the headlines. Milne's finite-field theory, Morrow's variational theorem and Geisser–Suzuki's BSD formulas supply research context, and native sheaf cohomology, schemes and linear algebra supply the lowest interfaces.

## Not verifiable

- A complete semantic resolution of every unchanged supplier citation, every proof-route prerequisite, every pinned-library claim and every proposed supplier-unit prerequisite was not completed. Passing mechanical checks does not establish that audit. No acceptance is inferred from the absence of further findings.
- The source sample is limited as indicated in its rows. Not every alternative locator in each sampled target was opened. The full StatementComparison development and its proof terms were not audited or built.
- MIL88's extraction omits portions of the displayed Artin–Tate expression. The read hypotheses, exponent and identifications, and the numerical controls, do not replace inspection of that complete display. KT03 remains uncertified; GAB83 remains waived.
- The filed text's exact source-status and citation fidelity beyond the comparisons reported above is not comprehensively recertified. The projectivity presentation noted in its first row has not received a native-definition comparison.
- Suggested.lean acceptance, one-tactic padding probes and binder inspection are unavailable in this design lane.

Automatic checks set aside as false positives: the three unresolved Comparator names are external source locators, as the References explicitly say; they are not claims about pinned declarations. The missing JacobianChallenge §E.8 is the previously settled proposed-addition delivery issue, not a newly discovered supplier section. No gate finding was suppressed.

## Source issues

- **Gap** in MOR19 at Corollary 1.5 proof, printed p. 8: the proof chooses a pencil containing an arbitrary smooth ample divisor; it should justify a pencil or reduce to a case admitting one; affects the proof.
- **Error** in MOR19 at Corollary 1.5 proof, printed p. 9: the blow-up Picard decomposition uses a single exceptional coefficient; it should allow one coefficient for each connected component of the center; affects the proof.
- **Error** in MIL86 at Lemma 6.7 and the exponent in Theorem 0.2, printed pp. 337 and 299: the torsion contribution omits a unipotent-dimension term; it should use the corrected exponent and contribution; affects a stated result; corrected in print at MIL88 §6, Lemma 6.3 and Proposition 6.4, printed p. 94.

## For the human reviewers

- The proposed supplier units remain in the design contracts and plan. The preceding review settled their nondelivery as a design-lane limitation; their actual delivery still belongs to the subsequent stage.
- OAI26CC and OAI26lib are external formalizations. Both fetched comparator statement files identify Apache 2.0 licensing. Any later reuse of declarations rather than independent statements needs the project's licence assessment.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "970c840e0d2066323e200fee58f8de92ab25bb05", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~7", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
