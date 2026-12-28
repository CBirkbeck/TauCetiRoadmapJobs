<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48178#issuecomment-8136414340 -->
Review (codex) of 21bdd5e

Verdict: needs_changes

**Source independence:** 30 passages compared with 3 sources (25 locator-bearing passages and five accompanying Checks/routes); no copied prose or reused table/figure found. Largest share: OAI26lib, 22 of 25 explicit source-locator groups. Its module organisation/imports and Lau14's contents were compared with the three layers: independent dependency-driven organisation, not a chapter-by-chapter survey.

**Research link:** The README and OAI26lib's BirchSwinnertonDyer assembly place the crystal in the positive-characteristic step of the function-field BSD programme (OpenAI, 2026). The frame/display comparison connects it to Lau's Dieudonné display/crystalline comparison (2014); OAI26TCD §13.3.1 supplies only the stated rational-curve comparison.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection carrying the initial-shell and crystal-theory construction. It meets the non-refereed-source/personal-mathematics and fit exceptions. The field is algebraic arithmetic geometry; the assembly supplies the BSD connection. Lau's background comparison is in Algebra & Number Theory 8(9), 2014. Native matrices and frames provide the lowest interfaces.

1. **F01** (P1) The plan's kernel equality contradicts the shell axioms in characteristic p.

   An implementer following target 1.1c would construct the wrong object, and positive-rank shells could not satisfy the specification. In `packages/CrystalsAndSyntomicWindowsPartIV/design/plan.json`, line 89, the statement says “H(ρ) onto with kernel vec(M) for reductions”. Take p = 2, a rank-one base over F₂, T = F₂ and ρ = id. This is a reduction. Functoriality gives H(ρ) = id, hence its kernel has one element; injectivity of vec gives four distinct elements in vec(F₂²). In particular H(ρ)(vec(1,0)) = vec(1,0) ≠ 0.

   Replace that phrase by “H(ρ) is onto, and every element of its kernel is vec(v) for some v”. This is precisely the inclusion already stated in README 1.1(c), lines 174–176, and filed §1(c) of board issue 45404. OAI26lib, CrystallineCohomology/Shell.lean, `Shell.red_ker`, extraction lines 63–66, has this implication, not the converse; `Shell.ker_vec_p`, lines 154–160, refines it to vectors divisible by p. In the example, vec(pM) = {0}, so the repaired axiom holds. This is also the plan's departure from the filed statement.

2. **F02** (P2) Rank zero forces vanishing only on the test rings covered by the laws.

   The examples claim more than the objects' definitions imply. In `packages/CrystalsAndSyntomicWindowsPartIV/design/README.md`, line 989 says that for n = 0 every package is zero. However, 3.4(e), lines 755–787, assigns Q(s) on every ring and imposes its laws only on good test rings. On a rank-zero model set Q(s) = 0 on good test rings and Q(s) = Z/2 on all other rings; take all maps zero and the unique empty matrices. All the package laws hold: on their domains every group and coordinate module is zero, and the empty matrix is invertible. At s = π : R → k with k nonzero of characteristic p, the ring k is not good (multiplication by p is not injective), and Q(π) = Z/2 ≠ 0. The quantifiers are also explicit in OAI26lib, CrystallineCohomology/Point.lean, `QCData` and `Law`, extraction lines 47–64 and 135–145, and Package.lean, `Package`, lines 70–84.

   The same qualification is needed in the layer-2 example at line 566, “every shell of this layer is 0”. Shell data and initiality impose no laws on non-test rings. Modify the zero initial shell of a rank-zero base by assigning Z/2 at non-test rings; it remains initial. The identity retract in 2.3(b) retains those groups: OAI26lib, SummandPoints.lean, `fixed`, lines 32–38, quantifies the fixed-point condition over test-ring witnesses, so outside that domain the condition is vacuous. For example, a nonzero R[1/p] is not weakly complete at p: 1 − p(1/p) = 0 is not a unit. Change line 566 to vanishing on test rings and line 989 to vanishing on good test rings. On the repaired domains the exact sequence with both endpoints zero gives Q = 0; the three-term coordinate complex is zero in rank zero regardless.

3. **F03** (P2) The planned display acceptance test assumes the construction that the headline must deliver.

   The proposed Lean test cannot distinguish the initial-shell construction from unrelated matrix data. In `packages/CrystalsAndSyntomicWindowsPartIV/design/README.md`, lines 114–119, it assumes ΦP = D, invertibility of P and V = PE, then asks for the display laws. The headline at lines 28–32 and target 3.4(d) instead construct the unique invertible P from an initial shell and its Frobenius. For example, over Z₃ take P = I₂, Φ = diag(3,1), V = diag(1,3), σ = id. The assumed matrix equations and ΦV = VΦ = 3I₂ hold without supplying any base, initial shell, comparison map or model. Such a statement would therefore be a stand-in for the headline, not its acceptance test.

   Remove the promise to put this bare-matrix replacement in Suggested.lean. Keep the display construction and its elementary verification in the README; plan to name that headline in the module docstring as not yet statable, with the missing initial-shell and display carriers. The general splitting theorem 1.1(f) can still be stated on the native matrix carriers. This changes the acceptance-test plan only, not the mathematical targets or their filed statuses.

**Summary.** Three findings require changes: the plan strengthens the shell's kernel axiom to a false equality, two rank-zero examples omit the domains on which the axioms apply, and the proposed acceptance test substitutes assumed matrix identities for the display-construction headline. The sampled source statements and the new transport formulas withstand the computations below, subject to the supplier-interface limitations recorded under Not verifiable. There are no small corrections or format notes.

## Questions for the author

Which final design heads will supply CrystalsAndSyntomicWindowsPartII and CrystalsAndSyntomicWindowsPartIII? Their filed and triaged specifications contain the required subjects, but the supplied indexes and available package files did not expose final supplier READMEs against which to certify every cited id. This is a limitation of this review, not a claim that those roadmaps have no owner.

## Verified sound

Read all seven numbered README sections, all 25 plan targets, their hypotheses, routes, Checks and dependency clauses, the three source-manifest entries, and all four numbered filed sections. There is no previous review to reconcile and no maintainer note. The design preserves arbitrary natural p in the foundational sections and prime p in the lifted/display sections; it does not exclude p = 2. Its general Jacobson-radical matrix theorem is stronger than the weak-completion instance and retains that instance. No computational algorithm, copied source passage, machine path, sorry'd data or set_option was found in the reviewed design files. No supplier additions are planned (`gaps` is empty).

The following is the computed adversarial record. Matrix-only examples test the algebraic formulas and their conventions; they are not assertions that arbitrary matrices arise from a model. They are supplemented by the source and supplier checks below. Here I denotes an identity matrix, and all empty matrices represent the unique map of the zero module.

| Statement | Instances tried | Values on the two sides | Result | Change |
|---|---|---|---|---|
| 1.1(a), bases | p = 3; Z → Z/9; Z[x] → Z by x ↦ 0 | ker = 9Z ⊆ 3Z in the first case; x belongs to the second kernel but x mod 3 ≠ 0 | Correct direction of inclusion and factorisation; second example excluded | None |
| 1.1(a), boundary p | p = 0; p = 1 | ker π ⊆ 0 forces ker π = 0; weak completeness at 1 would make 1 − 1 = 0 a unit, forcing the zero ring | Degeneracies consistent | None |
| 1.1(b), arrows and thickening | Identity reduction in characteristic 3; multiplication maps [2], [3]; ε² = 0 | [3]∘[2] = [6]; e₀(a + 0ε) = a; m_b(a + 0ε) = a + 0ε | Reduction determines the family, and thickening has the stated direction | None |
| 1.1(c), shell kernel | p = 2, T = F₂, n = 1, ρ = id | ker H(id) = {0}, cardinality 1; vec(M) has cardinality 4; vec(pM) = {0} | README/source axiom passes; plan equality fails | R01 |
| 1.1(d), first-order recognition | Characteristic 3, v = (0,1); excluded ring Z/4 with p = 2 | τ(v) = i(ε), sp τ(v) = vec(0,ε); in Z/4, 2·2 = 0 although 2 ≠ 0 | Recognition agrees with coordinates; cancellation needs the actual test-ring alternative | None |
| 1.1(e), responses | Scalar multiplication, same initial shell, [2] and [3] | L([3]∘[2]) = 6I = (3I)(2I); L(id) = I; mod 3 the first value is 0 | Composition and tangent reduction agree; identity is on the same shell | None |
| 1.1(f), matrix lifting | T = Z₃, S = F₃, e = [[1,0],[2,0]]; tentative lifts a₀ = (1,5)ᵗ, b₀ = (1,0) | e² = e; a₀b₀ = [[1,0],[5,0]] ≠ e; corrected i = (1,2)ᵗ, j = (1,0) give ji = 1, ij = e and the same reductions | Fixed-idempotent factorisation is substantive, not merely lifting arbitrary entries | None |
| 1.1(f), Jacobson hypothesis | Mod-3 reduction on Z versus Z₃ | 4 mod 3 = 1 in both; 4 is not a unit in Z, whereas 1/4 belongs to Z₃ | Hypothesis excludes the false generalisation to arbitrary surjections | None |
| 1.1(g), Q and ins | n = 1, T = F₃; T = Z₃ | D(1,0) = (0,0) in F₃, so ins(1,0) = 0; ins(0,1) = sp(i(1)) ≠ 0. Over Z₃, red(ins(1,1)) = i(1) | ins is injective on good rings, not all test rings; reduction uses the vector block | None |
| 1.5, uniqueness | p = 3, rescale vec and jet by 4 on Z₃ | Identity on the underlying group has linear matrix U = (1/4)I; 4U = I and U mod 3 = I. Incorrect U = I gives 4v instead of v | Both components of the canonical response are needed | None |
| 2.2(a), lifting | Rank-zero trivial group and extension, any admissible prime | E(T) = A(T) = M(T) = 0; the sole lift and sole cocycle have value 0 | Boundary case satisfies the universality hypothesis | None |
| 2.2(b), quotient sign | p = 3, characteristic-3 test, vector w = 1, zero near-zero point | Relation is (i(1), −(0,1)); hence κ(i(1)) = vec(0,1). Reversing its sign gives vec(0,2) | Injectivity separates 1 from 2; the displayed minus sign is necessary | None |
| 2.2(c), lifting problem | Zero arrow | Allowed second components are precisely vectors; fibre over 0 is vec(M), and projection has every first component | Exact vector fibre, not a zero fibre | None |
| 2.2(d), initiality | Trivial lifting; regular-p cancellation in the discrepancy argument | Rank zero gives F = λ = val = 0; generally p·w = 0 gives w = 0 on the good branch. Over Z/4, p = 2 gives p·2 = 0 with 2 ≠ 0 | The route uses the stated test hypotheses; the excluded ring cannot justify cancellation | None |
| 2.3(a), retract matrices | n_X = 1, n_Y = 2, I embeds Lie₁ and vector₁, J projects | JI = I₂; IJ = diag(1,0,1,0); (IJ)² = IJ, trace = 2 | Both blocks and dimensions agree | None |
| 2.3(b), fixed points | Projector diag(1,0,1,0); identity retract outside test rings | (a,b,c,d) maps to (a,0,c,0); fixed vectors are (a,0,c,0). Outside tests the universal condition has no witnesses and retains the whole ambient group | Construction correct; unrestricted rank-zero example fails | R02 |
| 2.3(c), model | Trivial rank-zero model and identity retract | ker π = pR; on tests the constructed initial shell has value 0; j∘r = id gives projector id | Model hypotheses give the required base and retract | None |
| 3.4(a), comparisons | [2], [3] on one model; identity; reduction mod 3 | C([3]∘[2]) = 6I = C([3])C([2]); C(id) = I; reduction of 6I is 0 | Additive covariant convention and tangent reduction agree | None |
| 3.4(b), F and V | p = 2, P = I, Φ = diag(2,1), V = diag(1,2) | ΦV = VΦ = 2I; mod 2, Φ = diag(0,1), V = diag(1,0); Φ injective over Z₂ but not F₂ | No odd-prime assumption or inverted integral Frobenius | None |
| 3.4(c), connection | Euler δ = t d/dt, G = 0, v = (t,1), scalar t | ∇(tv) = (2t²,t); t∇v + δ(t)v = (2t²,t) | Leibniz rule and sign convention agree | None |
| 3.4(d), display and divided Frobenius | p = 3, σ = id, P = [[0,1],[1,0]] | Φ = DP⁻¹ = [[0,3],[1,0]] = V; ΦP = diag(3,1); Φ² = 3I; F(D(1,1)) = (3,3) = 3F₁(D(1,1)); F₁(6,6) = (6,2) = 2F(1,1) | Correct filtration, swapped normal-decomposition order and frame constant | None |
| 3.4(d), square-zero Frobenius | p = 2 and 3; σ₁(a+bε) = σ(a), σ(a) − aᵖ = pc | Difference is p(c − aᵖ⁻¹bε), since (a+bε)ᵖ = aᵖ + paᵖ⁻¹bε | Vanishing of σ₁(ε) is compatible with a Frobenius lift, including p = 2 | None |
| 3.4(e), three-term complex | p = 3, σ(t) = t³, δ(t) = t, P = I, G = 0, x = (t,1) | First image ((3t−t³,0),(3t,0)); second gives (3t−3t³,0) − (3t,0) + (3t³,0) = 0 | Tests δσ = 3σδ and the signs in the complex | None |
| 3.4(f), package extension | Rank zero, good T and non-good T = k | Good: all groups and laws 0 = 0. Non-good assignment Q = Z/2 is permitted; its cardinality 2 differs from the zero group's 1 | Laws do not characterise data off their domains | R02 |
| 3.4(g), crystal-theory class | Rank-zero models, identity and composition | Unique 0×0 matrix is I₀ = 0; C(id) = I₀ and C(gf) = 0 = 0·0 | Empty rank is consistent; the class retains package data, not merely a proposition | None |
| 3.4(h), construction | Rank-zero trivial model, weak universality supplied | Q on good rings = 0; comparison and tangent matrices are the empty matrix; C(Verschiebung) = 0 = PE | Constructed family satisfies all four comparison laws in the boundary case | None |
| 3.6, Frobenius transport | p = 3, U = (1+3t)I, σ(U) = (1+3t³)I; specialise t = 2 | Correct V′Φ′ = 3I; reversed Φ gives 3(7/25)²I = (147/625)I ≠ 3I | Frobenius twists occur on the correct sides | None |
| 3.6, connection and lattice transport | Same U, Euler δ; σ(U)⁻¹ = I + 3N | G′ = G − 3t/(1+3t)I; wrong sign leaves 2δ(U) = 6tI, value 12I at t = 2. D(I+END) = D+3ND = (I+3N)D | Sign and integral formula for W both pass | None |
| 3.7, filtration and display morphisms | p = 3, C = [[1,3],[2,4]]; separately C = 3I, P = I, σ = id | D⁻¹CD = [[1,1],[6,4]], and D times this is CD = [[3,3],[6,4]]. For C = 3I, ΦC = diag(9,3), CV = diag(3,9), CP = 3I on both sides | Integrality requires the upper-right entry divisible by p; entry 1 would give 1/3 | None |
| Planned acceptance test | Z₃, P = I₂, Φ = D, V = E | ΦP = D and ΦV = VΦ = 3I₂, with no initial shell in the data | Algebraic laws do not test the geometric headline | R03 |

Zero rings give the unique maps and empty/zero equalities throughout; nonzero characteristic-p fields are test rings but are not good test rings. Rings such as Z/p², where p is a nonzero zero divisor, are excluded from the test-ring alternative. Nonabelian groups such as S₃ do not satisfy the specified commutative-group hypothesis. No denominator p is used integrally without regularity and a divisibility statement; D⁻¹ expressions mean the stated integral conjugates, not an assertion that p is a unit.

### Source checks

The seven seeded targets are all seven numbered sections of this design. Read the named OAI26lib source files at commit 25d68c071b4859f800ddbe07a3d51f37830104d2, as text, and checked the binders and defining fields, not just declaration names. The following records the coverage and the distinction between source results and new deductions.

| Target | Source locations opened | Outcome |
|---|---|---|
| 1.1 | Arrow, ArrowJet, LinearBasics, Shell, Response, Tangent, MatrixLift, Q: the declarations named in the README locators | Base factorisation, test-ring quantifiers, reduction, responses and Q agree. MatrixLift's fixed-idempotent argument supports the general Jacobson-radical formulation via the cited matrix lemmas. R01 is in the plan, not the source. |
| 1.5 | Response: ext, id, comp, naturality and the Initial interface; Tangent: reduction of the linear action | New deduction: composing the two identity responses gives the identity by uniqueness; reduction gives U ≡ I. It asserts natural isomorphism on tests, not uniqueness of arbitrary data off tests. |
| 2.2 | LiftQuot: Lifting, quotient and logarithm relation; LiftShell; LiftProblem; LiftSolution; LiftLinear; LiftArc; LiftInitial | Universality at every map into a test ring remains an explicit hypothesis. The quotient sign, projected extension and linearity/first-order argument agree with the cited development. |
| 2.3 | Summand, SummandPoints, SummandShell, SummandInitial; Model and ModelInitial; WeakCompletion/WeakUniversality | Retract uses a chosen lifted splitting. ModelInitial has a WeakUniversality instance argument; the README retains it and also records the closed instance at assembly. Off-test fixed-point behaviour explains R02. |
| 3.4 | FAction; Theta; Display; Point; Package; Theory; TheoryProof; Assembly/BirchSwinnertonDyer | Checked comparisons, F/V directions, θ, P, all package-law domains, and the two fields of Theory. TheoryProof constructs the class conditional on WeakUniversality; the assembly's chosen instance has the claimed closed provenance. This is textual verification, not a build of that repository. |
| 3.6 | Response uniqueness and naturality, FAction, Theta, Display, together with the derivation written in 3.6 | New deduction; cancellation uses regularity and injectivity. Verified the σ(U) placements, negative derivative term and integral W formula in the table above. |
| 3.7 | FAction comparison/base-change laws; Display ΦP = D and injectivity; Lau14 §2.1 and Lemma 2.3; the named strict frame map at the pin | New deduction; C preserves DM because its upper-right block vanishes mod p. Cancellation of Φ gives compatibility with F₁, and base change is along the strict frame map. |

Lau14 was read in the recorded arXiv version: §2.1, printed pp. 11–12, and Lemma 2.3 on printed p. 12 (extraction lines 508–572). Its finite-projective normal decomposition and σ-semilinear F/F₁ support the display assertion; the README uses the opposite order of the two summands and explicitly gives that order. The source's V♯ is the linearised operator represented here by Φ, not the matrix called V. The journal version is Algebra & Number Theory 8(9), 2014, 2201–2262, verified on the [publisher's article](https://msp.org/ant/2014/8-9/ant-v8-n9-p04-p.pdf). The arXiv and journal section labels are distinguished in the README.

OAI26TCD is a comparison source only. Read §13.3.1, Definition 13.10, printed p. 68, and equations (13.2) and (13.4), printed p. 69 (extraction lines 3399–3445). They concern the rational-curve operators and support the limited comparison; they are not substituted for the integral initial-shell construction. All three works already have manifest keys, which were preserved. No author-flagged unverified locator remained unread; the explicit “nothing was built” qualification concerns execution, not access to the source text.

### Pinned-library and ownership audit

The plan's Mathlib pin is 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti's is f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Opened the declarations, including their hypotheses, at those pins:

| Declaration | File and line at the pin | What it supplies |
|---|---|---|
| RingHom.map_det | Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:320 | Determinants commute with coefficient maps. |
| Ring.mem_jacobson_iff | Mathlib/RingTheory/Jacobson/Ideal.lean:294 | Unit criterion for 1 plus a radical element. |
| Matrix.isUnit_iff_isUnit_det | Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:125 | Square finite matrix invertibility criterion. |
| Matrix.mulVec_surjective_iff_isUnit | Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:347 | Surjectivity criterion used to obtain invertible P. |
| DualNumber | Mathlib/Algebra/DualNumber.lean:46 | TrivSqZeroExt R R; ε² = 0, without imposing a characteristic. |
| Derivation | Mathlib/RingTheory/Derivation/Basic.lean:48 | Linear map with the Leibniz and unit laws, not the extra relation δσ = pσδ. |
| TauCeti.DeltaRing.IsFrobeniusLift | TauCeti/RingTheory/DeltaRing/Basic.lean:148 | Divisibility of σ(a) − aᵖ by p; not invertibility of σ. |
| TauCeti.DisplayFrame.ofFrobeniusLift | TauCeti/RingTheory/DisplayFrame/FrobeniusLift.lean:85 | Frame from regular p in the Jacobson radical and a Frobenius lift. |
| TauCeti.DisplayFrame.isPFrame_ofFrobeniusLift | Same file:132 | Frame constant p, including p = 2. |
| TauCeti.DisplayFrame.Hom.ofFrobeniusLift | Same file:148 | Strict frame map from an intertwining coefficient map. |
| Submodule.NormalDecomposition | TauCeti/RingTheory/DisplayFrame/NormalPair.lean:97 | Complementary submodules and the filtered-submodule equality; finiteness is not silently part of this structure. |
| TauCeti.NormalPair | Same file:420 | Existence of a normal decomposition with finite free summands. |

Searched by objects, including universal vector extensions, initial shells, weak universality, fixed idempotents, frames, normal pairs and displays, in the pinned libraries and through the roadmap search over main and open heads. Mathlib's `CompleteOrthogonalIdempotents.lift_of_isNilpotent_ker` (Mathlib/RingTheory/Idempotents.lean:326) lifts systems through nil kernels; it does not state the prescribed factorisation of an existing idempotent through a general Jacobson kernel. No second owner of that target or of the initial-shell construction was found. The pinned frame and normal-pair structures are imported rather than rebuilt. There is no Suggested.lean here whose fully qualified names duplicate another file.

Read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII on main, §§0.3, 0.6, 0.11 (README lines 87, 148, 253), and AbelianSchemesAndArithmeticModuli on main, §§A4.2, A4.6, A4.7, A4.CR.7.2 (lines 1716, 1951, 1996, 2014). The former owns the general frame/display interfaces; this design owns the display arising from its shell. The latter owns the classical universal-extension and divided-power/crystalline realisations; 3.4(i) keeps them as comparisons and does not claim to identify them with this construction. Read ShimuraVarietiesPartII's scope as a third main-branch comparison. There is no pre-existing main-branch copy of this roadmap to replace, and no dropped-id or conflicting-head overlap was found in the supplied open-head evidence.

For the closest open roadmaps, read the scope and ownership sections of DivisorClassesOnSurfacesOverFiniteFields (pull request 8015), its Part II (8589) and Part III (8864), TwistedBundlesAndHermitianPencilsPartV (8268), and SimultaneousNearMinimizers (9204). Their objects are respectively divisors/Tate and global BSD interfaces, relative Picard/tangent geometry, Shafarevich and fibred-surface finiteness, twisted-line/Frobenius-jet geometry, and minimisation. None states the initial-shell construction. Similar terms such as “response”, “Frobenius” or “tangent” do not identify the same object.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencilsPartV, SimultaneousNearMinimizers, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and ShimuraVarietiesPartII; general frames, normal pairs and displays belong to FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII; global BSD interfaces belong to DivisorClassesOnSurfacesOverFiniteFields; the initial-shell crystal belongs here; no competing ownership found.

### Suppliers and dependency direction

Read every Needs line and each layer's expanded Dependencies. The internal order is 1.1 → 1.5 and 2.2; 1.1, 2.2 → 2.3; 1.1, 2.3 → 3.4; 1.5, 3.4 → 3.6; 3.4 → 3.7. The definitions of packages and theories do not require their existence theorem, so their occurrence inside 3.4 does not create a circular construction. None of Parts V–VII or the leading-term consumers is used as an input.

The available recorded board designs supply these contracts:

| Supplier text read | Sections resolved | Result |
|---|---|---|
| CrystalsAndSyntomicWindows, board pull request 48147, head 11923035d, packages/CrystalsAndSyntomicWindows/design/README.md | 1.1(c), 1.1(l), 1.2(a), 1.2(i), 2.3(a), (b), (d), (e), (g), (h), (i) | Laurent weak completion and Euler derivation, D/E, test dual numbers, lifting of points, tangent maps, F/V, universal lifts, coordinates, pc and ṽ are present. The formulas used here have the same column/block convention. |
| AbelianDualityAndLiftingPartII, board pull request 48143, head 048052596, packages/AbelianDualityAndLiftingPartII/design/README.md | 1.1(a), (b), (c), 1.2(b), (c), 3.5(e) | Weak completeness, reductions, fibre homomorphisms, extensions/universality and the retract model are present. The model includes regular p, dagger finiteness and a PID residue ring. |
| CrystalsAndSyntomicWindowsPartII, filed/triaged specification | Filed §1(c)–(e), §2 dual-number paragraph, mapped here to 1.1(c)–(e), 1.2 | Required edge/fixed-point/logarithmic-derivative and dual-reduction subjects are present; final design ids not certified. |
| CrystalsAndSyntomicWindowsPartIII, filed/triaged specification | Filed §1; §2(b),(c),(f); §3(c); §4(a),(c)–(g), mapped here to 1.1, 1.2, 1.3, 2.4 | Required weak-universality, near-zero, coordinates, logarithm and arc subjects are present; final design ids not certified. |

The source development independently confirms the uses of these subjects, but a source citation does not establish the final roadmap interfaces. The distinction is retained under Not verifiable.

The prescribed dependency gate returned:

```text
candidate: CrystalsAndSyntomicWindowsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1021 edges, 0 problem(s)
```

The prescribed section gate returned:

```text
sections: 0 finding(s) against 5e277df9442f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither output has an UPWARD or CYCLE report. These outputs certify what those checks resolved; they do not replace the missing final family-interface verification.

### Headlines, acceptance test and downstream use

The summary names four headlines: the initial shell of a lifting; the initial shell of a model given weak universality; its Frobenius/Verschiebung, connection and display; and the construction of a crystal theory. No Suggested.lean is part of this design review. Elaboration: not available (this lane does not elaborate; say so in the report). There are zero sorried Lean declarations here to probe and no elaborated types to inspect. Reading the pins supports the stated absence of the initial-shell, point-functor UVE and weak-universality carriers; frame and normal-pair carriers alone do not remedy it. The matrix factorisation in 1.1(f) is statable on native carriers. R03 concerns the explicit plan to insert an algebraic replacement for the display headline, rather than a fabricated failure of an absent Lean file.

Downstream use: initial shell of a model (summary and 2.3(c)), 6 clauses: prime/good/dagger-finite/PID/retract model → AbelianDualityAndLiftingPartII 3.5(e); coordinates → CrystalsAndSyntomicWindowsPartIII 1.3(c); universality of the lifting → PartIII 1.1 and 2.2(a); quotient shell → 2.2(b); initial response → 2.2(c),(d); retract and chosen matrices → 2.3(a),(b). The final PartIII interface remains unverified as stated above.

Downstream use: crystal theory with (C1)–(C4), consumed by Part V and the leading-term roadmaps, 5 clauses: simultaneous packages on models → 3.4(f),(h); additive comparison on each reduction → 3.4(a),(g); identity and composition → 1.1(e), 3.4(a); tangent reduction → 1.1(e), 3.4(a); comparison sends Verschiebung to package V → 3.4(b)(v), 3.4(d)(iii). The construction uses the same conditional weak-universality input as filed, with the closed external instance recorded separately.

Downstream use: package and its three-term complex, consumed by Parts VI–VII, 6 clauses: Q/ins and reduction exactness → 1.1(g), 3.4(e),(f); σ-semilinear display and integral P → 3.4(d); θ and ∇ → 3.4(c); d and laws L4/L6/L7 → 3.4(d),(e); map from A(r) to middle cohomology → 3.4(e), D3/D4; first-order tangent law → 3.4(d)(xii), 3.4(e)(N). These clauses all specify good test rings where required; R02 concerns examples that forgot this restriction.

### Filed text

Compared each clause, quantifier, status and citation in the four numbered sections of board issue 45404. The table uses that issue's section numbers; the design's added minor ids do not replace them.

| Filed section | Design location | Result |
|---|---|---|
| §1(a)–(g) | README 1.1(a)–(g), plan 1.1a–g | Reworded; arbitrary natural p, shell laws, response initiality, both matrix results and Q are carried. Plan 1.1c strengthens S5: R01. |
| §2(a)–(d) | README 2.2(a)–(d), plan 2.2a–d | Reworded; prime p, universality hypothesis, quotient relation, lifting problem, linearity and initiality are carried with the filed T1/T2 distinctions. |
| §3(a)–(c) | README 2.3(a)–(c), plan 2.3a–c | Reworded; chosen splitting, retract construction, model hypotheses and conditional weak universality are carried. |
| §4(a)–(i) | README 3.4(a)–(i), plan 3.4a–h and comparison prose | Reworded; all operator, connection, package, comparison and theory clauses remain. The closed formal instance and the limited classical comparisons retain their filed status. |

The end goal in the opening is the filed BSD/finiteness goal through the crystal and syntomic-window family, not merely the next consumer. Family citations follow the stated mapping from filed sections to the supplying designs' layers; where only specifications were available, this was checked as a mapping of content rather than certified as a final interface. The model construction has not been made newly conditional: the filed theorem already assumes the class of weak universality, while recording its closed external instance.

Filed text: 4 sections compared; departures: R01.

### Beyond the filed text

Added targets are uniqueness of initial shells (1.5), transport (3.6), and display functoriality (3.7); added material includes computed Checks, explicit universe-general targets beside the universe-zero source cases, the Lau frame/display comparison and p = 2 witness, and the acceptance-test plan. Their mathematical derivations are checked above; R02 and R03 concern additions, not demands to change a filed theorem.

Source independence: 30 passages compared with 3 sources (25 locator-bearing passages and five accompanying Checks/routes); no copied prose or reused table/figure found. Largest share: OAI26lib, 22 of 25 explicit source-locator groups. Its module organisation/imports and Lau14's contents were compared with the three layers: independent dependency-driven organisation, not a chapter-by-chapter survey.

In particular, the build goes from the shell interface through construction to its operators because 2.2 requires 1.1, 2.3 requires 2.2 and 3.4(h) requires 2.3. It groups many source modules into three mathematical tasks, adds uniqueness and transport, and does not adopt Lau's sequence of Zink rings, displays, p-divisible groups, equivalence, Breuil–Kisin theory and rigidity. Standard formulas and defining hypotheses were not counted as copied literary expression.

Research link: The README and OAI26lib's BirchSwinnertonDyer assembly place the crystal in the positive-characteristic step of the function-field BSD programme (OpenAI, 2026). The frame/display comparison connects it to Lau's Dieudonné display/crystalline comparison (2014); OAI26TCD §13.3.1 supplies only the stated rational-curve comparison.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI mathematics collection carrying the initial-shell and crystal-theory construction. It meets the non-refereed-source/personal-mathematics and fit exceptions. The field is algebraic arithmetic geometry; the assembly supplies the BSD connection. Lau's background comparison is in Algebra & Number Theory 8(9), 2014. Native matrices and frames provide the lowest interfaces.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; say so in the report). No Suggested.lean exists in the reviewed design. No one-tactic or #check run was possible or represented as performed.
- The external OAI development was read, not compiled. Its theorem bodies and the instance application are visible; this review does not certify the entire external proof dependency graph or the source repository's build.
- Final supplier README heads for CrystalsAndSyntomicWindowsPartII and PartIII were not available in the supplied indexes or local package files. Their filed/triaged content was read. The two other family designs were read at the recorded board heads above; this does not establish that all four have already acquired an earlier merge-order position.
- No pull-request-author identity was supplied for a personal-authorship comparison. Scope is assessed under the explicit maintainers' decision covering this formal collection, not an inferred identity.

No automatic check was set aside as a false positive. No legal-source request remains outstanding; all three recorded works were readable. The source collection is organised as modules rather than a conventional book table of contents, and that organisation was available for the arrangement comparison.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "21bdd5e3d421d4b919fe8efe57ac7eb23c8a754e", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartIV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
