Verdict: part-ii
Name: ContinuousRankLatticesAndFiltrationsPartIII
Base: ContinuousRankLatticesAndFiltrations
Owner: none

# Continuous rank lattices and their filtrations, Part III: metric lattices without limit axioms, sorting inequalities, closed sets and extension, and lattice-valued parts over subsets of the line

This target was filed as board issue #39751 under the name MetricLatticesAndFiltrationsWithFiniteSecondMoment. It is the first part (filed §§1–6) of a family. The later parts (filed §§7–18) treat the filtrations with finite second moment of a complete metric lattice and have not been filed yet.

## Verdict and name

**Part of the base, not a new roadmap.** The filer searched main only. The open roadmap pull request #6941, ContinuousRankLatticesAndFiltrations (the base), plans the same objects. Its source is the readable edition of the same proofs (AAC26). Its board package is accepted, and it is sixth in the merge order.

- **Same lattices.** A real-valued lattice in the base's sense (base 1.1) has four conditions on a function val : L → ℝ: (i) the modular law, (ii) strict increase, and (iii), (iv) limits along bounded monotone sequences.
  - A filed metric lattice (F3) has (i) and (ii) and carries the metric rd(a, b) = val(a ⊔ b) − val(a ⊓ b).
  - A filed complete metric lattice (F4) adds ⊥, ⊤, val ⊥ = 0 and completeness of rd.
  - T4 below proves that (iii)–(iv) hold exactly when rd is complete. So the filed complete metric lattices are the base's continuous rank lattices.
- **Same statements.** For these lattices the base already states:
  - modularity, rel and its triangle inequality, rd as a metric with val 1-Lipschitz, and the joint Lipschitz inequality (base 1.1–1.2). The last is the filed sorting inequality of exponent 1.
  - directed joins as rd-limits, completeness, the complete-lattice structure and intervals (base 1.3);
  - the classical examples, which are the filed Instances (base 1.4).
- **Same maps.** ContinuousRankLatticesAndFiltrationsPartII 8.2(a) (open pull request #7002, merge order 504) states that a monotone map with val′∘f = val and f(⊤) = ⊤ does not increase rel, hence rd. That is filed §5(a).
- **The filtrations of the filed name are the base's.** The filtrations with finite second moment are the base's square-integrable filtrations: base Layers 3–8, and their CAT(0) cone in Part II Layer 7. The source's own folder, Lib/ValuedLattice/RealFiltration, describes decreasing left-continuous families with finite second moment, their distance and completeness, and their CAT(0) cone.

A roadmap under the filed name would plan the base's objects a second time.

The filed material that the base does not own continues the base in the same direction. It is more lattice theory of the same lattices:

- at a generality the base does not state: any pseudometric with a sorting inequality, monotone (not strict) val, and no limit axioms;
- with maps, closed sets and closures between the base's lattices;
- with a measure-type construction of lattice elements over subsets of ℝ.

That is a Part of the base. ContinuousRankLatticesAndFiltrationsPartII exists (CAT(0) geometry), so this one is **Part III**. It uses the base throughout and Part II only for 8.2(a).

- **Name.** ContinuousRankLatticesAndFiltrationsPartIII is unused on main, in the 414 open roadmap pull requests and on the board. The filed name does not fit: this part contains no filtration, and the filtrations it announces belong to the base.
- **No merge.** No open target or design on the board plans lattice valuations, metric lattices or square-integrable filtrations. The report lists what each listed job covers; PrimePowerFiltrationSystems, for example, has entropy filtrations of variables on a Gaussian geometry, a different object. The base and its Part II are packages and pull requests, not open board jobs.
- **Not a duplicate.** Several filed items are planned nowhere: filed §1 in general, §2 for monotone val, §3 without limit axioms, §4(f), the net classes of §4(b), §5(b)–(e) and §6. The report gives the searches.

## Numbering used in this brief

- F1–F6 are the filed §§1–6, with their parts (a), (b), …. T1–T8 are the final targets below.
- "Base k.n" is section k.n of ContinuousRankLatticesAndFiltrations, the same at the head of #6941 and in its board package. "Part II k.n" is ContinuousRankLatticesAndFiltrationsPartII.
- The later filed parts will cite F1–F6 by filed number. The design must publish a table from filed §§1–6, part by part, to its own sections. The table must also mark the filed items that are imported from the base or Part II (Scope, second list).

## Notation and names the design should use

- Use the base's notation throughout:
  - val for the filed dim;
  - rel(a, b) = val a − val(a ⊓ b);
  - rd(a, b) = val(a ⊔ b) − val(a ⊓ b);
  - "real-valued lattice" and "continuous rank lattice" in the base's sense.
- Use these names for the weaker structures. They do not collide with the base's names.
  - An *isotone valuation* on a lattice is a function val with (V1), the modular law, and (V2), monotonicity. The filed text calls this a "lattice with dimension".
  - A *positive valuation* satisfies (V1) and is strictly increasing. Both terms are Loc10 Definition 3.
  - A *metric lattice* is a lattice with a positive valuation and a metric whose distance is rd (filed §3). Loc10, after Lemma 4, warns that the term is used loosely and says "valuation metric lattice". The design defines it once.
- For the filed "complete metric lattice", use the base's "continuous rank lattice", which T4 justifies, and record the filed name as a synonym.
- Do not use the source's class name "valued lattice". It is too close to the base's "real-valued lattice", which assumes more.

## Generality decisions

- **G1. No limit axioms.**
  - F2 and F3 are stated for isotone and positive valuations, without the base's conditions (iii)–(iv) and without ⊥ or ⊤.
  - Base 1.1–1.2 state modularity, the metric and the joint Lipschitz inequality only for real-valued lattices, but their routes use only (i)–(ii).
  - The source family needs the general case. The lattice of filtrations, ordered stepwise and valued by the mean, has a positive valuation and no greatest element (source RealFiltration/Basic.lean, module docstring and `eq_of_le_of_mean_le`). It is therefore not a real-valued lattice.
  - Each statement of T2–T3 that the base states for real-valued lattices names the base section as its special case. Its route is the same computation and is not written twice.
- **G2. The bridge to the base (new).** A metric lattice satisfies the base's (iii)–(iv) exactly when rd is complete (T4). Every filed statement about complete metric lattices that the base already proves is imported through T4 and not restated.
- **G3. The quotient of an isotone valuation (new).** The filed §3 Check stops at the pentagon, where an isotone valuation gives only a pseudometric.
  - The general fact is that rd is a pseudometric satisfying the sorting inequality of exponent 1 whenever val is isotone. The filed routes of §3(a), (e) and (h) use only (V1) and (V2).
  - Hence the separation quotient is a lattice, by Tau Ceti `SeparationQuotient.instLattice` for topological lattices. val descends to it as a positive valuation, and the quotient is a metric lattice.
  - The measure algebra of base 1.4(b), the separation quotient of Tau Ceti `TauCeti.FiniteMeasuredSets`, is the instance.
- **G4. Closed sets in any complete lattice.** F5(b) is already stated for a complete lattice with a topology having Mathlib's `InfConvergenceClass`. F5(c), minimal elements of closed sets by Zorn's lemma, holds at the same generality with the same route.
  - Its dual, maximal elements above, holds under `SupConvergenceClass`.
  - Continuous rank lattices are an instance, by T5(a).
- **G5. Extension from a dense sublattice.** In F5(e) the map g is only used on S.
  - The design states it for g : S → L′ monotone on S with val′(g a) = val a for a ∈ S. The filed version assumes g monotone on all of L, which is a special case.
  - The extension is unique, because val-preserving maps are continuous (Part II 8.2(a)) and S is dense. Uniqueness is part of the statement.
- **G6. Parts over subsets of the line.** The filed part looks only at points of U ∩ [0, 1], and its bound assumes dyadic lengths and the rate val ⊤.
  - The window is only an intersection: the filed P_e(U) is the windowless part of U ∩ [0, 1]. The design defines the part with no window.
  - The bound holds with any rate c ≥ 0 in place of val ⊤ and any lengths ℓ_k > 0 tending to 0 in place of 2^(−k). The filed route goes through with M > c in place of M > val ⊤.
  - It holds for every U ⊆ ℝ of finite outer measure. The filed §6(c) becomes the case c = val ⊤, ℓ_k = 2^(−k), applied to U ∩ [0, 1].
- **G7. Normalisation (Check only).** A complete metric lattice requires val ⊥ = 0.
  - The filed §4 Check notes that the order dual with −val is not one unless val ⊤ = 0.
  - With val ⊤ − val, the order dual of a continuous rank lattice is again one. The design adds this as a Check of T3(k).

## Scope

### Owned here

- Pseudometric lattices with the sorting inequality of exponent p ≥ 1. Two consequences: uniform continuity of ⊓ and ⊔, the closed order, and a completeness criterion through monotone Cauchy sequences.
- Isotone valuations: the rules of rel, the pseudometric rd, and the separation quotient as a metric lattice.
- Positive valuations and metric lattices without limit axioms:
  - the characterisation of metric lattices;
  - distance formulas, and modularity;
  - convergence of comparable families;
  - the sorting inequality of exponent 1, and val as 1-Lipschitz;
  - Lipschitz bounds for monotone maps, and the order dual.
- The equivalence of the base's real-valued lattices with metric lattices whose metric is complete.
- In continuous rank lattices, these further results:
  - monotone nets with bounded val converge to their supremum, so Mathlib's `SupConvergenceClass` and `InfConvergenceClass` hold;
  - subadditivity of val on finite and arbitrary joins;
  - the bound of rel(a, b) by rel(a, c ⊔ b) + val c.
- Closed sets in complete lattices with these convergence classes, minimal and maximal elements of closed sets, and closed sublattices of a continuous rank lattice, including the closure of a generated sublattice.
- Existence and uniqueness of the val-preserving extension of a monotone map from a dense sublattice.
- The part of an interval-indexed family over a subset of ℝ, with the union law and the bound by outer Lebesgue measure.

### Filed items imported, not restated

| Filed item | Owner |
| --- | --- |
| §3(c), modularity of a real-valued lattice | base 1.1, as the special case of T3(c) (G1) |
| §3(i), val 1-Lipschitz; §3(h) for real-valued lattices | base 1.2(b), 1.2(c), as special cases of T3(i), T3(h) |
| §4(a), §4(b) for directed sets: least upper bounds and val of them | base 1.3(b), via T4; the net and class forms are T5(a) |
| §4(c), §4(d): every subset has a join; complete lattice | base 1.3(d) (`IsContinuousRankLattice.exists_isLUB`) |
| §4(e): 0 ≤ val ≤ val ⊤, the extreme cases | base 1.1, remarks after the Theorem |
| §4(g): the interval below S | base 1.3(e), the case b = ⊥ |
| §5(a): val-preserving maps are 1-Lipschitz | Part II 8.2(a), rel′(f u, f v) ≤ rel(u, v), summed with rd = rel + rel |
| Instances (i), (ii), the subspaces of a finite-dimensional space | base 1.4(a), (b), used here in Checks only |

### Not in this roadmap

- **Square-integrable filtrations.** This means the filtrations with finite second moment of the filed name and of the later filed parts (filed §§7–18). The base owns them in Layers 3–8: definition, distance, completeness, density, convolution and integrated degrees, which include the Lovász-type integrals. Part II owns the CAT(0) cone, maps of lattices, opposite filtrations, the canonical filtration and ultralimits, in Layers 6–10.
- The classical continuous rank lattices (base 1.4). VonNeumannAlgebras V5.LatticeFinite owns the modularity of the projections of a finite von Neumann algebra. Filed Instance (iii) is a remark here, as the filer wrote.
- Spectral measures and projection-valued measures. The part over a set imitates a spectral subspace, but no operator enters.
- The source's lemma on order embeddings and intervals (Basic.lean, `Set.mem_uIcc_of_apply`) is not stated, as filed. Its two general metric lemmas enter only through their Mathlib forms, as filed.

## Final targets

Every target has a complete route from Mathlib, Tau Ceti, the base, Part II 8.2(a) and earlier targets; this is the filed status T1. File paths are under src/ of LSABC26 at commit 6b1a33c, and the listed declarations locate the material.

### T1. Sorting lattices (F1)

Let X be a lattice with a pseudometric d and p ≥ 1 a natural number. Assume that d(x ⊓ y, x′ ⊓ y′)^p + d(x ⊔ y, x′ ⊔ y′)^p ≤ d(x, x′)^p + d(y, y′)^p for all x, x′, y, y′.

- (a) Meets and joins move by at most the sum of the moves of their terms: d(x ⊓ y, x′ ⊓ y′) ≤ d(x, x′) + d(y, y′), and the same for ⊔.
- (b) ⊓ and ⊔ are uniformly continuous on X × X, so X is a Mathlib `TopologicalLattice`.
- (c) If d is a metric, X has Mathlib's `OrderClosedTopology`.
- (d) Suppose d is a metric and every increasing or decreasing Cauchy sequence converges. Then X is complete. The route is the filed one: joins of tails, then their meets.

Locators: Lib/ValuedLattice/Basic.lean, `IsSortingLattice`, `IsSortingLattice.dist_inf_le`, `IsSortingLattice.dist_sup_le`, the two instances that follow them, and `completeSpace_of_monotone_or_antitone`.

Checks:
- For p = 0 the inequality holds in every lattice with a pseudometric.
- In the subsets of {1, 2} with the symmetric-difference count, the inequality holds for p = 1, as an equality at x = y = ∅, x′ = {1}, y′ = {2}, and fails for every p ≥ 2.
- Base 1.2(c) is the case p = 1 for real-valued lattices.

### T2. Isotone valuations and relative ranks (F2, G3)

Let L be a lattice and val : L → ℝ satisfy (V1) val(a ⊔ b) + val(a ⊓ b) = val a + val b and (V2) monotonicity.

- (a)–(i) are the nine rules of F2, verbatim in content: the supermodularity of x ↦ val(u ⊓ x); and the rules of rel, namely nonnegativity and the two formulas, the difference formula, the triangle inequality, monotonicity in each argument, subadditivity over a meet, the two absorption rules, the sorting inequality for rel, and, when L has ⊤, subadditivity over finite meets.
- (j) (G3) rd is a pseudometric with rd = rel(a, b) + rel(b, a), and it satisfies the sorting inequality of exponent 1. Hence (T1(b)) the separation quotient of (L, rd) is a lattice (Tau Ceti `SeparationQuotient.instLattice`). val descends to a positive valuation on it, the quotient is a metric lattice, and the quotient map preserves ⊔, ⊓ and val.

Locators:
- Basic.lean: `submodularGap`, `ValuedLattice`, `MetricLattice.val_inf_supermodular`, `relVal` and the `relVal_*` lemmas, `val_sub_val`, `relVal_finset_inf_le_sum`.
- Loc10 Definition 3 (valuations, isotone, positive) and Lemma 4 (the valuation pseudometric, stated there for distributive lattices). These are a classical comparison.
- Tau Ceti `TauCeti.IsSubmodular`: (V1) says that val and −val are both submodular, as filed.

Checks:
- The filed pentagon with values 0, 1, 1, 1, 2 at 0, a, c, b, 1. This is an isotone valuation on a non-modular lattice with rd(a, c) = 0. Its quotient identifies a with c and is the four-element Boolean lattice with values 0, 1, 1, 2.
- The sets of finite measure of a measure μ, valued by the real measure (Tau Ceti `TauCeti.FiniteMeasuredSets`). The quotient of (j) is the measure algebra of base 1.4(b).

### T3. Metric lattices (F3, G1)

A metric lattice is a lattice L with a positive valuation val and a metric whose distance is rd. The parts:

- (a) If val satisfies (V1) and is strictly increasing, rd is a metric. Conversely, val is strictly increasing in a metric lattice. This is the filed statement, which the filer marks as their own.
- (b) For a ≤ b, rd(a, b) = val b − val a. rel(a, b) ≤ 0 exactly when a ≤ b.
- (c) L is modular (Mathlib `IsModularLattice`).
- (d) If every u_i is comparable with a, then u_i → a along a filter exactly when val u_i → val a.
- (e) rd(a, b) = val a + val b − 2·val(a ⊓ b) = rel(a, b) + rel(b, a), and rel(a, b) = rd(a ⊓ b, a).
- (f) and (g) are the two triangle relations of F3(f), (g).
- (h) The sorting inequality of exponent 1 holds; so T1(b), (c) apply.
- (i) val is 1-Lipschitz, and so is u ⊓ ·.
- (j) A monotone f : L → L′ into a metric lattice with val f(a ⊔ b) − val f(a ⊓ b) ≤ val(a ⊔ b) − val(a ⊓ b) is 1-Lipschitz.
- (k) The order dual with −val is a metric lattice, complete when L is. G7 adds a Check.

Base 1.1 (modularity, rel = 0 exactly on ≤) and 1.2(b), (c) are the cases of (b), (c), (h) and (i) for real-valued lattices (G1).

Locators: Basic.lean, `MetricLattice` and the lemmas from `dist_of_le` to `dist_apply_le_of_val_sub_le`: `eq_of_le_of_val_le`, the `IsModularLattice` instance, `relVal_nonpos_iff`, `tendsto_iff_tendsto_val`, `dist_eq_val_add_sub`, `dist_add_dist_eq`, `dist_add_dist_sub_le`, `relVal_eq_dist`, `dist_eq_relVal_add_relVal`, the `IsSortingLattice L 1` instance, `lipschitzWith_val`, `lipschitzWith_inf`; and the order-dual instances.

Checks: the filed finite computations.
- In F₂³ the hypotheses of (f) hold for 1,224 of the 4,096 triples and those of (g) for 8,641 of the 65,536 quadruples. Both counts were recomputed for this brief, and (f), (g) and (h) hold on all of them.
- The other filed Checks: chains, F₂² (a metric lattice need not be distributive), the pentagon (no metric lattice structure).
- Base 1.1's function on the subgroups of ℤ satisfies (i)–(iii) but not (iv). So it is a metric lattice whose metric is not complete (T4).

### T4. Real-valued lattices are the complete metric lattices (G2)

Let val be a positive valuation on a lattice L, and let L carry a metric with distance rd. Then val satisfies the base's (iii)–(iv), so that it is a real-valued lattice (base `IsRealValuedLattice`), exactly when the metric is complete. For L with ⊥ and ⊤: val is a continuous rank lattice (base `IsContinuousRankLattice`) exactly when val ⊥ = 0 and the metric is complete, that is, exactly when L is a filed complete metric lattice.

Route:
- One direction is base 1.3(c) (`IsRealValuedLattice.completeSpace`).
- For the other, take an increasing sequence with val bounded above. It is rd-Cauchy by T3(b), so it converges.
- Its limit is its least upper bound, by the closed order (T3(h), T1(c), Mathlib `isLUB_of_tendsto_atTop`), and val converges by T3(i). Decreasing sequences are dual.

Locator: the statement is this roadmap's. It relates the source's `CompleteMetricLattice` (Basic.lean) to the base's definition.

Check: the chain ℚ ∩ [0, 1] with val the identity is a metric lattice. Its metric is not complete, and (iii) fails at 1/√2 (filed §4 Check, base 1.1 Checks).

### T5. Monotone nets and joins in continuous rank lattices (F4(a), (b), (f); F6(a))

In a metric lattice whose metric is complete:

- (a) An increasing net with val bounded above converges, and its limit is its supremum. Dually for decreasing nets. So L has Mathlib's `SupConvergenceClass` and `InfConvergenceClass`. The route is base 1.3(b) via T4, with rd(d, s) = val s − val d for d ≤ s.
- (b) In a continuous rank lattice:
  - val(a ⊔ b) ≤ val a + val b, and the same for finite joins;
  - rel(a, b) ≤ rel(a, c ⊔ b) + val c;
  - for any family (z_i) whose finite sums of val z_i are at most C, val(⨆ z_i) ≤ C.

Locators: Basic.lean, `exists_tendsto_of_antitone`, `exists_tendsto_of_monotone`, the `SupConvergenceClass` and `InfConvergenceClass` instances, `CompleteMetricLattice.val_sup_le`, `val_finset_sup_le_sum`, `relVal_le_relVal_sup_add_val`. Lib/ValuedLattice/OuterMeasure.lean, `CompleteMetricLattice.val_iSup_le`.

Checks: the filed §4 Checks (finite metric lattices are complete; the five elements below a plane of F₂³). Add G7: the order dual of a continuous rank lattice with val ⊤ − val is again one.

### T6. Closed sets, minimal elements and closed sublattices (F5(b)–(d), G4)

- (a) Let K be a complete lattice with a topology having `InfConvergenceClass`. A closed C ⊆ K contains the meet of every nonempty downward-directed subset of C. Dually, under `SupConvergenceClass`, C contains the join of every nonempty upward-directed subset.
- (b) In the same setting, below every element of a closed set C lies a minimal element of C (Zorn's lemma, Mathlib `zorn_ge_nonempty₀`). Dually, above every element lies a maximal one.
- (c) In a continuous rank lattice L, let s ⊆ L contain ⊥ and ⊤. Then the closure of the sublattice generated by s (Mathlib `latticeClosure`) is closed under ⊔ and ⊓, and with the restricted order, val and metric it is a continuous rank lattice. More generally, every closed sublattice containing ⊥ and ⊤ is one.

Locators: Lib/ValuedLattice/Closure.lean, `IsClosed.sInf_mem_of_directedOn`, `CompleteMetricLattice.exists_minimal_of_isClosed`, `CompleteMetricLattice.ofClosure`.

Checks:
- In a finite lattice every set is closed.
- On the chain [0, 1] the set (1/3, 2/3] is not closed and has no minimal element, so closedness is needed in (b).
- Part II 10.2(b) uses a greatest element of a closed sublattice inside a route. No edge is needed.

### T7. Extension from a dense sublattice (F5(e), G5)

A val-preserving map between continuous rank lattices L, L′ is a monotone f : L → L′ with val′∘f = val and f(⊤) = ⊤. Then f(⊥) = ⊥ and val′ ⊤ = val ⊤. Such a map is 1-Lipschitz (Part II 8.2(a)).

Let S be a dense sublattice of L, that is, closed under ⊔ and ⊓ with closure L. Let g : S → L′ be monotone with val′(g a) = val a for a ∈ S, and let val′ ⊤ ≤ val ⊤. Then exactly one val-preserving f : L → L′ agrees with g on S.

The filed route covers existence: 1-Lipschitz on S by T3(j), extension by Mathlib `uniformContinuous_uniformly_extend` and `uniformly_extend_of_ind`, then monotonicity, val and ⊤ as closed conditions. Uniqueness follows from continuity and density.

Locators: Basic.lean, `MetricLatticeHom`, `MetricLatticeHom.lipschitzWith`, `DenseRange.exists_continuous_extension`. Closure.lean, `MetricLatticeHom.exists_extension_of_dense`.

Checks:
- The filed maps on the subspaces of F₂²: they are val-preserving and keep neither joins nor meets.
- The filed two-element lattices: a map exists for the values (3, 3) and none for (3, 2) or (2, 3).
- In the measure algebra of Lebesgue measure on [0, 1] (base 1.4(b)), the classes of finite unions of intervals form a dense sublattice containing ⊥ and ⊤ (Mathlib `MeasureTheory.MeasuredSets`, density criterion). This is the source's motivating case.

### T8. The part of an interval family over a subset of the line (F6, G6)

Let L be a continuous rank lattice and e : ℝ × ℝ → L any map. For U ⊆ ℝ, call b ∈ L admissible for U if every x ∈ U has some ε > 0 with e(x − δ, x + δ) ≤ b for 0 < δ < ε. The part P_e(U) is the meet of the admissible elements.

- (a) P_e is monotone, and P_e(∅) = ⊥. If y ≤ b ⊔ w for every admissible b, then y ≤ P_e(U) ⊔ w. Also P_e(U ∪ V) = P_e(U) ⊔ P_e(V).
- (b) Make two assumptions:
  - e(u, v) ≤ e(u′, v′) whenever u′ ≤ u and v ≤ v′;
  - there are c ≥ 0 and lengths ℓ_k > 0 with ℓ_k → 0 such that val e(u, v) ≤ c·ℓ_k whenever v − u < ℓ_k.

  Then val P_e(U) ≤ c·λ(U) for every U ⊆ ℝ of finite outer Lebesgue measure λ(U), where λ is Mathlib's `volume` evaluated on arbitrary sets. The filed §6(c) is the case c = val ⊤, ℓ_k = 2^(−k), applied to U ∩ [0, 1]. The route is the filed one, with T5(b) and Mathlib `Besicovitch.exists_closedBall_covering_tsum_measure_le`, `MeasureTheory.measure_eq_iInf` and `Real.volume_real_closedBall`.

Locators: OuterMeasure.lean, `outerPart`, `outerPart_mono`, `le_outerPart_sup`, `outerPart_union`, `val_outerPart_le`.

Checks:
- The filed Checks: finite L, the bound m₀, and the one-point lattice.
- Sharpness, for the design to verify. In the measure algebra of Lebesgue measure on [0, 1], take e(u, v) to be the class of [u, v] ∩ [0, 1]. (b) holds with c = 1, and it is an equality: P_e(U) is the class of a G_δ hull of U ∩ [0, 1], of measure λ(U ∩ [0, 1]). The source's New/ModP/Arc/ArcPart.lean constructs an e with the same equality on measurable sets.

## Suppliers

- **ContinuousRankLatticesAndFiltrations (base)**, open pull request #6941, sixth in the merge order.
  - 1.1: the definitions `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist` and `relRank`, and modularity as the special case of T3(c).
  - 1.2(a)–(c): the special cases of T2–T3.
  - 1.3(b)–(e): directed joins, completeness, every subset has a join, intervals. Used in T4, T5 and T6, and for the imported filed items.
  - 1.4(a), (b): examples in Checks.
- **ContinuousRankLatticesAndFiltrationsPartII**, open pull request #7002, merge order 504: 8.2(a) only, for T7.
- **Mathlib.**
  - Orders and topology: `IsModularLattice`, `latticeClosure`, `TopologicalLattice`, `OrderClosedTopology`, `SupConvergenceClass`, `InfConvergenceClass`, `isLUB_of_tendsto_atTop`, `tendsto_finsetSup_iSup`, `map_mem_closure₂`, `zorn_ge_nonempty₀`.
  - Completeness: `Metric.complete_of_convergent_controlled_sequences`, `cauchySeq_of_le_geometric_two`, `dist_le_of_le_geometric_two_of_tendsto₀`, `pow_add_pow_le`, `LipschitzWith.uncurry`.
  - Extension: `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`.
  - Measure: `MeasureTheory.measure_eq_iInf`, `Real.volume_real_closedBall`, `Besicovitch.exists_closedBall_covering_tsum_measure_le`.
  - Checks only: `Submodule.finrank_sup_add_finrank_inf_eq`, `Submodule.finrank_lt_finrank_of_lt`, `MeasureTheory.MeasuredSets`.

  All of these exist at the pin; the report gives their files.
- **Tau Ceti.**
  - TauCeti/Topology/Algebra/SeparationQuotient/Lattice.lean: `SeparationQuotient.instLattice`, `SeparationQuotient.instTopologicalLattice`, `SeparationQuotient.monotone_mk` (T2(j)).
  - `TauCeti.FiniteMeasuredSets` (Checks).
  - `TauCeti.IsSubmodular` (a remark).
- No other roadmap is an input. The filed comparisons (VonNeumannAlgebras Layers 2 and 5, Forcing Layer 8, BochnerSpaces §3.3, MarcinkiewiczSpaces §4.8, GraphConnectivityAndFlows §4.1) remain remarks, now through base 1.4.

## Consumers

- **The later filed parts (filed §§7–18).** They are not yet on the board. They treat the filtrations with finite second moment, so they must be triaged against base Layers 3–8 and Part II Layers 6–10. Their new material would become further Parts of the base, and their citations of filed §§1–6 go through the design's table. From this Part they would use:
  - T1 with p = 2, since the source proves the sorting inequality of exponent 2 for filtrations (RealFiltration/Metric.lean);
  - T1(d) for completeness;
  - T2–T3, since filtrations with the mean form a lattice with a positive valuation (RealFiltration/Basic.lean);
  - T5.
- **Other parts of the source development.** Rank modules (New/Foundations/RankModule/Defs.lean, whose subspaces form metric lattices and, for a rank module, complete ones) need T3 and T5. Subbundles (New/Foundations/Sections/Subbundle.lean) need T6 and T7. Arc parts (New/ModP/Arc/ArcPart.lean) need T6(b) and T8. None of these is filed yet, and no roadmap or board job mentions "dimension module" or arc parts.
- **No earlier roadmap.** The roadmaps that use the base (LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModels, ArithmeticGaussianGeometries and their Parts) are all earlier in the merge order, so they cannot cite this Part.

## Sources

- **LSABC26**, the GitHub repository lsernau/abc-lean at commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, its single commit ("Initial release", 18 December 2026). This is the key of the EffectiveCountsOfNumberFieldsAndClassGroupTorsion packages, reused.
  - Licence: Apache-2.0, with NOTICE copyright Anthropic, PBC. Licence class author-page: the repository belongs to Luke Sernau, whom its README names.
  - The work is machine-written and unrefereed. As filed, the three library files are not among the theorems that its Check.lean tests.
  - The README is in the package manifest. Twelve files were read through the sources service with no refusal: Basic.lean, Closure.lean, OuterMeasure.lean, RealFiltration/Basic.lean, Metric.lean and Rescale.lean, RankModule/Defs.lean, Subbundle.lean, Indicator.lean, ArcPart.lean, lakefile.toml and NOTICE.
  - The filed "file:line" locators are file lines and agree with the declarations; the report gives the witnesses.
  - The manifest locator is folder-level. File and declaration names belong in the README.
- **Loc10**, A. Lochmann, *Irreducible elements in metric lattices*, arXiv 1005.5155v1 (2010), open repository. The key is reused from the base. Definition 3 and Lemma 4 are a classical comparison for T2–T3.
- **Not cited.**
  - Birkhoff, *Lattice Theory*, 3rd ed., Chapter X, which the source files and Loc10 name for metric lattices. It has no legal copy; the base's triage found the same. It is not needed, since every statement here is self-contained.
  - Halmos's measure theory, named by OuterMeasure.lean. It is not needed.
  - AAC26, the base's source and an edition of the same release. The design may cross-check under that key.

No text is missing, and needs-references.toml is not written.

## Risks

- **Ownership at two generalities.**
  - T2–T3 state in general what base 1.1–1.2 state for real-valued lattices (G1). A reviewer may read this as duplication; the design must keep the table of imported items and name the base case in each section.
  - If the base is revised before it merges so that 1.1–1.2 assume only (i)–(ii), this Part must import them instead. That would be a repair job, not a redesign.
- **The later filed parts.** Filed under the original name, they would plan base Layers 3–8 and Part II a second time.
  - Judged by the module docstrings of Basic.lean and Metric.lean and by the reading order that Basic.lean gives, the source's RealFiltration folder appears to map onto the base as follows. Basic, Metric and Inner are base 3.1, 4.3, 5.x and 6.2. Lovasz is base 8.1. Sum is Part II 7.2. Map is Part II 8.2. LimitMap and LimitLattice are Part II 6.3 and base 11.4.
  - IntegerJumps, and Rescale (val divided by an integer), have no clear owner yet.
  - Their triage must read those files and start from this verdict.
- **Lean carriers.** The base states its lattices as predicates on val (`IsRealValuedLattice val`) with a metric hypothesis `dist = rankDist val`. The source uses a class hierarchy (`ValuedLattice`, `MetricLattice`, `CompleteMetricLattice`), which the design must not copy.
  - Suggested.lean follows the base. T4 is an iff between `IsRealValuedLattice val` and `CompleteSpace L` under the distance hypothesis.
  - T6–T8 need the complete-lattice structure that base 1.3(d) builds. Take `[CompleteLattice L]` with the given order, as the base's filtration strand does, to avoid diamonds with `BoundedOrder`.
  - The quotient of T2(j) rests on Tau Ceti's `SeparationQuotient` lattice. The pseudometric must induce the topology that instance uses.
- **Mathlib's convergence classes.** `SupConvergenceClass` takes `atTop` on the subtype of a set. Its condition is void for sets that are empty or not directed, as filed. The design states T5(a) for nets and derives the class.
- **Source quality and names.** The source names "part", "valued lattice" and "dimension". These collide with Lean's `Part`, with the base's "real-valued lattice", and with Mathlib's `Module.rank` and `finrank`. The design chooses names off these, using the base's val.
