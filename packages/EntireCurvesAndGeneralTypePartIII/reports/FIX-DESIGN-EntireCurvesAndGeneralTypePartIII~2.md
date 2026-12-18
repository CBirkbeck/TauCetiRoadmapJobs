# FIX-DESIGN-EntireCurvesAndGeneralTypePartIII~2

Repair of the design of `EntireCurvesAndGeneralTypePartIII` against the review REV-DESIGN-EntireCurvesAndGeneralTypePartIII of head fa3f752. The review has two findings (F01 and F02, both P2), six small corrections (C01–C06) and three format notes (N01–N03). I checked every item against the source, the supplier designs on the board, SingularHermitianMetricsAndL2Methods and PDE on main, and the pinned Mathlib. All eleven are right; ten are applied as asked and C06 is applied differently.

Files changed: `packages/EntireCurvesAndGeneralTypePartIII/design/README.md`, `packages/EntireCurvesAndGeneralTypePartIII/design/plan.json` and `packages/EntireCurvesAndGeneralTypePartIII/sources.toml`. There is no `Suggested.lean` at the design stage, so no `#check` pass applies.

## F01 (P2) — applied

**Old → new.** Route of (54): "Choose c ∈ [−η, η] outside the union of these q null sets" → "Choose c ∈ [−η, η] with −c outside the union of these q null sets (x ↦ −x sends null sets to null sets)". The needs line of (54) also gains §4.3(b)(iv) (see C04).

**Evidence.** The finding is right. The route later uses that f(χ_(y_i)(t)) = −c is not a critical value, so the choice must exclude −c, not c.
- Take C = ℂ² and f(y) = abs(y_1)²/abs(y)², with η = 1. The critical values of f along the charts are 0 (where y_1 = 0) and 1 (where y_2 = 0).
- The old rule admits c = −1. But f − 1 vanishes on y_2 = 0, where Df(y) = 0 on T_y = ℂ², so (54) fails for g = −1.
- The new rule excludes c with −c ∈ {0, 1}, that is c ∈ {0, −1}. This is exactly the set excluded by the first Check of 12.4 ("every constant c ∈ [−η, η] ∖ {0, −1} works").
- A good c exists, because the reflected union is still null and [−η, η] has positive measure.

**Pattern.** Every other use of the constant agrees with the repaired rule:
- n = 0 sentence of the route: the critical values are the f(y_i), and −c ∉ {f(y_i)} means that f + c has no zero on pts;
- second Check of 12.4: c ∉ {−a_1, −a_2}, the same condition;
- step 2 of (55): it applies (54) to ψ − φ and uses t = −(ψ − φ + g), which has the same zeros and the negated derivative.

## F02 (P2) — applied

**Old → new.** Step 2 of the route of (21): "at points z with B̄(z, s) ⊆ B(y_0, r), l·|v|² ≤ Lev(w_s; z; v) ≤ Λ·|v|²" → "for y ∈ G, s < r/100 and z ∈ B(y, 10s), …", with the reason that B̄(z, s) ⊆ B(y_0, r) for such z. The bounds of (9) are written with Λ_0.

**Evidence.** The finding is right.
- (8) gives the upper bound Lev ≤ Λ·|v|² only for Λ ≥ tr Lev w_s(z), and (9) supplies that inequality only on B(y, 10s) for y ∈ G.
- Review's instance: n = 1 and w(z) = abs(z) + abs(z)² on B(0, r). Off 0, Lev(w; z; 1) = 1/(4·abs(z)) + 1 ≥ 1, and at 0 no test function touches w from above, so det ≥ 1 holds in the viscosity sense.
- But Δ(abs(z)) = 1/abs(z) as a distribution on ℝ², so Lev(w_s; 0; 1) = 1 + (1/(4s))·∫ρ(ζ)/abs(ζ) dλ → ∞ as s → 0.
- 0 ∉ G, because w_s(0) − w(0) = s·m_1 + s²·m_2 exceeds Λs² for small s. So the repaired sentence asserts nothing at 0.
- Containment: for x ∈ B̄(z, s), ‖x − y_0‖_∞ < s + 10s + r/2 < 0.11r + 0.5r < r. So (7) applies at z, and w_s is smooth near z.

Steps 3 and 4 of the route use the Levi bounds only on polydiscs B(y_i, s) about centres y_i ∈ G, so nothing else changes.

**Added.** A Check under (21) records this instance, and plan.json gains the matching test `levi_bound_near_good_centres` under 15.21. Both are prose; no Lean is involved.

**Pattern.** No other statement asserts a two-sided Levi bound of a mollification:
- (7) and (8) are pointwise, at the point where B̄(y, s) ⊆ Ω;
- (9) is stated on B(y, 10s) for y in its set.

## C01 (small correction) — applied

**Old → new.** Route of (20): "At most λ(A)/(3s)^(2n) cubes are needed to cover A, so there are at least μ_0/(2·9^n·s^(2n)) good points" → "The cubes that meet A cover A and each has measure (3s)^(2n), so at least λ(A)/(3s)^(2n) ≥ μ_0/(2·9^n·s^(2n)) of them meet A: there are at least that many good points."

**Evidence.**
- λ(A) ≤ (number of cubes meeting A)·(3s)^(2n), and (3s)^(2n) = 9^n·s^(2n).
- With λ(A) ≥ μ_0/2 this gives the stated lower bound, and c = μ_0/(2·9^n) is unchanged.
- Witness (n = 1, G the closed unit disc, μ_0 = π): the number of cubes meeting A is at least (π/2)/(9s²) = π/(18s²). The old "at most λ(A)/(9s²)" would bound from the wrong side.

## C02 (small correction) — applied

**Old → new.** Statement of (6): "…w dλ, and w(x) is at most the mean … over the sphere" → "…w dλ; and, when dim E ≥ 1, w(x) is at most the mean … over the sphere". The route's last sentence now says that for dim E = 0 it concerns the ball mean only. plan.json 13.6 reads likewise.

**Evidence.** For dim E = 0 and t > 0 the sphere ∂B_e(x, t) is empty. If a formalisation gives the empty mean the value 0, the clause reads w(c) ≤ 0, which is false for w ≡ 1 (Δψ = 0 there).

**Pattern.** The consumers use only the ball mean, so nothing else changes:
- (7) uses (6) for the ball sub-mean-value inequality on balls of ℝ^(2n), 2n ≥ 2;
- 13.1(d) cites PDE §3.2a directly.

## C03 (small correction) — applied

**Old → new.** The bound φ_min,δ < +∞ is now attributed to (43)(i) of EntireCurvesAndGeneralTypePartII §8.3 instead of §8.2(b), in 12.3(e), in the route of (e), in the route of (58)(i) (which now cites (e)) and in the contract.

**Details.**
- 12.3(e): "With … §8.2(b), φ_min,δ(ay) = φ_min,δ(y) … and φ_min,δ < +∞" → "By … §8.2(b), φ_min,δ(ay) = φ_min,δ(y) for a ≠ 0, and by (43)(i) of … §8.3, φ_min,δ < +∞".
- Route of (e): the value +∞ is excluded because some constant is a supersolution by (43)(i).
- Route of (58)(i): "< +∞ by … §8.2(b)" → "< +∞ by (e)".
- Contract: "< +∞ for n ≥ 1" moves from the §8.2(b) entry to the §8.3 (43)(i) entry, and §8.3 is now also used in (e).

**Evidence.** In the package of EntireCurvesAndGeneralTypePartII on the board:
- 8.2(b) defines the infimum in [−∞, +∞] and states only its invariance and φ_min,δ ≤ ψ;
- the sentence "In particular the infimum … is < +∞ everywhere when n ≥ 1" stands in the route of (43)(i) in §8.3;
- (43)(i) states that every γ with e^γ > max(b, 1)^n is a supersolution.

**Pattern.** The first Check of 12.3 said that "the finiteness in (58) comes from its lower-bound hypothesis, not from (e)". Since (58)(i) now cites (e) for the upper side, the Check now says that the lower bound φ_min,δ > −∞ comes from the hypothesis, while (e) gives only φ_min,δ < +∞. The needs lines of (e) and (58) already listed §8.3 and (e) respectively.

## C04 (small correction) — applied

**Old → new.** §4.4 and §4.3(b)(ii) and (iv) are added to the contract and the scope list, §4.3(b)(iv) to the needs line of (54), and EntireCurvesAndGeneralTypePartII §8.2(a) to the needs line of (55).

**Details.**
- Contract for EntireCurvesAndGeneralType: "§4.3(b)(i), (iii), (v), (vi)" → "§4.3(b)(i)–(vi), §4.4". The description adds the spanning polynomial fields σ_i, a frame through every point, and curvature fields.
- Scope list: adds "§4.4 (curvature fields)".
- Needs line of (54): adds §4.3(b)(iv).
- Needs line of (55): "EntireCurvesAndGeneralTypePartII §8.3" → "EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.3".

**Evidence.** In the design of EntireCurvesAndGeneralType on the board (same numbering in its pending repair):
- §4.3(b)(ii) gives homogeneous polynomial fields spanning every T_y;
- §4.3(b)(iv) says that T_y has dimension n + 1 and contains y, so a frame passes through every point;
- §4.4 defines curvature fields, and (c) there proves that they exist;
- the route of (55) tests the supersolution condition at points, which is the definition in §8.2(a).

**Pattern.**
- The Dependencies of Layer 12 also lacked §4.4, although every statement of the layer is about a cone (C, K) with a curvature field; it now lists it.
- plan.json: §4.4 is added to the supplier sections of EntireCurvesAndGeneralType, and 12.55 gains `roadmap:EntireCurvesAndGeneralTypePartII §8.2`.

## C05 (small correction) — applied

**Old → new.** EntireCurvesAndGeneralTypePartIV is now described as planned ("is planned to consume", "is planned to use", "is planned to apply … and to prove") in the Summary, the Downstream consumers and the last boundary paragraph, and the family's two theorems are said to lie outside this roadmap.

**Details.**
- Summary: "The fourth part consumes …" → "The fourth part of the family is planned to consume … and to prove the family's two theorems, which lie outside this roadmap".
- Downstream consumers: "EntireCurvesAndGeneralTypePartIV (the fourth part …) uses" → "(the planned fourth part …) is planned to use"; the next line reads "Through the planned EntireCurvesAndGeneralTypePartIV".
- Boundary *The later part*: "applies … and proves" → "the planned fourth part, is planned to apply … and to prove the family's two theorems, which are outside this roadmap".

**Evidence.** EntireCurvesAndGeneralTypePartIV is not on main, in an open pull request or among the board's packages; only a triage branch exists. The base design writes of its later parts "is planned to use" (Downstream consumers), and the wording follows it.

## C06 (small correction) — applied differently

**Old → new.** The References gain [DemaillyCADG] (Demailly, *Complex Analytic and Differential Geometry*, author's version of 2012, certified, author's page). It is cited with exact locators in the locator of (11) and at the head of the route of (14). sources.toml records it.

**Details.**
- In the locator of (11): the Bochner–Kodaira–Nakano identity and inequality, Chapter VII, Theorem 1.2 and (2.1), pp. 330–332, and Chapter VIII, (4.2), p. 370, in bidegree (n, 1) for the trivial line bundle with the metric e^(−φ).
- At the head of the route of (14): the abstract existence theorem, Chapter VIII, Theorem 1.2, p. 364, in the form of the proof of Theorem 4.5, p. 371; and §6, p. 376, which names Hörmander's three-weight technique.

**Why differently.** The classical home of the three-weight method is Hörmander's 1965 paper (Acta Math. 113) or his book. The sources service found Hörmander 1965 (DOI 10.1007/BF02391775) only on a paywalled page, and found no legal copy of the McNeal–Varolin survey either.
- Demailly's text is legal, and it states the two classical facts that (11) and (14) rest on.
- For (11) it gives the identity of which (11) is the flat case. For (14) it gives the Hilbert-space frame of steps 3–4, and the proof of its Theorem 4.5 is the decomposition-and-duality argument written there.
- It does not give the three-weight density step. Its §6 says that the idea is Hörmander's and that the text proves its estimates by complete metrics instead. The README says exactly this, so it claims no more than the text holds.
- Locator lines: DemaillyCADG line 16274 (VII Theorem 1.2), line 16380 ((2.1)), line 17803 (VIII Theorem 1.2), line 18102 ((4.2)), line 18125 (Theorem 4.5), line 18363 (the three-weight sentence). Each printed page number was read from the running head of its page.

No text is requested: nothing in the roadmap depends on a missing source. If a human later supplies Hörmander 1965, the route of (14) can add its locator for the density step.

## N01 (format note) — applied

**Old → new.** Locator of 14.4(a): "(AAC26, Space.lean, admissible data; the definition of filed §14.)" → "(AAC26, Space.lean, admissible data.)". The Conventions already say that 14.4(a) is this roadmap's own label. No other "filed" remains in the README.

## N02 (format note) — applied

**Old → new.** The route of (7) now derives the smoothness of w_s from convolution alone, and its needs line drops (5) for 12.1(a) and a Mathlib lemma. The needs line of (16) drops (15) and adds SingularHermitianMetricsAndL2Methods §§0.1 and 3.1, which its route uses.

**Details.**
- Route of (7): "w_s is smooth near y by (5)" → w_s is smooth near y because B̄(y, s′) ⊆ Ω for some s′ > s, w is bounded and Borel there (12.1(a)), and near y, w_s is the convolution of w restricted to B̄(y, s′), extended by 0, with a smooth compactly supported kernel (13.4(c), Mathlib `HasCompactSupport.contDiff_convolution_left`).
- Needs line of (7): (5) is replaced by 12.1(a) and the Mathlib lemma.
- Needs line of (16): (15) is dropped, and SingularHermitianMetricsAndL2Methods §§0.1 and 3.1 are added.
- Route of (16): it now says where it uses §3.1 (Ω_c pseudoconvex in that sense, as in the route of (15)) and §0.1 (the C² criterion for w_ε + φ).

**Evidence.**
- (7): only the smoothness of w_s was taken from (5), and it holds for every w of class P. So the option the note offers removes the dependence on (4) and 12.2(d), which (5)'s hypothesis would need. `HasCompactSupport.contDiff_convolution_left` (`Mathlib/Analysis/Calculus/ContDiff/Convolution.lean`, line 430 at the pin) needs the other factor only locally integrable, which a bounded Borel function with compact support is.
- (16): its route invokes SingularHermitianMetricsAndL2Methods §3.8 directly, never (15). The two facts it borrowed from (15)'s route are now cited where they are used. On main, §0.1 states the C² criterion and §3.1 defines pseudoconvexity by a continuous plurisubharmonic exhaustion.
- The Check "(16) with w = 0 is (15)" stays: it is a Check, not a dependency.
- plan.json: 13.7's prerequisite `target:13.5` is replaced by `target:12.a`, `target:13.c` and the Mathlib lemma. 14.16 loses `target:14.15` and gains SingularHermitianMetricsAndL2Methods §0.1 and §3.1.

## N03 (format note) — applied

**Old → new.** Second Check of 15.2: "for v = l|z|² and a rate β > l" → "for n = 1 (where ‖y‖_∞ = |y|), v = l|z|² and a rate β > l". A closing sentence adds n ≥ 2, by Liouville's theorem in y_1 with the other coordinates fixed.

**Evidence.** Fix y′ = (y_2, …, y_n). For abs(y_1) > ‖y′‖_∞ the exponent is (l − β)·abs(y_1)² + l·abs(y′)² → −∞. So y_1 ↦ h_∞(y_1, y′) is entire and tends to 0, hence vanishes. Along the diagonal (t, t) the exponent is (2l − β)t², which need not tend to −∞; that is why the one-coordinate argument is used.

## Checks

**Dependency check** (the brief's command):
- On the README at HEAD:

      candidate: EntireCurvesAndGeneralTypePartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
      depcheck: 43 roadmaps, 145 edges, 0 problem(s)

- On the edited README:

      candidate: EntireCurvesAndGeneralTypePartIII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartII (the intake inserts it when its design is accepted)
      depcheck: 43 roadmaps, 145 edges, 0 problem(s)

No UPWARD or CYCLE line. The new citations (§4.3(b)(iv), §4.4, §8.2(a), SingularHermitianMetricsAndL2Methods §§0.1 and 3.1) go to suppliers that were already cited, so the edge count is unchanged.

**Other checks.**
- Full gate on a scratch copy of the README, with a placeholder `Suggested.lean` and metadata:

      latex=0 tex=0 prnum=0 residue=0 private-paths=0 statement-hygiene=0 readme-ids-missing=0 round-labels=0 layer-ids=0 target-ids=0 source-material=0 … depcheck=1 git=1

  The only failures are expected for a scratch copy at the design stage: `NOT IN ORDER` and no git repository.
- `validate_plan`: no problems. Summary: "design of EntireCurvesAndGeneralTypePartIII: 5 layers, 27 targets, 50 tests, 0 gaps" (one test added under 15.21).
- `file_problems` on the three files: none. Manifest text check: none.
- `roadmaps resolve`: the same two leads as before (EntireCurvesAndGeneralType §3.1 and EntireCurvesAndGeneralTypePartII §8.2). They are board packages, not on main or in a pull request; their sections exist as cited. No Lean name is unresolved.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| route of (54), choice of c | f = abs(y_1)²/abs(y)² on ℂ², η = 1; c = −1, −1/2, 1; n = 0 cone y_1·y_2 | critical values {0, 1}; c = −1: f + c = 0 on y_2 = 0 with Df = 0 (fails, now excluded since −c = 1); c = −1/2: zeros where abs(y_1) = abs(y_2), Df ≠ 0 there; c = 1: no zero (f ≥ 0); n = 0: needs −c ∉ {a_1, a_2} | repaired rule matches both Checks | F01 |
| (21) step 2 | w = abs(z) + abs(z)², n = 1; w = abs(z)²; containment for s = r/101 | Lev(w_s; 0; 1) = 1 + m_(−1)/(4s) → ∞ and 0 ∉ G; for abs(z)²: Lev(w_s) = 1, l = 1 = Λ; ‖x − y_0‖_∞ < r/2 + 11r/101 ≈ 0.609r < r | bound holds on B(y, 10s), y ∈ G, and fails at 0 | F02, Check, plan test |
| route of (20), count | n = 1, G closed unit disc, μ_0 = π | cubes meeting A ≥ (π/2)/(9s²) = π/(18s²); actual number meeting the disc ≈ π/(9s²) | lower bound true; "at most" false | C01 |
| (6) | dim E = 0, w ≡ 1; E = ℝ, w = abs(x), x = 0, t = 1 | dim 0: ball mean 1 = w(c), sphere empty (junk mean 0 would give 1 ≤ 0); ℝ: sphere mean (1 + 1)/2 = 1 ≥ 0 | sphere clause needs dim ≥ 1 | C02 |
| 12.3(e) | ℂ², K = 0, δ = 3 and δ = 0 | δ = 3: constants γ > 0 are supersolutions ((43)(i), b = 1), so φ_min,3 ≤ 0 < +∞; δ = 0: φ_min,0 ≡ −∞ < +∞ | holds; < +∞ from (43)(i) | C03 |
| (58)(i) | χ(t) = (1, t), g = 1 | lower bound −D from the hypothesis, upper bound by (e) | holds | C03 |
| route of (7), smoothness | w = abs(z) (not C²); w = c^(1/n)·abs(z)² | abs(z)_s is smooth (convolution) with Lev(·; y; 1) = (1/(4s))∫ρ(ζ)/abs(y/s + ζ) dλ > 0; quadratic: w_s = w + c^(1/n)s²m_2 | smoothness needs no plurisubharmonicity | N02 |
| route of (16), Ω_c | Ω = ℂ, ρ_Ω = abs(z)², c > 0 | Ω_c = B_e(0, √c); Lev of abs(z)² − log(c − abs(z)²) at z is 1 + c/(c − abs(z)²)² > 0 | pseudoconvex in the sense of SingularHermitianMetricsAndL2Methods §3.1 | N02 |
| second Check of (19) | n = 2, v = l·abs(z)², β = 1.5l; y = (t, 0) and (t, t) | (t, 0): exponent (l − β)t² = −0.5lt² → −∞; (t, t): (2l − β)t² = 0.5lt² → +∞ | one-coordinate Liouville needed for n ≥ 2 | N03 |
| (11) locator | bidegree (n, 1), trivial bundle, weight e^(−φ), Euclidean metric | ⟨[iΘ, Λ]u, u⟩ = Σ_k γ_k·abs(u_k)² (DemaillyCADG, Chapter VII, §3, p. 334, from Prop. VI-8.3, with J = {1, …, n}, K = {k}) = Lev(φ; y; α(y)) for ω = i·Σ_j dz_j ∧ dz̄_j | the identity cited is the flat case of (11) | C06 |

The sign witness of (11) (second Check of 14.2) does not involve any changed object, so it was not recomputed.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (54) | EntireCurvesAndGeneralType §4.3(b)(iv) | yes (design on the board) | yes | T_y of dimension n + 1 contains y; frame through every point |
| (55) | EntireCurvesAndGeneralTypePartII §8.2(a) | yes (package on the board) | yes | supersolution at a point |
| 12.3(e) | EntireCurvesAndGeneralTypePartII §8.3, (43)(i) | yes | yes | constant supersolutions; the route states < +∞ for n ≥ 1 |
| (16) | SingularHermitianMetricsAndL2Methods §§0.1 and 3.1 | yes (main) | yes | C² criterion; pseudoconvexity by a continuous plurisubharmonic exhaustion |
| Conventions, Layer 12, contract | EntireCurvesAndGeneralType §4.4 | yes | yes | curvature fields, with existence in (c) |

## For the maintainer

- No label, section number or name that another roadmap cites has changed. Part IV is planned to cite 12.1(a)–(c), (58), 16.1(b) and (29); all keep their numbers and statements.
- Ownership: no new object is introduced, so the ownership against open pull requests is as the design recorded it. This round searched no new object.
- If the repair of EntireCurvesAndGeneralType renumbers §4.3(b) or §4.4, the citations here follow. Its pending repair keeps the numbering.
- The review contains no instruction addressed to the worker; nothing in it was treated as one.
