<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48217#issuecomment-8137830048 -->
Review (codex) of 7ddbe5a

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources; no copied expressive passage found. Largest share OAI26lib, 20 of 21 external-source citation blocks in the original numbered sections/provenance; its module organisation and the OAI26TCD contents were compared, and the layers have independent mathematical grouping with the dependencies just listed.

**Research link:** The roadmap supplies the incomplete-L-function and twisted-length inputs for the function-field BSD route in OpenAI (2026), OAI26lib Assembly/BirchSwinnertonDyer and OAI26TCD §13. Its general coefficient Euler product and Frobenius normalization are those of Deligne (1974), §§1.12–1.15, as directly read; the added curve test combines them with the finite-level length identity.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's cells, frames and twisted-length statements and their unrefereed venue. The field is arithmetic algebraic geometry. The general scheme/curve additions use Deligne, Publications mathématiques de l'IHÉS 43 (1974), §§1.12–1.15, verified in the Numdam text. Native algebra, schemes and Tate modules supply the lower rungs.

1. **F01** (P1) Seven supplier contracts have no available sections defining the objects this design consumes.

   An implementer cannot obtain the fractions, frames, conditions, tameness comparisons and fibre-polynomial statements from the cited owners. In `packages/FunctionFieldLeadingTerms/design/README.md`, the contracts at lines 1388–1431 cite the following sections; `packages/FunctionFieldLeadingTerms/design/plan.json` lists the same seven suppliers but ends with an empty `gaps` list. I checked main, the available open heads and the board packages. Each name has intake material, but none has an available design or package README defining these section ids, an entry in the supplied merge order, or an open roadmap head supplying them. For example, `packages/TransferToTheTorus/target.md:1` and `packages/CrystalsAndSyntomicWindowsPartVI/target.md:1` identify intake decisions, not supplied sections. The other five packages have the same absence of a README. This is not a claim that the names exist nowhere.

   | Contract | Needed objects | Concrete use in this README |
   | --- | --- | --- |
   | TransferToTheTorus §§1.1–1.3 | Fractions, leads, families, trace sums and IsL | 1.1, line 176; 1.5, line 320; 5.20, line 1171 |
   | NeronModelsAndHeights §1.1 | Torus, ends and window | Conventions and 1.5, line 320 |
   | NeronModelsAndHeightsPartII §§1.1, 1.6 | Fibre polynomials and the theorem removing their hypothesis | 4.13, line 812; 5.20(c), line 1163 |
   | CrystalsAndSyntomicWindows §1.1 | Geometric coefficient rings and Frobenius | 2.7, line 488; 2.8, line 514 |
   | CrystalsAndSyntomicWindowsPartVI §1.1 | Frames, pockets, conditions and compact complexes | 5.16–5.19, lines 1027, 1061, 1099, 1125 |
   | AbelianDualityOnTori §§1.1–1.3, 2.7 | Lisse sheaves, tameness, Kummer sequences and the pocket comparison | 2.7, line 488; 4.12, line 756; 5.19, line 1125 |
   | AbelianDualityAndLifting §§1.1, 2.3 | Group-scheme convention, native abelian-scheme comparison and étale multiplication | 4.13, line 812; 4.23, line 972 |

   Retain the filed ownership, but make these actual earlier supplier contracts before relying on their ids. Where an individual missing statement must instead be supplied by this design, give it an explicit owned target or a valid planned addition in `gaps`, with the corresponding prerequisite and README entry; do not leave it as a present supplier theorem. A design need not write the addition now. Merely inserting these seven names into the order would not supply their mathematical sections. The dependency check's successful result below checks the edges it can resolve; it does not repair these missing contracts.

2. **F02** (P2) The abstract-site constructions have been restricted to small étale sites of schemes.

   The design no longer carries the filed generality of the functor and lattice constructions. Filed §6(b), board issue 45410, takes an arbitrary site of the source library, and filed §9(b) applies the lattice construction on that site. The design instead starts 2.6(b), line 365, with a scheme and its small étale site, and repeats that restriction in 3.9(b), line 552; plan target `2.6b` explicitly makes the same restriction. OAI26lib, `CompactSupportCohomology/Obs.lean`, lines 26–35, has `Obs (S : Site)`, while `IntegralCellularCohomology/ShLattice.lean`, lines 23–35 and 65–89, states the lattice and local-freeness results for that same arbitrary `S`. No scheme assumption enters those results.

   Keep the abstract-site statements, including the stipulated sheaf, stalk and lisseness data, and state the small-étale-site version as their application. The calculation uses only additive exact functors, finite stalks and the coefficient exact sequences: for the stalk functor and the tower ℤ/ℓⁿ it gives rank one and trace 1, independently of a scheme presentation. Restore this domain in the plan as well as 2.6 and 3.9; the native specialization can remain beside it.

3. **F03** (P2) The bridge admits ramified disks for which its two cohomology groups have different orders.

   The missing formal-chart hypothesis changes the bridge, not merely its presentation. In 2.7(g)(3), lines 439–444, a disk is required only to have the specified centre. Filed §7, bridge clause (3), board issue 45410, also requires the formal disk to become the standard disk in an affine-line chart after a map from the compactification. OAI26lib, `CompactSupportCohomology/Bridge.lean`, lines 47–51, uses `Coast`; `Coast.lean`, lines 63–81, includes this chart condition and compatible maps from the punctured disks into U.

   Here is a counterexample to the weakened clause, even when the punctured-disk maps exist. Take k algebraically closed of characteristic 3, P = ℙ¹, U = 𝔾ₘ, f = id, R = ℤ/2 and the constant witness. At 0 and ∞ use disks with local parameter t = X². Pullback sends the generator of H¹(𝔾ₘ, ℤ/2), the Kummer class of t, to zero on each punctured disk. The long exact sequence for the pocket therefore gives an extension of ℤ/2 by ℤ/2 in degree 1, of order 4. The fibre of cochains on ℙ¹ restricted to the two full disks has H¹ = coker(ℤ/2 → (ℤ/2)²), of order 2. These groups cannot be isomorphic. With standard disks, the restriction on H¹ is the injective map x ↦ (x, −x), and both degree-1 groups have order 2. Restore the filed chart condition and explicitly include the compatible punctured-disk maps; retain this ramified-disk calculation as a negative control. Apply the same correction to plan target `2.7g`.

4. **F04** (P2) Fixed-torsor perfectness does not supply the simultaneous cell functors claimed in the route.

   The step needed to apply the class of cells is still unplanned. The route of 2.7, lines 462–466, attributes cells functorial and exact in all sheaves at once to EtaleCohomologyFoundations §F.10.4. In `TauCetiRoadmap/EtaleCohomologyFoundations/README.md:2219`, that section fixes a finite torsor q, its group G and a coefficient level, constructs a perfect group-ring complex, and supplies coefficient reduction and Frobenius. It does not give compatible choices of two-term representatives across different trivializing torsors and all levels, or additive functors on all abelian sheaves. Those are requirements of 2.7(d), lines 409–423, and are used on coefficient exact sequences in 3.9 and 4.12. The scope paragraph at line 1349 expressly says that this roadmap does not treat the simultaneous construction.

   Even for the constant sheaf Λ on 𝔾ₘ, a two-term representative with zero differential has ranks (1,1), whereas adjoining the contractible complex [Λ → Λ] gives ranks (2,2), with identical cohomology and Lefschetz trace −1+p. Perfectness alone selects neither a common value of Cᵢ(A) nor the required maps between choices. Plan the coherent passage as an explicit theorem, with its construction and prerequisites, either here or as a valid supplier addition, and cite it in the route. The source's actual assembly at OAI26lib, `Assembly/BirchSwinnertonDyer.lean`, lines 332–347, goes through skeleton traces and additional cohomological classes; its existence as a closed term on the source's carriers does not provide the omitted native construction. This finding does not ask to weaken the filed class or its recorded formal status.

5. **F05** (P2) The compact-support vanishing contract omits positive dimension.

   The supplier contract at `packages/FunctionFieldLeadingTerms/design/README.md:1465` says H⁰_c(X,F)=0 for smooth connected affine X over a separably closed field. For X = Spec k and F = ℤ/ℓ, compact supports are ordinary supports and H⁰_c(X,F)=ℤ/ℓ, of order ℓ, not the zero group. The cited extreme-degree statement in `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md:782` requires dimension d ≥ 1, as well as its coefficient hypotheses. Both applications here are to affine curves and already satisfy that requirement.

   Add positive dimension to the contract and to the corresponding supplier description in `design/plan.json`, or state the precise smooth connected affine-curve case used here with the supplier's coefficient hypotheses. Then the point is excluded, while on 𝔾ₘ the constant sheaf has H⁰_c=0 as required.

6. **F06** (P2) The length convention drops the filed definition for nonabelian groups.

   The convention at `packages/FunctionFieldLeadingTerms/design/README.md:99` defines len_ℓ only for an abelian group, while the filed Notation, board issue 45410, defines it for a group H and states its cardinality laws for finite groups. This restriction is unnecessary: the definition uses only cardinality, and the finite-group exact-sequence law uses multiplication of orders. For A₃ → S₃ → C₂, the lengths at ℓ=2 are 0,1,1, and at ℓ=3 they are 1,1,0; both give the stipulated additivity.

   Restore the definition for groups, keeping additive-map and cokernel assertions in their abelian context. The ℓ-primary-component statement already explicitly says finite abelian group and should retain that hypothesis. This restores the filed domain without changing any cohomological application.

**Summary.** The design needs changes: seven supplier contracts are unavailable, the simultaneous-cell construction is not supplied by the cited perfectness theorem, and the bridge omits an essential disk hypothesis. The filed domains of the site and length constructions have narrowed, and a compact-support vanishing contract has a zero-dimensional counterexample. The determinant signs, valuation estimates, square-length argument and added open-curve argument survived the computations below. There are six blocking findings, one small correction and no format notes.

## C01 — The nonzero-value example points to the zero frame.

In the last Check of 5.20, line 1181, the first Check of 5.16 is the zero frame, whose value is 0. The frame with arithmetic complex 0 and geometric complex ℤ in degree 0 is the second Check, at lines 1032–1036, and has value m. Change “first Check” to “second Check”; the calculation m = v_ℓ(−ℓᵐ) is correct.

## Verified sound

I read the 23 numbered sections, all 58 plan targets, all 23 Check blocks, the conventions, proof routes, dependency lines, supplier contracts and provenance. There is no previous review to reconcile. No computational algorithm, copied source passage, machine path, `set_option` or sorry-filled data occurs in the reviewed design. There is no second copy of this roadmap on main. The additions 3.22, 4.23 and 5.24 preserve the original conditional statements beside their more general conclusions.

### Adversarial computations

Lengths in the table are integer lengths; “order 1” means the zero group. These are finite computations or explicit cohomology computations, not claims that a sorried build establishes truth. The table covers all 15 sampled targets, every headline and every finding's mathematical witness; the additional rows record the remaining numbered sections. The scalar-square test independently enumerated all scalar u,v satisfying the square relation for ℓ=2,3, n=0,…,4 and A=ℓᵃ, B=ℓᵇ with a,b ≤ ⌊n/2⌋: 2,386 squares, no failed equality.

| Statement | Instances tried | Values on the two sides / distinguishing values | Result and change |
| --- | --- | --- | --- |
| Conventions: lengths | S₃, A₃, C₂; infinite ℤ | v₂(6)=1=0+1; v₃(6)=1=1+0; stipulated len_ℓ(ℤ)=0 | Cardinality laws work; restore domain, R06. |
| 1.1, ghost laws and uniqueness | (1,1−2X); (1+X,1); (1−X²,1) over 𝔽₂; zero ring | gh₁=2, gh₂=4 versus signed coefficient −4; 2s₂=0=1−1; in 𝔽₂ all ghosts 0 but series ≠1; in zero ring both series and ghosts 0 | Signs and torsion-free hypothesis correct; no change. |
| 1.2, determinants | Swap, nilpotent 2×2, empty matrix | Swap: P=1−X², (gh₁,gh₂)=(0,−2)=−(tr A,tr A²); nilpotent and empty: P=1, all positive traces 0 | Correct, including characteristic 2 reduction. |
| 1.3, leads and valuations | ((1−X)²,1−2X); inverse Euler zero; 1−3X at ℓ=2; P=X,c=0 | First: lead (2,−1), value valuation 2m=0+2m. Inverse: lead (−1,1), valuation −m. Third: valuation 3 at m=1, then 1; predicted eventual value 1. With c=0: P(c(1+ℓᵐ))=0 | Eventual quantifier, signed order and c≠0 are essential and present. |
| 1.4, descent | α+β=1, αβ=−1 in ℚ₁₁; 𝔽_p⊂𝔽_p(t) | Descended polynomial 1−X−X²; ghosts −1,−3,−4 agree with −(αⁿ+βⁿ). In characteristic p, 1−tXᵖ has ghosts 0 but coefficient −t∉𝔽_p | Both directions of cross-equality adapter and characteristic-zero restriction verified. |
| 1.5, two classes | Zero group; E/𝔽₂: y²+xy=x³+x²+1 | #E=2, a=1, torus trace sum 1/2; fraction (1−X/2+X²/2)/(1−X+2X²) has gh₁=1/2, lead (0,1/2). Zero group: ghosts 0, lead (0,1) | Rationality/sign conventions agree; sign remains a class here. |
| 2.6, total trace | n=0,1,2,4; identity on ℤ²; swap on (ℤ/2)²; ℤ/4 and ℤ/4⊕ℤ/2 | tr₀(id ℤ²)=2; tr₁=0; swap trace 0; tr₂ on ℤ/4=0 for lack of module structure; tr₄(id on nonfree sum)=0 by native trace default | Correct totalization; abstract domain lost, R02. |
| 2.7, cell signs | Constant ℤ/9 on 𝕋₂, r=1,2; r=0 | Fibre sums 1,3; cohomological traces −1+2=1 and −1+4=3 mod 9. Opposite signs give −1,−3. Fix(2,0) infinite | Signs and r>0 correct. |
| 2.7(g), bridge | P=ℙ¹ over k̄ of characteristic 3, two disks t=X², constant ℤ/2 | Pocket H¹ has order 4; full-disk fibre H¹ has order 2. Standard disks give orders 2 and 2 | Counterexample to omitted chart hypothesis, R03. |
| 2.7(e), simultaneous cells | Two representatives differing by [Λ →id Λ] | Term ranks (1,1) versus (2,2); identical H¹,H² and trace −1+p | Individual perfectness does not supply the simultaneous functors, R04. |
| 2.8, fixed points | 𝔽₂ and 𝔽₄; identity iterate | #𝕋₂(𝔽₂)=1=#Fix(2,1); #𝕋₂(𝔽₄)=3=#Fix(2,2); r=0 gives infinitely many fixed points | Positive-iterate condition correct; native fixed-field theorem is cited. |
| 3.9, lattice towers | ℤ/ℓⁿ; constant nonzero ℤ/ℓ tower; two diagonal lifts | Standard limit ℤ_ℓ, rank 1, reduction kernel ℓⁿℤ_ℓ. Constant tower: required injection image has order ℓ but transition kernel order 1. Traces 2 and 2+ℓʳ reduce to the same 2 at level r | Criterion distinguishes the wrong tower; site restriction R02. |
| 3.10(a),(b), square | ℓ=2,n=4,A=2,B=1,u=2,v=1; A=32,n=2; all 2,386 scalar squares | First lengths 1−0=1=v₂(2)−v₂(1). Outside cost bound: kernel length 2≠v₂(32)=5. Enumerated differences a−b on both sides | Correct bound and no hidden lift requirement. |
| 3.10(c), DVR generality | O=𝔽₄⟦t⟧, A=t; x↦x² on O/t²; ramified DVR with uniformizer π | Module length O/(t)=1=v_t(t), whereas v₂(#O/(t))=2. Frobenius image contains 1 but not t. Over ramified O, length O/(π)=1=v_π(π) | General form correctly uses O-linear maps and module length, not ℤ_ℓ cardinality length. |
| 3.11, two cells | ℓ=2,n=4,d=0,F=1,G=3,z=5 | Kernel lengths 2 and 1; difference 1=v₂(−4)−v₂(−14)=2−1 | Correct parity and induced-quotient sign. |
| 3.22, headline length identity | ℓ=2,m=3,n=9,z=9; d=(0,2):ℤ₂²→ℤ₂, F₁=diag(1,3), F₂=3; also d=id and zero ranks | H¹ₙ=ℤ/512⊕ℤ/2, H²ₙ=ℤ/2; twisted kernel orders 16 and 2, difference 4−1=3. det values 208 and −26 have valuations 4 and 1; ratio −8 has valuation 3. Identity/zero cases: 0=0 | Nonzero differential, torsion and rank-zero cases agree. Threshold depends on Fᵢ, not d. |
| 4.12, torsion models | Constant elliptic scheme, ℓ≠p; zero scheme; n=0 | Stalk orders ℓ²ⁿ, Tate rank 2; sequence orders ℓ²ⁿ·ℓ²ᵐ=ℓ²⁽ⁿ⁺ᵐ⁾; composite is ℓᵐ. At n=0 and for zero scheme: order 1 | Algebra and pullback requirements agree with source; supplier availability R01. |
| 4.13, fibre traces | E/𝔽₂ above, ℓ=3,n=1,2; forbidden ℓ=2 | Rational trace 1/2 reduces to 2 mod 3 and 5 mod 9; arithmetic trace 1 would give 1 at both levels. At ℓ=2, v₂(1/2)=−1 | Inverse-Frobenius normalization and ℓ≠p are necessary and present. |
| 4.14, moments | Same constant E, r=1,2 | Root-power sums a₁=1,a₂=−3; torus trace sums 1/2 and −9/4. Ghosts of the fraction in 1.5 are 1−1/2=1/2 and −3−(−3/4)=−9/4 | Integral trace reduction and rational ghost identity agree. |
| 4.15, rationality | Constant E; zero abelian scheme | Determinants on H¹_c,H²_c are 1−T/2+T²/2 and 1−T+2T²; their ratio has the two moments above. Zero scheme gives ratio 1 and ghosts 0 | Conditional source theorem matches; unavailable contracts remain R01. |
| 4.23, general scheme L-function | E/𝔽₂ over Spec 𝔽₂, 𝔸¹, 𝔾ₘ, empty scheme, and dual-number thickening of the point | Point L=(1−T/2+T²/2)⁻¹, gh₁=1/2; affine line L=(1−T+2T²)⁻¹, gh₁=1; torus ratio gh₁=1/2; empty L=1. Thickening has the same single closed point and étale cohomology, hence the same point factor | Correct even/odd determinant exponents; no reducedness, properness or good-prime-only restriction inserted. |
| 5.16, twist conventions | Geometric ℤ in degree 0, then degree 1; m=0; zero frame | At n=m² kernel order ℓᵐ lies in degree 1, value +m; shifting geometric ℤ to degree 1 puts it in degree 2, value −m. At m=0 and zero frame: value 0 | Fibre shift and sign correct. |
| 5.17, frame operations | fib(id); F with ar=geo=ℤ, Φ=res=id | fib(id) has all cohomology zero. For F, W⫽n has H²=ℤ/n while ar⫽n has H²=0, so F is not good for n=2 | Goodness of the fibre does not incorrectly imply goodness of F. |
| 5.18, wide frame | U=0, L₀=L∞=D₀=D∞=ℤ, inclusions identities; zero local condition | Compact H¹=ℤ², total H¹=0; in degrees ≥2 both are 0. With D_v=0, compact and total complexes coincide | i≥2 hypothesis sharp; exact sequence direction correct. |
| 5.19, Kummer comparison | Y=ℚ_ℓ/ℤ_ℓ versus Y=ℤ/ℓ²ⁿ, n>0 | First fibre has H⁰=ℤ/ℓⁿ,H¹=0; second has H⁰=ℤ/ℓⁿ,H¹=ℤ/ℓⁿ. At n=0, fibre of 1 is acyclic | Surjectivity needed and present; local divisibility removes the ends. |
| 5.20, uniform test | Zero abelian scheme, arbitrary permitted D; determinant helper 1−X | Zero pocket gives both kernels order 1 and value 0=padicValRat(1); helper has lead (1,1), valuation m and frame value m | Quantifier is ∃m₀ ∀m≥m₀ ∀D, as in source; threshold uses determinants and L, not D. C01 corrects the pointer. |
| 5.24, étale headline | E:y²=x³−x over 𝔽₃, U=𝔾ₘ, ℓ=2,m=2; proper negative control | #E(𝔽₃)=4. At z=5, determinants 28/3 and 76 have valuations 2,2; kernel orders 4,4, difference 0=v₂(7/57). On ℙ¹, H⁰_c(E[2]) has order 4, not 1 | Open-curve argument and example agree; affineness essential. |
| Supplier H⁰_c contract | X=Spec k̄, F=ℤ/2; X=𝔾ₘ | Point H⁰_c has order 2 versus asserted order 1; torus H⁰_c has order 1 | R05 restores positive dimension. |

For the arbitrary-DVR square, the same algebra in the route works without finite residue field: its finite-length quotients have additive module lengths. For 5.24, the universal-coefficient sequence at ℓ gives H¹(T)[ℓ]=0. Thus P¹/im d⁰ is torsion-free, the two-term truncation is finite free, and the chain lift and all reductions are legitimate. This checks the step needed to apply 3.22 to actual cohomology rather than treating an arbitrary complex as that cohomology. Nonabelian groups are excluded where additive structure is required, but should not be excluded from the cardinality definition (R06). A field is not a DVR with a nonunit uniformizer; q=1 is not the cardinality of a field; the characteristic-prime hypotheses exclude both junk cases.

### Seeded source verification

No locator is marked unverified in the design or its original manifest. I checked all 15 requested targets. OAI26lib references below are at commit 25d68c0 and refer to extraction line numbers, not printed pages; these are code declarations, so there is no theorem/page numbering to infer. The three added targets have derivations through named suppliers rather than a source declaration with the same number. They were checked that way, not certified by pretending they occur in the formal library.

| Sample | Source or supplied result opened | Outcome |
| --- | --- | --- |
| 1.3 | OAI26lib `LFunctions/Lead.lean`, exists_lead, mul, inv, unique_cross, eval_eq, lines 25–109; `Padic.lean`, IsLead.padic, padic_rat, padic_poly, lines 64–107 | Lead normalization, nonzero hypotheses and eventual quantifiers match. |
| 1.4 | OAI26lib `LFunctions/Descend.lean`, descend_series and descend, lines 20–70; PDERC §RD.6.24 | Fields and characteristic-zero ghost descent match; numerator normalization follows from F(0)=1. |
| 2.6 | OAI26lib `CompactSupportCohomology/ZTrace.lean`, Kill, ZFree, ztr; `Obs.lean`, lines 26–66 | Total trace and finite exactness match; site domain differs, R02. |
| 2.7 | OAI26lib `CellTrace.lean`, lines 28–88; `Bounds.lean`, lines 19–31; `Bridge.lean`, lines 33–75; `Coast.lean`, lines 63–81 | Cell clauses and bounds match; omitted disk condition R03; native supplier route R04. |
| 3.11 | OAI26lib `IntegralCellularCohomology/Square.lean`, fixator, fixator_len, len_cells, lines 63–132 | Exactness, commuting maps, cost ⌊n/2⌋ and sign match. |
| 3.22 | 3.10–3.11 and 1.3(c); OAI26lib `LeadingCoefficient/DetSquare.lean`, InvCost and len_red_ker, lines 180–206; Square.len_cells | Valid general corollary, with eventual determinant nonvanishing and a threshold independent of d. |
| 4.12 | OAI26lib `IntegralCellularCohomology/Kummer.lean`, Ready, ready, lattice, compact, fiber, lines 34–122 | Readiness, coefficient exponents and both models match; new (e) needs the contract in R01. |
| 4.13 | OAI26lib `IntegralCellularCohomology/Fiber.lean`, lines 35–94; source assembly FFPoly.Available.functionBSD, lines 146–155 | Goodness, readiness, invertibility of ℓ and geometric trace match. New unconditional form needs R01. |
| 4.15 | OAI26lib `IntegralCellularCohomology/Rational.lean`, rational and instGmRational, lines 28–47; assembly lines 421–426 | Three source class inputs are retained; Euler-product comparison is correctly distinguished as additional mathematics. |
| 4.23 | IG §IG.0.T3; ECF §§F.4.1, F.4.5, F.10.2b; ASAM §§A3.2, A4.1, A6.11; DWP §1.10; DEL74WI §§1.12–1.15, pp. 278–279 | General coefficient trace formula, determinant expression and ghost descent support (a)–(c); (d)'s family comparison is among R01's unavailable contracts. |
| 5.17 | OAI26lib `SelmerComplexes/FrameOps.lean`, lines 21–111 | Fibre, shift, short exact sequence and goodness implications match. |
| 5.18 | OAI26lib `SelmerComplexes/Wide.lean`, lines 22–95 | Wide map, ends frame and i≥2 comparison match. |
| 5.19 | OAI26lib `IntegralCellularCohomology/Compact.lean`, compare and its preceding comparisons, lines 36–94 | All n and all degrees, local bijectivity and Frobenius compatibility match. |
| 5.20 | OAI26lib `LeadingCoefficient/TwistTheory.lean`, lines 18–29; `IntegralCellularCohomology/Twist.lean`, lines 35–123; assembly lines 349–354 | Uniformity in D and the three-input implication match; additional (c) needs R01. |
| 5.24 | ECF §§F.3, F.3.0, F.4.4, F.4.5, F.10.2b, F.10.3; EDP §0.6; DWP §0.8; 3.22 and 4.23 | The stated smooth affine pure-dimension-one hypotheses suffice for the written truncation and length argument. |

Additional source checks included 1.1, 1.2, 1.5, 2.8, 3.9, 3.10, 4.14 and 5.16. In the provenance paragraph, OAI26TCD Theorem 1.2 is on printed p. 2, Definition 13.5 on p. 64, and Lemma 13.12 with its determinant expression on p. 70. The statements and the distinction between complete and incomplete Euler products agree with those locations. The assembly declarations listed above have closed terms in the text; this review did not compile or audit their transitive axioms.

### Pinned library and ownership audit

The pins recorded in the plan match the library sources inspected: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following are the opened declarations, with repository-relative library paths and line locators. Objects were searched as well as the proposed names.

| Object and declarations | Pinned file and line | What the declaration supplies |
| --- | --- | --- |
| PowerSeries.derivative; HasUniqueDiv | `Mathlib/RingTheory/PowerSeries/Derivative.lean:50`; `Mathlib/Algebra/Group/Monoid.lean:572` | Derivative; injectivity of positive n-smul, not existence of division. |
| PowerSeries.eq_of_X_mul_derivative_eq_mul; xLogDeriv; signedLogDerivCoeff and its mul/one/inv/prod rules | `TauCeti/RingTheory/PowerSeries/Derivative.lean:258`, 390, 410, 428, 435, 441, 456 | Native ghost calculus after the explicitly stated sign/index adapter. |
| Matrix.charpolyRev, eval_charpolyRev, charpoly_inv; RingHom.map_det | `Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean:290`, 327, 313; `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:320` | det(1−XA), constant 1, inverse polynomial identity with IsUnit, scalar extension. |
| Matrix.mul_coeff_charpolyRev_eq_neg_sum; mk_trace_pow_succ_mul_charpolyRev | `TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.lean:220`; `TauCeti/LinearAlgebra/Matrix/Charpoly/Zeta.lean:99` | Newton recurrence and generating series over every commutative ring. |
| Polynomial.rootMultiplicity; exists_eq_pow_rootMultiplicity_mul_and_not_dvd | `Mathlib/Algebra/Polynomial/Div.lean:502`, 555 | Multiplicity defaults to 0 on the zero polynomial; factorization requires p≠0. Fraction constant terms ensure that here. |
| Padic.valuation, valuation_ratCast; PadicInt.valuation; padicValRat | `Mathlib/NumberTheory/Padics/PadicNumbers.lean:1052`, 1077; `PadicIntegers.lean:343`; `PadicVal/Basic.lean:126` in the same Padics directory | All zero defaults and the rational comparison agree with the conventions. |
| LinearMap.trace; AddCommGroup.zmodModule | `Mathlib/LinearAlgebra/Trace.lean:75`; `Mathlib/Algebra/Module/ZMod.lean:44` | Trace is zero when no finite basis exists; n=0 is the integer-module case. |
| Scheme.smallEtaleTopology | `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51` | Native scheme site; this does not imply every abstract source site is a scheme site. |
| GaloisField; IsAlgClosed.lift | `Mathlib/FieldTheory/Finite/GaloisField.lean:67`; `Mathlib/FieldTheory/IsAlgClosed/Basic.lean:365` | Splitting-field carrier and embedding of an algebraic extension; cardinality assertion uses r>0. |
| RingHom.fromSpecEquivOfRangeEq; AlgEquiv.fromSpecFixedFieldEquiv; natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow | `TauCeti/AlgebraicGeometry/RationalPoint/FixedField.lean:111`, 215; `TauCeti/FieldTheory/Finite/SepClosedSubfield.lean:184` | General fixed-field point bijection and positive-power finite-field cardinality. |
| nonempty_sections_of_finite_inverse_system; surjective_of_mkQ_comp_surjective | `Mathlib/CategoryTheory/CofilteredSystem.lean:110`; `Mathlib/RingTheory/AdicCompletion/Functoriality.lean:446` | Finite nonempty inverse systems; adic lifting requires precomplete source and separated target, supplied in the route. |
| Module.free_of_finite_type_torsion_free'; Submodule.smithNormalForm; Module.finBasis | `Mathlib/LinearAlgebra/FreeModule/PID.lean:360`, 507; `Mathlib/LinearAlgebra/Dimension/Free.lean:343` | Finite torsion-free modules over a PID, Smith bases and finite bases. |
| PadicInt.toZModPow; Matrix.adjugate; Module.length | `Mathlib/NumberTheory/Padics/RingHoms.lean:446`; `Mathlib/LinearAlgebra/Matrix/Adjugate.lean:187`; `Mathlib/RingTheory/Length.lean:30` | Reduction, inverse-with-cost construction, and extended-natural module length. |
| Matrix.length_quotient_span_range_eq_addVal_det | `TauCeti/RingTheory/DiscreteValuationRing/Length.lean:303` | General DVR colength theorem, including infinite length for determinant 0; the finite-cost use excludes that case. |
| TauCeti.TateModule; proj_surjective; nonempty_linearEquiv_of_natCard; proj_eq_zero_iff | `TauCeti/Algebra/Module/Torsion/TateModule.lean:137`, 560, 733, 765 | Torsion-point inverse limit, surjectivity under surjective transitions, rank from all-level cardinalities and reduction kernel. |
| TauCeti.AlgebraicGeometry.AbelianScheme | `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72` | Group object, properness, smoothness and geometrically connected fibres; commutativity is not a structure field. The design explicitly cites the supplier comparison for its earlier convention. |

These existing general results are cited in the design. The remaining fraction normalization, arbitrary finite-level square and probe-length statements are different objects from the supplied raw power-series, determinant-colength and point-bijection theorems. The source's own code is not being mistaken for the pinned Tau Ceti library.

I resolved the eleven available roadmap suppliers below. Locations are in `TauCetiRoadmap/<name>/README.md`; the seventh-row distinction is the substantive failure R04, rather than a missing-id error. The seven unavailable suppliers are separately listed in R01.

| Supplier and sections | Opened locations | Resolution |
| --- | --- | --- |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | Open pull request 8864, head f01f9a3, line 165 | The sheaf of points, strict-local stalks, functoriality and pullback are present; the torus base is locally noetherian as required. |
| RepresentationTheory/SchurWeyl §7.8 | line 788 | Integral Newton recurrence; native realization is the Tau Ceti declaration above. |
| PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | line 11604 | Rational-series descent along fields, with denominator normalized at 0. |
| InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T2, IG.0.T3, IG.0.3 | lines 161, 196, 325 | Finite and rational trace formulas; local-system carriers. |
| EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0, F.3 | lines 724, 983, 1000, 1059 | Localization, compact supports, bounds, finiteness and perfectness with finite Tor amplitude. |
| EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5, F.10.1, F.10.2, F.10.2b, F.10.3 | lines 1434, 1470, 1593, 1629, 1324, 1398, 1788, 2142 | Normalized reductions, limits, integral/rational realization, Frobenius and chain lifts; hypotheses cover the curve and Tate-module uses. |
| EtaleCohomologyFoundations §F.10.4 | line 2219 | Fixed-torsor equivariant perfectness exists; simultaneous strict cell functors are not its conclusion, R04. |
| EtaleDualityAndPerverseSheaves §0.6 | line 782 | Positive-dimensional extreme-degree vanishing; the contract lost that hypothesis, R05. |
| SchemeAndStackFoundations §§2.1, 2.11 | lines 4719, 5458 | Inverse/direct images and exact finite direct image; bridge's extra boundary assumptions still matter. |
| FunctionFieldArithmetic §§5.1, 5.7 | lines 1797, 2002 | Euler logarithmic-derivative calculation and finite-coefficient characteristic series; the design computes its coefficient variant explicitly. |
| DeligneWeightsAndPurity §§0.8, 0.10, 1.10 | lines 236, 256, 560 | Invariant-subspace determinant multiplicativity, trace series and coefficient Euler-product rationality. |
| AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1, A6.11 | lines 160, 1269, 1683, 2956 | Native abelian schemes, prime-to-characteristic torsion, Tate local system and integral characteristic polynomial. |
| WeightsInEtaleCohomology §2.1 | line 223 | Geometric Frobenius on the Tate module is inverse to the Frobenius endomorphism. |

The closest open scopes were read at pull requests 8864 (f01f9a3), 8589 (b7db0ce), 8015 (a9f7fc6), 8268 (ee58df5) and 7915 (4fb3f95), respectively. Their ownership paragraphs begin at lines 916, 710, 1963, 1307 and 1106 of their READMEs. The main scopes of EtaleCohomologyFoundations and WeilConjectures begin at lines 2364 and 1887. No conflicting head, dropped cited id or second copy was found. Part III owns the sheaf of points; the base divisor roadmap owns the complete BSD predicate and global theorem, which this design only motivates. The two twisted-bundle roadmaps own geometric pencils and twisted-line constructions, not these Selmer frames or twists. The general cohomology and zeta inputs retain their earlier owners.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartV, TwistedBundlesAndHermitianPencilsPartII, EtaleCohomologyFoundations and WeilConjectures; sheaves of group-scheme points → PartIII §1.2; complete BSD objects → the base divisor roadmap Layer 4; general compact cohomology/Frobenius/perfectness → EtaleCohomologyFoundations; scheme zeta comparisons → WeilConjectures with rationality owned by DeligneWeightsAndPurity; no shared owned construction with the other three. The results/headings closest-roadmap list was empty.

### Headline acceptance and downstream use

This is a design review: there is no `Suggested.lean` to elaborate, check for dropped binders, or probe theorem by theorem with one tactic. Elaboration: **not available (this lane does not elaborate; say so in the report)**. Consequently there is no passing-build or “sorry-only warnings” claim. The acceptance inventory at README lines 120–128 promises the statable algebraic results, including the headline 3.22, and explains why the cohomological headlines need future carriers. No sorried padding exists to delete at this stage. All identifier-bearing supplier citations were checked against their available sources as recorded above; plan names are proposed names, not claims of declarations in an existing acceptance file.

| Headline from the Summary | Target | Acceptance assessment at this stage |
| --- | --- | --- |
| General-base rationality and independence of ℓ | 4.23(a)–(d) | Native schemes and abelian schemes exist; the required Frobenius-equipped coefficient compact-cohomology/L-function interface is still supplier work. Inventory records the missing carriers. |
| Twisted-square length identity | 3.22 | Statable on native finite free modules/matrices, reductions, kernels, quotients and valuations with simple definitions; explicitly promised by the acceptance inventory. |
| Étale twisted length test | 5.24 | Uses the same future coefficient compact-cohomology interface; not replaced with arbitrary free variables. |
| Cell route to rationality and the Selmer-frame test | 4.15 and 5.20 | Source cells/frames/conditions are not pinned native carriers; their source statements and statuses remain visible. R01 and R04 concern actual provider gaps. |

Downstream use: rationality and ℓ-independence (Summary and 4.23), 6 clauses: separated finite-type base and abelian scheme → 4.23 opening and ASAM §A0.1; torsion/Tate local system → ASAM §§A3.2,A4.1 and ECF §F.4.1; geometric Frobenius → ECF §F.10.2b and WeightsInEtaleCohomology §2.1; alternating determinant → IG §IG.0.T3 and 4.23(b); rational ℓ-independent fibre polynomials → ASAM §A6.11, Matrix.charpoly_inv and 4.23(a); descent/uniqueness → 1.4 and 1.1. The additional identification with the family's IsL uses the unavailable contracts of R01.

Downstream use: the Selmer-frame twisted test (filed §20, board issue 45410, and consumers Parts III–IV), 6 clauses: frame/condition and local ℓ-bijectivity → CSW PartVI §1.1, unavailable under R01; torsion compact model → 4.12 with AbelianDualityOnTori §2.7, R01; all-degree Frobenius-compatible comparison → 5.19; simultaneous cells and their coefficient exactness → 2.7, with the missing passage R04; length formula → 3.10–3.11 and 5.16; uniform threshold and equality with the rational L-value → 1.3, 4.14 and 5.20, whose definitions and fibre theorem also meet R01. The statement itself retains ∃m₀ ∀m≥m₀ ∀D.

Downstream use: the open-curve test (Summary and 5.24), 6 clauses: smooth affine pure-dimension-one U and abelian A → 5.24 opening/ASAM §A0.1; normalized torsion system → ASAM §A3.2 and ECF §F.4.4; amplitude [1,2] → ECF §§F.3,F.3.0 and EDP §0.6 with its actual dimension hypothesis; Frobenius-compatible free two-term model → ECF §§F.10.2b,F.10.3 and the torsion-free truncation in 5.24; kernel-length identity → 3.22; rational L-value and leading-term reading → 4.23, DWP §0.8 and 1.3(b).

### Filed text and additions

Filed text: 21 sections compared; departures: R02, R03, R06 (the last in the standing Notation).

The comparison includes the standing notation, statuses and ownership citations, not just headings. All references below to filed sections are to board issue 45410. Existing-owner citations are preserved as citations rather than duplicate targets. The sheaf-of-points citation follows its present text to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; that section supplies the group-scheme sheaf, not the abstract-site domain lost in R02. The other seven supplier renumberings cannot be certified without their missing READMEs (R01).

| Filed section | Design location | Comparison |
| --- | --- | --- |
| §1 | 1.1, Conventions and supplier contract | Reworded; fraction data cited to TransferToTheTorus §1.2; original characteristic-zero case retained beside added torsion-free form. |
| §2 | 1.2 | Reworded; native charpolyRev and integral Newton identities cited. |
| §3 | 1.3 | Reworded; lead existence/uniqueness cited to its owner; valuation statements retained. |
| §4 | 1.4 | Reworded; rational-series descent still cited to PDERC §RD.6.24. |
| §5 | 1.5 | Reworded; both classes and the later sign proof retained. |
| §6 | 2.6 | Trace retained; abstract-site domain NOT CARRIED, R02. |
| §7 | 2.7 | Cell, bounds and bridge classes retained; formal-disk chart hypothesis NOT CARRIED, R03. Native route additionally has R04's supplier gap. |
| §8 | 2.8 | Cited: native general fixed-field point theorems, with torus specialization. |
| §9 | 3.9 | Criterion and coordinates retained; abstract-site domain NOT CARRIED, R02. |
| §10 | 3.10(a),(b) | Reworded; no-lift square retained beside added DVR form (c). |
| §11 | 3.11 | Reworded; same cost, exactness and equivariance hypotheses. |
| §12 | 4.12(a)–(d) | Reworded; readiness-based statements retained beside added (e). |
| §13 | 4.13(a) | Reworded; original conditional theorem and T1 status retained beside added (b). |
| §14 | 4.14(a) | Reworded; original hypothesis and T1 status retained beside added (b). |
| §15 | 4.15 | Reworded; three-input theorem, formal status and conditional cell/Euler comparison retained. |
| §16 | 5.16 | Reworded; n=m², z=1+ℓᵐ and degree-1-minus-degree-2 convention retained. |
| §17 | 5.17 | Reworded; all four goodness implications retained. |
| §18 | 5.18 | Reworded; short exact sequence and i≥2 comparison retained. |
| §19 | 5.19 | Reworded; all n, all degrees, local bijectivity and Frobenius compatibility retained. |
| §20 | 5.20(a),(b) | Reworded; original class and implication retained beside added (c). |
| §21 | Provenance, lines 1272–1305 | Moved; manuscript comparisons and printed locators retained, with the additional general-scheme results distinguished. |

## Beyond the filed text

The design adds the torsion-free-ring ghost uniqueness statement 1.1(d), general DVR lengths 3.10(c), the free two-term headline 3.22, unconditional supplier-based forms 4.12(e), 4.13(b), 4.14(b) and 5.20(c), general-scheme rationality/ℓ-independence 4.23, and the open-curve test 5.24. It also adds native-library comparisons and distinguishing Checks. The original conditional statements remain. The added algebra and open-curve derivations are assessed above; R01 affects the new supplier-based unconditional forms, and R05 concerns an added supplier summary. This review added only the DEL74WI source entry to the manifest; the author's two entries are unchanged.

### Source independence and scope

The source comparisons covered the 20 source-citing numbered sections, the manuscript provenance and the general coefficient formula against Deligne. Beyond the sample, the prose of 1.1, 1.2, 1.5, 2.8, 3.9, 3.10, 4.14 and 5.16 was compared with the corresponding code and comments. I found no copied expressive passage, table or collection of examples; shared formulas and standard mathematical names are necessary to state these results. The source is predominantly a modular formal library, whose README supplies no linear chapter plan. Its module headings/imports were read: Layer 3 combines lattice, determinant-square and cell modules; Layer 5 combines test, frame and compact-comparison modules, rather than reproducing a source directory in order. The manuscript contents (printed p. 7) put the entire BSD discussion in §13, not these five layers. Dependencies 3.9→2.6, 3.11→3.10, 4.14→3.9/2.7, 4.15→4.14/1.4 and 5.20→4.14/5.19 explain the substantive build order.

Source independence: 22 passages compared with 3 sources; no copied expressive passage found. Largest share OAI26lib, 20 of 21 external-source citation blocks in the original numbered sections/provenance; its module organisation and the OAI26TCD contents were compared, and the layers have independent mathematical grouping with the dependencies just listed.

Research link: The roadmap supplies the incomplete-L-function and twisted-length inputs for the function-field BSD route in OpenAI (2026), OAI26lib Assembly/BirchSwinnertonDyer and OAI26TCD §13. Its general coefficient Euler product and Frobenius normalization are those of Deligne (1974), §§1.12–1.15, as directly read; the added curve test combines them with the finite-level length identity.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's cells, frames and twisted-length statements and their unrefereed venue. The field is arithmetic algebraic geometry. The general scheme/curve additions use Deligne, Publications mathématiques de l'IHÉS 43 (1974), §§1.12–1.15, verified in the Numdam text. Native algebra, schemes and Tate modules supply the lower rungs.

### Mechanical checks

The dependency check returned exit 0, with no UPWARD or CYCLE line. The section check returned exit 1 with 42 unresolved occurrences of the seven contracts in R01; there was no section cycle, missing Needs line or unsectioned new layer. The exact output follows. The tool's phrase “no roadmap has that name” means no resolvable roadmap section, and is not adopted here as a denial that intake packages exist.

```text
candidate: FunctionFieldLeadingTerms is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1076 edges, 0 problem(s)
```

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:176: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:257: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:320: NeronModelsAndHeights §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:320: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:320: TransferToTheTorus §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:320: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:321: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:379: AbelianDualityOnTori §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:488: AbelianDualityOnTori §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:488: AbelianDualityOnTori §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:488: AbelianDualityOnTori §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:488: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:488: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:514: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:587: AbelianDualityOnTori §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:756: AbelianDualityOnTori §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:756: AbelianDualityOnTori §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:756: AbelianDualityOnTori §2.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:756: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:812: AbelianDualityAndLifting §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:812: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:812: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:813: AbelianDualityOnTori §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:813: AbelianDualityOnTori §2.7: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:846: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:846: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:897: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:899: AbelianDualityOnTori §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:971: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:971: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:971: TransferToTheTorus §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:971: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:972: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1027: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1061: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1099: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1125: AbelianDualityOnTori §2.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1125: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1171: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1172: AbelianDualityOnTori §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1172: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:1172: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 42 finding(s) against 6000cdf600fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Not verifiable

- The seven R01 contracts cannot be read as roadmap sections at the available main/open/board heads. Their intake material is present; no source of the claimed section ids was available. In particular, the proposed native comparisons with the source library's frames, pockets and abelian-scheme convention cannot be certified from those contracts.
- Elaboration is not available in this lane. No `Suggested.lean` is part of this design, so no one-tactic probe, elaborated-type comparison or build-warning count is reported. The source library's closed terms were read, not built, and their full axiom closure was not audited.
- A pull-request author's identity for this board design was not supplied. The mathematical source authorship is explicitly OpenAI, and the scope decision above covers the formal-development material; no authorship match is inferred.
- No source text requested for this review remains unread. The formal library has no linear table of contents in its README; module headings and imports were inspected instead. There are no automatic-check results set aside as false positives.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "7ddbe5aaa0a91d2db06a64d46b26088796072332", "job": "REV-DESIGN-FunctionFieldLeadingTerms", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
