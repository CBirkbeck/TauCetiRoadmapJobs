Verdict: part-ii
Name: HyperfiniteLengthCategoriesPartII
Base: HyperfiniteLengthCategories
Owner: none

# Hyperfinite length categories, Part II: scales below the horizon, the residue field at a scale, legal residue families, extrema and meshes, residue integrals, sums, averages and telescoping, and the collection's fixed scales

Filed as board issue #41553. The design reads the whole filed text in
`packages/HyperfiniteLengthCategoriesPartII/filed.md`. This brief records the verdict and binds the
design to the items G1–G10 below. The most important:
- G1: forty-one other filed targets (Parts III–VI and thirty-seven more) already cite this part by its filed numbers (`§2(d)`,
  `§6`, `§12(b)`, `§13(e)`, `§14(c)`, …);
- G2–G4: §§1, 2, 4, 5 and 6 are cases of ValuationsOfOrderedFields. They import its sections and do
  not prove them a second time. Two new final targets carry the hypotheses that roadmap needs:
  ℝˢ is real closed, and ℝˢ has property (S).

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | HyperfiniteLengthCategories | target #41552, claimed; no triage file yet |
| II | this roadmap | target #41553 |
| III | HyperfiniteLengthCategoriesPartIII | target #41554, available |
| IV | HyperfiniteLengthCategoriesPartIV | target #41555, available |
| V | HyperfiniteLengthCategoriesPartV | target #41556, available |
| VI | HyperfiniteLengthCategoriesPartVI | target #41557, available |

**Why `part-ii`.** The target is a filed part of a six-part family and continues it in the same
direction. Part I builds the collection's universe: ℝˢ, internal types, transfer, the horizon,
testable types, legality and countable saturation. This part measures sizes in that universe by
scales below the horizon and takes values in the residue field at a scale. It adds residue
integrals, sums, averages and telescoping for legal families, and the collection's fixed sequences
of scales. Parts III–VI take lengths, flags and arenas with values in these residue fields. By the
board's convention for the later parts of a family, Part I is the Base (as for
SimultaneousArithmeticRealizationPartII–V and ActivationOfProjectedProductsPartII–V).

**No merge, not a duplicate.** I compared the target, object by object, with every open target and
design on the board, with main and the open roadmap pull requests, and with the pinned Mathlib and
Tau Ceti. The objects compared were: orders of magnitude at g, the horizon, scales and their order,
moderate and tiny elements, density of scales, maximal moderate subfields, the residue field R_G
with val and res, the law of R_G and its legal maps, small and light types, ε_G and near-maxima,
meshes and dials, finite-support measures and their internal transfers, slim measures, residue
integrals and expectations, residue sums and averages, telescoping over internal predicates, Q_i,
Slack_i, Cloud_i, Ej_j and internal bijections. The report has the detail.
- *ValuationsOfOrderedFields* (design #42657). It owns the general theory that §§1, 2, 4, 5 and 6
  instantiate: the convex ring P_g with m_g and the four comparison relations (its filed §5),
  fields of representatives (§8), growth classes (§9), property (S) and density (§10). Its own
  scope excludes internal sets, hyperfinite sums and legal families. Its text only *locates* the
  collection's Lean forms, as comparisons. It is a supplier, not an overlap (G2–G4).
- *NonstandardExtensionsAndTransfer* (design #42755). It owns ultrapowers of a full structure:
  overspill, saturation, hyperfinite sums and residues of hyperfinite sums at convex subrings.
  Its scope leaves the collection's own universe and legal families to this family. §§8 and
  10–13 here are counterparts in that universe; they are not restatements (G6).
- *HyperfiniteLengthCategories* Part I (#41552). It owns the universe and countable saturation
  (its §13), which §3 here cites without restating. The Base.
- *HyperfiniteLengthCategories* Parts III–VI and thirty-seven other filed targets of the same collection
  (listed under Consumers). They cite this part by section and restate other files. None of them
  restates a file restated here.
- *Main and the open heads.* `roadmaps grep` finds no residue field at a scale, maximal moderate
  subfield, scale below a horizon, residue integral or internal finite-support measure.
  "Hyperfinite" occurs only for hyperfinite factors and graphs. `Hyperreal` occurs in
  MetricUltraproductsOfNormedRings (#7675, the agreement of its ultrapower with Mathlib's) and
  ResolutionInPositiveCharacteristicPartV (#7897, ℝ* as a value field). "Overspill" occurs once,
  in HigherRecursionTheory, in another sense. The rest are homonyms.
- *Libraries.* Mathlib has `Hyperreal`, `ArchimedeanClass`, `FiniteElement`, `stdPart`,
  `IsRealClosed`, `Filter.Germ` and the Finset/Finsupp sums. It has no scale, no convex ring at g,
  no residue at a scale and no hyperfinite measure. Tau Ceti has nothing on these objects either:
  its `Order/Filter/Germ.lean` is germ algebras.

## Scope

**What this part owns.** Five layers, as filed. The order is forced: Layer 2 needs the scales,
Layer 3 the residue field and its law, Layer 4 extrema (§8(f)) and small types, and Layer 5 §§1–2.

1. *Orders of magnitude and scales* (filed §§1–4).
   - The laws of the comparison relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g. The relations themselves are
     imported (G2).
   - The horizon H, the type of scales G below it, of(x), the value v(G), the order of scales,
     moderate and tiny elements at G, and testable ⇔ |I|ₕ ≼_H 1 (§2).
   - §3 cites Part I §13 and states nothing.
   - Density of scales, with no largest scale, and the chosen mid(G, G′) (§4), with the new target
     "ℝˢ has (S)" (G4).
2. *The residue field at a scale* (filed §§5–7).
   - The maximal moderate subfield C_G ⊇ std(ℝ) and the intermediate value property for
     polynomials over ℝˢ (§5), with the new target "ℝˢ is real closed" (G4).
   - R_G, val, res extended by 0, √ on R_G and their laws (§6).
   - The law of R_G as a presented law, legality of res, lifts on testable types, the legal maps
     of R_G, and small types (§7).
3. *Extrema and meshes* (filed §§8–9).
   - ε_G, near-maxima, uniform moderate and tiny bounds, exact maxima of legal R_G-valued families
     and legal selections of maximisers (§8).
   - The clamp, the mesh [horizonN] with its dial and probe mesh, maxima on intervals, the cut
     lemma, and cap(t) (§9).
4. *Internal measures and residue sums* (filed §§10–13).
   - Finite-support measures and their internal transfers, ∫ and hsum, slim measures and their
     laws (§10).
   - Moderate mass, the bounds and ≤ₐ_s/=ₐ_s laws, residue integrals and residue expectations
     (§11).
   - Small and light types, residue sums Σ_s and Σ, their laws, normalisation and averages (§12).
   - Telescoping over the internal predicates of a small type, comparisons through a smaller scale,
     cost_f, and telescoping on [n] (§13).
5. *Fixed scales and internal permutations* (filed §14). Exponential gaps; Q_i, Qbits_i and the
   horizon formula; Slack_i, Cloud_i, Ej_j with their gaps and scales; internal bijections and
   permutations.

**Headlines of this part** (what Parts III–VI and the other consumers take): the residue field R_G
with res (§§5–6), the legal calculus of R_G and small types (§7), exact maxima (§8(e)–(f)), the
residue integral and sums with their laws (§§11–12), telescoping (§13(a)–(e)), and the fixed scales
(§14(b)–(e)).

**Imported by name and section, never restated.** The ids are the filed ones of each supplier
until its design numbers them (G7).
- *HyperfiniteLengthCategories* (Part I): §3(c) (horizonCount), §§4–5 (germs at bounded support,
  transfer), §6 (internal maps, predicates, finiteness, [n], idx), §7 (hyper arithmetic; ℝˢ an
  ordered field; std; ★exp, ★log, ⌊·⌋, ⌈·⌉, √), §8 (horizonN, testable types, probes), §§9–12
  (spaces, laws, plots, legality, closure rules, packing, presented families, selection), §13
  (extension of sequences, overspill, countable saturation).
- *ValuationsOfOrderedFields*:
  - §3 (convex valuation rings and their ordered residue fields);
  - §5(a) (P_g, m_g, P_g ⊆ P_h iff g ∈ P_h) and §5(d) (the four relations as divisibility in
    P_g);
  - §8(a)–(c), (e) (maximal subfields are ordered fields of representatives, the retraction ρ, the
    case of the finite elements);
  - §9(a), (c) (growth classes; the collection's scales as the classes below [H]);
  - §10 (property (S)) and §10(c) (density).
- *RealRootCountingAndIsolation* §1.1 (`isRealClosed_iff_forall_exists_isRoot_Ioo`, on main).
  Real closedness of ℝˢ comes from §5(c) through this section. The filing's "V §6(a)" is only
  ValuationsOfOrderedFields' citation of it (G3).
- *Mathlib*:
  - `IsRealClosed`, `intermediate_value_uIcc`, `zorn_le_nonempty₀`,
    `Subfield.mem_iSup_of_directed`, `Polynomial.derivative`;
  - `exists_lt_of_lt_csSup`, `Real.pow_div_factorial_le_exp`, `WellOrderingRel`, `Equiv` and
    `Equiv.Perm`;
  - `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`, `Finset.sum_bij`, `Finset.sum_union`,
    `Finset.sum_product`, `Finset.sum_sigma'`, `Finsupp`.

  All of these are present at the pin.

**Not in this part** (as filed): the collection's assembly of its theorems (ER/Production.lean and
its stages); standard parts (Part I says so too); length categories and flags (Parts III–IV).

## Corrections and generality (binding on the design)

- **G1. Filed numbers stay readable.** The design numbers sections `### k.n` (the worker reads only
  these as targets), with k the filed section number. A Conventions table maps every filed
  `§k(x)` to its new place, including the clauses that become citations: §1(a) maps to
  ValuationsOfOrderedFields §5(d), and §3 to Part I §13. The design may split a long section
  (§§10–12) into several `k.n`, but it keeps k. The citers are Parts I (in prose), III, IV, V and
  VI, and the thirty-seven other targets listed under Consumers. Among the ids they cite are
  §§1(a)–(b), 2(a)–(e), 4(a)–(b), 6(a)–(c), 7(a)–(d), 8(a)–(f), 9(b)–(e), 10(a)–(d), 11(b)–(e),
  12(a)–(d), 13(a)–(e) and 14(a)–(f). Every one exists in the filed text.
- **G2. §1: the relations are ValuationsOfOrderedFields'.** Its filed §5(d) defines ≼_g, ≺_g, ≤ₐ_g
  and =ₐ_g at an ordered field, with s_g = max(2, |g|), and identifies them with divisibility in
  P_g and with membership in m_g. §1(a) becomes imported notation, not a definition. §1(b), the
  list of laws (preorder, products, powers, sums with a common bound, x ≼_g 0 ⇒ x = 0, ≺ ⇒
  |x| < |y|, composition, the ≤ₐ/=ₐ laws, change of g), is this part's own section at every
  ordered field, with the filed route. The filing's "field with a linear order" level (the Lean's
  typeclasses) is not used by any statement and is dropped.
- **G3. §§2, 4, 5, 6: cite the general theorems, state the instance.**
  - §2: scales are the growth classes [x] < [H] of ℝˢ (V §9(a), (c)). Moderate and tiny at G mean
    membership in P_v(G) and m_v(G), and the closure laws come from V §5(a). This part defines
    the collection's packaging (the representative, v(⊥) = 2, of(·), testable ⇔ |I|ₕ ≼_H 1).
  - §4(a): V §10(c) with V §9(c), for K = ℝˢ, once ℝˢ has (S) (G4). The filed route repeats the
    conditions of V's route and is not planned a second time.
  - §5(a)–(b): V §8(a)–(b) for K = ℝˢ, A = P_g, C_0 = std(ℝ), once ℝˢ is real closed (G4). C_G is
    the maximal subfield given by V §8(a) (a choice). The filed Newton route (Steps 1–4, the
    collection's proof without henselianity) is named in the Source line as the collection's
    route; it is not a second proof plan. The Check at ⊥ is V §8(c).
  - §6: R_G with its order is an ordered field of representatives, isomorphic to k_g (V §8(b)),
    and res on P_g is V's retraction ρ. This part states what V does not: res extended by 0,
    val, the comparison laws in R_G read through values, √ on R_G (the filed route needs no
    algebraic closedness), and res(std r).
  - *General form* (principle 3). Besides ℝˢ, the clauses of §§2(b)–(d), 5 and 6 that are not
    already V's use only: an ordered field K, an ordered embedding ℝ → K, an element H with 1 ≺ H
    (for the type of scales), and real closedness (§§5–6). The design states those clauses for
    every such K, as final targets beside the filed ℝˢ forms, which follow by instantiation. This
    is also what makes them statable at the pins (Risks, R2).
  - Every "V §6(a)" of the filing becomes RealRootCountingAndIsolation §1.1.
- **G4. Two new final targets** (the hypotheses under which ValuationsOfOrderedFields applies):
  - (RC) ℝˢ is real closed (`IsRealClosed ℝˢ`). Route: §5(c), the intermediate value property for
    polynomials, then RealRootCountingAndIsolation §1.1. §5(c) has a complete filed route; it is
    "argued here" because the Lean proves it only inside Coefficient.lean (declaration iv, line 124). It is
    stated as a theorem.
  - (S) ℝˢ has property (S) of V §10. Route, from the filed Relation of §4: for p ∈ ℝˢ[X], x ↦ p(x)
    is the action of an internal map (induction on p, by transfer), so the conditions p_n(x) > 0
    are internal predicates and Part I §13(e) applies.

  Both belong in §§5 and 4 respectively. They are not new sections.
- **G5. §10(a) and Mathlib.** A finite-support measure on I is the same thing as a nonnegative
  finitely supported weight `w : I →₀ ℝ`, with E(f) = Σ w(i)·f(i); filed route (a) proves exactly
  this. The design states (a) through Mathlib's `Finsupp` and Finset sums: either define the
  measure as such a weight, or keep the functional form and state the equivalence as clause
  (a)(0). The laws of (a) are then the Finset/Finsupp lemmas. No second finite-sum calculus is
  developed beside Mathlib's.
- **G6. NonstandardExtensionsAndTransfer stays a comparison, unless Part I makes it applicable.**
  The filing applies no section of N, and Part I says its universe is not an ultrapower of a full
  structure. N's triage (its G1) plans every transfer-only clause of its targets 3–6 and 9–12 for
  any elementary embedding of a full structure, proper at ℕ. It names "an elementary substructure
  of 𝔉^U containing d(𝔉), the shape of HyperfiniteLengthCategories Part I's universe" as the
  intended consumer. If Part I's design establishes its universe as such an extension:
  - the design cites N §5(d)–(e) for the internal-function case of §8(b);
  - N §6(b)–(c) for the transferred finite laws of §10(b), (d) on internal integrands;
  - N §3(c) for the composition and inverse of §14(f);
  - and states here only the legal-family and residue parts.

  Otherwise these stay as filed, with the counterpart named in a Relation line (comparison). N
  §11(e) is never applied (it sums over internal subsets of one sort). The residue step it uses is
  ValuationsOfOrderedFields', as filed.
- **G7. Supplier ids.** The filing cites Part I, ValuationsOfOrderedFields and N by their filed
  numbers (`§k(x)`). The designs of all three will number sections `k.n` with a Conventions map
  (their triages say so). This design cites those ids once the designs exist and rechecks them if
  a design renumbers.
- **G8. §14 and Part I's constants.** K = 510000000 and c = 57/100000 agree with Part I §3(c). There
  horizonCount(n) = ⌈exp(exp(c·log 2^(2^(n^510000001))))⌉, so at n = idx the inner power is Q_K =
  2^(2^(idx^(K+1))) and horizonCount(idx) = ⌈exp L⌉. §14(c) depends on Part I §3(c) and §8(a)
  keeping this form. If Part I's design changes them, §14(c) and its route must follow.
- **G9. Letters.** §13(b)–(d) write g′ for a scale and h = v(g′), beside g = v(G), a hyperreal. The
  design uses a capital letter for the smaller scale (for instance F ≤ G, h = v(F)). It keeps
  ValuationsOfOrderedFields' "g" (an element of K) apart from this part's scales G (classes with
  value v(G)). Mathlib's `Small` (universe smallness) is not the collection's small type; the
  README says so, and Lean names avoid the clash.
- **G10. Direction of supply.** Part I's filed text mentions Part II §7(c) (in its §11 Relation)
  and §§10–12 (in its Manuscript line and Sources). These are forward mentions only and must not
  appear on Part I's Needs lines. The report forwards this to Part I's triage and design. This
  part never puts Parts III–VI or any consumer on a Needs line.

## Final targets

Each filed section other than §3 is a final target at the filed generality, with the changes of
G2–G5. The locator is the filed section with its Source line in the formal library (OAI26lib,
commit 25d68c0, paths under lean/OAI/NumberTheory; triage checked every line number named here).
Notation: g = v(G) for a fixed scale G; "moderate" and "tiny" are at G unless a scale is named.

1. **Laws of orders of magnitude** (filed §1(b); the relations of §1(a) are imported, G2). For
   every ordered field K and g, h ∈ K, all the laws of filed §1(b), including: if x ≼_g y and
   s_g ≼_h 1, then x ≼_h y. Source: RankCircuits/Trop/Defs.lean:21–37; Trop/Basic.lean:14,
   25–112 (mono_scale :64); Trop.lean:12–55.
2. **The horizon and the scales** (filed §2(a)–(e)).
   - (a) H > 0 and 1 ≺ H.
   - (b) Scales are the classes of x ≼_y 1 ∧ y ≼_x 1 that lie below the horizon. v(⊥) = 2,
     v(G) = max(2, |r_G|) otherwise, with v(G) ≥ 2, of(v(G)) = G, and v(of x) equivalent to x.
   - (c) G ≤ G′ iff v(G) ≼_v(G′) 1. This is a linear order with least element ⊥, and v is strictly
     increasing.
   - (d) The definitions of moderate and tiny at G, with their closure laws and monotonicity in G,
     of(x) ≤ G iff x is moderate at G, and std r moderate at every scale.
   - (e) Testable iff |I|ₕ ≼_H 1.

   General form (G3): (b)–(d) for every ordered field K with an element H, 1 ≺ H. Source:
   RankCircuits/NSA/Scale.lean:23–210 (testable_iff_card :210).
3. *(§3 is a citation of Part I §13(a)–(e); no target.)*
4. **Density of scales** (filed §4).
   - (S) ℝˢ has property (S) of V §10 (G4).
   - (a) The scales are densely ordered without a largest element.
   - (b) mid(G, G′) has G < mid(G, G′) < G′ when G < G′.

   Source: NSA/Between.lean:17–58 (dense_aux :17, mid_gap :54).
5. **The coefficient field at a scale** (filed §5).
   - (c) The intermediate value property for every polynomial over ℝˢ.
   - (RC) ℝˢ is real closed (G4).
   - (a) C_G is a moderate subfield containing std(ℝ), maximal among moderate subfields; its
     nonzero elements are not tiny.
   - (b) Every moderate x is =ₐ_g to some z ∈ C_G.

   General form: V §8 itself (G3). Source: NSA/Coefficient.lean:26–176 (coefficientChoice :28,
   iv :124, coefficient_surj :176).
6. **The residue field and the residue map** (filed §6).
   - (a) R_G is an ordered field. val is an injective order-preserving field map with moderate
     values. x = y iff val x =ₐ_g val y, x ≤ y iff val x ≤ₐ_g val y, and x < y iff
     ¬ val y ≤ₐ_g val x.
   - (b) res : ℝˢ → R_G, 0 off the moderate elements, with x =ₐ_g val(res x) and the laws of filed
     §6(b) (sums, differences, products, powers, max, min, |·|, inverses and quotients of non-tiny
     elements, res ∘ val = id, res(std r) = ofReal r).
   - (c) √ on R_G with (√x)² = max(x, 0) and val √x = √(val x), so C_G is closed under square roots
     of nonnegative elements, and res(√y) = √(res y) for moderate y.

   General form (G3) for every real closed ordered field with an ordered embedding of ℝ. Source:
   NSA/Residue.lean:29–190; NSA/ResidueLaw.lean:159–182; NSA/RTrop.lean:26–34.
7. **Legal residue families; small types** (filed §7(a)–(d)).
   - (a) The presented law of R_G, and every element is legal.
   - (b) Lifts: res of legal moderate families is legal; legality from a legal approximation; on
     testable I every legal f : I → R_G is res ∘ g with g internal and moderate.
   - (c) The legal maps listed (sum, difference, product, max, min, negation, |·|, powers, division
     by a fixed element, inversion of nonzero elements with a proof, √, res on moderate arguments
     with a proof), and the two-variable criterion.
   - (d) Small types are testable, and |I|ₕ ≤ H gives testable.

   Source: NSA/ResidueLaw.lean:16–157, 184.
8. **Extrema of legal families** (filed §8(a)–(f)).
   - (a) ε_G = 1/g^(idx+1) is positive and tiny, and 1/ε_G bounds moderate values.
   - (b) Near-maxima of bounded internal maps.
   - (c) A legal moderate-valued family has one moderate bound.
   - (d) On testable I, a legal tiny-valued family has one tiny bound b > 0.
   - (e) Exact maxima and minima of legal f : I → R_G on nonempty testable I.
   - (f) Joint internal lifts of a legal family of maps over a legal family of testable types, and
     a legal selection of maximisers (and minimisers).

   Source: NSA/Extrema.lean:29–152.
9. **Meshes and maxima on intervals** (filed §9(a)–(e)).
   - (a) The clamp to [a, b] is legal.
   - (b) The mesh [horizonN], w(i) = i/H at distance ≤ 1/H from every point of [0, 1], dial onto
     [0, 1] ⊆ R_G, and mesh(a, b) onto [a, b].
   - (c) Legal f : R_G → R_G attains its maximum on [a, b].
   - (d) The cut lemma, with the hypotheses as filed: f(x) ≺ 1 for infinite x ≥ 0, f(b) ≤ 0 for
     some b ≥ 0, r > 0 with 1 ≼ r. Then some finite x ≥ 0 has f(x) ≤ r.
   - (e) cap(t) = w(t)·g has res onto [0, res g].

   Source: NSA/MaxRange.lean:13–116; NSA/CapMesh.lean:10–31.
10. **Finite-support measures and their internal transfers** (filed §10(a)–(d)).
    - (a) Finite-support measures, their weights, support and constructions, with the laws
      (through `Finsupp`, G5).
    - (b) Internal measures, probabilities and finite sets on internal types as transfers; ∫ and
      hsum.
    - (c) Slim measures and their closure (including sums over testable J of legal families of
      slim measures).
    - (d) The laws of ∫ for slim μ and legal integrands: support, linearity, Cauchy–Schwarz,
      Dirac, normalisation, image, bind, product with exchange, and plots of integrals.

    Source: NSA/FMeasure.lean:21–283; NSA/HMeasure.lean:25–421; NSA/MeasureOps.lean:24–170.
11. **Residue integrals at a scale** (filed §11(a)–(e)).
    - (a) Moderate mass and its closure, including bind over testable I.
    - (b) For slim μ: the bounds mass·f(i) ≤ ∫f ≤ mass·f(j) on the support, moderateness, and
      ≤ₐ_s/=ₐ_s preserved when mass ≼_s 1.
    - (c) ∫ᴿ and E^R.
    - (d) The approximation identities, internal approximations on the support, and plots of
      residue integrals.
    - (e) The laws of ∫ᴿ and E^R (monotone, additive, homogeneous, nonnegative, Cauchy–Schwarz,
      constants, Dirac, image, bind, product with exchange).

    Source: NSA/REval.lean:28–371.
12. **Residue sums and averages** (filed §12(a)–(d)).
    - (a) Small and light types and their closure.
    - (b) Σ_s and Σ with their laws (insertion, spike, strict monotonicity).
    - (c) Reindexing, unions, differences, masks, products and dependent sums; legal maps agree
      with internal ones on testable subtypes.
    - (d) res(card s) > 0, normalisation, uniform expectations, and avg with its laws (strict
      monotonicity for small I, reindexing, products).

    Source: NSA/RSum.lean:26–265; NSA/RSumMore.lean:26–299; NSA/RAvg.lean:20–98.
13. **Telescoping over internal subsets** (filed §13(a)–(e)). I small at G.
    - (a) Σ_j [f(p(j) + j) − f(p(j))] = f(full) − f(empty) for a legal predecessor map p of an
      internal strict total order.
    - (b) Through a smaller scale F ≤ G with I small at F: val f ≤ₐ_v(F) 0 pointwise gives
      val Σ f ≤ₐ_v(F) 0.
    - (c) Monotone set functions through F, and exactly at F = G.
    - (d) cost_f and the ≤ₐ, ≥ₐ, =ₐ comparisons with μ, with exact forms at F = G.
    - (e) Telescoping on [n] for small [n], and ascent and descent for moderate n.

    Source: NSA/IPredTelescope.lean:20–131; NSA/IPredSum.lean:24–107; NSA/Step.lean:18–53.
14. **Fixed scales; internal permutations** (filed §14(a)–(f)), with K = 510000000 and
    c = 57/100000.
    - (a) Exponential gaps, and 1/2 ≤ log 2 ≤ 1.
    - (b) Q_i, Qbits_i: their logarithms, gaps, monotonicity and divisibility.
    - (c) L = exp(c·log Q_K), horizonN = ⌈exp L⌉, exp L ≤ H ≤ exp L + 1, 1 ≺_Q_i L for i < K, every
      Q_i below the horizon, and the scales QS_i.
    - (d) Slack_i and Cloud_i with their gaps; Cloud_i is below the horizon for i > 0.
    - (e) Ej_j with its gaps, below Q_(K+1).
    - (f) Internal bijections and the group of internal permutations, internally finite for
      internally finite types.

    Source: RankCircuits/ScaleSeq.lean:15–277; EllipticRank/Scale.lean:12–187;
    EllipticRank/ScaleEj.lean:12–99; RankCircuits/HPerm.lean:17–77.

Every route is filed and T1. The restated files contain no `sorry`, `axiom` or `native_decide`
(triage grepped all 26). The manuscript comparisons (M2 Definitions 5.21, 5.22, 7.8, 7.10,
Example 7.9 and §7.3.3) are Relation lines, not targets.

## Suppliers

On main:
- **RealRootCountingAndIsolation** §1.1 (real closed ⇔ intermediate value property for
  polynomials): target 5 (RC).
- Mathlib, as under Scope.

On the board (must precede this roadmap in the merge order; none is in
`merge-order/ORDER.txt` yet):
- **HyperfiniteLengthCategories** (Part I, target #41552, claimed): §§3(c), 4–13, as under Scope.
  The Base.
- **ValuationsOfOrderedFields** (design #42657): filed §§3, 5(a), 5(d), 8(a)–(c), 8(e), 9(a), 9(c),
  10, 10(c). Its triage lists this part as a consumer.
- **NonstandardExtensionsAndTransfer** (design #42755): filed §§3(c), 4(a), 4(e), 5(d)–(e),
  6(b)–(c), 7(a), 9(b), 10(d), 11(e), as comparisons, or as inputs under G6. Its triage lists this
  part as a consumer, and it must already precede Part I.

Additions to suppliers: none. The filing asks no supplier for an addition, and none is needed.
Every input is stated where it is cited (report, "Supplier statements checked").

Merge order: after Part I, ValuationsOfOrderedFields and NonstandardExtensionsAndTransfer, and so
after MetricUltraproductsOfNormedRings (ORDER.txt line 512); before Parts III–VI and the consumers
below.

## Consumers

Filed targets that cite this part by section (G1). Each item lists the sections it cites.

- **HyperfiniteLengthCategoriesPartIII** (#41554): §§1, 2(c), 2(d), 5(a), 6(a), 7(d), 12, 12(b),
  13(a), 13(c), 13(d), 13(e).
- **HyperfiniteLengthCategoriesPartIV** (#41555): §§1, 2, 2(a), 2(d), 6(a)–(c), 7(b), 7(d),
  8(c), 8(e), 8(f), 9(b), 9(e), 10(b), 11(d), 11(e), 12, 12(a), 13(a).
- **HyperfiniteLengthCategoriesPartV** (#41556): §§1, 1(b), 2, 2(b), 2(d), 2(e), 4(a), 6, 6(a),
  6(b), 7, 7(b), 7(c), 8, 8(b), 8(c), 9(b), 10–12, 10(a), 10(d), 11(b)–(e).
- **HyperfiniteLengthCategoriesPartVI** (#41557): §§1, 2, 6–9, 6(a), 7(b), 8(a), 8(f), 9(b), 9(c),
  10, 11, 11(d), 11(e), 12–13, 12(b), 13(e), 14.
- **GlobalAndLocalRegisters** I–V (#41566–#41569, #41571); **RestrictionSpacesOfStations** I, II,
  III, V, VI (#41560–#41562, #41564, #41565); **SamplingFromExpandingNets** (#41558);
  **SimultaneousNearMinimizers** (#41572, §§1(a), 2(a), 10(a)); **ObstructionToMixing** I–III
  (#41706–#41708); **InterpolationAtRetainedPlaces** I–V (#41808–#41812);
  **ExtractionOfGaussianFlags** I–IV (#42163–#42166); **VerticalFluxReduction** I–III
  (#42191–#42193); **RestrictionToSynchronizedIntervals** I–VIII (#42327–#42334);
  **InternalWeakCurves** I–II (#42777, #42778). The report lists the ids each one cites.
- **HyperfiniteLengthCategories** Part I mentions §§7(c) and 10–12 in prose only (G10).

None of them asks this part for an addition.

## Sources

- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, paper.pdf in the preprint's folder.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`, under the same key
    as the sibling families' manifests. Machine-written, not refereed.
  - Locators checked in the PDF text (printed pages equal page positions):
    - Definitions 5.21 "Internal sets and scales" (moderate, negligible, equal through A) and 5.22
      (subpower bounds, power gap), both p. 80;
    - §7.3.3 "Taking direct sums over an internal family", p. 131, whose opening paragraph says
      that nonnegative residues have square roots;
    - Definition 7.8 "Legal scalar families" with the two paragraphs after it (uniform moderate and
      negligible bounds, closure, near-maximisers, positive measures of moderate mass,
      Cauchy–Schwarz, telescoping on moderate lists), Example 7.9 "Zero in the residue field" and
      Definition 7.10 "Family axioms" (short = moderate size), all p. 132.

    Every M2 claim in the filed Relation and Source lines agrees.
- **OAI26lib.** The formal library in the same repository at 25d68c0. Apache-2.0; author-page;
  certified. It is keyed by RankCircuits/NSA/Residue.lean; the other 25 restated files were read
  through the sources service at the same commit. Every line locator in the Final targets
  matches the declaration it names (report).
- **The tree.** The roadmaps under Suppliers: RealRootCountingAndIsolation on main; the board
  briefs of ValuationsOfOrderedFields and NonstandardExtensionsAndTransfer with their filed texts;
  the filed text of Part I (board issue #41552).
- No book or paper is needed. No references request was filed, since every text could be read.

## Risks

- **R1. Sequencing.** Part I is a claimed target with no triage file. ValuationsOfOrderedFields and
  NonstandardExtensionsAndTransfer are available designs outside the merge order. The design
  waits until all three are accepted and ordered, then maps G7's ids. Re-planning the universe,
  convex rings, fields of representatives or density here is not an option. If
  ValuationsOfOrderedFields stalls, the filed routes of §§4–6 are complete without it, but citing
  them would make this part a second owner. The fallback is to wait, not to restate.
- **R2. The acceptance test.** ℝˢ, internal types, testable types and legality are Part I's
  definitions and are in neither library. At the pins, Suggested.lean can state:
  1. target 1 (laws of the relations at every ordered field, with the relations as simple
     definitions written as ValuationsOfOrderedFields' Suggested.lean writes them);
  2. the general forms of G3 (targets 2(b)–(d), 5, 6 for an ordered field with an embedding of ℝ,
     an element H with 1 ≺ H and real closedness), with C_G defined from a *proved* Zorn existence
     (the Lean's ten-line proof by `zorn_le_nonempty₀` and `Subfield.mem_iSup_of_directed`), never
     from a choice on a sorry'd existence;
  3. target 10(a) (finite-support measures through `Finsupp`).

  The clauses over ℝˢ, legal families, internal measures and §14 are recorded as not statable
  until Part I's definitions exist, as the sibling families record theirs. No sorry'd data, no
  `set_option`.
- **R3. Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and
  library, consulted as text; nothing was built. Triage checked by hand the mathematics of every
  section's statement and route (report, "Checks of the filed mathematics"). It found no error.
  The design rechecks what it rewrites.
- **R4. Citers already use filed numbers** (G1). Renumbering without the Conventions table would
  leave forty-one targets citing ids that do not exist.
- **R5. Size.** Fourteen sections; §§10–12 have long clause lists. The design may split them into
  several `k.n` in their layer, keeping k (G1).
- **R6. N's general form** (G6). Whether §§8(b), 10(b), 10(d), 14(f) cite N or stay as filed
  depends on Part I's design. Either is acceptable, but neither may state the same clause twice.
- **R7. Homonyms** (G9): "scale" (an element g in ValuationsOfOrderedFields, a class G here);
  `Small`; "mesh" (ArithmeticTensorProductFormulaPartVI owns meshes of another kind); "slim",
  "light", "legal" (the collection's words, defined at first use).
- No foundation far above the library is needed. Every route uses Mathlib (sums, `IsRealClosed`,
  the intermediate value theorem, `sSup`, `exp`, well-orders, `Equiv`), Part I's transfer and
  saturation, and the named supplier sections.
