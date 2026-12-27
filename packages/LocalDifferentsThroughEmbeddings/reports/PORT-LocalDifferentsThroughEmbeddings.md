# PORT-LocalDifferentsThroughEmbeddings

- **Branch:** `roadmap/local-differents-through-embeddings`, head `233d19e` ("LocalDifferentsThroughEmbeddings: roadmap (README, Suggested.lean, metadata)"). Its parent is `8f3e2a9`, the worker's commit that applies the supplier unit GlobalFields §0.5.
- **Build:** `lake build TauCetiRoadmap.LocalDifferentsThroughEmbeddings.Suggested` printed `⚠ [7189/7190] Built TauCetiRoadmap.LocalDifferentsThroughEmbeddings.Suggested (6.1s)` and `Build completed successfully (7190 jobs).` There were **8 warnings**, all `declaration uses 'sorry'`, at lines 98, 106, 183, 189, 240, 244, 250 and 257. There was no other message.
- **Gate:** `gate LocalDifferentsThroughEmbeddings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  - Before the commit the same run had `dirty=1`, for the untracked folder only.

The folder `TauCetiRoadmap/LocalDifferentsThroughEmbeddings/` holds the package's `README.md`, `Suggested.lean` and `metadata.toml`. The package README was already in the upstream order, so nothing was reordered: Summary, How to read the build, Conventions, Layers 1–4, Relation to the manuscript, Downstream consumers, Scope and ownership, Exact supplier contracts, References. The edits are listed under "Fixes" below. `metadata.toml` is `topic = "math.NT"`, `core = true`, as for GlobalFields and ArithmeticTensorPrices on main. Algebraic number theory is a core area.

## Draft pull request body

This roadmap serves three results that the formal proofs of the OpenAI Math Release collection reach from named inputs:
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness);
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing).

Those proofs reach these results through several roadmaps. On the way to finiteness of Tate–Shafarevich groups they pass through LocalDifferentsThroughEmbeddingsPartII, EllipticCurveTorsorPoints, AmbientAbelianVarieties, ArcsAndDiscsOnAmbientAbelianVarieties and SmallSectionsOnAmbientAbelianVarieties. EllipticCurveEnvironmentsPartIII serves all three results. All of these import the arithmetic of number fields that this roadmap fixes once.

That arithmetic reads a number field inside ℂ and inside ℂ_p:
- Subfields of ℂ are compared with the group of all field automorphisms of ℂ.
- Field isomorphisms ℂ ≅ ℂ_p ("pads") carry the p-adic theory into ℂ. They give the copy of ℚ_p inside ℂ, the local different read through a pad, and the inertia subgroup of a pad.
- A place of a number field K is one ring map K → ℂ or K → ℂ_p. Every embedding is counted once, and sums over places are divided by [K : ℚ].

In this normalisation the roadmap proves four headline theorems:
- **The product formula.** psum(v ↦ log|x|_v) = 0 for every x ∈ K.
- **Approximation.** If a real divisor a of K has degree at least log[K : ℚ] + log|disc K|/[K : ℚ] + log 2, then some x ≠ 0 has |x − b(v)|_v ≤ exp(a(v)) at every place v. Here b is any choice of centres that vanish at almost every place and agree at places with equal absolute values. The proof goes through the adelic Minkowski lemma and the adelic covering of ArithmeticTensorPrices.
- **The class of place data.** Approximation, together with classical facts on inertia, Frobenius elements, discriminants and split primes, proves the nine statements of the class. Its consequence is that every element of K is a quotient of integers with archimedean bounds exp(ht x + adelicCost K).
- **The adelic sum.** There is a linear functional on all real functions of the places of ℂ that reduces to psum on every number field. It is monotone and Aut(ℂ)-invariant on field-finite functions, and it kills log|x| for every algebraic x.

The roadmap also adds one general section to GlobalFields, §0.5. It treats the embeddings of a finite extension into an algebraically closed complete field above a locally compact place. Each embedding extends continuously to the completion and satisfies the norm formula ‖x‖_w = |τ(x)|^(c·n_w). When the extension is separable, the embeddings above w number n_w.

## Roadmaps this one depends on that are still pull requests

PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII and EllipticCurveEnvironments. The section check read three of them at the open heads it names:
- PressureLawsAndTaggedPacketsPartIII at 2c122f3;
- RestrictionSpacesOfStationsPartIII at cd41dea;
- EllipticCurveEnvironments at 597216f.

PressureLawsAndTaggedPackets is cited only by its Conventions. I read those at its open head.

GlobalAndLocalRegisters, also an open pull request, is named in prose only, in a clause of "Scope and ownership". It is not a dependency.

All suppliers on main:
- BelyiMaps, DeligneWeightsAndPurity, PadicPeriodRings, SmallRamificationAndAbelianVarietyBaseCases, ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups, ArithmeticTensorPrices, ArakelovGeometryAndAbelianHeights;
- GlobalFields, with §0.5 as applied in `8f3e2a9`.

ExplicitNumberFields is on main and is cited as a comparison only.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:
- **Docstring.** One module docstring, "Local differents through embeddings: target signatures". It names the stated headlines and says that none is unstatable.
- **Headlines.** The eight theorems are the Summary's headline theorems: `psum_log_abs_eq_zero`, `exists_ne_zero_abs_sub_le`, `placeAPI`, `exists_num_den`, `exists_isAdelicSum`, `IsAdelicSum.mono`, `IsAdelicSum.map_comp_act` and `IsAdelicSum.map_log_abs_eq_zero`.
- **Definitions.** There are 18 definitions with real bodies, each needed by a headline. Five of them restate, with the same bodies, the definitions of roadmaps that are still pull requests:
  - `Unram`, `diffLog`, `IsFrobeniusAt` and `frobeniusAt` from PressureLawsAndTaggedPacketsPartIII;
  - `IsInertialAt` from RestrictionSpacesOfStationsPartIII.

  `World` and `World.abs` restate `ComplexPlace` and `ComplexPlace.absVal` of EllipticCurveEnvironments. I read the bodies side by side at those heads.
- **Hygiene.** No sorry'd data, no `set_option`, `theorem` throughout.
- **Imports.** Three Mathlib modules and no Tau Ceti module. The file uses no Tau Ceti declaration.

The only change to the Lean file is wording. Three docstrings (the module docstring, `exists_ne_zero_abs_sub_le` and `placeAPI`) said "the sharp cost". They now say "the cost `log[K : ℚ] + R_K + log 2`" (review C02).

**Signatures checked mechanically.** I appended `#check @name` for all 26 declarations and the 12 structure fields of `IsDivisor` and `PlaceAPI` to the file. I built the module once with them, then removed them and rebuilt.
- Every elaborated type agrees with its README statement.
- `Place` and `Place.abs` need only `[Field K]`.
- `psum`, `rootDiscrLog`, `adelicCost`, `IsDivisor` and the five headline theorems on number fields carry `[NumberField K]` in their own signatures.
- The nine fields of `PlaceAPI` quantify over `K : Type`. Fields 2–8 carry `[IsGalois ℚ K]`. `exists_split` binds `Fact (Nat.Prime p)` under the existential.
- `IsAdelicSum` quantifies over `F : IntermediateField ℚ ℂ` with `[NumberField F]`.

Nothing changed after the check.

## Supplier replacements and duplication removals

There are no new ones at the port. The package's two citations stand, each listed in "Scope and ownership":
- **3.6(a), first formula.** It is Mathlib `Algebra.norm_eq_prod_embeddings`, read through `RingHom.equivRatAlgHom`.
- **Six height laws of 3.7(e).** They are Tau Ceti `NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_zero`, `NumberField.absLogHeight₁_one`, `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow` and `NumberField.absLogHeight₁_natCast`.

**Duplication sweep after the edits.** I searched by object, with `roadmaps grep` over main and the 551 open heads.
- The class of place data, the adelic cost and `PlaceAPI` appear only in RestrictionSpacesOfStationsPartIII. That roadmap names this one as their owner (its Downstream consumers and its 1.2(c)).
- "Adelic sum" appears elsewhere only as unrelated wording in ArithmeticDynamics and AutomorphicFormsOnReductiveGroups.
- Pads, padQ and padAlg: only EllipticCurveEnvironments, whose §4.11(a) owns the places of ℂ, and this roadmap cites it.
- "Local different" elsewhere is diffLog: RestrictionSpacesOfStationsPartIII §0.14, cited here. Or it is the classical different, in NumberFieldArithmetic and SmallRamificationAndAbelianVarietyBaseCases.
- Places as embeddings, psum, real divisors and bills: no other owner. The "bill" of ExtractionOfGaussianFlagsPartII is a different object.
- Fixing subgroups of number fields in ℂ, fields of definition under Aut(ℂ/F) and modest actions: BelyiMaps §10.5 owns statements 1–3, cited. Its moduli field is specific to Belyi pairs.

No removal was needed.

The owner check also covered the board's packages. It found one overlap, listed under "Unresolved".

## Fixes (the upstream read, and the review's remarks)

1. **Review C01.** `IntermediateField.normalClosure_le_iff` does not exist. The lemma is `normalClosure_le_iff`, in the root namespace (Mathlib/FieldTheory/Normal/Closure.lean line 64 at the pin). Corrected in the route of 1.2(e), on the *Needs:* line of 1.2 and under "From Mathlib".
2. **Review C02.** The cost of 3.8(f) is not optimal: over ℚ the statement already holds at degree 0, as the review shows. So "sharp" is dropped. The new wording is in:
   - the title of 3.8(f), which now reads "Approximation at the cost log[K : ℚ] + R_K + log 2";
   - the Check on ℚ(i);
   - the Scope list;
   - three Lean docstrings.

   "Statement 7 and its sharper form" stays, because the route's bound there is indeed sharper than statement 7's.
3. **Review C03.** The *Needs:* lines of 3.5, 3.6 and 3.8 named "GlobalFields Layer 0 (its section on …)". They now cite `GlobalFields §0.5`.
   - The unit is on the branch base (`8f3e2a9`), and the section check finds 0 findings.
   - The package had to defer this change because the unit was not yet on main.
4. **Downstream consumers and the Summary's chain.** The package listed EllipticCurveEnvironmentsPartII as using 4.10. Its design on the board does not cite this roadmap: it states the same facts on the places of ℂ in its own §0.17, citing EllipticCurveEnvironments §4.11. It also stands at line 173 of the merge order, before this roadmap (638).
   - EllipticCurveEnvironmentsPartII is removed from "Downstream consumers" and from the Summary's chain. The Summary now ends "…, and EllipticCurveEnvironmentsPartIII, which serves all three".
   - The lists of LocalDifferentsThroughEmbeddingsPartII, EllipticCurveTorsorPoints and EllipticCurveEnvironmentsPartIII now follow the supplier contracts of their designs on the board, read there.
   - The lists of AmbientAbelianVarieties, ArcsAndDiscsOnAmbientAbelianVarieties and SmallSectionsOnAmbientAbelianVarieties are unchanged; those packages have no design yet.
5. **The Remark of 3.8** now also names RestrictionSpacesOfStationsPartIII §1.2(c). That is the section the filed text cites as "§2(c)" in that roadmap's numbering table, and it takes statement 2 as its hypothesis. The Remark already cited §0.14(a)(iii) for statement 2 with its classical proof.

Review C04, N01 and N02 were already applied in the package (FIX-RT~1 F01, FIX-RT~2 N01, FIX-RT~1 a/C03). The review's other remarks concern `sources.toml`, which is not ported. Every remark of the red-team rounds was applied in the package, per FIX-RT~1 and FIX-RT~2.

## Unresolved

- **Possible second owner of 4.10, at the design stage.** The design of EllipticCurveEnvironmentsPartII on the board has a §0.17, "Absolute values of integers and the loss factor". It states the content of 4.10 for the places of EllipticCurveEnvironments §4.11(a), with the same collection locators (EC/World.lean):
  - the values of rationals and integers;
  - |n|⁻¹ ≤ |n|_w ≤ |n|;
  - the nonarchimedean criterion;
  - loss_w and the sum bound;
  - roots of unity.

  That package is earlier in the merge order (173) but is neither on main nor an open pull request, so this roadmap cannot cite it. 4.10 is section §10 of the filed text, so it stays here as filed. When EllipticCurveEnvironmentsPartII is packaged, one of the two should cite the other. If the merge order stays as it is, the natural owner is EllipticCurveEnvironmentsPartII, and this 4.10 would become a citation of it. Otherwise that package cites this 4.10.
- **The filed citation of RestrictionToSynchronizedIntervalsPartII §8** is not carried. That roadmap is a design on the board at line 656 of the merge order, after this roadmap (638), so the edge would run upward. The two statements it was cited for, fields 2 and 8 of the class, are proved here in 3.8(g). The citation was a comparison in a Remark, not a need, so nothing is left to supply.
- **Main moved.** `roadmaps resolve` reports main at 592b8cb, while the branch base's parent is b21f157. The gate was run with `--base origin/main` and passes. Any rebase is the worker's.
- **Ownership against open pull requests** was checked with the tools the brief names (`roadmaps grep` over 551 heads, the overlap report). The overlap report lists no pull request that changes this roadmap or drops an id it cites, and no id it adds that another pull request adds.

## Checks

**Dependency check:**

```
depcheck: 175 roadmaps, 1032 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (on the final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against b21f1574f199 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The gate repeats it (`section-needs=0 section-check=0`) after the last README edit, which only rewords the Remark of 3.8.

**Citations.** `roadmaps resolve` on the final README reports no cross-roadmap citation and no Lean name found nowhere. The worker's list had three names: `World.IsFieldFinite`, `IsAdelicSum.map_comp_act` and `IsAdelicSum.map_log_abs_eq_zero`. All three are declarations of this `Suggested.lean`; the `#check` run confirms them. The library names the port touched were checked at the pins:
- `normalClosure_le_iff`, as above;
- `RingHom.adicCompletionExtension`, `RingHom.norm_pow_localDegree`, `RingHom.padicPrime` and `RingHom.place_eq_relativeAbsValue_padicPrime`, in TauCeti/NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean, namespace `RingHom`.

**Supplier citations of the *Needs:* lines**, each opened at the copy named:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | BelyiMaps §10.5 | yes, main | yes | statement 1 (ℂ^(Aut(ℂ/K)) = K) |
| 1.2 | BelyiMaps §10.5 | yes, main | yes | statements 2 and 3 |
| 1.2 | DeligneWeightsAndPurity §0.5 | yes, main | yes | (ii), extension of countable embeddings |
| 2.3 | PadicPeriodRings §1.1 | yes, main | yes | the isometric Galois action on ℂ_p |
| 2.4 | PadicPeriodRings §§0.5 and 1.1 | yes, main | yes | inertia as the residue-trivial automorphisms |
| 2.4 | SmallRamificationAndAbelianVarietyBaseCases §1.1 | yes, main | yes | the normalised different δ/e |
| 3.5 | PressureLawsAndTaggedPackets (Conventions) | yes, open head | yes | Arch K, finite places (p, ι_v), n_K, R_K |
| 3.5 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main (ShortGRH) | yes | (e), the prime of a p-adic embedding |
| 3.5 | GlobalFields §0.5 | yes, branch base | yes | count and norm formula, at the base ℚ |
| 3.6 | GlobalFields §0.5 | yes, branch base | yes | |
| 3.7 | ArakelovGeometryAndAbelianHeights §1.7 | yes, main | yes | deg^ = log N(𝔞) + Σλ_v; O(D) = (𝔞⁻¹, e^(−λ_v/mult(v))\|x\|_v) |
| 3.8 | ArithmeticTensorPrices §§2.3 and 2.5 | yes, main | yes | thresholds log₂((2/π)^(r₂)\|d_K\|^(1/2))/[K : ℚ] and log₂(r·\|d_K\|^(1/r)), with weights n_v = [K_v : ℚ_p]/[K : ℚ] |
| 3.8 | GlobalFields §0.5 | yes, branch base | yes | |
| 3.8 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (a), (b) first clause |
| 3.8 | RestrictionSpacesOfStationsPartIII §0.14 | yes, open head | yes | (a)(iii), (b) |
| 3.9 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | yes, main | yes | |
| 3.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, open head | yes | (c), the integral form of weak approximation |
| 4.10 | EllipticCurveEnvironments §4.11 | yes, open head | yes | (a), places of ℂ |

## The adversarial pass

I computed the values below myself while reading the final text. Rows marked "port" test text the port changed.

| statement | instances | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, normalisation witness | ℚ(i), x = 1 + i | arch: 2·log⁺√2 = log 2; finite: log⁺ 2^(−1/2) = 0; ht = (log 2)/2. One place each without weights: (log 2)/2 ÷ 2 = (log 2)/4 | holds; the wrong model is excluded | none |
| Conventions, sign of prin | ℚ, x = 2 | prin 2 = log 2 at ∞, −log 2 at 2; deg = 0 | holds | none |
| 1.1(c) | z = π; z = √2 | π + n ∈ orbit for all n (infinite); orbit of √2 = {±√2} | holds | none |
| 1.1(d) | K = ℝ | Aut(ℂ/ℝ) = {1, conj}, ℂ^(conj) = ℝ | holds | none |
| 1.2(c) | ℚ(√2); ℚ(2^(1/3)) | index 2 = [ℚ(√2) : ℚ]; index 3, hull of degree 6 | holds | none |
| 1.2(d) | H = AutC; H = Aut(ℂ/K) | ℂ^H = ℚ, Aut(ℂ/ℚ) = AutC; ℂ^H = K | holds | none |
| 1.2(h), degree formula | X = ℂ, F = ℚ, K = ℚ(√2), x = √2 + √3 | fld_K(x) = ℚ(√2, √3), degree 4; #orb_K(x) = #{√2 ± √3} = 2; 2·[K : ℚ] = 4 | holds | none |
| 1.2(e), port C01 | `normalClosure_le_iff` at the pin | `normalClosure F K L ≤ K' ↔ ∀ f : K →ₐ[F] L, f.fieldRange ≤ K'` | the route's criterion | name fixed |
| 2.3(c) | ℚ(i) at 5, x = 2 + i; at 3 | \|v(x)\| = 1/5 and \|w(x)\| = \|v(2 − i)\| = 1, so no isometry; at 3 the absolute values are equal | hypothesis needed | none |
| 2.3(f) | ℚ(i) at 5; at 3 | closure of e(K) = ℚ_5 (i ∈ ℚ_5 since 5 splits); = ℚ_3(i), unramified quadratic | holds | none |
| 2.4(a) localDiff and contact | ℚ(√−3) at 3 | 𝔇 = (√−3), v_𝔭 = 1, e = 2, d = 1/2, localDiff = (log 3)/2 ≈ 0.549306. Contact over the basis {1, ω}: \|v(ω) − w(ω)\| = \|√−3\| = 3^(−1/2), and \|2√−3\| = 3^(−1/2); contact = (log 3)/2 | agrees with diffLog(ℚ(√−3), 3) = (log 3)/2 | none |
| 2.4(a) junk | v = w | sup = 0, −log 0 = 0 | as stated | none |
| 2.4(b) | p = 3: i, ζ₃; m = 0 | i of order 4, prime to 3, ℚ_3(i) unramified; ζ₃ of order 3, ℚ_3(ζ₃) ramified, excluded; m = 0 excluded as 3 ∣ 0 | holds | none |
| 3.5(b) junk | constant 1 | infinite support, so psum = 0 < psum(indicator of arch) = 1 | finite support needed, as stated | none |
| 3.5(c) | ℚ(i), x = 2 + i | arch 2·(log 5)/2 = log 5; finite: log⁺(1/5) = 0 and log⁺ 1 = 0; ht = (log 5)/2 ≈ 0.804719; Mathlib: mult 2·log √5 = log 5, ÷ 2 | equal | none |
| 3.5(d) | x = (1 + i)/2 in ℚ(i); x = 1/2 in ℚ | ‖w(x)‖ = 2^(−1/2)/2^(−1) = 2^(1/2) > 1, not integral (minpoly X² − X + 1/2); \|1/2\|_2 = 2 | holds | none |
| 3.5(e) | ℚ(i), f = log\|2\|_v | 2·log 2 + 2·(−log 2) = 0 on both sides | holds | none |
| 3.6(a), log form | F = ℂ_2, x = 1 + i; x = 0 | 2·(−(1/2)·log 2) = −log 2 = log‖2‖_2; 0 = 0 | holds | none |
| 3.6(b) | ℚ, x = 3/2; ℚ(i), x = 1 + i; x = 0 | log(3/2) + log 2 + log(1/3) = 0; log 2 − log 2 = 0; all terms 0 | holds | none |
| 3.6(c) | x = 2 in ℚ(i), 𝔭 = (1 + i) | 2·(−log 2) = log(1/4) = log N(𝔭)^(−2) | holds | none |
| 3.7(a) realisation | ℚ, a = (1/3)·log 2 at 2 | ‖x‖_2 ∈ 2^ℤ, so exp(a) = 2^(1/3) is not reached | not a divisor | none |
| 3.7(c) sums | ℚ, three copies of 1, a = 0 | \|3\| = 3 = e^(log 3) at ∞, so a + arch(log 3) covers it; a alone does not (3 > 1) | holds, sharp at ∞ | none |
| 3.7(d) | n = 0, x = 0 | 0⁰ = 1, bill 1 = 0 = 0·bill 0; bill(0⁻¹) = 0 = bill 0 − prin 0 | holds | none |
| 3.7(e) | x = y = 1; n = −3; n = 0 | ht 2 = log 2 ≤ 0 + 0 + log 2 (equality); ht(−3) = log 3; ht 0 = 0 = log 0 | holds | none |
| 3.7(f) | prin 2 over ℚ; arch 1 over ℚ(i); O(−D) | (2ℤ, −log 2), deg^ = 0; (O_K, −2), deg^ = −2 = −2·1; metric e^(λ_v/mult(v))\|x\|_v = e^(−a(v))\|x\|_v against §1.7's O(D) = (𝔞⁻¹, e^(−λ_v/mult(v))\|x\|_v) | holds | none |
| 3.8(a) | ℚ; ℚ(i); ℚ(√5) | 100; 100·1.693147² + 0.693147 = 287.367885; 286.674738 + 0.804719 = 287.479457 | as computed | none |
| 3.8(b).2 | ℚ(i) at 2, 5, 3 | at 2 conj is inertial and 2 ∣ 4; at 5 \|v(−2i)\| = 1, only 1 is inertial, 5 ∤ 4; at 3 conj preserves \|v\| but \|v(2i)\| = 1, so it is not inertial | holds; inertia, not decomposition | none |
| 3.8(b).3 | ℚ(i) at 5; at 2 | \|v(2 + i)\| = 1/5 ≤ 1/5; at 2 \|v(1 + i)\| = 2^(−1/2) ∈ (1/2, 1) | Unram needed | none |
| 3.8(b).6 | ℚ(i) at 5, σ = conj | \|v(2 − i)\| = 1 ≠ 1/5 | only Frob_v satisfies it | none |
| 3.8(b).7 | ℚ(√−3) at 3; ℚ(ζ₈) at 2; K = ℚ | (log 3)/2 ≤ log 3 − log‖2‖_3 = log 3; 2·log 2 ≤ log 2 + 2·log 2; 0 ≤ log p | holds | none |
| 3.8(b).8 | ℚ(i), s = {2}; s = ∅; K = ℚ, s = ∅ | log 2 ≤ log 2 + log 2; for ℚ(i), s = ∅ the hypothesis fails (2 ramifies); 0 ≤ log 1 + 0 | holds | none |
| 3.8(b).9 | ℚ(i), p = 5; p = 3 | ρ(i) = 3: 3 − i = (2 + i)(1 − i) ∈ 𝔭_v, 3² ≡ −1 (mod 5); at 3 no ring map ℤ[i] → ℤ/3 | holds | none |
| 3.8(c) | ℚ(√5), s = {5}; ℚ(i), s = {3, 5} | R = (log 5)/2 = v_5(5)·log 5/2; s must contain 2: 0 ≠ log 2 | holds | none |
| 3.8(d) | ℚ, a = arch(100) | deg = 100 = adelicCost ℚ; x = 1 | holds | none |
| 3.8(e)/(h), `exists_num_den` | ℚ, x = 3/2; x = 0 | r = log 3 + 100, a = 3, b = 2 ≤ e^r; a = 0, b = 1 ≤ e^100 | holds | none |
| 3.8(f), port C02 | ℚ(i), a = arch(3·log 2), b(σ) = b(σ̄) = 15/2; ℚ, a = arch(0) | cost log 2 + log 2 + log 2 = 2.079442 = deg a; x = 7: \|7 − 7.5\| ≤ 8, x ∈ ℤ[i]. Over ℚ the statement already holds at deg a = 0 (review C02): N = 1, x = ±1 | holds; not optimal, so "sharp" dropped | wording |
| 3.8(f) route | x₁ = 0 branch | \|y − b\| ≤ e^a/2 + e^a/2 at ∞, ≤ max(e^a, e^a) at finite places; deg a′ = deg a − log 2 ≥ log n + R_K ≥ R_K/2 ≥ the threshold of §2.3 | holds | none |
| 3.8(g).1 | L = log[K : ℚ] ≥ 0 | 100(1 + L)² ≥ 100 + 200L ≥ L + 0.693147 | holds | none |
| 3.8(i) | n = 12, s = {2, 3}; n = 1, s = {2} | 2·log 2 + log 3 = log 12; 0 ≤ 0, while Σ log p = log 2 > 0 | holds; the factor v_p(n) is needed | none |
| 3.9(c) | n = 1; ℚ(i) at 3 with v ≠ w | the hypothesis means the residue maps are equal; \|v(i) − w(i)\| = \|2i\| = 1, so the hypothesis fails | consistent | none |
| 4.10(a) | world over 5, n = 10; over 3, n = 12 | 1/10 ≤ 1/5 ≤ 10; 1/12 ≤ 1/3 ≤ 12 | holds | none |
| 4.10(b) | s = ∅ at ∞; x = y = 1 at ∞ | 0 ≤ loss(0)·r = 0; \|2\| = 2 = loss(2)·1 | holds, sharp | none |
| 4.11(a), right action | `World.act (arch h) g = arch (g.trans h)` | \|z\|_(w·g) = \|h(g z)\| = \|g z\|_w; w·(gh) = h∘g∘h′ = (w·g)·h′ | holds | none |
| 4.11(a) | ℚ(i), pad at 5 with \|e(2 + i)\| = 1/5, g = conj | \|2 + i\|_(w·g) = \|e(2 − i)\| = 1 | the place moves | none |
| 4.11(c) | K = ℚ(i), L = ℚ(i, √2), A = ℂ | 2 embeddings of K, each with 2 = [L : K] extensions; 4 = [L : ℚ] | holds | none |
| 4.12(c) | x = 2; wbase(1, f) with f(2) = 3; x = 0 | log 2 − log 2 = 0; 1 + 3 = 4; the zero function, L 0 = 0 | holds | none |
| 4.12(b) | constant 1 | Over ℚ, nonzero over every prime: not field-finite, L(1) unconstrained | hypothesis needed | none |
| `PlaceAPI` at K = ℚ | fields 2–9 | Unram p ℚ (p ∤ 1), only σ = 1; ‖p‖ = 1/p ≤ 1/p; diffLog = 0 ≤ log p; 0 ≤ log 1; p > n with ρ the reduction | each holds | none |
| GlobalFields §0.5 (applied unit) | ℚ(√2) at 7; at ∞ into ℂ; 𝔽_2(s)/𝔽_2(t) | 3² ≡ 2 (mod 7): two places, n_w = 1, one embedding each; two real places, c = 1, n_w = 1; one embedding against n_w = 2 | holds; separability needed for the count | none |
| Downstream consumers, port | EllipticCurveEnvironmentsPartII design | 0 citations of this roadmap; its §0.17 states 4.10's content citing EllipticCurveEnvironments §4.11 | the old claim was false | consumer list and Summary fixed |

## Filed text

| Filed section | Where in the roadmap | Row |
| --- | --- | --- |
| Scope, statuses, "Owned elsewhere", notation paragraphs | Conventions; Scope and ownership; the Statuses bullet | reworded. The items (v)–(vii) filed from GlobalAndLocalRegisters Part I §1 are carried as the Tau Ceti declarations that state them, as in the accepted design. |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; port: the Mathlib name of the criterion in (e) corrected (`normalClosure_le_iff`) |
| §3 | 2.3 | reworded |
| §4 | 2.4 with its Remark | reworded |
| §5 | 3.5 | reworded; port: its *Needs:* line cites GlobalFields §0.5 by id |
| §6 | 3.6; (A1) as GlobalFields §0.5 | (a), first formula: `cited: Mathlib Algebra.norm_eq_prod_embeddings`, stated there for the K-algebra maps of a separable extension into an algebraically closed field and read through `RingHom.equivRatAlgHom` (the same statement). (a) logarithmic form and (b): reworded. (A1): moved, written as the unit GlobalFields §0.5 (applied in `8f3e2a9`) in the filed generality, the count when L/K is separable; port: the *Needs:* line cites it by id. |
| §7 | 3.7; its Remark as 3.7(f) | (e) partly `cited: Tau Ceti NumberField.zero_le_absLogHeight₁, NumberField.absLogHeight₁_zero, NumberField.absLogHeight₁_one, NumberField.absLogHeight₁_inv, NumberField.absLogHeight₁_pow, NumberField.absLogHeight₁_natCast`. These are stated there for every field of characteristic 0, with height 0 off the algebraic elements; that is more general and agrees on number fields. The other clauses are reworded. |
| §8 | 3.8 | reworded; (d) unconditional and (e) given the class, as filed. The Remark's citation of RestrictionSpacesOfStationsPartIII §2(c) follows that text. By that roadmap's numbering table it is its 1.2(c), which takes field 2 as a hypothesis (port: now cited in the Remark), and field 2 with its classical proof is its 0.14(a)(iii). The citation of RestrictionToSynchronizedIntervalsPartII §8 is NOT CARRIED: that roadmap stands after this one in the merge order (656 against 638), so the dependency check would refuse the edge as upward. The fields it was cited for, 2 and 8, are proved here in 3.8(g). Port: the title of (f) no longer says "sharp". |
| §9 | 3.9 | reworded |
| §10 | 4.10 | reworded (see "Unresolved" on EllipticCurveEnvironmentsPartII §0.17) |
| §11 | 4.11 | reworded |
| §12 | 4.12 | reworded: asum is one adelic sum among the linear maps with the property, the statements are made for every adelic sum, and the content is the same |
| §13 | Relation to the manuscript | reworded; printed numbers and pages only |
| Why it matters (end goal) | first two sentences of the Summary | carried: TateShafarevichFiniteness (on main), ZerosOfEllipticLFunctions, RankAndOrderOfVanishing. Port: EllipticCurveEnvironmentsPartII left the chain of intermediate roadmaps, because its design no longer uses this roadmap. |

## Beyond the filed text

From the package, unchanged:
- the Lean targets and carriers of `Suggested.lean`;
- 3.5(e), 3.6(c), 3.7(f) and 3.8(f)–(i);
- GlobalFields §0.5's first bullet (every K-embedding induces a place above v) and its Checks L = K and 𝔽_2(s)/𝔽_2(t);
- the classical citations to Milne, *Algebraic Number Theory*, at 2.3(e), 3.5(e), 3.6(a), 3.6(b) and statements 2, 4 and 5.

From the port:
- the mention of RestrictionSpacesOfStationsPartIII §1.2(c) in the Remark of 3.8;
- the consumer lists of LocalDifferentsThroughEmbeddingsPartII, EllipticCurveTorsorPoints and EllipticCurveEnvironmentsPartIII, taken from those designs' supplier contracts.

## Doubts about the filed text

None. No plain slip in the filed text needed correcting at the port. The named development (OAI26lib at 25d68c0) was read by the design and package rounds, and no status changed here.


Pull request: #9539 (roadmap/local-differents-through-embeddings at 233d19e)
