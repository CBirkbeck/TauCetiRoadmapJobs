<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42316#issuecomment-7938551164 -->
Review (codex) of f0e50d0

Verdict: needs_changes

**Source independence:** 25 design passages compared with 2 sources; no copied expression found. Largest share OAI26lib, 44 of 45 target-locator records in plan.json (including records expressly identifying a generalisation or no direct counterpart); OAI26TCD also supplies the thirteen comparison rows. Module organisation and manuscript contents compared: the mathematical dependency order, not a copied chapter sequence, accounts for the design.

**Research link:** The README and OpenAI (2026), OAI26TCD §1.3 and Theorem 3.11, connect twisted-bundle compression to a proposed exclusion proof of the surface Tate statement and function-field BSD. OAI26lib Assembly/TateSurface.lean supplies the named compression input. This reports the documented research programme, not an independent validation of those end theorems.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's cochain, code and compression programme despite its unrefereed status. The subject is algebraic geometry; the classical extensions use the named gerbe and Brauer suppliers. The source and README connect the work to Tate/BSD; pinned sheaves, cohomology and line bundles provide its lower interfaces.

1. **F01** (P1) An isomorphism on pullback stalks does not give bijective corner maps.

   The base-change assertion in 4.2(iii), `packages/TwistedBundlesAndHermitianPencilsPartIV/design/README.md`, lines 762–764, can change the dimension of a corner. Take X = Spec k, Y = Spec k[ε]/(ε²), f the structure map, M = O_X and M′ = O_Y. Put every marked point at the sole point of its scheme and put x = t_σ = 0. The map f^*M → M′ is the identity and hence bijective on every stalk on Y. Nevertheless its corner map is k → k[ε]/(ε²), with dimensions 1 and 2 for every B ≥ 1; ε is not in its image.

   Require the original semilinear stalk map M_(f(y)) → M′_y to be bijective, not the map after tensoring with O_(Y,y). This is exactly the hypothesis of OAI26lib, `JetCompression/CornerCodes/Code.lean`, `Node.Change.hom` (lines 101–115), and of the filed text, §4(b)(iii), board issue 40792. The counterexample then fails the hypothesis. The use in 9.3 remains valid: `packages/TwistedBundlesAndHermitianPencilsPartIII/design/README.md`, §24.1, line 1152, requires ν to induce isomorphisms of local rings at the marks; `JetCompression/Project.lean`, `project_code`, uses that stronger property.

2. **F02** (P1) The filed compression headline has been replaced by a statement for smooth panels.

   The conclusions now promised do not cover all the panels quantified over in the filed text, §12(a)–(b), board issue 40792. In the design's 12.1 and 12.2, lines 1552 and 1587, U.X is required to be smooth; the filed statements quantify over every panel with deformation data. The same change occurs in the output theorem 10.4, lines 1495–1497. Its new calmness condition, and the restriction to calm G in 10.3(iii), also replace the filed module-based formulation in §10(c)–(d). Deformation data do not imply U.X smooth: Part III §24.1 only requires smoothness of S and local-ring isomorphisms at the marks of U.

   There is a real interface problem to resolve, not a reason to silently weaken the specification. At pull request 7710, `TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md`, §15.2, lines 1703–1718, hits use finite flat Frobenius on smooth panels and calm bundles; its caution at lines 1735–1740 distinguishes this from the formal source's module-based notion. OAI26lib `JetCompression/Spec.lean`, `Compression` (lines 62–73), has no smoothness binder. Preserve the filed form as a separately identified target with the source's precisely stated notion, together with the smooth geometric form and their comparison. If the intended repair is instead to correct the filed specification to the nonvacuous geometric notion, record that explicitly as `corrected: R02`, with the changed hypotheses and this supplier mismatch; calling it merely a rewording does not resolve the departure. This finding does not request removal of the valid smooth statement.

3. **F03** (P1) The extraction theorem is treated as supplied although its cited sections are unavailable.

   The claim in Conventions (v), lines 127–132, that extraction is a cited theorem rather than a hypothesis cannot currently be used. The design depends on `RankTestsAndBlockApproximationPartII` §§2.1, 3.1–3.5, 4.1–4.4 and 6.4–6.5, notably for the headline in 5.3 and the final step of 12.2. There is no README or Suggested.lean for that supplier on main, at the supplied open heads, or in its board package; `packages/RankTestsAndBlockApproximationPartII/target.md` exists, but supplies no accepted numbered sections. The supplier is also absent from the merge order. This is not a claim that its intended subject has no owner: pull request 7661, `TauCetiRoadmap/RankTestsAndBlockApproximation/README.md`, line 918, explicitly leaves extraction to a planned Part II.

   Make the owned Part II statements available as an earlier supplier and cite their actual section ids before discharging this input. Until then, preserve the filed conditional form of the extraction-dependent statements instead of claiming the theorem has been imported. Do not duplicate extraction in this roadmap. The missing provider affects all the rows marked R03 below, not only the first unresolved citation.

4. **F04** (P2) The five supplier gaps have not been made into schedulable sections.

   An implementer cannot follow the prerequisites of 0.5, 0.6, 1.1, 5.2, 5.3, 7.5 and 8.3 to the promised general results. The design plan still has `gap:gm-banded-twisted-modules`, `gap:common-rank-twisted-sheaves`, `gap:flat-layers-multiple-divisor`, `gap:riemann-roch-along-divisor` and `gap:neutralised-gerbes-relative-class`; the five records begin at `packages/TwistedBundlesAndHermitianPencilsPartIV/design/plan.json`, line 570. The prose contracts at README lines 1847, 1862, 1885, 1911 and 1938 describe additions, but none has a numbered section, an additions record or a unit file. The package has neither `additions.json` nor `additions/`.

   Materialise the five units at the ends of SchemeAndStackFoundations Layers 2 and 3, HeightsRationalPointsAndObstructions Layer 2, PurityForFlatCohomology Layer 7 and EtaleCohomologyFoundations Layer EC.3, with their needs and exact citations; if a supplier's status requires it, use numbered sections here identifying the intended owner instead. Replace the gap prerequisites by those sections. Keep the generality already planned, subject to R09–R10 below. Existing SchemeAndStackFoundations §2.28 in pull request 7685 treats vector bundles, whereas the proposed flat-module result treats quasi-coherent modules satisfying the kernel identities, so citing §2.28 alone would not fill this gap.

5. **F05** (P2) Changing the root datum multiplies the carried class by the inverse unit.

   The Check in 7.4, lines 1096–1098, reverses the coefficient change used by the lattice clause. From 0.1, ζ(c) = g⁻¹. If ζ′ = ζ ∘ u and g is fixed, then ζ′(u⁻¹c) = g⁻¹, so the new class is u⁻¹x. With n = 5, u = 2 and x = 1, the new class is 3, not 2: 2·3 = 1 mod 5, while 2·2 = 4. Part III §24.2, line 1192, already uses the inverse convention for c₁. Replace `u·c_D·α` by `u⁻¹·c_D·α`; this makes both conventions agree on the same order-five example.

6. **F06** (P2) A unit axis gives a zero corner, not an infinite-dimensional one.

   The Check in 4.3, lines 807–808, gives the wrong reason for using the Y-axis at a Y-mark. If the chosen t is a unit, t^B M_p = M_p and M_p/t^B M_p = 0. Thus the quotient is finite-dimensional, of dimension zero. For a free rank-one stalk with m = 2 and B = 3, the correct axis gives the six monomials 1, t, t², x, xt, xt², whereas the unit axis gives none. Replace the last clause by: “the unit axis kills the corner, giving dimension 0 instead of r·m·B.”

7. **F07** (P2) The strict codimension-budget inequality fails at rank zero.

   The last inequality in the Check of 8.2, lines 1186–1187, asserts a strict inequality after multiplication by r. Rank zero is allowed by 1.1 and 8.3; taking M = 0 and r = 0 makes all three terms zero, so its final comparison is 0 < 0. State the final inequality weakly for all r, and strictly only for r > 0. The weak inequality is precisely what the codimension bound in 8.3 uses, and gives 0 ≤ 0 on this instance.

8. **F08** (P2) A channel with zero target can be linear for a nonidentity field automorphism.

   The second Check of 10.1, line 1421, rules out a valid degenerate case. Over k = 𝔽₄, let σ be Frobenius, P = 2, R = k and M = J = 0. The unique read map is surjective, satisfies the kernel and monomial conditions, is σ-semilinear, and is k-linear: both read(ωv) and ω·read(v) equal 0. Replace the sentence by “a channel with J ≠ 0 is not k-linear unless σ = id,” or by “a channel need not be k-linear.” For the first repair, surjectivity supplies v with read(v) ≠ 0; ω²·read(v) ≠ ω·read(v) then gives the intended Check.

9. **F09** (P2) Neutrality of a gerbe does not make every endomorphism algebra globally a matrix algebra.

   The Check in the proposed HeightsRationalPointsAndObstructions addition, README lines 1924–1925, would incorrectly identify split Azumaya algebras with globally trivial ones. On X = ℙ¹, the weight-one bundle associated on B𝔾_m to E = O ⊕ O(2) has End(E) = O² ⊕ O(2) ⊕ O(−2). Its space of global sections has dimension 2 + 3 + 0 = 5, whereas Mat₂(O_X) has dimension 4. Write “End(E), locally a matrix algebra and with trivial Brauer class.” If a globally matrix example is wanted, specify E = O_X^r. SchemeAndStackFoundations §2.22, lines 6232–6235, makes exactly this local distinction.

10. **F10** (P2) Sheaf duals and internal Hom need not remain quasi-coherent in the proposed category.

   The proposed twisted-module addition defines its objects to be all quasi-coherent modules, then promises duals and Hom without a finiteness qualification (README lines 1913–1917). This already fails in weight zero on the neutral gerbe over X = Spec k[t]. Take M = ⊕_{i≥0} O_X and N = O_X. The sheaf Hom(M,N) has sections ∏_{i≥0} k[t] on X and ∏_{i≥0} k[t,t⁻¹] on D(t). The localization map from (∏ k[t])[1/t] is not onto: the tuple (1,t⁻¹,t⁻²,…) has no common denominator. Hence the sheaf Hom, and this sheaf dual, is not quasi-coherent.

   Keep the weight formula for sheaf Hom in the category of all module sheaves, and state its quasi-coherence when the first argument is finitely presented; finite locally free arguments suffice for every bundle use here. Alternatively a quasi-coherent internal Hom would need its own definition and comparison, and must not be identified with this sheaf Hom. With a finite free first argument, both section modules are finite products and the displayed localization map is an isomorphism.

11. **F11** (P2) The sampling definition has acquired a domain restriction absent from the filing.

   The definition in 2.3, line 559, only permits g with g|_D = 1. The filed text, §2(c), board issue 40792, defines sampling for every g; OAI26lib `HermitianEndpoint/Spec.lean`, `Samples`, lines 53–64, likewise has no such binder. The design's explanation that every application is admissible proves that the applications lie in the smaller domain; it does not carry the original definition. In particular, the original predicate can be evaluated for a g of order not dividing n and is then vacuous because there is no compatible g′ with g′^n = 1, whereas the new definition is unavailable whenever g|_D ≠ 1.

   Keep the specified predicate and distinguish its restriction to neutral boundary data, or explicitly correct the filed definition under `corrected: R11`, explaining the difference between the source's total sheaf construction and V(A), which is only available for neutral A here. Retain the proof that admissible inputs satisfy the restriction; do not restore an undefined V(A) for nonneutral A.

**Summary.** The design needs changes: its base-change theorem is false, its extraction prerequisite is not supplied, and five supplier additions remain gaps. The compression headline and sampling definition also depart from the filed specification; several Checks and the proposed twisted-module API need mathematical corrections. There are eleven blocking findings, two small corrections and no format notes.

## C01 — The locator for code stability should name Synthesis as well as Boundary.

At 9.1, line 1283, `JetCompression/Boundary.lean` supplies the push and iterated-extension ingredients, but the code-level statement is `Stable` and `stable` in OAI26lib `JetCompression/Synthesis.lean`, lines 70–84. Add that file and those names to the locator. The ranks in the statement agree with it.

## C02 — The numerical example needs to specify c = 0.

The Layer 4 example at line 1618 gives b = 729 from d = 2, (h,l,N) = (1,14,1) and p = 3 without giving c. It is the c = 0 example of 11.1: target = 522 and b = 729. For c = 1 the target is 1044 and b = 2187. Add “c = 0” to identify the example already computed in 11.1.

## Verified sound

This was a first review, with no earlier findings or maintainer notes to certify. I read the 45 numbered targets, their Checks and routes, the five proposed supplier contracts, the plan and the thirteen numbered sections of the filing. The following are verified components and explicit tests, not a claim that the unresolved suppliers or the entire formal development have been proved.

The design develops mathematical statements rather than executable extraction algorithms. It imports the cochain model and abstract tuple calculus instead of rebuilding them. The broad common-rank statement is kept alongside the specified noetherian finite-dimensional form. The three endpoint assertions retain their status as named inputs with proofs assigned to the planned continuation. No design Suggested.lean exists: its proposed acceptance-test policy is discussed below, rather than treating an absent package-stage file as a build failure.

The seeded locator sample was checked in OAI26lib at commit 25d68c0, using the author's repository through the sources service. Formal files have no printed theorem or page numbers; the locators below are file/declaration locators, with extraction line numbers supplied only as review evidence. No locator was explicitly marked unverified by the design. “No formal counterpart” at 0.5 is correctly distinguished from an unread source; 0.7 is expressly derived from the more general supplier theorem.

| statement | source read and hypotheses checked | instances tried; computed values on both sides | result and change |
|---|---|---|---|
| 0.1–0.3 carried classes (headline) | Gerbes/AbsClass.lean, HasClass and its uniqueness, Kummer and pullback laws; Gerbes/Carries.lean, lines 28–105 | On ℙ¹, the root of O(1) carries +1 mod 3 while its gerbe class is −1 = 2; ζ(c) = g would instead give 2. For Z = X, the relative complex is 0, H² = 0 and its readout is g = 1; for Z = ∅ it is the absolute complex. | The sign used in 0.1 and the boundary readout agree with the source. R05 concerns a later inconsistent Check. |
| 0.5 Gm-gerbe | Gerbes/Gerb.lean, curvature and local existence, lines 55–77 and 132–145; SheafUnit.lean, lines 57–81; Line.lean, tl, curv_tl, tl_iso_iff; Cover.lean, glue; Neutral.lean, local_frame | At an automorphism ζ₃, s ↦ ζ₃s gives weight 1, while inverse transport gives ζ₃²s and weight 2. Over Spec k ⊔ Spec k, ranks (1,2) cannot equal one constant #I. For g = 1, the neutral object is T = 1. | The proposed equivalence has the correct direction, weight and constant-rank restriction. This is a derived target, not a theorem found verbatim in the source; its module supplier is R04/R10. |
| 0.7 generic lines | Gerbes/GenericClass.lean, br_zero_generic, lines 20–31, proves the smooth finite-type algebraically closed case; TwistedBundlesAndHermitianPencils §3.1 supplies injectivity for noetherian regular integral X | For Spec ℝ and the quaternion class, the generic restriction is the identity and sends the nonzero class to itself; hence no generic line. For n = 1, x = 0 and exp(x) = 0. | The extension to regular schemes uses the cited general injectivity theorem, not an overreading of br_zero_generic. |
| 1.1 flat, fit, good | Good.lean, lines 29–31; SurfaceFlags/Fit.lean, lines 32–38; PowFlat.lean, lines 26–33; Bound.lean, lines 26–30 | For k[x]/x², ker(x) = (x) = xM. For M = k with x = 0, ker(x) = k but xM = 0. At m = 0 the identity kernel is 0 and x⁰M = M, forcing M = 0. On ℙ¹ with H of degree 4, χ(O) = 1 ≤ 4 for c = 1, but 1 > 0 for c = 0. | Correct flatness and allowance tests. The layers need the actual supplier unit R04. |
| 2.2 admissibility | HermitianEndpoint/Spec.lean, Admissible, lines 41–47: all r coprime to n, bounded digits, strict g|D = 1 | n = 1 forces g = 1 and every digit = 0; T = 1 has curv(T) = 1 and T¹ = 1. At n = 2, r = 0 has gcd(0,2) = 2 and is excluded, whereas gcd(0,1) = 1. | Quantifiers and degenerate order agree. |
| 2.3 sampling | HermitianEndpoint/Spec.lean, Samples, lines 53–64 | p = 2, n = 3: 2² mod 3 = 1, 2¹ mod 3 = 2. If ord(g) does not divide n, a compatible g′ would give gⁿ = 1, contradiction, so the source's inner implication is true over the empty set. | Multiplicity and threshold placement agree; the definition's domain changed, R11. |
| 3.1 push laws | PushSpec.lean, PushLaws and PushGood, lines 39–58; PushProof.lean, instance, lines 56–57 | For r = 1, p = 2, q = 1, the surface rank is 1·2² = 4. A jet j = 3 has j·2 = 6 layers, total rank 6·4 = 24 = j·r·2³. At q = 0 these are r and j copies. | All four clauses and the threshold before “every m, M” agree. The statement remains an input here. |
| 3.2 dilation laws | DilateSpec.lean, DilateLaws and DilateVanish, lines 43–74; DilateProof.lean, instance, lines 184–185 | With Δ = O on a constant family over ℙ¹, the corner O_C twisted by O(−1) has h⁰ = 0; replacing −1 by 0 gives h⁰ = 1 and fails the strict negative-degree hypothesis. Numerically m = 2, deg Δ = 1 requires deg A < −2, so −3 is admitted and −2 is not. | The negative bound has the correct strict sign, and the positive clause has 0 < m < s and deg A > 0. |
| 4.2 exactness, iterations, change and sums | CornerCodes/Exact.lean, lines 54–60; Iter.lean, lines 41–98; Code.lean, Change.hom, lines 101–115; Pi.lean, lines 26–62 | Over k[t], reduce 0 → k[t] → k[t]² → k[t] → 0 modulo t²: dimensions 2 → 4 → 2, image dimension = kernel dimension = 2. Two copies have corner dimension 4 = 2+2. The pullback counterexample has 1 → 2, not a bijection. | Exactness needs the stated regularity and acyclicity; R01 repairs change of scheme. |
| 4.3 panel node | Nodes.lean, panel/path nodes, lines 49–111 | At k[x,t]/(x²,t³), dimension = 6. Replacing t by 1 gives quotient 0, dimension = 0, also finite. | Axis construction is correct; R06 repairs the Check. |
| 5.3 goodness (headline) | Panel stalk and layer route; WeightedBlowUps §6.2, monomial regular-sequence filtration; Mathlib regular-quotient exactness and Nakayama | For rank r = 2, m = 2 and B = 3, the corner has dimension 2·2·3 = 12 and quotient by (x,t) has dimension 2. For x = 0 on k but m = 2, x-flatness fails as in 1.1, excluding a spurious six-dimensional corner. | Geometric dimension calculation is correct; concluding abstract goodness still requires R03 and R04. |
| 6.3 repertoire | EndpointCode.lean, catalog and its bound/approximation, lines 64–93 | In the numerical bound with λ = 2, j = 3, P = 4, two maximal model dimensions are each 3·2·4² = 96, sum 192 = λ(jλP²). Five successive error units at N = 10 give 5/10 = 1/2. | Both the size accounting and five-step loss agree with the source; abstract extractor remains R03. These small numbers test the arithmetic formula, not a fabricated setup. |
| 7.1 calm pushes | Boundary.lean, pushed_good, lines 72–79, and sliceEquiv, lines 105–119 | For a neutral rank-two bundle on a smooth surface over a perfect field, p = 3, e = 1 gives rank 2·3² = 18. At e = 0 the push is the original module, rank 2. | Calmness provides the neutral restriction; goodness is conditional on the push laws, as stated. |
| 7.2 specified common rank | GabberTheorem/Statement.lean, lines 23–27; TwistedVectorBundles.lean, multiple and Gabber instance, lines 178–200 | Quaternion gerbe over ℝ: ranks are 2,4,6,…; neutral gerbe: 1,2,3,…; common choice 2. For individual possible ranks 2 and 3, taking 3 and 2 copies gives 6 = 6. Empty family: product of ranks = 1. | The specified noetherian finite-dimensional ample form agrees; the general proof is separately stated in 7.5. |
| 7.4 root change | Carries definition and Part III §24.2 coefficient change | n = 5, u = 2, x = 1: inverse gives 3 and 2·3 = 1, whereas claimed value 2 gives 2·2 = 4. | R05. |
| 7.5 general common rank (headline) | PurityForFlatCohomology §7.10; SchemeAndStackFoundations §2.22; pinned LineBundleClass.IsAmple | On two components with degree 2 and degree 3 splitting bundles, choose ranks 6 and 6 using respectively 3 and 2 copies. For zero ring/empty scheme a bundle indexed by Fin 1 still exists and satisfies constant-rank-one vacuously. | Quasi-compactness needed for finitely many degree values is included in the pinned ample predicate, line 142. No additional noetherian hypothesis is needed for this argument. The missing units are R04. |
| 8.2 padding and rank | Explicit formulas in 8.2 and the degree calculation in 8.4 | κ = 0, ε = 1 gives padding = short = 2 and fading degree −2+1 = −1 < 0. Replacing +2 by +1 gives 0 < 0, false. With r = 0 the stated budget ends in 0 < 0, also false. | Padding works; R07 repairs the rank-zero Check. |
| 9.1 stability | Boundary.lean ingredients and Synthesis.lean, Stable/stable, lines 70–84 | r = 2, p = 2, e = 1, j = 3: fibre rank 8; number of layers 6; product 48 = j·r·p^(3e). At e = 0, j·r = 6. | Statement and powers agree. Locator correction C01. |
| 9.3 fibre codes | Project.lean, project_code, lines 78–95; Part III §24.1 | Under ν = id at a marked local ring k[x,t]_(x,t), the quotients by (x²,t³) both have basis of length 6 and corner map = identity. Under the dual-number map of R01 the base-ring dimensions 1 and 2 differ, and the local-ring-isomorphism hypothesis fails. | This particular application has the stronger stalk hypothesis that the general 4.2 needs. |
| 9.5 synthesis | Synthesis.lean, ceiling and synthesis, lines 34–40 and 124–142; Euler's theorem at the pin | J = m = A = P = 1 gives a = 2 and ceiling = 2·(1·2·1) = 4. For p = 2,n = 3, every e = 2t has p^e mod n = 1; for n = 1, φ(1) = 1 and every exponent works. Taking max of finitely many thresholds leaves infinitely many such e. | Correct ceiling and simultaneous quantifier order. The numerical example is explicitly outside a setup. |
| 10.1 channel | Channel.lean, lines 25–33 | σ = Frobenius on 𝔽₄ and M = J = 0 gives read(ωv) = 0 = ωread(v), although σ(ω) = ω² ≠ ω. With a nonzero read, the latter two scalar actions differ. | R08. |
| 10.4 output | Output.lean, Panel.output, lines 101–118; source Spec versus supplier §15.2 | With r = 2,p = 2,e = 1,a = 1,P = 2: extracted dimension r·p^(2e)·P² = 2·4·4 = 32 = r·p^(2(e+a)). Coarse t-degree l becomes upstairs B = lP, e.g. l = 3 gives B = 6. | Dimension and Frobenius direction agree. These numbers test the identities; R02 concerns the changed domain of the geometric statement. |
| 11.1 parameters | Proof.lean, Request/setup/polynomial, lines 38–97; Nat.log lemmas at the pin | d=2,c=0,h=1,l=14,N=1: target 522; p=2 gives floor log 9, b=1024; p=3 gives floor log 5, b=729; 512 < 522 < 1024. c=1 instead gives target1044 and b=2187 for p=3. Size16 > 1 absorbs fixed positive constants in a power. | Correct formulas, nonzero logarithm argument and quantifier order ∃E ∀request. C02 fixes the later example. |
| 12.1–12.2 compression (headline) | Spec.lean, Compression, lines 62–73; Proof.lean, compressed and instance, lines 103–133; Assembly/TateSurface.lean, lines 156–163 | Error accounting: at N=2, N′=18, (5+2+1+1)/18 = 9/18 = 1/2 = 1/N. At n=1, coefficient group = 0, g=1 and exactly one charge g⁰=1. A is chosen before n and the request. | Arithmetic and quantifier chain agree, conditional on the three endpoints and extraction. R02 and R03 prevent certification of the present headline. |
| Proposed flat-layer and Riemann–Roch units | README routes; SchemeAndStackFoundations §§2.6, 2.28 and 3.3 | On the double line in ℙ²: layers O and O(−1), χ=1+0=1. On ℙ¹: χ(O(n))=n+1 also for n=−2, giving −1. For two lines and M=O on the first, χ(M(n))=1+n, not 1+2n. | The twist sign, integer n and common-rank hypothesis are necessary and correctly stated. Delivery remains R04. |
| Proposed Gm twisted-module unit | README lines 1913–1925; existing §2.6a and SchemeAndStackFoundations §2.22 | End(O⊕O(2)) has h⁰=5, versus 4 for Mat₂(O). For countably free M, (∏k[t])[1/t] misses (t⁻ⁱ)_i in ∏k[t,t⁻¹]. | R09 and R10. |
| Proposed relative classification unit | README lines 1938–1956; EtaleCohomologyFoundations §§0.7,F.0.4; AlgebraicModuliForArithmeticGeometry §4.20 | Z=∅ gives j_!j*A=A and the absolute H². Z=X gives the zero sheaf, H²=0, and one equivalence class of gerbes with a chosen global object. A square-zero thickening has the same étale site, so restriction has inverse up to isomorphism. | Correct band is i⁻¹A; the text explicitly avoids replacing i⁻¹Gm by Gm of Z. The target still needs delivery as a section, R04. |

Additional adversarial checks on the intervening definitions used the zero module and empty finite product, the identity map, unit and nonunit axes, and the strict degree boundary. Finite sums in 4.2 and products in 8.3 preserve zero objects. The nonempty index in sampling, positive r in 7.2–7.4 and 9.1, positive a,b in templates, positive ε in a travel, and N′=9N>0 exclude the relevant empty-carrier and division-by-zero failures. The morphisms in 8.3 are not falsely asserted to be morphisms of codes: agreement is proved by the common signal. None of these checks substitutes for the missing extraction theorem.

### Pinned-library audit and acceptance-test plan

I opened the following declarations at the plan's pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. These are source readings, not elaboration results.

| declaration | file and line at the pin | relevant condition |
|---|---|---|
| AlgebraicGeometry.Scheme.Modules | Mathlib/AlgebraicGeometry/Modules/Sheaf.lean:38 | Defined as SheafOfModules over the ring sheaf; quasi-coherence is an additional predicate, as the design says. |
| TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology | TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73 | Zariski sheaf cohomology after forgetting the module structure. |
| TauCeti.AlgebraicGeometry.InvertibleSheaf | TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170 | Full subcategory of invertible module sheaves; its objects are quasi-coherent and finitely presented (lines 178–184). |
| TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple | TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140 | Includes CompactSpace X, line 142. This supplies the quasi-compactness used in 7.5. |
| TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth | TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean:63 | Smooth morphism to a locally noetherian base with regular local rings. A field base satisfies these conditions. |
| AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom | TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean:41 | Affine f and quasi-coherent M. Closed immersions in 4.2 satisfy the affine hypothesis. |
| AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom | TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147 | A pullback square and affine f; no flatness of the other base-change morphism is required. |
| AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso | TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187 | The tensor factor downstairs is finite locally free; the H-power used in 10.3 is invertible. |
| QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last | Mathlib/RingTheory/Regular/IsSMulRegular.lean:174 | Exact adjacent maps and regularity on the last module, precisely the reduction step in 4.2. |
| Submodule.le_of_le_smul_of_le_jacobson_bot | Mathlib/RingTheory/Nakayama.lean:162 | Finite generation and an ideal in the Jacobson radical. The alias exists at the pin, though deprecated. |
| Nat.ModEq.pow_totient | Mathlib/FieldTheory/Finite/Basic.lean:532 | Requires coprimality, present in 9.5. |
| iterateFrobeniusEquiv | Mathlib/FieldTheory/Perfect.lean:133 | Perfect coefficients; the algebraically closed fields of 12.2 qualify. |
| Nat.log; Nat.pow_log_le_self; Nat.lt_pow_succ_log_self | Mathlib/Data/Nat/Log.lean:61,170,195 | The lower logarithm bound requires target ≠ 0; the upper bound requires p > 1. Request positivity and primality supply both. |

Object searches in the pinned libraries and roadmaps were for cochain gerbes, twisted modules, marked thick curves, flat layers, jet codes, common rank, interpolation and compression, not only for the proposed Lean names. Native module sheaves, invertible sheaves, cohomology, the projection formula, affine base change and Nakayama are correctly cited. No pinned declaration for the whole panel/Gerb/jet-code/compression carriers was found. The generic geometric construction from those carriers is consequently new work here; its underlying gerbes and Azumaya theory remain at their named owners.

The README's four headline groups are carried classes (0.1–0.3), goodness of geometric codes (5.3), common rank (7.2 and 7.5), and compression (12.1–12.2). Their missing cochain and code carriers are accurately identified in Conventions (ix). The additionally proposed arithmetic acceptance target is 11.1, including the uniform polynomial bound, not just the two small numerical examples. There is no Suggested.lean to probe in this design; no sorried theorem, sorry'd data, import or set_option is present to judge. Reading the planned signatures does not turn the uniform polynomial bound into a one-tactic consequence. Actual one-tactic probes and `#check @name` tests must be made against the package file when it exists.

Elaboration: **not available (this lane does not elaborate; say so in the report)**. No Lean command was run, and no “sorry-only warnings” or passing build is claimed.

### Ownership and resolved supplier citations

The closest-roadmap scopes read were RankGapsOnThickCrosses (pull request 7685, head 2ce376f), RankGapsOnThickCrossesPartII (7710, d83d5bb), TwistedBundlesAndHermitianPencils (7673), RankTestsAndBlockApproximation (7661, 1531293), and PressureLawsAndTaggedPackets (7656). The main-tree comparison included SchemeAndStackFoundations, PurityForFlatCohomology, HeightsRationalPointsAndObstructions, AlgebraicModuliForArithmeticGeometry, EtaleCohomologyFoundations and WeightedBlowUps. No second copy of this roadmap exists on main. No conflicting head or dropped supplier id was found in the supplied overlap evidence and the heads read.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, RankTestsAndBlockApproximation, PressureLawsAndTaggedPackets; cochain rings, gerbes, panels and the μ_n bridge belong to RankGapsOnThickCrosses §§1–2; frames/hits/compressed-family definitions to RankGapsOnThickCrossesPartII §15.2; Kummer, relative classes and generic injectivity to TwistedBundlesAndHermitianPencils §§1.1,3.1,4.3–4.4; tuples and approximability to RankTestsAndBlockApproximation §§1.1–1.3; no shared mathematical object with PressureLawsAndTaggedPackets. The base roadmaps explicitly leave cochain class readout and geometric compression to this series. Extraction remains with the intended Part II owner, R03.

In the citation table, “main” means `TauCetiRoadmap/<cited name>/README.md`; a pull-request number means that same repository-relative file at the named head. “board” means `packages/<cited name>/design/README.md`. Line numbers in the found column refer to those files. The table expands the plan's individual prerequisites; it also records the prose supplier uses and the unresolved additions. The existing Frobenius and Godement additions are §0.34 and §2.27 in SchemeAndStackFoundations as added by pull request 7685, which the README explicitly names through its RankGapsOnThickCrosses supplier. They are not the five new units of R04.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §2.1 | PR7685:442 | yes | cochain rings |
| 0.1 | RankGapsOnThickCrosses §2.2 | PR7685:478 | yes | curvature and gerbes |
| 0.1 | SchemeAndStackFoundations §2.27 | PR7685:6894 | yes | étale Godement complex |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | PR7673:75 | yes | root data |
| 0.2 | RankGapsOnThickCrosses §2.1 | PR7685:442 | yes | cochain rings |
| 0.2 | RankGapsOnThickCrosses §2.2 | PR7685:478 | yes | curvature and gerbes |
| 0.2 | RankGapsOnThickCrosses §2.7 | PR7685:667 | yes | band/sign and equivalence |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | PR7673:230 | yes | Kummer classes |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | PR7673:726 | yes | relative groups |
| 0.3 | EtaleCohomologyFoundations §0.7 | main:724 | yes | open–closed sequence |
| 0.3 | RankGapsOnThickCrosses §2.2 | PR7685:478 | yes | curvature and gerbes |
| 0.5 | RankGapsOnThickCrosses §2.1 | PR7685:442 | yes | cochain rings |
| 0.5 | RankGapsOnThickCrosses §2.2 | PR7685:478 | yes | curvature and gerbes |
| 0.5 | RankGapsOnThickCrosses §2.3 | PR7685:510 | yes | bundles and neutrality |
| 0.5 | RankGapsOnThickCrosses §2.7 | PR7685:667 | yes | band/sign and equivalence |
| 0.5 | AlgebraicModuliForArithmeticGeometry §4.1 | main:1672 | yes | gerbes |
| 0.5 | AlgebraicModuliForArithmeticGeometry §4.2 | main:1746 | yes | bands |
| 0.5 | AlgebraicModuliForArithmeticGeometry §4.3 | main:1873 | yes | classification |
| 0.5 | AlgebraicModuliForArithmeticGeometry §4.20 | main:6952 | yes | derived classification/sign |
| 0.5 | HeightsRationalPointsAndObstructions §2.6a | main:1018 | yes | μ_n modules only; extension R04 |
| 0.5 | SchemeAndStackFoundations §2.11 | main:5389 | yes | Hilbert 90; finite pushforward |
| 0.5 | HeightsRationalPointsAndObstructions: Twisted modules on 𝔾_m-banded gerbes | prose only | no section | R04 |
| 0.6 | RankGapsOnThickCrosses §2.7 | PR7685:667 | yes | band/sign and equivalence |
| 0.6 | RankGapsOnThickCrosses §2.8 | PR7685:774 | yes | root lifting and calmness |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | main:6952 | yes | derived classification/sign |
| 0.6 | EtaleCohomologyFoundations §F.0.4 | main:423 | yes | topological invariance |
| 0.6 | EtaleCohomologyFoundations: Gerbes neutralised along a closed subscheme | prose only | no section | R04 |
| 0.7 | RankGapsOnThickCrosses §2.2 | PR7685:478 | yes | curvature and gerbes |
| 0.7 | RankGapsOnThickCrosses §2.7 | PR7685:667 | yes | band/sign and equivalence |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | PR7673:536 | yes | generic injectivity |
| 1.1 | RankGapsOnThickCrosses §1.1 | PR7685:109 | yes | flags |
| 1.1 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 1.1 | SchemeAndStackFoundations: Layers of modules flat along a multiple divisor | prose only | no section | R04 |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | board:518 | yes | paths/jets |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | board:518 | yes | paths/jets |
| 2.2 | RankGapsOnThickCrosses §1.1 | PR7685:109 | yes | flags |
| 2.2 | RankGapsOnThickCrosses §2.2 | PR7685:478 | yes | curvature and gerbes |
| 2.2 | RankGapsOnThickCrosses §2.3 | PR7685:510 | yes | bundles and neutrality |
| 2.3 | RankGapsOnThickCrosses §2.3 | PR7685:510 | yes | bundles and neutrality |
| 2.3 | RankGapsOnThickCrosses §2.8 | PR7685:774 | yes | root lifting and calmness |
| 2.3 | SchemeAndStackFoundations §0.29 | main:2458 | yes | scheme Frobenius |
| 2.3 | SchemeAndStackFoundations §0.34 | PR7685:2780 | yes | Frobenius on thickenings |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | board:518 | yes | paths/jets |
| 2.4 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | board:518 | yes | paths/jets |
| 3.1 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | board:518 | yes | paths/jets |
| 3.1 | SchemeAndStackFoundations §0.29 | main:2458 | yes | scheme Frobenius |
| 3.1 | SchemeAndStackFoundations §0.34 | PR7685:2780 | yes | Frobenius on thickenings |
| 3.2 | RankGapsOnThickCrosses §1.1 | PR7685:109 | yes | flags |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | board:550 | yes | dilated families |
| 3.2 | SchemeAndStackFoundations §3.3 | main:6861 | yes | degree and RR |
| 3.2 | SchemeAndStackFoundations §0.34 | PR7685:2780 | yes | Frobenius on thickenings |
| 4.1 | RankTestsAndBlockApproximationPartII §3.1 | absent | no | R03 |
| 4.1 | RankTestsAndBlockApproximationPartII §3.2 | absent | no | R03 |
| 4.1 | RankTestsAndBlockApproximationPartII §3.3 | absent | no | R03 |
| 4.2 | RankTestsAndBlockApproximationPartII §2.1 | absent | no | R03 |
| 4.2 | RankTestsAndBlockApproximationPartII §3.2 | absent | no | R03 |
| 4.2 | RankTestsAndBlockApproximationPartII §3.3 | absent | no | R03 |
| 4.2 | SchemeAndStackFoundations §0.4 | main:362 | yes | qc pushforward |
| 4.2 | SchemeAndStackFoundations §2.6 | main:4913 | yes | cohomology/vanishing |
| 4.3 | RankGapsOnThickCrosses §1.1 | PR7685:109 | yes | flags |
| 4.3 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | board:518 | yes | paths/jets |
| 5.1 | RankTestsAndBlockApproximationPartII §3.1 | absent | no | R03 |
| 5.2 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 5.2 | RankTestsAndBlockApproximationPartII §3.1 | absent | no | R03 |
| 5.2 | SchemeAndStackFoundations §2.6 | main:4913 | yes | cohomology/vanishing |
| 5.2 | SchemeAndStackFoundations §3.3 | main:6861 | yes | degree and RR |
| 5.2 | SchemeAndStackFoundations: Riemann–Roch along a divisor and interpolation of germs on curves | prose only | no section | R04 |
| 5.3 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 5.3 | RankTestsAndBlockApproximationPartII §2.1 | absent | no | R03 |
| 5.3 | RankTestsAndBlockApproximationPartII §3.2 | absent | no | R03 |
| 5.3 | RankTestsAndBlockApproximationPartII §4.1 | absent | no | R03 |
| 5.3 | WeightedBlowUps §6.2 | main:1216 | yes | regular monomial filtration |
| 5.3 | SchemeAndStackFoundations §2.6 | main:4913 | yes | cohomology/vanishing |
| 5.3 | SchemeAndStackFoundations: Layers of modules flat along a multiple divisor | prose only | no section | R04 |
| 6.1 | RankTestsAndBlockApproximationPartII §3.2 | absent | no | R03 |
| 6.2 | RankTestsAndBlockApproximationPartII §4.4 | absent | no | R03 |
| 6.3 | RankTestsAndBlockApproximationPartII §3.3 | absent | no | R03 |
| 6.3 | RankTestsAndBlockApproximationPartII §3.5 | absent | no | R03 |
| 6.3 | RankTestsAndBlockApproximationPartII §4.3 | absent | no | R03 |
| 6.3 | RankTestsAndBlockApproximationPartII §4.4 | absent | no | R03 |
| 6.3 | RankTestsAndBlockApproximationPartII §6.5 | absent | no | R03 |
| 6.3 | RankTestsAndBlockApproximation §1.1 | PR7661:36 | yes | tuples/repertoires |
| 6.3 | RankTestsAndBlockApproximation §1.2 | PR7661:56 | yes | nearness |
| 6.3 | RankTestsAndBlockApproximation §1.3 | PR7661:78 | yes | approximability rules |
| 7.1 | RankGapsOnThickCrosses §2.3 | PR7685:510 | yes | bundles and neutrality |
| 7.1 | RankGapsOnThickCrosses §2.8 | PR7685:774 | yes | root lifting and calmness |
| 7.1 | SchemeAndStackFoundations §0.29 | main:2458 | yes | scheme Frobenius |
| 7.1 | SchemeAndStackFoundations §0.34 | PR7685:2780 | yes | Frobenius on thickenings |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | board:550 | yes | dilated families |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | board:602 | yes | travels and degree bound |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | board:1147 | yes | local-ring isomorphisms |
| 7.3 | RankGapsOnThickCrosses §2.3 | PR7685:510 | yes | bundles and neutrality |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | board:550 | yes | dilated families |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | board:602 | yes | travels and degree bound |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | board:1147 | yes | local-ring isomorphisms |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §24.2 | board:1171 | yes | lattice/transport |
| 7.4 | TwistedBundlesAndHermitianPencils §4.3 | PR7673:726 | yes | relative groups |
| 7.4 | TwistedBundlesAndHermitianPencils §4.4 | PR7673:776 | yes | curve-zero classes |
| 7.5 | PurityForFlatCohomology §7.10 | main:2631 | yes | Brauer comparison on ample X |
| 7.5 | PurityForFlatCohomology: Twisted sheaves of a common rank on gerbes with torsion classes | prose only | no section | R04 |
| 7.5 | HeightsRationalPointsAndObstructions: Twisted modules on 𝔾_m-banded gerbes | prose only | no section | R04 |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | main:1873 | yes | classification |
| 7.5 | RankGapsOnThickCrosses §2.3 | PR7685:510 | yes | bundles and neutrality |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | board:518 | yes | paths/jets |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | board:550 | yes | dilated families |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | board:575 | yes | evaluation immersions |
| 8.1 | SchemeAndStackFoundations §0.34 | PR7685:2780 | yes | Frobenius on thickenings |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | board:550 | yes | dilated families |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | board:575 | yes | evaluation immersions |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | board:602 | yes | travels and degree bound |
| 8.2 | RankTestsAndBlockApproximationPartII §3.1 | absent | no | R03 |
| 8.3 | RankTestsAndBlockApproximationPartII §3.4 | absent | no | R03 |
| 8.3 | RankTestsAndBlockApproximationPartII §3.5 | absent | no | R03 |
| 8.3 | RankTestsAndBlockApproximationPartII §4.3 | absent | no | R03 |
| 8.3 | RankTestsAndBlockApproximation §1.2 | PR7661:56 | yes | nearness |
| 8.3 | RankTestsAndBlockApproximation §1.3 | PR7661:78 | yes | approximability rules |
| 8.3 | SchemeAndStackFoundations §2.6 | main:4913 | yes | cohomology/vanishing |
| 8.3 | SchemeAndStackFoundations: Layers of modules flat along a multiple divisor | prose only | no section | R04 |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | board:602 | yes | travels and degree bound |
| 8.4 | SchemeAndStackFoundations §3.3 | main:6861 | yes | degree and RR |
| 9.1 | RankTestsAndBlockApproximationPartII §4.4 | absent | no | R03 |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | board:575 | yes | evaluation immersions |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | board:1147 | yes | local-ring isomorphisms |
| 9.3 | SchemeAndStackFoundations §0.29 | main:2458 | yes | scheme Frobenius |
| 9.3 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 9.4 | RankTestsAndBlockApproximationPartII §3.5 | absent | no | R03 |
| 9.4 | RankTestsAndBlockApproximationPartII §6.5 | absent | no | R03 |
| 10.1 | RankTestsAndBlockApproximationPartII §2.1 | absent | no | R03 |
| 10.1 | RankTestsAndBlockApproximationPartII §3.2 | absent | no | R03 |
| 10.1 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 10.2 | RankGapsOnThickCrosses §1.2 | PR7685:140 | yes | panels and marks |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | PR7710:1689 | yes | frames/hits; domain R02 |
| 10.3 | RankTestsAndBlockApproximationPartII §3.4 | absent | no | R03 |
| 10.3 | RankTestsAndBlockApproximation §1.1 | PR7661:36 | yes | tuples/repertoires |
| 10.3 | RankGapsOnThickCrosses §2.3 | PR7685:510 | yes | bundles and neutrality |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | PR7710:1689 | yes | frames/hits; domain R02 |
| 10.3 | SchemeAndStackFoundations §0.34 | PR7685:2780 | yes | Frobenius on thickenings |
| 10.4 | RankTestsAndBlockApproximationPartII §3.5 | absent | no | R03 |
| 10.4 | RankTestsAndBlockApproximation §1.3 | PR7661:78 | yes | approximability rules |
| 10.4 | RankGapsOnThickCrossesPartII §15.1 | PR7710:1625 | yes | finite flat pushes |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | PR7710:1689 | yes | frames/hits; domain R02 |
| 11.1 | RankTestsAndBlockApproximationPartII §3.1 | absent | no | R03 |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | PR7710:1689 | yes | frames/hits; domain R02 |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | board:1147 | yes | local-ring isomorphisms |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §24.2 | board:1171 | yes | lattice/transport |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | PR7673:776 | yes | curve-zero classes |
| 12.2 | RankTestsAndBlockApproximationPartII §6.4 | absent | no | R03 |
| Conventions (i) | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | board:65 | yes | specified convention |
| Conventions (iii) | SchemeAndStackFoundations §0.34 | PR7685:2780 | yes | Frobenius on thickenings |
| Conventions (iv) | RankGapsOnThickCrosses §2.8 | PR7685:774 | yes | root lifting and calmness |
| contracts: divisor layers | SchemeAndStackFoundations §2.28 | PR7685:6965 | yes | vector-bundle divisor layers |
| contracts: divisor RR | SchemeAndStackFoundations §2.6 | main:4913 | yes | cohomology/vanishing |
| contracts: divisor RR | SchemeAndStackFoundations §3.3 | main:6861 | yes | degree and RR |
| contracts: common rank | PurityForFlatCohomology §7.10 | main:2631 | yes | Brauer comparison on ample X |
| contracts: common rank | AlgebraicModuliForArithmeticGeometry §4.3 | main:1873 | yes | classification |
| contracts: common rank | AlgebraicModuliForArithmeticGeometry §4.20 | main:6952 | yes | derived classification/sign |
| contracts: common rank | SchemeAndStackFoundations §2.22 | main:6227 | yes | Azumaya class map |
| contracts: Gm modules | HeightsRationalPointsAndObstructions §2.6a | main:1018 | yes | μ_n modules only; extension R04 |
| contracts: Gm modules | SchemeAndStackFoundations §2.22 | main:6227 | yes | Azumaya class map |
| contracts: relative gerbes | AlgebraicModuliForArithmeticGeometry §4.20 | main:6952 | yes | derived classification/sign |
| contracts: relative gerbes | EtaleCohomologyFoundations §0.7 | main:724 | yes | open–closed sequence |
| contracts: relative gerbes | EtaleCohomologyFoundations §F.0.4 | main:423 | yes | topological invariance |
| contracts: relative gerbes | SchemeAndStackFoundations §2.11 | main:5389 | yes | Hilbert 90; finite pushforward |
| contracts: common rank | HeightsRationalPointsAndObstructions: Gm twisted modules | prose only | no section | R04, R09, R10 |
| supplier contracts | RankTestsAndBlockApproximationPartII §4.2 | absent | no | R03; only used through iterated extensions |

The dependency command completed with:

```text
candidate: TwistedBundlesAndHermitianPencilsPartIV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 274 edges, 0 problem(s)
```

No UPWARD or CYCLE line was emitted. That does not certify prerequisites the tool could not resolve. Part V is a consumer/proof continuation, not a supplier edge; RankGapsOnThickCrossesPartII owns the definition of a compressed family and can consume its existence later without a reverse prerequisite in that definition.

The section command returned 56 UNRESOLVED messages, with no CYCLE, HELD, NO-NEEDS or UNSECTIONED message. The following lossless grouping records every reported source line and cited id; separate ids in a cell were separate output messages.

In this output table, III denotes TwistedBundlesAndHermitianPencilsPartIII and Extract-II denotes RankTestsAndBlockApproximationPartII.

| README line | unresolved supplier | ids reported |
|---|---|---|
| 516 | III | 20.1 |
| 538 | III | 20.1 |
| 587 | III | 20.1 |
| 620 | III | 20.1 |
| 655 | III | 20.1 |
| 694 | III | 20.2 |
| 750 | Extract-II | 3.1, 3.2, 3.3 |
| 790 | Extract-II | 2.1, 3.2, 3.3 |
| 813 | III | 20.1 |
| 831 | Extract-II | 3.1 |
| 862 | Extract-II | 3.1 |
| 904 | Extract-II | 2.1, 3.2, 4.1 |
| 916 | Extract-II | 3.2 |
| 936 | Extract-II | 4.4 |
| 972 | Extract-II | 3.3, 3.5, 4.3, 4.4, 6.5 |
| 1070 | III | 20.2, 20.4, 24.1 |
| 1104 | III | 20.2, 20.4, 24.1 |
| 1105 | III | 24.2 |
| 1161 | III | 20.1, 20.2, 20.3 |
| 1193 | III | 20.2, 20.3, 20.4 |
| 1194 | Extract-II | 3.1 |
| 1242 | Extract-II | 3.4, 3.5, 4.3 |
| 1266 | III | 20.4 |
| 1286 | Extract-II | 4.4 |
| 1301 | III | 20.3 |
| 1319 | III | 24.1 |
| 1343 | Extract-II | 3.5, 6.5 |
| 1427 | Extract-II | 2.1, 3.2 |
| 1487 | Extract-II | 3.4 |
| 1517 | Extract-II | 3.5 |
| 1546 | Extract-II | 3.1 |
| 1582 | III | 24.1, 24.2 |
| 1613 | Extract-II | 6.4 |

Its closing output was:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at d83d5bb)
sections: 56 finding(s) against 3601b754a0f5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Downstream use

The tested goals are the four headline groups in the Summary, combined into three statements by joining the carried-class and common-rank steps needed to produce packets. The end-goal chain is the one in the filed motivation: Part IV compression and Part III deformation feed the planned Part V exclusion, then the surface Tate statement and the function-field consequences named by DivisorClassesOnSurfacesOverFiniteFields. No claim is made here that the named endpoints have already been implemented at the pins.

Downstream use: production of charged packets, 6 clauses: root datum and pair class → TwistedBundlesAndHermitianPencils Conventions (iii), §4.3; cochain carrying the class → 0.3; positive common rank → 7.5 through PurityForFlatCohomology §7.10 and the R04 additions; travel and lift of α → Part III §24.2; all charges g^i → 7.4; calm restrictions → 0.3 and 7.3. This interface fits apart from the undelivered additions and the incorrect root-change Check R05.

Downstream use: goodness of the geometric code, 5 clauses: panel and marked regular parameters → RankGapsOnThickCrosses §1.2; flat/fit module → 1.1; support and section interpolation → 5.1–5.2 with the two SchemeAndStackFoundations additions, R04; size and layering → 5.3 using WeightedBlowUps §6.2; abstract goodness conclusion → RankTestsAndBlockApproximationPartII §4.1, currently missing, R03. The corner calculation is explicit in the adversarial table.

Downstream use: compression of the family, 9 clauses: U,D → Part III §24.1, with the smoothness departure R02; availability constants independent of n/request → 2.4; packets for all sufficient n and α → 7.4; one common exponent A → 11.1; one repertoire for every i → 9.5; infinitely many exponents with p^e ≡ 1 mod n → 9.5 and Nat.ModEq.pow_totient; extractor → Part II §6.4, missing, R03; frames and hits → 10.3–10.4 and RankGapsOnThickCrossesPartII §15.2; error 1/N → 12.2, 9/(9N) = 1/N. The target is not yet statable on native pinned carriers; no stand-in theorem is recommended.

### Filed specification and source independence

Filed text: 13 sections compared; departures: R01, R02, R11. The unsupported discharge of extraction is additionally R03. The section-by-section comparison is below; the references to the filing are to board issue 40792.

| filed section | design location | comparison |
|---|---|---|
| §1 | 1.1–1.2 | Flat/fit/good conditions, iterated extensions and statuses retained. |
| §2 | 2.1–2.4 | Templates, admissibility and availability retained; sampling domain restricted, R11. Per-field availability is equivalent. |
| §3 | 3.1–3.2 | All push/dilation clauses, threshold order and named-input status retained. |
| §4 | 4.1–4.3 | Nodes, exactness, iterations and sums retained; semilinear stalk bijectivity replaced by pullback-stalk bijectivity, R01. |
| §5 | 5.1–5.3 and supplier contracts | Margin, cost, interpolation and goodness retained; extraction discharge R03; supplier units R04. Divisor citation follows its subject to SchemeAndStackFoundations §2.28, not surface-intersection §5.9. |
| §6 | 6.1–6.3 | Strong modules, iterations, repertoire bounds and five error units retained; extraction discharge R03. |
| §7 | 7.1–7.4, 0.5 and 7.5 | Pointed/calm neutrality agrees; specified rank retained, general rank added; Gm bridge moved to 0.5; packet and charges retained. |
| §8 | 8.1–8.4 | Slices, readiness, signal and bounds retained; trivializations explicit. Added strict Check fails, R07; filed weak bound unchanged. |
| §9 | 9.1–9.5 | Stability, covering, fibre maps, reach, synthesis, ranks and nine-unit loss retained; extraction discharge R03. |
| §10 | 10.1–10.4 | Channels, matrices and coarse read retained; smooth/calm output replaces filed form, R02. |
| §11 | 11.1 | Request, target, logarithmic scale and uniform polynomial bound retained. |
| §12 | 12.1–12.2 | Coefficient, positive common rank, all n and α, and A independent of n retained; added smoothness R02; extraction discharge R03. |
| §13 | Scope and ownership | Comparison moved to a table with printed locators; code/cross distinction and exclusion-to-Tate/BSD chain retained. |

There are no earlier review findings whose correction authorises these departures. The existing design report's statements of doubts do not themselves constitute such an authorisation. Layer 0's readout of the base roadmap's carried classes follows that roadmap's current ownership; it is not a second implementation of its Kummer sequence or pair groups.

For wording I compared the fifteen seeded passages with their source declarations or stated ingredients, and five further passages in 0.1, 0.2, 1.2, 2.1 and 12.2. The mathematical formulas, hypotheses and necessary terminology recur; I found no copied prose passage, copied figure/table, translated passage or copied list of exercises. Five further manuscript comparison passages read were Definitions 3.2–3.3 and 3.5 (printed p.19), Definition 3.6 (pp.19–20), Theorem 3.11 (p.21) and Lemma 12.1 (p.57); their printed locators are accurate. These comparisons do not assert the manuscript's claims as targets of this design.

The formal source is organised in modules, not a book's chapters. Its module dependencies go from CornerCodes through EndpointCode/Boundary to Synthesis and Output/Proof. The design combines these into mathematical layers and adds the general bridges/common-rank route; it does not reproduce a run of manuscript chapters. The required order is visible in 5.3 → 6.2–6.3, 7.1/8.1 → 9.1, 8.3/9.1–9.3 → 9.4, 9.4 → 9.5 and 9.5/10.4/11.1 → 12.2. The manuscript contents, OAI26TCD lines 324–342, instead put rank tests and cross constructions before geometric transport and interpolation. No arrangement finding is warranted merely because the final proof uses the same necessary inputs as its formal source.

Source independence: 25 design passages compared with 2 sources; no copied expression found. Largest share OAI26lib, 44 of 45 target-locator records in plan.json (including records expressly identifying a generalisation or no direct counterpart); OAI26TCD also supplies the thirteen comparison rows. Module organisation and manuscript contents compared: the mathematical dependency order, not a copied chapter sequence, accounts for the design.

Research link: The README and OpenAI (2026), OAI26TCD §1.3 and Theorem 3.11, connect twisted-bundle compression to a proposed exclusion proof of the surface Tate statement and function-field BSD. OAI26lib Assembly/TateSurface.lean supplies the named compression input. This reports the documented research programme, not an independent validation of those end theorems.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's cochain, code and compression programme despite its unrefereed status. The subject is algebraic geometry; the classical extensions use the named gerbe and Brauer suppliers. The source and README connect the work to Tate/BSD; pinned sheaves, cohomology and line bundles provide its lower interfaces.

## Beyond the filed text

The additions are Layer 0's explicit carried-class organisation and relative-gerbe comparison, 0.7 on regular schemes, 7.5 without noetherian or dimension bounds, the class identification in 0.5(i), per-field endpoint notation, the additional API and Checks, and the proposed general supplier units. The bridge in filed §7(b′) itself is moved to 0.5, not newly invented. The polynomial acceptance-test policy adds no replacement theorem for missing geometric carriers. R02 and R11 concern changes to filed statements, not these legitimate added targets.

## Not verifiable

- RankTestsAndBlockApproximationPartII's asserted sections cannot be checked at an authorised head: the supplied contexts have its target text but no supplier README. No inference from its older review reports has been used as a substitute. This is the blocking absence R03, not an assumption of correctness.
- No Lean elaboration or one-tactic experiment was available in this design lane, and no Suggested.lean was supplied. The public formal source was read as text; its transitive imports and closed proof terms were not rebuilt. “Proved in the collection” was checked as the presence of the cited declaration/instance, not as a fresh kernel check.
- The seeded source sample and the extra wording passages were read. This report does not certify every auxiliary formal proof or every nonsampled manuscript comparison locator. No missing legal text remains from the source requests made in this review.
- The brief does not identify the filing operator with a named source author. The sources read identify OpenAI and the repository openai/math; no personal identity inference is made. Their stated unrefereed character is addressed by the explicit scope decision above.

Automatic checks set aside as false positives: every UNRESOLVED message naming TwistedBundlesAndHermitianPencilsPartIII in the grouped output above, because its board design supplies §§20.1–20.4 and 24.1–24.2 with the needed statements, at lines 518, 550, 575, 602, 1147 and 1171, and it is earlier in the merge order. The unresolved library-name lead `SchemeBrauerGroup.toCohomologicalBrauer` is also set aside: README line 1892 explicitly cites SchemeAndStackFoundations §2.22, whose lines 6274–6280 name the proposed map and require quasi-compactness or connectedness. It is not presented there as a pinned Lean declaration. No extraction-supplier failure was set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f0e50d06237558cc55348414334689cc263c7c5b", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
