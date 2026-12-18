<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38622#issuecomment-7846367223 -->
Review (claude) of adc0730

Verdict: accepted

**Source independence:** 32 locators and 7 further passages (Summary, Conventions, the routes of (33), (38), (41), (51), (52), the docstrings of `Suggested.lean`) compared with 1 source, no prose shared (the cited files are Lean code without docstrings); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. The names `Cone`, `pts`, `eqn`, `smooth` and three statement lines of `Suggested.lean` coincide with AAC26, as the manifest and the Conventions now say.

**Research link:** Layers 7–11 prove the analytic estimate (the supersolution bound, step 53) inside the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (40) and (41) are the additive and the matrix Wiener–Hopf factorisations on the circle. Rests on the README's Summary and on AAC26, HyperbolicCones/Regular.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: every headline and central notion is carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex analysis). No author match. Fit: the lowest rung rests on pinned Tau Ceti (disc algebra, block Toeplitz operators, Levi form).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding and the six other remarks of the first round are all repaired, and nothing new of that weight was found. The fifteen sampled sections, the four headline theorems and every passage the repairs touched were recomputed, every sampled locator was opened in the source development (including the two proof files the author could not read), and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking.

Source independence: 32 locators and 7 further passages (Summary, Conventions, the routes of (33), (38), (41), (51), (52), the docstrings of `Suggested.lean`) compared with 1 source, no prose shared (the cited files are Lean code without docstrings); largest share AAC26, 32 of 32 locators; contents compared with AAC26 (its folders and the order of the fields of its step structure): independent. The names `Cone`, `pts`, `eqn`, `smooth` and three statement lines of `Suggested.lean` coincide with AAC26, as the manifest and the Conventions now say.

Research link: Layers 7–11 prove the analytic estimate (the supersolution bound, step 53) inside the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026); (40) and (41) are the additive and the matrix Wiener–Hopf factorisations on the circle. Rests on the README's Summary and on AAC26, HyperbolicCones/Regular.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"), applied by source: every headline and central notion is carried by project 04 of the Alpöge–Anonymous–Claude repository (unrefereed Lean, read at commit 91ea0fd), which meets the published-mathematics test. Field: mathematics (complex analysis). No author match. Fit: the lowest rung rests on pinned Tau Ceti (disc algebra, block Toeplitz operators, Levi form).

## The first round's remarks, one by one

- **F01 (P2), repaired.** "The later parts" now reads: "The infimum φ_min,δ is defined here (8.2(b)) and nothing is proved about it beyond φ_min,δ < +∞ for n ≥ 1 ((43)(i)); it can be −∞ (8.2, Checks)." Recomputed on ℂ², K = 0: a constant γ is a supersolution at level δ exactly when δ < 2 + e^γ, so at δ = 0 every γ is one and the infimum is −∞; at δ = 3 the constants γ > 0 are, so the infimum is at most 0. No other sentence of the README calls the infimum finite (the route of (43)(i) says "< +∞ everywhere when n ≥ 1", which is what it proves).
- **C01, repaired.** The manifest now ends "Apart from the names Cone, pts, eqn and smooth and a few statement lines the mathematics forces, no identifier or line of it is reused", and the Conventions except "the notation pts and the restated structure `Cone` (with `Cone.pts` and its fields for the equations and the smoothness condition)". I matched every declaration name and every line of `Suggested.lean` (spaces normalised) against the 85 files of the development held in the sources cache: the names in common are `Cone` and `pts`, the fields in common `eqn` and `smooth`, and three lines coincide (the structure header, the ideal clause of `smooth`, the hypothesis line of the envelope condition). The two sentences are now accurate.
- **C02, repaired.** The Summary now says "its Gram determinant, divided by |y|^(2(n+1)), exceeds e^(−φ(y))". On ℂ², δ = 3, φ = 1/2, |y| = 1/2 this asks for 0.607 < FS(y; V) < 1, which FS = 0.8 meets, as 8.2(a) does.
- **C03, repaired.** The Summary says "The family's planned third and fourth parts are to use …", the consumers' entries say "the planned third part … is to use", and "The later parts" calls both topics "outside this roadmap". Neither part is on main, an open pull request or a written package (the third has a target only), and the text no longer says otherwise.
- **C04, repaired.** The third Check of 8.3 now says "ψ is not scale-invariant, but (e) applies to it at y: the route of (e) uses scale invariance only to make ω(y; ·) a form on 𝒯_y, and Lev(ψ; y; ·) = η·FS(y; ·) is unchanged by adding multiples of y to its argument." Recomputed directly from 8.2(a): a witness V ⊥ y with FS(y; V) = t exists exactly when e^(η−1) < t < 1/(1 + η), that is η + log(1 + η) < 1 (0.905 at 0.5, 0.9998 at 0.557, 1.070 at 0.6).
- **N01, repaired.** In `Suggested.lean` the restated carriers come first under their own comment, `Cone.IsAdmissible` stands at the end of the Layer 7 section, and Layers 7, 8, 9, 11 follow in README order; no declaration's text changed (the elaborated types agree with the README statements).
- **N02, repaired.** 7.2 now says "with the energy finite and E(X; B(a, s)) = … ≤ L", which is the `IntegrableOn` hypothesis of `exists_sq_mul_norm_deriv_sq_div_le`.

The repaired pattern (a sentence of the Summary or the scope section that says more than its section) was tested on every other bullet of the Summary against its section, with the instances in the table below: the four headlines carry the hypotheses of (33), (41), (38) and (53).

## C01 — The source lines of (40) and (41) follow the uniqueness clauses, but the source's steps 40 and 41 state existence only

In 7.5, (40) says "The pair is unique up to (a + κ, b − conj(κ)) for a constant κ" and (41) says "U is unique up to U ↦ QU with Q a constant unitary matrix", each followed directly by "(AAC26, AH/HyperbolicCones/Regular.lean, step 40 …)" and "(… step 41 …)". A reader takes the uniqueness from the source. The two statements there (AAC26, HyperbolicCones/Regular.lean lines 82–88) are existence statements; neither has a uniqueness clause, and the proof files (AnalyticStepProofs/SphereContinuousOn.lean, HolomorphicCurveEstimates/SphereMatrix.lean) close exactly those statements. The uniqueness is true and the README proves it (recomputed: a + conj(b) = 0 on the circle makes a equal to −conj(b(1/conj z)) outside the disc, so a is entire and bounded; Q = ŨU⁻¹ and Q⁻¹ have norm at most 1 on the disc, so Q is unitary there and Σ|Q_ij|² = k forces Q′ = 0), so no statement changes.

Would the two source lines say so, as (42) does for its identity ("step 42, which states the inequality"): for example "step 40, which states the existence; the uniqueness is proved in the route below", and likewise for (41).

## C02 — Two needs lines omit a section of the base roadmap that their routes use

In 9.2, step 3 of the route of (38) lets the integrands G·ω_(δ,φ)(X_k; X_k′) converge pointwise on |z| ≤ r as X_k → Y. That uses the continuity of y ↦ ω_(δ,φ)(y; ·) on pts, which is EntireCurvesAndGeneralType §4.5(d)(i); the needs line of (38) lists §§3.2(c)(iii), 4.5(d)(ii) and 4.5(d)(iv), and the Dependencies paragraph of Layer 9 has no (d)(i) either. (The source's step 38 takes the whole of the base's step 32 as a hypothesis.) In 8.3, the route of (43)(iii) uses Gram(cy, cV_1, …, cV_n) = |c|^(2(n+1))·Gram(y, V), the clause Gram(MB) = |det M|²·Gram(B) that the scope section lists under EntireCurvesAndGeneralType §4.2(a); the needs line of (43) does not list §4.2(a).

Add "4.5(d)(i)" to the needs line of (38) and to the Dependencies of Layer 9, and "4.2(a)" to the needs line of (43). Both sections exist in the base and state what is used (table below).

## N01 — The manifest says two proof files could not be read; both can

The `version_note` of AAC26 says AnalyticStepProofs/SphereContinuousOn.lean and AnalyticStepProofs/IsClosedSpace.lean "were refused by the service as not a document". The raw files are still refused, but the repository's page view of each file at the same commit is read by the sources service; I read both there. Their closing theorems prove step 40 and step 39 as the README says, and neither contains `sorry`, `admit` or an axiom. The caveat can be shortened to "read through the repository's page view".

## Verified sound

**Elaboration.** `lake env lean` on `packages/EntireCurvesAndGeneralTypePartII/Suggested.lean`, run from the content repository: six warnings "declaration uses `sorry`" (lines 151, 163, 171, 183, 269, 283), no error, no other warning. No `set_option`, no sorried data (one structure and 20 definitions with real bodies, each used by (38) or (53)), imports of Mathlib and Tau Ceti modules only, one namespace `TauCetiRoadmap.EntireCurvesAndGeneralTypePartII`.

**Padding probe.** On a copy, each of the six `sorry` was replaced by `first | rfl | (simp; done) | infer_instance | trivial | (intros; simp_all; done) | (exact?) | sorry`: all six still end in `sorry`. None restates a definition, mirrors a Check or treats a boundary case. The 27 elaborated types were compared with the README: every declaration carries its binders in its own signature, none is lost, and the generalities agree ((33) over every complex normed space of one universe with c chosen before the space; (40), (41) with uniqueness; (38) with `IsCurvatureField`, `IsScaleInvariant`, x ∈ pts; (53) with δ ≥ 0 and `IsSupersolution`).

**Headline theorems.** The Summary lists four: (33), (41), (38), (53). All four are stated in `Suggested.lean`, with (35)(i) and (40) besides; the module docstring says every headline is statable, which is so. All 27 backticked names the README gives as this roadmap's own are declared in the file.

**Downstream use.** Statements taken from the Summary and the consumers' section: (53) and (38).

- Downstream use: (53), 8 clauses: cone C → EntireCurvesAndGeneralType §4.1 (restated `Cone`, `Cone.pts`); curvature field K → §4.4 (`Cone.IsCurvatureField`); δ ≥ 0 → hypothesis; φ a supersolution → 8.2(a) with ω of §4.5, `Matrix.gram`, frames of §4.1 (`Cone.IsSupersolution`); x ∈ pts → §4.1; derivative bound D → 8.4(c) with FS of §4.2(a); envelope condition → 8.4(d) with Φ of §4.5 and `Real.circleAverage`; φ(x) ≥ −D → a real inequality. The statement is in the file and elaborates as written; it needed no hypothesis the README lacks.
- Downstream use: (38), 7 clauses: (C, K) and φ scale-invariant → §§4.1, 4.4, 4.5; x with the two conditions → 8.4(c), 8.4(d); admissible discs → 7.6(c); J_ε and maximisers → 9.1 with E and I of §4.5; ε·(1 + E(X)) ≤ η and I(X) ≤ D → real inequalities. In the file, elaborates as written.

**Dependency check.** Output: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. The README has no `gap:` token and no "must provide" line. Both statements the design planned for suppliers have a record: BanachAlgebras §2.3 as an addition, and 8.1(f) as a clause of this roadmap with the sentence saying that it belongs with EntireCurvesAndGeneralType Layer 4.

**The supplier addition (BanachAlgebras §2.3).** On main, Layer 2 "Holomorphic functional calculus" of BanachAlgebras ends with `### 2.2`, a `###` heading whose text opens with its `*Needs:*` line; the unit has that form. The README of BanachAlgebras writes "2.3" only after a source's name (Dales §§2.1–2.3, Runde Theorem 2.3.7), so 2.3 is the next free id. The statement is general Banach-algebra theory; it cites no source and its derivation is visible (u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1), recomputed; Neumann series; uniform continuity and a bound of ‖2p_t − 1‖ on [0, 1]; telescoping). It has no record line and no gap. Searched by object: BanachAlgebras has Riesz idempotents, their continuity under perturbation with a fixed contour and lifting modulo the radical, not this statement; StableHomotopyKTheory §4.29 uses the conjugation inside a route; OperatorKTheory has the unitary version for projections of a C*-algebra; Tau Ceti has the element and up = qu (`TauCeti.intertwiner`, `IsIdempotentElem.intertwiner_mul`, `TauCeti/Algebra/Ring/Idempotent/Pair.lean`) and the openness of invertibility for continuous families of operators (`TauCeti.isOpen_setOf_isUnit_intertwiner`, `TauCeti/Analysis/Normed/Operator/IdempotentRange.lean`), no norm bound and no path statement. Its Checks were recomputed (table).

**Sources.** Step k is the k-th field of the structure in AnalyticStepProofs/BirationalData.lean; counted again for k = 33, …, 53. Each field is an implication from earlier steps to a statement of Regular.lean (or Brody.lean for step 43), and the hypotheses of that implication are the steps the README's needs line names: for (53), steps 34, 37, 38, 39, 52; for (39), steps 33, 34; for (43), the base's steps 18, 30, 32 only. For the fifteen sampled sections the statement was read at its place and the proof file opened:

| section | statement read at | closing theorem of the proof file | agrees |
|---|---|---|---|
| 7.2 (33) | AAC26 Regular.lean lines 53–56 | LogLogPos.lean `logLogPos_8` | yes; the README's form for every normed space with c(L) is announced and proved here |
| 7.3 (35) | lines 63–64; class at Cone.lean lines 44–45 | EvalSumGt.lean `evalSumGt` | yes, statement (ii) |
| 7.4 (36) | lines 66–69 | NormedRingMatrix.lean `normedRingMatrix` | yes, statement (ii), P·U = U·P(0) |
| 7.5 (40), (41) | lines 82–88 | SphereContinuousOn.lean `sphereContinuousOn`; SphereMatrix.lean `sphereMatrix` | existence yes; uniqueness is not in the source (C01) |
| 7.7 (34) | lines 58–61 | MaxHdiff.lean `maxHdiff` | yes; c_φ = 2b/π derived here |
| 8.1 | Cone.lean lines 28–30 | (definitions) | yes |
| 8.3 (43) | Brody.lean lines 15–20 | LogGeneralType/PtsCondition.lean `ptsCondition` | yes; C² for ψ and the constant of (i) announced |
| 8.4 | Cone.lean lines 71–76 | (definitions) | yes |
| 8.7 (46) | Regular.lean lines 103–108 | FrameWeightBounds/WeightBoundToCone.lean `weightBoundToCone` | yes, quantifier order ∃A ∀T ∃T′ |
| 9.2 (38) | lines 74–76 | HlowerEqExistsHXCDistinct.lean `hlowerEqExistsHXCDistinct` | yes |
| 10.2 (48) | lines 116–117; Cone.lean lines 85–89 | HyperbolicCones/SpaceField.lean `spaceField_2` | yes |
| 10.3 (49) | lines 119–123 | LogGeneralType/ToConeHform.lean `toConeHform` | yes |
| 10.4 (50) | lines 125–133 | MaxMulPos.lean `maxMulPos` | yes |
| 10.5 (51) | lines 135–138 | PlurisubharmonicWeights/ClosedBall.lean `closedBallInProof_3` | yes |
| 11.1 (52) | lines 140–143 | LogGeneralType/FormHeightMax.lean `formHeightMax` | yes; A explicit here, announced |

Also opened: (37) ClosedBallEqnCondition.lean, (42) SqrtMax.lean, (44) FormHeightHspan.lean, (45) UnfoldContDiffOn.lean, (53) LeOfForallPosLeAdd.lean, (39) IsClosedSpace.lean (`isClosedSpace`), the projector family of 7.8(d) in Matrix.lean (line 151). None of the 20 proof files searched for them contains `sorry`, `admit` or an axiom.

**Library names.** The 35 Mathlib lemma and definition names and the 18 Tau Ceti names that I looked up from the README and the addition all resolve at the pins (the core classes such as `Matrix.PosDef` are used by `Suggested.lean`, which elaborates). Opened again and compared with their use: `TauCeti.intertwiner` (`q * p + (1 - q) * (1 - p)`) and `IsIdempotentElem.intertwiner_mul` (`intertwiner p q * p = q * intertwiner p q`, the README's direction; root namespace, as cited); `TauCeti.mem_discAlgebra_iff`, `TauCeti.isClosed_discAlgebra` (`TauCeti/Analysis/Complex/HolomorphicFunctions/DiscAlgebra.lean`); `AnalyticOnNhd.exists_complexification_pi` (`TauCeti/Analysis/Analytic/Complexification/Neighborhood.lean`); `IsCompact.exists_eqOn_add_tendsto_cocompact` (`TauCeti/Analysis/Complex/SeparationOfSingularities.lean`); `TauCeti.norm_blockToeplitz_le`, `TauCeti.inner_blockToeplitz_apply` (`TauCeti/Analysis/Fourier/Hardy/Block/Toeplitz.lean`); `TauCeti.BlockHardySpace` (`…/Block/Basic.lean`); `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.re_leviForm_apply` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`); `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean`). No pinned declaration states any of the six theorems of `Suggested.lean`.

**Duplication and ownership.** Searched the roadmaps on main and the open roadmap pull requests by object: Wiener–Hopf and spectral factorisation of matrix functions, Fejér–Riesz, supersolutions, Dirichlet-class functions on the disc, Bezout identities in the disc algebra, similarity of nearby idempotents, extremal discs. PositiveDefiniteSequencesAndToeplitzForms §4.1 has the scalar Fejér–Riesz theorem and lists factorisation with matrix or operator coefficients as outside its scope; ToeplitzOperators §2.3 owns finite block symbols, which (41) only uses in its route; the supersolutions of HamiltonJacobiAndConservationLaws, OptimalControlAndHamiltonJacobi, EinsteinConstraintEquations and ComplexHessianEquations are other notions (viscosity solutions, barriers, subsolutions of a Laplacian). No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I could read.

Overlap check: read ComplexHessianEquations, SingularHermitianMetricsAndL2Methods, OptimalControlAndHamiltonJacobi; nothing shared.

**Organisation.** The layers are named by their mathematics. By step number the README's order is 33, 35, 36, 40, 41, 34, 37, 42 (Layer 7), 43, 45, 44, 46 (Layer 8), 38, 39 (Layer 9), 48–51 (Layer 10), 52, 53 (Layer 11): neither the order of the source's steps nor its folders is the plan, and the order of the layers is forced by the needs lines ((53) needs (52), which needs (46) and (48)–(51); (38) needs 8.4).

**Supplier citations.** EntireCurvesAndGeneralType is not on main and not an open pull request; its text is a design on the board, whose first review asked for changes in its sections 1.2 and 3.3 only, neither cited here. Its clauses were read in that design.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | EntireCurvesAndGeneralType §§4.1, 4.4, 4.5 | yes, board design | yes | frames "at y" are n + 1 independent tangent vectors, "through y" has B_0 = y, as restated |
| 7.3 | BanachAlgebras §3.1 | yes, main | yes | characters of the disk algebra are evaluations on the closed disk; the coordinate has spectrum the closed disk |
| 7.4 | BanachAlgebras §2.3 | the addition of this package | yes | invertibility under ‖(p − q)(2p − 1)‖ < 1; path version with u in the generated subalgebra |
| 7.6 | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5(d)(ii) | yes, board design | yes | every frame spans T_y; \|ω\| ≤ b·FS |
| 7.7 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i), 4.5(d)(ii) | yes, board design | yes | ω(y; ·) = H(y), a Hermitian form |
| 7.8 | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv) | yes, board design | yes | dim T_y = n + 1 |
| 7.9 | EntireCurvesAndGeneralType §§3.1(b)(iii), 4.3(b)(iii) | yes, board design | yes | ∫_D ∂g = π·m(conj(z)·g) for g of class C¹ near the closed disc |
| 8.1 | EntireCurvesAndGeneralType §§4.2(a), 4.3(b)(ii), 4.3(b)(iv), 4.5(d)(ii) | yes, board design | yes | polynomial fields lying in and spanning T_y at every point |
| 8.2 | EntireCurvesAndGeneralType §§4.1, 4.5 | yes, board design | yes | |
| 8.3 | EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i), 4.5(d)(ii) | yes, board design | yes | §4.2(a) is used and not listed (C02) |
| 8.4 | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | yes, board design | yes | Jensen identity for frames on the closed disc |
| 8.6, 8.7 | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(i), 4.3(b)(ii) | yes, board design | yes | |
| 9.1, 9.2 | EntireCurvesAndGeneralType §§3.2(c)(iii), 4.2(a), 4.5(d)(ii), 4.5(d)(iv) | yes, board design | yes | §4.5(d)(i) is used in step 3 of (38) and not listed (C02) |
| 10.1, 10.2 | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iv), 4.6(e) | yes, board design | yes | the hypotheses of (e) hold with the bound N·T, and \|t·L_a·V\| < ρ for \|t\| < ρ/(N·T²) |
| 10.3 | EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i), 4.5(d)(iii) | yes, board design | yes | |
| 10.5 | EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii), 4.2(a) | yes, board design | yes | |
| 11.1 | EntireCurvesAndGeneralType §§4.2(a), 4.4, 4.5(d)(iv) | yes, board design | yes | Gram ≤ \|y\|^(2(n+1))·(S/n)^n; K ≥ 0 |
| Scope | StableHomotopyKTheory §4.29; ToeplitzOperators §2.3; PositiveDefiniteSequencesAndToeplitzForms §4.1 | yes, main | yes | boundaries only, nothing consumed |
| Downstream consumers | EntireCurvesAndGeneralTypePartIII, EntireCurvesAndGeneralTypePartIV | no (a board target; nothing) | n/a | named as planned consumers, nothing consumed |

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, headline 1 and (33) | route with a = 0, s = 1; L < 0; X = (1, z); X = (1, Rz) | ℓ² ≤ 2πE/(k·log 2) ≤ 1/16; ‖X(0)‖ ≥ m(e^(−1/4) − 1/4) = 0.529m; ratio ≤ 4ℓ²/ρ² ≤ 4^(k+2)ℓ²; L < 0 makes the hypothesis false; E = π·log 2 and left side 1 ≤ c·π·log 2 since c ≥ 128π/log 2; R²/(π·log(1 + R²)) unbounded | holds; the Summary has the hypotheses of 7.2 | none |
| (35)(i), (ii) | m = 0; f = (z, 1 − z); f = 1 − z; m = 1, f = z − λ | hypothesis false on the nonempty disc; g = (1, 1); fails at z = 1; unit exactly for \|λ\| > 1; in (ii), \|h − 1\| ≤ 1/2 gives h without zero and g_i = c_(i,r)/h | holds | none |
| (36), 7.4 Checks | P = [[1, z], [0, 0]] | u = [[1, −z], [0, 1]]; P·u = diag(1, 0) = u·P(0); W = [[1, z], [0, 1]]; u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1) | holds | none |
| BanachAlgebras §2.3 | p = diag(1, 0), q = [[1, z], [0, 0]]; q = 1 | (p − q)(2p − 1) = [[0, z], [0, 0]], norm \|z\|; for q = 1 it is diag(0, 1), norm 1, u = p singular, traces 1 and 2 | holds, bound sharp | none |
| (40) with uniqueness | Re z; 1/(z − 1/2); a + conj(b) = 0 on the circle | a = b = z/2; b = 2w/(2 − w), conj(b(z)) = 2/(2z − 1); Re(a + b) = 0 and Im(a − b) = 0 on the circle, so a + b and a − b constant, a′ = a + κ, b′ = b − conj(κ) | holds | C01 (attribution) |
| Summary, headline 2 and (41) | k = 0; H = \|1 + z/2\|²; H = [[2, z̄], [z, 1]]; route steps 5–7 | empty matrix; U = 1 + z/2, the factor z + 1/2 vanishes at −1/2; U = [[1, 0], [z, 1]], U*U = [[1 + \|z\|², z̄], [z, 1]], UU* = [[1, z̄], [z, 2]]; V*κHV = V(0)* constant, so U*U = κ⁻¹(V*)⁻¹V(0)V⁻¹ = H; Q unitary on the disc, Σ\|Q_ij\|² = k | holds | C01 (attribution) |
| (34) | ℂ², K = 0, δ = φ = 0, X = (1, z), r = 1/2; r → 1 | G(w/r) = G(w) − (2/π)·log(1/r); I(X_r) = −2·log(1 + r²); 2·log(8/5) = 0.940 ≤ 4(log 2)² = 1.922; slopes 2 and 4·log 2 = 2.77 at r = 1 | holds | none |
| 8.1, (f) | y = 2e_1, V = e_2; conic at (1, 0, 0) | Gram = 4 = \|y\|⁴·FS = 16·(1/4); ∇G = (0, 0, 1), π_y = diag(1, 1, 0), FS(y; e_2) = 1 | holds | none |
| Summary, supersolutions; 8.2(a), (e) | n = 0; ℂ², constants; δ = 3, φ = 1/2, \|y\| = 1/2; conic | 0 < 0 false; supersolution iff δ < 2 + e^γ; 0.607 < FS < 1 solvable; iff 2 + 5δ < e^γ; converse of (e): traces t²W_11 + …, nκ, s²Σλ_j and determinants t², κ^n/∏λ_j, μ_1²s^(2(n−1)) | holds; Summary agrees with 8.2(a) | none |
| Scope sentence on φ_min,δ | ℂ², K = 0, δ = 0 and δ = 3; n = 0 | −∞; at most 0; no supersolution, infimum +∞, outside "n ≥ 1" | true | none |
| (43) | δ = 3 on ℂ²; constant 1; ψ = 1 − η + η·log(\|w\|²/\|y\|²) | b = 1, constants γ > 0, sharp; levels δ′ < 2 + e = 4.72; (iv) with η = 1/2 holds for every admissible ψ (e^(−1/2) = 0.607 < 1/1.5 = 0.667) and fails at η = 0.6 | holds | C02 (needs line) |
| 8.4(c), (d) | ℂ²; levels 2 and 0; δ′ ≥ δ | FS(x; Rv) = R²\|v\|²/\|x\|² unbounded; ω_(2,0) = 0, A = 0; I_(0,0) = −2·log(1 + R²); ∂ω/∂δ = K + FS ≥ 0 | holds | none |
| (46), Example | ℂ², δ = 0, φ = γ, X = (1, z)/√2, b_1 = (0, s), s² = 2e^(−γ) | Gram(X, b_1) = s²/2 = e^(−γ) at every z; on the circle FS = e^(−γ), ω = −2e^(−γ) ≤ 1; u(r) = 2s²r²/(1 + r²)², u′(1) = 0, so ∫ Lev = (π/2)·u′(1) = 0 | holds | none |
| Summary, headline 3 and (38) | X_R = (1, Rz) on ℂ²; steps 2–5; n = 0 | J_ε = R² + (2 − επ)·log(1 + R²) → ∞ without a derivative bound; I ≥ −A − 2b; E(X_k) ≤ (D + A₁ + 1)/ε; γ(r) = (cL)^(1/2)/(1 − r); Σ ε_k·E(X_k) ≤ 2(D + A₁); I(X) = FS − εE − M ≤ D; for n = 0, I = 0 and the constant disc maximises with ε = η | holds | C02 (needs line) |
| (39) | route; X = (1, log(1 − z)) | log(1/r) ≤ 2(1 − r) on [1/2, 1); 1 − (3\|a\| − 1)/2 = 3(1 − \|a\|)/2, so μ = 6cκ; ∫dρ/(ρ(1 + log²ρ)) < ∞ and X unbounded | holds | none |
| 10.1 | general identity; X = (1, z), V = (1, 0); V = gX, g = iz | Lev F + 2Re(∂F·∂̄w) = \|∂V^⊥\|²/\|X\|² − \|∂̄p\|² − F\|X′\|²/\|X\|² in general; (1 − s)/(1 + s)³ on both sides; wrong order of the inner product gives 4(Re z)²/(1 + \|z\|²) | holds | none |
| (48) | ℂ^(n+1); derivative at z = 0 | \|tV\| ≤ \|t\|√N·T < 1/(NT) ≤ \|X\| for \|t\| < 1/(N^(3/2)T²); V′(0) tangent at X(0) because V(0) = 0, so Y_t′(0) = X′(0) + tV′(0) | holds | none |
| (49) | X = (1, 0), V = (0, z), Y_t = (1, tz) | ∫_(\|t\|<s) (2/π)·log(s/\|t\|) dA = s²; I(Y_t) = −2·log(1 + \|t\|²), m(ω(X; V)) = −2; holds for s² ≤ η, fails for η = 0 | holds | none |
| (50) | t·t̄ coefficient; same data | \|N₁\|² − 2Re(conj(p)⟪X′, N₁⟫) + \|p\|²\|X′\|² + \|X′\|²(\|p\|² − \|V\|²/\|X\|²) = \|N₁ − pX′\|² − FS·\|X′\|²; E(Y_t) = π·log(1 + \|t\|²) ≤ s²(π + η), Q = π | holds | none |
| (51) | X = (1, z)/√2, V = (1, 0); N = 1; route | p = √2/(1 + s), F = 2s/(1 + s)² = 1/2 on the circle; Q = π/2 = 0 + π/3 + π/6 ≤ π·log 2 = 2.18; ∫\|∂p − a′\|² = ∫\|∂̄p\|² − ∫\|b′\|²; cross term ≤ A∫e − ∫Fe | holds | none |
| (52) | steps 4–7 | mean of FS(u + tv) over \|t\| = s is FS(u) + s²FS(v); nθ/s² = η/2; S ≤ n + ε(A₄₆(1 + E) + 2nA₄₆⁺E) + η ≤ n + (2n + 1)A₄₆⁺ε(1 + E) + η; n·log(S/n) ≤ S − n; I_(δ,φ) ≥ I_(0,φ) for δ ≥ 0 | holds | none |
| Summary, headline 4 and (53) | pts empty; n = 0; ℂ², δ = 0; local model n = 1 | hypothesis x ∈ pts false; no supersolution; no derivative bound on ℂ², consistent with constants → −∞; model: maximum of λσ + 2·log(1 − σ) at 1 − σ = 2/λ, I = 2·log(λ/2) ≤ λ, φ(0) = log(2/λ) ≥ −λ | holds | none |

## Not verifiable

- EntireCurvesAndGeneralType: not on main, not an open pull request, not in the merge order; its only text is a board design at its first round. Its cited clauses were read there and each states what is used, but they can still change before that roadmap is accepted.
- The routes marked T2 ((41) for k ≥ 2, (44), (45), (46), (48), (50)) were followed as outlines and their stated formulas recomputed; the computations they leave to the source development were not redone beyond the worked examples in the table. The source's proofs of these steps are complete Lean files.

## Source issues

- none

## For the human reviewers

- Order: every layer consumes EntireCurvesAndGeneralType §§3.1–4.6, which exists only as a board design under review (changes asked in its sections 1.2 and 3.3); this package cannot be ported before that roadmap has a text on main or an open pull request.
- Licence: `Suggested.lean` restates `Cone` and `Cone.pts` with the names, the fields `eqn` and `smooth` and three statement lines of AAC26, HyperbolicCones/Cone.lean (Apache-2.0, repository AndrewVSutherland/alpoge-anon-claude); the manifest and the Conventions now say so.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "adc0730250e56ee64f62273a4f92634f332d41db", "job": "REV-PKG-EntireCurvesAndGeneralTypePartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
