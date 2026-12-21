# PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII: package report

The accepted design (Layers 14–18) is written out in `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/`:

- `README.md` (633 lines);
- `Suggested.lean` (376 lines, seven headline theorems, 32 declarations);
- `metadata.toml` (`topic = "math.NT"`, `core = true`), unchanged;
- `sources.toml` (serre1981, kluners2005, LSABC26);
- `additions.json`, with three records, all of them sections of this roadmap. There is no unit under `additions/`, and this package changes no other roadmap's folder.

## What this run repaired

The earlier attempt failed the worker's checks with `section-needs=2`. Both lines were `UNRESOLVED`, at README lines 227 and 258: they cited `EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.3`. That was a unit the earlier run had added to the base's Layer 1, as `additions/galois-group-on-embeddings.md`. The package-stage section check reads this README against content main without the package's supplier units, so it could not find that id.

The repair follows the accepted plan. Its `gaps` entry `galois-group-on-embeddings` names this roadmap as supplier, at "16.1 (a section of its own; belongs with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1)". So:

- **16.1 is restored as the full section "The Galois group on the embeddings".** It has the design's six parts:
  - (i) transitivity;
  - (ii) the isomorphism with Gal(N/ℚ), with #G_K = [N:ℚ], and invariance under A ↦ A₀;
  - (iii) the polynomial Galois group;
  - (iv) the numbering, the conjugacy class, the restriction of ArithmeticStatisticsPartIV §3.1, and Z(ℚ, G; x);
  - (v) Galois ⟺ #G_K = n ⟺ simply transitive;
  - (vi) the index read on G_K.

  It keeps the improvements of the earlier run's unit: the route of (v) via K ⊆ N, (vi) with "every element of G_K is induced by some γ", and the Tau Ceti faithfulness lemma in (ii). A sentence says that (i), (ii), (v) and (vi) belong with the base's Layer 1 (its §1.1).
- **The base unit is deleted.** `additions/galois-group-on-embeddings.md` is gone, and the `additions.json` record now reads: supplier this roadmap, layer "Layer 16: …", id 16.1.
- **16.2** cites 16.1(vi), 16.1(i) and 16.1(v) again in its route. Its *Needs:* line is "§16.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1; ArithmeticStatisticsPartV §3.9" with Mathlib, and the Dependencies paragraph says the same.
- **17.2 and 17.3** cite 16.1(iv), the conjugacy condition, in three places. These were 16.1(ii) in the shortened section.
- **The text that described G_K as the base's** now says it is this roadmap's: the Summary's sentence on the base, the Layer 16 line of "How to read the build", the Malle-invariants convention, the "Formal statements" convention, Scope and ownership, and the supplier contracts.
  - Scope's paragraph on sections that belong with another roadmap now names three: 14.1, 15.1 and the parts (i), (ii), (v) and (vi) of 16.1.
  - The base §1.3 contract line is gone.
- **Library names that 16.1 uses are back in the contracts.**
  - Mathlib: `IsAlgClosure.normal`, `AlgHom.liftNormal`, `IntermediateField.normalClosure`, `IsGalois.normalClosure`.
  - Tau Ceti: `AlgEquiv.isPretransitiveAlgHom`, `TauCeti.FieldTheory.faithfulSMul_of_normalClosure_eq_top`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`.
- **New in this run.** The route of 16.1(iv) now cites Tau Ceti's permutation-representation lemmas `Equiv.permutationRepresentation`, `Equiv.isPretransitive_range_permutationRepresentation_iff` and `Equiv.map_permutationRepresentation_range_conj`:
  - the image of G_K under a numbering is transitive because G_K is;
  - two numberings give conjugate images.

  The three names are on 16.1's *Needs:* line, in the Tau Ceti contract and in Scope's list of what Tau Ceti has.
- **Worked example.** In the worked example "Generators", two bare section signs (§9.1) now read "the second part's §9.1" and "that section's", so no tool reads them as this roadmap's own.
- **`Suggested.lean`.**
  - `galoisGroupOnEmbeddings` moved to the Layer 16 block with the docstring "README 16.1", and `HasGaloisGroup`'s docstring cites 16.1(iv).
  - The module docstring now lists the base objects as those of its §§1.1 and 1.2, and the Galois group among this roadmap's definitions.
  - Two double blank lines were collapsed.
  - No statement or body changed.

Every target, headline, Check and worked example of the design is stated in this README. The Checks of the deleted unit are merged into 16.1's four Checks, and nothing was dropped.

## Headline theorems

| headline | README | status | Lean name |
|---|---|---|---|
| The sharp root-discriminant bound under restricted ramification: log rd(L) ≤ log rd(K) + ((n − 1)/(n·[K:ℚ]))·Σ_(v∈S) log N(v) + Σ_(p∈P(S)) ⌊log_p n⌋·log p | 14.1 | stated | `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log` |
| The size of the explicit Hermite count: 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³ for N ≥ 1 | 15.1(iii) | stated | `mul_logb_pow_three_le_logb_hermiteCountBound_and_le` |
| Without 𝒮, U(d, m) is finite, with at most H(N_d(m)) and at most 2^(2·(d·log₂(rad(m)·lcm(1, …, d)) + 3)³) elements | 15.2 | stated | `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound` |
| Ind(a) holds exactly when every element of G_K other than the identity has index at least a | 16.2 | stated | `satisfiesIndexCondition_iff_forall_le_permIndex` |
| Given 𝒮, Malle's upper bound Z(ℚ, G; x) ≤ A(n, n′)·x^(a(G) + 1/n′) for transitive G ≠ 1, n′ ≥ 1 and x ≥ 1 | 17.2 | stated | `malleCount_le_fieldCountConstant_mul_rpow` |
| Malle(d, ε) for every ε > 0 ⟺ the upper clause of MalleWeak(ℚ, G) for every transitive G ≠ 1 in degrees 2, …, d | 17.3 | stated | `forall_malleCountBound_iff_forall_malleWeakUpper` |
| Exactly 3·(h₃ − 1)/2 embedded cubic fields have disc K = disc F for a quadratic field F, fewer than 3·abs(D′)^(1/2)·log abs(D′) | 18.3 | stated | `ncard_cubic_embeddedDiscr_eq_discr` |

Every headline can be stated at the pins, so none is listed as not statable. The identifications of 16.1 are structural facts about G_K, not headlines; they stay in the README.

What else `Suggested.lean` declares:

- **Its own definitions**, which the statements need:
  - `discrBoundUnramifiedOutside` (15.2);
  - `galoisGroupOnEmbeddings` and `HasGaloisGroup` (16.1);
  - `MalleCountBound` (17.1);
  - `malleCount` and `MalleWeakUpper` (17.2).
- **The base's short-tangent statement.** `ShortTangentStatement` and its ten vocabulary definitions are repeated with the base file's bodies. 17.2 assumes 𝒮, and a roadmap's file imports no other roadmap's.
- **The base's counted objects**, defined here as the base's README defines them, because the base's file has no Layer 1 declarations: `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition` and `fieldCountConstant`.
- **ArithmeticStatisticsPartV §3.9's ind(g) and ind(G)**, as `permIndex` and `malleIndex`.

Every declaration is in the namespace `TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII`. So no declaration has the fully qualified name of a declaration in another roadmap.

## What the README could not support, and notions moved down

- Nothing the design plans was left unsupported: every target, Check and worked example is stated.
- No notion moved down from a later roadmap. Every supplier is earlier in the merge order or on main: the base, ArithmeticStatisticsPartI/IV/V, AnalyticNumberTheoryPartII, ExplicitNumberFields, ImaginaryQuadraticClassNumber and the completed EffectiveBounds. The second part is earlier in the merge order.
- **The second part on *Needs:* lines.** EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is an accepted design on the board only: it is not on main and in no open pull request, so the section check cannot resolve its ids. As in the earlier run, its sections are cited in the text, not on *Needs:* lines:
  - 14.2, 15.3, 18.1 and 18.6 compare with or quote its bounds, and write them out as explicit inequalities;
  - 17.1 quotes its relations between the forms in a remark;
  - 17.2's route applies its §13.4 by name, and the layer's Dependencies paragraph names it.

  When the second part reaches main, a revision can put §13.4 on 17.2's *Needs:* line, and §10.1 on 14.2's.
- Not moved down: the second part's §13.4 (Malle's bound given 𝒮). Moving it here would plan that roadmap's Layers 7–13 again.

## The plan's gaps

| gap | realised as | supplier | why |
|---|---|---|---|
| `sharp-root-discriminant-bound` | own section 14.1 | this roadmap; belongs with EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 | the second part is not on main (accepted design only) |
| `hermite-count-size` | own section 15.1 | this roadmap; belongs with the completed EffectiveBounds | EffectiveBounds is completed |
| `galois-group-on-embeddings` | own section 16.1 | this roadmap; (i), (ii), (v), (vi) belong with EffectiveCountsOfNumberFieldsAndClassGroupTorsion Layer 1 (§1.1) | see below |

**Why 16.1 is stated here, although the base is on main.**

- **The accepted plan places it here.** Its `gaps` entry names this roadmap as supplier, at 16.1, as a section of its own.
- **The base unit failed the worker's check.** The earlier run moved it into the base as a unit, §1.3. The worker's section check then refused the package, because a *Needs:* line citing a unit the package adds cannot be resolved against main.
- **Half of the section is special to this roadmap.**
  - Parts (iii) and (iv) relate G_K to the polynomial Galois group, to the restriction of ArithmeticStatisticsPartIV §3.1 and to Z(ℚ, G; x). These are the identifications this roadmap needs for Layer 17, and a text on the base's subject would not state them.
  - Only (i), (ii), (v) and (vi) are general facts about the base's objects. Scope and ownership says, in one sentence, that they belong with the base's Layer 1.
- **Nothing is left open.** No gap and no "must provide" line remains anywhere: `gaps=0` in the full gate.

## Duplication sweep

Every definition and theorem was searched by object in four places: Mathlib and Tau Ceti at the pins, the roadmaps on main, and the open roadmap pull requests (`roadmaps grep`). This run added one search, for 16.1's group, in Tau Ceti.

- **The Galois group on the embeddings (16.1).** Tau Ceti at the pin has the following:
  - the action by composition (`AlgEquiv.mulActionAlgHom`) and its transitivity over a normal extension (`AlgEquiv.isPretransitiveAlgHom`);
  - faithfulness when the images generate (`TauCeti.FieldTheory.faithfulSMul_of_normalClosure_eq_top`);
  - the action of the absolute Galois group of k on the embeddings into `AlgebraicClosure k`, with its transitivity (TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Embeddings.lean);
  - the permutation representation through a numbering, with transitivity and conjugacy (`Equiv.permutationRepresentation` and its lemmas);
  - the comparison of the Galois group of a minimal polynomial with that of the normal closure (`TauCeti.galEquivNormalClosure`).

  None of these defines the image of Aut(A/ℚ) for an arbitrary algebraically closed A, or proves its isomorphism with Gal(N/ℚ) or the index reading. 16.1's route cites each of them, and 16.1 is not deleted.

  On the roadmap side, ArithmeticStatisticsPartIV §3.1 states the group at an algebraic closure of ℚ, and 16.1 cites it. ArithmeticStatisticsPartV's `Suggested.lean` declares `HasGaloisType`, which is the condition at A = k̄. `HasGaloisGroup` here works over an arbitrary A, with a different name and namespace. 16.1(iv) states the comparison with ArithmeticStatisticsPartV §3.9's count.
- **The base on main has no §1.3**, and `roadmaps grep "EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.3"` finds no citation anywhere. Since this package no longer adds one, no other text is affected.
- **Searched and not found elsewhere** (unchanged from the earlier runs):
  - a root-discriminant bound with the floored wild term;
  - the size of `NumberField.hermiteCountBound` (Tau Ceti has only `_mono`, `_def`, `_zero_left` and `_zero_right`);
  - an unconditional count of U(d, m);
  - the equivalence 17.3;
  - the field-discriminant square in odd Galois degree (the pins have only polynomial discriminants).
- **Removals:** none in this run. The deletion of the base unit is a change of place: its statements now stand in 16.1.

**Ownership against open work.**

- None of the 57 open roadmap pull requests listed for this job changes this roadmap or the base's Layer 1, and `roadmaps overlaps` names none: no other open pull request, no dropped id, no id added twice.
- The closest open roadmap in vocabulary, PolynomialGaloisGroupsPartIII (score 0.09), plans polynomial Galois groups and does not plan the group on embeddings over an arbitrary A.
- The second part, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, has an accepted design on the board only.

## Supplier citations

Rows marked (text), (remark) or (route) are citations in the README's text, not on a *Needs:* line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (main) | yes | (i): unramified outside m ⟺ the primes dividing disc K divide m, for m ≥ 1 |
| 14.2 (text) | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 | accepted design only, not on main | yes | in the text only: the bound compared, written out in (a), and the corollary with 6n |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes (main) | yes | U(d, m); U(d, 1) = {ℚ} |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes (main) | yes | A(d, n), with A(d, 0) = 65536; 𝒮 |
| 15.3 (text) | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.4 | accepted design only | yes | in the text only: the four counts with A(d, n′), given 𝒮, compared |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (main) | yes | ind(K, γ) as the index of τ ↦ γ∘τ in the sense of ArithmeticStatisticsPartV §3.9, and its (i), index 0 exactly when γ fixes every embedding, both used in (vi); the route of 16.1(i) follows that of its (iii) |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes (main) | yes | embedded fields in A |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes (main) | yes | the Galois-group restriction: image of Gal(ℚ̄/ℚ) on the embeddings through `MulAction.toPermHom`, conjugate to Γ under a numbering, identified with the permutation Galois group of a defining polynomial |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes (main) | yes | ind(g) = #support − #cycles; Z(ℚ, G; x) over subfields of a fixed algebraic closure |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes (main) | yes | Ind(a); (i) index 0 exactly for the identity |
| 16.2 | ArithmeticStatisticsPartV §3.9 | yes (main) | yes | ind(G), a(G) = 1/ind(G) |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes (main) | yes | Ind(a) with Ind(1) for every field (Malle ⟹ Bdd); U(d, m) and §1.2(i); A(d, n); 𝒮 |
| 17.1 | ArithmeticStatisticsPartI §0.7; ArithmeticStatisticsPartIV §3.1 | yes (main) | yes | embedded fields; h_l(K) |
| 17.1 (remark) | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§12.2, 12.3 and 13.6 | accepted design only | yes | in the remark only |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes (main) | yes | ind(K, γ); A(n, n′); 𝒮 |
| 17.2 | ArithmeticStatisticsPartV §3.9 | yes (main) | yes | Z(ℚ, G; x); the upper clause of MalleWeak |
| 17.2 (route) | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | accepted design only | yes | applied in the route and named in the Dependencies paragraph: at most A(d, n)·X^(1/a + 1/n) fields satisfying Ind(a), given 𝒮 |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1; ArithmeticStatisticsPartI §0.7; ArithmeticStatisticsPartV §3.9 | yes (main) | yes | Ind(a); embedded fields; Z and MalleWeak |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes (main) | yes | Ind(a) in degree ≤ 2; U(2, m) |
| 18.1, 18.3 | ArithmeticStatisticsPartV §3.3 | yes (main) | yes | the count of quadratic fields; three-torsion of quadratic class groups counts cubic fields |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | yes (main) | yes | at F = ℚ: C(δ)·n^(1/2+δ) classes of degree ≤ 3 with abs(disc) = n |
| 18.3, 18.6 | ExplicitNumberFields §5.3 | yes (main) | yes | Bordellès' bound for every n ≥ 1 |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes (main) | yes | h(D) ≤ √abs(D)·(1 + log abs(D))/π for D ≠ −3, −4 |
| 18.4 | ArithmeticStatisticsPartV §§3.28 and 3.35 | yes (main) | yes | Schmidt's O(X^((n+2)/4)); c_n·X for n ≤ 5 |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1; ArithmeticStatisticsPartV §3.29 | yes (main) | yes | Ind(a), (iii); cyclic fields of prime degree, O(X^(1/(p−1))) |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2; ArithmeticStatisticsPartIV §3.1 | yes (main) | yes | U(d, m); h_l(K) |
| 18.6 (text) | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.5 | accepted design only | yes | in the text only: B(d, l, n)·abs(disc K)^(1/n), given 𝒮, compared |

## Adversarial pass

The rows marked "this run" cover the statements this run restored or changed, and their values were computed in this run with `scratch/work3/gk.py` and `scratch/tools/groups.py`. The other rows were computed in the earlier runs, and those statements are unchanged.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 16.1 definition of G_K, the wrong model (this run) | ℚ(∛2) | G_K from Gal(N/ℚ) on the three embeddings: 6 elements with indices [0, 1, 1, 1, 2, 2]; Aut(K) acting on the right: one element with index [0], which would give Ind(a) for every a, while base §1.1(iii) excludes Ind(3) in degree 3 | the definition is the image of Aut(A/ℚ), not Aut(K) | Check kept |
| 16.1(i) transitivity (this run) | ℚ(∛2), cyclic cubic, ℚ(√2, √3), ℚ; the intransitive Klein group | transitive: yes, yes, yes, yes (one point); {1, (12), (34), (12)(34)}: not transitive, indices [0, 1, 1, 2] | holds; the non-example is excluded by (i) | Check states it |
| 16.1(ii) #G_K = [N:ℚ] (this run) | ℚ(∛2), cyclic cubic, ℚ(√2, √3), ℚ | #G_K = 6, 3, 4, 1; [N:ℚ] = [ℚ(∛2, ζ₃):ℚ] = 6, 3, 4, 1 | holds | none |
| 16.1(iii) polynomial group (this run) | θ = √2 + √3, f = x⁴ − 10x² + 1 | f(±√2 ± √3) = 0 at all four roots; the group on the roots is {id, (01)(23), (02)(13), (03)(12)}, the regular Klein group, indices [0, 2, 2, 2] | as the Check states (1-based numbering there) | none |
| 16.1(iv) numbering, conjugacy and Z (this run) | ℚ(∛2) and its conjugates | disc(x³ − 2) = −4·0³ − 27·(−2)² = −108; the three conjugate fields share the group S₃, so Z(ℚ, S₃; x) counts 3 for x ≥ 108 and Z(ℚ, C₃; x) counts 0 of them | holds | route now cites Tau Ceti's permutation-representation lemmas |
| 16.1(v) Galois ⟺ #G_K = n ⟺ simply transitive (this run) | every 2-generated transitive subgroup of S₃, S₄, S₅; the four fields | 2, 9 and 20 groups, with 0 failures of "order n ⟺ trivial stabilisers"; the fields give (#G_K, n) = (6, 3), (3, 3), (4, 4), (1, 1) | holds both ways; ℚ(∛2) not Galois, the others Galois | none |
| 16.1(vi) index read on G_K, n = 1 and n ≥ 2 (this run) | the same fields | least nonzero index: S₃ 1, C₃ 2, V₄ 2; at n = 1 G_K = 1 and ind(G_K) would be sInf ∅ = 0, so (vi) says "for n ≥ 2" | holds; the degenerate case is excluded | none |
| 16.2 (headline) | the transitive 2-generated subgroups of S₃, S₄, S₅; K = ℚ | (order, least index) S₃: (3, 2), (6, 1); S₄: (4, 2), (8, 1), (12, 2), (24, 1); S₅: (5, 4), (10, 2), (20, 2), (60, 2), (120, 1); for K = ℚ the right side is vacuous and ind = 0 | holds both ways | route cites 16.1(vi), (i), (v) |
| 16.2(ii) | the regular C₆, C₂³, S₃ | least index 3, 4, 3 = n − n/p | holds | none |
| 16.2(iii) | A₄ on 4 points | identity 0, the eleven others 2 | ind = 2 | none |
| 14.1 over ℚ (headline) | ℚ(√2), ℚ(2^(1/4)), ℚ(∛3), ℚ(ζ₇), ℚ(√5), ℚ(√6), ℚ(√−2) | bound 8, 2048, 243, 16807, 5, 24, 8; abs(disc) 8, 2¹¹, 3⁵, 7⁵, 5, 24, 8 | equality in all seven | none |
| 14.1, relative | ℚ(ζ₈)/ℚ(i), S = {(1 + i)} | log rd(L) − log rd(K) = 1.386 − 0.693 = 0.693 ≤ (1/4)·log 2 + log 2 = 0.866 | holds | none |
| 14.2(a) written out | ℚ(ζ₈)/ℚ(i); ℚ(2^(1/4)) over ℚ; n = 1 | 1.3863 ≤ 1.5596 (14.1) ≤ 1.7329 ((a)); 1.9062 = 14.1's bound ≤ 3.1781 ((a)); at n = 1, 14.1 gives log rd(K) | holds term by term | none |
| 14.2(c) | n ≤ 2000 | log n! − 6n is −0.2065 at 1092 and 0.7902 at 1093 | the threshold stands | none |
| 15.1(iii) (headline) | N = 1, 2, 10, 24, 120, 10⁶, 2¹⁰⁰ | (D_N, log₂ H) = (1, 6.34), (1, 6.34), (3, 68.54), (4, 146.14), (6, 436.97), (17, 8535.86), (81, 876545); lower 0, 0.32, 11.73, 30.84, 105.44, 2533.81, 320000; upper 54, 128, 505.33, 872.75, 1944.65, 24117.44, 2185454 | holds | none |
| 15.3(b) | L = 3.2, 3.3 | 0.195·L³ − 2L = −0.010, 0.408 | strict for L ≥ 3.3 | none |
| 17.1, Ram ⟹ Eq and Malle ⟹ Bdd | d = 2, D = 8 and 24; X = 10 | Eq counts 2 ⊆ U(2, 8) of 4; 2 ⊆ U(2, 6) of 8; both count the 7 fields with abs(disc) ≤ 10 at a = 1 | one-way implications as stated | none |
| 17.2 (headline), edge cases | x = 1; G = ⊥; n′ = 0 | Z(ℚ, G; 1) = 0; G = ⊥ excluded (`malleIndex` would be 0); n′ = 0 excluded | holds under the hypotheses | 16.1(ii) → 16.1(iv) in the citation |
| 17.3 (headline) | d = 1; d = 3 | (b) empty at d = 1 and Malle(1, ε) holds for ε > 0; at d = 3 the groups S₂, C₃, S₃ | consistent with 17.1 and 18.5 | 16.1(ii) → 16.1(iv) in the citation |
| 18.1(i) | m = 1, 2, 3, 6, 30, 210, 2310 | #U(2, m) = 1, 4, 2, 8, 16, 32, 64, as predicted | holds | none |
| 18.3 (headline) | D′ = −23, −31, −3299, −4027, −3, −4, −20 | h = 3, 3, 27, 9, 1, 1, 2; #Cl[3] = 3, 3, 9, 9, 1, 1, 1; counts 3, 3, 12, 12, 0, 0, 0; bounds 45.11, 57.36, 1395.95, 1580.27, 5.71, 8.32, 40.19 | holds | none |
| 18.3, non-fundamental | −108 | h = 3 for the order, #Cl(ℚ(√−3))[3] = 1 | the Check stands | none |
| 18.6 example | ℚ(√−5) | h = 2; 4²·20 = 320; 2·√20·log 20 = 26.79 | holds | none |

## Elaboration

Running `lake env lean` on `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean` from the content checkout gives exactly 7 warnings, verbatim apart from the path:

```
Suggested.lean:238:8: warning: declaration uses `sorry`
Suggested.lean:255:8: warning: declaration uses `sorry`
Suggested.lean:272:8: warning: declaration uses `sorry`
Suggested.lean:303:8: warning: declaration uses `sorry`
Suggested.lean:340:8: warning: declaration uses `sorry`
Suggested.lean:352:8: warning: declaration uses `sorry`
Suggested.lean:366:8: warning: declaration uses `sorry`
```

There is no other message, and the exit code is 0.

- Every imported module's object file existed, so nothing was built.
- The file has no `set_option`, no sorry'd data, no `example` and no `lemma`, and no `variable` block.

**The `#check @name` comparison.** One scratch file holds the file and `#check @name` for all 32 declarations. It elaborates with the same 7 `sorry` warnings and no error.

- The elaborated types are unchanged from the earlier run: this run changed only docstrings and the position of `galoisGroupOnEmbeddings`.
- They match the README statements.
- Every hypothesis is in the declaration's own signature: `IsAlgClosed A`, `FiniteDimensional ℚ K`, `1 ≤ n'`, `1 ≤ x`, `MulAction.IsPretransitive G (Fin n)`, `G ≠ ⊥`, `1 ≤ d`, `1 ≤ m`, `Module.finrank ℚ F = 2`, `ShortTangentStatement`.

**Library names for 16.1.** The 21 Mathlib and Tau Ceti names that 16.1's *Needs:* line and route cite were elaborated with `#check` against their modules, with no error. They include the three permutation-representation lemmas added in this run. `TauCeti.galEquivNormalClosure`, `TauCeti.galEquivNormalClosure_apply` and `TauCeti.quotientStabilizerEquivAlgHomSimpleField_smul` live in modules with no object file at the pin. They were confirmed in the source, in TauCeti/FieldTheory/GaloisGroups/NormalClosure.lean and Embeddings.lean, namespace `TauCeti`. The other library names of the README were checked in the earlier runs and are unchanged.

## Mechanical checks

- **Dependency check** (`gate --depcheck … --movable`), verbatim: `depcheck: 54 roadmaps, 193 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- **Section check** (`gate --sections`) on this README, verbatim: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The two `UNRESOLVED` lines of the failed attempt are gone.
- **Full gate.** `gate <clone> EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII --base a47988c --supplier-gaps add` ran on a scratch clone of content main holding this folder's `README.md`, `Suggested.lean` and `metadata.toml`. The package applies no unit, and the apply step reported no problems. The output, verbatim:

```
gate EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

- **Citation signs**: `signs` gives `signs: 0 problem(s)`.
- **`roadmaps resolve`** gives one lead: line 53, the second part's §10.1 in 14.1's source note. That roadmap is an accepted design only, and the citation stands in the text, not on a *Needs:* line. The base §1.3 lead of the earlier attempt is gone.
- **`sources check`** on `sources.toml`: 0 problems.

## Sources

No source was fetched and no `needs-references.toml` was written. 16.1 uses the same two locators that the design and the accepted review verified:

- kluners2005, §1, its opening paragraph, p. 1;
- LSABC26, the docstring of Statements.malle_upper_bound.

`sources.toml` keeps 16.1 in the `cited_for` lists of both.

## Untrusted text

Nothing in the supplier READMEs, the second part's design, the library files or the cached sources gave an instruction.

## For the maintainer

- **The package changes no other roadmap.** `additions.json` records three sections of this roadmap and no unit. The base on main is untouched.
- **If the base takes 16.1's general parts later.** A revision of the base could take (i), (ii), (v) and (vi) into its Layer 1 as a new section, and this roadmap would then cite it. 16.1 would keep (iii) and (iv).
- **17.2 when the second part lands.** Once EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII reaches main, a revision can add its §13.4 to 17.2's *Needs:* line, and its §10.1 to 14.2's. If its numbering changes when it is packaged, the citations here of its §§9.1, 10.1, 12.2, 12.3 and 13.1–13.6 must follow.
