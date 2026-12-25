# DESIGN-ResolutionInPositiveCharacteristicPartII

## What the design covers

The design is `design/README.md` and `design/plan.json`, with `sources.toml` updated. It has 36 sections in nine layers.

- **Layer 1.** Log valuations, the value field 𝕍 = Mathlib `Hyperreal` and its countable cuts, valuation rings as infinitesimal log valuations, agreement on independent symbols, tropical bound pairs.
- **Layer 2.** Weights of multigradings and homogeneous generators.
- **Layer 3.** Cartier frames, orthogonality, principal symbols, log volume, homogeneous frames and denominators.
- **Layer 4.** Formal motions, shifts, contraction, graded shifts, words, word bounds.
- **Layer 5.** Orbit valuations, their tropical bounds, frames carried back.
- **Layer 6.** Extension data and the named statement SR_k.
- **Layer 7.** Marked algebras, centred valuations, tilts, bounds from generators.
- **Layer 8.** Valuation families, homogeneous frames off the boundary, the finite frame cover given SR_k, ideal values.
- **Layer 9.** The named statement RC_k and the headline 9.2: SR_k ∧ RC_k ⇒ GAR_k (ResolutionInPositiveCharacteristic §4.2).

The headline carries no hypothesis beyond the two named inputs.

- The seven statements of filed §6 that the filing treated as special cases of ResolutionInPositiveCharacteristicPartIII are moved down here at Part III's generality, each with a route.
- Three of those routes, and the routes of filed §8, are outlines as filed: 5.1(ii), 5.3 and 8.4.
- No further named statement is introduced.

The four filed additions become five sections at the ends of supplier layers, recorded as four gaps:

- LocalFieldsRamificationPartII §5.7;
- SaturationAndQuantifierElimination §3.5;
- DerivedDeRhamCohomology §0.27;
- DefectOfValuedFields §2.7 and §8.5.

The README gives their full texts under Exact supplier contracts.

## Adversarial pass

Every statement was tested against its Checks, which were computed by hand. The computed values are below.

| § | Statement (short) | Test | Computed value | Verdict |
|---|---|---|---|---|
| 1.1 | agreement on A gives agreement on K; triviality on k | p-adic log valuation on ℚ(t) with A = ℤ[t] | v ≤ 0 on ℤ[t], v(p) = −1: (b) needs k ⊆ A | hypothesis k ⊆ A kept |
| 1.2 | 𝕍 ℵ₁-saturated; cuts; infinitesimal embeddings | L = {0}, U = {1/m} | germ of (1/m) lies between, no real does | holds, sharp for ℝ |
| 1.2 | | ℤ² lex | (a, b) ↦ aε + bε² order-preserving since \|bε²\| < ε | holds |
| 1.3 | valuation rings = {x ≤ 0}, x infinitesimal | O = k[t]_(t) | x = −ε·ord_t: x(t) = −ε, x(1/t) = ε | holds; −ord_t not infinitesimal |
| 1.4 | agreement on independent symbols | k[s, t], v monomial (1, 1/2), u degree | r = 1 < 2 = trdeg gr_u; v(t) = 1/2 ≠ 1 | bound r ≥ trdeg needed |
| 1.5 | tropical bound pairs | x² over P = {id} | derived φ positively homogeneous; 4 = φ(2) = 2φ(1) = 2 impossible | no formula, as stated |
| 1.5 | | entry (0, 1) | (0, −1) never derived; (−1, 0) derived by weakening | negation only of coincident pairs |
| 2.1 | weights | k[t], t + t² | W = 2, lead t²; lowest-degree reading gives 1, t and breaks f_d = 0 for W(f) < d | largest degree leads |
| 2.1 | | 1/(1 + t) | W = −1, components (−1)^(m−1) t^(−m), all m ≥ 1 | finiteness only on A |
| 2.2 | weights of gradings | χ(a, b) = a + b√2 on k[s, t] | W(s + t) = √2, lead t | holds |
| 2.2 | | χ(a, b) = a + b | s + t homogeneous, in no P_d | injectivity needed |
| 2.3 | homogeneous generators | k[t], m = {t²} | {1, t, t²} generates; {1, t²} gives k[t²] | components needed |
| 3.1 | Cartier frames | p = 2, A = k[t², t³], x = (t³) | C_0(t²) = t ∉ A; t²·C_e(t^m) ∈ A | d = t² works, d = 1 fails |
| 3.2 | orthogonality | p = 2, −ord_t, x = (1 + t) | 1 + (1 + t) = t, value −1 < 0 | not orthogonal; (t) is |
| 3.3 | independent symbols | gr of −ord_t on k(t) | k[τ, τ⁻¹], τ of degree −1 | holds |
| 3.4 | log volume | x = (t), y = (1 + t), (t^(p+1)); x = (1 + t), y = (t) | λ = −1, 0; λ = 1 | (1 + t) has no bound 0, consistent with (iii) |
| 3.5 | homogeneous ⇒ orthogonal | p = 2, (s + t², t), degree weight | (s + t²) + t²·1 = s: weight 1 < 2 | homogeneity needed |
| 3.6 | homogeneous denominators | cusp, a = t² + t³ | components t², t³ both denominators; t² ∉ q = (t³)k[t] ∩ A | holds |
| 4.1 | formal motions | Taylor shift, deg | contracts at 1; at 2: 0 + 2 > 1 | holds |
| 4.2 | shifts by d^(2p) | p = 2, cusp, shift of t³ by 1 | σ(t²) = t²(1 + t^(−6)T²)^(1/3), T²-coefficient t^(−4) ∉ A | denominator needed |
| 4.2 | | shift by t^8 | σ(t³) = t³ + t^8 T, σ(t²) = t²(1 + t^10 T²)^(1/3) ∈ A[[T]] | holds |
| 4.2 | | route bound | δ(τ_j g) ≤ 2pj: r = 0 term 2p ≤ 2pj, r ≥ 1 term p·2pr ≤ 2pj | exponent 2p suffices |
| 4.3 | contraction by orthogonal shifts | σ(t) = t + t²T, −ord_t | −2 + 1 = −1; c > 1 fails at σ_1(t) | sharp |
| 4.3 | | p = 2, shift of 1 + t by t | σ(t) = t(1 + T): 0 + 1 > −1 | orthogonality needed |
| 4.4 | orthogonality from shifts | shift of 1 + t by t | contracts only at c ≤ 0, needs c ≥ 1 | consistent |
| 4.5 | graded shifts | shift of t by 1 + t | σ_1(t) = 1 + t not homogeneous | q homogeneous needed |
| 4.5 | | p odd, u = t + t², shift of u by 1 | σ_1(t) = 1/(1 + 2t), lead 1/(2t) | homogeneous p-basis needed |
| 4.6 | words | p = 2, t² | σ_1σ_1(t²) = 0; σ_2(t²) = 1 attains 2 | higher orders needed |
| 4.7 | word bounds | Taylor shift, t^a | words of degree > a kill t^a: N = a | holds |
| 5.1 | orbit valuations | Taylor shift, deg, cost c | μ = max(1, c)·deg: M(t) = max(1, c), M(t²) = max(2, 1 + c, 2c) = 2M(t) | holds |
| 5.2 | tropical bounds | cost x on x ≥ 0 | μ(x)(t) = max(1, x) = max of entry (1, ·) and (0 + x, ·) | holds |
| 5.3 | frames carried back | (t, t) for μ = g = 2deg, m = deg | μ(t) = g(t) = 2, m(t) = 1 | frames must change; (t, 1) works |
| 6.1 | extension data | 2·deg vs deg, marks {t} | 2 ≠ 1 at t | marks fix values |
| 6.2 | SR_k | m = 0 on K^× | every Cartier frame adapted to (m, m); frames exist via separating transcendence basis | instance holds |
| 7.1 | marked algebras | cusp, M = {t², t³} | smooth off (t², t³); centre M | holds |
| 7.2 | centred valuations | ±ε·ord_t, −ord_t | depth ε; +ε positive at t; −ord_t not infinitesimal | sign and size as stated |
| 7.3 | tilts | 1 + t at x = −ε·ord_t | tilt 1 − ε; W + x gives 1 > 1 − ε = max of terms | leading parts needed |
| 7.4 | bounds from generators | k[s, t], M = {s}, v(s) = 1, v(t) = 2 | v ≤ W on M, v(t) = 2 > 1 | generators, not marks |
| 8.1 | valuation families | tilt family on k[t] | r_x(f) = −deg f·depth(x); mark gap with equality | holds |
| 8.2 | frames off the boundary | cusp, x = −ε·ord_t | depth 2ε; every homogeneous denominator in (t², t³), tilt < W | depth 0 needed |
| 8.3 | finite frame cover | k[t] | tilt_x = (1 − depth)·deg; frame (t, 1) | holds |
| 8.4 | ideal values | tilt family, deg f = a | r_x(f) = {t^a}(x) − {1}(x), N = 1 | holds |
| 9.1 | RC_k | M = {1} | S = {1} resolves A | instance holds |
| 9.2 | headline | cusp | marked cusp, I = a | holds |

One check failed while I was writing, and I corrected it before writing it in. In 1.5 a check first claimed that (−1, 0) is never derived, but weakening from (0, 0) derives it. The check now says that (0, −1) is never derived.

## Notions moved down from later roadmaps

These come from ResolutionInPositiveCharacteristicPartIII. It needs them at the same generality, and filed §6 used special cases of them. They are stated here, and Part III should cite these sections instead of stating them.

- Its §1 statement (valuation rings as infinitesimal log valuations) → 1.3(b).
- Its §6 (log volume (i)–(iii)) → 3.4.
- Its §7(a)–(c) definitions (formal motions, contraction and its monotonicity, cutoffs on s ⊆ X with their monotonicity) → 4.1.
- The first clause of its §7(i) (shift by d^(2p) for x ⊆ A) and its algebraicity clause → 4.2. The second clause, shifts of p-bases not in A, stays in Part III. Its denominators come from Part III §5(i).
- Its §7(ii) → 4.3; its §7(iii) → 4.4.
- Its §8 (words, orbit valuations, uniform orbits, (i)–(iv)) → 4.6, 5.1, 5.2.
- Its §10(ii) (agreement on independent symbols, total ring of fractions) → 1.4.
- Its §16 (frames carried back) → 5.3.

Part III §8 and §16 carry outline statuses (T2), and those are kept here: 5.1(ii) and 5.3 are marked outline.

## Proposed Part IIs

None.

## Gaps

There are four gaps, all for suppliers on main. Each gap's text is written out in full under Exact supplier contracts. The *Needs:* lines cite each gap in layer form, which is why the section check finds nothing for them.

| slug | supplier, place | needed by |
|---|---|---|
| lfr2-graded-rings-of-valuations | LocalFieldsRamificationPartII, §5.7 at the end of Layer 5 | 1.4, 2.2, 3.3, 7.4, 8.3 |
| sqe-countable-ordered-groups-in-saturated-groups | SaturationAndQuantifierElimination, §3.5 at the end of Layer 3 | 1.2 |
| ddr-p-bases-of-rings | DerivedDeRhamCohomology, §0.27 at the end of Layer 0 | 3.3, 3.4, 4.2, 4.5, 5.3, 8.2 |
| dvf-valuation-p-bases | DefectOfValuedFields, §2.7 at the end of Layer 2 and §8.5 at the end of Layer 8 | 3.3 |

Ids were checked on main.

- LocalFieldsRamificationPartII Layer 5 has headed sections 5.1, 5.3 and 5.4 and bold-labelled sections **5.2**, **5.5** and **5.6**. The new section is therefore §5.7, not the §5.5 of the target triage (G9).
- SaturationAndQuantifierElimination Layer 3 ends at 3.4.
- DerivedDeRhamCohomology Layer 0 ends at 0.26.
- DefectOfValuedFields Layer 2 ends at 2.6 and Layer 8 at 8.4.
- Open PRs #1813 and #7662 change LocalFieldsRamificationPartII but add no Layer 5 id. No open PR changes the other suppliers, LocalUniformization or JetSchemesAndArcSpaces.

Placement follows the merge order:

| Roadmap | Merge-order position |
|---|---|
| DerivedDeRhamCohomology | 33 |
| NashBlowups | 47 |
| ClassicalAdicEtaleCohomology | 91 |
| PadicDifferentialEquationsAndRigidCohomology | 142 |
| LocalFieldsRamificationPartII | 452 |
| DefectOfValuedFields | 454 |
| LocalUniformization | 460 |
| ResolutionInPositiveCharacteristic | 461 |
| SaturationAndQuantifierElimination, JetSchemesAndArcSpaces, EnhancedDerivedSheaves | on main, not listed |

Three filed clauses and comparisons would cite later roadmaps from their supplier, so they were moved:

- A-LFR (c) contains "without transcendence defect (DefectOfValuedFields §8.1) iff trdeg_k gr_v K = trdeg_k K". DefectOfValuedFields comes after LocalFieldsRamificationPartII, so this clause moves to DefectOfValuedFields §8.5(a).
- A-LFR (b) compares with LocalUniformization §1.2 (position 460). The comparison moves to this README's Scope.
- A-DDR compares with NashBlowups §§5.1–5.3 (position 47, after DerivedDeRhamCohomology at 33) and EnhancedDerivedSheaves §E1.6. Both comparisons move to Scope.

A-DVF is split. Clause (e) cites DefectOfValuedFields §8.1, which is later in the same roadmap than Layer 2, so (e) goes to §8.5(b) and (a)–(d) stay at §2.7.

## Sources not read

- OAI26lib `lean/OAI/AlgebraicGeometry/Resolution/Simultaneous/Extension.lean` and `.../Simultaneous/CartierFrame/Jacobian.lean`. The sources service refused both as unrecognised files, so they were not opened.
  - The declaration names cited from them come from the filed text: ExtensionData, Refines and exists_refinement for 6.1 and 6.2; logVolumeChange, LogVolumeBound, logVolumeBound_of_jacobianDet, cartierTerm_le and logVolumeBound_zero_iff for 3.4 and 4.4. The plan's locators say so.
  - The rest was checked in files that were read: `FR/Jacobian.lean` (jacobian, jacobian_chain, isPBasis_iff, det_jacobian_update) and `S/CartierFrame/Contraction.lean` (logVolumeBound_of_shift, LogVolumeBound.contracts). The second refers to LogVolumeBound.
- No needs-references request was filed. Every other OAI26lib file cited was read at commit 25d68c0, and Tei03 was read at the cited §2.3 and Proposition 3.5. In Tei03 these are printed pp. 11 and 19, Tei03 lines 497 and 929.

## Other checks

- **Ownership.** No roadmap on main or in an open PR owns formal motions as Hasse–Schmidt derivations preserving a subalgebra, tropical bound pairs, p-bases of rings, orbit valuations, ℵ₁-saturation of `Hyperreal`, or Gauss valuations over a monoid algebra.
  - "Log volume" matches LogVolumesOfLabelledMatrices, which is a different object; Scope says so.
  - `roadmaps overlaps ResolutionInPositiveCharacteristicPartII` reports that the roadmap is on neither main nor an open PR.
- **Library names.** Every backticked name in the README was found at the pins: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52, Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008.
  - `LinearOrderedAddCommGroup` no longer exists as a class. 1.5 cites `LinearOrder` and `IsOrderedAddMonoid` instead.
- **Tool checks.** `sources check` reports 0 problems on `sources.toml`, and `signs` reports 0 problems on the README.
- **Internal consistency.** In plan.json every prerequisite uses an allowed kind, every target prerequisite points to an earlier target, and every gap's neededBy equals the set of targets that cite it. These were checked with a script. Each README *Needs:* line matches its target's prerequisites.
- **Part V's Cartier filtration** (C_e-stable subspaces, its P4) is used by ResolutionInPositiveCharacteristicPartV and ResolutionInPositiveCharacteristicPartIII. No statement here needs it, so it is not planned here.
- **Suspicious text.** None found in the issues, filings or fetched sources read for this job.

## Dependency check

```
candidate: ResolutionInPositiveCharacteristicPartII is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

There is no UPWARD line and no CYCLE line.

## Section check

```
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/README.md:175: ResolutionInPositiveCharacteristic §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/README.md:559: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/README.md:652: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/README.md:741: ResolutionInPositiveCharacteristic §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/README.md:741: ResolutionInPositiveCharacteristic §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartII/README.md:741: ResolutionInPositiveCharacteristic §4.2: no roadmap has that name
sections: 6 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All six findings cite the parent, ResolutionInPositiveCharacteristic.

- Its package design has been accepted (board commit f12922e75f6a69d85eea75b59d750e4fb21b46c2), and it is at position 461 of the merge order. It is not yet on main.
- The sections cited exist in that package: §3.3 (smoothness off a subspace, resolving, regularity), §4.1 (gradings, finite homogeneous spans) and §4.2 (GAR_k).
- The findings resolve when the parent merges, and they cannot be avoided: the headline is the parent's GAR_k.
- The supplier additions are cited in layer form, so they produce no findings.

## Filed text

Filed Part I ids are remapped to the accepted package as follows: Part I §5(c) → ResolutionInPositiveCharacteristic §3.3; §5(e) → §4.1; §5(f) → §3.3 (regular ⇔ formally smooth); §6 → §4.2.

| Filed | Disposition | Where | Note |
|---|---|---|---|
| Header, end goal | reworded | Summary | DivisorClassesOnSurfacesOverFiniteFields stated first |
| §1(a) weight | same | 2.1 | API added |
| §1(b) | same | 2.2(b) | route as filed. The A-LFR (b) graded-domain clause is cited as filed, as an identification |
| §1(c) | same | 2.3 | |
| §2(a) marked algebra, resolving centre | same | 7.1 | Part I §5(c) cited as ResolutionInPositiveCharacteristic §3.3 |
| §2(b) centred valuations, depth, parameters | same | 7.2 | |
| §2(c) tilt | same | 7.3 | |
| §2(i), (ii) | same | 7.2(i), (ii) | (ii) routes through 1.3(b) |
| §2(iii) | same | 7.3(a), (b) | filed T2. The route here is complete; see Beyond |
| §2(iv) | same | 7.4 | |
| §2 Needs A-SQE | moved | SaturationAndQuantifierElimination §3.5 (gap), used in 1.2 | |
| §3(a) Cartier coefficients | reworded | 3.1 | stated through Tau Ceti `TauCeti.IsPBasis.basis` |
| §3(b) Cartier frame | same | 3.1 | the length n = trdeg is made explicit, as in the Lean |
| §3(c) orthogonal, adapted | same | 3.2 | the PadicDifferentialEquationsAndRigidCohomology §RD.0.48 citation is kept as a comparison |
| §3(d) tropical bounds | reworded | 1.5 | over a linearly ordered ℚ-vector space E; 𝕍 is the case used |
| §3(e) valuation family | same | 8.1 | |
| §3(f) finite cover | same | 8.1 | |
| §4(a) formal motions, shift, contraction, algebraic, cutoff | reworded | 4.1 | cutoff on s ⊆ X and general Γ, at Part III §7's generality |
| §4(b) extension data, refines | same | 6.1 | |
| §4 Statement | same | 6.2 | named statement SR_k; route cited as ResolutionInPositiveCharacteristicPartIII. Filed line numbers not carried into the README |
| §5(a) | same | 3.5 | |
| §5(b) | same | 3.6(b) | 3.6(a), the Lean's lemma used in the filed route, is stated |
| §5 Statement | same | 8.2 | route as filed |
| §6 header (word, cost, weighted value) | same | 4.6 | |
| §6(a) | moved (route moved down from Part III §7(i)) | 4.2 | Part III's route is an outline (T2). The route here is complete for x ⊆ A; see Beyond |
| §6(b) | same | 4.5 | T1 as filed; the definition of graded is stated |
| §6(c) | moved (Part III §7(ii)) | 4.3 | general Γ |
| §6(d) | same | 4.7 | filed T2. The route here is complete; see Beyond |
| §6(e) | moved (Part III §8(b), (c), (i)–(iii)) | 5.1 | (ii) kept as outline |
| §6(f) | moved (Part III §7(iii) with §6(iii)) | 4.4, with 3.4 | |
| §6(g) first sentence | moved (Part III §10(ii)) | 1.4 | the case used is stated as a paragraph of 1.4 |
| §6(g) second sentence | same | 3.3 | T1 with the additions, as filed |
| §6(h) | moved (Part III §16) | 5.3 | outline (T2) kept |
| §6(i) | moved (Part III §8(iv)) | 5.2 | |
| §6 Status sentence ("special cases of statements Part III makes") | reworded | Scope, "Moved down here" | the general statements are now here |
| §7 | same | 8.3 | T1 given SR_k; seven-step route with ids remapped |
| §8 lists, shared maxima, ideal values; Statement | same | 8.4 | outline (T2) kept |
| §9 | same | 9.1 | named statement RC_k. Its three declarations are cited by name. Part V's §§2(c), 4(c), 6(c) are not cited, being in a later roadmap; Part V is named as the route |
| §10 | cited | 9.2 | GAR_k is ResolutionInPositiveCharacteristic §4.2 in the same words. 9.2 is the implication, T1 given SR_k and RC_k |
| §11 | moved | Conventions, "Characteristic" | remark; ids remapped |
| A-LFR (a), (b), (c) | moved | LocalFieldsRamificationPartII §5.7 | (c)'s transcendence-defect clause → DefectOfValuedFields §8.5(a); the LocalUniformization §1.2 comparison → Scope |
| A-SQE | moved | SaturationAndQuantifierElimination §3.5 (i)–(iii) | clauses labelled; route as filed |
| A-DDR (a)–(g) | moved | DerivedDeRhamCohomology §0.27 | the NashBlowups and EnhancedDerivedSheaves comparisons → Scope |
| A-DVF (a)–(d) | moved | DefectOfValuedFields §2.7 | |
| A-DVF (e) | moved | DefectOfValuedFields §8.5(b) | it cites §8.1 of the same roadmap, so it is placed after Layer 8 |
| Sources paragraph | reworded | References, sources.toml | line numbers kept out of the README |

Nothing filed is NOT CARRIED.

## Doubts about the filed text

1. **§4 status and S/Extension.lean.** §4's status says the statement is proved in the Lean development, citing S/Extension.lean. I could not open that file. The supporting evidence is indirect:
   - G/AffineResolution.lean, which was read, takes no SR or RC hypothesis.
   - G/MarkedAlgebra/Orbit.lean (exists_finite_frame_cover) carries no extra hypothesis either.

   The declaration names for 6.1 and 6.2 come from the filing.
2. **S/CartierFrame/Jacobian.lean.** 3.4 and 4.4 cite this file through the filing's declaration names, and I could not open it. Its companion FR/Jacobian.lean, which was read, has the Jacobian, its chain rule and the Jacobian criterion. Contraction.lean, also read, uses LogVolumeBound.
3. **Statuses inherited through Part III.** The filed statuses of §6(a), (c), (e), (f), (g), (h), (i) come from ResolutionInPositiveCharacteristicPartIII's statuses, and that roadmap is untriaged.
   - Part III §7(i) is T2 because the Lean's rescaling lemma is taken by statement.
   - For the case used here (x ⊆ A, d a denominator), the route in 4.2 is now complete.
4. **§2(iii) and §6(d) are filed T2, but the filed routes are close to complete.** I completed them in 7.3 and 4.7 and could find no hidden step. A reviewer may prefer to restore the outline marks.
5. **A-LFR (b) for §1(b) and §2(iv).** The filing cites the graded-domain clause of A-LFR (b) for both. The routes here (Hahn series in 2.2, monomials in generators in 7.4) do not use it. The citation is kept, as filed, as an identification in the route and on the *Needs:* line.
6. **Target triage.**
   - G9's id LocalFieldsRamificationPartII §5.5 is taken; this design uses §5.7.
   - G9 places all of A-DVF at DefectOfValuedFields §2.7, but its clause (e) cites §8.1 of the same roadmap, so (e) goes to §8.5.
7. **Part I wording.** The note G12 for Part I's maintainers still applies. Part I's "Downstream consumers" says its Layers 7–9 hold "without hypothesis" with Part II. In fact this roadmap proves GAR_k only given SR_k and RC_k.

## Beyond the filed text

- 2.2(a) and (c): weights from M-gradings for every monoid with an injective additive map to ℝ, with the characterisation of such monoids. The filed (b) is the case M = ℕ^J.
- 1.3(a): every valuation ring with countable value group. The filed form, Part III §1, is 1.3(b).
- 1.5 over any linearly ordered ℚ-vector space, with the closure API (differences, minima, rational multiples, restriction).
- 1.4 at Part III §10(ii)'s generality (total ring of fractions).
- 4.1 API: contraction tested on A, and the monotonicity of contraction and cutoffs. 4.3 and 4.4 for any value group Γ.
- 4.2(a): a complete route. The lifting map τ along the p-basis gives δ(τ_j g) ≤ 2pj, which explains the exponent 2p.
- 4.7: a complete route by Noetherian stabilisation of coefficient vectors, taking components of the multipliers.
- 7.3: a complete route, and clause (c), that g(lead f) = g(f) between tilt and weight, from the Lean's valuation_lead_of_bounds.
- 7.4: a direct route through monomials in the generators.
- 5.1(i): the orbit valuation is trivial on k when m is, with no fraction-field hypothesis.
- 6.1 API: restriction of refinements, and triviality of refining families on k.
- 3.1 API on denominators: d·a, d²·f ∈ A ⇒ d²·C_e(f) ∈ A, and f^p ∈ A ⇒ d·f ∈ A. 3.6(a), homogeneous Cartier coefficients.
- The Checks of every section, and the cusp worked end to end.
