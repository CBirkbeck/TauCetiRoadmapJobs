# Report: TARGET-AmbientAbelianVarietiesPartIII (board issue #42679)

Verdict: **part-ii**, name AmbientAbelianVarietiesPartIII, base AmbientAbelianVarieties. The brief
is `packages/AmbientAbelianVarietiesPartIII/target.md`, the manifest `sources.toml` in the same
folder. No references request was written: both sources were read legally.

## What I read

- The whole filed text (`filed.md`, 47 724 bytes): §§1–12, Why, Known sources, Licence.
- The full issue texts of the family and its neighbours, read-only through `gh issue view` on the
  board repository:
  - AmbientAbelianVarieties I, II and IV (#42677, #42678, #42680);
  - ArcsAndDiscsOnAmbientAbelianVarieties I–III (#42717–#42719);
  - SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741);
  - LocalDifferentsThroughEmbeddings I–II (#42586, #42587);
  - the EllipticCurveTorsorPoints design job (#43338).
- The board triage files of the suppliers: LocalDifferentsThroughEmbeddings,
  LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironmentsPartII,
  EllipticCurveTorsorPoints and EllipticCurveTorsorPointsPartIII (the latter as a template of the
  family's conventions).
- The supplier sections on main:
  - HeightsRationalPointsAndObstructions §§0.14a, 0.18–0.24, 0.34–0.35, 1.15a–1.18, Scope, and the
    citations it makes;
  - ArakelovGeometryAndAbelianHeightsPartII §§5.1, 7.1;
  - ArithmeticDynamics §§0.20, 2.3, 2.28, 2.34 and its line-72 conventions;
  - NeronModelsAndSemistableAbelianVarieties §5.1;
  - AbelianSchemesAndArithmeticModuli A1.4, A1.5, A5.1.
- The same sections at the heads of the open pull requests that touch them: #3027 and #7685
  (HeightsRationalPointsAndObstructions), #3027 and #5447 (ArakelovGeometryAndAbelianHeightsPartII)
  and #5447 (AbelianSchemesAndArithmeticModuli), through `roadmaps show --pr`. Each section hashes
  identically at main and at every head. `roadmaps overlaps HeightsRationalPointsAndObstructions`
  reports no dropped ids.

Nothing I read contained instructions addressed to me; there was no suspicious passage.

## Consolidation (step 0)

I compared the target with every open target and design listed in the brief, by object.

- **Real overlap: none.** The only object shared with another open job is the fact that π is a unit
  of the line Q = H₂²/((x + y)*H·(x − y)*H) on X × X. Part II §4(c) builds it in its route. Filed
  §11(e) re-derives it, for the fixed law data, as the first sentence of its route. This is one
  route step, not a second plan of a theory. The brief (C4) tells the design to cite it if Part
  II's design states it.
- **Objects with the same name that differ.**
  - EllipticCurveTorsorPoints' chord(P, Q) is a nonzero scalar built from lifts of points of T²
    (its filed §3(b)). It is not a distance.
  - Its canonical height lives on a metrized theta model of an elliptic curve. EllipticCurveTorsorPoints
    Part II §§3(d), 4(c) are suppliers here (rigidity, Cauchy–Schwarz on any abelian group).
  - EllipticCurveEnvironmentsPartII's chord identities are those of the Weierstrass addition law
    (its §7), and its slack s_w is that of a theta model (§14).
  - SmallSections' slack(X) is a natural number of Hilbert data.

  The brief records the homonyms (C6).
- **Parts of the same family.** Part I and Part II mention "Part III" only in the family's list of
  parts and in the list of headlines; I found every occurrence by searching their full texts. Part
  IV and the ArcsAndDiscs and SmallSections III targets cite this part, so they are consumers. No
  cycle arises.
- ArcsAndDiscsOnAmbientAbelianVarietiesPartIII states sup bounds for power series (Gauss norms) at
  every world. That is another object; it cites §§1–7 here.

## Ownership search (step 1)

- `roadmaps grep` on main and every open pull request (index of 2026-12-22):
  - `chordal`: 200 hits. On main, the only arithmetic hits are ArithmeticDynamics (the chordal
    metric on ℙ¹(ℂ) and on ℙ¹ over one complete algebraically closed nonarchimedean field;
    Lipschitz bounds for rational maps, §2.3; nonexpansion at good reduction, §2.34; residue
    classes, §2.28). The rest are chordal graphs and spheres.
  - `canonical metric`: HeightsRationalPointsAndObstructions §§0.23–0.24, 0.34;
    ArakelovGeometryAndAbelianHeightsPartII §§2.7, 7.1, 7.5 and others (curves, dynamics,
    admissible metrics); nothing in coordinates at all places.
  - `AmbientAbelianVarieties`: no match on main or in any open roadmap pull request.
  - `shift law|ShiftLaw|MetricKit|metric class`: only "geometric class" noise.
- Pinned Tau Ceti and Mathlib, searched by object (heights, Tate limit, chordal and spherical
  metrics, canonical heights, polynomial value bounds, inertia and reduction):
  - Tau Ceti has:
    - `TauCeti.tateLimit` with `tateLimit_unique` and `abs_tateLimit_sub_le` (NumberTheory/Height/TateLimit.lean);
    - `TauCeti.absoluteProjectiveTupleHeight` and
      `TauCeti.logHeight_eq_finrank_mul_log_absoluteProjectiveTupleHeight` (ProjectiveTuple.lean);
    - `Height.exists_logHeight_eval_ge_of_zeroLocus` and `Height.exists_abs_logHeight_eval_sub_le`
      (ProjectiveForms.lean: global height comparison for forms without common zero on a
      homogeneous algebraic set);
    - `TauCeti.exists_homogeneous_coordinate_certificate` (RingTheory/MvPolynomial/Homogeneous/ProjectiveNullstellensatz.lean:
      a common power of each variable as a combination of the forms modulo the equations, defined
      over the coefficient field);
    - the elliptic canonical height (AlgebraicGeometry/EllipticCurve/CanonicalHeight);
    - `WeierstrassCurve.Affine.Point.reductionHom_map_of_mem_inertiaSubgroup` and
      `WeierstrassCurve.torsionGaloisAction_eq_one_of_mem_inertiaSubgroup`, both read at
      AlgebraicGeometry/EllipticCurve/Affine/Point/Inertia.lean. They are stated for a valuation
      on L with its decomposition and inertia subgroups over K, and for a height-one prime of a
      Dedekind domain; the filing's paraphrase is accurate.
  - Mathlib has:
    - `Height.logHeight` (NumberTheory/Height/Basic.lean);
    - `AbsoluteValue.eval_mvPolynomial_le`, `IsNonarchimedean.eval_mvPolynomial_le` and
      `IsNonarchimedean.apply_sum_le` (NumberTheory/Height/MvPolynomial.lean);
    - `Height.logHeight_eval_le` and `Height.logHeight_eval_ge`;
    - `PadicComplex` as `UniformSpace.Completion` (complete), and `ContractingWith.exists_fixedPoint`;
    - `discrim_le_zero`.

  Neither library has chordal distances on ℙ^N at all places, slack functions, metric laws,
  canonical metrics of abelian varieties, the Néron–Tate height of an abelian variety of any
  dimension, or the shift scalar.
- Conclusion: no roadmap or library owns the target. HeightsRationalPointsAndObstructions owns the
  general theory the filing compares with, and receives three additions.

## Why part-ii (step 2)

The filing is Part III of a four-part roadmap whose Part I is AmbientAbelianVarieties. It builds on
the objects of Parts I and II and is used by Part IV and by later families. It continues the base
in one direction of supply. Parts I and II are claimed targets with no triage file. ECTP Part II and
ECE Part III were triaged the same way before their bases (base = Part I's name).

## Checks of the filed statements

**Library locators.** I fetched all 33 files the filing names through the sources service at commit
25d68c0, one scratch manifest per file. The package manifest keeps one key, OAI26lib, keyed by
ShaAV/Metric/API.lean. Extraction line = file line + 4. Every filed range starts and ends at the
declarations it names:
- Metric/Slack.lean:21 is `structure Slack` (OAI26lib line 25 of the extraction); `ofBounds` is at
  :173, `exists_majorant_v_finite` at :220, and the file has 227 lines.
- Metric/Sup.lean:20 is `def sup`, an iSup over any index type; :167 is `sup_one_eq_norm`.
- Metric/Size.lean:22 is `wedge`, and `chord` is at :39. Metric/Chord.lean:21–180 runs from
  `wedge_comm` to `Peak.of_chord_lt_one`.
- Metric/Aff.lean:26–105; Metric/Product.lean:16 is `exists_align`, :57 is `le_chord_prod`;
  Metric/Poly.lean:39–108; Disc/Eval.lean:33 is `v_eval_le`, :40 is `v_eval_le_of_isHomogeneous`.
- Metric/API.lean:30 is `MetricLaws`. Its thirteen fields are, in the filed order: `one_le`, `pos`,
  `zero`, `upper`, `lower`, `normer` (with exponent `n.natAbs ^ 2`), `para`, `const`, `dup`,
  `addPoly`, `add`, `nsmul`, `surj`. `slack` and `weight` are `Classical.epsilon` choices
  (:54, :58); `height` is at :63, `MetricKit` at :69 and `chord_add_le` at :131.
- Metric/Proof.lean:92 is `public instance metricKit`, with slack c ^ 2, as filed in step 6.
- Metric/Group.lean:32–230 (`gap` to `exists_torsion_near`); Metric/Rat.lean:19–41;
  Metric/Transport.lean:24–120 (`weight_eq_of` at :88); Metric/Inertia.lean:16 is
  `Rat.chord_inertia [Pads]`, closed by `Pads.residue`; Metric/Height.lean:23–171.
- Line/Shift.lean:24 is `AV.shift` (the recursion as filed) and :31 is `class ShiftLaw` with the six
  fields `ne`, `equivariant`, `isometry`, `left`, `right`, `split`, matching (1)–(6).
- Line/ShiftAlgebra.lean:25–55 (`ratio`, `ratio_zero`, `ratio_one`, `ratio_step`, `ratio_swap`,
  `mixed`); Line/ShiftMetric.lean:21–83; Line/ShiftProof.lean:22 is `shift_unit` and :75 is
  `theorem shiftLaw [MetricKit]`.
- ShaFiniteness/Green/Height.lean:108 is `quadratic_cauchy` (via `discrim_le_zero`), and
  Green/Local.lean:99 is `nonpos_of_quadratic`.
- The route files are those of steps 1–5:
  - Metric/Forms.lean: Nullstellensatz, then the descent "take an independent subset … expansion
    coefficients are fixed, hence algebraic";
  - Metric/Distortion.lean; Metric/Input.lean; Metric/Weight.lean (`DupWeight`, least fixed point);
  - Metric/FirstOrder.lean and Metric/Mixed.lean: mixed differences;
  - Metric/Complete.lean: the closed chordal ball is closed in an affine space over a complete
    field.

**Generality noted in the Lean.** `Slack.«over»` and `Rat.over_size` and `Rat.over_chord` take any
K : Amb, where Amb is the set of all subfields of ℂ (LocalDifferentsThroughEmbeddings, Notation). The filing says "number field".
This is brief G4.

**Mathematics recomputed** (all correct):
- the three-term identity behind the wedge triangle inequality (1.3(a)), expanded;
- the Segre identity of 1.4(f), expanded;
- the telescoping of 1.5(b);
- the 2.8(c) argument: ρ(nx)/ρ′(ny) = q^(n²) bounded forces q = 1;
- the exponents of the ratio step of 3.11(b): x: m + 3; y: (m + 2)(m + 3); t: −(m + 2); v, u: 0;
  w: −1;
- ratio_swap and the "mixed" identity with m² = 2 + Σ d_i²;
- 3.11(c)(3) at m = 0 and m = 1 (law (7));
- m(x + y)² + (x − my)² = (m + 1)x² + m(m + 1)y²;
- step 5's a = n^(φ(p)−1) (Euler: na ≡ 1 mod p for p ∤ n);
- A3's congruence reading of chord_v through the model;
- A2's alignment route.

**G1 (uniqueness of the weight).** r = wt/wt′ satisfies r(nx) = r(x)^(n²) by law (6), since ν_n has
no zero (validity, Part II §4(b)). Laws (4)–(5) give (CC′)⁻¹ ≤ r ≤ CC′, so r = 1. MetricLaws is
monotone in C: (12)–(13) at C′ = 1 force C = 1, and the other laws weaken. The Lean proves only
the chosen-weight form (`weight_eq_of`).

**G2 (the library's height).**
- (i) is LocalDifferentsThroughEmbeddings 4.12(a) with its 3.6(c)(i), the G3 of its triage: psum against Mathlib's weighted
  sum over places. Then `TauCeti.logHeight_eq_finrank_mul_log_absoluteProjectiveTupleHeight`.
- (ii) Symmetry: M_(2,i) presents [2] in degree 4, and AbelianSchemesAndArithmeticModuli A1.5
  gives [2]*L ≅ L³ ⊗ [−1]*L. Then height∘e and ĥ_L both scale by 4 under [2] and lie at bounded
  distance from the Weil height (2.10(e), HeightsRationalPointsAndObstructions §0.19
  `mem_weilHeight`). `TauCeti.tateLimit_unique` identifies them.
- The filing says the Lean states no such identification (its §10 Comparison and §12). M2
  Definition 2.9 asserts it for its canonical metric.

## The manuscript (M2 = OAI26TSF)

- I fetched paper.pdf at 25d68c0 (sha 37b8295c…, the family's file) and build/main.tex into a
  scratch manifest.
- The filing's line numbers do not match. Main.tex lines 84, 783, 1001 and 28783 are macro
  definitions and TikZ code, not text. In main.tex, §1.2 is at line 317 and Lemma 1.3 at 339. The
  PDF text has §1.2 at OAI26TSF line 90.
- Printed locators, checked against running heads:
  - §1.2 "Reduction to the principally polarized case" and (1.1): p. 2 (OAI26TSF lines 90, 99);
  - Lemma 1.3: p. 3 (line 102);
  - §2 "A Galois orbit of small height meeting two residue classes": p. 16 (line 749);
  - the fixed projectively normal embeddings: p. 17 (line 819);
  - Definition 2.9 (Canonical metric) and the paragraph after it on P(x, y), the cube theorem and
    Θ(kx) ≅ Θ(x)^(k²) being isometries: p. 22 (lines 1047–1064);
  - §30 "Proof of finiteness and applications": p. 599 (line 29983).
- The filed §12 summary of these passages is accurate. The brief drops the "l." numbers and cites
  printed numbers only (C2).

## Additions (step 5)

All three target HeightsRationalPointsAndObstructions, on main. Its sections are unchanged at #3027
and #7685.

- **A1 → §0.23.**
  - §0.23 states, and the brief cites:
    - the canonical metric as the unique bounded metric with θ isometric (`isometry`);
    - `change_isomorphism`: θ ↦ αθ rescales by |α|^(−1/(q−1)), which is the filed "cθ_n is not an
      isometry" clause;
    - uniqueness, giving the tensor, dual and homomorphism-pullback laws (`abelian_tensor/sum`).
  - AbelianSchemesAndArithmeticModuli A1.4–A1.5 give the rigidified θ_n and σ and the uniqueness
    of rigidified trivialisations.
  - Not stated: that θ_n for every n, and σ, are isometries. That is the corollary, kept as A1(i).
    Nor is the model metric at good places (A1(ii)) or its coordinate formula (A1(iii)) stated.
  - ArakelovGeometryAndAbelianHeightsPartII §7.1 has the model-metric fact as a Check, "up to a
    constant", over a complete field. Its §5.1 has [n]-invariance of the class (f′^*L̄_f = q′L̄_f).
    That roadmap cites HeightsRationalPointsAndObstructions 39 times and is not cited by it. So it
    is later in the order: comparison only, kept out of the addition's text.
  - Re-scoped: the residue-disc clause of A1 uses the formal chart of §1.15b (Layer 1), while
    §0.23 is in Layer 0 with Needs §§0.18–0.22. It moves to §1.18 with A3.
- **A2 → §0.14a.**
  - Stated:
    - the two-sided bound (`generatorComparison.bound`, `finiteSupport`, log constants zero at
      almost all v);
    - its global height form (Tau Ceti ProjectiveForms.lean);
    - the certificate (Tau Ceti ProjectiveNullstellensatz.lean);
    - the local upper bounds (Mathlib).
  - Not stated anywhere: chord_v on ℙ^N with a Lipschitz bound for forms on any X with one family
    of constants.
  - ArithmeticDynamics §§2.3, 2.34 have the ℙ¹ case over one field. ArithmeticDynamics cites
    HeightsRationalPointsAndObstructions 80 times, and HeightsRationalPointsAndObstructions names it
    once, as a consumer (README line 3021). So the parenthetical comparison must stay out of
    HeightsRationalPointsAndObstructions.
- **A3 → §1.18.**
  - Stated: §1.18 `reduction_injective_torsion`, whose route inverts [n] on the formal kernel.
  - Also stated: NeronModelsAndSemistableAbelianVarieties §5.1, that good reduction makes the
    prime-to-p torsion finite étale, hence unramified. HeightsRationalPointsAndObstructions already
    cites NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 5.1. This covers the filed last
    clause of (iii), so it is a citation, as the filing itself notes.
  - Not stated: (i) chord_v ≤ 1 with equality exactly for distinct reductions on ℙ^N; (ii)
    inertia moves points by chord_v < 1; (iii) torsion separation and division in the residue disc.
  - The Tau Ceti inertia lemmas are the Weierstrass special case.
- **Coordination.** Part II's filing adds (A2) to HeightsRationalPointsAndObstructions §0.25 with
  φ_n : L^(n²) ≅ [n]*L and ψ, the inverses of A1's θ_n and σ. A1(i)'s route must cite A1.4–A1.5,
  because §0.25 comes after §0.23.

## Consumers (census)

I counted citations in the full issue texts (`gh issue list --search "AmbientAbelianVarietiesPartIII
in:body"` returns #42717, #42718, #42719, #42741 and this issue), plus Part IV's "Part III §…"
citations:
- Part IV: §§1–6, §3 (archimedean chord for the torus classes), §5, §6(c), (e).
- ArcsAndDiscs I: §§1–3, 6, 8, 10; §6(d), (e); §10(b).
- ArcsAndDiscs II: §§2–4 and loss2.
- ArcsAndDiscs III: §1(b), (d); §3(c); §4(b)–(e); §5(a); §6(a) law (10); §6(b), (e); §7(b).
- SmallSections III: §1(a), (d); §§3–4; §3(c); §6(b), (c), (e); §7(a)–(b).
- No target cites §9 or §11. The board triages of EllipticCurveTorsorPoints and
  EllipticCurveEnvironmentsPartII already list this part as their consumer.

## Sources (step 6)

- **OAI26TSF** and **OAI26lib**: author-page, certified, the family's keys and files. The service
  recorded url, sha256 and fetch time. I added authors, title, venue, locators, version notes and
  cited_for. `sources check` reports 0 problems.
- No other work is needed. The filing cites no book or paper, and the additions' routes are
  written in it.

## Notes for other jobs (not binding here)

- Part I's triage: G2(ii) of this brief uses Part I's addition (A1)(i), (iv)–(v) to
  SchemeAndStackFoundations §0.3.
- Part II's triage: this part's 3.11(e) would cite "π is a unit of Q, with value 1 at 0" if Part II
  states it as a clause. Its addition (A2) to §0.25 and this part's A1 to §0.23 should use one
  notation for the rigidified isomorphisms.
