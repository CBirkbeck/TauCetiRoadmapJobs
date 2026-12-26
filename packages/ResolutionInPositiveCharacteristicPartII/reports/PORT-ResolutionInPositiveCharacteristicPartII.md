# PORT-ResolutionInPositiveCharacteristicPartII

- Branch: `roadmap/resolution-in-positive-characteristic-part-ii`, created at `c0bc555` (the commit that applied the five supplier additions).
- Head commit: `280cdfa7ca55d44e7a2ca45f75d9557efc91b9d7` — `ResolutionInPositiveCharacteristicPartII: roadmap (README, Suggested.lean, metadata)`.
- Files: `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/README.md` (835 lines), `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/Suggested.lean` (572 lines), `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/metadata.toml` (`topic = "math.AG"`, `core = true`: algebraic geometry and valuation theory, a core area). Nothing outside the folder was edited by the port.

## Build

`lake build TauCetiRoadmap.ResolutionInPositiveCharacteristicPartII.Suggested`:

```
Build completed successfully (4912 jobs).
```

3 warnings, all `declaration uses 'sorry'` (lines 223, 542, 567: `Weight.exists_of_grading`, `exists_valuationFamily_hasFiniteCover`, `gar_of_simultaneousRefinement_of_resolvingCentres`). No other warning.

## Gate

```
gate ResolutionInPositiveCharacteristicPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartIII (#9170 at c1192f0); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
```

Dependency check (after the edits, on the committed README):

```
depcheck: 150 roadmaps, 775 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The merge order has ResolutionInPositiveCharacteristicPartV (502) and ResolutionInPositiveCharacteristicPartIII (503) directly before this roadmap (504), and ResolutionInPositiveCharacteristic at 468.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartIII (#9170 at c1192f0); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves two end goals that DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for smooth projective schemes of dimension at most two over a finite field, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over a global function field, Ш is finite and the rank and leading-coefficient formula holds. It reaches them through ResolutionInPositiveCharacteristic, which reduces log resolution by one blow-up over a perfect field of positive characteristic (the input that DivisorClassesOnSurfacesOverFiniteFields names for the second goal) to one graded affine statement GAR_k about finitely generated algebras inside a field. This roadmap proves that, for every perfect field k of prime characteristic, GAR_k follows from two named statements, never asserted here: simultaneous refinement SR_k, the statement that ResolutionInPositiveCharacteristicPartIII proves given its own named input, and resolving centres RC_k, which ResolutionInPositiveCharacteristicPartV proves. On the way it shows that every ℕ^J-grading (J finite) of a subalgebra A of a field K with fraction field K is the homogeneous structure of one real-valued weight, builds homogeneous orthogonal Cartier frames off the boundary of a marked algebra, grades the shifts of frame coordinates by the weight with word bounds uniform in the valuation, and, given SR_k, constructs over every marked algebra a valuation family whose values are common-maximum formulas and which finitely many Cartier frames cover. No statement bounds the dimension or uses schemes. Five general sections are added at the ends of supplier layers: graded rings of valuations with Gauss valuations (LocalFieldsRamificationPartII), countable ordered groups in saturated divisible groups (SaturationAndQuantifierElimination), p-bases of rings (DerivedDeRhamCohomology), and valuation p-bases of valued fields and of function fields (DefectOfValuedFields).

## Dependencies that are still pull requests

- ResolutionInPositiveCharacteristic (GAR_k, gradings, smoothness off a subspace, resolving; §§3.3, 4.1, 4.2).
- ResolutionInPositiveCharacteristicPartV (§§1.1–1.4, 2.1–2.4, 7.4).
- ResolutionInPositiveCharacteristicPartIII (§§1.1, 1.3, 1.5, 2.1, 2.2, 2.4, 3.1–3.4, 3.6, 5.2–5.4). New in the port; see the duplication section.

Ids that only an open pull request defines, cited here: LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 (sections ResolutionInPositiveCharacteristic adds to those roadmaps; cited only through that roadmap's §3.3, in the Conventions, the Scope and the Lean docstrings), and the section *p-bases of local rings and regularity over a perfect field* that ResolutionInPositiveCharacteristicPartV adds to DerivedDeRhamCohomology Layer 0 (cited by title in the Conventions and the Scope, and by the DerivedDeRhamCohomology §0.27 addition of this branch). Both pull requests are already dependencies. DerivedDeRhamCohomology §0.27, LocalFieldsRamificationPartII §5.7, SaturationAndQuantifierElimination §3.5, DefectOfValuedFields §§2.7 and 8.5 are the additions of commit `c0bc555` in this branch.

## What moved from the Lean to the README

Nothing. `Suggested.lean` already stated only the three headline theorems (2.2(b), 8.3, 9.2) with the definitions they need, no sorry'd data, no `set_option`, and imports of individual Mathlib and Tau Ceti modules; it was kept. Its changes are docstrings: the module docstring and the docstrings of `FormalMotion`, `FormalMotion.Contracts`, `FormalMotion.IsAlgebraic`, `FormalMotion.HasCutoff`, `ExtensionData`, `ExtensionData.Refines` and `SimultaneousRefinement` now name ResolutionInPositiveCharacteristicPartIII §§3.1, 5.3 and 5.4 as the source of the restated notions, and the list of README targets not restated no longer names 3.4, 5.1 and 5.3. The README Conventions list those six notions as restated from Part III, and `CartierFrame.IsAdapted`, `SimultaneousRefinement` and `ResolvingCentres` as this roadmap's own.

`#check @name` pass: the 42 top-level declarations were checked in one elaboration (appended temporarily to the file, built with the command above, then removed; the build log shows 42 `info` lines and no error). Each elaborated type was compared with its README statement; nothing changed and no binder was lost: `Weight.exists_of_grading` keeps `[Finite J]`, `IsFractionRing A K` and `IsGrading A P`; `exists_valuationFamily_hasFiniteCover` keeps `[PerfectField k]`, `[Fact p.Prime]`, `[CharP K p]`, `[Algebra.EssFiniteType k K]` and the hypothesis `SimultaneousRefinement k p`; `gar_of_simultaneousRefinement_of_resolvingCentres` keeps `[PerfectField k]`, `[Fact p.Prime]`, `[CharP k p]` and both named statements; `SimultaneousRefinement` and `ResolvingCentres` quantify over `K` with `[CharP K p]` and `[Algebra.EssFiniteType k K]`, as 6.2 and 9.1 say.

## Supplier replacements and duplication removals

**ResolutionInPositiveCharacteristicPartIII is now a supplier, and owns what it states.** The overlap report names it the closest roadmap (vocabulary 0.65, results 1.08). At its head its Scope says that log valuations (its §1.1), log volume (§2.4), formal motions (§3.1), words and orbit valuations (§3.4) and extension data (§5.3) "have one owner, this roadmap", that this roadmap is "a consumer" that "cites them from here", and its Downstream consumers list the seven statements of filed §6 as owned there. The package claimed the same objects with Part III as its consumer, from the design stage, when Part III was later in the merge order. The merge order now puts Part III (503) before this roadmap (504), and Part III cites no section of this roadmap as a need, so the object has two owners and the earlier one keeps it. Each duplicated section was turned into a citation of Part III in the style the package already uses for Part V's vocabulary (the notion recalled, "that section proves …", the Checks kept, the route deleted), keeping every section id, because ResolutionInPositiveCharacteristicPartVII cites §§6.2, 8.3 and 9.2 and the 8.3 route cites the others:

| section | was stated here | now cited | kept here |
|---|---|---|---|
| 1.1 | (a) agreement on A with fraction field K, (b), (c) | Part III §1.1 (its (d) for (a)) | (b), (c) |
| 1.3 | (a) countable value group, (b) finite transcendence degree | (b) is Part III §1.3 (remark) | (a), with triviality on k |
| 1.4 | agreement on independent symbols, with route | Part III §3.6(ii) | the case used in 8.3; Checks |
| 1.5 | (a) substitution and (b) closure, for values in any ordered ℚ-vector space | Part III §1.5(c), (d) and API, for 𝕍 (every use here) | Checks |
| 3.1 | definition of a denominator | Part III §2.2 | API, Checks |
| 3.2 | tuple orthogonality, its max form and invariance | Part III §2.1(a), (b) | adapted pairs for any value group; comparisons; Check |
| 3.4 | log volume (o)–(iii), with route | Part III §2.4 | Check |
| 4.1 | formal motions, shifts, contraction, algebraicity, cutoffs and their API | Part III §3.1(a)–(d) | the Frobenius rule σ(a^p) = σ(a)^p; Checks |
| 4.2 | (a) shift by d^(2p), with a complete route | Part III §3.2(i) | (b) for every subalgebra (Part III §3.2(iii) assumes A finitely generated with fraction field K), (c); Checks |
| 4.3 | contraction by shifts of an orthogonal p-basis, with route | Part III §3.3(ii) | Checks |
| 4.4 | orthogonality from contracting shifts, with route | Part III §3.3(iii) with §2.4(iii) | Checks |
| 4.6 | words, weighted values, contraction bound | Part III §3.4 (definitions and (a)) | the word rules (concatenation, cost shift, finiteness, comparison of m ≤ g) |
| 5.1 | orbit valuations and families (i)–(iii), with outline route | Part III §3.4(i)–(iii) | triviality on k; members of a family are orbit valuations; Checks |
| 5.2 | tropical bounds for orbit families, with route | Part III §3.4(iv) | Check |
| 5.3 | frames carried back, with outline route | Part III §5.2 | Checks |
| 6.1 | extension data, refinements, self-refinement, triviality | Part III §5.3 (definitions, (a), (b)) | restriction to Y ⊆ X; Check *Marks fix values* (the self-refinement Check is deleted: it is Part III §5.3(a)) |
| 6.2 | SR_k | defined as the statement of Part III §5.4 for k and p, which that section proves given its named statement (AC)_k | named statement, never asserted; status as filed; Checks |

The Summary's neighbours, the layer guide, the Layer 3–6 introductions, the Conventions (a new *Vocabulary from ResolutionInPositiveCharacteristicPartIII* bullet, the Formal statements list), the Dependencies paragraphs, the Downstream consumers, the Scope and a new `### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII` contract follow. The removals are recorded in Scope and ownership (the Part III boundary bullet lists what Part III owns and what the cited sections still state here). The Scope's old paragraph saying that the route of SR_k "uses these statements at the generality stated here", and the Downstream consumers bullet saying Part III works with Layers 1 and 3–6, are deleted: Part III at its head states those objects itself. A Downstream consumers bullet for ResolutionInPositiveCharacteristicPartVII is added (it proves (AC)_k, from which Part III §5.4 gives SR_k, and it cites the three supplier sections this roadmap adds).

Generality compared section by section at Part III's head (`c1192f0`): 1.4 = §3.6(ii) word for word; 3.4 = §2.4; 4.1 = §3.1 (plus pullbacks of cutoffs there); 4.3 = §3.3(ii); 4.4 = §3.3(iii) + §2.4(iii); 5.1 = §3.4(i)–(iii) (uniform orbit = orbit family); 5.2 = §3.4(iv); 5.3 = §5.2 (Part III restricts adapted pairs to log valuations m, which is the case used); 6.1 = §5.3 (marks written M there); SR_k = the conclusion of §5.4. The Lean restatements agree with Part III's `FormalMotion`, `Contracts`, `IsAlgebraic`, `HasCutoff`, `ExtensionData` (a `Finset` of marks here, a finite `Set` there) and `Refines` (`WithZero.log` here, Part III's `value`; both read the value at 0 as 0). No declaration of this file has the fully qualified name of a Part III, Part V or Part I declaration: each lives in this roadmap's namespace.

Two narrowings by deferral: 1.5 no longer states substitution for an arbitrary linearly ordered ℚ-vector space E, only cites it for E = 𝕍 (the filed §3(d) form, and every use here); the general form would belong with Part V §2.2. And 4.2(a)'s complete route (the bound δ(τ_j(g)) ≤ 2pj by induction on j) left with the statement; Part III §3.2 has an outline route for its (i) that takes `exists_rescaling` by statement, and could adopt the route in `packages/ResolutionInPositiveCharacteristicPartII/README.md`, 4.2.

Other supplier and library contracts: the design-stage needs "SaturationAndQuantifierElimination Layer 3 (its section on …)", "LocalFieldsRamificationPartII Layer 5 (its section on …)", "DerivedDeRhamCohomology Layer 0 (its section on …)" and "DefectOfValuedFields Layer 2 (its section on …)" now cite the additions by id (§3.5, §5.7, §0.27, §2.7), as they were applied in `c0bc555` with the ids the package gave. The Tau Ceti contract drops `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, and the Mathlib contract drops `Derivation` and `Matrix.det`: only the deleted routes of 3.4 and 5.3 used them.

Every other supplier citation was checked at main (`2f47a83`): SaturationAndQuantifierElimination §§0.4, 3.1, 3.5 (3.5 the addition); LocalFieldsRamificationPartII §5.3 and the addition §5.7; DefectOfValuedFields §§0.3, 2.5, 8.1 and the additions §§2.7, 8.5; DerivedDeRhamCohomology §0.23 and the addition §0.27; JetSchemesAndArcSpaces §0.2; PadicDifferentialEquationsAndRigidCohomology §RD.0.48; LocalUniformization §§0.1, 1.2; NashBlowups §§5.1–5.3; EnhancedDerivedSheaves §E1.6; ClassicalAdicEtaleCohomology §5.3. At open heads: ResolutionInPositiveCharacteristic §§3.1–3.3, 4.1, 4.2 (its Lean definitions match the restatements here line for line); ResolutionInPositiveCharacteristicPartV §§1.1–1.4, 2.1–2.4, 7.4; ValuationsOfOrderedFields §4.2(a) (sequence form of 1.2(b), a Scope comparison only).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ResolutionInPositiveCharacteristicPartIII §1.1 | open head | yes | log valuations; its (d) |
| 1.4 | ResolutionInPositiveCharacteristicPartIII §3.6 | open head | yes | its (ii), same hypotheses |
| 1.5 | ResolutionInPositiveCharacteristicPartIII §1.5 | open head | yes | (c), (d), subsets and pullbacks; values in 𝕍 |
| 3.1 | ResolutionInPositiveCharacteristicPartIII §2.2 | open head | yes | denominator for any finite p-basis |
| 3.2 | ResolutionInPositiveCharacteristicPartIII §2.1 | open head | yes | any finite family, any Γ; (a), (b) |
| 3.4 | ResolutionInPositiveCharacteristicPartIII §2.4 | open head | yes | (o)–(iii) |
| 4.1 | ResolutionInPositiveCharacteristicPartIII §3.1 | open head | yes | definitions, (a)–(d) |
| 4.2 | ResolutionInPositiveCharacteristicPartIII §3.2 | open head | yes | (i) for any k-subalgebra with x ⊆ A |
| 4.3 | ResolutionInPositiveCharacteristicPartIII §3.3 | open head | yes | (ii) |
| 4.4 | ResolutionInPositiveCharacteristicPartIII §§2.4 and 3.3 | open head | yes | (iii) of each |
| 4.6 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | words, (a) |
| 5.1 | ResolutionInPositiveCharacteristicPartIII §§1.1 and 3.4 | open head | yes | (i)–(iii); 1.1(c) for triviality |
| 5.2 | ResolutionInPositiveCharacteristicPartIII §3.4 | open head | yes | (iv) |
| 5.3 | ResolutionInPositiveCharacteristicPartIII §5.2 | open head | yes | uniform orbits |
| 6.1 | ResolutionInPositiveCharacteristicPartIII §5.3 | open head | yes | (a), (b) |
| 6.2 | ResolutionInPositiveCharacteristicPartIII §5.4 | open head | yes | statement, given (AC)_k there |

## Anything unresolved

1. **The supplier additions duplicate ResolutionInPositiveCharacteristicPartIII's additions in content, not only in id.** At its head Part III adds LocalFieldsRamificationPartII §5.7 *the graded ring of a valuation and Gauss valuations* ((a) graded domain and symbols, (b) independence and trdeg_k gr_v B ≤ trdeg_k B, (c) the rational-rank formula, (d) coarsening, (e) one-variable weighted Gauss valuations), DefectOfValuedFields §8.5 *valuation p-bases of function fields over a perfect field* ((a)–(c)), and DerivedDeRhamCohomology §0.27 *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*. This branch's additions LocalFieldsRamificationPartII §5.7 and DefectOfValuedFields §8.5 cover the same subjects (ours more generally: monoid algebras with unique sums, coarsenings, localisations), and our DerivedDeRhamCohomology §0.27 contains the field statements in its clauses (b), (d) and (f). Part III merges first (merge order 503); when it does, the later additions should cite its sections for the overlapping clauses and keep only what they add, beyond the renumbering below. The port edits no other folder, so this is left to the worker or the author; ResolutionInPositiveCharacteristicPartVII also cites this branch's three sections by title.
2. **Id collisions (the accepted review's C01, now wider).** DerivedDeRhamCohomology §0.27 is also added by ResolutionInPositiveCharacteristicPartV (*p-bases of local rings and regularity over a perfect field*, which our §0.27 cites by title), by Parts III, VI and VII; LocalFieldsRamificationPartII §5.7 by ValuationsOfOrderedFields and Part III; DefectOfValuedFields §8.5 by Part III. The second to merge renumbers its addition and its citations.
3. ResolutionInPositiveCharacteristicPartV's Scope says that Parts III and IV "own the statement of the simultaneous refinement". With SR_k now the name for the statement of Part III §5.4, the two texts agree.
4. The accepted review's question for the human reviewers stands: `Suggested.lean` adapts Weight and CartierFrame vocabulary from openai/math (Apache-2.0); attribution and source-reuse obligations are for human licence review.
5. No suspicious instruction was found in the text read (packages, reviews, other roadmaps).

Ownership against open pull requests was checked: the open roadmap pull requests' files were available as checkouts and through `roadmaps grep`/`roadmaps show`; Part III, Part V, Part I, Part VII, ValuationsOfOrderedFields, MetricUltraproductsOfNormedRings and DivisorClassesOnSurfacesOverFiniteFields were read at their heads. The overlap report's other items: no open pull request changes this roadmap; no id cited here is dropped by an open pull request; ids defined only by an open revision are listed above.

## Adversarial mathematics pass

k is perfect of characteristic p in the positive-characteristic rows; ε is a positive infinitesimal; deg is the degree log valuation on k(t).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, log sign | −ord_p on ℚ | v(p) = −1 < 0 = v(1); v(1 + p) = 0 = max(0, −1) | pass | none |
| 1.1(a) (Part III §1.1(d)) | v = w = −ord_t on k[t] | agree on A ⇒ v(1/t) = 1 = w(1/t) | pass | cited |
| 1.1(b) | A = k[t], x = −ε·ord_t; k = ℚ, ℤ[t] (not a ℚ-algebra) | x(c) = 0 for c ∈ k^×; p-adic v(p) = −1 ≠ 0 | pass; k ⊆ A needed | none |
| 1.1(c) and Part III §1.1(c) | v = ½·deg, w = deg on k[t]; v = 0 on K^×, w = deg | v(c) ≤ 0, v(c⁻¹) ≤ 0 ⇒ v(c) = 0; w(c) = 0 both ways | both directions true, distinct statements | opposite direction named |
| 1.2(b) | L = {0}, U = {1/m}; L = U = ∅ | 0 < ε < 1/m (cofinitely); a = 0 works | pass; ℝ fails the first | none |
| 1.2(c) | ℤ² lexicographic | e(1, −N) = ε − Nε² > 0; e(0, 1) = ε² > 0 | pass | none |
| 1.3 | O = k[t]_(t); O = K (Γ = 0); rank two on k(s, t) | x(t) = −ε; x = 0 on K^×; x(s/t^m) = −ε + mε² < 0 | pass | (b) became a remark citing Part III §1.3 |
| 1.4 (Part III §3.6(ii)) | weights (1, ½); coordinates (s, t − s) | v(t) = ½ ≠ 1 with r = 1 < 2; v(t − s) = 0 ≠ 1 with coincident symbols | each hypothesis needed | cited |
| 1.5 (Part III §1.5) | P = {id}: \|x\| = max(x, −x); x² | x² would force 4 = φ(2) = 2φ(1) = 2 | pass | cited, 𝕍 only |
| 2.1 | deg on k[t]; 1/(1 + t) | W(t + t²) = 2, lead t²; components (−1)^(m−1)t^(−m) at −m | pass | none |
| 2.2(b) | χ(a, b) = a + b√2; χ(a, b) = a + b; J = ∅ | W(s + t) = √2, lead t; collapsed lead(s + t) = s + t; P_0 = A | injectivity needed | none |
| 2.2(c) | M = ℤ/2 | 2χ(1) = χ(0) = 0 ⇒ χ(1) = χ(0) | torsion excluded | none |
| 2.3 | k[t], m = {t²}, generator 1 + t | {1, t, t²} generates; k[1, t²] = k[t²] | pass | none |
| 3.1 (denominator, Part III §2.2) | p = 2, A = k[t², t³], x = (t³) | C_0(t²) = t ∉ A; t²·C_e(t^m) = t^(2+j) ∈ A | d = 1 fails, t² works | cited definition |
| 3.2 | p = 2, −ord_t, x = (t), (1 + t) | parity classes never cancel; 1 + (1 + t) = t: −1 < 0 | pass both ways | tuple orthogonality cited |
| 3.2 adapted pairs, any Γ | Γ = ℤ, m = g = −ord_t, frame (t, 1) | m(1) = g(1) = 0 | pass | none |
| 3.3 | gr k(t) = k[τ, τ⁻¹]; pair (t, 1 + t) | sym(1 + t) = 1 = 1^p | non-orthogonal pair dependent | none |
| 3.4 (Part III §2.4) | x = (t), y = (1 + t), (t^(p+1)); x = (1 + t), y = (t) | λ = −1, λ = −p − 1 + p + 1 = 0; λ = 0 + 0 + 1 = 1 > 0 | pass | cited |
| 3.5 | p = 2, (s + t², t) | (s + t²) + t²·1 = s: weight 1 < 2 | homogeneity needed | none |
| 3.6 | cusp, d = t² + t³, q = (t³)k[t] ∩ A | t² ∉ q, t³ ∈ q; both components denominators | pass | none |
| 4.1 Frobenius rule | Taylor shift, p = 3, a = t | (t + T)³ = t³ + T³: σ_1(t³) = σ_2(t³) = 0, σ_3(t³) = 1 = σ_1(t)³ | pass | kept as own clause |
| 4.2(a) (Part III §3.2(i)) | cusp p = 2, shift of t³ by 1 and by t⁸ | coefficient of T² in σ(t²): t^(−4) ∉ A; t^(2+10m) ∈ A | denominator needed | cited |
| 4.2(b) generality | A = k ⊆ K = k(t), Taylor shift | σ_j(t) = 0 for j ≥ 2; K algebraic over k[t]; Frac A = k ≠ K | (b) applies where Part III §3.2(iii) does not | kept as variant |
| 4.3 (Part III §3.3(ii)) | −ord_t, σ(t) = t + t²T; p = 2, x = (1 + t), shift by t | −2 + 1 = −1; c > 1 fails; m(σ_1 t) + 1 = 0 > −1 | orthogonality needed | cited |
| 4.4 (Part III §3.3(iii)) | x = (t), b = 0 | −1 ≤ −2 + 1 + 0 | pass | cited |
| 4.5 | q = 0; q = 1 + t; u = t + t², p odd, A = k | σ_j = 0 (j ≥ 1); σ_1(t) = 1 + t; σ_1(t) = 1/(1 + 2t) | each hypothesis needed | none |
| 4.6 | p = 2, f = t² | (1, 2): 0 + 2 = 2; (1, 1)(1, 1): σ_1(2t) = 0, value ⊥ | order matters | definitions cited |
| 4.7 | Taylor shift, f = t^a; R = 1, c = 1 | N = a; values a − deg w, maximal at the empty word | pass | none |
| 5.1 (Part III §3.4) | Taylor shift, m = deg, cost c ∈ ℝ | μ(t^a) = a·max(1, c); g ≥ deg contracted at c has g(t) ≥ max(1, c) | pass | cited |
| 5.1 triviality on k | m trivial on k, μ ≥ m on A ⊇ k | μ(c) ≥ 0, μ(c⁻¹) ≥ 0 ⇒ μ(c) = 0 | pass | kept as consequence |
| 5.2 (Part III §3.4(iv)) | s = [0, ∞), c(x) = x | μ(x)(t) = max(1, x); at t², max(2, 2x) | pass | cited |
| 5.3 (Part III §5.2) | c = 2, μ = g = 2·deg, frames (t, t), (t, 1) | m(t) = 1 ≠ 2 = g(t); m(1) = g(1) = 0 | a new frame is needed and exists | cited |
| 6.1 | L = {t}, m = deg, g = 2·deg | g(t) = 2 ≠ 1 = m(t) | marks exclude g | definitions cited |
| 6.1 restriction | Y = ∅; Y = X | vacuous; identity | pass | none |
| 6.2 SR_k | X = ∅; X a point with m = 0 on K^×; k = 𝔽_p(u), K = A = k | Z = ∅; frames adapted to (m, m); [K : K^p] = p ≠ 1 = p⁰ | imperfect k excluded | named as Part III §5.4's statement |
| 7.2–7.3 | x = −ε·ord_t on k[t], f = 1 + t | depth ε; tilt(1 + t) = 1 − ε; W + x at 1 + t is 1 > 1 − ε | leading part essential | none |
| 7.4 | k[s, t], M = {s}, v(s) = 1, v(t) = 2 | v ≤ W at s, v(t) = 2 > 1 | generators needed | none |
| 8.2 | cusp p = 2, depth 2ε, d = c·t^a ≠ 0 | tilt(t²) = 2 − 2ε < 2; d = 0 gives ⊥ = ⊥ | depth 0 needed | none |
| 8.3 headline | line; cusp, g = tilt | denominators 1, t²: 0 = 0; 2 − 2ε = 2 − 2ε | conclusion realised | none |
| 8.4 | line, f of degree a | r_x(f) = −a·depth = {t^a}(x) − {1}(x) | pass | none |
| 9.2 headline | J = ∅; cusp, a = (t², t³) | P_0 = A; chart k[t] with ideal (t²) | pass | none |
| Lean context | `#check @name` of all 42 declarations | see above: every needed binder present | pass | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, conventions, notation | Summary, Conventions | reworded; statuses carried (§4 and §9 named statements proved in OAI26lib, routes Parts III and V; §10 given §4 and §9) |
| §1(a) weight | 2.1 | cited: ResolutionInPositiveCharacteristicPartV §1.1; the uniqueness API is the roadmap's own (design F03) |
| §1(b) | 2.2(b), Lean `Weight.exists_of_grading` | same |
| §1(c) | 2.3 | same |
| addition A-LFR | LocalFieldsRamificationPartII §5.7 (applied in `c0bc555`) | reworded (as in the package); duplicates Part III's addition in part, see Unresolved 1 |
| §2 | 7.1–7.4 | cited: ResolutionInPositiveCharacteristicPartV §§1.2–1.4 |
| addition A-SQE | SaturationAndQuantifierElimination §3.5 (applied) | same statements, filed reading of (iii) |
| §3(a)–(b) | 3.1 | cited: ResolutionInPositiveCharacteristicPartV §2.1 (frames, Cartier coefficients) and ResolutionInPositiveCharacteristicPartIII §2.2 (denominators); the same statements |
| §3(c) | 3.2 | cited: ResolutionInPositiveCharacteristicPartV §2.1 for frames, ResolutionInPositiveCharacteristicPartIII §2.1 for tuples (any finite family, which contains the filed frame case); adapted pairs stated here for any value group |
| §3(d) | 1.5 | cited: ResolutionInPositiveCharacteristicPartV §2.2 (the relation) and ResolutionInPositiveCharacteristicPartIII §1.5(d) (substitution, for 𝕍, the filed generality) |
| §3(e)–(f) | 8.1 | cited: ResolutionInPositiveCharacteristicPartV §2.3 |
| §4 definitions | 4.1, 6.1 | cited: ResolutionInPositiveCharacteristicPartIII §§3.1 and 5.3; the same definitions (marks written M there) |
| §4 statement | 6.2, Lean `SimultaneousRefinement` | reworded: defined as the statement of ResolutionInPositiveCharacteristicPartIII §5.4 for k and p, with "k perfect, p prime" as filed; status as filed (proved in OAI26lib, route Part III, never asserted); Part III §5.4 proves it given its (AC)_k |
| §5(a), (b), statement | 3.5, 3.6(b), 8.2 | same |
| addition A-DDR | DerivedDeRhamCohomology §0.27 (applied) | as in the package; clause (g) corrected: RT~1b/F02 (filed "derivations into κ may be prescribed freely on it" → "every assignment of values in κ to its members is the restriction of exactly one k-derivation of R into κ") |
| §6(a) | 4.2 | cited: ResolutionInPositiveCharacteristicPartIII §3.2(i) for the shift; the filed statement (frame coordinate, shift by d^(2p), algebraic) is 4.2(c), stated here with 4.2(b). Filed "Part III §7(i)" follows the text to §3.2 |
| §6(b) | 4.5 | same (q homogeneous, as filed; F04) |
| §6(c) | 4.3 | cited: ResolutionInPositiveCharacteristicPartIII §3.3(ii); same statement. Filed "§7(ii)" → §3.3(ii) |
| §6(d) | 4.7 | same |
| §6(e) | 5.1 | cited: ResolutionInPositiveCharacteristicPartIII §3.4(i)–(iii) (uniform orbit = orbit family); same hypotheses. Filed "§8(i)–(iii)" → §3.4 |
| §6(f) | 4.4 | cited: ResolutionInPositiveCharacteristicPartIII §3.3(iii) with §2.4(iii); same. Filed "§7(iii) with §6(iii)" → §§3.3, 2.4 |
| §6(g), first sentence | 1.4 | cited: ResolutionInPositiveCharacteristicPartIII §3.6(ii), which is more general (B the total ring of fractions of S); the filed case B = K, S = A is stated in 1.4. Filed "§10(ii)" → §3.6(ii) |
| §6(g), second sentence | 3.3 | same |
| §6(h) | 5.3 | cited: ResolutionInPositiveCharacteristicPartIII §5.2; same. Filed "§16" → §5.2 |
| §6(i) | 5.2 | cited: ResolutionInPositiveCharacteristicPartIII §3.4(iv); same. Filed "§8(iv)" → §3.4(iv) |
| addition A-DVF | DefectOfValuedFields §§2.7 and 8.5 (applied) | as in the package; duplicates Part III's §8.5 in part, see Unresolved 1 |
| §7 | 8.3, Lean `exists_valuationFamily_hasFiniteCover` | same |
| §8 | 8.4 | cited: ResolutionInPositiveCharacteristicPartV §2.4(b) |
| §9 | 9.1, Lean `ResolvingCentres` | cited: the statement of ResolutionInPositiveCharacteristicPartV §7.4 (filed "Part V §7" → §7.4); status as filed |
| §10 | 9.2, Lean `gar_of_simultaneousRefinement_of_resolvingCentres` | same, given §4 and §9 |
| §11 | Conventions, *Characteristic* | reworded; its inductions sentence names the sections that recall Part III's statements |
| End goal ("Why it matters") | Summary, first two sentences; pull request body | reworded; "the input of that roadmap" made explicit as the input DivisorClassesOnSurfacesOverFiniteFields names for the second goal |

Filed "Part I §§5, 6" follows the text to ResolutionInPositiveCharacteristic §§3.3, 4.1, 4.2, as in the package. The filed §6 status, "special cases of statements of Part III, which holds their routes", is what the citations now say: the routes of those seven statements are Part III's.

## Beyond the filed text

- Port: the `### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII` contract and the citations of Part III §§1.1, 1.3, 1.5, 2.1, 2.2, 2.4 and 5.3 for notions the filed text placed in Part II or Part V; the Downstream consumers bullet for ResolutionInPositiveCharacteristicPartVII; the remark in 1.3 comparing it with Part III §1.3; the note in 1.1 that Part III §1.1(c) is the opposite transfer; the generality note in 4.2(b); the two consequences stated in 5.1.
- From the package, carried: 2.2(a), (c) (monoid weights and their criterion); the uniqueness API of 2.1 and its negatively infinite counterexample; 1.2 and 1.3 for any countable value group; adapted pairs for any value group (3.2); the Frobenius rule of 4.1; the word rules of 4.6; the restriction of refinements (6.1); the Checks and the worked example; the native-carrier definitions of `Suggested.lean`.

## Doubts about the filed text

- None new. The filed statuses "proved in the collection's Lean development" (§4, §9, §10) stay as filed. This port did not open OAI26lib; the accepted review records reading S/Extension.lean `exists_refinement`, the three declarations composing §9 and G/AffineResolution.lean `affine_resolution` at commit 25d68c0.
- The filed section numbers of Part III in §6's status (§§6(iii), 7, 8, 10(ii), 16) are not Part III's ids at its head; the citations follow the text to its current ids (table above). This is a renaming by the board, not a doubt about the statements.


Pull request: #9181 (roadmap/resolution-in-positive-characteristic-part-ii at 280cdfa)
