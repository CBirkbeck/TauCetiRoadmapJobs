Verdict: part-ii
Name: LocalDifferentsThroughEmbeddingsPartIII
Base: LocalDifferentsThroughEmbeddings
Owner: none

# Local differents through embeddings, Part III: approximation, rounding and Siegel's lemma in number fields inside ℂ, equivariant functions and traces, fractions of embeddings, places above a prime, and auxiliary Galois fields

This target was filed as board issue #45885. The filed text (`packages/LocalDifferentsThroughEmbeddingsPartIII/filed.md`) is the specification, and the design reads all of it. This brief records the verdict and binds the design to the conventions C1–C9 and the general statements G1–G5 below. The report (`reports/TARGET-LocalDifferentsThroughEmbeddingsPartIII.md`) records the searches, the check of every locator, the recomputed inequalities and the consumer census.

The most important items:
- **This roadmap supersedes EllipticCurveTorsorPointsPartII.** Its Layer 1 (filed §§1–7) is, clause for clause, the matter of the open design job DESIGN-EllipticCurveTorsorPointsPartII (#43349). That job is blocked by an operator hold saying its filed text is being revised. This filing is the revision: the revised filings of EllipticCurveTorsorPoints and its Parts III–V say that the family has no Part II any more and cite this roadmap instead. This target is broader (it adds 1.1(d), 1.5(d)–(e) and Layers 2–3), so it is not merged into that design (Scope, Consolidation). The design job #43349 should be closed as superseded, which is an operator action. C1 keeps its section ids, so that every consumer citation of it carries over unchanged.
- **C1, ids.** Layer k, filed §n → k.n: 1.1–1.7, 2.8–2.9, 3.10–3.12. The designs of EllipticCurveTorsorPoints Parts III–V already cite these ids.
- **C4, Often has a second statement.** The accepted design of EllipticCurveTorsorPoints states the same notion Often at its 3.13(c) ("the notion … of LocalDifferentsThroughEmbeddingsPartIII §8, stated here"). This roadmap owns it (2.8). In the merge order it goes after LocalDifferentsThroughEmbeddingsPartII and before EllipticCurveTorsorPoints (Risks).
- **C5, the one addition.** The addition is to EffectiveBoundsPartII: the discriminant from a ℚ-basis. Its route must not cite this family or PressureLawsAndTaggedPacketsPartIII, because those come later in the merge order than EffectiveBoundsPartII. State it in Mathlib's place normalisation.
- **G1–G5** are the general statements: cost-parametric forms, representative sets, the sharp discriminant bound, the Minkowski forms of Siegel's lemma, and the simultaneous uniformiser for every number field. G1–G4 carry over the binding general statements of the superseded triage, which consumer triages already cite.

## Scope

The roadmap LocalDifferentsThroughEmbeddings has three parts. Each is a board target filed from the same source collection, and none is on main.

| Part | Roadmap | Where it stands | Subject (filed) |
| --- | --- | --- | --- |
| I | LocalDifferentsThroughEmbeddings | content PR #9539 (draft), merge-order position 638 | number fields inside ℂ, ℂ ≅ ℂ_p and transport, places as embeddings, product formulas, divisors, the class of place data, worlds and the adelic sum |
| II | LocalDifferentsThroughEmbeddingsPartII | content PR #9547 (draft), merge-order position 640 | the laws of local differents, inertia orbits, root discriminants, the closed term |
| III | this roadmap | board target #45885 | approximation, rounding and Siegel's lemma; equivariant functions and traces; fractions of embeddings; places above a prime; auxiliary Galois fields |

**Why `part-ii`.** Part III applies Parts I and II and is applied by others; neither earlier part uses it. Every filed section is a statement about number fields inside ℂ, in Part I's normalisation: places are embeddings counted once, sums are divided by the degree, and divisors take real values. Each uses Part I's pads, places, divisors, adelic cost and worlds, and Part II's inertia orbits and laws of local differents. That continues Part I in its own direction of supply. It is not a new roadmap: the Notation is Part I's, cited and not restated.

**Consolidation.** I compared every open target and design on the board by object (report). One real overlap:

- *DESIGN-EllipticCurveTorsorPointsPartII* (#43349, blocked; triage file `packages/EllipticCurveTorsorPointsPartII/target.md`). Its filed §§1–7 are this roadmap's filed §§1–7, with the same clause letters and the same OAI26lib files (ShaFiniteness/Adelic/*). The only differences are that this filing adds 1.1(d) (isometries of pads) and 1.5(d)–(e) (traces and descent), and argues the Minkowski application of 1.7(d) instead of asking DiophantineApproximationAndTranscendence for an addition. Two designs would plan the same theory.
  - The rule merges a narrower target into an open design. This target is the broader one, and the filer has moved the matter here: EllipticCurveTorsorPoints' filed Scope says "The material of Part II … stands in LocalDifferentsThroughEmbeddingsPartIII", and Parts III–V cite this roadmap.
  - So the verdict here is `part-ii`, and job #43349 should be closed in favour of this one.
  - That triage's binding general statements are kept here as G1–G4, with the same ids, because consumer triages cite them: ArcsAndDiscsOnAmbientAbelianVarieties cites its SmallAt, 1.3(c) and 1.6′.

No other overlap; each of the following was checked by object:
- *EllipticCurveTorsorPoints* (design accepted, merge order 641) owns curves, heights, twists and Ш. It consumes 2.8 and states Often itself (C4, Risks).
- *EllipticCurveTorsorPointsPartIII* (design submitted, board PR #47505): its 3.11(e) keeps only the transport of the Green and disc functions along PadIso, and cites 1.1(d) here for the isometry laws. Consumer.
- *EllipticCurveTorsorPointsPartIV* and *PartV* (designs): consumers. Part V carries "cited" restatements of 2.8(c), 2.9, 3.10–3.12 and attributes them here.
- *AbelianTorsorPoints* II–VI, *SmallSectionsOnAmbientAbelianVarieties* III–IV, *ArcsAndDiscsOnAmbientAbelianVarieties* I and III, *TorsionGridTransferMatricesPartIII*, *TateShafarevichFinitenessPartII*, *SwitchActivationAndDetectionPartIV*: consumers. They still cite EllipticCurveTorsorPointsPartII, or EllipticCurveTorsorPointsPartV's old ids, for this matter (Consumers gives the map).
- *SmallSectionsOnAmbientAbelianVarietiesPartIII*: its enlargement adjoins roots of unity of prime-power order to make residue fields wide, and its unramified criterion reads small local differents. Both are statements different from 3.11(b) and 3.12(b).
- *LocalDifferentsThroughEmbeddings* and *its Part II*: base and supplier. Nothing of theirs is restated (C3 names the clauses to cite rather than re-prove).

**What it owns.** Three layers, named by their mathematics, with a closing comparison (filed §13):
- **Layer 1, number fields inside ℂ (1.1–1.7):**
  - representative pads and the modulus divisor;
  - approximation at the representative pads over finitely many primes, with integrality elsewhere and archimedean cost adelicCost K + Σ n_p log p;
  - isometries of pads (PadIso);
  - rounding to integers, and small integers spanning K;
  - scaling to a budget;
  - the root discriminant from a covered spanning family;
  - equivariant functions for any map act : AutC → (X → X), with conjugates, the approximation of equivariant sections, relative traces and descent by traces;
  - scaling in world form;
  - Siegel's lemma with congruences at the places over one prime;
  - the general statements G1–G4.
- **Layer 2, fractions of embeddings and places above a prime (2.8–2.9):** Often(K, r, f) with monotonicity, covering and intersections; VPlace(K, p) with its weights; covering of Galois elements by automorphisms of ℂ; lifts from inertia; Galois elements through a pad.
- **Layer 3, auxiliary Galois fields (3.10–3.12):** roots of X^n − wX − 1 in ℂ and ℂ_p; the simultaneous uniformiser (with G5); extensions unramified over K at p and units opening them; the Galois field with a unit (3.11(b)); integral interpolation through an opening unit; the batch with its ramification budget.
- **Relation to the manuscript** (filed §13): one difference per line, no status.

**Boundaries (cited, never restated).**
- The class of place data, its instance, the small element and approximation at the sharp cost belong to LocalDifferentsThroughEmbeddings 3.8(b), (d), (f), (g).
- Divisors, covering, worlds and the adelic sum belong to its 3.7 and 4.10–4.12.
- Pads, padQ, density and inertia belong to its 2.3–2.4.
- The laws of local differents, stab, idx, rad, rel, K·ur e, clusters, the last break and integral interpolation belong to LocalDifferentsThroughEmbeddingsPartII 1.1–1.3.
- The integral form of weak approximation and uniformisers above p belong to PressureLawsAndTaggedPacketsPartIII 3.6(c), (d), (d′).
- The adelic Minkowski lemma belongs to GlobalFields 3.3 and 4.2, and to ArithmeticTensorPrices 2.3.
- The house body and the covolume of O_K belong to EffectiveBoundsPartII 0.1–0.2 and to Mathlib.
- Minkowski's first theorem belongs to Mathlib.
- Comparisons only: the irreducibility of unit trinomials (IrreducibilityCriteriaAndPrimeDivisors, Layer 4), a different statement from 3.10; and Weil descent (BelyiMaps 11.4).

### Conventions (binding on the design)

- **C1, section ids.** Consumer designs already cite these ids: EllipticCurveTorsorPointsPartIII (1.1(a), 1.1(d), 1.2(b), 1.4(b), 1.5(a), 1.5(d)–(e), 1.6), Part IV (1.1, 1.5, 1.7(d), 2.8) and Part V (2.8, 2.9, 3.10–3.12). Keep them:
  - Layer 1 holds 1.1–1.7, Layer 2 holds 2.8–2.9 and Layer 3 holds 3.10–3.12; the minor id is the filed § number. Filed §13 is the closing section "Relation to the manuscript", not a `### k.n` target.
  - Clause letters stay as filed: 1.1(a)–(d), 1.2(a)–(b), 1.3(a)–(b), 1.4(a)–(b), 1.5(a)–(e), 1.7(a)–(d), 2.8(a)–(c), 2.9(a)–(d), 3.10(a)–(e), 3.11(a)–(c) and 3.12(a)–(b); 1.6 is one statement. The nine statements of LocalDifferentsThroughEmbeddings 3.8(b) keep their numbers.
  - New clauses, with the ids of the superseded triage where it had them:
    - 1.1(a′) (G2); 1.1(e) (G1, the definitions ApproxAt and SmallAt);
    - 1.1(c′), 1.2(a′), 1.2(b′), 1.3(b′), 1.3(c), 1.5(c′), 1.6′ and 1.7(c′) (G1);
    - 1.4(a′)–(b′) (G3); 1.7(d′), (e) and (f) (G4); 3.10(e′) (G5);
    - fallback home of the addition: 1.4(c) (C5).
  - The Conventions say once that "§n(x)" in a citing filing is clause (x) of the section with minor id n, and that the citations of EllipticCurveTorsorPointsPartII and of EllipticCurveTorsorPointsPartV's old ids map as Consumers says.
- **C2, citations of the sources.**
  - The manuscript (M2) is OAI26TSF. Cite it by printed number and page only; printed pages equal page positions (report). The filing locates the manuscript by lines of its LaTeX source; those references are never written. The places it is cited:
    - §2.2 "Discriminant and height estimates for points on a torsor" (p. 20);
    - its paragraph "Choosing small integral coefficients", with Definition 2.8 (Log house), display (2.2), the paragraph on products spanning the field and the paragraph on scaling by one element (all p. 21);
    - §2.9 "A common field for all differences of multiples" (p. 37), with Proposition 2.24(3) (p. 40).
  - The manuscript is a comparison only (the closing section, and the remarks introduced by "the manuscript states"), never a route input.
  - The formal library is OAI26lib (commit 25d68c0). Cite it by file path and declaration name, never by line. The filed Source lines become names; the report checked every name:
    - ShaFiniteness/Adelic: CRT (`padV`, `IsRep`, `exists_rep`, `IsRep.unique`, `adelic_target`), Modulus, Small, Round, Discriminant, World, Sections, Conjugate, Covariant (lemmas `mono`, `mul`, `add`, `sub`, `pow`, `smul`, `conj_map` in namespace `Covariant`) and Entropy;
    - ShaFiniteness/Pad/Iso, Section/Descent, Twist/Approx (`Often` only), Seed/Often, Op/VPlace and Spec/{Events, Lifts, Trinomial, Uniform, Theta, Follow, Closure};
    - ShaAV/Seed/Trace, whose `RelativeTrace` declarations (`conj_mul`, `summand`, `term`, `tr`, `cov`, `recover`) are private: say so;
    - located only: RankCircuits/Place/Complete (`placeAPI`), Frame, Lattice (`realizes`), Uniformizer (`padRadius`), and the module docstring of ShaFiniteness/Section/Discriminant.
  - Write these as the library's names, in plain type, not as Lean names of this roadmap.
  - The local instance `pads` (the closed term of LocalDifferentsThroughEmbeddingsPartII 1.3) is installed in Spec/Theta and Spec/Closure. `placeAPI` is invoked in `adelic_target`, `round_integer` and `exists_budget_scaling`. Name these where the filing does, and cite their owners.
- **C3, citations of the suppliers.** LocalDifferentsThroughEmbeddings (LDTE) is cited at its ids (§§1–2 → 1.1–1.2, §§3–4 → 2.3–2.4, §§5–9 → 3.5–3.9, §§10–12 → 4.10–4.12, clause letters kept). The filed citations map as follows:
  - §1(d) → 1.1(d); §2(b) → 1.2(b); §2(e) → 1.2(e); §3(d) → 2.3(d); §3(f) → 2.3(f); §4(a)–(b) → 2.4(a)–(b);
  - §5(d) → 3.5(d); §6(a) → 3.6(a);
  - "LDTE §6, its addition to GlobalFields §0.4" (the count n_𝔭 = [K_𝔭 : ℚ_p] of embeddings inducing 𝔭) → LDTE 3.5(e), which rests on the GlobalFields section that LDTE adds (its §0.5 on embeddings into an algebraically closed complete field). Cite 3.5(e), not GlobalFields directly, until that addition is on main;
  - "§6, Route" (|x|_𝔭 = ‖w(x)‖^(n_𝔭)) → 3.5(e) and 3.6(c);
  - §7(b)–(c) → 3.7(b)–(c); §8(a) → 3.8(a); §8(d) → 3.8(d); §9(b) → 3.9(b);
  - "§8(b), field 1 and §8 Remark" → 3.8(b) statement 1, which 3.8(g) proves, or directly 3.8(f), since adelicCost K ≥ log[K : ℚ] + R_K + log 2; "inertial at v" → LDTE Conventions;
  - §11 → 4.11 (Over is 4.11(b)); §11(c) → 4.11(c); §12(a)–(b) → 4.12(a)–(b); winf → 4.12(c).

  LocalDifferentsThroughEmbeddingsPartII (LDTE II) is cited at its ids:
  - §1(a) law k → 1.1(a) law k; §1(c) → 1.1(c), with 1.3 for the unconditional form;
  - §2(a)–(l) → 1.2(a)–(l); "idx(K, e) = e_𝔭" → 1.2(b′)(i);
  - the standard reading of 3.11(a) (rel(L, K, e) = 1 exactly when L_w/K_v is unramified) is the classical comparison in the second paragraph of 1.2(c) there. Cite it; do not re-prove it through `Ideal.ramificationIdx_tower`. The filed route may stay as a Remark.

  The other suppliers:
  - PressureLawsAndTaggedPacketsPartIII: §6(c), (d) → 3.6(c), (d); for G5, also 3.6(d′); its Conventions for Unram, diffLog, e_p and ρ_p. `padRadius` is the library's name.
  - PressureLawsAndTaggedPackets (Part I), Conventions, for Arch K, the finite places and R_K. LDTE's Conventions restate R_K as `rootDiscrLog`, and either may be cited.
  - GlobalFields 0.4 (places above p, n_𝔭 = e_𝔭f_𝔭); 3.3 and 4.2 (the Remark of 1.1).
  - EffectiveBoundsPartII 0.1 (the house body and its volume), 0.2 (the covolume of O_K) and 0.5 (comparison at 1.2(b)).
  - ArithmeticTensorPrices 2.3 (G1).
  - Declarations named in routes, all checked at the pins:
    - Mathlib: `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Algebra.discr_of_matrix_vecMul`, `Nat.factorial_le_pow`, `Height.mulHeight`, `NumberField.mulHeight_eq`, `NumberField.canonicalEmbedding.latticeBasis`, `NumberField.canonicalEmbedding.latticeBasis_apply`, `ZLattice.covolume_div_covolume_eq_relIndex'`, `NumberField.mixedEmbedding.covolume_integerLattice`, `NumberField.mixedEmbedding.convexBodyLT_volume`, `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_le_measure`, `Ideal.ramificationIdx_tower`, `Ideal.ramificationIdx_eq_one_iff_of_isSeparable`, `Nat.exists_infinite_primes`, `NumberField.prod_abs_eq_one`;
    - Tau Ceti: `NumberField.abs_discr_le_of_basis_isIntegral` (comparison), `Matrix.norm_det_le_prod_norm_toLp`, `TauCeti.GlobalNumberFields.weakApproximation_denseRange`.
- **C4, direction of supply and merge order.**
  - Suppliers not on main, all earlier in the merge order: LDTE (position 638, content PR #9539), LDTE II (position 640, #9547), PressureLawsAndTaggedPacketsPartIII (position 560, #8415) and PressureLawsAndTaggedPackets (position 62, #7656).
  - Suppliers on main: GlobalFields, EffectiveBoundsPartII, ArithmeticTensorPrices.
  - The filing cites no consumer, and no consumer is a supplier (report). Place this roadmap after LDTE II and before EllipticCurveTorsorPoints (position 641), which consumes 2.8. EllipticCurveTorsorPoints IV–V, the AbelianTorsorPoints parts and the rest of the consumers also come after it.
  - **Often.** 2.8 is the owner. EllipticCurveTorsorPoints 3.13(c) states the same definition (s a finite set of ring maps K → ℂ_p with r·[K : ℚ] ≤ #s and f at every pad restricting into s). The design states 2.8 with exactly that definition, so that EllipticCurveTorsorPoints' next round can replace its 3.13(c) by a citation (Risks).
  - No Needs line names EllipticCurveTorsorPoints, its parts, or any other consumer. The filed remark that no declaration takes the class of laws or of place data as an argument stays as prose.
- **C5, the addition (A1) to EffectiveBoundsPartII, a section after 0.5: the discriminant from a ℚ-basis.**
  - Statement, as filed: for a number field K of degree n and a ℚ-basis b_1, …, b_n of K, log|disc K| ≤ n log n + 2·Σ_v max_i log|b_i|_v, the sum running over the n embeddings into ℂ and, for every prime p, the embeddings into ℂ_p. Equivalently |disc K| ≤ n^n·H(b)², with H(b) = Mathlib `Height.mulHeight` of (b_1, …, b_n) relative to K (`NumberField.mulHeight_eq`).
  - Searched by object (report). No roadmap and neither library bounds disc K by the absolute values of an arbitrary ℚ-basis at all places. Tau Ceti `NumberField.abs_discr_le_of_basis_isIntegral` (|disc K| ≤ |disc b| for an integral ℚ-basis) is the integral case of a different inequality: a comparison and a step, not the statement. So the whole statement is the addition.
  - **Its route may not use LDTE or PressureLawsAndTaggedPacketsPartIII.** EffectiveBoundsPartII is at merge-order position 133. The filed route cites LDTE §6(a) (the local norm) and PressureLawsAndTaggedPacketsPartIII §6(c) (integrality at p). Ask the addition in the height form |disc K| ≤ n^n·H(b)², routed through Mathlib places and adic completions: weak approximation by Tau Ceti `weakApproximation_denseRange`; the local norm formula of GlobalFields 0.4; integrality at p by clearing a denominator prime to p.
  - The embedding form of the filing is then 1.4's translation through LDTE 3.5(e) and 3.6(c), argued here.
  - Check, as filed: K = ℚ(i), b = (1, i) gives log 4 ≤ 2 log 2, with equality (H(b) = 1).
  - **Fallback.** If EffectiveBoundsPartII does not take it, state it here as 1.4(c), before 1.4(a), with the filed route. Never state it twice.
- **C6, words with other meanings.** The Conventions record each homonym once:
  - "representative pad" (1.1(a), G2);
  - "modulus" mod(S, n), a divisor, not the modulus of a ray class or of a Dirichlet character;
  - "equivariant" (the Lean's `Covariant`), not covariant functors; conj_g f, not complex conjugation and not LDTE's conjugate embeddings;
  - "budget", "cost" (adelicCost and "a covers x" are LDTE's);
  - "section": a function X → ℂ, not a theta section;
  - "target": the local targets f(p, e) and t(p, e), not final targets;
  - "house": Mathlib `NumberField.house`, not M2's log house (Definition 2.8), which is its logarithm;
  - "Siegel's lemma" here has congruences, unlike the linear-system forms of Mathlib (`Int.Matrix.exists_ne_zero_int_vec_norm_le`) and of DiophantineApproximationAndTranscendence 2.8. The library file is named Entropy.lean, a name the roadmap does not use;
  - "places above p" (VPlace), not Mathlib's `Ideal.primesOver`; "weight", not the weights of a Galois representation;
  - "covers" in 2.9(b) (g restricts to σ), not "a covers x" of LDTE 3.7(c);
  - "calm" (the Lean's name for unramified over K at p) and "opens";
  - "batch", not the batches of SwitchActivationAndDetection;
  - "root for (n, w)", not a root of unity, and not the unit trinomials of IrreducibilityCriteriaAndPrimeDivisors.
- **C7, statuses.**
  - As filed: 1.1–1.3 and 1.5–1.7 are T1, and 1.4 is T1 given (A1).
  - 2.8 is a definition, with (a)–(c) T1. 2.9(a)–(b) are definitions; the counting and the standard reading of (a), (c) and (d) are T1. 3.10–3.12 are T1.
  - The G clauses are T1, 1.4(a′)–(b′) given (A1).
  - Where the filing says a Lean route "passes through the instance", say so and cite LDTE 3.8(g); no status is conditional on the instance.
  - "The manuscript states" sentences have no status.
- **C8, the acceptance test.** `Suggested.lean` states with `sorry` at least the following:
  - 1.1(c), for a representative set (G2);
  - 1.2(b);
  - 1.3(c) with the definition SmallAt (G1);
  - 1.4(a′);
  - 1.5(e);
  - 1.7(d) and 1.7(e);
  - 2.8(b);
  - 2.9(a), the weights summing to 1 and the mean;
  - 3.10(e′);
  - 3.11(b);
  - 3.12(a).

  The definitions it needs are simple and honest: representative sets, mod(S, n), equivariance and conj_g for any map act, the trace tr_x, Often, VPlace with its weight (a quotient by equality of absolute values, `Nat.card`), roots for (n, w), calm, opens, batch (`IntermediateField.normalClosure` of the compositum), ApproxAt and SmallAt.

  The objects of LDTE and LDTE II (Place, Place.abs, psum, IsDivisor, adelicCost, rootDiscrLog, Unram, diffLog, World, ur, inertia, stab, idx, localDiff, and rad(K, e) = p^(−1/idx(K, e))) are restated in the form their `Suggested.lean` files have them, with the same bodies, as LDTE II's file does for LDTE's. No sorry'd data and no `set_option`. Import only the Mathlib modules used (number fields and their discriminant, heights, `PadicComplex`, geometry of numbers, normal closures) and the Tau Ceti modules whose declarations a statement names.
- **C9, faithfulness checks the design keeps.**
  - 1.1(c): the bound at the representative pads is ≤ p^(−n_p) (not strict), and integrality is asked at every embedding over p ∉ S. 1.7(a): x ∈ O_K, the bound is strict, and the targets have ‖e(f(e))‖ ≤ 1.
  - 1.5(a)–(c): act is any map; conj_1 f = f needs act_1 = id; conj_(gh) = conj_g∘conj_h and the last clause of (a) need act multiplicative. In (c), ω ≥ 0 and B ≥ 0 are hypotheses, dim D enters through log (log 0 = 0), and the third bound holds at every g ∈ AutC.
  - 1.5(d): s_σ = 0 for σ not fixing F, and the trace needs act multiplicative only on automorphisms fixing F.
  - 1.7(d): F is defined on all of K^κ and additive, and its integrality hypothesis is asked only at representative pads and only for tuples with ‖e(a_j)‖ ≤ 1.
  - 1.3 and 1.6: realisation outside S, and equality at places (worlds) with one absolute value, are hypotheses.
  - 2.8 counts ring maps K → ℂ_p with r·[K : ℚ] ≤ #s; r ≤ 0 holds with s empty.
  - 2.9(a) is for any field K, with Nat.card and division in ℝ (junk value 0); positivity and the sum need a number field.
  - 3.10(d): p ∤ n is needed. Check: p = 2, n = 2, w = 0 gives roots ±1 with |1 − (−1)|_2 = 1/2 < 1.
  - 3.11: "calm" includes K ⊆ L, as the Lean's structure does.
  - 3.12: the index set is finite and may be empty.

### General statements (binding)

- **G1, cost-parametric forms** (the superseded triage's G2, with its ids).
  - 1.1(e) defines, for a number field K and a real C:
    - ApproxAt K C: for every divisor a of K with deg a ≥ C and every b : Place K → K that is zero at almost all places and equal at places with one absolute value, some x ∈ K, x ≠ 0, has |x − b(v)|_v ≤ exp a(v) at every place v;
    - SmallAt K C: every divisor a of K with deg a ≥ C covers some x ≠ 0.
  - Facts, each with its route:
    - both are monotone in C, and ApproxAt K C implies SmallAt K C (take b = 0);
    - ApproxAt K C holds for C ≥ log[K : ℚ] + R_K + log 2 (LDTE 3.8(f)), hence for C = adelicCost K.
  - **1.3(c):** SmallAt K C for every C ≥ R_K/2. Route: ArithmeticTensorPrices 2.3 with R_v = a(v)/log 2, as in the route of LDTE 3.8(d). Its threshold, (r₂·log(2/π) + ½·log|disc K|)/[K : ℚ], is at most R_K/2, and deg a is its weighted sum by LDTE 3.5(e). Check: for K = ℚ the bound C ≥ 0 is sharp, because a divisor covering some x ≠ 0 has deg ≥ 0 (LDTE 3.7(c)).
  - The primed clauses are the filed statements with adelicCost K replaced by C, under the hypothesis ApproxAt K C (1.1(c′), 1.2(a′), 1.2(b′), 1.5(c′), 1.7(c′)) or SmallAt K C (1.3(b′), 1.6′).
    - Their routes are the filed routes word for word. The filed routes of 1.1(c), 1.2, 1.5(c) and 1.7(c) use approximation only through statement 1 at a divisor of degree adelicCost K. Those of 1.3(b) and 1.6 use only the small element at a divisor of degree at least adelicCost K.
    - The induction of 1.2(b′) needs only B = exp C > 0 (5/2 ≤ e).
  - The filed statements stay final targets as filed.
- **G2, representative sets** (the superseded triage's G3).
  - A *representative set* over K at p is a set R of pads at p that contains exactly one pad with each absolute value padV_K(e).
  - **1.1(a′):** such sets exist (a choice made in a proof); each pad e has a unique d ∈ R with padV_K(d) = padV_K(e); and the collection's IsRep is membership in one of them.
  - 1.1(c), 1.5(c), 1.7(a)–(b), (d) and 3.10(e) are stated for an arbitrary representative set; their routes never use which pad was chosen. The filed statements are the instances at the collection's set.
- **G3, the sharp discriminant bound** (the superseded triage's G4).
  - **1.4(a′):** under the hypotheses of 1.4(a), rdLog K ≤ 2·deg a + log n. Route: a ℚ-basis among the covered elements gives Σ_v max_i log|b_i|_v ≤ Σ_v a(v) = n·deg a; then divide (A1) by n.
  - **1.4(b′):** under those of 1.4(b), rdLog K ≤ 2·asum f + log n, by the filed route of (b).
  - Check: K = ℚ(i) and a = 0 (covering 1 and i) give rdLog K = log 2 = the bound.
  - 1.4(a)–(b) stay as filed, with the Lean's 2(deg a + log n).
- **G4, Siegel's lemma in its Minkowski forms.** The filing argues these in the route of 1.7(d) and its line of needs; here they become clauses, all argued here.
  - **1.7(e), lattice form:** let K be a number field of degree n with r₂ complex places, κ a finite nonempty set and Λ ⊆ O_K^κ a subgroup of index N < ∞. Some a ∈ Λ, a ≠ 0, has |σ(a_j)| ≤ t = ((2/π)^(r₂)·|disc K|^(1/2))^(1/n)·N^(1/(n·#κ)) for every j and σ.
    - Route: Λ has covolume N·(2^(−r₂)|disc K|^(1/2))^(#κ) (`covolume_integerLattice`, `covolume_div_covolume_eq_relIndex'`; EffectiveBoundsPartII 0.2). The product of house bodies of radius t has volume (2^(r₁)π^(r₂)t^n)^(#κ) (EffectiveBoundsPartII 0.1), exactly 2^(n·#κ) times that covolume. Apply Mathlib's first convex-body theorem.
    - Check: K = ℚ, Λ = 2ℤ gives t = 2, attained by ±2.
  - **1.7(f), box form:** for a ℚ-basis of algebraic integers b_i with every |σ(b_i)| ≤ B, and an integer M ≥ 1 with N < M^(n·#κ), some a ∈ Λ, a ≠ 0, has |σ(a_j)| ≤ n(M − 1)B. Check: K = ℚ, Λ = 2ℤ, b = (1), M = 3 gives the bound 2, attained.
  - **1.7(d′):** under the hypotheses of 1.7(d), some a ∈ O_K^κ, a ≠ 0, has every a_j covered by arch(m log p + R_K/2) and ‖e(F(a, i, e))‖ ≤ p^(−k) at all i and representative pads.
    - Route: the filed one (index of Λ at most p^(k·n·#ι) < p^(m·n·#κ), then 1.7(e)).
    - This is sharper than 1.7(d), which follows from it because 0 ≤ R_K ≤ adelicCost K.
- **G5, the simultaneous uniformiser for every number field.** The filed 3.10(e) asks K Galois.
  - **3.10(e′):** for every number field K ∈ Amb and every finite set S of primes, there are w ∈ K and C with:
    - |e(w)| ≤ 1 at every pad;
    - |e(w)| = rad(K, e) at every pad e at every p ∈ S;
    - |g(w)| ≤ C for every g ∈ AutC.
  - Route: as filed, with PressureLawsAndTaggedPacketsPartIII 3.6(d′) in place of 3.6(d). That supplies an element of valuation 1 at every prime above p, so |v(π)| = p^(−1/e(𝔭_v)). LDTE II 1.2(b′)(i) gives rad(K, e) = p^(−1/e_𝔭). Pads with one absolute value on K have one prime (LDTE 3.9(b)), so the transport to a representative pad keeps rad.
  - For K Galois, e_𝔭 = e_p and rad = ρ_p, which is the filed (e). Check: K = ℚ(2^(1/3)), p = 2 (totally ramified, rad = 2^(−1/3)), w = 2^(1/3).

## Final targets

Each target keeps its filed number and letter (C1). Locators are into OAI26lib by file and declaration (C2); statuses are as in C7. "Representative" refers to any representative set (G2).

**Layer 1: number fields inside ℂ.**
- **1.1**, representative pads, the modulus, adelic approximation and isometries of pads.
  - (a) padV_K(e) = ‖e(·)‖ on K. Every pad has a representative with the same absolute value on K, and two representatives with one absolute value are equal. Standard reading: one embedding K → ℂ_p per place of K above p, and every place arises.
  - (b) mod(S, n) = Σ_(p∈S) n_p·(arch(log p) − prin p), of degree Σ n_p log p. Its value is 0 at the archimedean places, n_p log p at the places over p ∈ S, and 0 over p ∉ S.
  - (c) Let K ∈ Amb be a number field, S a finite set of primes, n : primes → ℕ, and targets f(p, e) ∈ K·padQ e at the representative pads e over p ∈ S. Some x ∈ K has ‖e(x − f(p, e))‖ ≤ p^(−n_p) at those pads, ‖v(x)‖ ≤ 1 at every v ∈ FinEmb(K, p) for p ∉ S, and |σ(x)| ≤ exp(adelicCost K + Σ_S n_p log p) for every σ ∈ Arch K.
  - (d) For PadIso(e, d, g): PadIso(d, e, g⁻¹) holds; g(padQ e) = padQ d, and g(K·padQ e) = K·padQ d when g fixes K; every pad is PadIso-related to a representative pad over K by some g fixing K.
  - T1. Lean: Adelic/CRT, Adelic/Modulus, Pad/Iso. New clauses: 1.1(a′), 1.1(c′), 1.1(e).
- **1.2**, rounding and small integers: (a) every x ∈ K is within exp(adelicCost K) of an algebraic integer at every σ; (b) the integers covered by arch(adelicCost K + 1) span K over ℚ. T1. Lean: Adelic/Small (`round_integer`, `small_span`). New: 1.2(a′)–(b′).
- **1.3**, scaling to a budget. Let f : Place K → ℝ have finite support, be equal at places with one absolute value, and be realised outside S.
  - (a) There is a divisor D ≥ f with deg D ≤ psum f + Σ_S log p.
  - (b) Some x ≠ 0 has ‖v(x)‖·exp f(v) ≤ 1 at every finite place and |σ(x)|·exp f(σ) ≤ exp(adelicCost K + psum f + Σ_S log p).
  - T1; the route of (b) is without the class, through LDTE 3.8(d). Lean: Adelic/Round. New: 1.3(b′), 1.3(c).
- **1.4**, the root discriminant from a covered spanning family: (a) if the elements covered by a divisor a span K over ℚ, then rdLog K ≤ 2(deg a + log n); (b) the world form, with asum f. T1 given (A1). Lean: Adelic/Discriminant (`exists_basis_subset`, `discr_tuple`), Adelic/World (`discr_bound`). New: 1.4(a′)–(b′); fallback 1.4(c).
- **1.5**, equivariant functions, sections and traces, for any map act : AutC → (X → X).
  - (a) Equivariance over K, the conjugates conj_g with their laws, and the closure properties.
  - (b) With a basis of D equivariant over K, Σ c_ib_i is equivariant over K iff every c_i ∈ K.
  - (c) Approximation of equivariant sections at representative pads, with the three filed bounds.
  - (d) Relative traces tr_x f for F ⊆ K, independent of the lifts and equivariant over F when act is multiplicative on the automorphisms fixing F.
  - (e) Descent by traces over a ℚ-spanning set U ⊆ K.
  - T1. Lean: Adelic/Sections, Adelic/Conjugate, Adelic/Covariant, Section/Descent, ShaAV/Seed/Trace. New: 1.5(c′).
- **1.6**, scaling in world form: for f field-finite, equal at worlds with one absolute value on K and realised outside S, some x ≠ 0 has |x|_w ≤ exp(winf(adelicCost K + asum f + Σ_S log p)(w) − f(w)) at every world w. T1, through 1.3(b) without the class. Lean: Adelic/World (`exists_scaling`). New: 1.6′.
- **1.7**, Siegel's lemma with congruences, for K ∈ Amb of degree n and a prime p.
  - (a) Integral approximation at the representative pads over p.
  - (b) A collision when p^(k·n·#ι) < #α.
  - (c) An injective box of integers covered by arch(log M + adelicCost K + 1 + log n).
  - (d) For additive F with integral local values and k·#ι < m·#κ: a nonzero a ∈ K^κ covered by arch(m log p + adelicCost K + 1 + log n + log 2) with ‖e(F(a, i, e))‖ ≤ p^(−k).
  - T1; the route of (d) is without the class. Lean: Adelic/Entropy (`approx_int`, `local_collision`, `coefficient_box`, `local_samples`). New: 1.7(c′), (d′), (e), (f).

**Layer 2: fractions of embeddings and places above a prime.**
- **2.8**, fractions of embeddings: Often(K, r, f) (definition); (a) monotonicity and passage to L ⊇ K; (b) covering; (c) intersections. (a)–(c) T1. Lean: Twist/Approx (`Often`), Seed/Often, Spec/Events (`both`, `every`).
- **2.9**, places above a prime and lifts from inertia.
  - (a) VPlace(K, p) with mk, rep and weights; for a number field, finite, nonempty, with positive weights summing to 1 and the mean formula; standard reading: the places above p, with weight [K_𝔭 : ℚ_p]/[K : ℚ].
  - (b) Covering of σ ∈ Gal(K/ℚ) by g ∈ AutC, and above(σ).
  - (c) Lifts from inertia, with g(τ) fixing K·ur e.
  - (d) Often through the Galois group.
  - Definitions, and T1. Lean: Op/VPlace, Spec/Lifts (without its two lemmas on twists and points of a curve), Spec/Events (`branches`).

**Layer 3: auxiliary Galois fields.**
- **3.10**, roots for (n, w), x^n = wx + 1, and the simultaneous uniformiser.
  - (a)–(d) The laws of roots.
  - (e) For K Galois and S finite: w ∈ K with |e(w)| ≤ 1 at every pad, |e(w)| = ρ_p at every pad over p ∈ S, and |g(w)| ≤ C for all g ∈ AutC; also rad(K, e) = ρ_p.
  - T1. Lean: Spec/Trinomial, Spec/Uniform (`rad_eq`, `simultaneous`). New: 3.10(e′).
- **3.11**, extensions unramified over K at p (calm) and opening units.
  - (a) The standard reading, and invariance of rad, opening, Unram and the bound on diffLog.
  - (b) For K Galois and S finite: L ⊇ K Galois and θ ∈ L with |e(θ)| = 1 at every pad, |g(θ)| ≤ e, and L calm over K and θ opening L at every p ∈ S.
  - (c) Integral interpolation through an opening unit.
  - T1. Lean: Spec/Theta, Spec/Follow.
- **3.12**, the batch hull(F ⊔ ⨆_i L_i): (a) diffLog(batch, q) ≤ 2r when r bounds the local differents of F and every L_i at q; (b) unramified at q when F and every L_i are. T1. Lean: Spec/Closure.

**Headlines of this part.** None of these is filed as a family headline. The family's headlines are in Parts I and II. For the acceptance test (C8) the headlines are 1.1(c), 1.4(a′), 1.5(e), 1.7(d), 2.8(b), 3.11(b) and 3.12(a), the statements the consumers use most.

## Suppliers

On main:
- **GlobalFields**: 0.4 (places above a prime, n_𝔭 = e_𝔭f_𝔭; the standard readings of 1.1(a) and 2.9(a)); 3.3 and 4.2 (comparison in the Remark of 1.1). It is also the host of LDTE's own addition (its §0.5, the count of embeddings), cited through LDTE 3.5(e).
- **EffectiveBoundsPartII**: 0.1 (house body), 0.2 (covolume), 0.5 (comparison at 1.2(b)); host of the addition (A1) (C5). Open PR #6810 changes that roadmap but drops none of these ids (`roadmaps overlaps`).
- **ArithmeticTensorPrices**: 2.3 (1.3(c)). The open PRs that change it drop none of its ids.
- **BelyiMaps** 11.4: comparison at 1.5(e) only.

Open, earlier in the merge order (C4):
- **LocalDifferentsThroughEmbeddings** (Part I; merge order 638; content PR #9539):
  - the Notation (Amb, AutC, "g fixes K", alg, pads, padQ, padAlg, ur, inertia, Arch K, FinEmb);
  - 1.1(d), 1.2(b), 1.2(e), 2.3(d), 2.3(f), 2.4(a)–(b);
  - 3.5(d)–(e), 3.6(a), (c), 3.7(b)–(c);
  - 3.8(a), (b) statements 1–2, (d), (f), (g), 3.9(b);
  - 4.11(b)–(c), 4.12(a)–(c).
- **LocalDifferentsThroughEmbeddingsPartII** (merge order 640; content PR #9547): 1.1(a) laws 2, 3, 4, 8, 9 and 10; 1.1(c) and 1.3; 1.2 Notation (stab, idx, rad, rel), 1.2(a), (b), (b′)(i), (c) with its classical comparison, (f), (h), (i), (k).
- **PressureLawsAndTaggedPacketsPartIII** (merge order 560; content PR #8415): Conventions (Unram, diffLog, e_p, ρ_p); 3.6(c), (d), (d′).
- **PressureLawsAndTaggedPackets** (merge order 62; content PR #7656): Conventions (Arch K, finite places, R_K).

Mathlib and Tau Ceti (pinned): the declarations of C3.

Additions requested: one, (A1) to EffectiveBoundsPartII after 0.5, in the height form (C5), with its fallback here.

Not suppliers: EllipticCurveTorsorPoints and its parts, AbelianTorsorPoints, SmallSectionsOnAmbientAbelianVarieties and the other consumers below; EllipticCurveEnvironments, which is reached only through LDTE 4.10; DiophantineApproximationAndTranscendence, which the superseded triage asked for an addition that this filing no longer needs (comparison of "Siegel's lemma" only, C6).

## Consumers

The designs cite this roadmap at the ids of C1:
- **EllipticCurveTorsorPoints** (design accepted): 2.8, through its 3.13(c), which today restates it (C4).
- **EllipticCurveTorsorPointsPartIII** (design submitted, board PR #47505): 1.1(a), 1.1(d), 1.2(b), 1.4(b), 1.5(a), 1.5(d)–(e), 1.6.
- **EllipticCurveTorsorPointsPartIV** (design): 1.1, 1.5 (a)–(c), 1.7(d), 2.8.
- **EllipticCurveTorsorPointsPartV** (design): 2.8, 2.9, 3.10–3.12; it compares the closing section's item (iv).

Triages that still cite EllipticCurveTorsorPointsPartII (map: its k.n(x) is k.n(x) here, its G2 is G1 here, its 1.3(c) and 1.6′ are 1.3(c) and 1.6′ here, its 1.7(e) is 1.7(e)):
- **AbelianTorsorPointsPartII**: 1.5(a).
- **AbelianTorsorPointsPartIII**: 1.1(a).
- **AbelianTorsorPointsPartIV**: 1.1(a), 1.2(b), 1.5(a)–(b), 1.7(d).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII**: 1.1(a), 1.2(b), 1.4(b); Often (2.8), which it attributes to EllipticCurveTorsorPoints 3.13(c) and EllipticCurveTorsorPointsPartIV §8(b).
- **SmallSectionsOnAmbientAbelianVarietiesPartIV**: 1.1(a), 1.2(b), 1.5, 1.5(a), 1.5(c). Its Conventions item (c) asks for 1.5(a) worded for any map act, which this filing does; its weighted descent stays its own and cites 1.5(d)–(e).
- **ArcsAndDiscsOnAmbientAbelianVarieties**: 1.3, 1.3(c), 1.6, 1.6′, SmallAt (1.1(e)).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII**: the homonym "budget" only.
- **TorsionGridTransferMatricesPartIII**: 1.1(a), 1.1(c).

Triages and filings that cite other family roadmaps for matter now here. The map: EllipticCurveTorsorPointsPartV 1.3(a) → 2.9(a), 3.8 → 3.10, 3.9 → 3.11, 3.10 → 3.12, 3.14(a) → 2.9(c), and 4.19(a)–(b) → 2.8(c), 2.9(d). Its 4.16(d) is its own elliptic interpolation and stays there; the integral interpolation under it is 3.11(c). Also: EllipticCurveTorsorPointsPartIV's old 1.8(a) (the laws of Often) → 2.8(a)–(b); EllipticCurveTorsorPointsPartIII 3.11(e), its clauses on pads alone → 1.1(d); EllipticCurveTorsorPoints 3.13(c) → 2.8.
- **AbelianTorsorPointsPartV**: Often and its monotonicity, representative pads and PadIso (2.8, 2.8(a), 1.1(a), 1.1(d)).
- **AbelianTorsorPointsPartVI**: Often, VPlace, covering and lifts, calm, opens and the batch (2.8, 2.9(a)–(c), 3.11, 3.12).
- **TateShafarevichFinitenessPartII**: VPlace(K, p) with its weights (2.9(a)).
- **SwitchActivationAndDetectionPartIV**: VPlace(K, p) in its action data (2.9(a)).

Through these, the family's end goal TateShafarevichFiniteness (on main) consumes it. No roadmap on main or in an open roadmap pull request names this roadmap (report).

## Sources

- **OAI26TSF**: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, at commit 25d68c0 of the authors' repository openai/math (Apache-2.0; machine-written, not refereed). Recorded in `sources.toml` as author-page, certified; printed pages equal page positions. Locators: §2.2 (p. 20); Definition 2.8, display (2.2) and the paragraphs on small integral coefficients, on products spanning the field and on scaling by one element (p. 21); §2.9 (p. 37) with Proposition 2.24(3) (p. 40). Comparison only.
- **OAI26lib**: the formal library in the same repository, lean/OAI (Apache-2.0, lean/LICENSE; machine-written). Recorded as author-page, certified, keyed by ShaFiniteness/Adelic/CRT.lean. The report read the 27 further files listed in C2 at the same commit, and every declaration the filing names is in the file it names. Text only; nothing was built.
- Roadmaps, Mathlib and Tau Ceti, cited by id and declaration (C3).
- No text is missing: `needs-references.toml` is not written.

## Risks

- **A second design of the same layer.** If job #43349 (DESIGN-EllipticCurveTorsorPointsPartII) is not closed, two designs plan Layer 1. The operator's hold on it ("the filed text … is being revised") is answered by this filing. C1 keeps the ids, so closing it breaks no citation.
- **Two owners of Often.** EllipticCurveTorsorPoints' accepted design owns Often in its 3.13(c). It sits at merge-order position 641, and this roadmap must be placed before it (C4). Until EllipticCurveTorsorPoints' next round cites 2.8, the notion is stated twice, with the same definition.
- **The addition's route.** If EffectiveBoundsPartII takes (A1) with the filed route, it acquires an upward dependency on LDTE and PressureLawsAndTaggedPacketsPartIII (C5). The design must ask it in the height form, or use the fallback 1.4(c).
- **Suppliers not yet on main.** LDTE, LDTE II, PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPackets are draft content PRs. LDTE's own addition to GlobalFields (the count of embeddings above a place), on which the standard readings of 1.1(a) and 2.9(a) rest through LDTE 3.5(e), is not on main either. The ids cited here were checked in the board packages of these roadmaps. For LDTE and LDTE II those packages have the same section headings as the content-PR heads (report). A renumbering there would move the citations.
- **Consumers cite superseded ids.** Twelve consumer triages and filings cite EllipticCurveTorsorPointsPartII, or old ids of EllipticCurveTorsorPoints Parts III–V, for matter now here. Consumers gives the maps; their own rounds must re-point the citations.
- **Sources.** Both texts are machine-written and unrefereed, but neither is a route input: the manuscript is a comparison, and the library supplies locators and routes that the roadmap re-argues. No paywalled or unreadable text is needed.
- **Foundations.** None far above the library. Weak approximation, Minkowski's theorem, discriminants, normal closures, ramification indices and heights are in Mathlib and Tau Ceti. The deep inputs (the class of place data, the laws of local differents) are theorems of the two earlier parts.
