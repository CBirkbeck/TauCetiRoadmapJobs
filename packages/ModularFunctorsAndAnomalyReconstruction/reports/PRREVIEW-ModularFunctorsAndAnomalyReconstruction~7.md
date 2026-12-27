# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at 793ff6f)

**Verdict:** needs changes

**Summary.** Changes are needed for one incorrect duality–Hermitian comparison scalar in §4.3. The previous review's finding is repaired. There are no small corrections or format notes; one question about the weighted torus lifts remains. No scope or licence decision is requested.

## R01 (P1) — The duality–Hermitian comparison uses the norm factor at the wrong label

The formula in §4.3, lines 521–524 of `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/README.md`, gives the wrong compatibility map for allowed choices of the isomorphisms q_i. It says the scalar is the product of “(λ_i μ_i)⁻¹ over marks”. Andersen–Petersen defines σ(i)=λ_(i*)μ(i), so equation (39) instead gives the product of (λ_(i*)μ_i)⁻¹ (AP, proof of Theorem 13.0.1, p. 38, lines 1675–1681; repeated on p. 44). Neither §2.1 nor §4.3 requires λ_i=λ_(i*).

For a concrete witness use the unitary pointed modular category of ℤ/3 with q(a)=exp(2πia²/3), covered by ConcreteFusionCategories §§2.1–2.2. Start with unitary dual identifications and reversal scalars 1, then replace q_1 by 2q_1, leaving q_2 unchanged. Thus λ_1=4, λ_2=1 and μ_1=2, μ_2=1/2, by AP (36) and (46). The sphere with labels (1,1,1) has a one-dimensional state space. Equation (39) gives (1·2)⁻³=1/8, whereas the README gives (4·2)⁻³=1/512. Replace λ_i by λ_(i*) in this formula; a check with a non-self-dual pair of unequal norms would distinguish the two conventions without restricting the permitted q_i.

## Questions for the author

- Which integer lifts relate the S in §5.4 to the normalized categorical S required by §6.1? For the semion, H=2⁻¹ᐟ²[[1,1],[1,−1]] and the forward twist T=diag(1,i) give T⁻¹(HTH⁻¹)⁻¹T⁻¹=κ⁻¹H, with κ=(1+i)/√2. The cited AU v1 §6 writes the underlying mapping-class relation without specifying its integer weights. I verified that relation, but could not identify the lift comparison that removes this phase; the weights and the adapter would settle this question.

## Verified sound

The previous review was checked before the full pass. Its identifiers below refer to that review, not to the new finding above.

| earlier remark | passage at this head | disposition |
|---|---|---|
| R01, surface versus closed pairing | §4.4: “Thus p=d_i”; handle sewing “gives torus pairing D”; closed controls are stated separately | repaired: p=d_i⁻¹p² and Dd_i⁻¹p=D |
| C01, transported boundary Lagrangian | §0.0: “λ_M(Σ)=i_Σ⁻¹(i_Σᶜ(λ(Σᶜ)))” | repaired; on a cylinder this is the other boundary's L, not zero |
| C02, handlebodies and signature | §0.0: “using the intersection form on H₂(W;ℝ)”; Needs includes GeometricTopology §9.1 | repaired; relative cup product and radical quotient are specified |
| C03, field restriction | Conventions: “For ribbon fusion categories over an algebraically closed field of characteristic zero” | repaired; no general-ring Müger-centre equivalence asserted |
| C04, four locators | §0.1 “Remark 2.1”; §1.3 “Definition 3.1 (A and B)”; §2.4 “Definition 5.2.1”; §2.5 “§7.3.1” | repaired; the indicated passages were opened |
| C05, description of addition | Description: “It adds the ModularFunctorsAndAnomalyReconstruction roadmap”; “no longer depends on CotangentLagrangian” | repaired; matches the new folder and its suppliers |
| N01, summation index | §5.4: “Σ_(j,m,r)” | repaired; j no longer conflicts with κ |
| N02, heading | “Statements in `Suggested.lean`” | repaired |
| N03, unused binder | `signedSignature_neg` has no finite-dimensional binder | repaired; the actual elaborated type agrees |
| N04, consumer citation | Scope: “consumes and specializes §§2.2–2.3 and 3.1–3.4” | repaired; matches TuraevViroCentreComparison's open head |

The headline targets are the all-genus category construction (§2.5), weighted graph TQFT and its ordinary descent (§§3.3–3.5), perfect duality and positive/strictly normalized structures under their stated extra hypotheses (§§4.1–4.5), and genus-zero determination over ℂ (§5.5). The following computations test their constituent statements; they are not proofs of the construction theorems.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Conventions: scalar data | semion; Vec with D=1 | Δ+=1+i, Δ−=1−i, product=2=D²; Vec: Δ±=D=κ=1 | correct | none |
| Conventions: excluded inputs | Rep(ℤ/2), sVec | Rep determinant=0; sVec Δ±=1−1=0, not a unit | exclusions effective | none |
| 0.0 inertia/W-form | meridians a,b,a+b; a,a+b,b | q eigenvalues (1,−1/2,−1/2), signature −1; B=−u², signature −1; swapped values +1,+1 | signs agree | none |
| 0.0 cocycle | noncommuting S=[[0,−1],[1,0]], T=[[1,1],[0,1]]; L=span(a) | c(ST,S)+c(S,T)=1+0; c(T,S)+c(S,TS)=0+1; identity cases 0 | cocycle signs agree | none |
| 0.0 transported boundary | Σ×I; full boundary | transport L→L; single-end kernel=0; full-boundary transport=kernel | correct distinction | none |
| 0.0 signature/surgery | GM cyclic triple; +1 unknot | cyclic triple signature=−1=τ; surgery weight=signature([1])=+1 | orientations agree with GM | none |
| 0.1 weighted composition | coincident L; reverse orientation | correction 0, weight s+t; −μ(A,B,C)=μ(C,B,A); reversed form negates both | matches AU and GM | none |
| 0.2 sewing | two points on S² | annulus b₁=1, capped sphere b₁=0; sewn torus b₁=2, seam L rank=1 | seam retained | none |
| 1.1 axioms | empty, one-point, two-point surfaces | empty rank=1; one-point vacuum/nonvacuum ranks=1/0; dual/nondual pair ranks=1/0 | matches MF1–MF5 | none |
| 1.2 quasi-isomorphisms | paired γ=(2,1/2) | γ_iγ_(i*)=1; individual blocks 2 and 1/2 differ from strict value 1 | distinction effective | none |
| 1.3 genus-zero data | pointed ℤ/3; dual-pair vector | dim Hom(1,X₁³)=1; dim Hom(1,X₁²X₂)=0; normalized sewing ζ⊗ζ→ζ | spaces and normalization agree | none |
| 2.1 categorical inputs | semion; product-ring negative control from previous review | semion det S=−2; product-ring det=(−2,0), nonunit | field equivalence no longer applied to product ring | none |
| 2.2 handle states | vacuum sphere; semion torus | g=0: Hom(1,1)=K; g=1: two summands K, rank=2 | matches actual Hom construction | none |
| 2.3 relative surgery | ±1 Kirby-colored unknot | D⁻²κ⁻¹Δ+=D⁻¹; D⁻²κΔ−=D⁻¹ | both stabilizations agree | none |
| 2.4 sewing coupons | q_i→2q_i; zero coupon | h∘dot(2q_i)=2(h∘dot(q_i)); zero coupon evaluates to zero | order/type and linearity agree | none |
| 2.5 coherent construction | f=g; successive weight changes 1,−1 | transition κ⁰id=id; κκ⁻¹=1 | necessary identity tests pass | none |
| 3.1 weighted graph bordisms | two cylinders; empty graph | equal-L correction=0; weights m+n; empty graph evaluation=identity | category checks agree | none |
| 3.2 outgoing correction | g=0,1,2 | D; d_a; D⁻¹d_ad_b; empty product=1 | integer exponent retains negative powers | none |
| 3.3 weighted functor | surgery weight σ; S³ weight 1 | κ^σD^(−m−1)κ^(−σ)F=D^(−m−1)F; Z(S³,1)=κ/D | closed formula consistent | none |
| 3.4 descent | κ=1; semion weights 0,1,8 | ratios 1; semion ratios 1,κ,1 | κ=1 hypothesis needed | none |
| 3.5 ordinary interface | Vec; κ=1 input of rank D | Z(S³)=1 for Vec; general value D⁻¹=τ(S³) | descent retains normalization | none |
| 4.1 perfect surface duality | normalized pair; zero state | p=p²/d forces p=d; handle value Dp/d=D; zero pairing on zero module is perfect | repaired convention consistent | none |
| 4.2 gauge roots | f=(2,1/2), α=(1,1); self-dual f=4, α=1/2 | γ=(1/2,2), product=1; strict γ=1; f=2 would require α²=1/2 over ℚ | root hypothesis substantive | none |
| 4.3 positive sewing weights | semion unitary q | same component √2, different components 1; both positive; κ conjugate(κ)=1 | sewing factors agree with AP (37)–(38) | none |
| 4.3 compatibility scalar | pointed ℤ/3, q₁ scaled by 2; sphere (1,1,1) | λ=(4,1), μ=(2,1/2); source 1/8; README 1/512 | false | R01 |
| 4.4 genus normalization | semion sphere and torus | raw 1,√2; D^(−g) gives 1,1; D^(−4g) gives torus 2^(−3/2) | repaired check agrees | none |
| 4.4 bilinear mark normalization | scalar sewing law d=4,u=2,w=3,s=3 | raw 1/9; inverse mark product contributes 9; corrected 1; direct product would give 1/81 | inverse direction correct | none |
| 4.4 Hermitian mark normalization | λ=1,d=4,dual-invariant u=2 | raw norm factor=1; h=2/√4=1; normalized factor=1 | positive scaling correct | none |
| 4.5 label characters | ℤ/3: χ_a=ζ^a; wrong χ₁=2,χ₂=1/2 | good dual/triple products=1; wrong dual product=1 but triple on X₁³=8 | nonzero-Hom condition excludes wrong model | none |
| 4.5 strict pairing, zero states | paired internal labels; a symplectic self-dual label | internal χ_iχ_(i*)=1; χ_i=−1 cancels reversal −1; zero-space equality 0=0 | conditional character mechanism works | none |
| 5.1 marking coherence | vacuum sphere; once-holed torus | sphere state rank=1; S⁴=T_boundary⁻¹, becoming 1 only after boundary filling | low-complexity and boundary cases retained | none |
| 5.2 curve normalization | pointed vacuum F coefficient | E=1; S₀₀E=S₀i=1/D; contractible curve acts by 1 | genus-zero normalization matches AU | none |
| 5.3 annulus/twist reconstruction | semion C=[[1,1],[1,−1]]; row rescaling u=2 | det C=−2; C⁻¹=C/2; c′Z′=(c/2)(2Z)=cZ | invertibility and gauge direction agree | none |
| 5.4 underlying torus relation | integer matrices S,T above | (ST)³=S²=−I; T⁻¹(STS⁻¹)⁻¹T⁻¹=S | underlying relation holds | none |
| 5.4 weighted torus comparison | normalized semion H; forward twist T | H₀₀=1/√2; right side entry (1−i)/2; ratio κ⁻¹ | integer-lift identification unresolved | author question |
| 5.4 ordered coordinates | source indices i,j,k renamed a,b,r | F̃ lower indices (r,a), upper (b,m); R_(m,r); same contraction as AU Theorem 1.2 | displayed index translation agrees | none |
| 5.5 reconstruction | zero sectors; unit sector; product surfaces | zero-sector isomorphism 0→0; unit map 1→1; tensor identity 1⊗1→1 | no duality or unitarity invoked | none |
| 6.1 dimension/control | Vec; semion g=0,1,2 | Vec 1; semion 2(1/√2)²=1, 2, 2(√2)²=4 | Verlinde checks agree | none |
| signedSignature and negation | Q=x², −x², zero form, zero space | signatures 1,−1,0,0; negation gives −1,1,0,0 | native indices match | none |
| weightedScalar and action | κ=2 in ℚˣ, m=1,n=−1,v=3 | direct action 3; composite 2·(3/2)=3 | signature and proof agree | none |
| handleFactor_zero | g=0, empty index set | D^(1−0)·1=D | already a proved sanity check | none |
| sewingGauge theorems | dual pair and self-dual examples above | dual product 1; strict value 1 | explicit involution/root binders retained | none |
| FusionLabelCharacter.mul | ℤ/3 characters ζ^a and ζ^(2a) | pointwise product ζ^(3a)=1; dual/triple products 1 | genuine categorical Hom predicate retained | none |

Every external roadmap citation in a numbered Needs line was resolved separately. “Main” means the supplied content branch; the two new geometric units were read at this pull request's head. The RT roadmap was read at #6675, head 25ff4f0, which this description explicitly names.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.0 | TauCetiRoadmap.WrappedFukayaCategoriesDictionary §9.4 | main | yes | canonical inertia form and laws; inherited uncertified A.3.2 boundary retained |
| 0.0 | TauCetiRoadmap.AlgebraicTopology §§6.3–6.4 | main | yes | fundamental classes, relative duality and boundary pairing |
| 0.0 | TauCetiRoadmap.GeometricTopology §§1.1, 1.7, 5.2, 9.1 | main | yes | collars, surface intersection, surgery, handlebodies |
| 0.1 | TauCetiRoadmap.GeometricTopology §1.7.3 | PR head | yes | actual marked/rayed groupoid and homology transport |
| 0.2 | TauCetiRoadmap.GeometricTopology §1.7.3 | PR head | yes | blow-up, sewing, nodal maps; Lagrangian theorem owned here |
| 0.2 | TauCetiRoadmap.AlgebraicTopology §§6.3–6.4 | main | yes | fundamental classes and duality |
| 1.2 | TauCetiRoadmap.GeometricTopology §1.7.3 | PR head | yes | boundary/point geometry for adapters |
| 1.3 | TauCetiRoadmap.GeometricTopology §9.3.8 | PR head | yes | full marked complex and relations |
| 2.1 | TauCetiRoadmap.PivotalSpherical §§2.1, 3.1–3.4, 8.2–8.3, 10.1 | main | yes | traces, split pairings, pointed structures, spherical-to-ribbon converse |
| 2.1 | TauCetiRoadmap.BraidedFusionAndModularData §§1.1, 2.1, 3.3 | main | yes | categorical S, Gauss identities, field-case nondegeneracy |
| 2.1 | TauCetiRoadmap.DiagrammaticCoherence §§7.1, 8.1–8.2 | main | yes | ribbon evaluation and dual comparisons |
| 2.2 | TauCetiRoadmap.GeometricTopology §§1.7.3, 9.1 | PR head/main | yes | marked boundaries and standard handlebodies |
| 2.2 | TauCetiRoadmap.PivotalSpherical §3.3 | main | yes | complete split family and finite projective Hom input |
| 2.3 | TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §§0.1–0.2, 1.1, 2.1 | #6675 | yes | link-level relative surgery; coupon and general-ring extension explicitly constructed here |
| 2.3 | TauCetiRoadmap.DiagrammaticCoherence §§7.1, 8.1–8.2 | main | yes | typed colored coupons, ribbon evaluation and closure |
| 2.3 | TauCetiRoadmap.GeometricTopology §§1.1, 9.1 | main | yes | collars and handlebodies |
| 2.4 | TauCetiRoadmap.GeometricTopology §§1.7.3, 9.3.8 | PR head | yes | sewing geometry and marking transitions |
| 3.1 | TauCetiRoadmap.DiagrammaticCoherence §7.1 | main | yes | colored framed graphs with coupons |
| 3.2 | TauCetiRoadmap.PivotalSpherical §§3.1–3.3 | main | yes | categorical perfect pairings and split decompositions |
| 3.2 | TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §2.1 | #6675 | yes | weight-zero relative invariant, extended by §2.3 here |
| 3.3 | TauCetiRoadmap.ReshetikhinTuraevSurgeryInvariants §2.1 | #6675 | yes | κ=Δ+/D and surgery coefficient D^(−m−1)κ^(−σ) |
| 4.1 | TauCetiRoadmap.PivotalSpherical §§3.1–3.3 | main | yes | perfect categorical handle pairings |
| 5.1 | TauCetiRoadmap.GeometricTopology §§1.7.3, 9.3.8 | PR head | yes | marked surfaces, full simply connected marking complex |
| 5.2 | TauCetiRoadmap.GeometricTopology §§1.7.3, 1.7.2 | PR head/main | yes | marked isotopies and curve/twist geometry |
| 5.3 | TauCetiRoadmap.GeometricTopology §1.7.2 | main | yes | Dehn twists and conjugacy |
| 5.4 | TauCetiRoadmap.GeometricTopology §9.3.8 | PR head | yes | underlying S/B/F moves and boundary-twist relation |
| 6.1 | TauCetiRoadmap.BraidedFusionAndModularData §2.2 | main | yes | categorical Verlinde at the stated field hypotheses |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | main | yes | actual pointed braided category, twist and S matrix |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | main | yes | pointed category over a commutative ring |

- Source coverage: all 15 seeded sections, their stated locators and hypotheses, plus 5 additional passages (§§0.2, 1.1, 1.3, 2.4, 4.2), compared with the 4 cached source versions; R01 is the newly false scalar.
- Library evidence: `sigPos`, `sigNeg`, `sigPos_neg`, `sigNeg_neg` in `Mathlib/LinearAlgebra/QuadraticForm/Signature.lean:65,98,116,118`; `groupCohomology.IsCocycle₂` in `Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean:500`; `TauCeti.SymplecticForm.IsLagrangian` in `TauCeti/Geometry/Symplectic/Lagrangian/Basic.lean:138`.
- Supplier coverage: 29 external Needs citations resolved, 8 closest roadmap scopes read, and the board-package/object search checked; no duplicate owner of the Walker construction found.
- Automatic checks: all worker checks passed, including the targeted build, dependency check, section check and supplier-gap check; independent dependency/section reruns also passed; outside-folder diff empty after the authorized exclusions.
- Lean: original file and a copy with `#check @name` for all 11 declarations elaborated without diagnostics; 0 lost binders, 0 admitted declarations, 5 proved theorems; four already use one `simp` invocation and are explicitly identified as sanity checks.
- Record/core: new folder, no base layers removed; no existing unit fingerprint changed; `metadata.toml` has `core = true`; title and description correctly identify the addition, supplier and ownership direction.
- Filed text: none found.

Dependency-check output: `depcheck: 174 roadmaps, 1010 edges, 0 problem(s)`.

Section-check output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0)`; `sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The pinned Lagrangian predicate is literally `ω.orthogonal L = L` on real submodules: it contains no surface, marking or sewing data. The signature indices exist on all modules, with the library's infinite-dimensional fallback; §0.0 uses them only on finite-dimensional geometric forms. Searches by the geometric objects, alongside the opened library near-matches, found no marked-surface modular-functor or weighted graph-bordism carrier at these pins. The module docstring correctly leaves the headline constructions unstated rather than substituting its scalar identities. There is no sorried theorem requiring a one-tactic padding probe.

Downstream use: modular functor with duality/unitarity (§§2.5, 4.1–4.5), 9 clauses: actual split ribbon input → Conventions/2.1; surface category → 0.1 and GeometricTopology §1.7.3; states → 2.2; surgery evaluation → 2.3; sewing → 0.2/2.4; coherent functor and axioms → 2.5/1.1; perfect pairing → 4.1; positive Hermitian structure and comparison → 4.3 (R01); strict normalization with roots/character → 4.2/4.4/4.5. Its geometric functor carrier is absent at the pins.

Downstream use: weighted RT functor and ordinary graph interface (§§3.3–3.5), 7 clauses: actual weighted cobordisms → 0.0/3.1; boundary modules → 2.2/2.5; coupon surgery → 2.3 with ReshetikhinTuraevSurgeryInvariants §§1.1, 2.1; outgoing factor → 3.2; composition and closed value → 3.3; κ=1 descent → 3.4; same sewing/interface for the centre consumer → 3.5. The bordism/functor carriers are absent at the pins.

Downstream use: genus-zero natural-equivalence determination (§5.5), 7 clauses: ℂ coefficients → Layer 5 standing hypothesis; arbitrary modular functor without duality → 1.1; genus-zero actions and F maps → 1.3; decomposition coherence → 5.1 with GeometricTopology §9.3.8; normalized curve operators and twists → 5.2/5.3; punctured-torus maps → 5.4 (lift question above); sewing-preserving monoidal equivalence → 1.2/5.5. A scalar-only Lean statement would omit these objects, so none is substituted.

Overlap check: read TuraevViroCentreComparison (#6718), ReshetikhinTuraevSurgeryInvariants (#6675), GradedCentresAndHQFTComparison (#6725), TuraevViroStateSum (#6681), TopologicalQuantumFieldTheories (#7151), DiagrammaticCoherence, GaugeQuiltFieldTheory and InstantonFloerTheory. RT owns link surgery; DiagrammaticCoherence owns ribbon evaluation; this roadmap owns the weighted modular-category graph functor, specialized by the centre/graded comparisons. TV state sums, general unweighted Bord_n, gauge quilts and instanton Floer theory have separate constructions. The board's quantum coherent-state terminology denotes different objects. No competing owner or reversed supply found.

Source independence: 20 passages compared with 4 sources; no copied prose or reused figures/tables found. Largest share AP, 16 of 35 source-labelled paragraph citations. AP's section sequence was compared with the layers: independent. The state/relative-surgery prerequisites force §§2.2–2.4 before §2.5, and the weighted extension and genus-zero reconstruction have separate mathematical dependencies; the latter comes from AU/BK rather than AP's subsequent quantum-group examples.

Research link: AP constructs modular functors from modular tensor categories and develops duality/unitarity; AU uses genus-zero determination to compare conformal-field-theory and Reshetikhin–Turaev modular functors. These are research results in quantum topology, with BK's marking coherence and GM's central-extension geometry as inputs (AP Introduction; AU Introduction, pp. 1–5).

Scope: mainstream mathematics — AP, Travaux Mathématiques 25 (2017), verified in Aarhus's publication record; AU, Quantum Topology 3 (2012), EMS; BK, Transformation Groups 5 (2000), Bakalov's publication list; GM, Forum Mathematicum 25 (2013), arXiv journal reference. The targets concern topology and tensor categories.

Scope evidence: the four works are by Andersen–Petersen, Andersen–Ueno, Bakalov–Kirillov and Gilmer–Masbaum; none matches contribution author Jin-Cheng Guu (`jcguu95`), and no central notion is attributed to his own manuscript. AU's Introduction identifies the conformal-field-theory/RT comparison served by reconstruction. The lowest layer starts at native quadratic forms and linear Lagrangians, adding surface homology and weighted geometry through named topology suppliers. Venue records: [AP](https://pure.au.dk/portal/da/publications/construction-of-modular-functors-from-modular-tensor-categories/), [AU](https://ems.press/journals/qt/articles/2743), [BK](https://sites.google.com/a/ncsu.edu/bakalov/papers), [GM](https://arxiv.org/abs/0912.4706).

## Filed text

Filed text: none found.

## Not verifiable

- EGNO §8.27.9, cited only for motivation: the sources service reached the AMS DOI landing page but received HTTP 403; its text was not verified.
- Kashiwara–Schapira Theorem A.3.2 remains the supplier's explicitly uncertified source boundary; it was not represented as newly verified.
- Turaev's full extended-TQFT proofs and Walker's unpublished §5 were not independently read; the available AP review and AU's explicit referral were checked, together with the separate construction/coherence targets here.
- The optional published-AU comparison could not be fetched through the sources service from EMS; the cited arXiv v1 was read. The weighted-lift question above remains unresolved.

## Source issues

- **Error** in AP at equation (49), printed p. 40, compared with (37), p. 38: the source says unscaled same-component Hermitian sewing contributes D⁴; it should be D in the convention of (37); affects a stated result.
- **Error** in AP at equations (51)–(54), printed p. 41: the source says multiply the pairings by its displayed mark-root products; it should use inverse products to cancel the stated sewing weights; affects a stated result.
- **Misprint** in AU at §4, printed p. 14, definition of the complementary marked surface: the source says the second tangent-direction set is V′ but then uses V″; it should name that set V″; affects nothing.
- **Misprint** in AU at §6, printed p. 19, composition identity before (the subsequent) S(λ) comparison: the source says a map between different Lagrangian objects equals a differently typed composite; it should type the endomorphism and place the identity change of Lagrangian after S; affects the proof.

## For the human reviewers

- none
