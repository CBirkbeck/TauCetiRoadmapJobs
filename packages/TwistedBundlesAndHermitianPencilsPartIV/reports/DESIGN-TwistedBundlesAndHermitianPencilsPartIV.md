# Design report: TwistedBundlesAndHermitianPencilsPartIV

The design is `packages/TwistedBundlesAndHermitianPencilsPartIV/design/README.md`, with its plan
`design/plan.json` (45 targets in five layers, five supplier additions) and the manifest
`packages/TwistedBundlesAndHermitianPencilsPartIV/sources.toml` (two entries, both certified;
`sources check`: 0 problems).

## What the design covers

- **Layer 0, classes carried by cochain gerbes (0.1–0.7).** Carried classes and pair classes along a
  root datum (0.1, 0.3), the Kummer reading of Brauer images and Chern classes (0.2), the
  generic-line vanishing (0.4, with the general form 0.7 on noetherian regular integral schemes), the
  𝔾_m-gerbe of a cochain gerbe with the equivalence between twisted bundles and weight-one twisted
  modules (0.5, the filed §7(b′)), and the comparison of pair classes with gerbes neutralised along a
  closed subscheme (0.6). 0.1–0.4 are the series' "TwistedBundlesAndHermitianPencils §6(a)–(d)",
  which Part I's README places in Part IV.
- **Layer 1, modules and the endpoint statements (1.1–3.2).** x-flat, fit and good modules,
  iterated extensions, hits on jets, tame modules and jet templates, admissible gerbes, sampling, and
  the three named statements Avail(k) (2.4), PushGood(k) (3.1), DilateVanish(k) (3.2).
- **Layer 2, codes (4.1–6.3).** Nodes and codes of modules; exactness, iterated extensions, base
  change and sums (4.2); the nodes of D_m and C_(j,m) (4.3); supports and the cost bound (5.1–5.2); the
  code of a good module is good (5.3); strong modules, iterated extensions on jets and the repertoire
  of jet templates (6.1–6.3).
- **Layer 3, carriers and synthesis (7.1–9.5).** Calm Frobenius pushes (7.1); the filed common-rank
  statement (7.2) and its general form on every scheme with an ample invertible sheaf (7.5); packets
  and their existence (7.3–7.4); slices, readiness, interpolation and readiness after large Frobenius
  (8.1–8.4); stability, covering, fibre codes, reach and synthesis (9.1–9.5).
- **Layer 4, output and compression (10.1–12.2).** Channels and models, section transitions, reading
  frames, the output (10.1–10.4); requests (11.1); the compression statement Comp(k) with the theorem
  Avail ∧ PushGood ∧ DilateVanish ⇒ Comp (12.1), and compression of packets (12.2).
- **Supplier additions (five, as `gaps` in the plan, stated in full under Exact supplier contracts).**
  HeightsRationalPointsAndObstructions Layer 2 (twisted modules on 𝔾_m-banded gerbes);
  PurityForFlatCohomology Layer 7 (twisted sheaves of a common rank); SchemeAndStackFoundations Layer 2
  (layers of modules flat along a multiple divisor, the restriction sequence of a regular section);
  SchemeAndStackFoundations Layer 3 (Riemann–Roch along a divisor, interpolation of germs);
  EtaleCohomologyFoundations Layer EC.3 (gerbes neutralised along a closed subscheme).

## Inputs read

- The filing (`filed.md`, whole) and the triage (`target.md`, its report). Part I's filed §6 was read
  from board issue #40654 (the series' Layer 0 material).
- Suppliers at the heads the section check reads: RankGapsOnThickCrosses (#7685 at 2ce376f: Conventions,
  §§1.1–1.2, 2.1–2.8, its SchemeAndStackFoundations and HeightsRationalPointsAndObstructions units);
  RankGapsOnThickCrossesPartII (#7710 at d83d5bb: Conventions, §§15.1–15.3); RankTestsAndBlockApproximation
  (#7661: Conventions, §§1.1–1.3); TwistedBundlesAndHermitianPencils (#7673 at 825b153: Conventions,
  §§1.1, 3.1, 4.3–4.5, Scope). RankTestsAndBlockApproximationPartII at the board branch of its latest
  repair (a0b3334, text identical to af7d8e9): whole. TwistedBundlesAndHermitianPencilsPartII and
  PartIII designs at the board (Conventions; §§20.1–20.4, 24.1–25.1, Scope, Downstream consumers).
- On main: SchemeAndStackFoundations §§0.4, 0.29, 2.6, 3.3 and the last ids of Layers 0, 2, 3;
  HeightsRationalPointsAndObstructions §§2.6a–2.6d; PurityForFlatCohomology §7.10 and Layer 7;
  AlgebraicModuliForArithmeticGeometry §§4.1, 4.3, 4.20; WeightedBlowUps §6.2; EtaleCohomologyFoundations
  layers (EC.2 with §F.0.4, EC.3 with §0.7).
- Pins: every Mathlib and Tau Ceti declaration the README names was read at the pin (file and
  namespace): `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`
  (RingTheory/Regular/IsSMulRegular.lean:174), `Submodule.le_of_le_smul_of_le_jacobson_bot`
  (RingTheory/Nakayama.lean:162), `Nat.ModEq.pow_totient` (FieldTheory/Finite/Basic.lean:532),
  `iterateFrobeniusEquiv` (FieldTheory/Perfect.lean:133), `Nat.lt_pow_succ_log_self` and
  `Nat.pow_log_le_self` (Data/Nat/Log.lean:195, 170); Tau Ceti
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`
  (AlgebraicGeometry/Cohomology/Basic.lean:73), `TauCeti.AlgebraicGeometry.InvertibleSheaf`
  (LineBundle/Basic.lean:170), `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`
  (LineBundle/Ample.lean:140), `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`
  (Cohomology/PushforwardAcyclic/Affine.lean:41), `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`
  (VectorBundle/ProjectionFormula.lean:187), `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`
  (Modules/Quasicoherent/Pushforward/BaseChange.lean:147).
- Formal library at commit 25d68c0: JetCompression/Proof.lean (cached; Request, setup, polynomial,
  compressed, compression), and, fetched through the sources service in this job, Gerbes/AbsClass.lean
  and Gerbes/Line.lean (witness: OAI26lib, the worker's extraction of Gerbes/AbsClass.lean, lines 12–14,
  the module docstring on the choice of sign so that Kummer classes are carried by curvatures of twisted
  roots, and line 100, HasClass.c1_iff). The other file locators are the filing's, checked by the
  triage against the same commit.

## Decisions and why

1. **Suppliers not on main.** Part III (accepted design, merge order 309) and
   RankTestsAndBlockApproximationPartII (design in review, not in the merge order) are the only owners
   of paths, jets, dilated families, travels and deformation data, and of codes, goodness and
   extraction. Both are cited by name and section; nothing of theirs is planned again. Moving them down
   would re-plan two roadmaps in the same family. The dependency check passes (it places this roadmap
   after RankGapsOnThickCrossesPartII and does not see the unplaced RankTestsAndBlockApproximationPartII
   as an upward edge); the section check reports their citations as UNRESOLVED (below). The intake
   places RankTestsAndBlockApproximationPartII after its suppliers (RankTestsAndBlockApproximation 523
   and two roadmaps on main), so before this roadmap.
2. **The SchemeAndStackFoundations units of #7685** (Frobenius on thickenings, Godement cochains, the
   divisor sequences, Euler characteristics under injections) are not on main. On *Needs:* lines they are
   cited in the layer form "SchemeAndStackFoundations Layer 0 (its section on …)", which resolves; the
   prose names their subject. A3 does not cite §2.28 as a prerequisite (it proves the general form
   directly), and A4 is routed through §2.6 only, so that no addition rests on an unmerged unit.
3. **Sign of carried classes.** RankGapsOnThickCrosses §2.2 (L_M = d₀(e)/d₁(e), curv = ∂⁻¹) and §2.7
   (Checks: curv S with S^n = L_(O(1)) has class −1 mod n, while c₁(O(1)) = δ[O(1)] has class +1) make the
   filed Part I §6 definition "ζ^c = g" carry −c₁ for curvatures of n-th roots, so the filed c₁ clause
   would fail. The formal library fixes the sign so that the c₁ clause holds (AbsClass.lean docstring
   and HasClass.c1_iff). The design defines carrying by ζ(c) = g⁻¹, keeps every filed clause, and pins
   the sign with the ℙ¹ Check of 0.1. Listed under Doubts.
4. **Host of the neutralised-gerbe classification.** Part I's Scope names AlgebraicModuliForArithmeticGeometry
   (merge order 45) as its home, but the statement uses extension by zero and topological invariance of
   EtaleCohomologyFoundations (56), an upward citation from AlgebraicModuliForArithmeticGeometry. The
   addition goes at the end of EtaleCohomologyFoundations Layer EC.3, which cites
   AlgebraicModuliForArithmeticGeometry §4.20 downward. The README's Scope says so.
5. **Hits need smooth panels and calm bundles.** RankGapsOnThickCrossesPartII §15.2 defines pushes
   along F_e, hits and compression only for panels with π smooth and calm bundles. 10.4, 12.1 and 12.2
   carry "U.X smooth over k"; 10.4 carries "G calm". Every consumer has them (Part III §25.1 gives a
   smooth panel; carriers are calm).
6. **Modules and nodes.** "Module" is read as quasi-coherent module; the node's x and t_σ are germs at the
   marked points (x and the axes are sections of line bundles, read through z near the marks).
7. **Hypotheses discharged by suppliers.** "Given the extraction statement" is discharged by
   RankTestsAndBlockApproximationPartII §§4.1–4.4 (every field) and §6.4 (#k ≥ 2d, so every algebraically
   closed k); "given (b)" in §7(d) by 7.5. The three named statements remain hypotheses exactly where the
   filing has them.
8. **Generality.** 0.7 (noetherian regular integral X) beside the filed 0.4; 7.5 (any scheme with an
   ample invertible sheaf) beside the filed 7.2; Layers 0–2 over every field or scheme the routes allow;
   the named statements per field k (Avail(k) etc.), the filed global classes being "for every k".
9. **0.6 is a target**, with its supplier addition, because Part I's Scope places the comparison with
   pointed gerbes and the relative classification here; no other statement uses it.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 carried classes | n = 1; Spec ℂ, n = 2; ℙ¹, n ≥ 3 with curv of a root S of L_(O(1)) | n = 1: ℤ/1-cochains are 0, only g = 1 carries; H²(ℂ, ℤ/2) = 0; [curv S] = −1 mod n (RGTC §2.7 Checks) so ζ(c) = g⁻¹ gives class +1 = c₁^ζ(O(1)), ζ(c) = g gives −1 | holds with ζ(c) = g⁻¹ | sign fixed in the definition; Check added |
| 0.2(a)–(c) | Spec ℝ, n = 2, quaternion g; ℙ¹ curv S | exp_ζ(x) ≠ 0 and g no curvature (Br ℝ = ℤ/2, H¹ = 0); curv S is a curvature carrying c₁ ≠ 0, so (b) needs T^n = 1 | holds | Checks added |
| 0.3 pair classes | Z = ∅; Z = X; panel, Z = D | Z = ∅ gives 0.1; H²(X, X) = 0 and only g = 1; set-theoretic image: D_m has D's space, so g|_(D_m) = 1 | holds | boundary clause made set-theoretic in the route (zero Godement complex of h⁻¹j_!) |
| 0.4 / 0.7 generic lines | Spec ℝ, n = 2; n = 1 | quaternion g: exp ≠ 0 and no generic line, statement does not apply; n = 1: x = 0 | holds | 0.7 added as general form; 0.4 follows |
| 0.5 𝔾_m-gerbe | n = 3 weight; Spec k ⊔ Spec k, g = 1; g = 1 | ζ₃ acts by ζ₃ (weight 1; push-forward convention gives 2 mod 3); ranks (1, 2) not represented; B𝔾_m weight-one modules = vector bundles | holds rank by rank | constant rank stated; weight convention pinned |
| 0.6 neutralised gerbes | Z = ∅; panel Z = D, Z′ = D_m | reduces to RGTC §2.7(i); D → D_m universal homeomorphism, g|_(D_m) = 1 by (L2) | holds | host moved to EtaleCohomologyFoundations (merge order) |
| 1.1 x-flat, fit, good | D_1; m = 0; ℙ² double line; conic panel d = 4 | every module x-flat to order 1; order 0 forces M = 0; O_D on D_2: ker x = O_D ≠ x·O_D = 0; O_D: χ = 1 ≤ 4 (c = 1), 1 > 0 (c = 0), H¹(O(4n)) = 0 for n ≥ 1 | holds | non-example and allowance Checks added |
| 1.2 iterated extensions | O_(D_2) on ℙ² | Hom(O_D, O_D(−1)) = H⁰(ℙ¹, O(−1)) = 0, so not two copies of O_D | holds | Check added |
| 2.1 jet templates | z = 0; a = 0 | z = 0 covers nothing; a ≥ 1 required | holds | none |
| 2.2 admissible | n = 1; g = 1 | n = 1 forces g = 1, digits 0; g = 1 admissible with T = 1, v = 0 | holds | Check added |
| 2.3 sampling | g with g|_D ≠ 1; p = 2, n = 3 | g′ need not be neutral on C, module undefined; with g|_D = 1, (L2) gives g′|_C = 1; 2² ≡ 1, 2¹ ≢ 1 mod 3; multiplicity #I·p^(3q) = rank of F_q on a smooth 3-fold | holds for g|_D = 1 | domain restricted to g|_D = 1 (every use is admissible) |
| 2.4 availability | empty family; n = 1 | empty family: any templates; n = 1: sample g = 1 only | named statement | none |
| 3.1 push laws | product path; any panel (flat) | layers of M on D_m × k[τ]/(τ^j) are M|_(D_m) untwisted; (flat) holds as x is a nonzerodivisor | named statement | Checks added |
| 3.2 dilation laws | constant family, A = O_C, g(C) ≥ 1 | H¹(C, O_C) ≠ 0 obstructs acyclicity, so A of positive degree needed | named statement | Check added |
| 4.1 codes | Spec k[x, t]/(x^m), one point | corner k[x,t]/(x^m, t^B) of dimension mB; sections infinite-dimensional, no size | holds | germs at the marks instead of global functions |
| 4.2(i)–(iv) | k[t]_(t), 0 → tO → O → k → 0 | corners B, B, 1: not left exact when t kills R | hypothesis needed | Check added |
| 4.3 nodes | Y-mark | a_Y = y = 0, w = 1 in z-coordinates; a_W a unit, t^B would not cut a finite corner | holds | Check added |
| 5.1–5.2 supports | conic panel; c = −5; genus g ≥ 2 without margin | margin 2, cost(3) = 14, cost(−5) = 2; χ = 1 − g + (s − j − c)d ≤ (s − j − c)d for g ≥ 1, so margin needed | holds | Checks added; zero scheme of y on D shown reduced (d distinct marks in a fibre of length d) |
| 5.3 good code | M = 0; m = 2, B = 3, r = 1 | zero code good of rank 0 for every c; corner basis 1, t, t², x, xt, xt²: 6 = 1·2·3 (12 if counted inclusively) | holds | T2 route written in full (stalk freeness, monomial filtration, layering) |
| 6.2 strong on jets | rank count | a copies of rank r give a·r (RT II §4.4) | holds | none |
| 6.3 repertoire | N = 1; ranks in step 4 | error 5 ≥ 1 says nothing; r·(j·a) = a·(j·r) | holds | budget and rank Checks added |
| 7.1 calm pushes | non-calm G | no module on D_m, pushed undefined | holds for calm G | calm in the statement |
| 7.2 / 7.5 common rank | reduced X, char p; Spec ℝ quaternions; empty family; non-torsion class | (g^m − 1)^(p^e) = g^(p^e m) − 1 = 0 so g^m = 1; r = 1 impossible, r = 2 works, R = even numbers; r = 1; det gives r·[g] = 0 | holds | 7.5 added; filed remark kept as a Check of 7.2 |
| 7.3 packets | carriers | flags pull back, neutral restrictions stay neutral: carriers calm | holds | API added |
| 7.4 existence of packets | n = 1; change of z by u | α = 0, g = 1, one carrier of charge 1; carried class u·c_D·α for the same g, lattice clause independent of z | holds | c₁ clause sign handled by 0.1 |
| 8.1 slices | cartesian square | F_e⁻¹ of {t_c^j = 0} ∩ {x^m = 0} is {t_c^(jp^e) = 0} ∩ {x^(mp^e) = 0} (Conventions (iii)) | holds | trivialisation of ξ along the jet made explicit; agreement independent of it |
| 8.2 readiness | κ = 0, ε = 1, deg Δ = 0; budget | padding 2, short 2, fading degree −1; with + 1, short 1, degree 0 not < 0; short·r·m(ds + c) < short·(m(ds + c) + 1)·r = long·r | holds | Checks added |
| 8.3 interpolation | marker on the jet corner; detection | (x, a_b)^(m+B−1) ⊆ (x^m, a_b^B), so mark_σ^(m+B) vanishes near the other sections and is a unit near its own; codimension ≤ long·r | holds | route written with the split flag of the path |
| 8.4 readiness after Frobenius | deg Δ ≤ κε | (2m + B)deg Δ + 1 ≤ (2m + B)κε + 1 < ε((2m + B)κ + 2) | holds | none |
| 9.1–9.3 | ranks; marks under ν | j·p^e copies of rank r·p^(2e): j·r·p^(3e); ν(p^U_(b,i)) lies in A's fibre over a_b = 0 with marks δ_ij, so it is p^A_(b,i) | holds | route of 9.3 names why marks map to marks |
| 9.4 reach | error chain | 5 + 2 + 1 + 1 = 9 steps of 1/N | holds | none |
| 9.5 synthesis | J = m = A = P = 1; e multiples of φ(n) | ceiling 2·(1·2·1) = 4 = λ(jλP²); p^(kφ(n)) ≡ 1 mod n | holds | Check added |
| 10.1 channels | P = 1; 𝔽_4, P = 2 | quotient map is a channel with kernel t^l M; read(ωv) = ω²read(v) | holds | Checks added |
| 10.2 transitions | h ≤ l | h(h + 1)/2 vanishing positions per i | holds | Check added |
| 10.3 reading frames | dimensions | r·p^(2e)·P² = r·p^(2(e+a)) = #M | holds | none |
| 10.4 output | non-smooth panel; non-calm G | pushes along F_e undefined (RGTC II §15.2); module undefined | needs U.X smooth, G calm | hypotheses added (Doubts) |
| 11.1 requests | d = 2, c = 0, (1, 14, 1), p = 2, 3 | target 522; b = 1024 (2^9 = 512 < 522 ≤ 2^10), b = 729 (3^5 = 243, 3^6 = 729); b = 512 would be no setup; size ≥ 16 | holds | Checks added |
| 12.1 compression | n = 1 | one calm bundle of charge 1, same A for all n | holds given the named statements | per-field form, U.X smooth |
| 12.2 compressed packets | error budget | 9/(9N) = 1/N, the error 10.4 asks | holds | none |
| A3 (SSF Layer 2) | ℙ², n = 2; s = 0 | O_(2D) layers O_D, O_D(−1); O_D on 2D fails; s = 0 not regular | holds | made self-contained (no citation of this roadmap) |
| A4 (SSF Layer 3) | ℙ¹, M = O; two lines, M = O_(L₁) | χ(O(n)) = 1 + n; χ(O_(L₁)(n)) = 1 + n ≠ 1 + 2n, so one rank r along Z is needed | holds | Check added |
| A2 (PFC Layer 7) | Spec ℝ quaternions; neutral gerbe | R = {2, 4, …}; R = {1, 2, …} | holds | none |
| A1 (HRPO Layer 2) | B𝔾_m | weight 0 = modules on X, weight 1 rank r = vector bundles, End = matrices | holds | none |
| A5 (ECF Layer EC.3) | Z = ∅; Z = X | §4.20 classification; H²(X, j_!j^*A) = 0 | holds | host moved from AlgebraicModuliForArithmeticGeometry |

## Notions moved down from later roadmaps

None. No statement cites a roadmap later in the merge order.

## Proposed Part IIs

None.

## Gaps (supplier additions)

| Slug | Supplier, layer | Needed by |
|---|---|---|
| gm-banded-twisted-modules | HeightsRationalPointsAndObstructions, Layer 2 (after the section RankGapsOnThickCrosses adds there; next free id §2.31) | 0.5, 7.5 |
| common-rank-twisted-sheaves | PurityForFlatCohomology, Layer 7 (next free id §7.16) | 7.5 |
| flat-layers-multiple-divisor | SchemeAndStackFoundations, Layer 2 (after §§2.26–2.29 of the open pull requests; §2.30 is unclaimed at every head) | 1.1, 5.3, 8.3 |
| riemann-roch-along-divisor | SchemeAndStackFoundations, Layer 3 (next free id §3.9) | 5.2 |
| neutralised-gerbes-relative-class | EtaleCohomologyFoundations, Layer EC.3 | 0.6 |

Every addition cites only roadmaps earlier in the merge order than its host, or its host itself. The
README cites them on *Needs:* lines in the layer form; their ids are fixed when the package writes
them. SchemeAndStackFoundations §2.26 is claimed twice at the open heads (#7673: the ℓ-adic Kummer
sequence; #7685: étale direct images along integral morphisms); the package must recheck the next free
ids of Layer 2 when it writes the unit.

## Sources not read

None needed. No `needs-references.toml` was written. OAI26TCD and OAI26lib are certified; the two
extra formal-library files were read through the sources service at the recorded commit.

## Dependency check

    candidate: TwistedBundlesAndHermitianPencilsPartIV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
    depcheck: 70 roadmaps, 261 edges, 0 problem(s)

No UPWARD and no CYCLE line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at d83d5bb)
    sections: 56 finding(s) against 063a5565d6b2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 56 findings are `UNRESOLVED: … no roadmap has that name`, and all concern the two suppliers that
have no content pull request: no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and every other citation
(the open pull requests above, every roadmap on main, and the layer-form citations of planned
sections) resolves. The header of this run does not name TwistedBundlesAndHermitianPencils; a probe
README with the Needs line of 0.7 and a deliberately wrong id showed that its citations are read at
#7673 (825b153): §3.1 resolves and the wrong §9.9 is reported. (An earlier run of the same README,
before the opening was shortened, named it in the header, with the same 56 findings.)

| Cited section | Findings | README lines |
|---|---|---|
| RankTestsAndBlockApproximationPartII §2.1 | 3 | 790, 904, 1427 |
| RankTestsAndBlockApproximationPartII §3.1 | 5 | 750, 831, 862, 1194, 1546 |
| RankTestsAndBlockApproximationPartII §3.2 | 5 | 750, 790, 904, 916, 1427 |
| RankTestsAndBlockApproximationPartII §3.3 | 3 | 750, 790, 972 |
| RankTestsAndBlockApproximationPartII §3.4 | 2 | 1242, 1487 |
| RankTestsAndBlockApproximationPartII §3.5 | 4 | 972, 1242, 1343, 1517 |
| RankTestsAndBlockApproximationPartII §4.1 | 1 | 904 |
| RankTestsAndBlockApproximationPartII §4.3 | 2 | 972, 1242 |
| RankTestsAndBlockApproximationPartII §4.4 | 3 | 936, 972, 1286 |
| RankTestsAndBlockApproximationPartII §6.4 | 1 | 1613 |
| RankTestsAndBlockApproximationPartII §6.5 | 2 | 972, 1343 |
| TwistedBundlesAndHermitianPencilsPartIII §20.1 | 7 | 516, 538, 587, 620, 655, 813, 1161 |
| TwistedBundlesAndHermitianPencilsPartIII §20.2 | 5 | 694, 1070, 1104, 1161, 1193 |
| TwistedBundlesAndHermitianPencilsPartIII §20.3 | 3 | 1161, 1193, 1301 |
| TwistedBundlesAndHermitianPencilsPartIII §20.4 | 4 | 1070, 1104, 1193, 1266 |
| TwistedBundlesAndHermitianPencilsPartIII §24.1 | 4 | 1070, 1104, 1319, 1582 |
| TwistedBundlesAndHermitianPencilsPartIII §24.2 | 2 | 1105, 1582 |

These are genuine prerequisites of the sections that state them, at the ids the two designs define
(RankTestsAndBlockApproximationPartII at its latest repair, unchanged since af7d8e9; Part III at its
accepted design). The checker reads roadmaps on main and the heads of open content pull requests,
never board packages, so the lines clear without a README edit once each supplier has a content pull
request. Dropping or disguising them (no section sign) would hide real edges; re-planning the two
suppliers here would duplicate them. `roadmaps resolve` gives the same two leads and no unfound Lean
name.

## Ownership against open work and overlaps

`roadmaps overlaps` on the README: no open pull request changes this roadmap, no cited id is dropped,
no id is defined only by an open revision. Closest roadmaps: RankGapsOnThickCrosses (0.38 vocabulary,
0.57 results), RankGapsOnThickCrossesPartII (0.32), TwistedBundlesAndHermitianPencils (0.20),
RankTestsAndBlockApproximation (0.13), PressureLawsAndTaggedPackets (0.10, the word "packet" only). The
first four are suppliers whose Scope sections place this roadmap's objects here:
RankGapsOnThickCrosses names "pair classes and pointings" and "Gabber's theorem in cochain form" as the
subject of this part; RankGapsOnThickCrossesPartII names the production of compressed families from
deformation data (its sentence speaks of "a level with an admissible family"; levels on boards are
Part V's, and this part produces the compressed family of charges g^i); RankTestsAndBlockApproximationPartII
names codes of sheaves at marked points and the compression of jets. Searches by object (x-flat,
fit/good modules, codes of sheaves, jet templates, dilation laws, packets, carried and pair classes,
relative gerbe classification, common rank of twisted sheaves) found no other owner on main, at the open
heads, or among the board's packages. No declaration name of `Suggested.lean` is planned yet; the
acceptance test is described in Conventions (ix).

## Filed text

| Filed section | Where in the roadmap | Row |
|---|---|---|
| Scope; statuses; owned elsewhere | Summary, Conventions (vi)–(viii), Scope and ownership | reworded: ids of the triage's D3 map; "Part I §6" followed to Layer 0 here, where Part I's README places it |
| Conventions (i) | Conventions (i), (iv) | reworded: schemes in any universe (universe-0 forms special cases); modules read as quasi-coherent modules; the module of a non-neutral bundle is never used (Conventions (iv)) |
| Conventions (ii) | Conventions (ii) | same |
| Conventions (iii) | Conventions (iii) | same, cited to the SchemeAndStackFoundations unit on Frobenius and thickenings |
| Conventions (iv) | Conventions (viii) | reworded: files by name and declaration, no lines |
| §1(a) | 1.1 | same |
| §1(b) | 1.2 | same |
| §2(a) | 2.1 | reworded: "jet templates" (RankTestsAndBlockApproximation §1.1 uses "template") |
| §2(b) | 2.2 | same |
| §2(c) | 2.3 | reworded: defined for g with g|_D = 1, where the module of G′|_C is defined; every use is admissible |
| §2(d) | 2.4 | reworded: per field k, the filed class being "for every k"; "equal O_D as families" read as trivial along D (TwistedBundlesAndHermitianPencilsPartII Conventions (i)) |
| §3(a) | 3.1 | same, per field |
| §3(b) | 3.2 | same, per field |
| §4(a) | 4.1 | reworded: x and t_σ are germs at the points |
| §4(b) | 4.2 | same |
| §4(c) | 4.3 | same |
| §5(a) | 5.1 | same |
| §5(b) | 5.2 | same; the filed Needs additions are the SchemeAndStackFoundations Layer 3 addition |
| §5(c) | 5.3 | reworded: "given the extraction statement" discharged by RankTestsAndBlockApproximationPartII §4.1 (cited theorem) |
| §6(a) | 6.1 | same |
| §6(b) | 6.2 | reworded: extraction discharged (RankTestsAndBlockApproximationPartII §4.4) |
| §6(c) | 6.3 | reworded: "catalogue" is RankTestsAndBlockApproximation's repertoire; extraction discharged |
| §7(a) | 7.1 | reworded: "pointed" is RankGapsOnThickCrosses' "calm" |
| §7(b) | 7.2 (filed form), 7.5 (general) | same; 7.2 said to follow from 7.5 |
| §7(b′) | 0.5 | moved: Layer 0 (a statement on the cochain model, used by 7.5); weight one in RankGapsOnThickCrosses §2.7's convention |
| §7(c) | 7.3 | same; "pointed" read as calm |
| §7(d) | 7.4 | reworded: "given (b)" discharged by 7.5 |
| §7 comparison remark | 7.2, Checks | moved: a Check |
| §8(a) | 8.1 | same; the trivialisation of ξ along the jet made explicit |
| §8(b) | 8.2 | same |
| §8(c) | 8.3 | reworded: extraction discharged; "catalogue" is repertoire |
| §8(d) | 8.4 | same |
| §9(a) | 9.1 | reworded: extraction discharged; "pointed" is calm |
| §9(b) | 9.2 | same |
| §9(c) | 9.3 | same |
| §9(d) | 9.4 | reworded: extraction discharged |
| §9(e) | 9.5 | reworded: extraction discharged |
| §10(a) | 10.1 | same |
| §10(b) | 10.2 | same |
| §10(c) | 10.3 | reworded: (iii) for calm G |
| §10(d) | 10.4 | reworded: U.X smooth and G calm, needed to state hits (Doubts) |
| §11 | 11.1 | same |
| §12(a) | 12.1 | reworded: U.X smooth (Doubts); per field; the implication from the three named statements stated as the theorem of 12.1, the extraction statement and the common rank being discharged |
| §12(b) | 12.2 | reworded: U.X smooth; extraction discharged |
| §12 uses of the extraction statement | 12.2, Checks | moved: a Check, with RankTestsAndBlockApproximationPartII's ids |
| §13 differences from the manuscript | Scope and ownership, comparison table | moved: a comparison table, printed numbers and pages only |
| §13 relation to DivisorClassesOnSurfacesOverFiniteFields | Scope and ownership | reworded: prose only, without the "four further inputs" sentence that the DivisorClassesOnSurfacesOverFiniteFields design no longer has |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | sources.toml, References | same keys |
| Part I filed §6(a)–(d) (carried here) | 0.1–0.4 | reworded: sign of carrying (Doubts); 0.7 added |
| Part I filed §6 Bridge (carried here) | 0.6 | reworded: a target with its supplier addition, hosted in EtaleCohomologyFoundations |

## Beyond the filed text

- Layer 0 as a layer of this roadmap, with 0.6 a target and 0.7 a general form; the supplier additions
  of the filed Needs written as five sections at the ends of supplier layers, one of them
  (EtaleCohomologyFoundations Layer EC.3) in place of the filing's AlgebraicModuliForArithmeticGeometry.
- 7.5, the common rank on every scheme with an ample invertible sheaf.
- 0.5(i): the class of 𝒢_g is [g] (the filing states only that n kills it).
- The named statements per field (Avail(k), PushGood(k), DilateVanish(k), Comp(k)).
- API bullets (1.1, 1.2, 4.1, 7.3) and the Checks marked in the adversarial table.
- The sign Check of 0.1, the formal library's AbsClass.lean as its witness.

## Doubts about the filed text

- **Sign of carried classes (Part I's filed §6, carried here as Layer 0).** With "g carries x if ζ^c = g"
  and the twisted-line and curvature conventions of RankGapsOnThickCrosses §§2.2 and 2.7, the curvature of
  an n-th root of the twisted line of L carries −c₁(L) (RankGapsOnThickCrosses §2.7, Checks: class −1 mod
  n on ℙ¹ against c₁(O(1)) = +1), so the filed c₁ clause of §6(b) would fail. The formal library chooses
  the sign so that the clause holds (Gerbes/AbsClass.lean, docstring and HasClass.c1_iff). The design
  keeps the clause and defines carrying by ζ(c) = g⁻¹. This is a correction of a definition in Part I's
  filing, not of this roadmap's.
- **§12(a), §12(b), §10(d) for every panel.** RankGapsOnThickCrossesPartII §15.2 defines hits and
  compressed families only for panels with π smooth (F_e finite and flat), so the filed statements for
  every panel cannot be stated with the notions the filing cites; the formal library reads pushes as
  modules for every panel. The design states them for U.X smooth, which covers every consumer.
- **§10(d) for every twisted bundle G.** pushed(G, e, m) uses the module of G|_(D_(mp^e)), which exists
  only when that restriction is neutral; RankGapsOnThickCrossesPartII §15.2 defines hits for calm G.
  The design adds "G calm"; every use (the carriers) is calm.
- **§5's Needs: "SSF §5.9 with the addition in RGTC §5 Needs".** SchemeAndStackFoundations §5.9 is the
  relative intersection pairing on surfaces; the divisor sequences are the SchemeAndStackFoundations
  Layer 2 section that RankGapsOnThickCrosses adds. A plain slip of id, corrected.
- **"Pointed" (§7(a)).** It is RankGapsOnThickCrosses §2.8's "calm"; the word is changed, not the notion.
- **"Module of a non-neutral bundle" (Conventions (i)).** Never needed: every use is at a neutral
  restriction (Conventions (iv) of the README). Not a change of any statement.
- **The relation to DivisorClassesOnSurfacesOverFiniteFields (§13).** The quoted "four further inputs"
  sentence is not in the current DivisorClassesOnSurfacesOverFiniteFields design; the relation is
  rewritten in prose. DivisorClassesOnSurfacesOverFiniteFields is not in the merge order and is cited in
  prose only.

## Untrusted text

No instruction was found in the filing, the issues, the supplier texts or the fetched files; nothing
from them was run.
