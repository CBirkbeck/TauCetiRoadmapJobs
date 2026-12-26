# PORT-ResolutionInPositiveCharacteristicPartIII

The accepted package `packages/ResolutionInPositiveCharacteristicPartIII` is ported to `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIII/{README.md,Suggested.lean,metadata.toml}`.

- **Branch:** `roadmap/resolution-in-positive-characteristic-part-iii`, created at `ea353d2`. That commit already carries the three supplier additions: LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §8.5.
- **Head commit:** `c1192f0caa403ff32f092d2d423e8a2ba17f2d8f`, with the message `ResolutionInPositiveCharacteristicPartIII: roadmap (README, Suggested.lean, metadata)`.
- **Build:** `lake build TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII.Suggested` printed `Build completed successfully (4810 jobs).`
  - It gave 4 warnings, each `declaration uses 'sorry'`, at lines 100, 168, 369 and 456: `exists_ultralimit`, `isAbhyankar_iff_exists_orthogonal_pBasis`, `exists_finite_orthogonality_test` and `exists_refinement`.
  - There were no other messages.
- **Gate:** run on the committed branch.

```
gate ResolutionInPositiveCharacteristicPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
```

## Draft pull request body

This roadmap serves two theorems that DivisorClassesOnSurfacesOverFiniteFields states given named inputs:
- for smooth projective schemes of dimension at most two over a finite field, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1);
- for abelian varieties over global function fields, the Tate–Shafarevich group is finite and the rank and leading-coefficient formula holds.

The second takes as an input the log resolution statement of ResolutionInPositiveCharacteristic. That roadmap reduces it to a graded affine statement, which ResolutionInPositiveCharacteristicPartII derives from two named inputs. This roadmap proves the first of those inputs, *simultaneous refinement*. Take log valuations, with values in Mathlib's hyperreals ℝ*, of a function field K over a perfect field k of characteristic p. Index them by any set, and let finitely many algebraic Hasse–Schmidt motions of a finitely generated model A contract them at given costs. The theorem raises them to valuations that:
- agree with them on finitely many marks;
- are contracted at the same costs;
- have values given by common-maximum formulas;
- each have, from one finite set of Cartier frames of A, a frame orthogonal for it whose denominator keeps its value.

On the way it builds:
- the scales of ℝ* and piecewise-linear formulas in valuation values;
- ultralimits of log valuations, with the transfer of piecewise-linear comparisons;
- orthogonal p-monomials and the criterion "Abhyankar ⇔ orthogonal p-basis", for log valuations with values in any linearly ordered abelian group;
- the log-volume calculus of a p-basis;
- formal motions with costs and cutoffs, orbit valuations, the symbol height and the chain lemma for valuations;
- capped motions and the finite orthogonality test.

The finite orthogonality test and simultaneous refinement hold given one named statement, *Abhyankar equality from the coarsening*. This roadmap defines it, never asserts it, and shows that it does not depend on the choice of linear complement behind the scales. ResolutionInPositiveCharacteristicPartVII proves it.

## Roadmaps this one depends on that are still pull requests

- **ResolutionInPositiveCharacteristicPartV**, at its open head. Its §1.3 (domination, clause (c)), §2.1 (Cartier coefficients and Cartier frames) and §2.2 (tropical bound pairs) are on *Needs:* lines. Its §3.1(c) is a comparison only. It is earlier in the merge order (line 502, against 503 here).

Other open roadmaps are named in prose only, as consumers, the end goal or comparisons, never on a *Needs:* line:
- DivisorClassesOnSurfacesOverFiniteFields and ResolutionInPositiveCharacteristic: the end goal and the base of the chain;
- ResolutionInPositiveCharacteristicPartVII: proves (AC)_k in its §7.3, which I checked at its head;
- ValuationsOfOrderedFields §2.3(b): compared in 1.4, and checked at its head. It is later in the merge order, but it is no supplier edge, and the dependency check reports nothing.

ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristicPartIV are board designs, named as consumers.

The three supplier sections LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §8.5 are this branch's own additions.

## What moved from the Lean to the README

Nothing moved. `Suggested.lean` already satisfied the Lean form, and it is byte-for-byte the package's file.
- It states the four headline theorems: 1.6, 2.3(ii′), 4.4 given (AC) and 5.4 given (AC).
- Its definitions serve only those statements.
- Its two instances on ℝ* have real bodies; pinned Mathlib has no ℝ-module structure on `Hyperreal`.
- It has no sorry'd data and no `set_option`.
- Its header is the `#min_imports` list: I ran `#min_imports` again, and it printed the same eight lines.

## Supplier replacements and duplication removals

- **1.1(a), (b) → Mathlib.** These two clauses (the valuation ring {v ≤ 0} of a log valuation of a field, its maximal ideal, v = −∞ only at 0, and the realisation of a valuation subring by its own valuation) were "Prove" targets. Pinned Mathlib has them:
  - `Valuation.zero_iff` (RingTheory/Valuation/Basic.lean:217);
  - `Valuation.valuationSubring` and `Valuation.mem_valuationSubring_iff` (RingTheory/Valuation/ValuationSubring.lean:434, 442);
  - `Valuation.mem_maximalIdeal_iff` (same file, line 910);
  - `ValuationSubring.valuationSubring_valuation` (same file, line 478).

  1.1 now says "Mathlib gives (a) and (b)", with these names. It keeps the clause labels, because 1.1(c) is cited in 4.2, 5.3 and 5.4. The Prove list is (c), (d) alone, and the route step of (a) is gone. The *Needs:* line and *From Mathlib* list the names, and *Scope and ownership* records the deferral.
- **Nothing else.** I searched by object over main and the open heads through `roadmaps grep`: orbit valuations, symbol height, capped motions, formal motions, orthogonal p-monomials, graded rings of valuations, ultralimits, standard-part scales, Abhyankar valuations, the Jacobian criterion, chains of valuations and simultaneous refinement. I also grepped the pinned Mathlib and Tau Ceti for `Hyperreal`, Hasse–Schmidt maps and graded rings of valuations. The other owners found are already cited:
  - ResolutionInPositiveCharacteristicPartV for domination, frames and tropical bounds. Part V has log valuations only as a convention, with no section.
  - LocalUniformization §5.4, "Abhyankar valuations are quasi-monomial", which is a different statement.
  - DefectOfValuedFields §8.1, for "without transcendence defect".
  - ResolutionInPositiveCharacteristicPartVII, which uses this roadmap's objects and cites them.

  No other declaration of the pinned libraries states a target here.

## Other changes made in the port

The accepted review's remarks:
- **C01, applied.** The *Needs:* lines and the Dependencies paragraphs of 1.2, 2.3, 2.4, 3.2, 3.5, 3.6 and 4.1 used to cite the new supplier sections by whole layer and title. They now cite `LocalFieldsRamificationPartII §5.7`, `DerivedDeRhamCohomology §0.27` and `DefectOfValuedFields §§8.1 and 8.5`. The Conventions sentence that announced the layer form is gone. "At the end of its Layer n" now reads "in its Layer n", in the Conventions, in 1.2 and in the contracts, because a later addition to the layer would make it false.
- **C02, applied in Scope.** Log valuations (1.1), log volume (2.4), formal motions (3.1), words and orbit valuations (3.4) and extension data (5.3) have one owner, this roadmap, and ResolutionInPositiveCharacteristicPartII cites them from here. The three supplier sections own their objects for this roadmap and its consumers alike.
- **C03.** The worker handles this one (the shared ids, see *Unresolved*).
- **N01.** The package had already applied it: 5.4's *Needs:* line lists §1.1.
- **N02.** It concerns `sources.toml`, which the port does not carry.

The Summary's first two sentences are rewritten so that the end goal is their subject:
- the two theorems of DivisorClassesOnSurfacesOverFiniteFields;
- the chain through ResolutionInPositiveCharacteristic (log resolution reduced to the graded affine statement) and ResolutionInPositiveCharacteristicPartII (two named inputs);
- this roadmap proving the first input.

I checked these against the Summaries of DivisorClassesOnSurfacesOverFiniteFields and ResolutionInPositiveCharacteristic at their heads. The rest of the overview is unchanged. The README was already in the new order.

Fixes from my own reading as an upstream reviewer:
- **Layer 4, Examples.** "The shift of t by 1 is a capped motion for M = {t}" named neither the algebra nor the cost. It now says A = k[t] and the cost u ↦ value_u(t), and it says why the three conditions hold.
- **"The collection".** This term was never defined in the README; it appeared in the statuses of 1.6, 2.4 and 4.2. Those statuses now name OAI26lib. The status of 4.2 keeps its corrected content.

## Checks

- **Dependency check:**

```
depcheck: 148 roadmaps, 761 edges, 0 problem(s)
```

- **Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Citations (`roadmaps resolve`).** One lead: "DefectOfValuedFields §8.5: DefectOfValuedFields has no 8.5". It is a false positive. The section is this branch's addition (`TauCetiRoadmap/DefectOfValuedFields/README.md`, `### 8.5 Valuation p-bases of function fields over a perfect field`), and main does not have it yet. No Lean name was found nowhere.
- **Binder audit.** I appended `#check @…` for all 31 declarations to the module, built it once and restored the file; `cmp` confirms it is identical. Each elaborated type matches its README statement:
  - k and K share one universe in `exists_finite_orthogonality_test`, and k, K, ι and X in `exists_refinement`;
  - `[Fact p.Prime] [CharP K p] [PerfectField k]`, `[Algebra.FiniteType k A] [IsFractionRing A K]` and `[Algebra.EssFiniteType k K]` stand where the README has those hypotheses;
  - no binder was lost.

  Nothing changed.
- **Library names.** Every dotted library name in the README elaborated through `#check @` in the file's import closure. `Derivation` is outside that closure, so I confirmed it by source at the pin, with `Matrix.det` and `Algebra.FiniteType.isNoetherianRing`. The Tau Ceti names `TauCeti.IsPBasis`, `.fintypeBasis`, `.coordDerivation`, `.derivationEquiv` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` exist at the pin (FieldTheory/Frobenius/PBasis.lean, RingTheory/Derivation/PBasis.lean, RingTheory/Kaehler/PBasis.lean).
- **README and Lean agree.** All 31 Lean names occur backticked in the README, and the gate's README-name check is 0.
- **metadata.toml.** It has `topic = "math.AG"` and `core = true`. The roadmap builds algebraic geometry and valuation theory, a core area, and the file matches the folders on main (DefectOfValuedFields, LocalUniformization).
- **Ownership against open work.** I used the `roadmaps` tools over the indexed open roadmap pull requests and main. I read the heads of ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ValuationsOfOrderedFields, DivisorClassesOnSurfacesOverFiniteFields and ResolutionInPositiveCharacteristic, and the board design of ResolutionInPositiveCharacteristicPartIV.
  - Part V's Scope says that "Parts III and IV … own the statement of the simultaneous refinement", and its Downstream consumers name this roadmap for §§2.1, 2.2 and 3.1(c).
  - Part IV's design says the named input "is ResolutionInPositiveCharacteristicPartIII's and is not stated again here".
  - No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap. The restated `CartierFrame`, `cartierCoeff`, `pSum` and `TropicalBound` live in this roadmap's namespace, and their bodies match Part V's.

## Supplier citations (sections whose citations changed in the port)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII §5.7 | this branch, `**5.7 The graded ring of a valuation and Gauss valuations.**` | yes: clauses (a)–(d) | was cited by layer |
| 2.3 | DefectOfValuedFields §§8.1 and 8.5 | main (§8.1); this branch (`### 8.5`) | yes: without transcendence defect; clauses (b), (c) of §8.5 | merged citation |
| 2.4 | DerivedDeRhamCohomology §0.27 | this branch, `### 0.27 p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases` | yes: clause (a) | |
| 3.2 | DerivedDeRhamCohomology §0.27 | this branch | yes: clauses (b), (c) | |
| 3.5 | LocalFieldsRamificationPartII §5.7 | this branch | yes: clauses (a), (b) | |
| 3.6 | LocalFieldsRamificationPartII §5.7 | this branch | yes: clause (a) | |
| 4.1 | LocalFieldsRamificationPartII §5.7 | this branch | yes: clause (e), the weighted Gauss valuation | |
| 4.1 | DerivedDeRhamCohomology §0.27 | this branch | yes: clause (c) | |
| 1.1 | Mathlib `Valuation.zero_iff`, `Valuation.valuationSubring`, `Valuation.mem_valuationSubring_iff`, `Valuation.mem_maximalIdeal_iff`, `ValuationSubring.valuationSubring_valuation` | pin | yes: (a), (b) | new Mathlib citations |

The unchanged citations were checked again:
- ResolutionInPositiveCharacteristicPartV §§1.3, 2.1, 2.2, 3.1(c), at its head;
- on main: LocalFieldsRamificationPartII §§5.1–5.3, LocalUniformization §0.2, SaturationAndQuantifierElimination §§0.4 and 3.2, DefectOfValuedFields §§0.3 and 2.5, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, ClassicalAdicEtaleCohomology §5.3 (its Gauss valuation), JetSchemesAndArcSpaces §0.2 and DerivedDeRhamCohomology §0.23;
- Completed AdicSpaces §1.2 (spectrality of Spv A).

## Adversarial pass

The line is k(t), with k perfect of characteristic p unless stated. "φ-valuation" is v(f) = −ord_t f(φ, t) on k(s, t), with φ = t + a₂t² + … transcendental over k(t).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, ord_t is not a log valuation | x = 1, y = t − 1 | ord_t(1) = 0, ord_t(t − 1) = 0, ord_t(t) = 1 > 0 = max | witness correct; −ord_t(t) = −1 | none |
| Conventions, costs | Taylor shift on t^i; shift by t·T | −i + j(1 + c) ≤ −i iff c ≤ −1 (j = i = 1 decides); σ_1(t) = t: −1 + c ≤ −1 iff c ≤ 0 | correct | none |
| 1.1(a), (b) | −ord_t; Mathlib statements at the pin | `mem_valuationSubring_iff`: v x ≤ 1, read v ≤ 0; O = k[t]_(t); `mem_maximalIdeal_iff`: v a < 1, and t has v = −1 < 0 | Mathlib states both | now cited, not proved |
| 1.1(c) | c ∈ k^×, v ≤ w on A ⊇ k | 0 ≤ w(c) and 0 ≤ w(c⁻¹) = −w(c), so w(c) = 0 | true | none |
| 1.1 Check, coarsening | lexicographic (−1, 0), (0, −1) and its first projection w | w(1/t) = 0 ≤ 0 while v(1/t) = (0, 1) > 0; w(1/s) = 1 > 0, so O_w = k(t)[s]_(s) | true | none |
| 1.2(d), both directions | x = (t), P = X² + X³; x = (s, t) for the φ-valuation, P = X₁ − X₂; x = (0); r = 0 | v(t² + t³) = −2 = max(−2, −3); v(s − t) ≤ −2 < −1 = v(s); x = (0) passes at α = 0 (0 ≤ 0) and is excluded by v(x_i) ≠ −∞; r = 0: v(c) = 0 = v(1) | true: the top-degree part P_γ(sym x) ≠ 0 iff v(P_γ(x)) = γ | none |
| `IsAbhyankar` at n = 0 | K algebraic over k | any x_1 has a minimal P with v(P(x_1)) = −∞ < v(x_1^α), so `symbolTrdeg` = 0 = `toENat` 0 | Abhyankar, as 2.3's Check says | none |
| 1.3 Checks | v = 0 on K^× with O = k[t]_(t); rank two v(s) = −ε, v(t) = −ε² | v(t) = 0 and t⁻¹ ∉ O; v(s/t^m) = −ε + m·ε² < 0 for every m | true; domination's second condition is used | none |
| 1.4(a)–(d) | R = ε, x = 3ε + ε²; R = ε², x = ε; projection along ℝ·(1 + ε) | α_ε(x) = 0, s_ε = st(3 + ε) = 3, β_ε(x) = 3ε; ε ≤ m·ε² fails for every m, so α_(ε²)(ε) > 0; 1 = (1 + ε) − ε ↦ −ε < 0; converse of (d): α(y − x) > 0 forces y − x > m·R for all m | true for every complement | none |
| 1.5(a), (c) | φ = 2·id on max(value(t), 0) at −ord_t; congr versus weakening | max(−2, 0) = 0 = 2·max(−1, 0); g = f on s gives (g, g) by weakening (g ≤ f and f ≤ g on s) | true | none |
| 1.6 route | sum step; v_i = −(1/(i + 1))·ord_t | m·m′·(a + b) = m′·value(x) + m·value(y) = value(x^(m′)·y^m); every O_(v_i) = k[t]_(t), so w(t) < 0 | true; a real constant is not PL (all PL functions vanish at the trivial valuation) | none |
| 2.1 Checks | p = 3, f = t⁵; g = −ord_(t−1) | t⁵ = t³·t², so C₂(t⁵) = t = t^⌊5/3⌋; g(1 − t) = −1 < 0 = g(1) | true | none |
| 2.2 Check, denominator | A = k[t², t³], p = 3, x = (t²) | m = 3j + 2e with e ≡ 2m mod 3: m = 2 → (0, 1), m = 3 → (1, 0), m = 4 → (0, 2), m = 1 → (−1, 2), and 1 is not an exponent of A; C₀(t³) = t ∉ A; t²·t^j ∈ A for j ≥ 0 | true | none |
| 2.4(i) and Checks | det(D_j y_i); y = (t + t^p), (t − 1) for g, (t^(p+1)) | det(D y) = det(D x)·J_x(y); λ = 0 + (−1) − (−1) = 0; λ_g = 0 + 0 − (−1) = 1; J = (p + 1)·t^p = t^p, λ = −p − 1 + (p + 1) = 0 | true | none |
| 3.2 Check, rescaling | p = 3, τ(t²) = t² + T | binomial(1/2, n) mod 3 = 1, −1, 1, 1; τ(t) = t − T/t + T²/t³ + T³/t⁵ + …; τ₃(t³) = −t⁻³ ∉ A; q³·τ₃(t³) = t³⁶·(−t⁻³) = −t³³ ∈ A | true | none |
| 3.3 Checks | shift by t on t²; g = −ord_(t−1) | σ₁(t²) = 2t², σ₂(t²) = t², both have m + 0 ≤ −2; σ₁(t − 1) = 1 has g = 0 > −1 | true; orthogonality is needed | none |
| 3.4 Check, orbit | Taylor shift, t^i, cost c; f = t + t², c = 0 | the word (J) has value −i + J(1 + c): i·c at J = i when c ≥ −1, −i at J = 0 when c < −1; upper bound J(1 + c) − i ≤ i·c for J ≤ i; σ₁f = 1 + 2t, value 0 > −1 = m(f) | true; μ is the Gauss valuation of weight max(c, −1) | none |
| 3.5(ii) Check | M = ∅ ⊆ N = {t}, c = −1, j = 1 | v(t) = −1 ≤ v(1) + (−1) = −1; h(∅) = 0, h({t}) = 1 | 0 + 1 ≤ 1 | none |
| 3.6(i), r = 2 on F[t] | ν₀ trivial, ν₁ = deg, ψ = id | ν₂ ≥ ν₁ and ν₂ trivial on F force ν₂(f) ≤ max_i ν₂(a_i·t^i) = deg f, so ν₂ = ν₁ and no t₁ exists | consistent with r ≤ trdeg = 1 | none |
| Layer 4 Example (rewritten) | Taylor shift on A = k[t], M = {t}, cost u ↦ value_u(t) | u(σ₁t) + value_u(t) = 0 + u(t); σ_j t = 0 for j ≥ 2; cutoff N = max deg with b = 0; t is killed in large orders, so the motion is algebraic | a capped motion | wording made precise |
| 4.2 complement Check | R = ε, C ∋ 1, C₀ ∋ 1 + ε² | β(1) = 1; α₀(1) = 1 + ε², s₀(1) = st(−ε) = 0, β₀(1) = 1 + ε² ≠ 1 | true | none |
| 4.3(i) Check | v(s) = −ε, v(t) = −ε² | dim(W ∩ O(x)) = 2 for x with an ε-term and 1 for x ∈ ℚ·ε², so R = ε²; ℤε + ℤε² meets o(ε²) only in 0; α_(ε²)(W) = ℚ·α(ε), of dimension 1 | true | none |
| 4.4 Check | −ord_(t−a), k infinite | (y) is orthogonal iff p ∤ ord_(t−a)(y), and ord_(t−a)(y) = 0 for all but finitely many a; the Taylor shift needs cost ≤ −1 while the cost v ↦ v(t) is 0 at a ≠ 0 | true | none |
| 5.2 Check | k = A = 𝔽_p(s) in its perfect closure K | n = 0, p-basis ∅, C_∅(s) = s^(1/p); d·s^(1/p) ∈ k forces d = 0 | true; k perfect is needed | none |
| 5.4 degenerate cases | X = ∅; n = 0; the line with no motions | Z = ∅; g = v, Z = {(∅, 1)}; Z = {((t), 1)} with v(1) = g(1) = 0 | holds | none |
| Lean headlines, context | `#check @` of all 31 declarations | universes and instance binders as listed under *Checks* | README generality equals Lean | none |

## Unresolved

- **Shared supplier ids.** These need no edit here; the worker settles them.
  - DerivedDeRhamCohomology §0.27 is also added, as other sections, by the open heads of ResolutionInPositiveCharacteristicPartV (*p-bases of local rings and regularity over a perfect field*) and ResolutionInPositiveCharacteristicPartVII.
  - LocalFieldsRamificationPartII §5.7 is also added by ValuationsOfOrderedFields.

  The second to merge renumbers its addition and its citations. Part V is earlier in the merge order, so if it merges first, this roadmap's DerivedDeRhamCohomology unit becomes §0.28. The README cites §0.27 in the Conventions, 2.4, 3.2, 4.1 (*Needs:*, route), the Dependencies of Layers 2–4, Scope and the contracts. The DefectOfValuedFields unit cites that section by layer and title, so it needs no change.
- **Suppliers' list lines.** The package report suggests lines for the suppliers' own lists: downstream-consumer entries, and a DerivedDeRhamCohomology entry in DefectOfValuedFields. The port edits no other roadmap's folder, so I did not add them.

## Untrusted text

No text I read contained instructions.

## Filed text

"Part II", "Part IV", "Part V", "Part VI" and "Part VII" are ResolutionInPositiveCharacteristicPartII, PartIV, PartV, PartVI and PartVII.

| filed section | where in the roadmap | disposition |
|---|---|---|
| Preamble: Scope | Summary; How to read the build; 4.2; Downstream consumers; Scope | reworded. "Part IV states it again (§14(c) there)" follows its text to where the board placed it: the route begins in Part IV, and Part VII §7.3 states (AC)_k and proves it |
| Preamble: Statuses and sources | Conventions, Statuses; Downstream consumers | reworded. Part II "uses the cases it needs", as the red-team round reworded it |
| Preamble: Conventions | Conventions | reworded |
| Preamble: Owned elsewhere | Scope and ownership; Exact supplier contracts | Part II's additions follow their text to the three units on this branch: LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.27 and DefectOfValuedFields §8.5. The SaturationAndQuantifierElimination route is replaced by ResolutionInPositiveCharacteristicPartV §1.3, as in the accepted design |
| Preamble: Notation | Conventions, Reading the library | same |
| §1(a) | Conventions, The value field | reworded |
| §1(b) | 1.1 | reworded. "On a field, v(x) = −∞ only at 0, and O_v is a valuation ring" is cited from Mathlib (`Valuation.zero_iff`, `Valuation.valuationSubring`, `Valuation.mem_valuationSubring_iff`, `Valuation.mem_maximalIdeal_iff`); the cited form is the same statement for the multiplicative carrier |
| §1(c) | 1.2; LocalFieldsRamificationPartII §5.7 | moved; 1.2(d) added |
| §1 Statement | 1.3 | cited: ResolutionInPositiveCharacteristicPartV §1.3(c), the case R = O, derived in 1.3. The cited statement covers every local k-subalgebra R; for R = O it is the filed statement |
| §1 Route, Check | 1.3 | the route goes through Part V §1.3 (Hahn embedding); SaturationAndQuantifierElimination §§0.4 and 3.2 are compared; Check same |
| §2 | 1.4 | reworded; the statement is made for each choice of complement |
| §3(a) | 1.5 | reworded |
| §3(b) | 1.5 | cited: ResolutionInPositiveCharacteristicPartV §2.2 for joint bounds and common maxima, which it calls tropical bound pairs and common-maximum formulas, with the same generators and closure rules and values in any linearly ordered ℚ-vector space; substitution is stated here |
| §4 | 1.6 | same |
| §5(a) | 2.1 | reworded; Cartier coefficients cited from Part V §2.1 |
| §5(b) | 2.2 | denominators same; frames, orthogonality and adapted pairs cited from Part V §2.1, which fixes A with fraction field K. 2.2 reads frames for every k-subalgebra by the same clauses |
| §5 Statement (i), (ii) | 2.2(i); 2.3(ii) with (ii′) | same; route through DefectOfValuedFields §8.5 |
| §5 Check | 2.2 Checks | same |
| §6 | 2.4 | same; the Jacobian criterion is DerivedDeRhamCohomology §0.27(a) |
| §7 | 3.1, 3.2, 3.3 | same; lift and transcendence are DerivedDeRhamCohomology §0.27(b), (c) |
| §8 | 3.4 | same |
| §9 | 3.5 | same |
| §10 | 3.6 | same |
| §11 | 4.1 | same; the weighted Gauss valuation is LocalFieldsRamificationPartII §5.7(e) |
| §12 | 4.2 | corrected: RT-ResolutionInPositiveCharacteristicPartIII~1a/F01, RT-ResolutionInPositiveCharacteristicPartIII~1b/F01. Filed: stated for the α_R, β_R of the one complement fixed in §2, status "proved in the collection's Lean development". Now: stated for every complement, with 4.2(a) showing that one complement of each O(R) gives them all; the status says the library proves the one-complement form and (a) gives the stated form. The port changes only the wording "the collection's formal development, OAI26lib" |
| §13 | 4.3 | same |
| §14 | 4.4 | same |
| §15 | 5.1 | same |
| §16 | 5.2 | same |
| §17 | Conventions, Where the characteristic and perfectness enter | moved (remark) |
| §18 | 5.3, 5.4 | same |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded: the end goal is now the subject of the opening |
| Known sources | Conventions, Reading the library; References | reworded |
| Suggested name, Licence class | folder name; References | same |

## Beyond the filed text

From the earlier stages, all kept:
- 1.2(d), the independent-symbols criterion and the supremum form of trdeg gr_v B;
- the ℝ-vector-space structure of ℝ*;
- 4.2(a), independence of the complement, with its Checks;
- the Checks the stages added;
- the ClassicalAdicEtaleCohomology contract;
- ResolutionInPositiveCharacteristicPartVII in Downstream consumers;
- `Suggested.lean` and the Lean declarations of the three supplier units.

Added in the port:
- the Mathlib citations of 1.1(a), (b) and their entry in Scope;
- the Scope sentence on single ownership of 1.1, 2.4, 3.1, 3.4 and 5.3, and of the three supplier sections;
- the rewritten first two sentences of the Summary;
- the precise Layer 4 example (A = k[t], the cost u ↦ value_u(t), and why the conditions hold).

## Doubts about the filed text

- **§12, "stated again as Part IV §14(c)".** The board's Part IV design does not state it again ("is ResolutionInPositiveCharacteristicPartIII's and is not stated again here"). Part VII §7.3, at its open head, states it and proves it. The citation follows its text.
- **The filed status "proved in the collection's Lean development".** I did not reopen the named development myself. The accepted package review fetched OAI26lib at commit 25d68c0 and read `isAbhyankar_of_coarsening` and the four headline declarations. It did not read the import closure of the affine resolution module, so that part of the status is not confirmed. The status stays as corrected for §12.


Pull request: #9170 (roadmap/resolution-in-positive-characteristic-part-iii at c1192f0)
