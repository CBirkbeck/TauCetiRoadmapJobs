<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41974#issuecomment-7930398017 -->
Review (codex) of e2ba12d

Verdict: accepted

**Source independence:** 20 passages compared with 1 source: all 15 seeded targets and the five further passages listed above. No nonmathematical copied passage or copied example collection was found. OAI26lib has the largest share, all 36 occurrences of external source keys, including conventions and bibliography. Its module headings and dependency structure were compared: §§3.3→5.3, 4.7→5.5 and 5.5→6.2→7.3 force the main order. The layers combine Graded, Simultaneous, Frobenius and Semilinear material for the final targets rather than reproducing a run of source sections. These Lean modules have no book-style table of contents.

**Research link:** OpenAI (2026), OAI26lib G/AffineResolution.lean, composes anchored presentation, ample presentation and boundary resolution in its affine-resolution argument. The README connects that argument through Parts II and I to conditional divisor-class and function-field arithmetic goals. The local composition was checked here; those external arithmetic proofs were not.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers OAI26lib's resolution modules and their supporting semilinear and Frobenius mathematics. It supplies the publication, personal-mathematics and importance tests for this formal collection. The subject is algebraic geometry; valuation rings, hyperreals, finite-dimensional modules and regular local rings connect its lowest layers to the pins.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The previous finding is repaired: both fixed-value-group statements now remain explicit targets beside their uniform generalizations. The sampled sources, mathematics, supplier interfaces and filed statements support acceptance, and the main file and both supplier additions elaborate. There are no findings, small corrections or format notes.

## Previous finding

**F01 — repaired.** In `packages/ResolutionInPositiveCharacteristicPartV/README.md`, §3.2, line 482, the added target says “Here Γ is fixed before t is chosen”; §3.3, line 509, says “Here Γ is fixed before Y_F is chosen”. Each paragraph includes the full hypotheses and conclusion, names its original declaration locator, and states its specialization from the uniform result. Lines 503 and 530 attach the filed T2 status to these forms. The added sentence in `packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`, lines 425–427, points to the fixed-Γ statement without adding an unnecessary theorem.

I checked the new paragraphs against the filed text, board issue 40705, §2(a′) and §2(a), and against OAI26lib S/CartierFrame/Adaptation.lean, `exists_adapted_spanning_set`, and S/CartierFrame/Expansion.lean, `exists_monomial_expansion`. The implication is genuinely specialization: the finite pool is chosen independently of Γ in the source construction. A fresh Lean example specializing the expansion theorem to an arbitrary fixed value group elaborated without an additional admission. The computations below include the trivial group, ℤ, lexicographic ℤ², small exponents and the nonorthogonal negative control. Searching the remaining package for choices made before parameters, uniformity and dependence found no further replacement of a filed quantifier order. The more general frame carriers were already expressly allowed in the filing.

## Verified sound

Read all 29 numbered README sections, all 62 main declarations, the two supplier units and their five theorems, metadata, manifest and addition records, and all seven numbered filed sections. Rechecked all 15 seeded targets and every changed passage. For unchanged nonsampled sections, I relied on the previous review only for its explicit computed rows: §§1.2, 1.4, 2.1–2.3, 4.1–4.2, 5.2–5.3, 6.1 and 7.1. Supplier citations were resolved anew at the supplied heads; earlier citation resolutions were not presumed current.

The package keeps arbitrary prime characteristic, including 2 and 3, and imposes no dimension cutoff or selected-prime restriction. The refinement theorem is over arbitrary ordered rational vector spaces. The local regularity input is a general local-ring p-spanning theorem. No computational resolution procedure, admitted data, option override, free predicate replacing missing mathematics, or import of another roadmap occurs. The supplier predicates in the main Lean file have concrete bodies on native carriers, acknowledge their owners, and are used to state the headline tests. The two additions have their designated owners and append at the available ids §0.27 and §5.11. The metadata correctly has `topic = "math.AG"` and `core = true`.

### Elaboration, signatures and headlines

The following were run from the pinned content checkout, one elaboration at a time:

- `lake env lean` on `packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`: exit 0, eight `declaration uses 'sorry'` warnings and no other diagnostics.
- The p-basis unit appended to a copy of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: exit 0, eleven `sorry` warnings, three from the addition.
- The semilinear unit appended to a copy of `TauCetiRoadmap/PurityForFlatCohomology/Suggested.lean`: exit 0, seventeen `sorry` warnings, two from the addition.
- A fresh `#check @name` pass on all 62 main declarations: exit 0. Finite transcendence degree in §1.3, fraction-field structure in §3.3, prime characteristic and perfectness in §§3.3, 5.4, 7.3–7.4, and the ordered rational-module structure in §4.7 survive elaboration. No binder correction is needed. Separate `#check @name` passes on all nine added supplier declarations also succeeded; their necessary binders are explicit and retained, including finite fixed field, finite dimension, locality and essential finite type where used.
- Separate one-tactic probes tried `simp`, `rfl` and `infer_instance` on every one of the eight main and five added theorems. None closed. Inspection of the pinned candidates below found no `exact` with a single existing lemma that supplies any of these conclusions. No theorem merely restates a definition, computes a Check or treats a boundary case. Probe-only tactic-linter messages do not occur in the original files.
- Two further examples elaborate: composing §§5.4, 5.5 and 7.3 gives §7.4 with precisely its advertised hypotheses; specializing §3.3 gives the restored fixed-Γ form. Their proofs add no `sorry`.

All four summary headlines are stated: bounded Cartier expansions (§3.3), ample refinement (§4.7), the resolving centre of an ample presentation (§7.3), and resolving centres from finite covers (§7.4). The other four headlines named in the module docstring are also stated: domination (§1.3(c)), ideal values (§2.4(b)), anchored presentations (§5.4), and ample presentations with vector bounds (§5.5). There is no missing statable headline and no stand-in. Every own backticked declaration name resolves in the main file; the supplier names resolve in their appended files. Multiplicative Lean values represent the README's additive log values with the stated convention, and nonzero hypotheses protect uses of the total logarithm at zero.

The downstream composition checked was:

```lean
  obtain ⟨P, hp⟩ := g.exists_presentation_admitsAnchoredFrame p hg
  obtain ⟨T, _, _, F, θ, hc, ha, hv⟩ :=
    P.exists_ample_of_admitsAnchoredFrame p hp
  obtain ⟨S, hs, _, hn, hr⟩ := P.resolves_centre p F θ hc ha hv
  exact ⟨S, hs, hn, hr⟩
```

Here `p` is prime, `k` is perfect of characteristic `p`, `A : MarkedAlgebra k K`, `g : ValuationFamily A`, and `hg : g.HasFiniteCover p`. The conclusion is `A.HasResolvingCenter`. No extra smoothness, finiteness or separability assumption was needed beyond the data carried by these types.

### Sources and the seeded sample

All locators below were opened in OAI26lib at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. The abbreviations G, S, FR, LV and LA are those defined in the README. These are formal-source files with declaration names, not paginated papers; file and declaration are the public locators, and extraction lines below identify the portions inspected. No author-flagged unverified locator remains. The manifest records the one cited work and the companion files under its existing key; no fetch or manifest change was necessary.

| Target | OAI26lib locator opened | Hypotheses and result checked |
|---|---|---|
| 1.1 Weights | G/Weight/Basic.lean, `Weight`, `Homogeneous`, `sub_lead`, lines 36–52, 62, 115 | Real valuation, leading map, linear homogeneous components and strict drop; the zero case is separate. |
| 1.3 Centred valuations and domination | G/MarkedAlgebra/Basic.lean, `CenteredValuation`, `depth`, `exists_dominating`, lines 79–82, 99, 133–139; LV/Center.lean, `exists_infinitesimal_of_subring`, lines 39–54 | Centredness and domination match. The README's finite-trdeg hyperreal route uses Abhyankar and the pinned Hahn embedding; it does not silently use the source's countable value-field construction. |
| 2.4 Shared maxima and ideal values | G/ValuationFamily/Basic.lean, `HasSharedMaximum`, `HasIdealValues`, lines 187–210; G/ValuationFamily/IdealValues.lean, `hasIdealValues_of_commonMax`, lines 225–240 | Finite nonzero homogeneous lists, positive clearing integer and difference of maxima; normalization at the zero valuation removes the constant offset. |
| 3.1 Degree and Cartier filtrations | S/DegreeFiltration.lean, `exists_degree_bound_of_frobenius`, lines 245–250; S/CartierFrame/Filtration.lean, `IsDenominator.exists_filtration`, lines 75–126 | Finite generating space, root-semilinearity, nonzero d, finite s with d²s in A, nested finite-dimensional levels and d³S₀ in A. |
| 3.3 Bounded monomial expansions | S/CartierFrame/Expansion.lean, `exists_monomial_expansion`, lines 93–140 | Perfect prime characteristic, fraction field, denominator and generating space; exponent bound and all orthogonal valuations. The proof's coefficient pool does not use Γ. Both the filed fixed-Γ statement and the added uniform statement are supported. |
| 4.3 Rays and subdivisions | G/Cox/Ray.lean, `Ray`, `remainder`, `height`, `Subdivision`, lines 23–28, 62–64, 84, 118–126; G/Cox/Subdivision.lean, `exists_subdivision`, lines 100–104, and `refinesComparisons`, lines 223–230 | Nonzero nonnegative integral ray, positive denominator, old-index comparison, bounds and preservation for integral rays. The converse about active indices is confined to embedded old indices. |
| 4.4 Conflict count | G/Cox/Subdivision.lean, `conflictCount`, lines 291–299; `exists_ray_of_degree_neg`, lines 368–385 | Counts pairs of opposing character signs realized together; the selected ray decreases the count for every qualifying subdivision. |
| 4.5 Ample frames | G/Cox/Frame.lean, `AmpleMonomial`, `HasAmpleDegree`, `activeLattice`, lines 94–108, 203–214; G/Cox/Ampleness.lean, `Anchored.ample`, `Ample.subdivide`, `Ample.hasAmpleDegree`, lines 60–95, 231–247, 335–342 | Absorption, integral pivots and lifts are distinct conditions; full active lattices, not merely full rank, supply an ample degree. |
| 4.6 Active-lattice index | G/Cox/LatticeIndex.lean, `indexPair`, lines 50–59; `FullRank.exists_ray_decreasing_indexPair`, lines 310–315 | Finite-index lattices, non-full active lattice and lexicographic descent, quantified over every subdivision. Empty points give pair (0,0). |
| 4.7 Ample refinement | G/Cox/Refinement.lean, `Frame.exists_ample_refinement`, lines 100–119 | Arbitrary points, finite axes and character indices, ordered rational values, bounds, anchoring and finite comparisons; ample degree and all refinement conclusions match. |
| 5.1 Presentations and compatible frames | G/Presentation.lean, `Presentation`, `Compatible`, `Compatible.weight_mark`, `Compatible.radius_eq_zero_iff`, lines 38–48, 68–73, 119–141 | Finite nonzero coordinates, generator and mark indices, character weights, and zero radius exactly at depth zero. Equal coordinates may have distinct roles. |
| 6.2 Centre and saturated blow-up points | G/Center/CharacterLift.lean, `Coordinates`, `CharacterLift`, `Saturated`, lines 68–103; G/Center/Blowup.lean, `exists_saturated_blowup`, lines 229–256 | Locality, all saturation clauses, finite homogeneous nonzero centre equal to C, and support equality. Essential finite type of K follows from §1.2. |
| 7.2 Frobenius generators | G/Center/FrobeniusGenerators.lean, `exists_frobenius_generators`, lines 240–253 | Saturation, character lift and Cartier expansion; retention of inactive indices, cardinal bound and ring generation, including inverses. |
| 7.3 Resolving centre | G/Center/Resolution.lean, `formallySmooth_and_isMonomial`, `resolves_boundary`, lines 129–177; FR/RegularLocalRing.lean, `IsPBasis.partialParameters`, local p-spanning/regularity statements, lines 50–53, 152–173; FR/Etale.lean, `IsPBasis.formallySmooth`, lines 115–123 | Perfect base, local finite-type points, the size bound, regularity, parameter classes, formal smoothness and the full resolving predicate. The ring-level extension is supplied by §0.27, with its own route. |
| 7.4 Finite-cover resolution | G/AffineResolution.lean, `affine_resolution`, lines 68–73 | The three successive applications give the stated conditional finite-cover result. The README correctly says this is a composition inside the proof, not a separately named source theorem. |

Five further passages were compared against their sources: the repaired §3.2 (S/CartierFrame/Adaptation.lean, lines 31–89 and 98–137), §5.4 (G/ValuationFamily/ScalarPresentation.lean, lines 66–68 and 146–149), §5.5 (G/Center/AmplePresentation.lean, lines 56–98), the semilinear unit (LA/Semilinear.lean, lines 38–42, 93–96 and 190–195), and the p-basis unit (the FR declarations above). In particular, §5.5's source construction retains the given presentation P, and the semilinear finite pool is chosen before the valuation group.

### Adversarial computations

In the line examples, k is perfect, A=k[t], K=k(t), the Cartier frame is (t) with denominator 1, and δ is a positive infinitesimal when hyperreal values are used. Additive valuations have the README's negative-order convention. Entries below cover all sampled targets, all eight main headlines, the changed targets and both supplier additions. Unchanged nonsampled computed rows from the previous review are retained as described above.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 weights | Degree weight, f=1+t, product t(1+t); trivial weight | lead f=t, f₁=t, f₀=1; W(f−lead f)=0<1; product component at 2 is t²=t·f₁. Trivial weight has lead f=f and only component 0 | signs, components and strict drop agree | none |
| 1.3 domination | t-adic; lexicographic s,t; transcendence degree 0 | x(t)=−ε; x(s/t^m)=−ε+mε²<0 for every integer m. Rank 0 gives zero valuation and depth 0 | infinitesimal scaling preserves order and centre | none |
| 2.4 ideal values | f=t³, b={t³}, b′={1}, N=1 | N r_x(f)=−3δ=b(x)−b′(x); products add maxima, finite unions take their maximum | formula and positive denominator agree | none |
| 3.1 filtration | p=2, V=span{1,t}, B=0; cusp k[t²,t³], p=3, d=t², s={t} | Levels have degree bounds 1,2,4; C₀(t²)=t and C₁(t²)=0 lie in S₀. In the cusp d²t=t⁵∈A and d³t=t⁷∈A, while t∉A | S₀ need not lie in A; the stated cleared bound does | none |
| 3.2 uniform and fixed-Γ spanning | U=span{1,t}; Γ=ℤ, lexicographic ℤ², trivial group | Orthogonality gives h(a+bt)=max(h(a),h(bt)); t={1,t} spans using exactly members below this maximum. For trivial Γ all nonzero values are 0. For U=0 the empty set spans 0 | same finite set serves each fixed group | none |
| 3.2 orthogonality control | Γ=ℤ fixed; h_c=−ord_(t−c), c≠0 | h_c(t−c)=−1<max(h_c(t),h_c(c))=0; the sublevel −1 in U is k(t−c). Infinitely many c require infinitely many distinct lines | excludes the same wrong variant in both quantifier forms | none |
| 3.3 uniform and fixed-Γ expansions | N=0,1,2; p=2 and 3 | q=(2,2,4)≤(2,4,6), and q=(3,3,3)≤(3,6,9). Y={1}; t^m=1^q t^m with m≤N<q. At N=0, V⁰=k and h(c)=0=h(1) for c≠0 | exponent and span bounds agree; fixed-Γ specialization retains them | none |
| 4.3 subdivision | Characters a=(−1,−1), b=(1,−1), radius (1,1), ray (1,1)/2 | Character remainders 0,0; s=1 gives new radii (0,0,2); weights remain −2,0. Old axes become active | bounds and old-index implications hold | none |
| 4.3 converse control | No J-indices, one zero radius, ray 1 | Old radius 0, new radii (0,0); the new axis is active although it is not the image of an old index | the recorded old-index restriction is necessary and present | none |
| 4.4 conflict count | Character (−1,2), radius (1,1), ray (2,1), denominator 1 | Dot product 1; s=1/2 gives radii (0,1/2,1/2), new character (−1,2,0); conflict count 1→0 | decreases with weights preserved | none |
| 4.5 ample frame versus ample degree | a=(−1,−1), b=(1,−1), E={0,e₁} | N=2, θ=(−2,−4): θ=3a+b, θ−2e₁=4a. Lattice has even coordinate sum, index 2, so e₁ has no integral lift | absorption alone does not falsely imply full lattice | none |
| 4.5 ample monomial | One-axis presentation, θ=−1, π=e_m, lift λ=−e_m | char π=−1, char λ=1; required shifted exponents are e_m+e_j₀, e_m, 2e_m+e_τ, all nonnegative | pivot and lift signs agree | none |
| 4.6 lattice index | Above index-two frame, then subdivision; empty X | Old index 2; new active generators e₁,e₂,(−1,−1,−1) have determinant of absolute value 1. Index pairs (2,1)→(1,1); empty X gives (0,0) | full-rank descent and empty convention agree | none |
| 4.7 ample refinement | Empty axis set; one-axis anchored frame and empty comparisons | θ=(), π=0, shifts e_i≥0 for empty axes. For the line θ=−1 already works; comparison conditions on the empty set are empty | no rank-zero obstruction or hidden nonempty-axis assumption | none |
| 5.1 compatibility | z=(1,t,t), degrees (0,0,−1), radius δ | Weights (0,0,−δ), mark value −δ, depth δ; radius=0 iff depth=0 | repeated coordinates with distinct generator/mark roles work | none |
| 5.4 anchoring | N_f=1, b_t={t}, b′_t={1} | Radii δ,0; e_b′−e_b has weight −δ=r_x(t); anchor degree is −e_b | signs and clearing integer agree | none |
| 5.5 ample presentation | Same presentation, comparison e_j₁−e_m | Dot with weights is δ≥0; character difference is 1≥0; θ=−1, π=e_m, λ=−e_m | scalar-to-vector passage keeps P | none |
| 6.2 saturated centre | R=k[t]_(t), character equation a_m=a_τ+1 | C=(t); normalized coordinates (t,1,t); invariant admissible monomials t^r, r≥0, are units exactly when r=0. Centre and boundary become units at the same local overrings | saturation, equality with C and support agree | none |
| 7.2 Frobenius generators | P={m,τ}, B={m}, Q={τ}, p=2,3 | card Q+card T=1+1=2=card P; u′_τ=t; (1+t)^(−p)(1+t)^(p−1)=(1+t)^(−1) | cardinal bound and ring generation include inverses | none |
| 7.3 resolving centre | Line at origin; imperfect-base control | Boundary (t), cotangent dimension 1=trdeg, Q has one member. Over k=F_p(s), R^p[t] misses s | regular parameter calculation works; perfectness supplies constants | none |
| 7.4 finite-cover resolution | Line; A=K=k with mark {1} | Line centre (t); field centre k, P=Q=∅, cotangent dimension 0, boundary unit ideal | both support and smooth-monomial clauses survive dimension 0 | none |
| Semilinear systems | Coordinate Frobenius on two-dimensional space over algebraic closure; no operators; zero target system | Saturated subspaces: p+1 rational lines plus 0 and E, totals 5 at p=2 and 6 at p=3. Empty operator family forces W=E. Zero operators on both sides permit all linear maps, so the joint-kernel condition matters | finite fixed field and kernel hypotheses exclude wrong variants | none |
| Local p-bases | k[t]_(t); cusp; k[η]/(η²) | Parameter t gives cotangent dimension 1=trdeg. Cusp tangent dimension is 2>1. In the thickening η≠0 but η^p=0 for p≥2, so the coefficient map is not injective | regularity bound and reducedness obstruction agree | none |

The zero ring is excluded wherever `IsLocalRing` is required, because that class includes nontriviality. Empty covers cannot cover positive-depth valuations; at depth zero the stated residual conditions apply rather than asserting domination by the original valuation. The pivot, denominator and nonzero-span conditions make the centre construction nonvacuous. The Checks do not contradict their own theorems.

### Pinned declarations and duplication by object

The pins inspected are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Searches used the objects and hypotheses, including valuation centres, Hahn embeddings, Frobenius coefficient maps, fixed semilinear subspaces, local p-spanning and character lattices, as well as the proposed names. The relevant definitions and nearby results were opened, with the following distinctions:

| Pinned file and line | Declaration or definition read | What it supplies; why it does not duplicate a new headline |
|---|---|---|
| `Mathlib/RingTheory/Valuation/LocalSubring.lean`, 115 | `LocalSubring.exists_le_valuationSubring` | A dominating valuation subring, without the infinitesimal hyperreal-valued realization. |
| `Mathlib/RingTheory/HahnSeries/HahnEmbedding.lean`, 58 | `hahnEmbedding_isOrderedAddMonoid` | Ordered additive embedding into real Hahn series; finite rank and subsequent infinitesimal embedding remain the §1.3 route. |
| `Mathlib/Analysis/Real/Hyperreal.lean`, 45, 229, 244, 256 | `Hyperreal`, `Hyperreal.epsilon`, positivity and `Hyperreal.archimedeanClassMk_epsilon_pos` | Existing ultrapower and infinitesimal, reused without constructing another value field. |
| `Mathlib/Algebra/Order/Archimedean/Class.lean`, 710 | `FiniteArchimedeanClass` | Nonzero Archimedean classes; it does not itself assert a finite number of them. The rational-rank bound supplies that finiteness here. |
| `Mathlib/RingTheory/Valuation/Basic.lean`, 81, 691; `Mathlib/RingTheory/Valuation/ValuationSubring.lean`, 164 | `Valuation`, `Valuation.IsTrivialOn`, `ValuationSubring.valuation` | Native multiplicative valuations and trivial-base condition. |
| `Mathlib/Algebra/GroupWithZero/WithZero.lean`, 403, 434 | `WithZero.exp`, `WithZero.log` | The total logarithm gives zero at the adjoined zero; the package separates nonzero computations. |
| `TauCeti/RingTheory/Valuation/Center.lean`, 77, 89, 99 | `Valuation.centerIdeal`, `Valuation.mem_centerIdeal`, `Valuation.isPrime_centerIdeal` | Ideal and primeness under the boundedness hypothesis, not the domination/embedding theorem. |
| `Mathlib/RingTheory/Smooth/Basic.lean`, 69 | `Algebra.FormallySmooth` | Projective differentials and vanishing first cotangent homology; finite type is not built into this predicate. |
| `Mathlib/RingTheory/RegularLocalRing/Defs.lean`, 52; `Mathlib/RingTheory/LocalRing/Defs.lean`, 31 | `IsRegularLocalRing`, `IsLocalRing` | Regularity includes locality and Noetherianity; locality excludes the zero ring. |
| `Mathlib/RingTheory/FiniteType.lean`, 182; `Mathlib/RingTheory/EssentialFiniteness.lean`, 40 | `Algebra.FiniteType.isNoetherianRing`, `Algebra.EssFiniteType` | Finite-type Noetherianity and the local finiteness condition actually needed at blow-up points. |
| `Mathlib/RingTheory/AlgebraicIndependent/Basic.lean`, 48 | `Algebra.trdeg` | Supremum of cardinalities of algebraically independent sets for a commutative algebra, usable also for the general local-ring addition. |
| `Mathlib/RingTheory/Ideal/Cotangent.lean`, 56; `Mathlib/RingTheory/Kaehler/Basic.lean`, 149; `Mathlib/RingTheory/Derivation/Basic.lean`, 48 | `Ideal.toCotangent`, `KaehlerDifferential`, `Derivation` | Native carriers for parameter independence and the differential argument. |
| `Mathlib/FieldTheory/Perfect.lean`, 120, 288; `Mathlib/LinearAlgebra/Dimension/Free.lean`, 343 | `frobeniusEquiv`, `PerfectField`, `Module.finBasis` | Inverse Frobenius and finite bases; not a uniform pool for all valuation filtrations. |
| `Mathlib/Algebra/Polynomial/Roots.lean`, 77; `Mathlib/GroupTheory/FiniteAbelian/Basic.lean`, 154 | `Polynomial.card_roots'`, `AddCommGroup.equiv_directSum_zmod_of_finite'` | Root-count and finite-abelian structure inputs, not the semilinear chain or frame-refinement conclusions. |
| `TauCeti/RingTheory/RegularLocalRing/Smooth.lean`, 118; `TauCeti/RingTheory/Smooth/Regular.lean`, 121 | Regular-to-formally-smooth theorem with residue-field hypotheses; `TauCeti.IsRegularLocalRing.of_formallySmooth` | Relevant comparisons; neither gives the small p-spanning hypothesis or its parameter classes. |
| `TauCeti/LinearAlgebra/Submodule/FixedBySemilinear.lean`, 81, 133 | Saturation and retraction results for fixed-vector spans | A different saturation property from W={v : every C_i(v) lies in W}; no duplicate of the finite-subspace or finite-chain-pool theorem. |

### Suppliers, order and overlaps

Every cross-roadmap use was resolved at main or the supplied open head. In the table, a README path is `TauCetiRoadmap/<cited roadmap>/README.md`; added units are `packages/ResolutionInPositiveCharacteristicPartV/additions/<slug>.md`. Pull request 7690 was read at `adf8bb9`. It adds ResolutionInPositiveCharacteristic and the two cited geometric supplier sections. The package already identifies those additions and records that this pull request must precede the port; it does not treat them as present on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions and supplier predicates | ResolutionInPositiveCharacteristic §3.2 | pull request 7690, localisations and domination | yes | Concrete containment/unit-reflection predicates agree with the main file. |
| 1.2 | ResolutionInPositiveCharacteristic §3.1 | pull request 7690, README line 170 | yes | Units, principal spans and the local generator argument. |
| 1.2 | ResolutionInPositiveCharacteristic §3.3 | pull request 7690, README line 228 | yes | Smooth off and both resolving clauses. |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main, README line 1285 | yes | Abhyankar inequality with trivial valuation on the base allowed. |
| 2.1 | DerivedDeRhamCohomology §0.23 | main, README line 296 | yes | Field p-bases and the differential-basis criterion. |
| 3.2 | PurityForFlatCohomology Layer 5, semilinear systems, §5.11 | `packages/ResolutionInPositiveCharacteristicPartV/additions/semilinear-systems.md` | yes | Clause (c) supplies the one finite pool for every recursive chain. Katz's fixed-basis result in existing §5.6 is different. |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.1 | main, README line 450 | yes | Lattice multiplicity uses primitive generators; that qualification remains in the comparison. |
| 4.6 comparison | ConeComplexesAndSubdivisions §3.2 | main, README line 486 | yes | Subdivision index formula and its nonprimitive qualification. |
| Scope and ownership | ConeComplexesAndSubdivisions §3.3 | main, README line 508 | yes | Star subdivisions of cone complexes are owned there; the family of character frames here is not that construction. |
| Scope and ownership | PurityForFlatCohomology §5.6 | main, README line 1958 | yes | Frobenius-fixed bases over algebraically closed fields, distinct from the new finite-chain-pool theorem. |
| 6.2 | ResolutionInPositiveCharacteristic §3.1 | pull request 7690, README line 170 | yes | Local principal-span argument. |
| 6.2 | ResolutionInPositiveCharacteristic §3.3 | pull request 7690, README line 228 | yes | Resolving vocabulary and its blow-up-point supplier. |
| 6.2 | LocalUniformization Layer 2, §2.6 | pull request 7690, README line 564 | yes | Minimality, local charts and finite-generation consequences. |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | pull request 7690, README line 228 | yes | Support equivalence and smooth points with monomial boundary. |
| 7.3 | LocalUniformization Layer 2, §2.6(d) | pull request 7690, README line 576 | yes | Finite centres give essentially finite type local points. |
| 7.3 | SchemeAndStackFoundations Layer 4, §4.26 | pull request 7690, README line 9129 | yes | Cotangent-independent parameter classes and principal monomial ideals, including the unit ideal. |
| 7.3 | DerivedDeRhamCohomology Layer 0, §0.27 | `packages/ResolutionInPositiveCharacteristicPartV/additions/p-bases-of-local-rings.md` | yes | Small p-spanning gives a p-basis and regularity; formal smoothness and parameter independence are also stated. |
| 7.4 | ResolutionInPositiveCharacteristic §3.3 | pull request 7690, README line 228 | yes | Full resolving conclusion. |
| addition 0.27 | DerivedDeRhamCohomology §0.23 | main, README line 296 | yes | Field p-bases and differentials; the unit supplies the ring extension through its lifting and tangent-space arguments. |
| addition 5.11 | no cross-roadmap citation | Mathlib semilinear maps, submodules and finite dimension | yes | Its own statements and source-supported finiteness route provide the new result. |

The supplied package index was read before the absence checks. Main has no second copy of this roadmap. Searches through the open roadmaps and main found no competing owner of the added local p-basis criterion or finite semilinear-chain pool. The supplier numbering is available after DerivedDeRhamCohomology §0.26 and PurityForFlatCohomology §5.10. The two Layer 1–2 vocabulary records in `additions.json` correctly point to sections owned here and need no external unit files. There is no supplier gap or cycle, and no forbidden supplier is used.

The two overlap facts were checked: LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 are indeed defined by pull request 7690, and both remain at its head. The package's report explicitly records that dependency in `packages/ResolutionInPositiveCharacteristicPartV/reports/PKG-ResolutionInPositiveCharacteristicPartV.md`, lines 239–243. No cited id is dropped, no competing addition takes either new supplier id, and no other open head changes this roadmap.

The mechanical checks returned:

```text
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at adf8bb9)
sections: 0 finding(s) against de056ae0b6ce (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ResolutionInPositiveCharacteristic, MetricUltraproductsOfNormedRings, NormalizedLinksAndModelFunctions, RankGapsOnThickCrosses, LocalUniformization (main and pull request 7690), ToroidalEmbeddings and ToroidalSemistableReduction. Resolving vocabulary belongs to ResolutionInPositiveCharacteristic; blow-up points to LocalUniformization; hyperreals to Mathlib; cone multiplicity and star subdivision to ConeComplexesAndSubdivisions. Metric ultraproducts, normalized analytic links, thick-cross boards, toroidal charts and semistable alterations are distinct from this package's marked-algebra frames. No competing owner of its ample-refinement construction was found.

### Downstream use and filed text

Downstream use: resolving centres from a finite cover, 6 clauses: perfect prime-characteristic fields → §7.4 binders; marked algebra and homogeneous boundary → §1.2; finite cover → §2.3; anchored then ample presentation → §§5.4–5.5; finite nonzero homogeneous centre and support → §6.2; smooth local points and monomial boundary → §7.3, DerivedDeRhamCohomology §0.27, LocalUniformization §2.6 and SchemeAndStackFoundations §4.26. The Lean composition above reaches exactly this conclusion.

Downstream use: ample refinement, 5 clauses: finite integer characters and ordered rational values → §4.1; bounds and anchoring → §4.1; finite comparisons → §4.2; persistence and descent → §§4.3–4.6; ample degree with integral lifts → §§4.5 and 4.7. `Frame.exists_ample_refinement` retains all five clauses.

Downstream use: bounded Cartier expansions, 5 clauses: perfect characteristic-p fields and fraction algebra → §§2.1 and 3.3; nonzero denominator → §2.1; generating space → §3.1; finite coefficient pool and exponent bound → §§3.2–3.3; every orthogonal valuation trivial on k → §3.3. Lean chooses the finite data before Γ; the restored fixed-Γ target is its verified specialization.

| Filed section, board issue 40705 | Package location | Disposition |
|---|---|---|
| §1(a)–(g) | §§4.1–4.2, 4.5, 5.1–5.2 | Reworded: definitions and compatibility claim carried. Arbitrary points and ordered rational values are the general frame theory announced in the filing. |
| §2(a′), (a), (b), (c), A-PFC | §§3.1–3.3, 5.3–5.4; PurityForFlatCohomology §5.11 addition | Reworded: fixed-Γ forms restored beside the stronger targets, with T2 status and original locators. Other statements and conditional statuses carried; the assigned supplier owns the semilinear addition. |
| §3(a)–(g) | §§4.3–4.6 | Reworded; corrected: F03, restriction of the subdivision converse to embedded old indices, as recorded by the earlier design repair. The zero-radius control above verifies it. |
| §4(a)–(c) | §§4.7, 5.5 | Reworded; corrected: F05, new inactive J-indices are contained in old inactive indices. The same-presentation conclusion is preserved. |
| §5(a), (b) | §§6.1–6.2 | Reworded: support, saturation and equality with C remain. Essential finite type of K is explicitly derived from the marked-algebra assumptions. |
| §6(a)–(c), A-DDR | §§7.1–7.3; DerivedDeRhamCohomology §0.27 addition | Reworded: local-ring, characteristic, cardinality and parameter clauses carried; the designated supplier provides all three local p-basis uses. |
| §7 | §7.4 | Reworded: headline, hypotheses, full resolving conclusion and T1-given status carried. |

Filed text: 7 sections compared; departures: none.

## Beyond the filed text

The package also supplies the assigned shared vocabulary in Layers 1–2, a finite-transcendence-degree route to hyperreal domination, explicit filtration details, uniform-before-Γ versions of the spanning and expansion targets, concrete headline signatures and separating Checks. The assigned local p-basis and semilinear supplier units are stated in their owners' generality. The present repair adds only the two filed forms and their explanatory docstring clause; it adds no new construction or source.

Source independence: 20 passages compared with 1 source: all 15 seeded targets and the five further passages listed above. No nonmathematical copied passage or copied example collection was found. OAI26lib has the largest share, all 36 occurrences of external source keys, including conventions and bibliography. Its module headings and dependency structure were compared: §§3.3→5.3, 4.7→5.5 and 5.5→6.2→7.3 force the main order. The layers combine Graded, Simultaneous, Frobenius and Semilinear material for the final targets rather than reproducing a run of source sections. These Lean modules have no book-style table of contents.

Research link: OpenAI (2026), OAI26lib G/AffineResolution.lean, composes anchored presentation, ample presentation and boundary resolution in its affine-resolution argument. The README connects that argument through Parts II and I to conditional divisor-class and function-field arithmetic goals. The local composition was checked here; those external arithmetic proofs were not.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers OAI26lib's resolution modules and their supporting semilinear and Frobenius mathematics. It supplies the publication, personal-mathematics and importance tests for this formal collection. The subject is algebraic geometry; valuation rings, hyperreals, finite-dimensional modules and regular local rings connect its lowest layers to the pins.

## Not verifiable

The external OAI development was read as source text, not built or kernel-checked. Successful elaboration of the package's admitted signatures does not prove its theorems. The ultimate divisor-class and arithmetic goals were checked as the filed motivation, not independently proved. No sampled source text was inaccessible, and no reference request is needed. The source is a formal repository rather than a refereed publication; the stated maintainer decision covers that scope issue.

Automatic checks set aside as false positives: the reported absent supplier sections are the actual additions §0.27 and §5.11; reported absent own Lean names occur in `Suggested.lean` and were included in the fresh 62-declaration check. No dependency or section-check result was set aside.

## Source issues

- none

## For the human reviewers

- The semilinear supplier signatures adapt OAI26lib `LinearAlgebra/Semilinear.lean`. The source repository declares Apache-2.0; assess attribution requirements for those adapted declarations. No external proof code was copied during this review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "e2ba12d4e7bbf4ced9981a0abe15764eaef96fb3", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
