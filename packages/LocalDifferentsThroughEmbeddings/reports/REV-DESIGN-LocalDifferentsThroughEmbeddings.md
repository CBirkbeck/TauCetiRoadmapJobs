<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47447#issuecomment-8110718958 -->
Review (claude) of 8c82c94

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources (4 of OAI26TSF, 12 of OAI26lib), none shared; largest share OAI26lib, 12 of 17 locator lines; contents compared with OAI26lib's file tree: independent (no layer maps onto one directory, and the order follows the Needs lines).

**Research link:** the roadmap fixes the place-as-embedding normalisation, heights, product formulas, the class of place data and adelic sums that the formal proofs of finiteness of Tate–Shafarevich groups (OpenAI, 2026, OAI26TSF and OAI26lib), and of the zeros and rank statements for elliptic curves over ℚ, import; README Summary and the import structure of the library files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (read at commit 25d68c0; unrefereed) carries the product formulas, the class of place data and the adelic sum, and its tensor-geometry manuscript the covering lemma behind 3.8(f); this meets the tests of published and personal mathematics and of importance. Field: algebraic number theory, passes on its own; no cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The planned GlobalFields section on embeddings above a place is narrowed to separable extensions, although the filed statement, and the layer it joins, cover every finite extension

   A reader of GlobalFields Layer 0 would find a section that stops short of the layer it stands in: GlobalFields §0.4 is stated for every finite extension `L/K` (its own Check is the purely inseparable `𝔽_2(s)/𝔽_2(t)`), and the roadmap is about global fields of both characteristics. The filed text (§6, the addition (A1), board issue 42586) opens "Let L/K be a finite extension" and asks for separability in one clause only: the count `n_w = [L_w : K_v]` of the embeddings inducing `w`. The other two clauses, that each such embedding extends uniquely to a continuous `K_v`-embedding of `L_w`, and that `‖x‖_w = |τ(x)|^(c·n_w)`, are filed without it. The design's entry under "From TauCetiRoadmap.GlobalFields" in Exact supplier contracts opens "Let L/K be a finite separable extension", and the plan's `gaps` entry says "for L/K finite separable" for all three clauses; the design report's row for the filed §6 records the addition as moved and does not record the narrowing.

   The wider statement is true, so nothing forces the narrowing. For any finite `L/K` and an embedding `τ` inducing `w`: `τ` is uniformly continuous for `w` and `Ω` is complete, so it extends uniquely to `L_w`; on the finite extension `τ(L_w)` of `K_v` the absolute value `|·|` is the unique extension, `|N_(L_w/K_v)(·)|^(1/n_w)`, whether or not `L_w/K_v` is separable; and `‖x‖_w = ‖N_(L_w/K_v) x‖_v` is GlobalFields §0.4, stated there for every finite extension. On `𝔽_2(s)/𝔽_2(t)` at a monic irreducible `P`: one embedding induces the one place (not `n_w = 2`, so the count does need separability), and `‖P(s)‖_w = 2^(−deg P) = |τ(P(s))|^(2)` with `|τ(P(s))| = |P(t)|^(1/2)`, as the norm clause says.

   The smallest change: in the contract entry and in the plan's `gaps` entry (`detail`), let `L/K` be a finite extension, and put "when `L/K` is separable" on the count alone, as filed; the route's sentence "`L_w/K_v` is finite separable of degree `n_w`, so it has `n_w` embeddings" then serves the count only. This roadmap's uses (number fields over `ℚ`) are unaffected.

**Summary.** The design is mathematically sound in everything I computed: every statement of the twelve sections survived the adversarial pass, every cited library declaration exists at the pins, and every cited supplier section exists and states what is used. One finding blocks: the section the design plans to add to GlobalFields is stated for separable extensions only, where the filed text states two of its three clauses for every finite extension, and GlobalFields itself treats inseparable extensions. There are three small corrections and one format note, none blocking.

## C01 — Two consumer lines point to "the Notation", a section this README does not have

Under Downstream consumers, AmbientAbelianVarieties and SmallSectionsOnAmbientAbelianVarieties are said to use "the Notation". The filed text had a paragraph of that name; here its content is the Conventions section, so a reader looking for a heading "Notation" finds none. Write "the Conventions".

## C02 — The last sentence of the route of 3.8(e) describes the declaration located for 3.8(d)

The route of 3.8(e) ends "The collection's declaration takes the class as an instance argument and applies statement 1 with b = 0." In the library it is `Divisor.small`, the declaration of (d), that applies the approximation field at the centres 0 (OAI26lib line 88); `exists_num_den`, the declaration of (e), calls `Divisor.small` (OAI26lib line 95) and never the field itself. The filed text has the sentence in the route of (d). Move it there, or say in (e) that the collection's declaration takes the class as an instance argument and obtains its small element from the collection's form of (d).

## C03 — The contract entry for DeligneWeightsAndPurity says both clauses are used in 1.2(b); clause (iv) appears only in 1.1(b), as a comparison

Under "From TauCetiRoadmap.DeligneWeightsAndPurity" the entry reads "§0.5(ii) and (iv): … Used in 1.2(b) for pads". Clause (ii) is what 1.2(b) uses; clause (iv), on moving a transcendental, is named once, in the route of 1.1(b) ("For K = ℚ this is DeligneWeightsAndPurity §0.5(iv) with E = ℂ"), and 1.1 does not list the section among its needs, rightly, since its route goes through the Tau Ceti theorem. Say that (ii) is used in 1.2(b) and that (iv) is the case `K = ℚ` of 1.1(b), named there for comparison.

## N01 — `Classical.epsilon` is listed as a Mathlib declaration

In the Needs line of 4.12 and under "From Mathlib" (actions and cardinals), `Classical.epsilon` is Lean core's, not Mathlib's; `LinearMap.exists_extend` beside it is Mathlib's. Say "Lean `Classical.epsilon`".

## Questions for the author

- In Scope and ownership, the clause "which is also the form of the items that GlobalAndLocalRegisters adds there" describes what an open pull request adds to DeligneWeightsAndPurity. I could not find those items at that head with the search I ran, so I neither confirm nor refute the clause. Is it needed? The sentence is complete without it, and it will go out of date when that pull request changes.
- 2.4(a) applies Tau Ceti `TauCeti.localRootDiscrExp` to `K_v/ℚ_p` "with its structure of nonarchimedean local field". That declaration asks for `ValuativeRel`, `IsNonarchimedeanLocalField` and `ValuativeExtension` on both fields. Which declaration gives the closed subfield `K_v` of `PadicComplex p` this structure? If none does at the pins, the package may prefer to state the definition through the completion at the prime of `v` (Tau Ceti `RingHom.padicPrime`, `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`), which the Remark already identifies with it.

## Verified sound

**Principles.** No route-specific shortcut (the class of place data is proved in full, and approximation is stated at the sharper cost of 3.8(f) beside the filed one); no roadmap re-planned; no upward or cyclic supply; no algorithm; no copied passage. A design has no Lean file, so sorry'd data and `set_option` do not arise.

**Dependency check** (output):

```
candidate: LocalDifferentsThroughEmbeddings is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 886 edges, 0 problem(s)
```

**Section check** (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 7c6c0bdb193c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Library declarations.** All 105 backticked names of the README were looked up at the pins; all exist (`Classical.epsilon` in Lean core, N01). Those whose statements I read, with what they say: Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` and `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (FieldTheory/IsAlgClosed/Embedding.lean; the first for a commutative ring `R` acting faithfully, so `K[X]` in 1.1(b) is admitted; the second asks `Countable K`, `ℵ₀ < #E` and equal cardinals, which 1.2(b) supplies); `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, `TauCeti.IsAlgClosed.fixedField_top_eq_bot` and `Transcendental.exists_algEquiv_apply_eq_add_one` (FieldTheory/IsAlgClosed/Automorphism.lean; `PerfectField K` is the hypothesis, as the Check of 1.1 says); `IntermediateField.fixingSubgroup_fixedField_of_fixingSubgroup_le` (FieldTheory/Galois/ClosedSubgroup.lean) and `IntermediateField.relfinrank_fixedField_eq_relIndex` (FieldTheory/Galois/FiniteIndex.lean); `TauCeti.localRootDiscrExp` (a rational, discriminant exponent over degree) and `TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex` (NumberTheory/LocalField/Discriminant/Normalized.lean); `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` (NumberTheory/LocalField/Different/Wild.lean: `d ≤ e − 1 + v_L(e)`); `TauCeti.maximalUnramifiedExtension_eq_adjoin` (roots of `X^(q^f) − X`, `f ≠ 0`) and `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one` (NumberTheory/LocalField/Unramified/Maximal.lean); `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.place_eq_relativeAbsValue_padicPrime`, `RingHom.norm_pow_localDegree` (NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean); `NumberField.FinitePlace.localDegree` (NumberTheory/NumberField/PlacesOver/Ramification.lean: `e·f`); `NumberField.absLogHeight₁_eq_div`, `NumberField.absLogHeight₁_natCast` (NumberTheory/Height/NumberField.lean); `PadicComplex.separableSpace` (NumberTheory/Padics/Complex/Basic.lean); `IsIsometricSMul.norm_smul` (Topology/MetricSpace/IsometricSMul.lean); `TauCeti.mk_le_continuum_of_secondCountableTopology` (Topology/Bases.lean). Mathlib: `NumberField.absLogHeight₁` and `NumberField.logHeight₁_eq` (NumberTheory/Height/NumberField.lean: the height as `Σ_v mult(v)·log⁺ v(x) + Σᶠ_w log⁺ w(x)`, the form 3.5(c) uses), `Rat.logHeight₁_eq_log_max`, `NumberField.Embeddings.card`, `AlgHom.card` (FieldTheory/PrimitiveElement.lean), `Algebra.norm_eq_prod_embeddings` (separable, target algebraically closed), `NumberField.FinitePlace.prod_eq_inv_abs_norm` and `NumberField.prod_abs_eq_one` (both for `x ≠ 0`, as 3.6(c) says), `NumberField.InfinitePlace.card_filter_mk_eq`, `Normal.minpoly_eq_iff_mem_orbit`, `AlgHom.fieldRange_of_normal`, `IsNormalClosure.normal`, `LinearMap.exists_extend`, `Subfield.topologicalClosure`, `Padic.norm_p`, `Padic.norm_intCast_eq_one_iff`, `PadicComplex.norm_extends'`. Tau Ceti has no count of the embeddings above a prime (search of the pinned library for a cardinality statement about `padicPrime`: none), so the planned GlobalFields section duplicates nothing.

**Supplier citations resolved** (on main unless said): BelyiMaps §10.5 (statements 1–3 as the contract quotes them); DeligneWeightsAndPurity §0.5 ((ii) and (iv) as quoted); PadicPeriodRings §0.5 (residue-trivial automorphisms; for an algebraic closure the inertia group) and §1.1 (isometric extension to the completion, uniqueness); GlobalFields §§0.2–0.4 (§0.4: places above a locally compact place, norm formula for every finite extension), and §0.5 is free there (the README's one "§0.5" stands under its heading "From AlgebraicCurves"); SmallRamificationAndAbelianVarietyBaseCases §1.1 (with `δ(ℚ₂(i)) = 1`, `δ(ℚ₂(√2)) = 3/2`); ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e); ArithmeticTensorPrices §2.3 (threshold `log₂((2/π)^(r₂)·|d_K|^(1/2))/[K : ℚ]`, with `≥`) and §2.5 (threshold `log₂(r·|d_K|^(1/r))`, balls with centres in `K_v`, `O_(K_v)` at almost all `v`); ArakelovGeometryAndAbelianHeights §1.7 (`deg^(𝔞, λ) = log N(𝔞) + Σ λ_v`, `(f) = (f·O_K, −mult(v)·log|f|_v)`, `O(D) = (𝔞_D⁻¹, e^(−λ_v/mult(v))|x|_v)`: the conventions 3.7(f) computes with); ExplicitNumberFields §0.7 (`log ρ_E ≤ log ρ_K + (1 − 1/[E:K])·Σ log p + log[E:K]`, which at `K = ℚ` is the form the Remark of 3.8 quotes). At open heads: PressureLawsAndTaggedPackets, Conventions (Arch K, finite places `(p, ι_v)`, `R_K`); PressureLawsAndTaggedPacketsPartIII, Conventions (Unram, diffLog, Frobenius at `v`, the chosen `Frob_v`) and §3.6(a)–(c) (existence and uniqueness of Frobenius, Unram ⟺ `e_p = 1`, split primes, integral weak approximation in exactly the form 3.9(c) uses); RestrictionSpacesOfStationsPartIII §0.14(a)(iii) and (b) (its own consumer list names this roadmap for both); EllipticCurveEnvironments §4.11(a) and §4.13(a). All suppliers are on main or earlier in the merge order; none is on the never-cite list.

**The planned addition** (GlobalFields, Layer 0, new §0.5): the supplier is on main; the statement belongs to the layer on places above a locally compact place and rests on its §§0.3–0.4; nothing on main, at the open heads, in Mathlib or in Tau Ceti states it; the README lists it under its supplier as a section the package adds; the expected id is free. The count is correct: for `ℚ(i)/ℚ` into `ℂ_p`, two embeddings over the inert 3 (`n_w = 2`), one over each prime above 5 (`n_w = 1`), two over 2 with `‖1 + i‖_w = 1/2 = (2^(−1/2))²`; into `ℂ`, two over the complex place with `‖x‖_w = |x|²`, `c = 1`, `n_w = 2`. That a continuous embedding `K_v → Ω` makes `|·|` a representative of `v` holds: an absolute value whose topology is coarser than that of `v` is equivalent to it or trivial, and the trivial one is not coarser. Its generality is R01.

**Sources: the sample.** All twelve sampled sections cite OAI26lib by file and declaration. I read the cached file (RC/Place/API.lean) and fetched twenty further files of the locators through the sources service, at the commit the manifest records, without changing the manifest: each of the 263 declaration names I looked up, in these 21 files, is declared in the file the Locators line names for it (a search by declaration keyword and name). Not opened: RC/Place.lean, SAV/Twist/Action.lean, SAV/Twist/Basic.lean and RC/EC/Atlas.lean, whose names I did not check. Statements compared with the design: `Pad`, `padRes`, `padMap`, `padQ`, `padContact` (the supremum over `𝓞 K`, minus its logarithm), `localDiffAt` (in the library the finite sum of the contacts, which the design's Locators line of 2.4 and its Remark say; the design carries the filed definition `d(K_v/ℚ_p)·log p`); `ur` (generators `x^m = 1` with `p ∤ m`) and `inertia = fixer (ur e)`; `Place`, `Place.abs`, `psum` (`finsum` over `finrank`), `ht = psum(log⁺)`; `adelicCost` and the nine fields of `PlaceAPI` (OAI26lib lines 19–52: quantified over `K : Type`, Galois where the design says so, field 7 with the norm of `finrank` in `ℂ_p`, field 9 with `ρ : 𝓞 K →+* ZMod p`), `diffLog_nonneg`, `Unram.diffLog_eq`, `cofinite_unram`, `rdLog_sum` (lines 56–78), `Divisor.small` and `exists_num_den` (lines 86–100); `Divisor` (fields `cofinite`, `consistent`, `realized`), `Cost`, `prin`, `arch`, `cost_arch`, `cost_sum`, `bill`; `padCenter_eq`, `padCongr_norm`, `padCongr_ext` (`n ≠ 0`, hypothesis on `𝓞 K`, conclusion for `‖v x‖ ≤ 1`); `wact` (`g.trans e`, the right action of 4.11(a)), `place`, `Over`, `WFinite`, `asum` (a linear map chosen by `Classical.epsilon` with the property of 4.12(a), on cofinitely vanishing `f`); `index_fixer`, `invariants_le`, `fixer_invariants`, `embC_surjective`, `padRes_surjective` (for `K` algebraic over `ℚ`). OAI26TSF: Definition 2.3 on the page headed 18 (line 853), Definition 2.7 on the page headed 20 (line 971), display (2.2) on the page headed 21 (line 1021), Definition 2.17 on the page headed 37 (line 1800); each says what the closing section and the Conventions attribute to it.

**Adversarial pass** (values computed for this review).

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| 1.1(b) | `trdeg(ℂ/K) = 1`, `z, z′` transcendental | `ℂ` algebraic over `K(z)` and over `K(z′)`: both degrees `0 = κ − 1` | holds |
| 1.1(d) | `K = ℝ`; `K = ℚ` | fixed field of `{1, conj}` is `ℝ`; fixed by all ⇒ rational | holds |
| 1.2(c) | `ℚ(i)`; `ℚ(2^(1/3))` | index 2 = 2 embeddings; index 3 = 3 embeddings | holds |
| 1.2(d) | `H ⊇ Aut(ℂ/K)`, `N` = hull `K` | `H` is the preimage of `H̄ ≤ Gal(N/ℚ)`; `ℂ^H = N^H̄ ⊆ K`; `Aut(ℂ/N^H̄)` = preimage of `Gal(N/N^H̄) = H̄` | holds |
| 1.2(h) | `X = ℂ`, `F = ℚ`, `x = 2^(1/3)`, `K = ℚ(√−3)`; no field of definition but `ℂ` | `fld_K(x) = ℚ(√−3, 2^(1/3))`, `6 = 3·2`; the family defining `fld` always contains `ℂ`, so the intersection is over a nonempty family | holds |
| 1.2(i) | why `F` is a number field | `orb_alg` runs over `g ∈ Aut(ℂ/F)` fixing `alg`; `F ⊆ alg` makes this all of `Aut(ℂ/alg)`, which 1.2(a) needs | hypothesis used |
| 2.3(c) | `ℚ(i)` at 5 and at 3 | at 5, `|v(2+i)| = 1/5`, `|w(2+i)| = 1`: no `f`; at 3 equal, `f` = Frobenius of `ℚ_9` | holds; hypothesis needed |
| 2.4(a) contact | `ℚ(i)` at 2; `ℚ(√2)` at 2; `ℚ(i)` at 3, 5; `v = w` | `sup |2b| = 1/2` → `log 2`; `|2√2| = 2^(−3/2)` → `(3/2)·log 2 = 1.039721`; `|2v(i)| = 1` → 0; `−log 0 = 0` | holds |
| 2.4(a) localDiff | `ℚ`; `ℚ(i)` at 2; `ℚ(√2)` at 2 | `0`; `δ/e = 2/2`, `log 2`; `3/2`, `1.039721`; in each the sum of contacts gives the same number | holds; agrees with the library's definition on these |
| 2.4(b) | `p = 2`: `ζ₃`, `i`; `m = 0` | `ζ₃` has order 3, prime to 2, in `ur e`; `ℚ₂(i)` ramified, `i ∉ ur e`; `2 ∣ 0` excludes `m = 0` | holds |
| 3.5(b) | constant 1; indicator of Arch | `0`; `n_K/n_K = 1`, with indicator ≤ 1 | monotone only on finite support, as stated |
| 3.5(c) | `ℚ`, `3/2`; `ℚ(i)`, `1+i` | `log(3/2) + log 2 = log 3 = log max(3, 2)`; `(2·(1/2)·log 2)/2 = (log 2)/2`, and Mathlib's `2·log √2/2` the same | holds |
| 3.5(e) | `ℚ(i)`, `f = log|2|` | left `2·log 2 + 2·(−log 2) = 0`; right `2·log 2 + 2·(−log 2) = 0` | holds |
| 3.6(a), (b) | `x = 0`; `ℚ(i)`, `1+i` | `0 = N(0)`, all logs 0; `log 2` at infinity, `2·(−(1/2)·log 2)` over 2, total 0 | holds |
| 3.6(c) | `ℚ(i)`, `x = 2`, `𝔭 = (1+i)` | `2·(−log 2) = log(1/4) = log N(𝔭)^(−2)` | holds |
| 3.7(b) | `prin(0·2)`; `prin(0⁰)` | `0 ≠ prin 2`; `prin 1 = 0 = 0·prin 0` | `x, y ≠ 0` needed where stated |
| 3.7(d) | `x = 0` in `bill(x⁻¹) = bill x − prin x` | `0 = 0 − 0` | holds |
| 3.7(f) | `prin 2` over `ℚ`; `arch 1` over `ℚ(i)`; general `a` | `(2ℤ, −log 2)`, `deg^ = 0`; `(O_K, −2)`, `deg^ = −2 = −2·1`; `deg^(D(a)) = Σ k f log p − Σ mult·a(v) = −[K:ℚ]·deg a`; covering at `𝔭`: `ord ≥ k` ⟺ `x ∈ 𝔞`, the module of `O(−D)` in the supplier's convention | holds |
| 3.8(d) | Minkowski threshold against the cost | `(r₂·log(2/π) + (1/2)·log|d|)/n ≤ R_K/2 ≤ adelicCost`; for `ℚ(i)`: `0.1208 ≤ 0.3466` | holds |
| 3.8(e), (h) | `x = 3/2`; `x = 0` | `deg(arch r − bill x) = r − ht x = adelicCost`; `a = 3, b = 2`; `a = 0, b = 1` | holds |
| 3.8(f) | `ℚ`, `a = arch(log 2)`, `b(∞) = 1/2`; `ℚ`, `a = log 6` at ∞ and `−log 3` at 3 (degree `log 2`), any centres; branch `x₁ = 0` | `x = 1`: `1/2 ≤ 2`; an interval of length 12 holds four members of each class modulo 3, one of them nonzero; if `x₁ = 0`: `|b| ≤ e^a/2`, `|y| ≤ e^a/2`, so `|y − b| ≤ e^a`, and the ultrametric inequality at finite places | holds |
| 3.8(g) 1 | cost comparison | `100(1+L)² − L − log 2 ≥ 100 − log 2 > 0` for `L ≥ 0` | holds |
| 3.8(g) 3 | `ℚ(i)` at 2, at 5 | `2^(−1/2) ∈ (1/2, 1)`; `1/5` or `1` | Unram needed, as stated |
| 3.8(g) 6 | `ℚ(i)` at 5 | `Frob = 1`; conjugation gives `1 ≠ 1/5`; `𝔭_(v∘Frob) = Frob⁻¹(𝔭_v) ⊇ 𝔭_v`, both maximal | holds |
| 3.8(g) 7 | `ℚ(i)` at 2; `ℚ(ζ₈)` at 2 | `0.6931 ≤ 1.0397 ≤ 1.3863`; `disc = 2⁸`, `2·log 2 ≤ 3·log 2` | holds |
| 3.8(g) 8, (i) | `ℚ(ζ₈)`; `ℚ(√5)`; `n = 12` | `1.3863 ≤ 2.0794`; `0.8047 ≤ 2.3026`; `2·log 2 + log 3 = log 12` | holds |
| 3.8(g) 9 | `ℚ(i)`, `p = 5`, `ρ(i) = 3` | `(2+i)(−1+i) = −3+i`, so `i ≡ 3`; `3² = 9 ≡ −1` | holds |
| 3.8 Checks | `adelicCost ℚ(i)`; sharp cost | `100·1.693147² + 0.693147 = 287.3679`; `3·log 2 = 2.0794` | as stated |
| 3.9(c) | `n = p`, `w = v`, `ℚ(i)` at 5 and 3 | `𝔽_5`: `z⁵ = z`; `𝔽_9`: `i³ = −i ≠ i` | holds |
| 4.10 | world over 3, `n = 12`; empty sum | `1/12 ≤ 1/3 ≤ 12`; `0 ≤ loss(0)·r` | holds |
| 4.11(a) | `(w·g)·h` | `w∘g∘h = w·(gh)`: a right action | holds |
| 4.11(b) | `φ(a, b) = ab + 1` | nonzero over every prime: not field-finite | `φ(0,0) = 0` needed, as stated |
| 4.12(a), (b) | one function Over `K` and Over `K′` | through `L = K ⊔ K′`: `f_K∘res = f_(K′)∘res′`, and `psum(f∘res) = psum f` (each place has `[L:K]` places above it, degree multiplies by `[L:K]`) | well defined |
| 4.12(c) | `x = 2`; `winf 1`; constant 1 | `log 2 − log 2 = 0`; `1`; not field-finite, value not fixed | holds |
| Summary headlines | against 3.6(a)–(b), 3.8(f)–(h), 4.12(a)–(c) | same hypotheses and constants in each | agree |

**Duplication and ownership.** Searched main and the open heads by object: the adelic cost, the class of place data, pads (`padQ`, `padAlg`), the local different through a pad, the adelic sum, field-finite functions, the index of the fixing subgroup of a number field: no other owner (the only matches are RestrictionSpacesOfStationsPartIII naming this roadmap as the owner of the class). What others own is cited: worlds (EllipticCurveEnvironments §4.11(a)), inertia at an embedding and the laws of diffLog (RestrictionSpacesOfStationsPartIII §0.14, which 3.8(c) states as filed and attributes), Frobenius elements and split primes (PressureLawsAndTaggedPacketsPartIII §3.6), heights (Mathlib's `NumberField.absLogHeight₁` is taken as the height, no second one is defined). LocalDifferentsThroughEmbeddingsPartII and RestrictionToSynchronizedIntervalsPartII are board targets with no design yet, so there is nothing of theirs to compare. No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, EllipticCurveEnvironments, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, PressureLawsAndTaggedPacketsPartII, EffectiveCountsOfNumberFieldsAndClassGroupTorsion, NumberFieldArithmetic (the third list is empty); shared objects: Unram, diffLog, Frobenius at an embedding and split primes, owner PressureLawsAndTaggedPacketsPartIII; places of ℂ, owner EllipticCurveEnvironments; both cited here, nothing owned twice.

**Completeness.** Every section has its Needs line, a status and a Locators line; each layer has Examples and Dependencies; the Checks I evaluated are true and each can fail for a named wrong variant. The organisation is the roadmap's own: Layer 1 draws on library files of three directories and Layer 4 on two, and the order of layers is forced only where the Needs lines say (Layer 2 on 1.2; Layer 4 on 1.1, 1.2, 3.5, 3.6). 3.8 lists its need of the later 3.9, which needs only 3.5: no cycle.

**Headline theorems and padding.** A design has no Lean file; nothing to probe. The headlines are the three of the Summary.

- Downstream use: statement 1 of the class of place data (the approximation the family applies), 8 clauses: number field in the lowest universe → Mathlib `NumberField`, Conventions; divisor `a` → 3.7(a); `deg a` → 3.7(b) over psum 3.5(b); `adelicCost K` → 3.8(a), with `R_K` from PressureLawsAndTaggedPackets (Conventions); centres `b`, almost all 0 and equal at places of equal absolute value → 3.8(b)1; `|·|_v` → 3.5(a); `x ≠ 0` with the bound at every place → 3.8(b)1; that it holds → 3.8(g)1 through 3.8(f), ArithmeticTensorPrices §§2.3 and 2.5, 3.5(e) and the planned GlobalFields section.
- Downstream use: `asum(w ↦ log|x|_w) = 0` for `x ∈ alg` (4.12(c)), 6 clauses: `alg` → Conventions, Mathlib `algebraicClosure`; worlds → EllipticCurveEnvironments §4.11(a); `|x|_w` → 4.10; field-finite → 4.11(b) with 3.5(d); `asum` and its existence → 4.12(a)–(b) over 4.11(c); the value 0 → 3.6(b).
- Downstream use: `localDiff(K, e)`, which LocalDifferentsThroughEmbeddingsPartII builds on, 5 clauses: number field `K ∈ Amb` → Conventions; pad `e` → Conventions, EllipticCurveEnvironments §4.11(a); `e|_K` → 2.3(a); `K_v` as a completion → 2.3(f); the normalised different → Tau Ceti `TauCeti.localRootDiscrExp`, SmallRamificationAndAbelianVarietyBaseCases §1.1 (how `K_v` receives the local-field structure that declaration asks for is the second question above).

**Copyright, licences and scope.** The README is prose in its own words; the library is Lean code and the design keeps only its identifiers, which it says are the collection's names. The longest run shared with the manuscript is a four-word normalisation ("normalised by v_q(q) = 1", at OAI26TSF line 854), forced by the mathematics. Nothing is taken over as it stands (no table, figure or data).

Source independence: 16 passages compared with 2 sources (4 of OAI26TSF, 12 of OAI26lib), none shared; largest share OAI26lib, 12 of 17 locator lines; contents compared with OAI26lib's file tree: independent (no layer maps onto one directory, and the order follows the Needs lines).

Research link: the roadmap fixes the place-as-embedding normalisation, heights, product formulas, the class of place data and adelic sums that the formal proofs of finiteness of Tate–Shafarevich groups (OpenAI, 2026, OAI26TSF and OAI26lib), and of the zeros and rank statements for elliptic curves over ℚ, import; README Summary and the import structure of the library files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (read at commit 25d68c0; unrefereed) carries the product formulas, the class of place data and the adelic sum, and its tensor-geometry manuscript the covering lemma behind 3.8(f); this meets the tests of published and personal mathematics and of importance. Field: algebraic number theory, passes on its own; no cited author matches the pull request's author.

Filed text: 13 sections compared (§§1–13 with the scope, notation, "Why it matters" and sources paragraphs); departures: R01. Checked and not departures: the height of §5(c) is carried as Mathlib's with the collection's formula proved equal; §8(d) is unconditional and §8(e) is given the class, as filed, with 3.8(h) beside it; the items (v)–(vii) the filed text takes from GlobalAndLocalRegisters are carried as the Tau Ceti declarations that state them; the filed citation of RestrictionSpacesOfStationsPartIII §2(c) follows that roadmap's text to its §0.14, where the classical proof of field 2 now stands; the filed citation of RestrictionToSynchronizedIntervalsPartII §8 is not carried, and the design's report says so with the reason, which I confirm (that roadmap is a board target with no design, in no position of the merge order, and statement 8 is proved here in 3.8(g) from statement 7, 3.8(c) and 3.8(i), the route the filed Remark itself gives). The end goal of the filed "Why it matters" is named in the first two sentences of the Summary.

## Not verifiable

- ArithmeticTensorPrices §2.5 is cited for the covering at the threshold `log[K : ℚ] + R_K`. I confirmed that the section states it at that threshold and with those hypotheses; I did not re-prove it. A direct estimate by successive minima gave me only the weaker threshold `log([K:ℚ]/2) + (1/2)·log|disc K|`, and a check on `ℤ[√D]` with elongated boxes was consistent with the stated one; the supplier's route (a transference bound on the dual lattice) is its own to defend.
- Library files not opened: the four the manifest lists as "located only" (RC/Place/Frobenius, Complete, Wild; RC/Analytic/Hartley), cited in 3.8 for the collection's own proofs, on which no statement here rests; and RC/Place.lean, SAV/Twist/Action.lean, SAV/Twist/Basic.lean and RC/EC/Atlas.lean, whose declaration names in the Locators lines of 1.2, 3.5 and 4.10 I did not look up (time, not access).
- The clause of Scope and ownership about what GlobalAndLocalRegisters adds to DeligneWeightsAndPurity (first question above).

## Source issues

- none

## For the human reviewers

- Licence: both sources are machine-written texts in the repository openai/math under Apache-2.0, recorded by the manifest as `author-page`; the 24 restated Lean files carry no copyright line (manifest entries OAI26TSF, OAI26lib).
- Scope rests on maintainers' decision 1 alone: no refereed source states the pad notions, the class of place data or the adelic sum; the classical inputs are cited through Mathlib, Tau Ceti and supplier sections.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c82c94247a84117cb9aec701f4eb3563ab4e13a", "job": "REV-DESIGN-LocalDifferentsThroughEmbeddings", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
