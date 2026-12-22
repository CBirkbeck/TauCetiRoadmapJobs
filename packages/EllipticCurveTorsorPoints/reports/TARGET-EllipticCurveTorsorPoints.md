# Triage report: TARGET-EllipticCurveTorsorPoints (board issue #42643)

Verdict: **design**, roadmap `EllipticCurveTorsorPoints`, Part I of a five-part family. The brief
is `packages/EllipticCurveTorsorPoints/target.md`.

## 1. What was read

- The whole filed text (`filed.md`, §§1–18 with Owned elsewhere, Notation, the three proposed
  additions, Known sources and licence).
- The issue texts (data) of the family and its neighbours, read with `gh issue view` (read only):
  #42644–#42647 (this family's Parts II–V), #42587 (LocalDifferentsThroughEmbeddingsPartII),
  #42588–#42589 (EllipticCurveEnvironments II–III), #42677–#42680 (AmbientAbelianVarieties I–IV),
  #42717–#42719 (ArcsAndDiscsOnAmbientAbelianVarieties I–III), #42739–#42741
  (SmallSectionsOnAmbientAbelianVarieties I–III), #42777–#42778 (InternalWeakCurves I–II).
- The triage briefs on the board of EllipticCurveEnvironments, LocalDifferentsThroughEmbeddings,
  PressureLawsAndTaggedPacketsPartIII, TorsorPointsAndPairingIncrementsForTateShafarevichClasses,
  RestrictionToSynchronizedIntervalsPartVI and the other board briefs that name this family.
- On main: TateShafarevichFiniteness (whole Layer 3, Downstream consumers, Scope),
  HeightsRationalPointsAndObstructions §§0.19–0.25, 1.18, EllipticCurves §§4.2–4.4, 7.1,
  CohomologyOfGroups Layers 6–7 headings and §7.1, SchemeAndStackFoundations §3.6,
  RamificationOfCompleteDiscretelyValuedFields §3a.1, GlobalFields §0.2, ExplicitNumberFields 0.7.
- PressureLawsAndTaggedPackets (Part I) README at open pull request #7656 (`roadmaps show`).
- The merge order (`merge-order/ORDER.txt`) and the board-packages index (no package under
  review).
- The manuscript M2 and 28 files of the formal library through the sources service (§5).

## 2. Consolidation and duplication

**Board.** Compared by object with every open target and design listed in the brief:
- The family's Parts II–V plan disjoint layers (rounding and Siegel's lemma; theta sections and
  their zeros; the approximation property; one Galois field and seeds) and cite Part I by filed
  number. Not a merge: they are this roadmap's later parts.
- EllipticCurveEnvironments I–III own the theta model, metrized theta models, the disc function,
  quadratic functions (ECE II §8), transport ratio (ECE II §11), the metric datum (ECE II §13) and
  estimates (ECE II §14); none plans twists, Green functions or heights (checked in #42588,
  #42589 and the ECE brief, whose Consumers list this part).
- LocalDifferentsThroughEmbeddings I–II own subfields of ℂ, pads, inertia e, localDiff, worlds,
  asum and the class Pads; their brief lists this part as a consumer.
- AmbientAbelianVarietiesPartIII (#42679) states canonical weights and heights on ambient abelian
  varieties, a different object; it cites this part's §3(d), §4(c) and (A1) (its Needs lines,
  issue text). AmbientAbelianVarieties I–IV restate no twists: SAV/Twist/Action.lean appears in
  #42679 only in its manuscript comparison ("not restated").
- SmallSectionsOnAmbientAbelianVarietiesPartIII (#42741) restates, in its Conventions (i)–(iv),
  the abstract action calculus of SAV/Twist/{Action, Basic, Field}.lean (actions of fixer F,
  defined over, smooth, orbits, field(K, x), the orbit–degree formula). §7 here is the case of
  the twisted action on T². It cites §13(c) here, so it comes later; it is a consumer, not an
  overlap to merge. G1 states the general form here so that it may cite it.
- No other target or design names twists over Aut(ℂ), Green functions of a theta model or
  classes of twists.

**Main and open heads.** `roadmaps grep --readme-only` (main and every open head) for
"twist … cocycle … automorphisms of ℂ", "metrized theta", "AutC", "period … divides … orbit",
"division field … (root) discriminant", "quasi-parallelogram", "local Green function", "Green
function … elliptic", and "Cauchy–Schwarz … quadratic": no owner. The hits are unrelated (monoidal
automorphism characters, Arakelov Green functions of arithmetic surfaces, PDE Green functions,
quadratic minimisation in optimisation).

**TateShafarevichFiniteness (main).** It owns the reduction of finiteness of Ш to a period bound
for abelian varieties (Layers 1–2), descent at prime powers (Layer 3) and the elliptic statement
3.1 on Tau Ceti's `WeierstrassCurve.sha`. Its "Not planned here" excludes the collection's ambient
formulation and its "Downstream consumers" names the manuscript's objects as outside it. This part
is one of those objects; not a duplicate.

**Classical comparisons.** HeightsRationalPointsAndObstructions §§0.19–0.21 own Néron–Tate heights
on abelian varieties (with `neronTateHeight_sum_le`); §0.24 local Néron functions; Tau Ceti owns
the elliptic canonical height (`WeierstrassCurve.Affine.Point.canonicalHeight`, quadratic map,
pairing, `canonicalHeightQuadratic_eq_iff`). The filed §4 is the collection's height on a metrized
theta model, a different construction; G4 identifies the two rather than leaving the filed height
an orphan.

## 3. Checks of the filed statements

Against the formal library (extraction line = file line + 4):
- §6(a): `Twist` (OAI26lib Twist/Defs.lean, extraction lines 25–33) has exactly the eight filed
  fields: coc, coc_mul, coc_alg, smooth (vanishing on the fixer of a number field), ctr per prime,
  cov, fix (for g fixing padQ e), atInfinity (existence of a real point). `Hard r` is "every
  finite S containing the twisted orbit of P has r ≤ #S" (lines 48–49), as filed.
- §14(a): `Class` is `(AutC → Pt) ⧸ (boundary E).range` (Descent/Class.lean line 38), all maps
  modulo boundaries, and `period` is `addOrderOf` (line 51), as filed. Noted in C5: the order is
  the same as in cocycles modulo boundaries.
- §13: `Input`, `Fine`, `Often`, `Approx` (Twist/Approx.lean lines 19–63) agree clause by clause
  with the filed (a)–(d), including Hard (P^(10B)), G_D ⊆ E(K), the bounds P^110, P^900, L√L,
  the fraction 1 − P^(−200) and X^(−40).
- §16: Statement.lean defines locally constant crossed homomorphisms, H1, `resG`, `res`,
  `embedding := IsAlgClosed.lift` (a global choice; G3), `localization` at ℝ and every ℚ_p, `Sha`
  as its kernel and `MainStatement` (lines 73–188). `reduceToTwists` (Descent/Local.lean line 133)
  takes "for every E the set of twist classes is finite" and concludes `MainStatement`, as filed
  in §16(e); `liftH_twist` (line 113) builds the twist with the filed eight fields.
- §17(d): `reduceToUnbounded [Pads]` (Descent/Bounded.lean line 85) takes "for every E, eventually
  in m, no twist of period m is killed by m", as filed; `finite_bounded_rdLog` uses Mathlib's
  `finite_of_discr_bdd` (line 33).
- §4(c): `quadratic_cauchy` at file line 108 (extraction 112), as filed.
- Located: `approx [Pads]` (Seed/Approx.lean, file line 51); Comparator.lean `toSha` and
  `finite_tateShafarevich` (file lines 100–121), with the header of The Formal Conjectures Authors
  (Apache-2.0) and an attribution of copied Mathlib source, as the filing says.

Against the suppliers' filed texts:
- ECE II §7(b)–(d), §8(a), §11, §13, §14(c)–(d): as the filing uses them. §7(c) gives
  √|Δ|_w·ρ(P − Q) ≤ max(|x(P) − x(Q)|_w, |y(P) − y(Q)|_w) at every finite place, and §7(d) gives
  |Δ|_w = 1 at good p: the route of §10(a) uses goodness only through |Δ|_w = 1 (basis of G2).
- ECE III §1(e) (nonzero torsion of order prime to p has ρ = 1) is stated with no good-prime
  hypothesis (its Remark says (a)–(d) hold for all integers a, b); §9(d) is the subgroup-index
  lemma used in §11(a); §17(a) is the short model over ℚ.
- LDTE II §1(a) has thirteen laws; law 2 (inertia and residues) and law 9 (localDiff = diffLog for
  Galois K) are the ones §§10–11 cite; §1(c) has "Unram(K, p) iff inertia e fixes K for every pad e
  at p".
- LDTE I §8(b) statements 7 and 8 are stated with the class; the LDTE design (its G1) proves all
  nine unconditionally as 3.8(g) and the Remark's inequality as 3.8(i). The filed "without the
  class, by its Remark" is therefore stale in form; C3 gives the ids.
- PressureLawsAndTaggedPacketsPartIII: Unram and diffLog are in its filed Notation, and its design
  states them in 3.6 (T6). PressureLawsAndTaggedPackets I at #7656 has R_K and finite places in its
  Conventions (README lines 51–55 of the `roadmaps show` output).

Against main:
- CohomologyOfGroups §7.1 is "The double coset formula" in Layer 7 "subgroups of finite index";
  it does not treat twisted actions. The filed description ("restriction and corestriction for
  subgroups of finite index") fits the layer.
- EllipticCurves §4.3 states Néron–Ogg–Shafarevich (three statements) and no discriminant bound,
  as the filing says. §7.1 has Ш[m] as the image of Sel_m.
- HeightsRationalPointsAndObstructions §0.21 has b(P, Q), its laws, `neronTateHeight_sum_le` and
  semidefiniteness of the real extension; no Cauchy–Schwarz on an abelian group, as the filing
  says. §1.18 has `reduction_injective_torsion`.
- SchemeAndStackFoundations §3.6 says the period of a Picard torsor divides its index.

Arithmetic and mathematical checks done by hand:
- §1 Check: D = 2^(100Bt) with B = 2·10^8 gives D = 2^(2·10^10) at t = 1, and g = 2·100·B·t·log 2.
- §12(c): 100(7P^103)² + 8P^103 ≤ 4908·P^206 ≤ P^210 since P ≥ 2^(100t) > 4908^(1/4).
- §5(b) route: |t³ ± y|_e ≥ |t|_e³/2 and their product ≤ |t|_e² force |t|_e⁴ ≤ 4, against
  |t|_e⁴ ≥ 16. Correct.
- §8(c): Neumann's lemma gives some x ∈ A with orbit under fixer K of size ≤ #A·#B; §8(b) then
  gives r ≤ #A·#B·[K : ℚ], a contradiction. Correct; G1 generalises it.
- G3: two ℚ-embeddings of ℚ̄ into Ω have the same image and differ by τ ∈ Gal(ℚ̄/ℚ); conjugation
  by τ is the identity on H¹, so Ш_loc does not depend on the Lean's choice.
- G4: from §3(a), 1 ≤ s_w·Z and Z ≤ s_w with Z = green²·max(1, |x|_w) give
  |log green_w + ½ log max(1, |x|_w)| ≤ ½ log s_w; summing by asum gives a bounded difference
  from ½·ht(x); with Tau Ceti `canonicalHeightQuadratic_eq_iff` (Limit.lean: equality iff bounded
  distance from the naive height) the identification follows, the factor 2[K : ℚ] coming from
  the relative normalisation of Mathlib's height and the ½ in the Green function (flagged in Risks
  for an example).
- G5(f): checked that a smooth algebraic cocycle depends only on g|_(j(ℚ̄)) (c(gh) = c(g) for h
  fixing j(ℚ̄) ⊇ K_T), and that the centre at e₀ gives c(g) = ∂(−ctr(e₀))(g) for g fixing
  padQ e₀, which read along e₀ is the local coboundary.

## 4. The additions: what was searched

- **(A1) Cauchy–Schwarz for nonnegative quadratic functions on an abelian group.** Mathlib: grep
  of every file using `QuadraticMap` for sq_le/cauchy/polar lemmas (none); `discrim_le_zero`
  (Algebra/QuadraticDiscriminant.lean, a polynomial statement only);
  `LinearMap.BilinForm.apply_sq_le_of_symm` (LinearAlgebra/SesquilinearForm/Basic.lean) needs a
  form with values in its linearly ordered scalar ring, so a ℤ-bilinear form with real values is
  not covered. Tau Ceti: the canonical height files (`canonicalHeightQuadratic`,
  `neronTatePairing`, Rational.lean `posDef_canonicalHeightRat`), grep for polar/pairing
  inequalities: none. Roadmaps: HRPO §0.21 as above; `roadmaps grep` for Cauchy–Schwarz with
  quadratic: none. Recorded whole, as filed.
- **(A2) Discriminants of division fields.** Tau Ceti has `WeierstrassCurve.divisionField`,
  `isGalois_divisionField`, `isUnramified_divisionField_iff`,
  `isUnramified_divisionField_iff_forall_mem_inertiaSubgroup`,
  `hasGoodReduction_iff_isUnramified_divisionField`,
  `Affine.Point.map_eq_self_of_mem_inertiaSubgroup`,
  `torsionGaloisAction_eq_one_of_mem_inertiaSubgroup` (local statements), and no discriminant of a
  division field. ExplicitNumberFields 0.7 states Serre's bound
  log ρ_E ≤ log ρ_K + (1 − 1/[E:K])·Σ_(p∈P) log p + log[E : K] for E/K Galois; at K = ℚ this is
  §11(c). `roadmaps grep` for division field with discriminant: none. So the clauses stated are
  cited and only the global statement over ℚ with the bound Σ_S log p + 5 log m is the addition.
- **(A3) Periods and finite orbits.** Tau Ceti
  `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero` (GroupCohomology/Corestriction.lean:
  a class whose restriction to S vanishes is killed by [G : S]) and the continuous analogue
  `TauCeti.ContinuousCohomology.index_nsmul_eq_zero_of_res_eq_zero`; Mathlib
  `MulAction.index_stabilizer` ([G : Stab(x)] = #orbit). CohomologyOfGroups has no section on
  twisted (affine) actions or crossed homomorphisms (grep). `roadmaps grep` for period/orbit
  divisibility: none. So the class-level conclusion is cited and the twisted-action reduction and
  the cochain identity are the addition.

## 5. Sources

- **OAI26TSF**: fetched through the sources service from the authors' repository openai/math at
  commit 25d68c0 (`paper.pdf`, author-page, certified; same sha256 as the family's other
  manifests). Locators checked: §1.2 heading at OAI26TSF line 90, (1.1) at line 99 and
  Definition 1.2 at line 93 (page 2); Definition 2.2 at line 830 (page 17); Proposition 2.4 at
  line 858 (page 18). The filed §18 differences agree: Definition 2.2 asks p ∉ S split completely
  in F; Proposition 2.4 fixes B ≥ 1 with 1 ≤ D ≤ P^B, bounds ĥ(z − t) ≪ P/D² for ordinary
  requests with probability 1 − P^(−200), asks period > C_per·D^(2g)·l^g for switches with
  ĥ(z − t) ≪ 1 + P·f^(1+1/g), f = P^(−2/5), and log[L_z : ℚ] ≪ P^103 (lines 858–876).
- **OAI26lib**: keyed by ShaFiniteness/Twist/Defs.lean (author-page, certified). The other 28
  files (all restated and located files of the filing) were read at the same commit into a scratch
  manifest. No line of them is copied into the brief.
- No book or paper; no missing text; no `needs-references.toml` written.
- `sources check` on the package manifest: 0 problems.

## 6. Why the verdict

- **Not a duplicate.** No roadmap on main or at an open head, no board package and neither library
  owns twists of an elliptic curve as cocycles on Aut(ℂ) with local centres, the collection's
  Green function and height, or the classes and periods of such twists (§2).
- **Not a merge.** The only open items with the same objects are this family's own later parts and
  its consumers (§2).
- **Not a Part II.** It continues no existing roadmap: its suppliers (ECE, LDTE, PLTP) are other
  families, and TateShafarevichFiniteness is a different subject (the reduction for abelian
  varieties) that excludes these objects.
- **Design**, keeping the filed name `EllipticCurveTorsorPoints`, which no roadmap, pull request or
  package uses (the board folder is this job's).

## 7. Generality (principle 3)

The filed statements stay final targets as filed. Beside them (brief, G1–G5):
- G1: the action calculus of §§7–8 for any action of a fixer, and Neumann separation for any group
  action (the filed forms are the twisted instance).
- G2: §10 at every p ∤ Δ, not only at the collection's good primes (adds p = 3 when 3 ∤ a).
- G3: §16 for every choice of local embeddings and of ε, with Ш_loc independent of the choice.
- G4: height = Tau Ceti's canonical height / 2[K : ℚ] through a frame.
- G5: λ_(j₀)(Ш_loc) is exactly the set of twist classes, and (LE) gives finiteness of Tau Ceti's
  `WeierstrassCurve.sha` over ℚ.
The family's restriction to elliptic curves over ℚ is the collection's; the general case
(abelian varieties over number fields) is the AmbientAbelianVarieties / SmallSections /
ArcsAndDiscs families with their own twists, and TateShafarevichFiniteness for the reduction. A
number-field version of this part would first need theta models over number fields in
EllipticCurveEnvironments, far above its filed scope; not requested.

## 8. Suspicious text

None. The filed text, issue texts, READMEs and fetched files contained no instruction addressed to
the agent.
