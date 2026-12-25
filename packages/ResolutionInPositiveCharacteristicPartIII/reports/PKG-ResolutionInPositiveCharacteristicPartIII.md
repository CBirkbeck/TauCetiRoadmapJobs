# PKG-ResolutionInPositiveCharacteristicPartIII

The accepted design is written out as `packages/ResolutionInPositiveCharacteristicPartIII/README.md`, `Suggested.lean`, `metadata.toml` and `sources.toml`, with three supplier units under `additions/` and `additions.json`. `design/plan.json` is unchanged: every `gaps` entry has a record, and none was stated already elsewhere.

## Headline theorems

| Headline | README | Lean | Status |
|---|---|---|---|
| Simultaneous refinement, given (AC) | 5.4 | `exists_refinement` | stated |
| The finite orthogonality test, given (AC) | 4.4 | `exists_finite_orthogonality_test` | stated |
| Abhyankar valuations are those with an orthogonal p-basis, found in A with n elements | 2.3(ii′) | `isAbhyankar_iff_exists_orthogonal_pBasis` | stated |
| Ultralimits of log valuations, with transfer of PL comparisons | 1.6 | `exists_ultralimit` | stated |

The named statement (AC)_k (4.2) is the proposition `AbhyankarFromCoarsening k`. It is a hypothesis of the two theorems that use it and is never asserted.

The definitions in the file serve only these four statements:
- for the values: `value`, `IsPL`, `valueFunctions`;
- for the Abhyankar condition: `HasIndependentSymbols`, `symbolTrdeg`, `IsAbhyankar`;
- for p-bases and frames: `pSum`, `HasOrthogonalPMonomials`, `cartierCoeff`, `CartierFrame` with `IsOrthogonal` and `IsAdapted`;
- for motions: `FormalMotion` with `coeffMap`, `Contracts`, `IsAlgebraic` and `HasCutoff`, and `CappedMotion`;
- for the scales: `bigO`, `aboveScale`, `scaleCoefficient`, `atScale`;
- for refinement: `TropicalBound`, `entries`, `ExtensionData`, `ExtensionData.Refines`;
- two instances: an ℝ-algebra structure on ℝ* through `Hyperreal.coeRingHom`, and `PosSMulMono ℝ ℝ*`.

Every headline is statable at the pins. The module docstring names the README targets that are not restated.

## What the README could not support, and corrections to the design

- **ℝ* is not an ℝ-module at the pins.** The design said that O(R) and o(R) are Mathlib's `FiniteArchimedeanClass.closedBall` and `FiniteArchimedeanClass.ball`. Those need `Module ℝ ℝ*` and `PosSMulMono`, and pinned Mathlib has neither instance for `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean declares only `Field`, `LinearOrder` and `IsStrictOrderedRing`). 1.4 now gives ℝ* its ℝ-vector-space structure through `Hyperreal.coeRingHom`, and `Suggested.lean` declares the two instances with real bodies.
- **The complement in 1.4 is an argument.** The gate's statement-hygiene scan flagged a definition that chose the complement by `.choose`. α_R, s_R and β_R now take the complement C as an argument. 1.4 says that every statement holds for each C. (AC)_k is made for every C (4.2 and `AbhyankarFromCoarsening`).
- **The Abhyankar condition in Lean.** The graded ring of a valuation is a heavy construction. 1.2 gains clause (d), with its route and two Checks:
  - elements with v(x_i) ≠ −∞ have algebraically independent symbols exactly when v(x^α) ≤ v(P(x)) for every nonzero P ∈ k[X] and every α in its support;
  - so trdeg_k gr_v B is the supremum of the sizes of such families.
  
  `IsAbhyankar` is stated through (d), for every commutative k-algebra B, so it has the README's generality.
- **Where (AC)_k is proved.** The design said that ResolutionInPositiveCharacteristicPartIV "is to state (AC)_k again". Part IV's accepted design (board main, `packages/ResolutionInPositiveCharacteristicPartIV/design/README.md`, its Layer 9 introduction and Scope) says the statement "is ResolutionInPositiveCharacteristicPartIII's and is not stated again here". ResolutionInPositiveCharacteristicPartVII §7.3 proves it (Part VII's accepted design). The Summary, 4.2 (route paragraph and status), Downstream consumers and Scope now say that the route begins in Part IV and that Part VII §7.3 states (AC)_k again and proves it. Part VII is added to Downstream consumers with the sections it uses: §§1.1, 1.2, 1.4, 2.1, 3.1 and 4.1, as its Conventions list them.
- **Supplier ids.** The worker's check (`additions.accepted_ids` on main) accepts one id in each supplier layer:
  - LocalFieldsRamificationPartII Layer 5: 5.7;
  - DerivedDeRhamCohomology Layer 0: **0.27** (the design expected 0.28);
  - DefectOfValuedFields Layer 8: 8.5.
  
  Every citation of the DerivedDeRhamCohomology unit now reads §0.27.
- **Review notes applied.**
  - C01: an entry *From TauCetiRoadmap.ClassicalAdicEtaleCohomology* (§5.3, the Gauss valuation) is added, and the unit's needs line cites it.
  - N01: the units carry no "Used in …" consumer line.
- **Form.** The supplier contracts now summarise the three units instead of restating them. The units themselves are under `additions/`.
- **TeX residue.** The gate counts `_{` and `^{` outside code as failures, and the design had 132 of them. They now read `c_(x,i)`, `x^(e′)`, the form ResolutionInPositiveCharacteristicPartV uses.
- **Wording.** "planned" before ResolutionInPositiveCharacteristicPartIV is gone. The Summary was trimmed to about 530 words.

## Notions moved down from later roadmaps

None in this package. The design had already moved ResolutionInPositiveCharacteristicPartII's vocabulary into this roadmap, and `additions.json` records those sections as this roadmap's own:
- log valuations, 1.1;
- formal motions, 3.1;
- words and orbit valuations, 3.4;
- extension data and refinements, 5.3.

## Duplication sweep

Every definition and theorem was checked by object against main, the open roadmap pull requests (through `roadmaps grep` and `roadmaps show`) and the pinned libraries. No removals were needed.

- *Graded ring of a valuation, initial forms, principal symbols.* No roadmap states them: "graded ring of a valuation" has no match on main or at any open head. Tau Ceti has only the ideal-adic `Ideal.AssociatedGraded` (TauCeti/RingTheory/Ideal/AssociatedGraded.lean, used in AlgebraicGeometry/Blowup/Point/Order.lean), a different object.
- *Gauss valuation with a weight over any value group.* ClassicalAdicEtaleCohomology §5.3 has weight 1 and is cited. The other hits are real-valued norms:
  - RigidAnalyticGeometry, ShortGRH/CompositeThetaLiftsAndShortForms (`MvPowerSeries.gaussNorm`), Mathlib `Polynomial.gaussNorm`;
  - Tau Ceti's rank-one Gauss points (TauCeti/AlgebraicGeometry/AdicSpace/Spa/Polydisc/GaussPoint/*);
  - LocalUniformization §1.2 is about real monomial valuations on regular local rings.
- *Jacobian criterion, lifts along a p-basis, p-basis ⇔ separating transcendence basis.* Not in DerivedDeRhamCohomology, and not in its §0.27 at the head of #7897 (ResolutionInPositiveCharacteristicPartV, p-bases of local rings). The Jacobian criterion has no match anywhere. Not in Tau Ceti either: FieldTheory/Frobenius/PBasis.lean, RingTheory/Derivation/PBasis.lean and RingTheory/Kaehler/PBasis.lean have p-bases, coordinate derivations, `derivationEquiv` and the Kähler criterion, but no Jacobian, lift or transcendence statement. Not in Mathlib: FieldTheory/SeparablyGenerated.lean and FieldTheory/TranscendentalSeparable.lean have separable transcendence bases, but nothing on p-bases.
- *Valuation p-bases of function fields.* Elsewhere only in height one:
  - PadicDifferentialEquationsAndRigidCohomology §RD.0.48, compared;
  - MetricUltraproductsOfNormedRings (#7675), for complete normed fields, through distortion. That is a different setting and is not cited.
- *Orbit valuations, symbol height, log valuations, capped motions, scales α_R/β_R, ultralimits of log valuations.* No matches outside ResolutionInPositiveCharacteristicPartV. Part V owns domination (§1.3), Cartier frames (§2.1) and tropical bound pairs (§2.2), all cited. Its §3.1(c) is compared.
- *Ownership against open work.* Checked through the `roadmaps` tools against the open heads, including #7897, #8690, #7675, #8484 and #7690. One owner for each object, as in Scope and ownership.

## Supplier additions

| slug | supplier | layer | id | title |
|---|---|---|---|---|
| graded-ring-of-a-valuation | LocalFieldsRamificationPartII | Layer 5: composition and finite height | 5.7 | The graded ring of a valuation and Gauss valuations |
| p-bases-jacobians-and-lifts | DerivedDeRhamCohomology | Layer 0: André–Quillen criteria and local differential algebra | 0.27 | p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases |
| valuation-p-bases-of-function-fields | DefectOfValuedFields | Layer 8: valued function fields without transcendence defect | 8.5 | Valuation p-bases of function fields over a perfect field |

- **Form.** Each unit has the form of the last unit of its layer:
  - a bold label `**5.7 …**` after LocalFieldsRamificationPartII's `**5.6 …**`;
  - `### 0.27` and `### 8.5` headings in the other two.
  
  The units carry no record line and no source line. Their statements derive from the sections their needs lines cite.
- **Declarations.** Each supplier names per-section declarations in its `Suggested.lean`, so each unit ships declarations with fully qualified names, appended after the namespace's `end`:
  - `exists_gaussValuation_weight` (clause (e));
  - `DerivedDeRham.isPBasis_iff_det_ne_zero`, `DerivedDeRham.existsUnique_lift_of_isPBasis`, `DerivedDeRham.isPBasis_iff_isTranscendenceBasis`;
  - `IsValuationPBasis`, `exists_isValuationPBasis_iff` (on DefectOfValuedFields' own `IsWithoutTranscendenceDefect`).
- **Checks run.**
  - `additions.package_problems`: `[]` (0 problems).
  - `additions.apply_package`: no problems.
  - The composed supplier `Suggested.lean` files elaborate with `sorry` warnings only:

    | Supplier | `sorry` warnings before | after |
    |---|---|---|
    | LocalFieldsRamificationPartII | 9 | 10 |
    | DerivedDeRhamCohomology | 8 | 11 |
    | DefectOfValuedFields | 15 | 16 |

    There are no other messages.
- **Two adders of one id.**
  - DerivedDeRhamCohomology §0.27 is also added by ResolutionInPositiveCharacteristicPartV (#7897, *p-bases of local rings and regularity over a perfect field*) and by the accepted ResolutionInPositiveCharacteristicPartVII package.
  - LocalFieldsRamificationPartII §5.7 is also added by ValuationsOfOrderedFields (#8690, *Overrings and convex subgroups*).
  
  The second to merge renumbers its addition and its citations. This README cites Part V's DerivedDeRhamCohomology section by its title only. On its *Needs:* and Dependencies lines it cites all three of its own units by supplier layer and title. The DefectOfValuedFields unit cites the DerivedDeRhamCohomology unit the same way, so a renumbering touches only the prose citations.
- **List lines for the port.** The package format carries the unit only. At the port, the suppliers' own lists can take these lines:
  - a downstream-consumers entry for this roadmap in all three suppliers;
  - in DefectOfValuedFields, a DerivedDeRhamCohomology entry in its supplier contracts and in the Layer 8 Dependencies (§§0.23, 0.27);
  - in LocalFieldsRamificationPartII's ClassicalAdicEtaleCohomology contract, a mention of the Gauss valuation of §5.3, which names only the tame quotient today.

## Adversarial pass

The line is K = k(t), k perfect of characteristic p, v = −ord_t unless stated. "Multiplicative" means the Mathlib carrier.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2(d), the criterion | the line, x = (t), P = 1 + X, X² + X³, 5X + 2X³, 3; x = (s, t) for v(f) = −ord_t f(φ, t), P = X₁ − X₂; x = (0) | v(P(t)) = −min{i : a_i ≠ 0} = max_i(−i): 0 = 0, −2 = −2, −1 = −1, 0 = 0; v(s − t) = −ord_t(φ − t) ≤ −2 < −1 = v(s); for x = (0), x^α is 0 for α ≠ 0 and v(c₀) = 0 = v(1) | true; v(x_i) ≠ −∞ is needed (x = (0) passes the inequality) | clause (d) and two Checks added |
| 1.2(d), the supremum vs `IsAbhyankar` | line; trivial valuation on k(t); v of the second Check | symbolTrdeg = 1 = trdeg, so Abhyankar; trivial: P(t) ≠ 0 gives v(P(t)) = 1 ≥ 1 = v(t^α), so 1 = 1, Abhyankar (1.2(c)); φ-example: every pair fails, symbolTrdeg = 1 < 2 | agrees with 1.2(a)–(c) and the Checks | none |
| 1.4, ℝ-module structure | r = 2, a = 1 ≤ b = 1 + ε; r = 0 | 2 ≤ 2 + 2ε; 0 ≤ 0; r • x = (r : ℝ*)·x (`rfl` in Lean) | monotone; Mathlib balls applicable | sentence and instances added |
| 1.4, β_R for each complement | R = ε, x = 3ε + ε²; x = r·R | α_ε(x) = 0 for every C, since x ∈ O(ε); s_ε = stdPart(3 + ε) = 3; β = 3ε; β_R(rR) = 0 + stdPart(r)·R = rR for every C | the Checks hold for every C | "each choice of C" |
| 4.2 Check, rank one at R | values in ℝ·R | α_R(rR) = 0, so u = α_R∘v is 1 on K^× (trivial, Abhyankar by 1.2(c)) | consistent with `AbhyankarFromCoarsening` over every C | none |
| 4.2 second Check (contraction needed) | the φ-valuation rescaled by ε | values in ℤ·ε fixed by β_ε, α_ε∘v trivial, v not Abhyankar | the hypothesis on capped motions carries the content | none |
| `HasOrthogonalPMonomials` = 2.1 | p = 2, x = (t), v = −ord_t; g = −ord_(t−1) | values of c₀² and c₁²·t lie in 2ℤ and 1 + 2ℤ: orthogonal; g(1 − t) = −1 < 0 = g(1): not | matches the Checks of 2.1 | none |
| `cartierCoeff` | p = 3, x = (t), f = t⁵ | t⁵ = t³·t², C₂(t⁵) = t, others 0; ⌊5/3⌋ = 1, 5 ≡ 2 | matches 2.1 Check | none |
| `FormalMotion.Contracts` | Taylor shift, f = t | exp(0)·exp(c) ≤ exp(−1) iff c ≤ −1 | matches 3.1 Check | none |
| `FormalMotion.HasCutoff` | polynomial motion, σ_j(f_l) = 0 for j > N₀ | N = N₀, b = 0: u(0)·exp(j·c) = 0 ≤ exp(t·c), and Σ 0 = 0 | matches 3.1 Check | none |
| `exists_finite_orthogonality_test`, n = 0 | A = K finite over perfect k | S = ∅, Z = {(∅, 1)}; empty p-basis since K = K^p, C_∅(f) = f^(1/p) ∈ A | holds | none |
| `exists_refinement`, degenerate | X = ∅; ι = ∅ and the line with M = {t} | Z = ∅; g = v, Z = {((t), 1)}, v(1) = g(1) = 0 | holds | none |
| LocalFieldsRamificationPartII §5.7(e) | 3-adic u on ℚ with weights w = 1, 1/2, −1, 0, 2/3 (t = 3^(−w)); 1390 random products of polynomials with coefficients in {0, 1, 2, 3, 4, 5, 6, 9, 27} | min_j(v₃(a_j) + w·j) additive on every product (0 failures); f = 1 + X, g = 3 + X, w = 1: 0 + 1 = 1 | multiplicative; t = 0 excluded, as X ↦ 0 is no valuation of K(X) | Lean has `t ≠ 0` |
| §5.7(c), (d) | line; lexicographic rank two on k(s, t) and its first projection | 1 = 1 + 0; 2 = 2 + 0 for v; 2 = 1 + 1 for the coarsening (residue field k(t)): 2 ≤ 2 | true; route for (d) rewritten without subtraction in ℕ ∪ {∞} | route reworded |
| DerivedDeRhamCohomology §0.27(a) | (t + t^p), (t^p), with ℤ-derivations D, D(t) = 1 | D(t + t^p) = 1 + p·t^(p−1) = 1; D(t^p) = 0; a ℤ-derivation kills K^p, so D = ∂_t | true | none |
| §0.27(b) | B = K⟦T⟧, I = (T), b = t + T; I² = 0 step | Taylor shift; (t + T)^p = t^p + T^p; (a + i)^p = a^p + i^p ∈ a^p + I^p | true; k-linear as k = k^p | none |
| §0.27(c) | K = k; k = 𝔽_p(s), K = 𝔽_p(s^(1/p)) | ∅ is a p-basis iff K perfect, and ∅ is a separating transcendence basis; [K : K^p] = p with 1 element, trdeg = 0 | true; perfectness needed | none |
| DefectOfValuedFields §8.5(a), (b) | t-adic and trivial on k(t); 𝔽_p(s, t) with ord_t f(φ, t); k = K = 𝔽_p(s) | p = p·1, p = 1·p; p·1 < p², defect 2 − 1 = 1; {s} of length 1 with n = 0 | true | none |
| Summary and 4.2 on Parts IV and VII | Part IV and Part VII accepted designs | Part IV, Layer 9: "not stated again here"; Part VII §7.3: "(AC)_k … holds" | corrected | Summary, 4.2, consumers, Scope |

**Binder audit.** Every declaration of `Suggested.lean` was put through `#check @…` in one scratch file. Each elaborated type matches its README statement:
- `exists_refinement`: k, K, ι and X are in one universe;
- `exists_finite_orthogonality_test`: k and K are in one universe;
- every theorem carries `[Fact p.Prime] [CharP K p] [PerfectField k]` where the README has "k perfect of characteristic p", and `[Algebra.FiniteType k A] [IsFractionRing A K]` where it has "A finitely generated with fraction field K";
- `[Algebra.EssFiniteType k K]` is in 1.6 and 5.4.

No binder was lost. No change was needed after the audit.

## Elaboration

`lake env lean packages/ResolutionInPositiveCharacteristicPartIII/Suggested.lean`, run from the content checkout at the pins:
- exactly 4 warnings, each `declaration uses 'sorry'`, at `exists_ultralimit`, `isAbhyankar_iff_exists_orthogonal_pBasis`, `exists_finite_orthogonality_test` and `exists_refinement`;
- no other message.

The header is the `#min_imports` list. All README library names were checked by a `#check @` file at the pins; all exist.

## Dependency check

```
depcheck: 138 roadmaps, 682 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against dfb5fd60829e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (scratch clone of content at dfb5fd6, with this folder and the three composed suppliers)

```
gate ResolutionInPositiveCharacteristicPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring) | §5.7, unit of this package | yes: (a)–(d) | id 5.7 accepted on main |
| 1.2 | DefectOfValuedFields §8.1 | main | yes: without transcendence defect | |
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | #7897 | yes: clause (c), domination | case R = O |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | #7897 | yes: tropical bound pairs, (a), (b), closures | |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases of fields | |
| 2.1, 2.2, 2.3, 2.4, 4.1, 4.4, 5.2, 5.4 | ResolutionInPositiveCharacteristicPartV §2.1 | #7897 | yes: C_e and its clause (a), frames, orthogonality, adapted pairs, clause (c) | frames read for every subalgebra |
| 2.3 | DefectOfValuedFields Layer 8 (its section on valuation p-bases) | §8.5, unit of this package | yes: (b), (c) | |
| 2.3 | DefectOfValuedFields §8.1 | main | yes | |
| 2.4, 3.2, 4.1 | DerivedDeRhamCohomology Layer 0 (its section on Jacobians, lifts, transcendence bases) | §0.27, unit of this package | yes: (a); (b), (c); (c) | |
| 3.1 | JetSchemesAndArcSpaces §0.2 | main | yes: infinite-order Hasse–Schmidt derivations as maps into B⟦u⟧ | |
| 3.4, 5.1, 5.3, 5.4 | ResolutionInPositiveCharacteristicPartV §2.2 | #7897 | yes | |
| 3.5, 3.6, 4.1 | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring) | §5.7, unit of this package | yes: (a), (b); (e) for 4.1 | |
| LFR-II §5.7 | LocalFieldsRamificationPartII §5.1, §5.3 | main | yes: composites and residue valuations; Abhyankar inequality | |
| LFR-II §5.7 | ClassicalAdicEtaleCohomology §5.3 | main | yes: Gauss valuation, Gauss's lemma, value group, residue field κ(T) | |
| DDR §0.27 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases and the differential criterion | |
| DVF §8.5 | DefectOfValuedFields §§0.3, 1.1, 8.1 | main | yes: valuation bases and [L : K] = e·f; fundamental inequality; finite generation of Γ_F/Γ_K and κ_F/κ_K | |
| DVF §8.5 | LocalFieldsRamificationPartII §5.3 | main | yes | |
| DVF §8.5 | DerivedDeRhamCohomology §0.23 and Layer 0 (its section on Jacobians, lifts, transcendence bases) | main; unit of this package | yes: (c) | |

## Sources

- `sources.toml` keeps its one entry, OAI26lib (certified, author page), with `cited_for` now listing the README's sections. No source was fetched.
- The README's classical facts reach it through supplier sections, which carry their own classical citations:
  - the Abhyankar inequality, LocalFieldsRamificationPartII §5.3 (Kuhlmann–Kuhlmann–Vişan);
  - transcendence defect, DefectOfValuedFields §8.1 (Kuhlmann);
  - p-bases, DerivedDeRhamCohomology §0.23 (Matsumura, Stacks);
  - Hasse–Schmidt derivations, JetSchemesAndArcSpaces §0.2 (Vojta);
  - the Gauss valuation, ClassicalAdicEtaleCohomology §5.3.
- The units cite no source. Each derives from the sections on its needs line.
- I take these statements to be new with OAI26lib:
  - the scales α_R, β_R and their transfer laws;
  - ultralimits of log valuations with transfer of PL comparisons;
  - the log-volume calculus (2.4);
  - formal motions with costs, cutoffs and capped motions;
  - orbit valuations and uniform orbits;
  - the symbol height (3.5);
  - the chain lemma (3.6(i)) and agreement on symbols (3.6(ii));
  - uniform cutoffs and adjusted costs (5.1);
  - frames carried back along orbits (5.2);
  - the finite orthogonality test (4.4);
  - (AC)_k;
  - simultaneous refinement (5.4).
- The criterion "Abhyankar ⇔ orthogonal p-basis" is classical in substance, through DefectOfValuedFields §8.5, which is derived from §§0.3, 1.1 and 8.1 there.

## Untrusted text

No text read contained instructions.

## Filed text

"Part IV", "Part V", "Part VI" and "Part VII" are ResolutionInPositiveCharacteristicPartIV, PartV, PartVI and PartVII.

| Filed section | Where in the roadmap | Disposition |
|---|---|---|
| Preamble: Scope | Summary; How to read the build; 4.2; Downstream consumers; Scope | reworded. "Part IV states it again (§14(c) there) and begins its route" follows the text to where the board placed it: the route begins in Part IV, and Part VII §7.3 states (AC)_k again and proves it (Part IV's accepted design: "not stated again here") |
| Preamble: Statuses and sources | Conventions, Statuses; Downstream consumers | reworded |
| Preamble: Conventions | Conventions | reworded |
| Preamble: Owned elsewhere | Scope and ownership; Exact supplier contracts; units | Part II's additions follow their text: LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §8.5 (units written here), and Part V's DerivedDeRhamCohomology section on p-bases of local rings. Part II's SaturationAndQuantifierElimination §3.2 addition is replaced by the Hahn route of Part V §1.3, as in the accepted design |
| Preamble: Notation | Conventions, Reading the library | same |
| §1(a) | Conventions, The value field | reworded |
| §1(b) | 1.1 | reworded |
| §1(c) | 1.2; LocalFieldsRamificationPartII §5.7 | moved; 1.2(d) added (Lean form of the Abhyankar condition) |
| §1 Statement | 1.3 | cited: ResolutionInPositiveCharacteristicPartV §1.3(c), the case R = O, derived in 1.3 (as corrected at the design stage) |
| §1 Route, Check | 1.3 | route of Part V §1.3; SaturationAndQuantifierElimination §§0.4, 3.2 compared; Check same |
| §2 | 1.4 | reworded; ℝ-module structure of ℝ* made explicit; the complement is any fixed one |
| §3(a) | 1.5 | reworded |
| §3(b) | 1.5 | cited: ResolutionInPositiveCharacteristicPartV §2.2 for the joint bounds and common maxima; substitution stated here |
| §4 | 1.6 | same |
| §5(a) | 2.1 | reworded; Cartier coefficients cited from Part V §2.1 |
| §5(b) | 2.2 | denominators same; frames, orthogonality and adapted pairs cited from Part V §2.1 |
| §5 Statement (i), (ii) | 2.2(i), 2.3(ii) with (ii′) | same; route through DefectOfValuedFields §8.5 |
| §5 Check | 2.2 Checks | same |
| §6 | 2.4 | same; Jacobian criterion is DerivedDeRhamCohomology §0.27(a) |
| §7 | 3.1, 3.2, 3.3 | same; lift and transcendence are DerivedDeRhamCohomology §0.27(b), (c) |
| §8 | 3.4 | same |
| §9 | 3.5 | same |
| §10 | 3.6 | same |
| §11 | 4.1 | same; the weighted Gauss valuation is LocalFieldsRamificationPartII §5.7(e) |
| §12 | 4.2 | same statement and status. The restatement follows the text from Part IV §14(c) to Part VII §7.3; the statement is now made for every complement in 1.4 |
| §13 | 4.3 | same |
| §14 | 4.4 | same |
| §15 | 5.1 | same |
| §16 | 5.2 | same |
| §17 | Conventions, Where the characteristic and perfectness enter | moved (remark); §0.28 → §0.27 |
| §18 | 5.3, 5.4 | same |

## Beyond the filed text

- 1.2(d): the independent-symbols criterion and the supremum form of trdeg gr_v B, with two Checks. It gives the Lean form of the Abhyankar condition.
- The ℝ-vector-space structure of ℝ* through `Hyperreal.coeRingHom` (1.4).
- The Conventions bullet on the formal statements.
- `Suggested.lean`, stating the four headlines.
- Lean declarations for the three units.
- The ClassicalAdicEtaleCohomology contract.
- ResolutionInPositiveCharacteristicPartVII in Downstream consumers.

## Doubts about the filed text

- The filed §12 status says (AC)_k "is stated again as Part IV §14(c)". The board's accepted Part IV design does not state it again. Part VII §7.3 does. This is recorded as the citation following its text, not as a departure.
- The status "proved in the collection's Lean development" stays as filed. I did not open the import closure of the library's affine resolution module.
