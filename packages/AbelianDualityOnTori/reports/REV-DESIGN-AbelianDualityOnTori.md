<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48211#issuecomment-8137904066 -->
Review (codex) of 3fefabe

Verdict: needs_changes

**Source independence:** 19 passages compared with 5 sources, no copied expression found; largest share OAI26lib, 68 of 88 locator groups; formal-library module arrangement compared, independent; MilneADT and Suz20 contents also compared.

**Research link:** The calibrated torus pairing is a formal-library input to the OpenAI (2026) function-field BSD route (OAI26lib Spec/Away/Assembly and OAI26TCD §13.2.1). Its classical context is Milne's arithmetic duality (2006, II §5) and Suzuki's curve/Néron-model duality (2020, Theorem 3.1.3 and Proposition 3.2.1); these are context, not identifications of the pocket theorem.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib statements and their role in new proofs. The subject is arithmetic geometry; the cited formal definitions and closed terms were read. Classical context is Suzuki, Nagoya Mathematical Journal 240 (2020), and Milne, Academic Press (1986)/BookSurge (2006). Native sites, characters and abelian schemes provide the lower interfaces.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Four foundational imports have no available supplier sections.

   An implementer cannot resolve the objects and theorems on which almost every layer depends. In `packages/AbelianDualityOnTori/design/README.md`, lines 1159–1185 say that CrystalsAndSyntomicWindowsPartVI §1.1, CrystalsAndSyntomicWindows §1.1, NeronModelsAndHeights §1.1 and AbelianDualityAndLifting §§1.1, 2.3, 2.4 and 3.6 supply the listed contracts. None has a README on the supplied main checkout or at an available open roadmap head. Their board folders contain filed targets and `target.md`, but no design README or package README. For example, `packages/AbelianDualityAndLifting/target.md`, lines 63–66, proposes the numbering; it is not the cited §3.6 stating and sourcing bends, row extensions and the two extension criteria. `design/plan.json`, lines 942–974, nevertheless treats these as suppliers; its four planned additions cover only EtaleCohomologyFoundations and ArithmeticGaloisDuality.

   Keep the filed ownership, but resolve these contracts against actual earlier supplier roadmaps before this design is accepted. Each imported clause needs an available section with the claimed statement and generality, or an explicitly planned, owned replacement permitted by the design rules. Merely changing their descriptions to “planned” would not supply the prerequisites. This finding does not ask this design to write the four declared additions now, and does not claim that the four family targets do not exist.

2. **F02** (P2) The torsion and cokernel clauses require additive maps f and g.

   The conclusions in §2.6(b), lines 452–455, are false for the functions the text currently permits. Set K = X = Y = ℤ/3, n = 3, and d(x)(y) = xy/3 modulo ℤ. Then Splits(d) holds. Let f interchange 0 and 1 and fix 2: its image is exactly X[3], but the required equation at c = 0, y = 1 forces frac₃(q(0)(1)) = 1/3, whereas additivity of q forces the left side to be 0. Independently, let X = Y = ℤ/4, n = 4, use the perfect pairing xy/4, and take a bijection g : ℤ/4 → (ℤ/2)² sending 0 to 0. It is onto with zero fibre 4X = {0}, but the proposed additive isomorphism would identify a group of exponent 2 with Hom(Y[4], ℚ/ℤ), which has exponent 4.

   Say explicitly that f and g are additive, including in the corresponding plan target. OAI26lib, `CompactSupportDuality/Splits.lean`, original lines 39–41 and 58–60, has precisely these additive binders (extraction lines 43–45 and 62–64). With f = id on ℤ/3 the first example gives q(c)(y) = cy modulo 3; with additive g = id on ℤ/4 the second gives the usual character isomorphism. Retain the nonadditive examples as negative controls. This repairs a mathematical omission also present in the filed §6(b), rather than silently treating the filed wording as correct.

3. **F03** (P2) The PID vanishing clause drops the filed locally noetherian base rings.

   The field restriction in §1.5(c), lines 345–347, excludes instances the filed statement requires. In the filed text, board issue 45408, §5(c), K is any commutative ring with Spec K locally noetherian; the design instead says “every field K”. For R = K = ℤ and the identity map, the filed clause gives H¹(Spec ℤ, 𝔾_m) = Pic(ℤ) = 0, while the design's second clause does not apply. The source agrees with the filed range: OAI26lib, `CompactSupportDuality/Trace.lean`, `gm_vanish`, original lines 32–34, assumes CommRing k and IsLocallyNoetherian (Spec k), not Field k.

   Restore “every commutative ring K with Spec K locally noetherian”. The existing Hilbert 90/Pic route proves that form without alteration, including the identity-map example. Record this as the correction to the assertion that §5 was carried unchanged.

4. **F04** (P2) The overview omits the surjectivity hypothesis for higher-cohomology vanishing.

   The third headline, README lines 25–28, promises absence of ℓ-torsion in HCⁱ(A) for i ≥ 3 solely from a calibrated trace and a dual pair. The actual target §3.12(c), lines 805–809, and its added clause (d), require the pairing to be onto for that conclusion. This condition is also explicit in OAI26lib, `CompactSupportDuality/Away.lean`, `step`, original lines 175–180, and `CompactSupportDuality/Watch.lean`, `Test`, original lines 34–36. The route's degree-three argument uses surjectivity to deduce y = 0 from annihilation by every value of cap; without it that inference is unavailable.

   Replace that part of the headline with “the pairing satisfies the lock at ℓ; if it is onto, HCⁱ(A) has no nonzero element killed by ℓ for i ≥ 3”. This preserves the intended assembly: first obtain onto-ness from all prime locks, then apply the prime tests. A single lock does not imply onto-ness: with X = 0, Y = ℤ/3 and ℓ = 2 the lock holds, since multiplication by 2 is invertible on Y, but d has image 0 in a character group of order 3.

5. **F05** (P2) The cited procyclic section supplies H¹, not the higher vanishing used in the two-column argument.

   The planned ArithmeticGaloisDuality §R02.4.9 route, README lines 1084–1088, attributes invariants, coinvariants and vanishing above degree one to §R02.2.3a. At `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 1086–1093, that section imports only H¹ ≅ coinvariants from PadicPeriodRings §0.1. It does not state higher vanishing. Without this additional input, the spectral sequence need not have the two columns asserted here or in the planned §R02.4.10 at lines 1103–1105.

   Cite the existing pinned theorem `TauCeti.zHat.cohomologicalDimension_eq_one`, in `TauCeti/Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean`, line 206, for the higher vanishing, retaining §R02.2.3a for H¹. The same file, line 177, states degree-two vanishing for every discrete continuous torsion module, with the discrete topology, continuous action and torsion assumptions explicit. Add this input to the two planned routes and their plan descriptions. For the trivial module ℤ/2 the required values are H⁰ = H¹ = ℤ/2 and H² = 0; the cited roadmap section alone supplies only the middle equality.

6. **F06** (P2) Bare family section numbers hide supplier edges from the dependency checks.

   The Needs lines at README lines 158, 275, 361, 405, 536, 670, 716 and 859–860 use forms such as “CrystalsAndSyntomicWindowsPartVI 1.1” and “AbelianDualityAndLifting 3.6”; the Dependencies paragraphs repeat them. These are not the signed cross-roadmap citations the scheduler reads. This problem remains even after the missing supplier sections in R01 become available: for example, the 1.1 in the first citation is also this roadmap's own §1.1, so the prerequisite can be lost or read as internal. By contrast, the plan writes `roadmap:CrystalsAndSyntomicWindowsPartVI §1.1` at line 28.

   Use the full roadmap name followed by § or §§ on every Needs and Dependencies citation: for example, `CrystalsAndSyntomicWindowsPartVI §1.1` and `AbelianDualityAndLifting §§1.1, 2.3 and 3.6`. The zero-problem gate outputs below do not establish the validity of these presently unparsed imports. This is a supplier-edge correction, not a request to change headings or layout.

7. **F07** (P2) The planned earlier trace supplier refers back to this consumer's algebra.

   The planned ArithmeticGaloisDuality §R02.4.10 route at README lines 1124–1128 invokes “the algebra of 3.11 (a)” and its cocycle computation. ArithmeticGaloisDuality is an earlier supplier, while §3.11's general-statement paragraph, lines 739–745, presents its trace clauses as cases of this very addition. The planned supplier therefore cannot use this roadmap's §3.11(a) as a prerequisite, even though the algebra itself is correct. A statement of the mathematical calculation inside the supplier is needed to keep supply in one direction.

   Make the planned supplier route self-contained at this point: include the two identities δ_h(z) = −n·t and n·w(t) = deg(z), under the stated fibre convention, and derive the trace formula there. Alternatively plan the general algebraic result with an earlier owner and have both sections cite it. The local clause §3.11(a) may remain as its specialization. This is a correction to the planned route, not a demand to write a supplier unit during the design stage.

**Summary.** The design needs changes: four foundational supplier contracts have no available roadmap sections, the character-lifting clause omits additivity, and the PID clause loses filed generality. The overview also overstates the away-from-characteristic theorem, and three dependency problems need repair. There are seven findings, two small corrections and no format notes; the four declared supplier additions are legitimate design-stage plans, not undelivered gaps.

## C01 — Two additions currently expect the identifier EtaleCohomologyFoundations F.9.

README lines 1052–1058 plan F.9 for the compact-support fibre. Open pull request 8224 has `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 856, headed “F.9 Gerbes neutralised along a closed subscheme”, a different construction. The second to merge renumbers its addition and its citations. This is an identifier collision, not a dependency on that gerbe theorem; the design's report already anticipates the collision.

## C02 — The provenance pointer to TwistedBundlesAndHermitianPencils uses obsolete numbering.

README line 919 calls its curve input “section 2 (a)”. At pull request 7673's head, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, lines 355–376, the unit is §2.1, “Curves”; clause (a) is the trace isomorphism and clause (d) cites SchemeAndStackFoundations §2.16 for vanishing of H²(𝔾_m). Replace the historical pointer with the current section and appropriate clause. This is provenance, not a prerequisite of the replacement proof in §2.14.

## Verified sound

The review covered all 14 numbered sections, all 33 plan targets, their Checks and proof routes, the four planned supplier additions, and the 12 numbered sections of the filed text. There was no previous review or maintainer note to adjudicate. No computational algorithm, source passage reproduced as prose, sorry'd data, set_option, machine path or unauthorized supplier edit was found in the design. The source-service fetches used the existing manifest keys; the author's manifest entries are unchanged.

The roadmap's headline statements are the duality class (a definition here, with the instance assigned to Part II), existence and richness of a calibrated trace, the away-from-p lock and conditional higher-cohomology test, and compact-support comparison/top-degree duality. Character-lock assembly in §2.6(d) is also a substantive end theorem. There is no Suggested.lean at this design stage, so there are no admitted declarations to probe for padding, no imports or section binders to elaborate, and no package-stage omission finding. Assembly is expressible using the pinned additive-group and character carriers with simple definitions of Splits and Lock; it should be considered when the package acceptance test is written. Pockets, frames and compatible biextension pairings still need the resolved interfaces of R01; a native abelian-scheme carrier by itself is not those interfaces.

### Computed adversarial checks

These computations test signs, hypotheses and plausible wrong objects; they are not claims that finite examples prove the general theorems. “Holds” below concerns the stated mathematics on the displayed instance, independently of the unresolved implementation contracts.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, ends | Global unit T³; local pair (T²,T) | Global order sum 3−3=0; local sum 2+1=3. Replacing the infinity embedding by the zero embedding gives 3+3=6 | The reciprocal embedding is essential | None |
| Conventions, Frobenius | p=2, β³=β+1 in 𝔽₈ | Geometric φ(β)=β⁴=β²+β; arithmetic sends β to β². Both give order 1 on βT | Distinguishes inverse Frobenius | None |
| Conventions, fibre | Zero map ℤ[0]→ℤ[0] | Fibre H⁰=ℤ, H¹=ℤ; δ(1)=−[(0,1)], not +[(0,1)] | Sign agrees with source | None |
| 1.1, compact complex/endPair | Zero pocket; pair (T²,T⁻²) | All cohomology of the zero pocket is 0; (T²,T⁻²) is a global restriction, so boundary 0. Pair (T²,T²) has no global preimage | Exact-sequence definition distinguishes local from global units | R01 for supplier |
| 1.2(a),(b), lisse and specialization | Constant ℤ/3; j_!(ℤ/3) at the origin of 𝔸¹; multiplication by 3 on ℤ/9 | Constant stalk map is id on 3 elements; extension-by-zero gives 0→ℤ/3, image size 1 rather than 3; kernel {0,3,6} has size 3 at every point | Both directions and the kernel example behave as claimed | None |
| 1.2(c),(d), lifting | Strictly henselian local S; finite étale cover S ⊔ S; specified lift from nonempty strictly local T | There are 2 unrestricted sections, exactly 1 agreeing with the specified lift. Generic-point open immersion of a nonfield DVR has 0 sections over S | Properness and the specified lift have distinct roles | None |
| 1.3, tame coefficients | n=1, n=0, n=p on 𝔾_m; n prime to p on an abelian scheme of dimension g | For n=1 kernel=0 and multiplication=id; n=0 has image {1}, not all units; T is not a p-th power in 𝔽_p(T)^sep. Prime-to-p kernel rank n^(2g), equal to 1 at g=0 | No good-prime shortcut: the p-case is explicitly outside tameness | None |
| 1.4, top class and twist | p=7, ℓ=3, F=ℤ/3; p=2, ℓ=3, F=ℤ/3 | Geometric top group ℤ/3(−1); coinvariants are ℤ/3/(1−7)=ℤ/3 versus ℤ/3/(1−2)=0. Hom(F,μ₃) has respectively 3 and 1 elements | The twist is necessary | None |
| 1.5(a),(b), orders/PID | T⁻²+T; cT⁴ | Orders of first: −2 and −1, sum −3, so it is not a unit; orders of second: 4 and −4, sum 0 | Order formula is applied only to units when degree zero is claimed | None |
| 1.5(c), base generality | R=K=ℤ, identity map; R a field | Pic(ℤ)=0=H¹(Spec ℤ,𝔾_m); Pic(R)=0 for a field too. First instance satisfies filed hypotheses but not design's base-field restriction | Filed case missing | R03 |
| 1.13, comparison | Constant ℤ/3 on the torus, degree zero; henselian field versus completion | Kernel of diagonal ℤ/3→(ℤ/3)² is 0; H⁰_c of the connected nonproper curve is 0. Henselian field is countable and completion uncountable, so they are not equal fields even though their finite separable extensions correspond | Comparison uses Galois equivalence, not equality of fields | None |
| 2.6(a), characters | ℤ/3×ℤ/3; ℤ/8; nonabelian S₃ as excluded input | Character counts 3²=9 and 8; S₃ has only 2 one-dimensional characters versus 6 elements. frac₁₂(3)=1/4=frac₄(1) | Abelian and nonzero-modulus hypotheses matter | None |
| 2.6(b), divisibility within kernel | Projection (ℚ/ℤ)⊕ℚ→ℚ/ℤ; quotient ℚ→ℚ/ℤ | First kernel ℚ: 1=3·(1/3) inside kernel. Second kernel ℤ: 1 has no third inside kernel, although map is onto | Splits is stronger than surjectivity | None |
| 2.6(b), torsion lifting | Perfect pairing on ℤ/3, f swapping 0 and 1 | Required value at (0,1) is 1/3; additive q gives 0 | Counterexample | R02 |
| 2.6(b), cokernel | Perfect pairing on ℤ/4; g a zero-preserving bijection to (ℤ/2)²; n=4 | ker g={0}=4X; exponents of proposed isomorphic groups are 2 and 4 | Counterexample | R02 |
| 2.6(c),(d), locks and assembly | Y=0, X=ℚ or ℤ; X=0,Y=ℤ/3 at ℓ=2 | For Y=0 a prime lock is surjectivity of multiplication on X: true for ℚ, false for ℤ at 2 since 1 has no half. For X=0,Y=ℤ/3 the 2-lock is true but image(d) has size 1 versus 3 | All-prime assembly and finite generation cannot be replaced by one lock | R04 concerns the overview |
| 2.7, torsion and additivity | μ₅ over characteristic 2; μ₂ over reduced characteristic 2; square-zero test ring | Multiplication by 2 on H³_c(μ₅)=ℤ/5 is an isomorphism; reduced μ₂ has 1 element, but (1+ε)²=1 in 𝔽₂[ε]/ε² with 1+ε≠1 | Reducedness in the Check is real; no extension to nonreduced test schemes | None |
| 2.7(d), pulling | Constant nonzero stalk ℤ/3 and restriction id versus zero | Identity stalk map has image size 3; zero has image size 1. A local map from a pulling pocket is forced by its global map | The zero arrow fails pulling | None |
| 2.8(a)–(d), extensions | Split extension; 0→ℤ —3→ ℤ→ℤ/3→0 | Split boundary=0. Taking 3-torsion gives 0→0→0→ℤ/3, whose last image has size 1 instead of 3 | Onto multiplication on the first term is necessary | None |
| 2.8(e), torsion and prime detection | ℤ/6 and ℚ | In ℤ/6, 3 has order 2 and 2 has order 3; ℚ has no nonzero prime-torsion but ℚ≠0 | The torsion hypothesis in the final assertion is necessary | None |
| 2.14, top-class theorem | Constant ℤ/3 over 𝔽₂; μ₃ over 𝔽₂; zero sheaf | Orders of H³_c: 1, 3, 1 respectively; corresponding Hom sets into μ₃ have 1, 3, 1 elements. On the geometric affine torus H²(μ₃)=0, versus ℤ/3 on ℙ¹ | Affineness, twist and connectedness used correctly | R05 for the higher-vanishing input |
| 3.9, duality class | A=D=0; calibration at global T with n=3 | HCⁱ(0)=0 and Hom(0,ℚ/ℤ)=0, so d=0 is onto with divisible kernel 0. Global order sum gives tr(0)=0; erroneous subtraction gives 2/3 | Class is not an assertion of its own instance; sign control works | R01 for dual-pair/frame contracts |
| 3.10(a)–(c), extension pairing | y=0; Baer sum E+(−E) | Split boundary δ=0 gives cap(x)(0)=0; δ_E+δ_(−E)=0, consistent with addition of parameters | Pairing has the expected linearity | None |
| 3.10(d), richness | X=ℤ/9, f(1)=1/9; X=(ℤ/3)² | First has 9 distinct values and identifies X with ℤ/9; second has only values killed by 3 and cannot contain 1/9 | Cardinality alone does not give the cyclic identification | None |
| 3.10(e), tests | Identity watch; compositions with zero groups | Identity high map has kernel 0; for the zero groups every lock and every conditional high test is true | Watch requires surjectivity before asserting injectivity | R04 |
| 3.11(a), trace sign | Cocycle relation with n=3 and deg(z)=1 | δ_h(z)=−3t and w(δ_h(z))=−1 give 3w(t)=1, hence tr(cup₃(x))=1/3; reversing one boundary sign gives −1/3 | Correct sign, independent of an invariant-map identification | R07 concerns ownership of this calculation |
| 3.11(b)–(e), calibration/richness | u=(T²,1), n=3; u=(T,T⁻¹); u=(T,1), n=1 | Trace values 2/3, 0, 0; cup₃ is killed by 3, and for richness u=(T,1), n=3 gives 1/3 | The n=1 case is harmless; degree-one local unit gives nontrivial tests | None |
| 3.12(a),(b), realization | Constant étale ℤ/3 into 𝔾_m over 𝔽₂ versus 𝔽₇ | Both sheaf maps and group homomorphisms are counted by μ₃: respectively 1 and 3 maps | Yoneda comparison and torsion realization agree | None |
| 3.12(c),(d), away step | Zero dual pair; ℓ=p on 𝔾_m as excluded control | Zero pair has lock true and HCⁱ=0; at ℓ=p the Kummer map misses T, so the prime-to-p proof cannot run | Conditional exported statement matches source | R04 |
| Planned F.0.A3 and F.9 | Constant ℤ/3; proper X with no missing points | Specialization id has rank 3; for r=0 the local direct sum is 0 and fibre(RΓ(X,F)→0)=RΓ(X,F)=RΓ_c(X,F) | Stated generality survives degenerate input | C01 only changes an expected id |
| Planned R02.4.9 and R02.4.10 | ℓ=1; missing-point degrees 2 and 3 | ℤ/1 and μ₁ give order 1 and zero cohomology. Local orders −1 and 1 give total degree −2+3=1, hence calibrated value 1/n | The gcd-one richness condition permits nonrational missing points | R05, R07 |

### Sources and locators

All 14 seeded targets were checked against the cached text and, for the formal library, the original files at commit 25d68c0. Sixty-one distinct source files were available. The author's design report said that most provenance locators beyond Splits, Trace and the assembly terms had not been reread; their named definition/theorem ranges were included in this review. The following table records the source support and limits, rather than treating a file's existence as verification. Paths abbreviated CSC, CSD and SC mean the three FunctionFieldBSD subdirectories named in the README's Provenance section; TR means NumberTheory/Transcendence. Numbers below are original source line numbers, not extraction offsets.

| Target | Source text opened | Hypotheses and result of comparison |
| --- | --- | --- |
| 1.1 | OAI26lib SC/Pocket 29–95, Cospan 42, AGp 24–98, Selmer 40,56, Condition 23–25, Frame 29–74, FrameAPI 78–121; LaurentSeries/Defs 34,53,74,150–151,204–206; TR/Geo/Cx/Fiber 134–140,341–343 | Pocket terms, fibre differential, end maps, geometric coefficients and negative connecting sign agree. This does not establish the absent native supplier contracts of R01. |
| 1.2 | OAI26lib CSC/Lisse 20–34, LisseGen 24–76, Strict 46,61,81, Tame 43–99; TR/Deep/Et/Gen 30 and Deep/Lisse/CellEtLisse 37–152; Stacks 59.75, especially 0GJ5, 0GJ7, 0GKC | Strict lifting retains properness/étaleness and nonempty local centers. Stacks 59.75.5 supports the weaker finite-irreducible-components hypothesis of the planned addition. Lemma 59.75.6 uses a Noetherian coefficient ring for finite-type module stalks; the README's literal finite-set stalk version also follows from the set criterion and constant module operations. |
| 1.3 | OAI26lib CSC/Pulling 19, Top 28–46, TameTheory 37; ASM 174–176 | Three tameness fields and coprimality match; the assembly term is closed as recorded. General abelian-scheme clause (e) has its separate ASAM §A3.2 route. |
| 1.4 | OAI26lib CSC/Top 46–72, TopProof 141–157, Coinv 16–28, Sea 33–34,56–57, CoinvTheory 86–105; ASM 272–287 | The five Top fields, full geometric Laurent fields in the coinvariants class, naturality, and the explicitly listed source class arguments agree. No claim that TopProof has no class arguments was made. |
| 1.5 | OAI26lib SC/Units 22–80, CSD/High 16,22, Pic 45, Trace 32 | Orders and PID route agree. Trace's base is a commutative ring with locally noetherian spectrum: R03. |
| 1.13 | MilneADT II §2, pp. 165–167, Proposition 2.3(d), Lemma 2.4; ECF localization and lower-shriek sections; DVF §4.1 | Milne uses henselian fraction fields and the finite-field setting. The design explicitly supplies its own route for an arbitrary field and restricts its lower-shriek comparison to torsion coefficients. Completion uses separable-extension equivalence, not equality of fields. |
| 2.6 | OAI26lib CSD/Circ 14–135, Splits 18–58, Lock 18–98 | Source has abelian groups, nonzero moduli, additive f and g, finite generation for detection and assembly. The latter hypotheses are retained; f and g are R02. |
| 2.7 | OAI26lib CSD/Kernel 15,66,71, Torsion 12,52,66,71, Tame 17,23,28, TameExact 16,20,24, Pulling 57; SC/PocketAdd 26,82,132,151; CSC/PullingAPI 24–54, Arrow 17,29 | Kernels, torsion exactness, additivity for fixed base maps and the pulling universal property agree. |
| 2.8 | OAI26lib CSD/Extension 15,24,28, HC 19–69, Sections 18,51, End 17–147, ShortExact 18,32,45, ExactFour 16–108, High 30,45,56; SC/AGpAPI 67,72; TR/MixedTate/AV/Motive 76, ExtLift 36,63 | Onto-ness over local rings, naturality, the split short sequences and the conditional torsion argument agree. RationalEt remains a hypothesis in the filed clause. |
| 2.14 | MilneADT II Theorem 3.1 and Corollary 3.3, printed p. 177; ECF §§0.11, F.3, F.3.0 | Supports finite prime-to-characteristic duality; the composite-modulus addition assumes locally free stalks for the stated duality route. The Frobenius computation additionally needs R05. |
| 3.9 | OAI26lib CSD/Spec 40–64, Duality 110,121,137,150; TR/PeriodRelations/PadicHeights/IntegralFrame 127–147; Biextensions/Pic 21,27; ASM 295–311 | Calibration, compatible pairing, Splits and the good-frame argument match. Source AbVar is projective; this is explicit in Conventions. Fourteen class arguments of the duality instance are visible in the source. |
| 3.10 | OAI26lib CSD/Pair 32–99, Rich 18,24,40, Watch 20–38; Biextensions/Skein 34,78 | Bend direction, addition of rows, unique compatible pairing, cyclic-richness criterion and conditional high component of Watch agree. |
| 3.11 | OAI26lib CSD/Cup 28,60,80,107, Trace 40–153; MilneADT II Proposition 2.6, p. 169; Stacks 59.57.6, 0DV3 | Original trace existence has (RE), top, tame and WildBr hypotheses, retained in (c); (e) is explicitly a new route. Milne computes H³_c(𝔾_m), not the new cup-normalization comparison: that is proved by the stated algebra. |
| 3.12 | OAI26lib CSD/Full 64,83, Realizes 20–61, Away 46–192; AV/ExtensionSpec 18–32, IsogenySpec 69 | Étale realization and the exported conditional step agree. The source extension criteria are affine locally noetherian; the design attributes its broader form to the unavailable ADL contract, covered by R01. |

The manuscript comparison was also read: OAI26TCD Theorem 1.2, printed p. 2, and §13.2.1, printed p. 64; Suz20 arXiv v4 Theorem 3.1.3 and Proposition 3.2.1, printed pp. 40–41; MilneADT II Theorem 5.2, printed p. 199, and III Lemma 8.1, printed p. 289. Suzuki's objects are derived cohomology over the rational étale base and finite flat coefficients/Néron models, not the native pocket class; the README distinguishes them. The cited source locations support that distinction. Suzuki's venue, Nagoya Mathematical Journal 240 (2020), 42–149, was checked on the [publisher's article page](https://www.cambridge.org/core/journals/nagoya-mathematical-journal/article/duality-for-cohomology-of-curves-with-coefficients-in-abelian-varieties/D2705B361F24B7FFE75F28135EE4E048); the theorem numbering used for this review is the explicitly cited v4 text.

### Pinned library and ownership audit

The plan's pins agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Declarations were opened in those source trees, not assumed from the external OAI development:

| Object | Pinned declaration or definition opened | What it supplies |
| --- | --- | --- |
| Étale site and stalk detection | `AlgebraicGeometry.Scheme.smallEtaleTopology`, Mathlib/AlgebraicGeometry/Sites/Etale.lean:51; `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`, Sites/EtalePoint.lean:124 | Native site and conservative geometric points |
| Sheaf cohomology | `CategoryTheory.Sheaf.H`, Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60 | Ext from the constant integer sheaf in natural degree, with sheafification and Ext instances; not a pocket or chosen Godement complex |
| Units | `AlgebraicGeometry.Scheme.GmEtale`, TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean:57, and its object formula at 67 | Étale sheaf of units |
| Locally constant sheaves | `CategoryTheory.Sheaf.IsLocallyConstantIn`, TauCeti/CategoryTheory/Sites/LocallyConstant/Basic.lean:101; `IsLocallyConstantIn.smallEtalePullback`, TauCeti/AlgebraicGeometry/Sites/Etale/LocallyConstant.lean:114 | Local triviality with values in a specified object property, and pullback stability; finiteness is not built into the predicate. Pullback lemma has explicit right-adjoint hypotheses. |
| Strict henselian ring | `TauCeti.IsStrictlyHenselianLocalRing`, TauCeti/RingTheory/Henselian/Strict.lean:99 | The native strictly henselian local-ring predicate |
| Characters | `CharacterModule`, Mathlib/Algebra/Module/CharacterModule.lean:42; `dual_surjective_of_injective`:100; `exists_character_apply_ne_zero_of_ne_zero`:217; `eq_zero_of_character_apply`:222 | Additive characters into AddCircle (1 : ℚ), extension and separation |
| Finite duality | `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`, Mathlib/GroupTheory/FiniteAbelian/Duality.lean:95 | Character count for finite commutative groups with enough roots of unity |
| Diagram algebra | The two cited AddMonoidHom lemmas, generated by `to_additive` from Mathlib/Algebra/FiveLemma.lean:96,130 | Four- and five-lemma statements with the exactness and injectivity/surjectivity assumptions |
| Laurent PID | `LaurentPolynomial.instIsPrincipalIdealRing`, TauCeti/Algebra/Polynomial/Laurent/PrincipalIdealRing.lean:35 | Field-coefficient Laurent polynomials form a principal ideal ring |
| Picard group | GCD-domain subsingleton instance, Mathlib/RingTheory/PicardGroup.lean:884; `TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic`:87 and `subsingleton_spec`:213 in TauCeti/AlgebraicGeometry/LineBundle/Affine/Picard.lean | Exactly the affine/PID facts recalled in §1.5 and credited in Scope |
| Abelian scheme | `TauCeti.AlgebraicGeometry.AbelianScheme`, TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72 | A group object with proper, smooth, geometrically connected structure morphism. Commutativity and a projective embedding are not data fields; neither are a dual, biextension or compact frame. |
| Procyclic dimension | `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`:177 and `TauCeti.zHat.cohomologicalDimension_eq_one`:206 in TauCeti/Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean | Native higher vanishing needed in R05 |

The recalled character/Picard facts are explicitly credited to their pinned owners; they are not a second implementation of a roadmap on main. The new work is the combination into Splits/Lock, pocket and extension interfaces, and the calibrated duality formulation. No second copy of AbelianDualityOnTori on main, competing open revision of it, or dropped cited identifier was found. Search by objects in main, available open heads and board targets found no separate owner of these specific calibrated-pocket statements beyond the family owners identified in R01.

The resolved supplier subjects are as follows. ECF §§F.0.1 and F.0.2 supply local constancy and finite étale covers; §0.7 supplies localization; §F.2.5 supplies torsion compact supports; §F.3 supplies affine vanishing and finiteness; §F.3.0 supplies geometric cohomological dimension; §0.11 supplies relative smooth trace/curve duality. These sections were opened at lines 129, 268, 724, 983, 1061, 1000 and 1899 respectively of `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`. The two planned additions belong to its existing EC.2 and EC.5 layers, have the appropriate broader hypotheses and do not duplicate these sections.

SchemeAndStackFoundations §§2.1, 2.11, 2.15 and 2.16 supply the adjunction, Hilbert 90/finite pushforward, Gabber/Galois/limits/Hochschild–Serre, and geometric curve Gm vanishing respectively; the latter three were read at lines 5458, 5666 and 5694 of its README. DefectOfValuedFields §4.1, line 763, supplies the henselian-completion separable-extension argument. AbelianSchemesAndArithmeticModuli §A3.2, line 1269, supplies finite locally free multiplication and étaleness when invertible, without projectivity. ArithmeticGaloisDuality §§R02.2.1, R02.4.5 and D7.5 supply the stated Galois spectral sequence, finite-coefficient duality and compact cochain fibre; the design does not identify the latter's invariant map with its calibrated trace. Its R02.2.3a limitation is R05. Its existing R02.4 layer is an appropriate home for the two planned curve additions once R05 and R07 are repaired.

DivisorClassesOnSurfacesOverFiniteFieldsPartIII, pull request 8864, head f01f9a3, `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md` §1.2, line 165, supplies the native sheaf of points and strict-local stalks. Its supplier additions to SchemeAndStackFoundations (§2.28 in that proposal) and GaloisActionOnEtaleCohomology (§2.7) are described here as the origin of the explicit hypotheses (RE) and h, not asserted as existing main declarations. GaloisActionOnEtaleCohomology §2.5 itself has the Hochschild–Serre statement at line 261. EtaleHomotopyTypes §3.8a and its ECF contract really do request the finite constructible specialization criterion; the proposed F.0.A3 answers that portion of the request without taking ownership of étale homotopy types.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR 8864), DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR 8589), TwistedBundlesAndHermitianPencilsPartIII (PR 8113), DivisorClassesOnSurfacesOverFiniteFields (PR 8015), TwistedBundlesAndHermitianPencilsPartII (PR 7915), DeligneWeightsAndPurityPartII and EtaleCohomologyFoundations; shared sheaves of group-valued points belong to DIV-III §1.2, Picard/dual-representation inputs to DIV-II, the BSD end statement to DIV-I, and general étale local constancy/compact support/curve duality to ECF. The two Twisted roadmaps and DeligneWeightsAndPurityPartII share background inputs but do not own the calibrated torus pairing, Splits/Lock or its away-prime test. The F.9 collision with PR 8224 is C01, not overlapping mathematical ownership.

### Mechanical dependency checks

The required dependency command returned:

```text
candidate: AbelianDualityOnTori is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1071 edges, 0 problem(s)
```

The required section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 5502f2323b70 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every numbered section has a Needs line. All four `gap:` prerequisites correspond to declared planned additions. The checks do not resolve R01/R06 or inspect the internal proof reference of a future supplier unit in R07. A not-yet-listed design being placed after its last recognized supplier is expected behavior, not a finding.

### Downstream-use check

The three tests below come from the overview's headline list and the listed consumers. Clauses with unavailable providers are explicitly identified rather than counted as supplied.

Downstream use: duality-class definition, calibrated trace and richness, 9 clauses: prime and torus → Conventions/§1.1; compact frame and cup → §1.1(d), intended CSW VI §1.1 (unavailable, R01); goodness h → explicit hypothesis of §3.11(e); additive trace → §3.11(a),(e); normalized local-unit values → §§1.5(a), 3.9(b), 3.11(c),(e) and planned AGD R02.4.10; value 1/n on an n-torsion class → §3.11(d); quantification over dual pairs with finitely generated D(U_p) → §3.9(d),(e); onto pairing with internally divisible kernel → §§2.6(b),3.9(c),(d); vanishing in degrees at least three as a field of duality → §3.9(d). The instance of this class is assigned to planned Part II, not claimed as a theorem of Part I. R07 concerns supply of the general algebra to the planned addition.

Downstream use: away-prime lock and high test, 7 clauses: ℓ and p distinct primes → §3.12(c); dual pair/biextension → §3.9(a),(d), intended ADL §§1.1,3.6 (unavailable, R01); finite generation of D(U_p) → explicit §3.12(c) hypothesis; rich trace and compatible pairing → §§3.10(c),(d),3.11(d); torsion realization → §3.12(a),(b); finite duality on torsion pockets → §§1.3,2.7,2.14 with planned AGD R02.4.9 (R05 input correction); lock plus high test conditional on onto-ness → §3.12(c),(d), not the stronger overview (R04).

Downstream use: compact-support comparison and Top, 6 clauses: pulling pocket and torsion global term → §§1.1(b),1.3(a),1.13; native compact support → ECF F.2.5; henselian fibre → planned ECF F.9; completion comparison → DVF §4.1 and SSF §2.15; lisse prime-to-p coefficients and finiteness/vanishing → §§1.2,1.4,2.14 and planned AGD R02.4.9; functorial character identification → §2.7(d) plus the duality and Frobenius coinvariants of that addition. The numerical tests above give 0 for degree-zero compact sections and the correct top character counts.

### Filed text

The comparison uses the filed text of board issue 45408, not the triage as a substitute specification. Changes in numbering follow the same subjects. The native-site convention carries the cohomology identification intrinsically; the external-library bridge remains explained in Conventions and Provenance. The earlier DIV-III numbering is followed to its current §1.2 and the corresponding supplier additions, rather than redirected to unrelated results. The source class assumptions remain in the filed clauses; unconditional results are separate additions.

| Filed section | Design location | Comparison |
| --- | --- | --- |
| §1 | §1.1 and added §1.13 | Reworded/recalled with the same ends, fibre sign, pockets, good frames and comparison promise; intended ownership retained, but R01 prevents resolution. |
| §2 | §1.2; planned ECF F.0.A3 | Reworded; finite-stalk criterion, lifting and kernels retained. Broader topological hypothesis is an added supplier form. |
| §3 | §1.3(a)–(d) | Same class and closed-term status; (e) is an added general abelian-scheme statement. |
| §4 | §1.4; added §2.14 | Same Top and coinvariants classes and source assumptions; theorem proving Top is additional. |
| §5 | §1.5 | NOT CARRIED in full: the base in (c) is narrowed to a field, R03. |
| §6 | §2.6 | Reworded, same statements and route; mathematical additivity omission inherited from the filed clause is R02. |
| §7 | §2.7 | Reworded, same torsion, additivity and pulling assertions. |
| §8 | §2.8 | Reworded, including the explicit (RE) hypothesis and local-ring surjectivity. |
| §9 | §3.9 | Same class, calibration and conditional good-frame argument; projectivity makes the cited formal source's dual-pair notion explicit. |
| §10 | §3.10 | Reworded, same pairing, richness, watch and conditional test. |
| §11 | §3.11(a)–(d); planned AGD R02.4.10 | Same filed conditional trace theorem and richness; (e) is separate. Routes have been changed, not the filed status. |
| §12 | §3.12(a)–(c) | Same exported conditional result, with (d) separate; the source's affine extension criteria are identified as such, and broader criteria are attributed to ADL (R01). |

Filed text: 12 sections compared; departures: R03.

### Wording, arrangement and research scope

Nineteen passages were compared: the 14 sampled section statements with their sources, then the convention witnesses, the two ECF addition routes, the standard-duality comparison, and the manuscript-comparison paragraph. The last comparison included both Suzuki and the manuscript. No copied prose, translated passage, copied example collection or reproduced diagram/table was found. Shared formulas and standard hypotheses express the mathematics itself.

For a reproducible count, count each file-plus-range citation in Provenance once, each ASM range once, and each separately named theorem/section/tag in the other source citations once, excluding References. This gives OAI26lib 68 of 88 locator groups (63 file/range groups plus five ASM ranges), MilneADT 9, Stacks 7, Suz20 2 and OAI26TCD 2. The largest source is a formal library, without a chapter table of contents; its module organization was compared instead. Layer 1 combines SelmerComplexes, LaurentSeries, CompactSupportCohomology and CompactSupportDuality; Layer 2 combines the character modules, pockets and extension modules; Layer 3 combines biextensions, frames and duality. There is no one-to-one run of source chapters. The order of coefficients → torsion/extension algebra → pairing/trace/away test is forced by the Needs lines; §1.13 feeds §2.14, which feeds §3.12. Milne's printed contents and Suzuki's contents were also read and do not give this three-layer arrangement.

Source independence: 19 passages compared with 5 sources, no copied expression found; largest share OAI26lib, 68 of 88 locator groups; formal-library module arrangement compared, independent; MilneADT and Suz20 contents also compared.

Research link: The calibrated torus pairing is a formal-library input to the OpenAI (2026) function-field BSD route (OAI26lib Spec/Away/Assembly and OAI26TCD §13.2.1). Its classical context is Milne's arithmetic duality (2006, II §5) and Suzuki's curve/Néron-model duality (2020, Theorem 3.1.3 and Proposition 3.2.1); these are context, not identifications of the pocket theorem.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib statements and their role in new proofs. The subject is arithmetic geometry; the cited formal definitions and closed terms were read. Classical context is Suzuki, Nagoya Mathematical Journal 240 (2020), and Milne, Academic Press (1986)/BookSurge (2006). Native sites, characters and abelian schemes provide the lower interfaces.

## Beyond the filed text

The design adds §1.13 as an explicit compact-support comparison, §2.14 proving the top class, §1.3(e) for arbitrary abelian schemes, §3.11(e) without the filed class assumptions, and §3.12(d) without its four class assumptions. It broadens the planned specialization criterion to the Stacks hypothesis, supplies revised routes for the four supplier additions, and adds computed convention/negative-control Checks. These additions were reviewed with the original targets; R05 and R07 concern their routes. The duality class itself is still only defined here, and the instance remains assigned to Part II.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; say so in the report). No Lean command was run. There is no Suggested.lean in this design, and no imported OAI code was executed or built. The external closed-term statuses were checked by reading the declarations and their argument lists, not by a fresh kernel check.
- The four family supplier sections in R01 cannot be read because no such roadmap README is available at the reviewed locations. Their filed targets were read; they do not certify the advertised completed interfaces.
- Personal-author matching could not be completed: the brief does not identify the other operator's human identity. The named sources are OpenAI, Suzuki, Milne and the Stacks project; no claim about an identity match is made.
- No required source text remains missing. Suzuki's sampled statements were checked in the explicitly cited arXiv v4, not silently against a different pagination.

Automatic checks set aside as false positives: the citation resolver's missing planned ECF F.0.A3 and AGD R02.4.9/R02.4.10 are declared design additions. The apparent dependency on PR 8224's ECF F.9 is a collision of identifiers for different subjects (C01), not evidence that its gerbe section supplies compact support. No UPWARD or CYCLE diagnostic was set aside.

## Source issues

- none

## For the human reviewers

- The other operator's human identity was not supplied, so personal-source authorship matching could not be verified. This does not reopen the explicit scope decision covering OAI26lib.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3fefabe7675f8c6d6d3e78e10d7ea190708aa39b", "job": "REV-DESIGN-AbelianDualityOnTori", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
