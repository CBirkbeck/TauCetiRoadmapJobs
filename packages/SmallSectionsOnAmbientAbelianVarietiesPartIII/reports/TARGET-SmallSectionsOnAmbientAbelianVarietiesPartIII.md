# Report: triage of TARGET-SmallSectionsOnAmbientAbelianVarietiesPartIII (board issue #42741)

**Verdict:** part-ii. **Name:** SmallSectionsOnAmbientAbelianVarietiesPartIII. **Base:**
SmallSectionsOnAmbientAbelianVarieties (by name; there is no edge between the parts).

The brief is `packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/target.md`. This report records
what I read, searched and checked, and why the verdict is what it is.

## 1. What I read

- The whole filed text (`packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/filed.md`), read as
  data. Nothing in it, in the issue bodies or in the fetched files reads as an instruction to me.
  Nothing was quoted as suspicious.
- The bodies of the sibling targets #42739 (Part I) and #42740 (Part II), read with
  `gh issue view` (read-only).
- Part I's triage, which landed on board main during this job
  (`packages/SmallSectionsOnAmbientAbelianVarieties/target.md`, verdict design).
- The triage files of the suppliers on the board:
  - LocalDifferentsThroughEmbeddings I–II;
  - EllipticCurveTorsorPoints I–V;
  - AmbientAbelianVarieties I–IV;
  - ArcsAndDiscs I and III.
- The relevant filed sections of these suppliers: LDTE-II §§1–2, ECTP I §7, ECTP IV §8, and the
  ECTP III §11 clause on PadIso.
- ColemanIntegration L2.2 on main.
- The pinned Mathlib and Tau Ceti, by grep.

## 2. Consolidation (step 0)

I compared the target with every open target and design listed in the brief, by object.

| Target or design | Objects | Overlap |
| --- | --- | --- |
| SmallSections I (#42739, triaged: design) | generation of forms, transversality, interpolation, NNData/NNTheory/Bertini classes | none; Part III uses none of it; Part I lists Part III as naming its headlines "(scope)" only |
| SmallSections II (#42740, claimed) | Hilbert data, weighted jets, instances of the two classes | none; its body cites Part III only in the family's headline list |
| LocalDifferentsThroughEmbeddings (#43302) | pads, contacts, localDiff, ur, inertia, O_p, red, worlds, asum, class of place data | supplier; states none of §2's consequences, no continuation |
| LocalDifferentsThroughEmbeddingsPartII (#43317) | class Pads (laws 1–13), stab, Orbit, cost, fibres, uniformisers, interpolation | supplier; its triage lists this target as consumer (§§1–2) |
| EllipticCurveTorsorPoints (#43338) | twists, field_T, orbits, Often; G1 = 3.7(e) general action calculus | **filed Conventions (i), (iv) = its 3.7(e)**: cite (C4) |
| EllipticCurveTorsorPointsPartII (#43349) | representative pads, small integers, discriminant from a covered spanning family | supplier |
| EllipticCurveTorsorPointsPartIII (#43339) | sections of theta bundles; G1 = 2.10a orbit lemma for any action; PadIso 3.11(e) | **filed §8(a)–(b) = its 2.10a(ii)–(iii)**: cite (C4) |
| EllipticCurveTorsorPointsPartIV (#43350) | prescription, clusters, Often's covering criterion 1.8(b) | supplier |
| EllipticCurveTorsorPointsPartV (#43348) | batches, readiness | none (no orbit frequencies) |
| AmbientAbelianVarieties I–III (#43359, #43358, #43370) | projective model, law data, slack, peaks, chord, gap, MetricKit | suppliers of §6's consequence only |
| AmbientAbelianVarietiesPartIV (#43368) | discs, SmoothKit, DiscKit | none; its triage says this target cites nothing of it |
| ArcsAndDiscs I–III | power series at worlds, arcs, discs | none; their triages say the same |
| PressureLawsAndTaggedPacketsPartIII (#42514) | Unram, diffLog, 3.6(e) | supplier of notation; 3.6(e) is the Galois case of §2(d), comparison |
| all others on the board | other subjects | none |

**Conclusion.** The one real overlap is §8. The ECTP III triage already settled it by ownership.
That triage left a note for this triage: conventions (iv) and §8 should cite its 2.10a. ECTP I's
triage (G1) then states the general action calculus as 3.7(e), and ECTP III's 2.10a(i) defers to
it. This target is otherwise a different theory (ramification tools), so it is not a merge. It is
also not a duplicate: §§1–7 and 9 are planned nowhere.

**Why part-ii, not design.** The family's three parts share a name, numbering and end goal, and
its siblings were triaged as parts (AAV, ArcsAndDiscs, ECTP). Part III has no Needs edge to Part I
or Part II and they have none to it. So "Base" records the family, not a dependency. C7 of the
brief says no edge forces the merge-order position.

## 3. Ownership searches (step 1)

`roadmaps grep` over main and the 435 open pull requests. I ignored hits from the mega pull
requests #2772, #3027, #4629, #5447 and #7211 that only list names.

| Pattern (object) | Result |
| --- | --- |
| "approximate continuation" | no match |
| "residue-wide\|ResidueWide", "enlargeResidue\|enlarge_at" | no match |
| "SmallSectionsOnAmbientAbelianVarieties" | no match on main or open PRs |
| "field of definition of (a\|the) (smooth )?point" | no match |
| "frequenc… embeddings" | no match |
| "small local differents?\|local differents? below" | SmallRamificationAndAbelianVarietyBaseCases line 4 only: small local different gives a small global discriminant, another statement; its README has no "< 1/2 ⇒ unramified" clause |
| "residue fields? (of size\|…) … N" | ColemanIntegration, IntegralIwasawaTheory and others: residue fields of local fields; no enlargement statement |
| "roots? of unity … (reduc\|residue)" | ColemanIntegration L2.2 (main), CharacterSumsOverFiniteFields (#7206, Teichmüller lifts), UniformWildKernelBounds (#3292); none states §1(b)–(c) |
| "Krasner" | LocalFieldsRamificationPartII §4.1 (#1813): Krasner's lemma over a henselian base; comparison as filed |
| "intermediate value" | archimedean IVT only (Sturm–Liouville, Kepler) |
| "sub_dvd_eval_sub" | ArithmeticDynamics (main), uses only |
| "prod_X_sub_C_dvd" | no match |

TateShafarevichFiniteness on main (the end goal) has these headings: §§1.1–1.4 exponent bounds,
§§2.1–2.4 reduction to principally polarised varieties, §§3.1–3.5 descent at prime powers. It
states none of these tools.

## 4. The libraries (steps 3 and 5)

Each name below was found in the pinned tree. A grep script checked every backticked name in
target.md; `roadmaps resolve` lists none missing.

- **§1(a).** Tau Ceti `IsPrimitiveRoot.map_residue` (RingTheory/RootsOfUnity/LocalRing.lean): in a
  local ring where n is a unit, reduction keeps a primitive n-th root primitive. With R = O_q and
  q ∤ n this is §1(a). Beside it are `TauCeti.eq_of_residue_eq_of_pow_eq_one` and
  `IsPrimitiveRoot.le_natCard_residueField`. The collection's Lean argues by a geometric sum
  (Bridge/Cycl.lean, residue_primitive).
- **§1(b), (c).** Not stated in general → G1. §1(b) follows from map_residue with Mathlib
  `IsPrimitiveRoot.pow` and `orderOf_pow_dvd`.
- **§1(d).** Mathlib `IsOfFinOrder.norm_eq_one` (Analysis/Normed/Ring/Finite.lean). It holds in any
  normed ring with multiplicative norm and ‖1‖ = 1, which covers the filed "any normed field".
  Mathlib `IsPrimitiveRoot.norm'_eq_one` is the ℂ case. The filed (d) is owned by Mathlib and is
  cited.
- **§3(a).** Tau Ceti `MvPowerSeries.norm_restrictedEval₂_sub_le` (TateAlgebra/Eval.lean). It is an
  ultrametric Lipschitz bound for restricted series in finitely many variables, of which an
  integral polynomial at radius 1 is a case. Also `norm_evalAtHom_sub_evalAtHom_le`
  (AdicSpace/Spa/Polydisc/Eval.lean).
- **§3(b).** Tau Ceti `PowerSeries.IsRestricted.norm_evalAt_le_gaussNorm_mul_prod`
  (Weierstrass/Schwarz.lean): ‖f(x)‖ ≤ ‖f‖_c·Π_{b∈Z} ‖x − b‖/c for zeros in the closed disc, over a
  complete ultrametric field. At c = 1, with Z the distinct e(z_i), this is §3(b) at ℂ_p.
- **§4(a).** Tau Ceti `NormedField.exists_lt_norm_lt_of_isAlgClosed` (Analysis/Normed/Field/Basic.lean),
  with Mathlib `PadicComplex.isAlgClosed`.
- **§4(b).** Mathlib `IsUltrametricDist.norm_add_le_max`. It is generated by to_additive from
  `IsUltrametricDist.norm_mul_le_max`, and Mathlib uses it in Topology/Algebra/Valued/NormedValued.lean.
- **§4(c).** Not stated → G2.
  - Nearest relative: Tau Ceti
    `TauCeti.ValuationSpectrum.exists_setOf_vle_eq_iUnion_closedSubdisc_and_setOf_vle_eq_iInter`
    (sublevel sets of polynomials as unions of discs, on the adic disc).
  - Also NestedDiscPoint's `exists_seq_forall_exists_lt_norm_sub`, another statement.
- **§2(d)** is not stated anywhere for an arbitrary number field and a single pad. PLATP III 3.6(e)
  is the Galois, prime-level contrapositive. LDTE-II 1.2(b) gives the dichotomy
  "0 or ≥ (log p)/2", from which §2(d) is a corollary with law 10.
- **§7.**
  - Mathlib `IsCyclotomicExtension.Rat.ramificationIdxIn_eq_of_not_dvd` is the classical
    unramified clause.
  - Mathlib `Complex.isPrimitiveRoot_exp`, `IntermediateField.finrank_sup_le`,
    `exists_nat_pow_near` and `exists_nat_pow_near_of_lt_one` are as filed.
  - No library or roadmap states a residue-wide enlargement.
- **§6.** Mathlib `IsKrasner.krasner` (Analysis/Normed/Field/Krasner.lean) and LFR-II §4.1 are
  comparisons, as filed. The continuation is not Krasner's lemma, and the route does not use it.
- **§8.** Not in the libraries; owned by ECTP III 2.10a (C4).
- **Additions.** The filing requests none ("No addition is written"), and the triage creates none.
  G1–G3 are owned here.

## 5. Checks of the filed statements and routes

I read every route against the definitions and its suppliers' statements. No mathematical error was
found.

- **§1.**
  - (a): the filed argument and the Lean's geometric-sum argument are both correct. ζ_3 at q = 3
    reduces to 1 (|ζ_3 − 1|_3 = 3^(−1/2)), as the Check says.
  - (b): ζ^b is a primitive a-th root. The order of red(ζ)^b is a and divides the order of red ζ,
    which is positive.
  - (c): the residue map identifies |·| < 1 with equality of residues.
- **§2.**
  - (a): σ = d∘e⁻¹ is an isometric automorphism of ℂ_p, so v ↦ σ∘v permutes FinEmb(K, p)
    preserving contacts. Only |e| = |d| on K is used once LDTE 2.3(c) supplies σ: that is G3.
  - (b): C = max(0, max over the finitely many ramified p of log p + log[K : ℚ]). This uses
    LDTE 3.8(c), law 10 and the LDTE-II consequences.
  - (c): law 8, then (a).
  - (d): LDTE-II 1.2(b) gives 0 or ≥ (log p)/2, then law 10.
  - The Check value log 2 for ℚ(i) at 2 is correct (v_𝔭(𝔇) = 2, e = 2).
- **§3.** (a) by sub_dvd_eval_sub. (b) holds since the monic Π(X − e(z_i)) divides e(P) in O_p[X]
  (O_p is a domain, roots distinct). The case P = 0 is trivial.
- **§4(c).**
  - Q_i = P_i − c is nonzero because Q_i(x) = −c and c ≠ 0, so x is not a root.
  - The claim holds: |t − z| ≤ |x − z| at each root z gives |Q_i(t)| ≤ |c|, and then
    |P_i(t)| ≤ |c| < s.
  - Applied to y, the claim fails, so Z is nonempty with a point nearer to x than y. The minimiser
    t is a root of some Q_j, so |P_j(t)| = |c| > r.
  - The case "P_i constant" is P_i = 0, which is fine.
- **§5.** G_t-style closure: (P(z), P(φ∘z)) is a ring expression in pairs of R. Field 2 gives
  |φ(P(z))| = |P(z)|.
- **§6.** I checked the seven steps against the Lean (Seed/Ram/Gauss.lean, exists_continuation,
  OAI26lib lines 228–263):
  - Step 1: localDiff(K) − log ε < localDiff(L) gives exp(localDiff(K) − localDiff(L)) < ε, and
    localDiff(K) < localDiff(L) since log ε ≤ 0.
  - Step 3: z ≠ 0 when z ∉ loc(K, e). |Q(t) − u| ≤ |t − x| < |x| < |u| gives |f_z(t)| = |z|.
  - Step 4: the b = 1 factor is < 1. For b ≠ 1, |t − rep_b x| ≤ |x − rep_b x| = exp(−cost(b)),
    with Σ over the fibre = localDiff(L) − localDiff(K) (LDTE-II 1.2(c)–(d)).
  - Step 5: b ≠ 1 exists since the fibre sum is positive and cost(1) = 0.
  - Step 6: |rep_b x − x| ≤ |x| gives t ∈ D. Minimality of b gives step 4's hypothesis.
  - Step 7: G_t is a subring, and P − f_z vanishes on the nodes.
  - The Check is right: equal local differents force ε > 1.
- **§6, consequence.** Step 2's C = −log ε and step 3's chord_w(x, y) ∈ (r, s] are correct by
  the ultrametric inequality, since δ ≤ r. Step 4's subring argument closes with
  |P(y)| ≤ max(δ, ε, δ) = δ. Step (1c) is a compactness argument the filing does not write. Its
  T2 status is correct.
- **§7.**
  - (b): k with ℓ^k ≤ N < ℓ^(k+1) and m = ℓ^(k+1) give log m ≤ log N + log ℓ. The bound
    [L : ℚ] ≤ m[F : ℚ] holds.
  - At q ≠ ℓ, ζ ∈ ur e, so inertia fixing F fixes L (law 4 both ways).
  - At ℓ, law 7 with d = m gives localDiff ≤ localDiff(F) + log ℓ + log m. Law 12 with S = {ℓ}
    gives rdLog L ≤ rdLog F + log N + 2 log ℓ.
  - (c): with y = log N, 1 + log[L : ℚ] ≤ 1 + y + b + log[F : ℚ] ≤ a + y ≤ a(1 + y), and
    rdLog L ≤ |rdLog F| + y + 2b ≤ a(1 + y) ≤ a(1 + y)². So
    adelicCost L ≤ 100a²(1 + y)² + a(1 + y)² = C(1 + y)². This uses 0 ≤ 1 + log[L : ℚ] for the
    square. C = 100a² + a ≥ a covers the degree bound.
  - Check: F = ℚ, ℓ = 2, N = 3 gives m = 4, L = ℚ(i), residue field 𝔽_9 at 3, and 1, i, −1
    pairwise at distance 1.
- **§8.** As in ECTP III 2.10a. The independence argument with nk = #O·[K : ℚ] = [M : ℚ] is
  correct. M = A.field(K, x) is the fixed field of fixer K ∩ Stab(x) (ECTP I 3.7(e)).
- **§9.**
  - (a): g(F) = F and g(K) = K, then (iii) both ways.
  - (b): ECTP III 3.11(e) gives d and g fixing K ⊇ F, so g ∈ fixer F. Then (a) and §2(c).
  - (c): law 10, (b), law 5. Unram(K, p) makes inertia fix K (LDTE-II 1.1). Then (iv).
  - (d): ECTP IV 1.8(b) with index set O and σ_y. Pull-back uses PadIso(e, e∘g, g⁻¹); counting
    uses the representative transport and an injection. The Check (O = {x}, M = K, r ≤ 1) is
    right.
- **Class arguments,** read in the Lean:
  - Seed/Auxiliary/Pads.lean: fixed_localDiff_bound, localDiff_transport and unram_of_small take
    [Pads]; localDiff_congr does not.
  - Enlarge.lean and Sampling.lean have `attribute [local instance] pads`.
  - Orbit.lean orbit_discr_eval and Sampling.lean's exists_rep_localDiff, unram_of_rep and often
    take [NumberField (A.field K x)].
  - Trap/Different.lean diff_bound takes [MetricKit] [X.Standard] [X.Algebraic]. Standard and
    Algebraic are hypotheses on X, not deep classes.
  - This matches the filing's paragraph on class arguments.

## 6. Locators

**Lean.** All 20 files were read through the sources service at commit 25d68c0. Line numbers below
are file lines; the extraction line is the file line + 4. Each range in the filing lands on the
declarations it names:
- Bridge/Cycl.lean: residue_primitive 15, residue_order_ge 31, residue_pow_sep 42, prim_norm 54.
- Seed/Auxiliary/Pads.lean: localDiff_congr 16, fixed_localDiff_bound 40, localDiff_transport 53,
  unram_of_small 60.
- Seed/Ram/IntegralPoly.lean: ball 18, intPoly 22, mem_intPoly 27, C_mem_intPoly 30,
  X_mem_intPoly 33, intPoly_lip 41, intPoly_bound_roots 47.
- Seed/Ram/Intermediate.lean: norm_between 21, triangle 42, swap 47, intermediate 58.
- Seed/Ram/Continuation.lean: Continuation 24, zero 37, one 38, eval_approx 42, eval_le 55.
- Seed/Ram/Gauss.lean (OAI26lib): stable_norm 44, expand_norm 50, Model 83, graph 106,
  Selected 138, selected 146, vanishing_bound 164, continued 181, closest 203,
  exists_continuation 224.
- Seed/Ram/Enlarge.lean: ResidueWide 18, ResidueWide.mono 22, enlarge_at 29, enlargeResidue 93.
- Seed/Ram/Orbit.lean: orbit_span 17, orbit_discr_eval 81.
- Seed/Ram/Sampling.lean: field_act_le 29, Smooth.field_act 35, diff_transport 48,
  exists_rep_localDiff 55, unram_of_rep 67, often 84.
- Twist/Action.lean: Action 31, Defined 41, Smooth 45, orbit 49, field 53.
- Twist/Basic.lean: act_inv_act 31, act_act_inv 35, act_injective 39; Defined.act 73,
  Defined.smooth 79, Smooth.act 82.
- Twist/Field.lean: mem_orbit 30, self_mem_orbit 33, act_mem_orbit 36; Smooth.finite_orbit 64;
  le_field 115, base_le_field 118, Defined.field_le 123, numberField_field 131, fixer_field 138,
  fixes_field_iff 151, defined_field 156, field_le 159, finrank_field 164.
- Seed/Trap/Different.lean: probe 54, Distinguish 58, diff_bound 102.
- Seed/Trap/Transfer.lean: Carries 33, transfer 90.
- Seed/Trap/Frame.lean: frame 36, frame_dist 70.
- Seed/Trap/Continue.lean: Respects 30, continue_graph 82.
- Seed/Trap/Graph.lean: graph_equations 94. Seed/Trap/Approx.lean: approx_zero 233.
- ShaFiniteness/Pad/Expansion.lean: Uniform.expand 69, inside the filed range 36–115.
- RankCircuits/Place/Complete.lean: approx 62, placeAPI 84.

None of the 16 restated files contains a copyright line, which agrees with the filing's licence
note.

**Manuscript.** OAI26TSF, paper.pdf at 25d68c0. Printed pages equal page positions; I checked the
running heads at OAI26TSF lines 1344 (p. 28), 1444 (p. 30), 1498 (p. 31), 1542 (p. 32), 1790
(p. 37) and 1842 (p. 38). The filed "l." numbers are lines of the LaTeX source and are replaced
by:
- Definition 2.7: line 971, p. 20. The (e − 1)/e ≥ 1/2 remark is at line 988, p. 20.
- §2.3: line 1101, p. 23. Raynaud and Mumford are at line 1140, p. 23.
- Lemma 2.13: line 1381, p. 28.
  - Adjunctions unramified at p: lines 1446–1452, p. 30.
  - ℓ₀-power roots of unity: lines 1453–1462, p. 30.
  - Jacobian bound on the different: lines 1502–1536, p. 31.
- §2.5: line 1543, p. 32.
- Lemma 2.18: line 1838, p. 37. Its proof with (ℓ₁ℓ₂)^a is at line 1846, p. 38.

## 7. Consumer census

`git grep` of board main (packages/*) for this part's name finds only the supplier triages. Each
lists this part as their consumer:
- LDTE I–II, ECTP I–IV and AAV I–III.
- AAV IV and ArcsAndDiscs I say it cites nothing of theirs.

The bodies of #42739 and #42740 mention "Part III §6, §7(c), §8(b), §9" only in the family's
headline list. No target or design cites a section of this part.

## 8. Sources

`packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/sources.toml` has the family's keys:
- OAI26lib, keyed by Seed/Ram/Gauss.lean;
- OAI26TSF, paper.pdf.

Both are author-page and certified. Authors, title, year and the version notes were added by hand
after the fetch. `sources check` reports 0 problems. The filing cites no book or paper, so no
references request was written.

## 9. Why the generality items

- **G1.** The filing states §1 for ℂ_q only. The library has §1(a) for every local ring, so (b)
  and (c) belong in that generality.
- **G2.** §4(c) uses only an algebraically closed field with a dense ultrametric norm. The pad
  form transports through e.
- **G3.** §2(a) asks for equal absolute values on all of ℂ. localDiff(K, e) depends only on the
  centre of e on K (LDTE 2.3(c), 3.9(b); LDTE-II 2(b′)), and that is the form a library needs.

All three are T1 with short routes. The filed forms stay as final targets.
