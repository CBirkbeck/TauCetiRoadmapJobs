Verdict: part-ii
Name: EllipticCurveTorsorPointsPartII
Base: EllipticCurveTorsorPoints
Owner: none

# Elliptic curve torsor points, Part II: approximation and rounding in number fields inside ℂ, small integers spanning the field, scaling to a budget, the root discriminant from a covered spanning family, covariant sections, and Siegel's lemma with congruences

Filed as board issue #42644. The filed text (`packages/EllipticCurveTorsorPointsPartII/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general statements G1–G5 below. The report
(`reports/TARGET-EllipticCurveTorsorPointsPartII.md`) records the searches, the check of every filed
locator against the formal library, the recomputed inequalities and the consumer census.

The most important items:
- **G1.** The instance of the class of place data, on which the filed statuses of §§1, 2, 5 and 7
  wait ("T1 given the instance"), is a theorem of LocalDifferentsThroughEmbeddings (its G1, new
  3.8(g)). Cite it there. The statuses become T1 without condition.
- **G2.** Every statement whose route uses only the approximation field (or only the small element)
  holds at every cost at which approximation (or the small element) holds. State those forms beside
  the filed ones. Their instances are the filed cost adelicCost K and the sharp cost
  log[K : ℚ] + R_K + log 2 of LocalDifferentsThroughEmbeddings 3.8(f). The small element holds at every
  cost above R_K/2 (new 1.3(c)).
- **G4.** The filed addition (A1) gives rdLog K ≤ 2 deg a + log n, sharper than the Lean's
  2(deg a + log n). State it beside the filed form (1.4(a′), (b′)).
- **C4.** Part II uses Part I only through §5(c) (density). It is supplied by
  LocalDifferentsThroughEmbeddings (open design), PressureLawsAndTaggedPacketsPartIII (open design),
  PressureLawsAndTaggedPackets Part I (open pull request #7656) and four roadmaps on main. It uses
  neither LocalDifferentsThroughEmbeddingsPartII nor Parts III–V.

## Scope

This is Part II of the five-part roadmap whose Part I is EllipticCurveTorsorPoints. Every part is a
board target filed from the same source collection; none has a triage file yet except this one.

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | EllipticCurveTorsorPoints | #42643 (claimed) | heights and twists on an elliptic curve over ℚ, Ш inside classes of twists, finiteness of classes of bounded period |
| II | this roadmap | #42644 | approximation and rounding in number fields, scaling to a budget, the root discriminant from a covered spanning family, covariant sections, Siegel's lemma with congruences |
| III | EllipticCurveTorsorPointsPartIII | #42645 | sections of theta bundles as functions on points, the total height of their zeros, small spanning sections, root discriminants from sections |
| IV | EllipticCurveTorsorPointsPartIV | #42646 | two prescribed reductions on an elliptic curve over ℚ |
| V | EllipticCurveTorsorPointsPartV | #42647 | one Galois field for all requests, the reduction of finite Ш over ℚ to seeds |

**Why `part-ii`.** The filer split the family where its dependencies split it. Part II is the
number-field arithmetic that Parts III–V use between Part I's objects and their constructions. It
uses Part I once (§5(c), the density of K in K·padQ e under a pad), and Part I's filing names Part II
only in the list of parts. So Part II continues Part I in the family's single direction of supply.
Part II is not a merge into Part I: Part I is seventeen sections on elliptic curves and twists, and
nothing in this part mentions a curve.

**What it owns.** One layer, "number fields inside ℂ" (filed §§1–7), with a closing comparison
(filed §8). For a number field K inside ℂ, in the collection's normalisation (places are
embeddings, sums over places are divided by the degree, divisors take real values):
- *Approximation at finitely many places* (filed §1): representative pads, the modulus divisor
  mod(S, n), and approximation of targets at the representative pads over finitely many primes, with
  integrality elsewhere and archimedean cost adelicCost K + Σ_(p∈S) n_p log p.
- *Rounding and small integers* (filed §2): rounding to an algebraic integer within exp(adelicCost K)
  at every embedding; the integers covered by arch(adelicCost K + 1) span K over ℚ.
- *Scaling to a budget* (filed §3): rounding a budget up to a divisor at a cost Σ_S log p, and a
  nonzero x that scales the budget to 1 at finite places.
- *The root discriminant from a covered spanning family* (filed §4), in place form and in world form.
- *Covariant functions and the approximation of sections* (filed §5) for a set with an action of
  Aut(ℂ).
- *Scaling in world form* (filed §6).
- *Siegel's lemma with congruences* (filed §7): integral approximation at the representative pads
  over one prime, local collisions, an injective box, and a nonzero small tuple meeting additive
  congruence conditions at p.
- The general statements G2–G5 (new clauses 1.1(c′), 1.2(a′)–(b′), 1.3(b′)–(c), 1.4(a′)–(b′),
  1.5(c′), 1.6′, 1.7(c′)–(e)).

**Boundaries.**
- **Not here: the class of place data, divisors, worlds and the adelic sum.** They are
  LocalDifferentsThroughEmbeddings 3.5–3.8 and 4.10–4.12, cited, never restated. In particular the
  instance of the class (its 3.8(g), G1) and the small element without class (its 3.8(d′)) are cited
  there.
- **Not here: the laws of local differents.** No declaration of the restated files takes the class
  of LocalDifferentsThroughEmbeddingsPartII §1. That roadmap is named in prose only, never on a
  *Needs:* line.
- **Not here: the theory these statements specialise.** Weak approximation, the adelic Minkowski
  lemma with its constant and strong approximation (GlobalFields 0.2, 3.3, 4.2); the fixed-field and
  relative-field Siegel constructions (DiophantineApproximationAndTranscendence 2.8); the house body,
  the discriminant covolume and short integral bases (EffectiveBoundsPartII 0.1, 0.2, 0.5);
  Hadamard's inequality (SuccessiveMinima 0.1, in Tau Ceti); integral weak approximation at p
  (PressureLawsAndTaggedPacketsPartIII 3.6(c)). They are cited.
- **Two additions are asked of suppliers on main** (C5): the discriminant from a ℚ-basis
  (EffectiveBoundsPartII, a section after 0.5) and Siegel's lemma for subgroups of finite index, box
  form (DiophantineApproximationAndTranscendence 2.8).

**Consolidation.** Every open target and design on the board was compared by object (report). No
merge:
- *EllipticCurveTorsorPoints* (#42643, Part I) owns curves, heights, twists and Ш. Its §5(c) is the
  density lemma this part uses. It is the base.
- *LocalDifferentsThroughEmbeddings* (#43302) owns the class of place data, its approximation field
  at the cost adelicCost K (3.8(b)), the sharp cost (3.8(f)) and the small element (3.8(d), (d′)).
  This part derives from them statements that LDTE does not make: approximation with a modulus at
  representative pads, rounding, spanning, scaling with rounding at S, the discriminant bound,
  covariant sections and Siegel with congruences. The one overlap is the filed class-free route of
  §3(b), which re-derives LDTE's 3.8(d′); C3 makes the design cite it.
- *LocalDifferentsThroughEmbeddingsPartII* (#43317) states the laws of local differents and root
  discriminants through local differents. Filed §4 bounds rdLog K by a spanning family instead; the
  two meet in no statement.
- *RestrictionToSynchronizedIntervalsPartII* (#43244) states Serre's root-discriminant bound for
  Galois K (its 3.8(f)), a different bound.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741), *ArcsAndDiscsOnAmbientAbelianVarieties*
  (#42717) and EllipticCurveTorsorPoints Parts III–V cite this part: consumers.
- *RestrictionToSynchronizedIntervalsPartVI*'s triage notes this part as a neighbour (rounding with
  an adelic cost against lifting residue classes from a kit): different statements.

### Conventions (binding on the design)

- **C1, section ids.** Five open targets cite this part by its filed numbers (Consumers). Keep them:
  - Layer 1: 1.1–1.7, the minor id being the filed § number. Filed §8 is a closing subsection,
    "Relation to the manuscript", not a `### k.n` target.
  - Clause letters stay as filed: 1.1(a)–(c), 1.2(a)–(b), 1.3(a)–(b), 1.4(a)–(b), 1.5(a)–(c),
    1.7(a)–(d). Filed §6 is one statement, 1.6.
  - New clauses: primes for the G2 and G4 forms (1.1(c′), 1.2(a′), 1.2(b′), 1.3(b′), 1.4(a′), 1.4(b′),
    1.5(c′), 1.6′, 1.7(c′), 1.7(d′)); 1.3(c) (G2); 1.7(e) (G5). Fallback clauses of C5: 1.4(c),
    1.7(f).
  - The Conventions say once that "§n(x)" in a citing filing is clause (x) of the section with minor
    id n, and give the table.
  - Notation names stay: representative pad, mod(S, n), covariant, conj_g, ApproxAt, SmallAt (G2).
- **C2, citations of the sources.**
  - M2 is OAI26TSF. Cite it by printed numbers and pages only, checked against the PDF (report): §2.2
    "Discriminant and height estimates for points on a torsor" (p. 20); its paragraph "Choosing small
    integral coefficients", with Definition 2.8 "Log house" and display (2.2) (p. 21); the paragraph
    on scaling by one element of the field (p. 21). It is a comparison only (the closing subsection
    and the remarks introduced by "the manuscript states"), never a route input.
  - The formal library is OAI26lib. Cite it by file path and declaration name, never by line. The
    filed ranges become names:
    - ShaFiniteness/Adelic/CRT.lean: `padV`, `IsRep`, `exists_rep`, `IsRep.unique`,
      `adelic_target`;
    - Adelic/Modulus.lean: `modulus`, `modulus_deg`, `modulus_arch`, `modulus_fin`;
    - Adelic/Small.lean: `round_integer`, `small_span`;
    - Adelic/Round.lean: `exists_budget_divisor`, `exists_budget_scaling`;
    - Adelic/Discriminant.lean: `exists_basis_subset`, `discr_tuple`;
    - Adelic/World.lean: `discr_bound`, `exists_scaling`;
    - Adelic/Sections.lean: `subspace_basis_subset`, `Covariant`, `basis_eval`, `covariant_iff`,
      `basis_bound_fin`, `basis_bound_arch`, `section_target`;
    - Adelic/Conjugate.lean: `conjFn`, `conjFn_one`, `conjFn_mul`, `conjFn_smul`, `conjFn_sum`,
      `covariant_iff_conj`, `Covariant.conj`;
    - Adelic/Covariant.lean: the closure lemmas `mono`, `mul`, `add`, `sub`, `pow`, `smul`,
      `conj_map` on `Covariant`;
    - Adelic/Entropy.lean: `approx_int`, `local_collision`, `coefficient_box`, `local_samples`;
    - located only: RankCircuits/Place/Complete.lean (`AdFrame.approx`, the instance `placeAPI`),
      RankCircuits/Place/Lattice.lean (`realizes`), ShaFiniteness/Section/Discriminant.lean (its
      module docstring).
  - The instance `placeAPI` is invoked in `adelic_target`, `round_integer` and
    `exists_budget_scaling`. Name it at every statement whose route passes through it, as filed,
    and cite its owner (G1).
- **C3, citations of the suppliers.** LocalDifferentsThroughEmbeddings (LDTE) keeps the filed numbers
  under its own C1. The filed citations map as follows:
  - LDTE §1(d) → 1.1(d); §2(b) → 1.2(b); §3, §3(d) → 2.3, 2.3(d); §5, §5(d) → 3.5, 3.5(d); §7,
    §7(b) → 3.7, 3.7(b); §8(a), (b) field 1, (d) → 3.8(a), 3.8(b) field 1, 3.8(d); the instance →
    3.8(g) (G1); §11 → 4.11; §12(a)–(c) → 4.12(a)–(c).
  - "LDTE §6, its addition (A1)" in filed §3: (A1) is an addition to GlobalFields 0.4 (LDTE's C5),
    with LDTE 3.6 as its fallback home. Cite it where it stands when the design is written.
  - The class-free route of filed §3(b) re-derives LDTE 3.8(d′) (the small element without class).
    Cite 3.8(d′) for it. Keep the filed route through GlobalFields 4.2 only for the sharper cost of
    1.3(c) (G2), which LDTE does not state.
  - PressureLawsAndTaggedPacketsPartIII §6(c) → 3.6(c) (integral weak approximation at p).
  - PressureLawsAndTaggedPackets (Part I), Notation and conventions, for R_K (= rdLog K).
  - Part I §5(c): cite it by the id Part I's design gives it (the family's rule makes it 2.5(c) if
    Part I's layers are as filed).
  - Declarations to name in routes (all checked at the pins):
    - Tau Ceti `NumberField.abs_discr_le_of_basis_isIntegral` (the integral case of (A1), comparison);
      `OrthonormalBasis.norm_det_le_prod_norm` and `Matrix.norm_det_le_prod_norm_toLp` (Hadamard's
      inequality, the SuccessiveMinima 0.1 statement, for (A1));
    - Mathlib `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Nat.factorial_le_pow`,
      `Matrix.det_le` (the Lean's weaker route), `Algebra.norm_eq_prod_embeddings`,
      `NumberField.prod_abs_eq_one` (the product formula for c ∈ ℚ^×), `Module.Basis.ofSpan`
      (a basis inside a spanning set), `Fintype.exists_ne_map_eq_of_card_lt` (pigeonhole),
      `AddSubgroup.index_ker`, `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_le_measure`,
      `NumberField.mixedEmbedding.covolume_integerLattice`,
      `NumberField.mixedEmbedding.convexBodyLT_volume` (G5).
- **C4, direction of supply.**
  - Suppliers not on main: LDTE (open design #43302), PressureLawsAndTaggedPacketsPartIII (open
    design #42514), PressureLawsAndTaggedPackets Part I (open pull request #7656) and Part I of this
    roadmap (claimed target #42643). All precede this roadmap in the merge order. None of them cites
    this part (report), so no cycle arises.
  - Suppliers on main: GlobalFields, DiophantineApproximationAndTranscendence, EffectiveBoundsPartII,
    SuccessiveMinima; the two additions of C5 land in the last-but-one and the third.
  - No *Needs:* line names LocalDifferentsThroughEmbeddingsPartII, Parts III–V or any consumer. The
    filed remark that LDTE II §1 is not used stays as prose.
  - Comparisons stay in Remark or Classification lines: EffectiveBoundsPartII 0.5 (house ≤ δ_K²,
    another bound), GlobalFields 3.3 and 4.2 in the Remark of 1.1, the Tau Ceti integral-basis bound
    in 1.4, the manuscript.
- **C5, the two additions.** Searched for by object (report).
  - **(A1) to EffectiveBoundsPartII, a section after 0.5: the discriminant from a ℚ-basis**, as filed:
    log abs(disc K) ≤ n log n + 2 Σ_v max_i log ‖b_i‖_v, the sum over the n embeddings into ℂ and all
    embeddings into ℂ_p for every p.
    - Stated already: only the integral case of a weaker form (Tau Ceti
      `NumberField.abs_discr_le_of_basis_isIntegral`: abs(disc K) ≤ abs(disc b) for integral b) and
      the tools of the route (above). No roadmap and neither library bounds disc K by the absolute
      values of an arbitrary ℚ-basis at all places. The whole statement is the addition.
    - Its route may use only what precedes EffectiveBoundsPartII: Mathlib, Tau Ceti, GlobalFields
      0.2 (the form with prescribed orders, for the p-adic step) and the declarations named in C3.
      It must not cite LDTE or this roadmap.
    - **Fallback.** If EffectiveBoundsPartII does not take it, state it here as 1.4(c), with its
      route, before 1.4(a). Never state it twice.
  - **(A2) to DiophantineApproximationAndTranscendence 2.8: Siegel's lemma for a subgroup of finite
    index, box form**, as filed, with its index clause for congruence conditions at p.
    - Stated already: Siegel lemmas for kernels of linear systems (Mathlib
      `Int.Matrix.exists_ne_zero_int_vec_norm_le`, `NumberField.house.exists_ne_zero_int_vec_house_le`;
      Tau Ceti `NumberField.exists_ne_zero_int_vec_abs_le_of_house_le`,
      `NumberField.exists_siegelConstant`; DAT 2.8 `exists_ne_zero_height2_le`), the Thue–Siegel box
      lemma for real linear forms (LinearFormsInLogarithms 3.4). A kernel of a map to ℤ^m has
      infinite index; none of them is the finite-index statement. The whole statement is the
      addition.
    - **Fallback.** If DAT does not take it, state it here as 1.7(f), before 1.7(d).
  - The design states the filed text of each addition in the roadmap's words, with the filed Checks
    (ℚ(i) with b = (1, i) for (A1); ℚ with Λ = 2ℤ, M = 3 for (A2)), which the report recomputed.
- **C6, names.** The Conventions record each homonym once:
  - "representative pad" here; the collection's choice behind it is replaced by a parameter (G3);
  - "modulus" mod(S, n), a divisor, against the modulus of a ray class or of a Dirichlet character;
  - "covariant" (f(g·x) = g(f(x)) for g fixing K) against covariant functors; conj_g f against
    complex conjugation and against LDTE's conjugate embeddings;
  - "budget" here against the budgets of ArcsAndDiscsOnAmbientAbelianVarietiesPartIII and other
    families; "cost": adelicCost and "a covers x" are LDTE's (3.7, 3.8(a));
  - "section": a function X → ℂ in 1.5, against the theta sections of Part III;
  - "target": the local targets f(p, e) and t(p, e) against final targets;
  - "house": Mathlib `NumberField.house` against M2's log house (Definition 2.8), its logarithm;
  - "Siegel's lemma": here with congruences, against the linear-system forms of DAT 2.8, Mathlib and
    Tau Ceti; the library file is named Entropy.lean, a name the roadmap does not use;
  - "world": LDTE 4.10 after EllipticCurveEnvironments 4.11(a).
- **C7, statuses.**
  - As filed, with G1 applied: 1.1(a)–(c), 1.2, 1.3, 1.5, 1.6 and 1.7(a)–(c) are T1; 1.4 is T1 given
    (A1); 1.7(d) is T1 given (A2). 1.1(c), 1.2, 1.5(c) and 1.7(c)–(d) name the instance as filed and
    cite LDTE 3.8(g) for it.
  - The G clauses are T1 (1.4(a′)–(b′) given (A1)).
  - If LDTE's design does not state 3.8(g), the filed statuses "T1 given the instance" stand, and the
    G2 forms with C = log[K : ℚ] + R_K + log 2 (LDTE 3.8(f)) stay T1.
  - "The manuscript states" sentences have no status.
- **C8, the acceptance test.**
  - `Suggested.lean` states with `sorry` at least: 1.1(c) (adelic approximation); 1.2(b) (small
    integers span); 1.3(b) (scaling); 1.4(a) and 1.4(a′); 1.5(c) (approximation of sections); 1.7(d)
    (Siegel with congruences); 1.7(e) (G5); and the cost-parametric 1.2(b′) with its hypothesis
    ApproxAt K C (G2).
  - The definitions it needs are simple and honest: a representative system and "representative"
    (G3), mod(S, n), Covariant, conj_g, ApproxAt, SmallAt. The objects of LDTE (Amb, AutC, Pad, padQ,
    Place K, psum, divisors, deg, arch, prin, Cost, adelicCost, worlds, place_K, WFinite, asum, winf)
    come from LDTE's `Suggested.lean`, imported if the gate allows; otherwise they are restated in
    the form LDTE's file has them, marked as restated.
  - No sorry'd data, no `Classical.choose` in a definition (G3), no `set_option`. Import only the
    Mathlib modules used (NumberField, Discriminant, Padics/Complex, MeasureTheory geometry of
    numbers) and Tau Ceti modules only where a statement names their declarations.
- **C9, faithfulness checks the design keeps.**
  - 1.2(b), 1.7(c) and every statement through the instance are for K : Type (universe 0), as the
    Lean's `small_span` and `coefficient_box` and as LDTE's class.
  - 1.1(c): the bound at the pads is ≤ p^(−n_p) (not strict); 1.7(a): x ∈ O_K and the bound is
    strict.
  - 1.5(c): ω ≥ 0 and B ≥ 0 are hypotheses; dim D enters through log, with log 0 = 0 when D = 0.
  - 1.7(d): F is defined on all of K^κ, additive, and its integrality hypothesis is asked only at
    representative pads and only for tuples with ‖e(a_j)‖ ≤ 1.
  - 1.3, 1.6: the realisation hypothesis outside S and the equality on places (worlds) with one
    absolute value are hypotheses, as in the Lean.
  - psum and asum carry the finite-support and field-finite hypotheses where the Lean does (LDTE's
    C9).

### General statements (binding)

- **G1. The instance is a theorem.** LDTE's triage (its G1) makes the class of place data hold, as
  its new 3.8(g), with a route for each of its nine statements; statement 1 (approximation) follows
  from 3.8(f). The filed "given the instance" is therefore discharged by citation. The design
  writes, at 1.1(c), 1.2, 1.3(b), 1.5(c), 1.6 and 1.7(c)–(d): "its route passes through the instance
  of the class of place data, LDTE 3.8(g)" and gives the status T1.
- **G2. Cost-parametric forms.** For a number field K and a real C, define
  - ApproxAt K C: for every divisor a of K with deg a ≥ C and every b : Place K → K, zero at almost
    all places and equal at places with one absolute value, some x ∈ K, x ≠ 0, has
    abs(x − b(v))_v ≤ exp a(v) at every place v;
  - SmallAt K C: every divisor a of K with deg a ≥ C covers some x ≠ 0.
  - Facts, each with its route: both are monotone in C; ApproxAt K C implies SmallAt K C (b = 0);
    ApproxAt K (adelicCost K) is LDTE 3.8(b) field 1 with 3.8(g); ApproxAt K (log[K : ℚ] + R_K + log 2)
    is LDTE 3.8(f).
  - **New 1.3(c):** SmallAt K C for every C > R_K/2, by the filed class-free route of §3. An idele
    with components exp a(σ) and y_𝔭 has norm exp(n·deg a) (the normalisation (A1)); as
    n·C > n·R_K/2 ≥ log((2/π)^(r₂)·abs(disc K)^(1/2)), GlobalFields 4.2 gives the element. T1.
  - The primed clauses are the filed statements with adelicCost K replaced by C and the hypothesis
    ApproxAt K C (1.1(c′), 1.2(a′), 1.2(b′), 1.5(c′), 1.7(c′), 1.7(d′)) or SmallAt K C (1.3(b′),
    1.6′). Their routes are the filed routes word for word: the filed routes use the class only
    through field 1 at a divisor of degree adelicCost K (1.1, 1.2) or through the small element
    (1.3, 1.6). For 1.2(b′) the induction needs only B = exp C > 0. T1.
  - The filed statements stay final targets as filed; consumers use adelicCost K.
- **G3. Representative pads without choice.** The Lean's `IsRep` is `Classical.choose` on the range
  of padV_K, which the gate refuses in a definition. State the notion for an arbitrary
  representative system: a map r assigning to each absolute value u in the range of padV_K a pad at
  p with padV_K(r(u)) = u; e is representative for r when e = r(padV_K(e)).
  - 1.1(a) becomes: every representative system exists (a choice made in a proof, not in a
    definition); every pad has a representative with the same absolute value on K; two
    representatives with one absolute value are equal.
  - 1.1(c), 1.5(c), 1.7(a)–(b), (d) hold for every representative system: their routes never use
    which pad was chosen. The filed statements are the instances at the collection's system.
- **G4. The sharp discriminant bound.** From (A1) with n log n:
  - **1.4(a′):** under the hypotheses of 1.4(a), rdLog K ≤ 2·deg a + log n. Route: a ℚ-basis among the
    covered elements; Σ_v max_i log‖b_i‖_v ≤ Σ_v a(v) = n·deg a; divide (A1) by n.
  - **1.4(b′):** under those of 1.4(b), rdLog K ≤ 2·asum f + log n, by the filed route of (b).
  - Check: K = ℚ(i), a = 0 (covered: 1 and i): rdLog K = log 2 and the bound is log 2, with equality.
  - 1.4(a)–(b) stay as filed, the Lean's 2(deg a + log n).
- **G5. Siegel's lemma with congruences, lattice form** (new 1.7(e)). Let K be a number field of
  degree n with r₂ complex places, κ a finite nonempty set and Λ ≤ O_K^κ a subgroup of index N. Some
  nonzero a ∈ Λ has house(a_j) ≤ ((2/π)^(r₂)·abs(disc K)^(1/2))^(1/n)·N^(1/(n·#κ)) for every j.
  - Route (T1): Λ is a lattice of covolume N·(2^(−r₂)·abs(disc K)^(1/2))^(#κ) in the #κ-th power of
    the mixed space (Mathlib `NumberField.mixedEmbedding.covolume_integerLattice`; EffectiveBoundsPartII
    0.2). The product of house bodies of radius t has volume (2^(r₁)·π^(r₂)·t^n)^(#κ)
    (`convexBodyLT_volume`; EffectiveBoundsPartII 0.1). Mathlib's first convex-body theorem
    (`MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_le_measure`, cited in DAT 0.0)
    applies when that volume is at least 2^(n·#κ) times the covolume, that is, at the stated t.
  - Check: K = ℚ, Λ = 2ℤ: the bound is 2, attained by a = ±2.
  - It is the filed Remark of §7 ("follows from the tree") made a clause, and the precise form of
    M2's display (2.2), which the closing subsection compares.

## Final targets

Each target keeps its filed number and letter (C1). Locators are into OAI26lib by file and
declaration (C2). Statuses after G1 (C7).

**Layer 1: number fields inside ℂ.**
- **1.1(a)–(c)**, approximation at finitely many places: (a) padV_K(e), representative pads (G3);
  (b) the modulus mod(S, n) = Σ_(p∈S) n_p·(arch(log p) − prin p), of degree Σ n_p log p, value 0 at
  archimedean places and n_p log p at places over p ∈ S; (c) for targets f(p, e) ∈ K·padQ e at the
  representative pads over p ∈ S, some x ∈ K is within p^(−n_p) of them, has ‖v(x)‖ ≤ 1 over p ∉ S and
  abs(σ(x)) ≤ exp(adelicCost K + Σ_S n_p log p). T1. (Adelic/CRT.lean `padV`, `IsRep`, `exists_rep`,
  `IsRep.unique`, `adelic_target`; Adelic/Modulus.lean `modulus`, `modulus_deg`, `modulus_arch`,
  `modulus_fin`.) **1.1(c′)** (G2).
- **1.2(a)–(b)**, rounding and small integers: every x ∈ K is within exp(adelicCost K) of an algebraic
  integer at every σ; the integers covered by arch(adelicCost K + 1) span K over ℚ. T1. (Adelic/Small.lean
  `round_integer`, `small_span`.) **1.2(a′)–(b′)** (G2).
- **1.3(a)–(b)**, scaling to a budget: for f : Place K → ℝ of finite support, equal on places with one
  absolute value and realised outside S, (a) a divisor D ≥ f with deg D ≤ psum f + Σ_S log p; (b) some
  x ≠ 0 with ‖v(x)‖·exp f(v) ≤ 1 at every finite place and abs(σ(x))·exp f(σ) ≤
  exp(adelicCost K + psum f + Σ_S log p). T1. (Adelic/Round.lean `exists_budget_divisor`,
  `exists_budget_scaling`.) **1.3(b′), 1.3(c)** (G2).
- **1.4(a)–(b)**, the root discriminant from a covered spanning family: (a) if the elements covered by
  a divisor a span K over ℚ, rdLog K ≤ 2(deg a + log n); (b) the world form with asum f. T1 given (A1).
  (Adelic/Discriminant.lean `exists_basis_subset`, `discr_tuple`; Adelic/World.lean `discr_bound`.)
  **1.4(a′)–(b′)** (G4).
- **1.5(a)–(c)**, covariant functions and the approximation of sections: (a) covariance over K ∈ Amb,
  conjugates conj_g and their laws, closure of covariance; (b) Σ c_i b_i with a covariant basis is
  covariant over K iff every c_i ∈ K; (c) for D finite-dimensional spanned by a set s of covariant
  functions and covariant targets t(p, e) at representative pads, some covariant f ∈ D approximates
  them with the three filed bounds. T1. (Adelic/Sections.lean, Adelic/Conjugate.lean,
  Adelic/Covariant.lean, the names of C2; headline `section_target`.) **1.5(c′)** (G2).
- **1.6**, scaling in world form: for f field-finite on worlds, equal at worlds with one absolute
  value on K and realised outside S, some x ≠ 0 has abs(x)_w ≤ exp(winf(adelicCost K + asum f +
  Σ_S log p)(w) − f(w)) at every world. T1. (Adelic/World.lean `exists_scaling`.) **1.6′** (G2).
- **1.7(a)–(d)**, Siegel's lemma with congruences, for K ∈ Amb of degree n and a prime p: (a)
  integral approximation at the representative pads over p; (b) a collision of local values when
  p^(k·n·#ι) < #α; (c) an injective box of integers covered by arch(log M + adelicCost K + 1 + log n);
  (d) for additive F with integral local values and k·#ι < m·#κ, a nonzero a ∈ K^κ covered by
  arch(m log p + adelicCost K + 1 + log n + log 2) with ‖e(F(a, i, e))‖ ≤ p^(−k). (a)–(c) T1, (d) T1
  given (A2). (Adelic/Entropy.lean `approx_int`, `local_collision`, `coefficient_box`,
  `local_samples`.) **1.7(c′)–(d′)** (G2); **1.7(e)** (G5).

Headlines of this part (none is filed as a family headline): 1.1(c), 1.4(a), 1.5(c) and 1.7(d), which
the consumers use most (Consumers).

## Suppliers

On main:
- **GlobalFields** 0.2 (weak approximation, the form with prescribed orders: (A1)'s p-adic step),
  3.3 and 4.2 (the adelic Minkowski lemma with the constant (2/π)^(r₂)·D_K^(1/2): 1.3(c), the Remark
  of 1.1), 0.4 with LDTE's addition (A1) (the normalisation, 1.3(c)).
- **DiophantineApproximationAndTranscendence** 0.0 (the convex-body theorem, G5) and 2.8 (comparison;
  home of (A2)).
- **EffectiveBoundsPartII** 0.1, 0.2 (G5), 0.5 (comparison for 1.2(b)); home of (A1).
- **SuccessiveMinima** 0.1 (Hadamard's inequality, in Tau Ceti as `OrthonormalBasis.norm_det_le_prod_norm`).
- Open pull requests: none changes EffectiveBoundsPartII or GlobalFields; #3027 changes
  DiophantineApproximationAndTranscendence but leaves 0.0 and 2.8 as on main (`roadmaps overlaps`,
  and a comparison of 2.8 at its head).

Open, earlier in the merge order (C4):
- **EllipticCurveTorsorPoints** (Part I; claimed target #42643): §5(c), density of K in K·padQ e.
- **LocalDifferentsThroughEmbeddings** (open design #43302): Notation (Amb, AutC, pads, padQ,
  "g fixes K"); 1.1(d) (fixed fields); 1.2(b) (embeddings into ℂ_p extend to pads); 2.3, 2.3(d);
  3.5 (Place K, psum), 3.5(d) (integrality); 3.7 (divisors, deg, prin, arch, covering); 3.8(a),
  3.8(b) field 1, 3.8(d), (d′), (f), (g) (G1, G2); 4.10–4.12 (worlds, place_K, Over, WFinite, asum,
  winf).
- **PressureLawsAndTaggedPacketsPartIII** (open design #42514): 3.6(c), integral weak approximation at
  the embeddings over p (1.7(a)).
- **PressureLawsAndTaggedPackets** Part I (open pull request #7656): Notation and conventions, R_K.

Mathlib and Tau Ceti (pinned): the declarations of C3 and C5.

Additions requested: two, (A1) to EffectiveBoundsPartII and (A2) to
DiophantineApproximationAndTranscendence 2.8 (C5), each with its fallback here.

Not suppliers: LocalDifferentsThroughEmbeddingsPartII (named in prose only), EllipticCurveEnvironments
(upstream of LDTE, reached through it), Parts III–V.

## Consumers

Each cites this part by filed number (C1). I read their issue texts (data):
- **EllipticCurveTorsorPointsPartIII** (#42645): §§1–6; §1(a), §2, §2(b), §3, §4, §4(b), §5, §5(a), §6
  (and §3 as the class-free route of §6).
- **EllipticCurveTorsorPointsPartIV** (#42646): §§1, 5, 7; §1(a), §5(a), §5(b), §5(c), §7(d).
- **EllipticCurveTorsorPointsPartV** (#42647): §1, §1(a), §1(c).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (#42717): §§3, 6 (and the class-free route of §3).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): §§1(a), 2(b), 4(b).

Through these, the family's end goal TateShafarevichFiniteness (on main) consumes it; it names no
section here. No roadmap on main or in an open pull request names this part (report).

## Sources

Recorded in `packages/EllipticCurveTorsorPointsPartII/sources.toml`. All readable legally; no
references request.
- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, `paper.pdf`. Apache-2.0,
    licence class author-page, certified. Same key and file as in the family's other manifests.
  - Locators, checked (C2): §2.2 (p. 20); the paragraph "Choosing small integral coefficients",
    Definition 2.8, display (2.2) and the scaling paragraph (p. 21).
  - For the closing subsection and the "manuscript states" remarks only.
- **OAI26lib**: the formal library of the same repository, `lean/OAI/NumberTheory`, commit 25d68c0.
  Apache-2.0, author-page, certified, keyed by `ShaFiniteness/Adelic/CRT.lean`.
  - Every restated and located file of the filing (13 files) was read at that commit through the
    sources service. Every declaration the filing names is where it says, and the three uses of the
    instance are where it says (report).
  - Cited by path and declaration (C2).
- No book or paper is cited, as filed. The classical inputs (weak approximation, the adelic Minkowski
  lemma, Minkowski's convex-body theorem, Hadamard's inequality) come from supplier roadmaps and the
  pinned libraries, which carry their own sources.

## Risks

- **Ordering.** The roadmap waits for four suppliers that are not on main (C4), among them LDTE, which
  itself waits for six. Its five consumers wait with it. Part I is used for one density lemma only,
  but it must still precede this part; the lemma is Part I's to state.
- **The additions.** (A1) and (A2) must be accepted by EffectiveBoundsPartII and
  DiophantineApproximationAndTranscendence, or the fallbacks of C5 apply. (A1)'s route must stay
  within what precedes EffectiveBoundsPartII.
- **G1 and G2 rest on LDTE's design.** If LDTE does not state 3.8(g) or 3.8(f), C7's fallback applies;
  the filed statements are unaffected.
- **Choice.** Representative pads are a choice in the Lean. G3 replaces it by a parameter; a consumer
  that needs the collection's own system applies the statement to it.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. Every route in the
  filing and in G1–G5 is written from Mathlib, Tau Ceti and the cited roadmaps, and the report
  recomputed each inequality, so the risk is confined to faithfulness of the restatement.
- **Id stability.** Five targets cite filed numbers and letters; any renumbering breaks them (C1).
- **Part I's ids.** Part I is being triaged; its §5(c) is cited by filed number until its README id
  exists.
