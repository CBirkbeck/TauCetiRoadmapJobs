<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48284#issuecomment-8142122133 -->
Review (codex) of ec12e3d

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources; no copied distinctive wording found. Largest share OAI26lib, 26 of 28 README inline locator groups, excluding bibliography entries and the two convention mentions naming the source. Its module organization and the manuscript contents were compared: the roadmap's layers are mathematical prerequisites, not a one-to-one run of source chapters.

**Research link:** OpenAI (2026), OAI26lib Assembly/BirchSwinnertonDyer.lean, connects weak universality to `Crystal.Theory.functionBSD` and the syntomic comparison. The README places these in the characteristic-primary step toward BSD over global function fields, through CrystalsAndSyntomicWindowsPartIV and FunctionFieldLeadingTermsPartIV; it preserves the named-input qualification on the final theorem.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection,” covers the non-refereed formal source read here. The subject is arithmetic algebraic geometry; its headlines occur in OAI26lib's formal BSD development. Native schemes, group objects, dual numbers and the pinned cohomology/completion APIs provide the lower rungs. No separate personal mathematical source is introduced.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted: the earlier blocking finding is repaired, and this review found no new blocking finding. The seven sampled sections, the supplier addition, the filed statements and the Lean signatures check out; elaboration succeeds with only the six expected `sorry` warnings. There is one small correction concerning two additions assigned the same supplier section number, and no new format notes.

## C01 — The second addition to merge must change its F1.19 identifier and its citations.

Two distinct additions cannot retain the same identifier in AdicSpacesPartIV. This package's `additions/weakly-complete-cech-comparison.md`, line 1, and `packages/AbelianDualityAndLiftingPartII/additions/addition-5-weak-completeness-relative.md`, line 1, both open with F1.19. I read the latter at board pull request 48255, head `b14b5e8`; it states relative weak completeness and the lifting of freeness, not the projective Čech comparison. Both belong after the existing F1.18 on main. The second to merge renumbers its addition and its citations. Once both units have their final identifiers, replace the descriptive reference to the relative weak-completeness unit in 3.3(c), its Needs and its supplier contract with that unit's identifier. This is the collision anticipated by the previous C02, now verified against both written units; it is not a mathematical gap.

## Verified sound

### Earlier remarks and the repaired passages

| earlier remark | disposition | passage and verification |
| --- | --- | --- |
| F01, missing Jouanolou supplier | repaired | In 1.1(a), README lines 187–190 now say “Jouanolou's device (the section on it that CrystalsAndSyntomicWindows adds at the end of SchemeAndStackFoundations Layer 4 …)”. The supplier contract, lines 990–1000, states the finite affine non-vanishing cover, vector-bundle torsor and lifting property. I opened `packages/CrystalsAndSyntomicWindows/additions/jouanolou-device.md`, §4.26, lines 1–37, at board pull request 48300, head `2056722`: these are its hypotheses and conclusions. For the closed projective embedding used here, the coordinate non-vanishing loci are affine and cover. The affine torsor is therefore available without adding a second copy. |
| C01, signed supplier citations | not repaired; settled as port work | The single references still read, for example, “AbelianDualityAndLifting 1.1” and “CrystalsAndSyntomicWindows 2.3”. The earlier correction expressly placed their mechanical normalization at the port, after the family suppliers and units become visible to the section checker. I resolved their mathematical content individually below. No singular opener is followed by an unsigned list that would silently lose a second supplier edge. |
| C02, the two F1 additions | partly repaired | The relative weak-completeness addition is now a written unit, and its clauses (b), (c) give exactly what 3.3(c) uses. Its identifier collides with this package's identifier. The remaining action is C01 above, not another supplier addition. |
| N01, the apparent missing clause (ii) | repaired | The addition, lines 22–23, now says “Prove the clauses (i) and (iii) below; the companion clause (ii), for all rings, is the library's and is recorded after them.” This accurately distinguishes the new comparison from affine sheaf cohomology already in Tau Ceti. |
| N02, process wording in the status | repaired | The supplier contract, README line 1052, now begins “Status: (i) is stated as the formal library states it”. Its mathematical status has not weakened. |
| N03, the two meanings of test ring | repaired | Suggested.lean lines 170–172 explicitly say “This is not Tau Ceti's `TauCeti.IsTestRing`”, and describe the latter. `TauCeti/RingTheory/TestRing.lean`, line 81, confirms the distinction. The fully qualified names do not collide. |

The repaired probe construction was checked again rather than inherited from the earlier review. Its hypotheses, the supplier contract, all references to Jouanolou's device and the addition's general-ring claims were searched throughout the package. No residual reliance on the unwritten TransferToTheTorus addition remains. The previous question about Noetherianity for non-prime p is resolved: OAI26lib, WeakCompletion/Noetherian.lean, `DaggerRing.noetherian` (extraction lines 154–168), proves it for arbitrary natural p, using the preceding finite-stage flatness argument; `DagFinite.noetherian`, `daggerRing_of_ft` and `flat_unit` then supply the uses here. The proof does not assume primality or assume its own conclusion. The previous suggestion to say “abelian scheme” in 1.1 is optional: the universal-vector-extension hypothesis already includes it.

### Principles, sources and the seeded sample

This is an extension of the family, not a second copy of a roadmap on main. No existing layer is replaced; generic group schemes, vector extensions, weak completions and logarithmic derivatives are imported from their owners. The package retains arbitrary natural p where appropriate, arbitrary base rings in 1.5, the zero ring in 3.6, and p = 2 in weak-logarithm existence. The formal-logarithm comparison alone has its stated odd-prime restriction. There is no computational algorithm, machine path, `set_option`, admitted data definition, conditional supplier gap or change to another roadmap's files. The new Čech unit is in the stipulated supplier layer and uses its next free identifier on main, subject to C01. `metadata.toml` correctly has `core = true`.

All three cited works have manifest entries. I used the cached legal texts and the recorded OAI26lib commit `25d68c071b4859f800ddbe07a3d51f37830104d2`; I did not replace any author-recorded source entry. There are no author-flagged unverified locators left to request. Declaration locators in the formal source are preferable to printed pages, which those source files do not have.

| sampled target | source or derivation read | result of checking hypotheses and locator |
| --- | --- | --- |
| 1.1 Weak universality on test rings | OAI26lib, WeakCompletion/WeakUniversality.lean, `WeakUniversality`; WeakUniversalityProof.lean, `weakUniversality`; Assembly/BirchSwinnertonDyer.lean, `WeakUniversality.functionBSD`; Probe, Relation, H1Descend, Split and Unique | The class has the claimed field for arbitrary natural p and dagger-finite K. The public instance takes no WeakUniversality assumption. The assembly term, extraction lines 369–371, applies that instance. Test-ring restriction, normalized cocycles, affine dependence along the vector kernel, uniqueness and two-point rigidity agree. The probe's Taylor-good property is obtained from its geometry and the zero-section lift, not silently assumed. |
| 1.5 Weak universality over every base ring | README's finite-presentation descent argument; SchemeAndStackFoundations §§0.8–0.9; 1.1 and its suppliers | This is an additional derived theorem, not attributed to an absent source theorem. A, its projective embedding and its group operations descend to a finite-type subring K₀; passing to K₀† and comparing the base-changed probes identifies their transitions over R. The argument keeps U over K and uses its universality there; it does not need to descend its universal property. The open loci used in spreading out have providers. The original dagger-finite statement remains a target in 1.1. |
| 2.2 Gluing of points, and points near zero | OAI26lib, CrystallineCohomology/MilnorPt.lean; Tiny.lean; TinyExact.lean, `exists_tiny`, `tiny_eq_iff`; Faint.lean, First.lean and FirstD.lean | The two-quotient statement requires surjectivity and intersection-zero kernels. Tiny exactness requires a square-zero element and a natural tangent basis; no smoothness or affineness is hidden. Cancellation of first-order parts explicitly requires regularity. The logarithmic derivative has the direction edge minus constant. |
| 3.3 Coordinates | OAI26lib, CrystallineCohomology/CoordMake.lean, `Coord.exists_of_aBasis`; ModelCoord.lean, `Coord.exists_of_ffree`, `ffree`, coordinate instances; TanOver.lean | A basis of the tangent module of A extends by lifting basis vectors through the tangent sequence. The freeness criterion in (b) retains nonzero K; the model in (c) retains prime p, dagger finiteness, p regular and a PID reduction. The two coordinate blocks have the stated order. |
| 3.6 Coordinates exist exactly when the tangent module at the identity is free | 3.3(a), CrystalsAndSyntomicWindows §2.3(f), (g), and the displayed residue-field argument | Both implications hold. Over nonzero K, reduction of a free basis to a residue field identifies its cardinality with n. Over the zero ring the zero family indexed by n is a basis of the zero module. This added equivalence does not replace filed 3.3. |
| 4.4 The weak logarithm | OAI26lib, CrystallineCohomology/HasLog.lean, `HasLog`, existence, uniqueness, addition and map; Moment.lean, Arc.lean, Interpolate.lean, LogJet.lean and LogCoord.lean | Existence has prime p, arc-liftability and a test ring. Uniqueness uses separatedness and p zero or regular, not primality; addition and naturality need neither. The powers p^(m+1) and p^(2m+2), divisibility by p, and signs of the moment identity agree. The source's arc construction uses a good test ring; the proof separately handles p = 0 in R. |
| 4.7 Divisibility and uniqueness under weaker hypotheses | 2.2(e), 4.4 and the explicit regularity/separatedness argument | Divisibility estimates and uniqueness are genuinely separated from existence. Neither p invertible nor weak completeness without the regular-or-zero condition is allowed to manufacture uniqueness. The counterexamples below discriminate these assumptions. |

The supplier addition's stronger statement for arbitrary quasi-coherent F is supported, not inferred merely from the structure-sheaf case: OAI26lib, WeakCompletion/TwistAcyclic.lean, `Enhanced.acyclic` (extraction lines 195–197), quantifies over a quasi-coherent module on the chart system. The pushforward along the closed immersion has exactly that chart system. ChartGAGA.lean supplies the degree-zero/one consequence, and ProjectiveComparison.lean supplies the comparison route. Stacks, Properties of Schemes, Proposition 27.13, Tag 01Q3, condition (5), applies to arbitrary quasi-coherent modules and supplies sums of negative twists; it is not confined to coherent modules. The finite chart set bounds the complex, so the descending acyclicity argument needs no bounded resolution of F. The noetherian and flatness steps for every p were checked as above.

The manuscript reference is only a comparison of subjects: OAI26TCD §13.3.1, Definition 13.10, printed page 68, concerns rational typical curves over a finite field. It is not being cited as a proof of weak-logarithm existence. Its section, definition and page agree with the cached text.

### Computed adversarial checks

These rows cover every sampled section, all headline statements, the changed probe construction and the supplier addition. Within a row the named clauses were checked against the displayed instance; the unaltered auxiliary routes were also read against their hypotheses. “Retain” means no correction is indicated by the computation, not that a finite sample proves the theorem.

| statement | instances tried | values computed on the two sides | result | change |
| --- | --- | --- | --- | --- |
| Weak completeness and test rings | p = 0; p = 1; R = Z/4 at p = 2 | For p = 0, every partial sum from length 1 is x₀ and the ideal intersection is 0. For p = 1, the intersection is R, forcing R = 0. In Z/4, 2² = 0 but 2·2 = 0 with 2 nonzero: weakly complete, not a test ring. | The definitions separate the exceptional cases. | Retain. |
| 1.1(a), repaired affine probe | A = Spec K; an elliptic curve E closed in P²_K | For the one-section cover of Spec K the vector bundle has rank 0 and the torsor is Spec K. For the three-coordinate cover of E the vector bundle has rank 2; the torsor has relative dimension 2 over E, hence dimension 3 over a field. The single Z-chart misses [0:1:0], so it would not be a probe. | The actual finite cover satisfies the supplier's hypotheses; the incomplete cover fails. | Retain repair. |
| 1.1(b), transition and coboundary sign | Scalar b at three matched lifts has values 1, 3, 6 | c(x,y) = 2, c(y,z) = 3, c(x,z) = 5; 2 + 3 = 5. Reversing the chosen coboundary gives −5 instead of 5. Also c(x,x) = 0. | The sign b(y) − b(x) is consistent. | Retain. |
| 1.1(c), chart descent | P¹_R and F = O | Both chart complexes have H⁰ = R and H¹ = 0. With differential g − f, the Laurent term t⁻¹ is d(0,t⁻¹), and t is d(−t,0). | The algebraic cocycle plus weak coboundary has the correct orientation. | Retain. |
| 1.1(d)–(g), splitting, uniqueness and rigidity | Rank-zero abelian scheme; nilpotent p in a test target | For rank zero, the only point is 0, every normalized cocycle and splitting has value 0, and g(x,y) = g(0,0). If p is nilpotent and regular, R = 0; if p = 0, the quotients used for uniqueness already equal R. A function dying modulo every p^m lies in intersection p^mR = 0. | No extra splitting survives the degenerate cases. | Retain. |
| 1.5, descent over general bases | K = F_p(t); K = Q with p invertible | F_p(t) is not finite type over Z and its p-adic dagger ring is itself, so the added theorem has bases beyond the finite-type case. Any map from Q to a p-adically separated test ring forces p a unit, hence intersection p^mR = R = 0. | Generality is real; the invertible-p specialization has only the zero target. | Retain. |
| 2.2(a), two-quotient gluing | R = k[u,v]/(uv), A = k[u], B = k[v], C = k | Kernels (v) and (u) intersect in 0. The pair (2+u,2+v) glues to 2+u+v. Constants 1 and 0 have unequal images in C and do not glue. | Both existence and uniqueness hypotheses do work. | Retain. |
| 2.2(b), jet and evaluation | G_a; a = 2 in Z/4; the same a in Z/8 | Evaluation sends x+yε to x+2y. In Z/4, ev(ε²) = 0 = 2²; in Z/8, 0 differs from 2² = 4, so evaluation is not a ring map. Scaling ε by r changes v to rv. | Square-zero and scalar conventions are necessary. | Retain. |
| 2.2(c), both tiny-point headlines | G_m over Z/4, a = 2 | tiny₂(0) = 1, tiny₂(1) = 3, tiny₂(2) = 1; the congruence subgroup is {1,3}. Equality is exactly 2v = 2w. Multiplication gives 3·3 = 1, matching 2+2 = 0 in 2R. | Image and kernel statements both hold; the zero jet map would miss 3. | Retain. |
| 2.2(c), joint quotient used by the proof | R = Z/4, a = 2 | q(x+yε) = (x,x+2y), ker q = {0,2ε} = Ann(2)ε; q(ε) = (0,2). Its image in (R/Ann(2))[ε] is nonzero. The two kernels used for uniqueness meet in 0. | The quotient does not accidentally erase the tangent direction. | Retain. |
| 2.2(d), successive multiples | G_a over Z₂, x = 2 | x = 2 lies in 2R, 2x = 4 lies in 4R, 4x = 8 lies in 8R. For a = pb, a² = (pa)b. | The exponent increases by one, including m = 0. | Retain. |
| 2.2(e), first-order parts | R = Z[y]/(2y), d = 2; d = 1; d = 0 | At d = 2, 0 and y give the same tiny point since 2y = 0, but y is nonzero modulo 2: cancellation fails without regularity. At d = 1 the quotient by d² is 0, so every vector is a first-order part and divisibility by 1 imposes nothing. At d = 0 only the zero point has one. | The stated regularity boundary is exact. | Retain. |
| 2.2(f), logarithmic derivative | G_m, x = 1+dt, derivation d/dt | cLog(x) = d/(1+dt); subtracting d·δ(t) gives −d²t/(1+dt), divisible by d². The reversed edge convention would give −d/(1+dt), with incorrect first-order sign. | The derivative convention agrees with Part II. | Retain. |
| 3.3(a), coordinate blocks | Rank 1 split tangent sequence; lift t replaced by t+c·i(ε) | A vector is x·t+i(εy); its A-coordinate is x, and i(εy) has coordinates (0,y). The changed lift gives coordinates (x,y−cx), not (x−cy,y). | The construction exists but need not be a canonical choice of coordinates. | Retain. |
| 3.3(b), (c), free tangent modules of models | R = Z_p, k = F_p, relative dimension n; n = 0 | Tan A over k has rank n and Tan E rank 2n; lifting a basis over R gives the same ranks. The kernel K of a lifted basis map satisfies K/pK = 0, hence K = 0 by Nakayama. At n = 0 both modules and both blocks are zero. | The noetherian, local/Jacobson and reduction hypotheses cover the lifting step. | Retain. |
| 3.3(d), maps of extensions | Tangent matrix in blocks [[M,0],[N,L]] | Projection after the map is Mx on both sides; a vector (0,y) maps to (0,Ly). For the identity, M = L = 1 and N = 0. | The zero upper-right block is forced by the quotient diagram. | Retain. |
| 3.6, coordinate iff freeness | A over a field; the zero base ring | Over a field, dimensions are n and 2n, and the free basis gives the two coordinate blocks. Over K = 0, K^n = 0 = Tan A, even for n > 0, so both sides of the iff hold. | Both directions include the zero ring. | Retain. |
| 4.4(a), normalization of weak logarithms | G_m over Z₃, x = 4; m = 1 and 2 | 4^9 = 28 modulo 81 = 1+9·3. At the next level 4^27 = 568 modulo 729 = 1+27·21. A threefold rescaling of the proposed logarithm gives 1 instead of 28 at the first of these levels. | The powers and normalization distinguish a wrong rescaling. | Retain. |
| 4.4(b), divisibility of moments | (p,m) = (2,1), (2,3), (3,2); outside weak completeness R = Z | Respectively 2 divides 2, 4 divides 8, and 3 divides 9. At p = 3, m = 1, 2 divides 3 in Z₃ because 2 is a unit, but not in Z. | The base-ring hypothesis cannot be dropped. | Retain. |
| 4.4(b), moment identity | z = X², p = 2; z constant | L(2X) = 2, so pL(z′) = 4 = z(2)−z(0). For a constant both sides are 0. | The factor p and endpoint order agree. | Retain. |
| 4.4(c), arcs | S = (Z_p[X])†, t = X, δ = d/dX | λ(t) = 0, ρ(t) = p, δ(t) = 1, and L(1) = 1, so pLδ(t) = p = ρ(t)−λ(t). The zero map L would give 0 instead of p. | The arc laws determine the needed endpoint relation. | Retain. |
| 4.4(d), arc-liftability | G_a; μ₂ over Z₂ mapping to Z/8 | G_a lifts each element across every surjection. The μ₂ points of Z₂ are ±1, reducing to 1 and 7; the point 3 of μ₂(Z/8), with 3² = 1, is not in that image. The kernel 8Z₂ lies in 2Z₂. | Arc-liftability is not silently true for every group scheme. | Retain. |
| 4.4(e), interpolation | G_a, x = p, arc parameter X | y = pX has λ(y) = 0 and ρ(y) = p² = p·x; y is divisible by p and by d = pX. | The endpoint is p·x, not x. | Retain. |
| 4.4(f), existence, uniqueness, addition and map | G_a over a test ring, x = pr; characteristic p; zero ring | v = pr gives d·x = d·v modulo d² for every d = p^(m+1). For x+y = p(r+s), v_x+v_y = p(r+s); a ring map sends this to p(φr+φs). In characteristic p, trivial modulo p means x = 0 and p-divisibility means v = 0. The zero ring gives the same singleton. | The four Lean headlines match these values and hypotheses. | Retain. |
| 4.4(g), tiny, jet and vector values | a² = 0 and p divides av; vector point with v = p | The logarithm of tiny_a(v) is av; over dual numbers it is εv. In the extension's coordinates the vector point has logarithm (0,p), not (p,0). | Consistent with 2.2 and 3.3. | Retain. |
| 4.4, formal-log comparison and torsion | G_m over Z₃ at x = 4; G_m over Z₂ at x = −1; ramification e | log(4) is 3−9/2+9 = 21 modulo 27, agreeing with the congruence above. For −1 every 2^(m+1)-st power is 1, so its weak logarithm is 0. For n = 2,m = 0 the degree estimate gives 4e ≥ 2e. At p = 2 the asserted formal-log radius inequality e > e/(p−1) would be false (e > e), and that comparison excludes it. | No injectivity or unwarranted ramification restriction is asserted for weak logarithms. | Retain. |
| 4.7, weaker-hypothesis boundaries | R = Q, p prime; R = Z/4, p = 2; p = 0 | Over Q, d² = 0 in a target forces the zero ring, and p divides every vector: all vectors satisfy the weak-log congruences. In Z/4 the identity has weak logarithms 0 and 2, since 2^(m+1)·2 = 0 for all m. At p = 0 divisibility itself forces v = 0. | Separatedness and the regular-or-zero alternative exclude the two false uniqueness extensions. | Retain. |
| F1.19, arbitrary F and negative twists | One chart; P¹_R with O and O(−2); empty coordinate set | On one chart R′ is weakly complete, so R′† tensor M = M in degree 0 for every module M. On P¹ both complexes give H⁰(O) = R, H¹(O) = 0 and H¹(O(−2)) = R, represented by the single all-negative monomial. An empty coordinate set forces X empty and both complexes zero. | The comparison is not an assertion that all higher cohomology vanishes. | Retain. |
| F1.19, parameter extremes | p = 0; p = 1 | At p = 0, A† = A, so every comparison map is the identity. At p = 1 every dagger-finite base is 0, X is empty and both cohomologies are 0. | Both degenerate parameters are explicitly handled. | Retain. |
| Repaired test-ring documentation | Z_p and an algebraically closed characteristic-zero field with p invertible | Z_p has intersection p^mZ_p = 0 and regular p, but X²−p has no root in Z_p. In the field, p is a unit, so intersection p^mR = R, not 0. | The two “test ring” predicates are not interchangeable. | Retain clarification. |

### Supplier resolution and order

I read the source paragraphs of each supplier, not just its heading. Main-roadmap locators refer to `TauCetiRoadmap/<name>/README.md`. The two available family package heads used here are CrystalsAndSyntomicWindows at `2056722` and AbelianDualityAndLiftingPartII at `b14b5e8`; AbelianDualityAndLifting and CrystalsAndSyntomicWindowsPartII were read in their board designs. The index of available board packages was consulted before treating any supplier as absent. The following table includes the changed section and all other section-level cross-roadmap inputs, including comparisons and Checks.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AbelianDualityAndLifting 1.1 | yes, (a), (g) | yes | Board design lines 130–150, 214–231: groups over a base, projective abelian schemes, tangent modules. |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | yes, (a) | yes | Package lines 116–155: weak completeness, dagger-finite rings, all-natural-p noetherian and finite-type closure statements. |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | yes, (b), (c) | yes | Lines 229–250: vector extensions and the cocycle definition of universality. |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | yes, (d), (h), (i) | yes | Lines 515–526, 592–627: testers, injective descent and lifting of points. |
| 1.1 | SchemeAndStackFoundations §0.8 | yes | yes | Lines 720–742: open geometric-integrality locus and rational-point component argument. |
| 1.1 | SchemeAndStackFoundations Layer 4, Jouanolou's device | written addition §4.26 | yes | CrystalsAndSyntomicWindows unit at board pull request 48300; finite affine non-vanishing cover, affine vector torsor and all affine-source lifts. |
| 1.1 | AdicSpacesPartIV Layer F1, projective Čech comparison | this package's F1.19 | yes | Clauses (i), (iii); clause (ii) is supplied by the pinned cohomology declarations. |
| 1.5 | AbelianDualityAndLifting 1.1 | yes | yes | Same group and abelian-scheme conventions. |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | Dagger completion and dagger-finite test stages. |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | yes, (d) | yes | Testers for the final splitting and rigidity argument, with the original base K. |
| 1.5 | SchemeAndStackFoundations §0.8 | yes | yes | Proper flat finite-presentation geometric-fibre locus. |
| 1.5 | SchemeAndStackFoundations §0.9 | yes | yes | `finite_presentation_limits`, lines 778–785: descent of schemes, morphisms and the listed properties. |
| 2.2 | AbelianDualityAndLifting 1.1 | yes | yes | Tangent modules are kernels on dual-number points with the specified scalar action. |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | yes, (a), (g) | yes | Tangent maps and natural bases, lines 769–774, 872–892. |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | yes, (c)–(e) | yes | Board design lines 146–180: edges, fixed base and edge-minus-constant logarithmic derivative over arbitrary rings. |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | yes | yes | Lines 118–177: finite pinching/Ferrand pushout. Two surjections are a special case. |
| 2.2(c), terminology | ReductiveGroupsPartII §RG2.0.3 | yes | yes | Heading at line 416 and its reduction-kernel convention; cited for the name only. |
| 3.3 | AbelianDualityAndLiftingPartII 1.1 | yes, (a), (b), (d) | yes | Reductions and freeness of finite flat modules; does not assert arbitrary modules are free. |
| 3.3 | AbelianDualityAndLiftingPartII 1.2 | yes, (c) | yes | Universal vector extension with the required rank and smoothness. |
| 3.3 | AbelianDualityAndLiftingPartII 3.5 | yes, (e) | yes | Lines 624–647: the model has the stated weakly complete regular-p ring and PID reduction. |
| 3.3 | AdicSpacesPartIV Layer F1, relative weak completeness | written addition, currently F1.19 | yes | Clauses (b), (c) of the unit in board pull request 48255; C01 addresses only its identifier. |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | yes, (a), (e)–(g) | yes | Tangent functoriality, lifted fibre homomorphisms, dimensions and split tangent sequence. |
| 3.6 | CrystalsAndSyntomicWindows 2.3 | yes, (f), (g) | yes | Constant relative dimension and extension of an identity tangent basis by base change. |
| 3.6 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | Same extension carrier as 3.3. |
| 4.4 | AbelianDualityAndLifting 1.1 | yes | yes | Group points and tangent modules; the Lean generalization is explicitly stated. |
| 4.4 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | Weak completion, reductions, units 1−pr and regularity. |
| 4.4 | CrystalsAndSyntomicWindows 1.2 | yes, (i) | yes | Smooth quasi-projective lifting along the stated surjections; applies to the extension. |
| 4.4 | CrystalsAndSyntomicWindows 1.6 | yes | yes | Lines 705–720: extension of a derivation preserving the relative coefficient subring. |
| 4.4 | CrystalsAndSyntomicWindows 2.3 | yes, (g) | yes | Tangent bases and the order of vector-extension coordinate blocks. |
| 4.4, Check | CrystalsAndSyntomicWindows 1.1 | yes, (e), (f) | yes | Lines 218–244: weak completeness and p-regularity of Witt vectors of a perfect characteristic-p ring. |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1 | yes, (c)–(e) | yes | The same derivative used in 2.2(f), with no characteristic-p restriction on these clauses. |
| 4.4, Comparison | HeightsRationalPointsAndObstructions §1.15b | yes | yes | Line 873 onward: étale identity coordinates and the formal group law. |
| 4.4, Comparison | HeightsRationalPointsAndObstructions §1.16 | yes | yes | Lines 885–895: normalized formal logarithm, degree-n denominators and radius r > e/(p−1). |
| 4.7 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | The weak-completeness and Jacobson-radical facts used; no primality inserted. |
| F1.19 addition | AdicSpacesPartIV §F1.5 | yes | yes, for the stated specialization | Weak-completion presentation at lines 3635–3653 supplies the complete-DVR step for prime p. The arbitrary-p argument is written in the addition and supported by OAI26lib Noetherian.lean, not attributed to this DVR statement. |

The dependency checks were run on the reviewed README with the supplied configuration, order and content checkout. Their outputs were:

```text
depcheck: 179 roadmaps, 1072 edges, 0 problem(s)
sections: 0 finding(s) against 986aaf99e266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. These outputs do not substitute for the table: in particular the descriptive references to supplier additions were opened directly. The internal mathematical order is sound: 1.5 uses 1.1; 3.6 uses 3.3; 4.4 uses 2.2 and 3.3; 4.7 uses 2.2 and 4.4. The independent weak-universality and tangent-coordinate developments feed the later crystal construction without a reverse edge.

### Pinned library and duplication audit

I searched by object as well as identifier: weak universality, cocycle splittings of vector extensions, weak logarithms, tiny points, affine torsors and algebraic versus weakly complete Čech cochains. The open-roadmap search for the first four and the weakly complete comparison returned no alternative owner. No duplicate fully qualified Lean declaration was found. The relevant matches were read at the pins, with these distinctions:

| pinned file and line | declaration or native object opened | what it supplies, and what it does not supply |
| --- | --- | --- |
| Mathlib/Algebra/DualNumber.lean:147 | `DualNumber.lift` | Algebra maps from dual numbers correspond to the coefficient map and a commuting square-zero image of ε. The square-zero proof in `evalEps` is required. |
| Mathlib/Algebra/TrivSqZeroExt/Basic.lean:881, 903 | `TrivSqZeroExt.fstHom`, `TrivSqZeroExt.inlAlgHom` | Reduction and constant inclusion, respectively. |
| Mathlib/CategoryTheory/Monoidal/Cartesian/Grp.lean:68, 315 | `Hom.group`, `Hom.commGroup` | Group laws on morphisms into a group object, with commutativity supplied by the explicit instance; no smoothness, finite type or separatedness is built in. |
| TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:270 | `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen` | Higher affine quasi-coherent cohomology vanishes. Already cited for clause (ii), not planned anew. |
| TauCeti/AlgebraicGeometry/Cohomology/Cech/Basic.lean:116 | `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` | Čech/sheaf comparison with affine nonempty finite intersections. The chart cover here has those intersections. |
| TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean:70 | `TauCeti.HopfAlgebra.congruenceSubgroup` | Affine-group reduction kernel; not the general-scheme tiny-point theorem. |
| TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Quotient.lean:138, 264 | `congruenceCotangentHom`, `congruenceQuotientEquiv` in `TauCeti.HopfAlgebra` | The ideal conditions I² ⊆ J ⊆ I and the lift-surjectivity hypothesis are present. At J = 0 that lifting is tautological; the affine carrier is still narrower than this package. |
| TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/ProP.lean:101 | `TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ` | The multiplicative affine version of the successive congruence law; does not require primality. |
| TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean:222, 261 | `TauCeti.Dagger.weakCompletion`, its map from the algebra | Native weak completion for a finite-type algebra, without a DVR assumption in the carrier. |
| TauCeti/RingTheory/Dagger/WeakCompletion/Quotient.lean:158, 192 | `quotientPowEquiv`, `algHom_ext` under that namespace | Agreement modulo powers, and uniqueness into a separated target. |
| TauCeti/RingTheory/Dagger/WeakCompletion/Presentation.lean:177 | `TauCeti.Dagger.weakCompletion.quotientAlgEquiv` | The quotient comparison includes the noetherian hypothesis used by the unit. |
| Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean:375 | `AdicCompletion.flat_of_isNoetherian` | Flatness of completion, with Noetherianity. |
| TauCeti/RingTheory/AdicCompletion/Flat/Basic.lean:54 | `AdicCompletion.faithfullyFlat_of_le_jacobson` | Faithful flatness with flatness and the Jacobson condition; neither is omitted in the route. |
| TauCeti/AlgebraicGeometry/ProjectiveSpectrum/TwistingSheaf/GlobalGeneration.lean:94 | `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf` | The finite-type quasi-coherent case. Stacks 01Q3 supplies the arbitrary quasi-coherent case in the addition. |
| TauCeti/AlgebraicGeometry/Cohomology/ProjectiveSpace/LaurentCech.lean:376, 690 | `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`, `topHomologyIso` | The algebraic Laurent-monomial cohomology and all-negative top-degree part; no dagger comparison is already asserted. |
| TauCeti/RingTheory/TestRing.lean:81 | `TauCeti.IsTestRing` | Absolute integral closedness, reducedness and divisibility comparison after idempotent splitting; different from this package's p-adic predicate. |

The generic declarations `Spec`, `Over`, `GrpObj`, `IsCommMonObj`, ring maps, quotients, regular elements, derivations, polynomials, flat and free modules used in the README were resolved in the pinned imports. Every one of the 18 names attributed to this package is declared in Suggested.lean; source-declaration names are marked as locators rather than promised declarations. The two near-name library hits do not state these headline theorems. No broader cocycle-form universal-vector-extension carrier is supplied by the pinned libraries, so the docstring's limitation is justified.

I read the scope and ownership of the closest open roadmaps: TwistedBundlesAndHermitianPencilsPartII (pull request 7915), TwistedBundlesAndHermitianPencilsPartIII (8113), TwistedBundlesAndHermitianPencilsPartV (8268), DivisorClassesOnSurfacesOverFiniteFieldsPartII (8589) and DivisorClassesOnSurfacesOverFiniteFieldsPartIII (8864). Their endpoints and jets concern marked covers and paths, or their Picard/Brauer and Tate–Shafarevich constructions; none owns the weak-logarithm or cocycle-universality theorem here. The other two closest-roadmap lists are empty. I also read main's relevant geometry, dagger and cohomology scopes in SchemeAndStackFoundations, AdicSpacesPartIV, NeronModelsAndSemistableAbelianVarietiesPartII and HeightsRationalPointsAndObstructions. No dropped supplier id, conflicting revision of this roadmap or second copy on main was found.

Overlap check: read TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartIII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, SchemeAndStackFoundations, AdicSpacesPartIV, NeronModelsAndSemistableAbelianVarietiesPartII and HeightsRationalPointsAndObstructions; generic scheme geometry belongs to SchemeAndStackFoundations, dagger geometry to AdicSpacesPartIV, Ferrand gluing to NeronModelsAndSemistableAbelianVarietiesPartII, and the radius-bearing formal logarithm to HeightsRationalPointsAndObstructions. The package cites these owners; no shared newly owned headline was found.

### Lean acceptance test and downstream use

`lake env lean` on the package's Suggested.lean, run from the pinned content checkout, exited successfully. Its only warnings were the six `sorry` declarations, at lines 140, 150, 201, 210, 219 and 228. There are three existing Mathlib imports, no Tau Ceti import needing a build, twelve definitions/abbreviations/structures with real bodies and six target theorems. No imported roadmap module or extra axiom is involved.

I elaborated `#check @name` for all 18 declarations on a separate copy and compared the resulting types with the README. No needed section binder disappeared. `TangentBasis` supplies an injective additive jet, naturality, scaling and exactly the kernel of reduction; it is not a free predicate standing for the headline. The types explicitly retain commutativity, the algebra structures and square-zero hypothesis. Weak-logarithm existence retains primality, arc-liftability, the test-ring hypothesis and triviality modulo p; uniqueness retains only the test-ring hypothesis; addition and map retain neither primality nor an unnecessary test-ring assumption. The multiplicative group notation in Lean denotes the same additive group operations as the prose. The explicit universe convention is recorded in both files.

Every sorried theorem was probed on a copy with `rfl`, a closing `simp`, `infer_instance`, and `exact?` for a single available term. All six probes failed to close their goals. Reading the definitions also confirms that neither tiny-point exactness nor weak-logarithm existence/uniqueness is a definitional or boundary-case statement. The two elementary closure laws concern the actual weak logarithm and require passing through the group-point and tangent-map interfaces; they did not close with a single library lemma. No padding deletion is requested.

| README headline | acceptance-test coverage |
| --- | --- |
| Weak universality, 1.1 and 1.5 | Named as not statable in the module docstring, lines 33–39: the missing carrier is a universal vector extension in normalized-cocycle form over a projective abelian scheme. No substitute theorem is inserted. |
| Points near zero, 2.2(c) | `TangentBasis.isTrivialMod_iff_exists_tiny` and `TangentBasis.tiny_eq_tiny_iff`. |
| Weak logarithm, 4.4(f) | `TangentBasis.exists_isWeakLog`, `TangentBasis.IsWeakLog.unique`, `.mul` and `.map`. |

Downstream use: weak universality for the crystal construction, 6 clauses: projective abelian scheme and universal vector extension → AbelianDualityAndLiftingPartII §1.2(c); test-ring category and dagger-finite base → its §1.1(a); affine probe → 1.1(a) and SchemeAndStackFoundations addition §4.26; splitting → 1.1(c)–(e); uniqueness and two-point rigidity → 1.1(f); arbitrary base → 1.5 and SchemeAndStackFoundations §§0.8–0.9. The missing pinned carrier is named in the Lean docstring; no assertion imports a roadmap's Suggested.lean as a library.

Downstream use: tiny-point description of congruence subgroups, 5 clauses: group scheme and K-algebra points → native `Over (Spec K)` and `Points`; natural tangent coordinates → `TangentBasis`, 2.2(b), CrystalsAndSyntomicWindows §2.3(g); square-zero evaluation → `evalEps`; triviality modulo a ↔ image of tiny → 2.2(c) and its first Lean theorem; equality of tiny points ↔ equality of av → 2.2(c) and its second Lean theorem. The native Lean statement elaborates without adding affineness, smoothness or finite type.

Downstream use: weak logarithm used in the crystal, 7 clauses: prime p and test ring → Conventions and `IsTestRing`; natural tangent basis → 2.2(b) and CrystalsAndSyntomicWindows §2.3(g); lifting condition → 4.4(d), `IsArcLiftable` and CrystalsAndSyntomicWindows §1.2(i); input point trivial modulo p → `IsTrivialMod`; existence and p-divisibility with every m-th congruence → 4.4(a)–(f), `IsWeakLog` and `.exists_isWeakLog`; uniqueness → 4.4(f), `.unique`; addition, base-change compatibility and vector-point normalization → 4.4(f), (g), `.mul`, `.map` and 3.3's ordered coordinate blocks. There is no omitted radius, finite-rank or ramification clause.

### Filed-text fidelity and additions

I compared board issue 45403 section by section, including each lettered clause and its status. The four numbered sections remain targets, with the supplier-owned gluing and affine cohomology carried by citations. The board's current placement of Jouanolou's device is the same supplier and subject as filed, now provided by CrystalsAndSyntomicWindows; it is not a replacement by a similar theorem owned elsewhere. The manuscript contact and the distinction between T1 and T2 remain intact. The end goal and the chain through the crystal, syntomic comparison and FunctionFieldLeadingTermsPartIV remain in the opening Summary.

| part of board issue 45403 | location in package | result |
| --- | --- | --- |
| Scope and statuses | Overview, Conventions, Scope and ownership | reworded; same headline and status meanings |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | cited at current family section numbers; Jouanolou follows its written supplier unit, settling F01 |
| Notation and conventions | Conventions; native Lean definitions | same; the broader native group-scheme setting is explicitly identified |
| §1(a)–(g), all three universal properties | 1.1; F1.19 addition for the filed comparison | same; the companion affine statement is cited to its pinned owner |
| §2(a)–(f) | 2.2 | same; Ferrand gluing carried through the named supplier, with the reduction written out |
| §3(a)–(d) | 3.3 | same, including nonzero base in (b), model hypotheses and coordinate block order |
| §4(a)–(g), formal-log comparison, manuscript contact | 4.4 | same, including all-natural-p uniqueness, p = 2 existence, odd-p comparison and T1/T2 statuses |
| Exclusions | Scope and ownership | same: Artin–Schreier, Cartier and the crystal remain in their respective parts |
| Motivation and end goal | Summary; Downstream consumers | reworded with the same conditional BSD input and named chain |

Filed text: 9 sections compared; departures: none.

Beyond the filed text: 1.5 generalizes weak universality to every base while keeping 1.1; 3.6 gives the freeness criterion while keeping 3.3; 4.7 isolates weaker hypotheses; the package adds native acceptance-test definitions, discriminating examples, and explicit pinned-library/source contracts for the filed supplier addition. These additions were included in the mathematical and source checks above.

### Source independence and scope

I compared the prose of 1.1's headline and probe/transition paragraphs, 2.2's tiny-point argument, 3.3(a), 3.3(b), 4.4's definition, moments, arcs and interpolation, the weak-logarithm docstring, the weak-completeness convention, the negative-twist paragraph and the manuscript-contact paragraph with their source locations. The shared content consists of mathematical formulas, names and hypotheses; I found no copied distinctive prose, example list or figure. The formal-library directory/module organization is not a table of contents reproduced here: its WeakCompletion modules supply one branch, while CrystallineCohomology is divided into point geometry, coordinates and logarithms, with separate added generality statements. The Needs lines force the latter logarithm branch to use the preceding point geometry and coordinates, but do not make the roadmap a module-by-module transcription.

Source independence: 14 passages compared with 3 sources; no copied distinctive wording found. Largest share OAI26lib, 26 of 28 README inline locator groups, excluding bibliography entries and the two convention mentions naming the source. Its module organization and the manuscript contents were compared: the roadmap's layers are mathematical prerequisites, not a one-to-one run of source chapters.

Research link: OpenAI (2026), OAI26lib Assembly/BirchSwinnertonDyer.lean, connects weak universality to `Crystal.Theory.functionBSD` and the syntomic comparison. The README places these in the characteristic-primary step toward BSD over global function fields, through CrystalsAndSyntomicWindowsPartIV and FunctionFieldLeadingTermsPartIV; it preserves the named-input qualification on the final theorem.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection,” covers the non-refereed formal source read here. The subject is arithmetic algebraic geometry; its headlines occur in OAI26lib's formal BSD development. Native schemes, group objects, dual numbers and the pinned cohomology/completion APIs provide the lower rungs. No separate personal mathematical source is introduced.

## Not verifiable

- The OpenAI formal development was read as source text at its recorded commit, including the closed weak-universality assembly term; it was not compiled. The package accurately distinguishes this from its own successful pinned elaboration. No proof-certification claim beyond that distinction is made here.
- AbelianDualityAndLifting and CrystalsAndSyntomicWindowsPartII are available here as board designs; their numbered statements were opened, but no eventual ported implementation is being certified. The two other family suppliers and the Jouanolou/relative-completeness additions were checked at the package heads specified above.
- No primary Jouanolou publication was fetched: the reviewed route consumes the written SchemeAndStackFoundations supplier unit. This is not an unread locator in this package, and the former absence of that unit no longer applies.

Automatic checks set aside as false positives: references treating the four family suppliers as nonexistent ignore their board texts; F1.19 is a supplied addition rather than a missing main section; this package's own Lean names are not expected to occur in the pinned libraries. Each corresponding object was opened or elaborated as recorded above.

## Source issues

- none

## For the human reviewers

- Licence: Suggested.lean's `TangentBasis.tiny_eq_tiny_iff`, line 150, shares the binder pattern and mathematical statement shape of OAI26lib's `tiny_eq_iff` in CrystallineCohomology/TinyExact.lean. The names and native carriers differ. The manifest records Apache-2.0; any attribution requirement is a human licence decision.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "ec12e3dc6fc6a88ad1b4ac6736ed846b50f33d8b", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
