<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7924548598 -->
Review (codex) of d6bf4bd

Verdict: needs_changes

**Source independence:** 18 passages compared with 8 sources, with no new copied passage established; largest share OAI26TCD, 25 of 96 source-key occurrences before References (occurrences, not distinct theorem locators). Its contents, extraction lines 324–341, put rank tests and geometric construction before BSD and reductions; this design puts the conditional classical consequences first and packages last. Layers 7–9 follow their input dependencies. This is not a one-to-one reproduction of its contents.

**Research link:** The divisor, Brauer and BSD consequences connect Tate (1966), Milne (1986), Morrow (2019), Geisser (2021) and Geisser–Suzuki (2020). The sources opened above show the surface-to-divisor/one-cycle reductions and the function-field leading-term normalization; the unrefereed OpenAI manuscript supplies the additional joint formulations.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the OpenAI collection's unrefereed formal-route material. The field is arithmetic geometry. The classical context includes Milne, American Journal of Mathematics 108 (1986), and Tate, Séminaire Bourbaki (1966); their texts were read. This repeats the applicable scope decision, not a certification of the joint proofs.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) A disconnected blow-up centre contributes several exceptional Picard generators.

   The route of §3.5(b), in `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, lines 575–577, asserts that the rational Picard group of the blow-up is spanned by the old Picard group and the exceptional divisor. This is false even with the repaired very-ample hypothesis. Over an algebraically closed field of characteristic 5 take two smooth conics in the projective plane meeting transversally at four points. Their base locus is smooth, but the blow-up has Picard group ℤH ⊕ ℤE₁ ⊕ ℤE₂ ⊕ ℤE₃ ⊕ ℤE₄. The two classes H and E₁+E₂+E₃+E₄ span dimension two, not five. The cited supplier itself gives the correct answer: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §5.7, lines 9668–9683, has one exceptional summand CH₀ of the centre, here ℤ⁴.

   Replace the single exceptional generator by the generators indexed by the connected components of the centre, and justify the restriction of their Chern classes. For the surface case this can be done at the level actually needed: the second crystalline cohomology of a geometrically connected curve is one-dimensional, and the restriction of the ample class has nonzero degree. In the example, E_i restricts to a point of degree one and O(Y)|Y has degree four, so c₁(E_i|Y)=c₁(O(Y)|Y)/4 with rational coefficients. Handle components and dimensions explicitly; do not retain the false assertion about the whole Picard group.

2. **F02** (P1) The filed function-field headline has been replaced by a theorem with different hypotheses.

   The design no longer states the formal-route headline that the filing requests. The filed text, board issue 40539, §13, assumes `(P_L)`, `(R)` and the joints of §12 and concludes the full existential-package BSD statement. Its status is T1 under those inputs. In contrast, the README's §10.5, lines 1287–1307, assumes SurfaceTate(p) for every p; the provenance paragraph, lines 1398–1406, explicitly says that no statement takes the two formal inputs as hypotheses. Neither the definition of `(P_L)` in filed §4(d), the two resolution statements of filed §5, nor the two formal joints of filed §12 are carried as statements. No correction of these filed statements is recorded in either repair report.

   Keep the classical deduction in §§5.4 and 10.5, but also carry the filed headline with its original hypotheses, quantifiers, status and source declarations. Restore its missing inputs and joints, or cite their actual owners with exact sections after resolving ownership and order. The classical deduction does not prove that the formal route has the filed statement: the filing explicitly distinguishes `(P_L)` from the geometric-price input. This is a fidelity finding, not a claim that the classical BSD implication is false.

3. **F03** (P2) Section 10.4 names predicates without carrying their filed defining conditions.

   An implementer cannot recover the statement-file theorem from §10.4's list of names. At README lines 1260–1264, “the universal property of `0`-families”, “through heights of extending sections of proper models”, and “continuations … in the variable” replace actual definitions. The filed text, board issue 40539, §3(b)–(f), specifies these conditions. I also read OAI26CC, FunctionFieldBSD.lean, `AlgTrivial`, `Family0`, `Dual`, `Model`, `NT`, and `Continuation`: in the retrieved extraction, lines 243–270, 280–310 and 551–557. For example, `Family0` requires triviality on the zero section AND algebraic triviality on every geometric fibre; `NT` quantifies over every proper model, including non-flat models, and every extending sequence; `Continuation` requires a nonzero denominator, a right half-plane with nonvanishing factors and quotient, and unconditional convergence of the Euler product there. None of those full conditions is stated in §10.4 or supplied by the mere comparison with Layer 4.

   Expand the definitions in place, in the author's own words, retaining the filed quantifiers. In particular define `0`-families before `Dual`, retain the two separate model clauses and the limit in `NT`, and state all the conditions of `Continuation`. Apply the same clause comparison to volume data and restriction data in filed §3(e)–(f). A useful discriminator for the continuation definition is the zero abelian variety: `(num,den)=(1,1)` gives L=1 and is a continuation, whereas `(0,1)` gives L=0 and is not, despite being a polynomial quotient in the prescribed variable. This is both a missing-interface and a filed-definition finding.

4. **F04** (P2) The two supplier additions are still promises rather than citable sections.

   The work needed by §§5.2 and 10.2 is not attached to an existing section or an addition unit. The README, lines 1458–1470 and 1534–1548, says “a section the package adds at the end of that layer”; `design/plan.json`, lines 790 and 1249, still uses `gap:abelian-variety-in-jacobian` and `gap:universe-lift-sheaf-cohomology`, and its final `gaps` array retains both. The package has neither `additions.json` nor addition units. Writing the mathematical description in the supplier-contract list does not supply a numbered section that another worker can cite.

   Materialize the two additions at the ends of JacobianChallenge Layer E and SchemeAndStackFoundations Layer 2, using the addition mechanism and the next available supplier ids, and replace the future-section references and gap prerequisites by those sections. First check the current owners: SchemeAndStackFoundations §2.9a's coefficient lift, lines 5204–5224, is a big-site fpqc-to-fppf construction, not the asserted all-degree small-étale universe comparison. The proposed Jacobian statement is the closed-immersion statement, including tangent injectivity, not merely an isogeny-factor statement. The existing descriptions can supply the substance of the new units; each still needs its own prerequisites.

5. **F05** (P2) The lifting target has been narrowed to fit its pencil proof.

   The revised §3.5(b), README line 560, requires O_X(Y) to be very ample, although MOR19 Corollary 1.5, printed p. 8, states the result for a smooth ample divisor. The repair explains that it changed the target because the pencil argument does not handle an ample divisor with a one-dimensional space of sections. That identifies a gap in the proposed route; it does not justify deleting the general library target. The difference is real: a smooth theta divisor of a non-hyperelliptic genus-three Jacobian is ample with h⁰(O(Θ))=1, so its linear system contains no pencil and it is excluded by the new statement.

   Retain the ample-divisor target, with the very-ample case and its repaired proof as an intermediate result. Record the source-proof issue and provide the additional argument needed for the ample case instead of narrowing the target. This finding does not assert that the ample theorem is false. The source's first pencil step is exactly what remains unsupported in that generality: MOR19, proof of Corollary 1.5, printed pp. 8–9, extraction lines 325–342.

**Summary.** The previous two findings are repaired, but the revised lifting argument still contains a false Picard-group assertion. The design also replaces the filed function-field headline, omits defining conditions from its statement-file interfaces, and leaves two supplier additions as future work. There are five blocking findings, no small corrections and no format notes; the verification limits below mean this report is not a certification of the remaining design.

## Questions for the author

- The planar-price implication of §6.2 also occurs in the route of PlanarPricesInPositiveCharacteristic §6.2(c), in pull request 7654, `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md`, lines 531–545. Its hypotheses are packaged differently through §6.1. Which roadmap should own the comparison, and which should retain only its application? I have not established an admissible supply order between these two new roadmaps, so this is not counted as a duplication finding.

## Verified sound

**Previous findings.** F01 is repaired: §2.4(a) now says “a trace … the sum of the traces of the connected components … an isomorphism when Y is connected”. On two points the trace is addition, not an isomorphism; the pairing is nevertheless perfect. F02 is repaired: §3.5 now cites “Néron–Popescu approximation (SchemeAndStackFoundations §0.15)” in its route and includes §§0.12, 0.14 and 0.15 in its Needs line. The suppliers were opened, not inferred from their headings.

The previous small corrections C01–C04 are reflected in the text: Gabber's finite-field case and GAB83 are recorded; §1.3(b) now says “likewise for (C_ℤ)” and gives the integral induced-module argument; §3.1 now says “after a finite extension, as for d = 3”; §9.1 assigns the q+1 rows to J8. N01's process sentences were rewritten, and N02's second statement-file URL is in the manifest. The second file was successfully fetched under the existing OAI26CC key without replacing the author's manifest entry.

**Adversarial computations.** These rows cover the sample, headline instances and the findings' mathematical witnesses. A numerical instance is a check, not a proof of a universal theorem.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.2, rational and integral predicates | ℙ²; two points | HZ=ℤ_ℓ with c₁(O(1))=1, span=fixed part=ℤ_ℓ; for two points both groups=0 | agrees | none |
| 1.3, constants and induction | ℙ¹ over 𝔽_(q²), viewed over 𝔽_q | F(a,b)=(b,a); fixed part={(a,a)}; projection gives ℤ_ℓ and c₁ maps (1,1) to 1 | agrees integrally and rationally | none |
| 2.4(a), repaired trace | two copies of Spec 𝔽_q, d=0,n=1 | top group=(ℤ/p)², target=ℤ/p; pairing a₁b₁+a₂b₂ has matrix I₂ | perfect, trace not an isomorphism | previous F01 repaired |
| 2.4(a), empty scheme | empty Y | both paired groups=0; Hom(0,ℤ/pⁿ)=0 | perfect | none |
| 3.1, restriction | ℙ³ and a smooth split quadric | dimensions 1→2; h↦(1,1); injection, not surjection | consistent with use of weak Lefschetz | none |
| 3.3, surface consequence | ℙ² over 𝔽₂, ℓ=3 | rational map 1↦1 on ℚ₃; integral map 1↦1 on ℤ₃ | both onto | none |
| 3.4, one-cycles | ℙ³, e=3; surface, e=2 | h↦h², both coefficient spaces ℚ_ℓ; exponent e−2=0 for surfaces | agrees | none |
| 3.5(b), Picard assertion | two transverse conics in ℙ² over an algebraically closed field of characteristic 5 | actual rank=1+4=5; proposed span has dimension≤2 | false | R01 |
| 3.5(b), restriction after repair | same conics | deg E_i|Y=1; deg O(Y)|Y=4; 1=(1/4)·4 | rational Chern-class repair works on witness | R01 |
| 3.5(b), scope | smooth theta divisor in genus-three Jacobian | h⁰(O(Θ))=1; projective linear-system dimension=0, whereas a pencil needs dimension≥1 | ample case omitted | R05 |
| 4.4, normalization | rank 0; rank 1 with b(P,Q)=b | det(empty)=1; determinant with natural logs=(log q)b, degree-normalized determinant=b | ratio=(log q)^r | none |
| 4.5, BSD | zero abelian variety | L=1, r=0, Reg=1, #Ш=1, χ=0, all c_v=1; RHS=1 | agrees | none |
| 4.5, sign of χ | constant elliptic curve over 𝔽₂(t), trace 1 | N₀=2, L(1)=2/4=1/2; RHS with #Ш=1 is 1/2; reversed χ would give 1/8 | positive χ required | none |
| 5.1, comparison | E₀×ℙ¹ | Br=0, Ш=0; both group orders=1 | agrees | none |
| 6.1–6.2 | two points; unit square | rank(w)=2, a log₂2=a=distance; V₁(square)=2, side spectral value √2 | agrees | none |
| 7.1, approximation cost | diagonal ranks 5,6 replaced by 8,8 in dimension 32 | rank difference=3+2=5; distance=5/32 | agrees | none |
| 7.2, charged inputs | n=27,H={0,9,18} | ξ=9 gives zero-sum=false, charged=false; complement has 24 elements | agrees | none |
| 7.3, constant test | T=id, δ>0 | zero-sum rank=1; charged rank=1>1−δ | constant test cannot witness forbidden gap | none |
| 8.1, charges | trivial μ₃-gerbe, charges 1 and 2 | ζ·ζ²=ζ³=1; resulting charge=0 | agrees | none |
| 8.2, thick corner | d=2, N=xE₂₁+xyE₁₂ | N²=x²yI=0; inverse of 1+N is 1−N; xy term vanishes on both reduced branches | agrees | none |
| 8.4, Frobenius charge | n=5,P=2,a=1 | P inverse mod n=3; pushforward charge=3; pullback gives 2·3=1 mod 5 | direction agrees | none |
| 8.5 and 9.1, asymptotics | d=t¹⁴,R∈[t¹³,qt¹³),s∈[t²,2t²) | qAR<q²At¹³≤t¹⁴ for t≥q²A; Cs/R<2Ct⁻¹¹≤t⁻¹⁰ for t≥2C; log workspace=O(log t) | substitution meets J6 bounds | none |
| 10.1, coefficient tower | n=0 | μ_(ℓ⁰)=μ₁=0 as an abelian sheaf; H²=0 | agrees | none |
| 10.4, continuation | A=0, polynomial pairs (1,1) and (0,1) | quotients 1 and 0; Euler product=1 | only first satisfies filed Continuation | R03 |
| 10.5, logical interface | original versus replacement assumptions | filed antecedent=(P_L)∧(R)∧joints; present antecedent=∀p SurfaceTate(p); no comparison between antecedents is stated | original implication not carried | R02 |

**Source sample.** The following specifies what was actually read. The two targets without direct external locators, §§1.3 and 4.4, were examined through their arguments and suppliers rather than attributed to a paper.

| target | text opened | outcome |
|---|---|---|
| 1.2 | CTS09 §2, starting extraction line 66 | integral-cycle context located; full rational-to-integral argument not independently certified in this round |
| 1.3 | README induced-module proof | integral projection computation above verifies the repaired extension |
| 3.1 | MOR19 Lemma 4.2 and Theorem 4.3, printed pp. 26–28, lines 1096–1152 | finite-extension step and generalized-eigenspace argument match; lifting input has R01/R05 |
| 3.3 | GEI21 Corollary 5.4, printed pp. 21–22, lines 776–790 | equivalence of surface Tate and finite-field divisor Tate supports the cited part |
| 3.4 | MIL86 Remark 8.7, printed p. 348, lines 1535–1545; GEI21 Corollary 5.4 | one-cycle consequence and Lefschetz route match; finitely generated extension uses the README's separate §3.2 |
| 4.4 | HeightsRationalPointsAndObstructions §§0.21,1.10,1.11, lines 417–425,786–813 | b(P,P)=2ĥ(P), finite generation modulo trace, and height kernel support the normalization |
| 4.5 | GS20 Propositions 4.3–4.4 and Corollary 4.5, printed pp. 10–11, lines 452–508 | positive χ and logarithmic regulator conversion match |
| 5.1 | TAT66 Theorem 3.1, printed p. 424, lines 242–248; OAI26TCD Proposition 13.2 proof, pp. 62–63, lines 3119–3128 | regularity, connected geometric fibres and section hypotheses match; Tate's scanned exact sequence is not legible in the extraction |
| 7.2 | OAI26TCD Definitions 2.5–2.6, p. 9, lines 408–439 | symbols, workspace, common row sum and charged quotient agree |
| 7.3 | OAI26TCD Theorem 2.7, p. 9, lines 426–431 | fixed h, prime-power s, unbounded levels and rank gap agree; no proof certification of the joint |
| 8.1 | OAI26TCD Definitions 3.2–3.4, p. 19, lines 971–997 | band, pointing and charge conventions agree |
| 8.4 | OAI26TCD Theorem 3.11 and §3.5.1, pp. 21–22, lines 1105–1149 | quantifiers, rank P²·rk T and charge a/P agree |
| 8.5 | OAI26TCD Theorem 5.1, p. 25, lines 1315–1326 | constants independent of P, row count and error agree |
| 10.1 | OAI26CC TateDivisorsSurface.lean, Picard and InverseImage, lines 82–149 | quotient and canonical inverse-image clauses agree with the prose read |
| 10.4 | OAI26CC FunctionFieldBSD.lean, definitions cited in R03 and Setup, LocalPolynomial, lines 456–557 | retrieved successfully; abbreviated interfaces do not carry all conditions: R03 |

**Supplier citations in the changed lifting section.** File locations refer to current main, not a later revision.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | SchemeAndStackFoundations §0.12 | yes | yes | strict local ring as colimit of étale neighbourhoods, README lines 1346–1371 |
| 3.5 | SchemeAndStackFoundations §0.14 | yes | yes | smooth lifting for a henselian pair, lines 1479–1481 |
| 3.5 | SchemeAndStackFoundations §0.15 | yes | yes | regular Noetherian ring maps are filtered colimits of smooth algebras, lines 1492–1498 |
| 3.5 | SchemeAndStackFoundations §3.5 | yes | yes | finite locally free norm, base change and Norm(π*L)=L^degree, lines 7078–7090 |
| 3.5 | SchemeAndStackFoundations §4.13 | yes | yes for very ample systems | Bertini for an immersion, lines 8065–8070; does not dispose of R05 |
| 3.5 | SchemeAndStackFoundations §4.19 | not independently reopened | not certified here | remaining coverage limitation |
| 3.5 | SchemeAndStackFoundations §5.1 | not independently reopened | not certified here | Picard–Chow identification remains to be re-resolved |
| 3.5 | SchemeAndStackFoundations §5.7 | yes | no for the claimed single generator | decomposition includes the Chow group of the entire centre, lines 9668–9683; R01 |
| 3.5 | CrystallineCohomology §CR.3.2 | yes | yes for smooth proper base change | p-adic perfect base-change form, README lines 2776–2790 |
| 3.5 | CrystallineCohomology §CR.3.3 | yes | yes | crystalline c₁ and naturality, lines 2918–2935 |
| 3.5 | CrystallineCohomology §CR.3.4 | yes | yes | semilinear Frobenius, beginning line 3132 |
| 3.5 | MotivesAndAlgebraicCycles §2.9 | yes | yes | realization, base change and cycle classes, beginning line 511 |

**Library probes and Lean.** Opened Mathlib `RepresentationTheory/Homological/ContCohomology/Sha.lean`, lines 63–80: `ContinuousCohomology.tateShafarevich` takes an arbitrary field-extension family and is the intersection of restriction kernels. It does not construct an abelian variety's point representation or prove the completion/henselization comparison. Opened `Mathlib/Analysis/Meromorphic/Order.lean`, lines 42–53: `meromorphicOrderAt` has the junk value zero outside the meromorphic case, so §4.3's continuation theorem is a necessary input. No Suggested.lean exists at this design stage. Elaboration: not available (this lane does not elaborate; no Lean command was run). Padding, import and #check probes consequently have no file to operate on.

The README's headline list is: divisor/one-cycle Tate under SurfaceTate; Brauer finiteness, pole order and Artin–Tate for one surface; BSD under SurfaceTate; and SurfaceTate from the planar and joint inputs. The package stage must assess their statability on the then-pinned carriers; this review has not certified missing-carrier claims for a future Lean file.

Downstream use: manuscript surface deduction, 5 clauses: finite-field surfaces and prime ℓ≠p → §1.2; planar input → §6.1; approximable transition letters → §8.4; test with uniform gap → §8.5; contradiction at unbounded levels → §7.3 and substitutions in §9.1.

Downstream use: classical BSD formula, 7 clauses: all places and completions → Conventions and §4.1; Ш → §4.2 and Mathlib's kernel; all Euler factors and continuation → §4.3; rank and regulator → §4.4; Lie Euler characteristic and component factors → §4.5; finiteness → §5.2 with the missing addition R04; leading term → §5.3. The filed formal-package headline additionally needs the definitions and original implication identified in R02–R03; those clauses are not verified sound.

**Overlap and order.** Read the scope of the three closest-roadmap lists. RankTestsAndBlockApproximation explicitly excludes the manuscript's simultaneous-approximation and cyclic-symbol formulations (its README line 922); its §1.3 uses an inductively generated approximation relation, not the Zariski-closure definition here. TwistedBundlesAndHermitianPencils excludes pointed cochain-gerbe constructions and distinguishes its strong-property deduction from this design's joints (README lines 1024–1040). Their similar titles alone are not duplicate-target findings. The planar-price comparison requires the clarification above. No second copy on main was established.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, SpectralPointsOfPlacedTensors, LefschetzPencilsAndVanishingCycles, MordellLawrenceVenkateshPartII and LogicAndDefinabilityInNumberTheoryPartII; shared wires and placed tensors belong to SpectralPointsOfPlacedTensors, pencils to LefschetzPencilsAndVanishingCycles, the formal tester relation to RankTestsAndBlockApproximation, and the strong-property reduction to TwistedBundlesAndHermitianPencils; ownership of the planar comparison remains unresolved as recorded above. The latter two main roadmaps share background suppliers, not the present BSD target.

The supplied dependency and section commands returned:

    candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 68 roadmaps, 265 edges, 0 problem(s)
    sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These establish no reported upward edge or cycle. They do not turn the planned additions into supplied sections or certify the content of all supplier citations.

**Filed comparison.** Fourteen numbered sections were compared at the level shown below. “Carried” here is not an independent proof certification of every clause.

| filed section, board issue 40539 | design location | comparison |
|---|---|---|
| 1, line and étale packages | 10.1 | compressed; package clauses sampled against OAI26CC |
| 2, standard packages and uniqueness | 10.2 | standard construction carried; universe prerequisite still R04 |
| 3, function-field definitions | 10.4 | NOT CARRIED in full: R03 |
| 4(a)–(c), planar input | 6.1–6.2 | carried, characteristic by characteristic |
| 4(d), formal planar input | provenance only | NOT CARRIED as the input used by filed headline B: R02 |
| 5, resolution inputs and implication | provenance only | NOT CARRIED: R02 |
| 6, rank tests | 7.1–7.3 | manuscript form carried as joint input |
| 7, twisted bundles | 8.1–8.4 | manuscript form carried as joint input |
| 8, cross test | 8.5 | carried as joint input |
| 9, surface deduction and universe comparison | 1.3–1.4,9.1,10.2 | deduction carried; comparison promised, R04 |
| 10, bridge to MotivesAndAlgebraicCycles | 1.2 | supplier predicate and integral implication cited |
| 11, divisor-package headline | 10.3 with 6.2,9.1 | obtained by composing the stated implications |
| 12, formal BSD joints | classical Layer 5 instead | NOT CARRIED as filed: R02 |
| 13, function-field headline | 10.5 | replaced antecedent: R02 |
| 14, manuscript consequences | Layers 2–5 | classical consequences carried; 3.2(b) also covers the filed smooth proper case |

Filed text: 14 sections compared; departures: R02, R03.

Source independence: 18 passages compared with 8 sources, with no new copied passage established; largest share OAI26TCD, 25 of 96 source-key occurrences before References (occurrences, not distinct theorem locators). Its contents, extraction lines 324–341, put rank tests and geometric construction before BSD and reductions; this design puts the conditional classical consequences first and packages last. Layers 7–9 follow their input dependencies. This is not a one-to-one reproduction of its contents.

Research link: The divisor, Brauer and BSD consequences connect Tate (1966), Milne (1986), Morrow (2019), Geisser (2021) and Geisser–Suzuki (2020). The sources opened above show the surface-to-divisor/one-cycle reductions and the function-field leading-term normalization; the unrefereed OpenAI manuscript supplies the additional joint formulations.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the OpenAI collection's unrefereed formal-route material. The field is arithmetic geometry. The classical context includes Milne, American Journal of Mathematics 108 (1986), and Tate, Séminaire Bourbaki (1966); their texts were read. This repeats the applicable scope decision, not a certification of the joint proofs.

## Beyond the filed text

The broader classical development in Layers 1–5 includes the flat/crystalline comparison §2.4 and variational lifting §3.5; the integral constant-field statement of §1.3(b), explicit normalization Checks and the comparison of the statement-file objects with Layer 4 are additional material. The two proposed general supplier statements remain to be materialized (R04). Additions do not authorize replacing the formal-route statement (R02).

## Not verifiable

- This is not a completed all-target adversarial certification. The table records the computations made; sections without a computed row in the previous review were not all independently re-reviewed in full here. In particular, a full current-head re-resolution of every unchanged supplier citation and an exhaustive by-object search of both pinned libraries remain outstanding. No acceptance is claimed on the strength of the automated gates.
- KT03 is settled as uncertified and GAB83 as waived. Their texts were not requested again. The scanned displays of TAT66 Theorem 3.1 and MIL86 Proposition 1.15 are partly illegible in extraction; surrounding prose and secondary references are not a symbol-by-symbol verification.
- The source sample table distinguishes full statement matches from partial locator checks. KAH23 and AMB18's statements and the proof of the CTS09 integral implication were not independently re-read in this round.
- The source collection's implementation of the formal-route joints and supported resolution was not compiled or exhaustively inspected. R02 concerns preservation of the filed statements and statuses, not verification of the source's claimed proofs.
- No Suggested.lean exists. Elaboration, one-tactic probes and expanded-binder checks were not available in this lane.
- Automatic checks set aside as false positives: none. The dependency gates passed, and no diagnostic was used as the reason for a mathematical finding.

## Source issues

- **Error** in MOR19 at the proof of Corollary 1.5, printed p. 9: the source writes an arbitrary extended line bundle as a pullback times one power of the total exceptional divisor; it should allow separate exceptional components when the centre is disconnected; affects the proof.
- **Gap** in MOR19 at the proof of Corollary 1.5, printed p. 8: the source starts a pencil in the linear system of an arbitrary smooth ample divisor; it should justify this step or supply another argument when the linear system has dimension zero; affects the proof.

## For the human reviewers

- Licence: Layer 10 adapts interfaces from openai/math, lean/ComparatorChallenges/TateDivisorsSurface.lean and FunctionFieldBSD.lean. Both carry an Apache-2.0 header. Review attribution and licence obligations when the Lean signatures are written.
- Review coverage: this report establishes blocking defects but does not certify every unchanged supplier citation or every unsampled target; the precise outstanding checks are recorded under Not verifiable.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d6bf4bdb3746eb877b55ca30f572d214caaa742c", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
