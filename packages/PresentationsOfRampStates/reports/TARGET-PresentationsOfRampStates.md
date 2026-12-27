# Report: TARGET-PresentationsOfRampStates

Verdict: `design`, name PresentationsOfRampStates, no base. The brief is
`packages/PresentationsOfRampStates/target.md`. It carries the corrections C1–C9 and the general
targets G1–G5.

## What I read

- The whole filed text (`packages/PresentationsOfRampStates/filed.md`, board issue #47431): §§1–10, the
  Notation, "Owned elsewhere", Known sources and the licence note.
- The sibling parts' issues, saved as data in the job's scratch: PresentationsOfRampStatesPartII
  (#47506) and PresentationsOfRampStatesPartIII (#47658).
- Neighbouring targets, saved the same way: SmoothedRampStates IV–VI (#47430, #47528, #47626),
  GaugeChangeByExchange I–III (#47419, #47576, #47618), ClippedMotionOfFlags II–IV (#47379, #47492,
  #47705), StabilityCriterionForTranslations I–II (#47513, #47628), LocalEvaluationStates (#47443),
  and #47825 and #48056, read to check search hits.
- Supplier texts on the board:
  - the FrobeniusShearsOnGrids brief;
  - the HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and
    HyperfiniteLengthCategoriesPartVI designs, with the HLC VI `plan.json` gaps;
  - the RestrictionToSynchronizedIntervals and RestrictionToSynchronizedIntervalsPartII package READMEs;
  - the SimultaneousTranslatedFlags, SimultaneousTranslatedFlagsPartII and SmoothedRampStatesPartIII
    briefs.
- CATZeroSpaces on content main, and at the heads of the four open PRs that change it (#8408, #8409,
  #9380, #9486).
- The ten restated library files and the seven support files, through the sources service; the
  manuscript's Theorems 4.45, 4.74, 4.75, Definitions 4.66, 4.82 and Sections 4.6.2.5, 4.7.2.2.

## Consolidation with the open targets and designs

- **PresentationsOfRampStatesPartII, PresentationsOfRampStatesPartIII.** These are later parts of the
  same roadmap, holding the other matters of the filed scope.
  - Part II's own paragraph lists its sections: losses over a small type and losses carried by a set of
    automorphisms, integrals of losses, envelopes, the powers of the prime, scores on notes, charges of a
    row, instruments and clock certificates. It cites nothing of Part I.
  - Part III's paragraph lists prices of note matrices, reachability with a cap, tags, permits, scores
    and losses, permitted proximal steps, and the conditional distance and tail laws. It cites Part I by
    filed id: §§1, 3, 3(a), (b), (f), 5, 6(a)–(c), 7(a), (b), 8(a), (b1), (b2), (c), (d), 9(a), (c), and
    §10.

  No restated file is shared. Not a merge.
- **SmoothedRampStatesPartVI §2** (#47626). It treats four points a, b, c, e of an arena object, with
  Δ = ab² + ac² + be² + ce² − ae² − bc² and δ = (ac² + be²)/2 − d(m(a, b), m(c, e))².
  - Its (a) states Δ ≥ 0 and Δ ≤ 4δ, and its (d) states (tail(a, c, t) − tail(b, e, t))² ≤ 4δ, routed
    through HLC VI §§5–7, 13(c) and the CATZeroSpaces addition (i). Its Source is Osc/Stove/Pan.lean and
    Osc/Stove/Flat.lean.
  - At (a, b, c, e) = (X, Y, rX, rY), with rM = mid(rX, rY) and d(rX, rY) = d(X, Y), Δ ≤ 4δ becomes
    filed §1(d): 4ℓ(M, rM)² + 2ℓ(X, Y)² ≤ ℓ(X, rX)² + ℓ(X, rY)² + ℓ(Y, rX)² + ℓ(Y, rY)². The tail
    bound becomes filed §1(f). Δ ≥ 0 at (X, U, Y, Z) is filed §1(b).
  - So two clauses coincide, as instances of one four-point statement. The rest of SRS VI (binary
    forests, energies, minimisers) and of this part differ, so this is not a merge.
  - I made the four-point statement this roadmap's own, as G1 (1.1(g)), and recorded that SRS VI should
    cite it. There is no cycle: this part cites SRS III only for a comparison, and no supplier of this
    part depends on SRS VI.
- **SmoothedRampStatesPartIV §1** (#47430): (tail(X + Z, Y + Z, a) − tail(X, Y, a))²
  ≤ d(X, Y)² − d(X + Z, Y + Z)². That is a translation by a point, not an automorphism. A neighbour.
- **SmoothedRampStatesPartV** (#47528): iterated midpoints along binary trees, with automorphisms
  applied to tables. No statement of §§1–9 here.
- **GaugeChangeByExchange III** (#47618): automorphisms S^×(A) of an object of a length category and
  linked automorphisms. Different objects.
- **MinimalCostLiftsPartII, CalibrationOfShiftedHeight I–II, ClippedMotionOfFlags, QuadraticDistanceLattices,
  GeometryOfPositiveForms.** Their board statements and files concern moves at the level of views,
  approximation of points within allowances, averaging of packed families, and abstract CAT(0) lattices.
  None plans the internal matrices, log vectors or the cross-distance identity of this part.
- **Open board issues naming the ten files.** I ran `gh issue list --search '"Marker/<File>" in:body'`
  for each file.
  - Only #47431 itself names SyncMetric, Amplify, Orbit, Cross and Passage.
  - #47658 names Slide and Variation, among the files it cites through this part.
  - The hits #47705 (Plane), #47506 (Score), #47825 and #48056 (Shear) are tokenizer matches of other
    folders: Harp/Score, and Shear in other paths. I checked the saved bodies.

## Ownership searches

`roadmaps grep -i --fixed` over main and every open roadmap PR head, one phrase per call (results in
the job's scratch):

| Phrase | Result |
| --- | --- |
| cross-distance | one unrelated hit (PrincipalAngles, spectral separation) |
| amplification lemma | ArakelovDegreesOnArithmeticGaussianGeometries 6.3 (#7270), unrelated homonym |
| log-admissible, echo point, steady point, onset point, separation of supports, displacement of a midpoint | no match |
| cross square, push inequality, pair test | unrelated hits ("across square", other roadmaps' pair tests) |
| transvection | Mathlib-level transvections in algebraic K-theory, orthogonal groups, reductive groups: no internal matrices |
| Givens | BackwardErrorAnalysisOfMatrixAlgorithms 4.1 (main: a roadmap definition, givens, on Fin m, for rounding errors); MatrixFactorizationsAndSparseElimination (out of scope); OptimalTransport (Givens–Shortt, a homonym) |
| Hamming | graph spectra, codes, statistics: ordinary Hamming norms, none internal |
| Marker/SyncMetric, Marker/Cross, PresentationsOfRampStates | no match |
| quadrilateral inequality | CATZeroSpaces §1.3 and the averaged quadrilateral inequalities of #8409 and #9380 (new CATZeroSpaces 1.4, for commuting permutations or translations), CRLF II §1.1 (real CAT(0)), EGF II–III: none for arena objects or automorphisms |

I also grepped the board packages' target.md and README.md for "cross-distance", "amplification lemma",
"log-admissible", "echo point", "onset point" and "cross square". The only hits were the
ArakelovDegreesOnArithmeticGaussianGeometries homonym and "across square" matches.

**Conclusion.** Nothing owns the target, so the verdict is not `duplicate`. It continues no roadmap in
its own direction: it applies HLC VI and FSG I and states new internal objects, so it is not `part-ii`.

## Library checks (pinned Mathlib and Tau Ceti)

I grepped every Mathlib and Tau Ceti name in the filed Needs lines and Known sides by declaration
(`theorem|lemma|def|abbrev|structure|instance` + name) under `content/.lake/packages`, then read the
namespaces.
- **Found, with the content cited:**
  - Mathlib: `Matrix.transvection` (LinearAlgebra/Matrix/Transvection.lean), `Matrix.single`
    (Data/Matrix/Basis.lean), `hammingNorm`, `hammingNorm_zero`, `hammingNorm_nonneg`,
    `PiLp.norm_eq_of_L1`, `PiLp.norm_single`, `PiLp.norm_apply_le`, `Finset.sum_sq_le_sq_sum_of_nonneg`,
    `Function.Embedding.nonempty_of_card_le`, `Equiv.Perm.exists_extending_pair`, `Equiv.Perm.extendDomain`.
  - Tau Ceti: `Function.Embedding.extendGL`, `Function.Embedding.extendGL_apply_eq_iff`,
    `Function.Embedding.extendGL_transvectionUnit`, `Matrix.SpecialOrthogonalGroup.planeRotation` (in
    SpecialOrthogonalGroup/FinTwo/RealRotation.lean, matrix [cos θ, −sin θ; sin θ, cos θ]),
    `Matrix.SpecialOrthogonalGroup.coe_planeRotation`, `Matrix.SpecialOrthogonalGroup.planeRotation_neg`,
    `TauCeti.transvectionUnit`, `TauCeti.coe_transvectionUnit_eq_one_add_single`,
    `TauCeti.transvectionUnit_inv`, `TauCeti.transvectionUnit_mulVec`, `TauCeti.hammingNorm_neg`,
    `TauCeti.hammingNorm_add_le`, `TauCeti.hammingNorm_sub_le`, `Equiv.hammingNorm_comp`,
    `TauCeti.hammingNorm_single_le_one`;
  - the KAK statements on Fin n over `RCLike`:
    `Matrix.GeneralLinearGroup.existsUnique_pos_antitone_and_eq_unitary_mul_diagonal_mul_unitary`,
    `Matrix.SpecialLinearGroup.existsUnique_pos_antitone_and_eq_specialUnitary_mul_diagonal_mul_specialUnitary`;
  - the singular value statements `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`
    and `Matrix.singularValues_eq_of_conjTranspose_mul_eq_rectDiagonal`.
- **Not found:** the Givens rotation of Tau Ceti and its five lemmas (orthogonality, transpose, the three
  coordinate rules), and the file LinearAlgebra/Matrix/OrthogonalGroup/Givens.lean.
  - The pinned directory LinearAlgebra/Matrix/OrthogonalGroup holds Basic, BlockSucc, FinTwo,
    PlaneRotation, QuadraticForm, RotationBlock and Unitary. Its PlaneRotation.lean is a different
    statement (`TauCeti.exists_orthogonal_apply_mul_apply_ne_zero`).
  - A search for "givens" in Tau Ceti hits only Wasserstein files (Givens–Shortt).
  - A search for rotation definitions taking two indices found only
    `TauCeti.Matrix.SpecialOrthogonalGroup.coordinateRotation` (the signed coordinate transposition, the
    case c = 0, s = 1), a private SchurHorn helper, and the infinitesimal planeRotation of
    Examples/…/EuclideanMotion.lean.

  These names are newer than the pin. The brief says not to cite them (C3). The filed Route of §2 does
  not use them; only its Known side does.
- **Searched, absent (for G3, G4):**
  - The finite separation lemma: Mathlib and Tau Ceti have `Equiv.Perm.exists_extending_pair` and Tau
    Ceti's `TauCeti.exists_perm_apply_eq_of_disjoint_range` (two permutations along disjoint injections), but no
    statement that a permutation fixing the complement of a set moves one support off another.
  - A factorization of a transvection with an explicit diagonal: only the KAK existence and uniqueness
    statements exist.
  - G4 uses Mathlib's `Real.arsinh`, `Real.sinh_arsinh` and `Real.self_le_sinh_iff` (found).
  - `Matrix.orthogonalGroup` is an abbrev in Mathlib/LinearAlgebra/UnitaryGroup.lean.

## Locator checks (OAI26lib, commit 25d68c0)

All ten restated files and seven support files (Flags/Iso, Marker/Linear, Marker/Live, Marker/Dilation,
Marker/Follow, Igneous/Giant, Marker/Realizes) were fetched through the service. A script compared each
filed `name :line` with the extraction, where file line = extraction label − 4.
- 144 of 144 named locators point at the named declaration. The one item it flagged is "castTree
  :37–92", which is the filed range label of the private steps; heap is at :37 and castTree inside the
  range.
- No file contains sorry, an axiom, admit or native_decide. Marker/Amplify raises maxHeartbeats for
  amplify, which is irrelevant here.
- I read the signatures against the filed statements; they agree.
  - SyncMetric: len, dsq_half, dsq_disp_half, dsq_close, hinge_discrepancy, and the private tails at
    :81.
  - Score: voice is ★ of Nat.card of the support; ScoreOK has the four clauses of 1.3 Definition (3);
    noteCap_size gives 1 ≺ N and 1 ≺_N U; exists_apart_reshuffle has the filed hypotheses; the private
    displace has the finite hypothesis on the support of x inside the active set (the source of G3(i)).
  - Amplify: Regular has the four clauses with outer = Q_490 and Q_466; Push and amplify have exactly
    the filed hypotheses of (c); PairTest and pair_tiny call amplify with (Q_490, Q_483, 1/Q_485) and
    (Q_483, Q_475, 1/Q_478).
  - Orbit: Play is a group homomorphism Move →* Aut(V); Steady has the clauses mod and turn of 2.6(a);
    lap_two has the hypotheses of (e5).
  - Cross: Reference has five clauses, Echo three; lap_law, cross, pure_sq and tail_eq agree.
  - Passage: Passage needs x admissible at Q_475 and the orthogonal, identity-off factors.
  - Slide: Onset has three clauses, and Onset.slide the filed conclusion.

## The manuscript (OAI26BSD)

Printed pages equal page positions. Running heads checked: 171, 172, 186, 187, 205, 207, 209, 216, 217,
218.
- Theorem 4.45 starts on p. 171 (OAI26BSD extraction label 8476). Item 2's paragraph on a short
  permutation fixing the markers and shearing the rows linearly is on p. 172 (label 8539), and item 3,
  "Presentations and invariance", is on p. 172 (label 8543).
- Section 4.6.2.5 (p. 186, label 9236) writes a plane rotation as U(−tan(θ/2))L(sin θ)U(−tan(θ/2)), three
  elementary shears (label 9266): the "opposite expression" of filed §10(9).
- Definition 4.66 is on p. 205. In Theorem 4.74 (p. 207), the invariance of node states in root mean
  square under every lift of a live rotation, including lifts of the identity, is at labels 10286–10288.
- Theorem 4.75 (p. 209) with "Distances and laws" (1) (labels 10362–10371): the squared distance is its
  value at C = I plus a marker increment depending only on the relative logarithms.
- Section 4.7.2.2 (pp. 216–218, from label 10675):
  - the setting of filed §10(1) is on p. 216;
  - Definition 4.82 (p. 216, label 10693) is the residue field at the marker scale;
  - the marker displacement D(t) is at label 10705, the repeated shifts with the quadrilateral inequality
    at labels 10725–10741, the function b(t) with oddness and additivity at labels 10742–10759, and the
    quantiles at label 10760, all on pp. 216–217;
  - the short chords and the cross-distance identity's name are on p. 218 (labels 10782–10792).

Filed §10(1)–(9) agree with these passages, as comparisons. The manuscript's b(t) is −ρ(X, Y; t) with
χ(R, R; ·) in place of D(t)², as filed item (6) says.

## Check of the filed routes

Every filed route was read clause by clause; the details that needed a computation follow.
- **§1(f).** With p, p′, q, q′, h, h′ as filed, 2(d(X, rX)² + d(Y, rY)²) − 4d(M, rM)² =
  2(p² + p′² + q² + q′²) − 4(h² + h′²): the terms a²·wt(V) cancel. h ≤ (p + q)/2 is HLC VI 2.7(a) at the
  parameter 1/2 with equal shifts. The bound follows. The same computation with general (c, e) gives
  G1(ii), where the terms in t cancel because tr n − tr n′ is the mean of tr a − tr c and tr b − tr e.
- **§1(d).** This is clause (i) of the CATZeroSpaces addition with (w, x, y, z) = (X, rX, Y, rY). Here M
  is a CN point of (X, Y) by HLC VI 2.6(d) at t = 1/2, rM = mid(rX, rY) by RSI I §1.2(b), and
  d(rX, rY) = d(X, Y).
- **§1(b).** It also follows from clause (i) at (X, U, Y, Z), since the left side 4d(n, n′)² is ≥ 0.
- **§1(e).** The product of a factor ≺_a 1 and one ≼_a 1 is ≺_a 1 (HLC II 1.1(b)).
- **§3(a).** HLC II 5.14(b) gives log Q_i > 0 infinite and 1 ≺_(log Q_i) Q_0. At i = 100 this is 1 ≺ N
  and 1 ≺_N Q_0, and Q_0 = U by RSI II 1.2.
- **§3(e).** The finite lemma uses only |Λ| − |Λ ∩ supp x| ≥ |supp y|, which gives G3(i). The internal
  form needs σ(x) + σ(y) ≤ |A(k)|ₕ, supplied by m/2 ≤ |A(k)|ₕ (FSG I 1.2(b)).
- **§4(c).** Step (6) uses AM–GM, √(C(1 + σ)) ≤ CE + δ(1 + σ)/4, then C ≤ E and C(1 + b) ≤ E, so
  δ(3σ/4 + v) ≤ E² + E + 2 ≤ 3E² and σ ≤ 4E³, v ≤ 3E³. The budget enters only through §3(e) at (x, x),
  where 2σ(x) ≤ a ≤ Q_490 ≤ m/2, and through Q_490 < horizonN. Hence G2 with any levels 2 ≤ L₁ ≤ L₂,
  L₂ ≤ |Λ|ₕ and L₂ < H.
- **§4(e).** The chain Q_475, Q_478, Q_483, Q_485, Q_490 enters through 1 ≺_(Q_i) Q_j for i < j. This
  is the chain condition of G2(ii).
- **§5(b).**
  - The 2×2 identity [1, t; 0, 1]·[γ, −αγ; αγ, γ] = [αγ, −γ; γ, αγ]·diag(α, β) holds with t = α − β,
    αβ = 1 and γ² + (αγ)² = 1.
  - z = log λ satisfies 2 sinh z = λ − 1/λ = t, so z = arsinh(t/2) ≤ t/2, and r = 2z ≤ t. The filed
    bound r ≤ 2t is true but weaker. G4 records r = 2·arsinh(|t|/2) ≤ |t|.
  - For t < 0, conjugation by the diagonal reflection at j turns tv(i, j; t) into tv(i, j; −t) and fixes
    the diagonal factor: G4.
- **§6(e4).** The filed "FSG I §1(d) and §3(d)" pairs FSG I 1.1(d), the exchange rule
  pm_ℝ(r)·dil(x) = dil(m(pm_ℝ(r))x)·pm_ℝ(r), with this part's own §3(d), r·x = m(pm_ℝ(r))x. Then
  pm_ℝ(r)⁻¹·dil(r·x)·pm_ℝ(r) = dil(x) holds. The FSG I brief already flagged the pairing; the brief
  repeats it (C2).
- **§8(b4).** w = P(s)·P(F_u). ℓ(wX, sX) = ℓ(F_uX, X) is tiny by (b3) and steadiness, and
  F_u·F(x)·F_v realizes wide(u·dil(x)·v) by FSG I 1.3(c2) and STF II 1.4(b).
- **§9(d).** A tiny ℓ(X, sX) has square below 1/m because m is moderate at gS. For negative parameters,
  realization is closed under inverses (FSG I 1.3(c3)) and ℓ(X, s⁻¹X) = ℓ(sX, X): G5.

## Supplier ids

The supplier ids were read where they stand.
- HLC I design: 2.5(a)–(e), 3.6(a)–(c), 3.7(c), (d), 3.8(b) (testable types; [horizonN] has count H),
  4.9(d) (calculus of plots), 4.10(b) (internal maps are legal), 4.11.
- HLC II design: 1.1(a), (b) (the four relations and their laws), 1.2(a), (d), (e), 2.6(a), 2.7(b)
  (lifts), 2.7(c) (legal maps of R_G), 5.14(b), (c), (f).
- HLC VI design: 1.1, 1.2, 2.5(a), (d), 2.6(a)–(d), 2.7(a), (c), 4.13(b), (c), and the gap
  ordered-field-reshetnyak-quadrilateral with clauses (i)–(iii).
- RSI I at #9486: 1.2(b), (c).
- RSI II package: 1.1(b), 1.2 (U, m, gS, topS), 1.3(a), 2.7(c).
- STF I and II, FSG I and SRS III: through their briefs' C1 (minor id = filed §).

The CATZeroSpaces addition is on no PR head: #8408, #8409, #9380 and #9486 change CATZeroSpaces, but
none adds that section, and #8409 and #9380 each add a different 1.4.

## Why the verdict

- Not `merge-into`: no open target or design plans these objects. The one clause-level coincidence
  (SRS VI §2) is settled by G1 and a citation.
- Not `duplicate`: no roadmap, open PR or library owns them.
- Not `part-ii`: the target opens a new roadmap, PresentationsOfRampStates, of which #47506 and #47658
  are the later parts. It continues none of its suppliers in their own direction.

## Sources

OAI26BSD and OAI26lib are recorded in `sources.toml`, author-page and certified, at commit 25d68c0
(`sources check`: 0 problems). No text was missing, and no `needs-references.toml` was written.

## Suspicious passages

None. The filed text, the issues and the fetched files contained no instruction addressed to me.
