<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48372#issuecomment-8144152681 -->
Review (codex) of 81db33c

Verdict: needs_changes

**Source independence:** 20 prose/statement passages compared with 3 readable sources; no copied nonmathematical passage found. OAI26lib has the largest share: 18 of 23 keyed citation groups in the README, counting each grouped citation once and excluding bibliography entries and mentions without a locator (OAI26TCD: 2; MilneADT: 1; KT03: 2). It also supplies 47 of 49 target locator entries in the plan. Its module arrangement was compared with the roadmap: independent. The source files do not have a book-style contents page; their module headings and imports supply the comparison. KT03's wording could not be compared because its text is uncertified.

**Research link:** This is arithmetic geometry serving the function-field Birch–Swinnerton-Dyer formula and Tate's divisor conjecture. OAI26TCD (OpenAI, 2026), Theorem 1.2 and §13, explicitly connects these goals and cites Kato–Trihan (2003); Milne (2006), III Corollary 9.7, supplies the Jacobian comparison. This line rests on those texts and the README's stated end goal.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematics collection's formalized BSD, sign and comparison statements despite its unrefereed status. The field is arithmetic geometry. OAI26TCD's bibliography records Kato–Trihan, Inventiones Mathematicae 153 (2003); MilneADT supplies the classical context. No identified personal-author match was available; the lowest layer uses native schemes, polynomials and sheaf cohomology.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The filed comparison with the source development has been replaced by a comparison of native objects.

   The proposed comparison no longer delivers the bridge that the filed headline requires. In `packages/FunctionFieldLeadingTermsPartIV/design/README.md`, the conventions, lines 132–135, explicitly say that no statement identifies the formal library's objects with the objects used below. Section 5.12 instead compares the objects of those conventions with the statement file, lines 927–930. In particular, (c), lines 945–950, starts with native étale sheaves, while (h), lines 990–998, starts with cohomology already defined as Mathlib's `Sheaf.H`. The filed text, board issue 45413, §12(c), requires restriction data built from the source library's sheaf and an additive identification of its cohomology with Mathlib's, including coefficient naturality, pullback, connecting maps and the universe change; §12(h) requires the corresponding identification for the source Lie bundle. These are part of the filed comparison headline, not interchangeable descriptions of the native result.

   The citation does not carry the missing statement. `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, §1.2(e), lines 187–190, identifies two native groups; lines 207–209 expressly exclude transport from the formal library's site (pull request 8864, head f01f9a3). The source actually contains that transport: OAI26lib, `StatementComparison/EtalePullback.lean`, `isoH`, `isoH_map`, `isoH_pull` and the connecting-map compatibility, extraction lines 114–129 and 187–191; `StatementComparison/TateShafarevich.lean`, `shaEquiv`, lines 94–117; and `StatementComparison/Volume.lean`, lines 132–155. Addition 2 supplies naturality for Godement cohomology on the specified native sites; it does not by itself identify the source's site, sheaves and universe with them. Restore the filed source-to-statement comparison, with its filed T2 status and outlined clauses, alongside the native comparison. Specify the source and target of the transport and cite or plan the intervening identifications. The test is whether the restored (c) can take the source's `Sha`, and (h) its Godement cohomology, as input; the present native equality cannot do either. Make the corresponding distinctions in the plan and the internal-object conventions.

2. **F02** (P2) The zero-dimensional Check has a nonzero right-hand bound.

   The Check of §3.6, line 574 of `packages/FunctionFieldLeadingTermsPartIV/design/README.md`, says that both sides of (a) vanish when `d = 0`. Its error is indeed `|1 − (1 − 0)| = 0`, but the stated bound is `3^(2·0)/#k = 1/#k`; over `𝔽₂` the inequality is `0 ≤ 1/2`. OAI26lib, `LFunctions/Sign.lean`, `fiber_estimate`, extraction lines 63–67, has this same positive bound. Replace the last clause by “the error vanishes, and the estimate reads `0 ≤ 1/#k`.” Keep the zero-dimensional Check; its corrected value distinguishes an exact count from the deliberately coarse bound.

3. **F03** (P2) Omitting the degree multiplicity need not produce a nonrational local factor.

   The last Check of §2.3, lines 402–404 of `packages/FunctionFieldLeadingTermsPartIV/design/README.md`, incorrectly rules out rationality of the factor obtained by omitting `deg v`. Take `E/𝔽₂ : y² + y = x³`, which has three rational points, hence trace zero and Frobenius roots with `α² = β² = −2`. At the degree-two torus place defined by `T² + T + 1`, the two reciprocal roots are both `−1/2`. The required local factor is `(1 + z²/2)⁻²`, whereas the degree-omitted factor displayed in the Check is `(1 + z²/2)⁻¹`, also rational. At `z = 1/2` their values are respectively `64/81` and `8/9`.

   Replace the nonrationality assertion by the assertion that the omitted multiplicity generally gives the wrong local factor, using these values as a negative control. Make the same correction to the “degree factor” test of target `2.3c` in `packages/FunctionFieldLeadingTermsPartIV/design/plan.json`. This preserves the intended test of regrouping without asserting a false obstruction; the Euler-product theorem itself is unaffected.

4. **F04** (P2) The assembly section drops the filed identification of several classes with their closed terms and owners.

   An implementer cannot recover the filed provenance from “the classes … at the sections … that state them” in §5.14, lines 1086–1088 of `packages/FunctionFieldLeadingTermsPartIV/design/README.md`. The filed text, board issue 45413, §14, explicitly associates, among others, `Crystal.AS` with CrystalsAndSyntomicWindows §4, `Syn.Cartier` with CrystalsAndSyntomicWindowsPartII §4, `PulseTheory` and `RestrictedV` with that part's §5(d), (e), `WeakUniversality` with PartIII §1, and `Syn.Comparison` and `TailPackage` with PartVI §7(e) and PartVII §7(e). These individual assertions have disappeared. Similarly, lines 1091–1093 retain the number twenty-two but only six members of the filed list of surface terms.

   The omitted terms are present at the cited source: OAI26lib, `Assembly/BirchSwinnertonDyer.lean`, extraction lines 229–240, 259–269, 369–390, give `Crystal.AS.functionBSD`, `PulseTheory.functionBSD`, `RestrictedV.functionBSD`, `Syn.Cartier.functionBSD`, `WeakUniversality.functionBSD`, `Syn.Comparison.functionBSD` and `Depth.TailPackage.functionBSD`. Restore the named class–closed-term–owner correspondences of the filing in this provenance section, following the present names of the filed owners, and restore the full named surface list. For example, the restored text should identify `Syn.Cartier` and its closed term individually, rather than merely saying that some classes of its family are closed. This is a fidelity repair to the stated provenance, not a request to add prerequisites or re-plan those classes here.

**Summary.** The design needs changes: it replaces the filed comparison between the source development and the statement file by a comparison between native objects, and omits named assembly correspondences from the filing. Two additional findings correct false sanity checks; the principal analytic formulas survive the computations below. There is one small correction and no format note.

## C01 — The middle assertion in Milne's equivalence needs to say that the order equals the rank.

In §1.2, lines 279–283 of `packages/FunctionFieldLeadingTermsPartIV/design/README.md`, “the order of `L` at `1`” names a number rather than the proposition being compared with finiteness. Write “the order of `L` at `1` equals the Mordell–Weil rank.” MilneADT, III, Corollary 9.7(ii), printed p. 298, extraction lines 10675–10682, says precisely this; the surface and local index-one hypotheses immediately preceding Proposition 9.6 are carried correctly. This completes the wording of the comparison without changing its intended result.

## Questions for the author

Which reviewable design or published head supplies `TransferToTheTorus` §§1.1–1.5 and `FunctionFieldLeadingTerms` §§1.1–1.3, 1.5? Their board target/filed material is present, so I am not claiming that these roadmaps do not exist. A current README carrying the cited numbered interfaces was not available in the supplied main, open-head or board-design views. Their final interfaces and direction of supply remain unverified here.

## Verified sound

The review covered all five layers, the 49 plan targets, every README Needs paragraph, both planned supplier additions, and all 15 sampled section headings. There was no earlier review or maintainer note to reconcile. The design and source entries were left unchanged. No computational algorithm, copied passage, machine path, sorry-defined data or `set_option` was found in the design. The torus is an intermediate construction and is followed by transfer over every base; the one-primary statement includes the characteristic prime. The additional general forms retain the filed conditional statements beside them.

The supplied pins agree with the plan: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Elaboration: **not available (this lane does not elaborate)**. This is a design, with no `Suggested.lean` acceptance file under review; no build, `#check` probe or one-tactic padding test is claimed. The package must assess its eventual declarations individually. Its planned elementary fraction definitions can have real polynomial bodies; the source/native comparison in R01 must not be replaced in Lean by free predicates or sorry-defined carriers.

The headline inventory is: the incomplete Euler product and rational continuation with its leading coefficient (§§2.3–2.5); positivity on the torus (§3.9); the one-primary implication and internal statement (§§4.10–4.11, 5.15); and the comparison with the formal headline (§§5.12–5.13). The last is correctly cited from DivisorClassesOnSurfacesOverFiniteFields §10.8 rather than re-planned. Polynomial/complex analytic statements can be expressed with simple definitions at the pins. The full geometric headlines require the base, family, local-polynomial and cohomology interfaces identified in the contracts; no existing acceptance file was found that would justify declaring them already elaborated. The names in the plan are proposed names, not checked Lean declarations.

The following are falsification tests, not substitutes for proofs. All fractions use the design's total division convention, and `#` of a zero group is one. A repeated value in a general-form row checks the enlarged domain as well as its special case.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| 1.1(a), shift and quotient | `q=4`, `P=X`; zero denominator | at `s=0,1`: `4,1`, equal to `P(4),P(1)`; `1/0=0` | conventions agree | none |
| 1.1(b), continuation | every `P_v=1`; quotients `1/1`, `0/1` | product `1`; respective proposed values `1`, `0`; second also violates nonvanishing | distinguishes the zero quotient | none |
| 1.1(c), leading, uniqueness and products | `L=s−1`; square of `L` | normalized limits `1` at order 1, `0` at order 0; product limit `1` at order 2 | nonzero-limit condition fixes order; orders add | none |
| 1.1(d), finite cohomology | `O`, `O(−2)` on `ℙ¹` | dimensions `(h⁰,h¹)=(1,0),(0,1)`; both have `hⁱ=0` for `i>1` | both Euler-characteristic signs allowed | none |
| 1.1(e), rank and locals | zero abelian variety; infinite free module as a test of the total rank function | `P_v=1`, rank `0`; infinite free module has `finrank=0` but is not finitely generated | finite generation must remain a separate field | none |
| 1.1(f), regulator | rank 0; rank 1, `h(x,y)=2`, `p=2`, `deg B=2` | empty determinant `1`; correct `2 log 2`, substituting `log q` gives `4 log 2` | normalization separates the two models | none |
| 1.1(g), formula | constant elliptic curve over `ℙ¹_𝔽₂`, trace `a=1`, `N₀=2` | `χ=1`, torsion orders `2,2`, regulator `1`, Sha cardinal `1`; formula `2/4=1/2`; complete `L(1)=1/2` | agreement | none |
| 1.1(h), heights | zero group; rank-one pairing and negated basis | zero rank on each side, unique zero pairing, regulator `1`; determinants `2` and `−2`, equal absolute values `2` | basis signs disappear, scale does not | none |
| 1.1(i), finiteness | zero model; constant group `ℤ/2` as an excluded model | zero Lie cohomology, all `c_v=1`; constant group has `c_v=2` at infinitely many places | eventual-one clause has content | none |
| 1.1(j), ten-field Claim | zero abelian variety | ranks `0`, torsion cardinal `1`, Sha cardinal `1`, local factors and L-value `1`, formula `1`, leading order `0` | all ten fields compatible | none |
| 1.1(k), coverage | point; `𝔾_m`; constant `S₃` | point has dimension 0 and one component; `𝔾_m` is not proper; `S₃` has six geometric components | the nonproper and noncommutative controls fail stated hypotheses | none |
| 1.1(l), internal class | zero variety and the two lines above | Claim has value/formula `1`; line cohomology dimensions `(1,0)` and `(0,1)` | line clause is not just the zero-object case | none |
| 1.2, one-primary class | zero Sha, `p=2`, `ℓ=2` and `3` | each primary subgroup has cardinal `1`; formula and leading coefficient `1` | includes the characteristic prime | C01 concerns wording of the literature comparison |
| 2.3(a), counts and complement | empty scheme; `Spec 𝔽₂[ε]/ε²`; `𝔸¹`, `𝔾_m` over `𝔽₄` | counts `0`, `1`, `4`, `3`; bounds `0`, `1`, `4`; complement difference `1=4⁰` | empty and nonreduced cases do not require an extra reducedness hypothesis | none |
| 2.3(b), residue embeddings | degree-two place over `𝔽₂`; extension degrees `1,2,3,4` | embedding counts `0,2,0,2`, matching `2` exactly when `2` divides the degree | multiplicity verified | none |
| 2.3(c), Euler product | constant elliptic curve, `p=2,a=1` | trace sums for `n=1,2`: `1/2,−9/4`; ghosts of `(1−X/2+X²/2)/(1−X+2X²)` are `1/2,−9/4` | Euler convention agrees | none |
| 2.3(c), multiplicity Check | `y²+y=x³/𝔽₂`, degree-two place, `z=1/2` | required factor `64/81`; degree-omitted factor `8/9`, which is rational | false nonrationality assertion | R03 |
| 2.3(d), unconditional form | zero scheme and the preceding elliptic curve | products `1` and the preceding rational fraction; removing the class parameter changes neither value | supplier §1.6 supplies the class, not a new Euler identity | none |
| 2.4(a), logarithm and exponential | `F=1/(1−X)`, `z=1/2`; coefficient at `n=0` | series `log 2`, exponential `2=F(1/2)`; total `0/0=0` at the zeroth term | normalization and starting index agree | none |
| 2.4(b), nonnegativity | numerator=denominator=`1−2X`, `x=1/2` | ghosts all `0`; total quotient `0`; inequality `0≥0`; cross-multiplied exponential identity `0=0` | strict positivity of the total quotient would fail | none |
| 2.4(c), lead limit | `1−X`; `1/(1−X)` | leads `(1,1)` and `(−1,1)`; both normalized functions equal `1` off 1 | signed order handled correctly | none |
| 2.4(d), positive lead | `1+X`; negative control `1−2X` | bounded alternating ghosts, lead `(0,2)`; second has ghosts `−2^n`, lead `(0,−1)` | boundedness excludes negative control | none |
| 2.4(e), removal | `F=1−2X`, `G=1/F` | ghost sum `0`, `G(1)=−1`, lead of `F` is `−1`; with `F=1/(1−X)`, `G=1+X`, lead of product is `2=1·2` | positivity of the removed factor is essential | none |
| 2.5, Germ | empty index set, `F=1`; false candidate `F=1+X` | empty product `1`; at `z=1/2`, candidates `1` and `3/2` | arbitrary fractions are not germs | none |
| 2.5(a), rotation | `d=1,2`, `Q=1+X+X²`; also characteristic 3, `d=2,z=1` | `d=1`: `Q=Q`; `d=2`: `2+2z²=2(1+z²)`; characteristic 3 both sides `1` | domain generalization passes; `d=0` excluded | none |
| 2.5(b), contraction | one degree-two factor `1−X`, `F=1/(1−X²)`, `z=1/2` | contracted quotient at `z²` is `4/3=F(z)`; uncontracted denominator evaluated at `z²` gives `16/15` | contraction necessary | none |
| 2.5(c), leading coefficient | `p=2,e=2,F=1−X²` | original lead coefficient `2`; contracted coefficient `1`; slope `log 4=2 log 2` | `log p` factor correct | none |
| 2.5(d), general degree data | empty countable set; single degree-two place; `p=1` control | empty product `1`, lead `(0,1)`; previous value `4/3`; at `p=1` the exponential derivative is `0` | general form preserves the positive-degree and `p>1` restrictions | none |
| 3.6(a), fibre estimate | elliptic curve over `𝔽₂`, trace 1; `d=0` | elliptic error `1/2≤9/2`; dimension-zero error `0≤1/2` | theorem passes; Check does not | R02 |
| 3.6(a), product induction | two roots `1/2,1/2` | product `1/4`; linear truncation `0`; error `1/4≤9/4` | quadratic error has the stated sign and scale | none |
| 3.6(b), torus | same elliptic curve, `#𝔾_m(𝔽₂)=1` | total normalized count `1`; approximation `1/2`; error `1/2≤9` | agreement | none |
| 3.6(c), general base | empty base; one rational point | empty sum/error/bound `0`; one-point elliptic error `1/2`, bound `9/2` | cardinality factor cannot be omitted in general | none |
| 3.7(a), degree-one correction | elliptic curve `p=2,a=1` | `L=1−X+2X²`, `L(1)=2`; ghosts `−1,3`; arithmetic traces `1/2,−3/4`, so `−2·(1/2)=−1`, `−4·(−3/4)=3` | both the minus sign and Tate factor are necessary | none |
| 3.7(b), native general form | `ℙ¹` over `𝔽₄` | `H¹=0`, Picard variety 0, `L=1`, ghosts `0=−4^n·0` | consistent over a nonprime field | none |
| 3.8(a), Weil conventions | `ℙ¹/𝔽₂`; geometric point | arithmetic alternating trace `1+1/2=3/2=#ℙ¹/2`; geometric trace `1+2=3`; high-degree dimensions `0`; point semi-fixed count/trace `1=1` | directions distinguish arithmetic from geometric action | none |
| 3.8(b), two main terms | `ℙ¹×ℙ¹/𝔽₂`, `d=1` | `L=1`; `9/2−2=5/2≤3=dim H²+dim H⁴` | bound independent of extension degree | none |
| 3.8(c), general field | `ℙ¹×ℙ¹/𝔽₄` | `25/4−4=9/4≤3`; over degree `n`, error `2+4^(−n)` | same bound for all `n>0` | none |
| 3.8(d), semi instance and Addition 1 | `ℙ¹` with inverse square-power semilinear map; point; `ℙ¹×ℙ¹` arithmetic | semi-fixed count/trace `3=1+2`; point `1=1`; arithmetic `1+2/2+1/4=9/4=#X/2²` | agrees with inverse-Frobenius and duality route | none |
| 3.9(a), quasi-projective estimate | `𝔾_m/𝔽₂` compactified to `ℙ¹` | count `1`; main term `2`; difference `−1`, absolute value `1` | boundary gives the expected bounded error | none |
| 3.9(b), sign | constant elliptic curve `p=2,a=1` on torus | correction-product ghosts `−a_n/2^n`: `−1/2,3/4`; bound `2`; incomplete lead `(0,1/2)` | correction cancels the unbounded part | none |
| 3.9(c), general form | zero abelian scheme on torus | corrected fraction `1`, ghosts `0`, lead `(0,1)` | hypothesis retained: resolution for compactification | none |
| 4.10(a)–(d), cohomology, locals, regulator, heights | trivial bundle; rank-one height 2 | cohomology dimensions `(1,0)`, unique local factor `1` for zero variety; determinant scaled from `2` to `2 log 2` | inputs fit the deduction | none |
| 4.10(e)–(j), end factors, volume and transfer | constant trace-zero elliptic curve over `𝔽₂`, `N₀=3`, ends 0 and infinity | each end value `3/2`; `u=9/4`, volume `9/2`, incomplete lead `1/2`; restored lead `(1/2)/(9/4)=2/9`; formula `2/3²=2/9` | dividing by, rather than multiplying by, the end factor is correct | none |
| 4.11, internal statement | zero Sha at `p=2`, choose `ℓ=3` | finite primary cardinal `1`; Claim leading coefficient `1`; line cohomology as in 1.1(d) | one-primary plus minimal finiteness yields all three internal clauses | none |
| 5.12, comparison tests | zero Lie bundle; `O(1)/ℙ¹_𝔽₄`; `1−2^(1−s)` | cohomology cardinal `1=4⁰`; degrees `2 log 2=log 4`; leading slope `log 2`, meromorphic order `1` | numerical normalizations pass; source-object transport is absent | R01 |
| 5.13, headline | zero abelian variety | statement-file formula `1`, order `0`, Sha cardinal `1`; source headline supplies local setup, proper heights and internal statement, three inputs | cited conditional statement and source closed term distinguished | R01 affects the bridge, not this computation |
| 5.14, assembly | `Crystal.AS`, `Syn.Cartier`, `Syn.Comparison` | one named closed term for each in source; zero individual identifications for each in this section | filed provenance missing | R04 |
| 5.15(a), Kato–Trihan route | constant trace-zero elliptic curve over `𝔽₂`; nonsplit `I₅` | complete leading coefficient `2/9`, formula `2/9`; inversion on `ℤ/5` has one fixed element but three orbits | correct rational-component convention | none; direct KT03 text uncertified |
| 5.15(b), internal consequence | zero variety at `p=2`, minimal-finiteness prime 3 | primary cardinal `1`, formula `1`, finite line dimensions above | same deduction as 4.11 | none |

The field hypotheses exclude a zero ring, `q=1`, characteristic-zero residue fields, and a noninvertible auxiliary cohomology prime. They do not exclude `p=2` or `3`. The formula's denominators are justified by finite torsion, positive end values and `log p>0`; the total definitions alone do not supply these facts. The general count permits empty and nonreduced schemes, while the Weil and compactification steps retain smoothness and geometric connectedness. No new numerical counterexample was found beyond R02–R03.

Source verification used the legal cached texts. OAI26lib was read at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`; names below are source declarations, not proposed native APIs. Paths starting `LFunctions`, `KummerCohomology`, `StatementComparison` or `Assembly` are under its `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` directory. Extraction line references distinguish supporting passages without copying them.

| sampled section | source opened at its locator | comparison result |
|---|---|---|
| 1.1 | OAI26lib, `BirchSwinnertonDyer.lean`, definitions `atShift` through `TheoremA`, lines 25–128; `CoverageProper.lean`, `covered`, lines 50–54 | ten Claim fields, total-function conventions, rational height scaling and coverage hypotheses match; native replacement is subject to R01 |
| 1.2 | OAI26lib, `LFunctions/KatoTrihan.lean`, class `KatoTrihan`, lines 17–20; MilneADT III Corollary 9.7, printed p. 298, preceding hypotheses p. 297 | includes `ℓ=p`; Milne has the Jacobian and index-one assumptions stated here; C01 completes its middle proposition |
| 2.3 | OAI26lib, `Count.lean`, `ring`, `affine`, `bound`, `open_bound`; `Closed.lean`, `closedEquiv`; `Euler.lean`, `incomplete`, lines 218–239, with `FFPoly.Available` in scope | qc finite-type hypotheses, point/residue-field equivalence and conditional Euler product supported; general form cites native supplier §1.6; R03 is an added Check |
| 2.4 | OAI26lib, `Analytic.lean`, `eventually_hasSum_log`, `exp_sum_eq`, `summable_of_bounded_ghost`, `eval_nonneg_of_bounded_ghost`, `IsLead.tendsto`, `IsLead.pos`, `pos_rat`, `pos_rat_mul`, lines 45–155 | principal logarithm is local; continuation uses the exponential identity; nonnegative total evaluation and positive nonzero lead are distinguished |
| 2.5 | OAI26lib, `Continue.lean`, `Germ`, `rotation`, `descend`, `shift`, `continuation`, `unique`, `leading`, lines 34–204 | positive degree, divisibility, contraction and `a(log p)^r` supported; countable-degree version is an explicitly added generalization |
| 3.6 | OAI26lib, `Sign.lean`, `product_estimate`, `fiber_estimate`, `total_estimate`, lines 41–113 | constants and normalization supported; R02 corrects the Check only |
| 3.7 | OAI26lib, `Correction.lean`, `correction`, lines 106 onward; `PicTate.lean`, `toPicQ_bijective`, lines 55–70; `AdicCoord.lean`, `semilinear_expQ`, lines 99–106 | properness/universal closedness, invertible prime, Picard input and semilinear twist factor are retained |
| 3.8 | OAI26lib, `Weil.lean`, `semiFixed`, `ArithResults`, class `Weil`; `Arith.lean`, `arith_power_lift`, lines 24–38; `MainTerms.lean`, `two_terms`, line 121 onward | three fields, dimension `d+1`, rational point and bounded remaining cohomology supported; native unconditional route separately supplied |
| 3.9 | OAI26lib, `NonProper.lean`, `geom_target`, `smooth_qp`, lines 25–80; `Sign.lean`, `line_geom`, sign instance; `Special.lean`, `GmSign`, lines 25–28; assembly sign term, line 412 | resolution input is retained; rationality is an `IsL` hypothesis here, not proved by positivity |
| 4.10 | OAI26lib, `LFunctions/BirchSwinnertonDyer.lean`, `finiteCoh` through `claim`; `KT.lean`, `Family.leading`, `Family.KT`, `SpreadKT`, lines 25–49; assembly `KatoTrihan.functionBSD`, lines 475–483 | six-class implication, two torsion factors and finite end-product restoration supported; native reductions of the other five class assumptions are cited |
| 4.11 | OAI26lib, `LFunctions/BirchSwinnertonDyer.lean`, `theoremA`; assembly `TheoremA.functionBSD`, lines 516–520 | exactly the one-primary and minimal-finiteness inputs for the source internal statement |
| 5.12 | OAI26lib, `StatementComparison/BirchSwinnertonDyer.lean`, `formula_eq`, `result`, `for_curve`, `birch`; supporting Base, Projective, TateShafarevich, EtalePullback, Height, Dual, Degrees, LSeries, Neron, Volume, LineBundles, Adic and AdicOne files | source comparisons and their domains read; coefficient/pullback transport in particular is stronger than the design's native identification: R01 |
| 5.13 | OAI26lib, `lean/OAI/ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean`, `birch_swinnerton_dyer`, lines 17–21 | source closed term exists and invokes the comparison with its three supplied instances |
| 5.14 | OAI26lib, `Assembly/BirchSwinnertonDyer.lean`, named closed terms | closure assertions supported as source-code provenance; individual filed associations missing: R04 |
| 5.15 | KT03, main theorem of Chapter I, p. 541, settled uncertified; `DivisorClassesOnSurfacesOverFiniteFields` §§5.3, 10.7(c) read at head a9f7fc6 | direct paper text unavailable; the cited supplier does state the native one-primary theorem used here |

OAI26TCD was also checked at Theorem 1.2, printed p. 2; §13.2, p. 63; §13.4, p. 70; and §13.5, pp. 73–74. It states the headline, distinguishes its route from use of the leading-coefficient formula, and uses the Frobenius/positivity argument described in the README. No additional locator is marked unverified in the design; KT03's manifest status is treated separately below. All four cited works have manifest entries. No source entry was rewritten.

Pinned declarations opened by object, with locations in the pinned packages:

| object used | declaration and file opened | what the declaration supplies or does not supply |
|---|---|---|
| unconditional products and sums | `HasProd`, generated `HasSum`, `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean:90–108`; `HasSum.cexp`, `Mathlib/Analysis/SpecialFunctions/Exp.lean:541` | finite-subset convergence; exponentiating a convergent sum yields the product |
| logarithm and analytic continuation | `Complex.hasSum_taylorSeries_neg_log`, `Mathlib/Analysis/SpecialFunctions/Complex/LogBounds.lean:281`; `Complex.hasSum_taylorSeries_on_ball`, `Mathlib/Analysis/Complex/TaylorSeries.lean:49`; `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `Mathlib/Analysis/Analytic/Uniqueness.lean:225` | analytic tools, not the Euler identity or bounded-ghost theorem |
| isolated zeros and order | `AnalyticAt.eventually_eq_zero_or_eventually_ne_zero`, `Mathlib/Analysis/Analytic/IsolatedZeros.lean:112`; `meromorphicOrderAt`, `Mathlib/Analysis/Meromorphic/Order.lean:50` | local alternative and total meromorphic order; the nonzero limit still needs proving |
| contraction | `Polynomial.contract`, `coeff_contract`, `Mathlib/Algebra/Polynomial/Expand.lean:186–208` | coefficient selection at positive contraction index; §2.5 explicitly has positive index |
| algebraic counting | `exists_finite_inj_algHom_of_fg`, `Mathlib/RingTheory/NoetherNormalization.lean:295`; `linearIndependent_algHom_toLinearMap`, `Mathlib/LinearAlgebra/LinearIndependent/Lemmas.lean:481` | finite injective polynomial algebra and independence of embeddings, not the assembled scheme count |
| closed points and finite fields | `AlgebraicGeometry.Scheme.SpecToEquivOfField`, `Mathlib/AlgebraicGeometry/ResidueField.lean:408`; `FiniteField.natCard_algHom_of_finrank_dvd`, `nonempty_algHom_iff_finrank_dvd`, `Mathlib/FieldTheory/Finite/GaloisField.lean:299,311` | point/residue-field equivalence and the required divisibility count |
| rank, primary groups, finite product | `Module.finrank`, `Mathlib/LinearAlgebra/Dimension/Finrank.lean:61`; generated `AddCommGroup.primaryComponent`, `Mathlib/GroupTheory/Torsion.lean:446–452`; `finprod`, `Mathlib/Algebra/BigOperators/Finprod.lean:102` | rank is cardinal-to-natural, primary membership is annihilation by a power, infinite multiplicative support gives product 1; none asserts the finiteness needed by BSD |
| coverage | `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`, `Mathlib/AlgebraicGeometry/Group/Abelian.lean:131`; `TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`, `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:227` | native proper geometrically integral group-object constructor; coverage is cited, not newly owned |
| native coherent cohomology | `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73–75` | an abbreviation using `Sheaf.H`; not a transport from OAI's cohomology |
| Godement and forgetting coefficients | `TauCeti.Topology.rightDerivedΓIsoGodement`, `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:48`; `TauCeti.Topology.moduleCohomologyForgetComparison`, `TauCeti/Topology/Sheaves/Cohomology/Forget.lean:176` | natural comparisons on topological spaces; do not by themselves supply the source-site bridge of R01 |
| Tate modules | `TauCeti.TateModule`, `TauCeti/Algebra/Module/Torsion/TateModule.lean:137` | compatible torsion families on a native group, not the Picard/cohomology comparison |

The duplication search used both objects and named interfaces: ghost components versus their analytic bounds, Godement comparison versus its pullback compatibility, arithmetic versus geometric Frobenius, one-primary finiteness versus the torus proof, local factors, volume and the statement-file comparison. Searches of main, the open roadmap heads and the board designs found the underlying algebra, geometry and BSD statement already owned as the design's contracts indicate. The analytic use of bounded ghosts, the degree-one cancellation and the assembly of the transferred leading value remain the work of this part. No second copy of a main roadmap, dropped cited id, competing addition id or conflicting revision of this roadmap was found.

The supplier readings below record the objects actually checked; the unavailable heads are not silently counted as resolved. Line numbers for open roadmaps refer to their README at the indicated head.

| supplier and location read | consumed interface | result |
|---|---|---|
| `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFields/README.md`, §§4.2, 4.5, 5.3, 10.1–10.2, 10.4, 10.6–10.8; PR 8015 at a9f7fc6; §10.7 starts line 1852 | statement-file packages, native BSD, Kato–Trihan and conditional headline | supplied; does not make this part the owner of the headline |
| `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartII/README.md`, §§1.2, 3.8; PR 8589 at b7db0ce; §3.8 starts line 530 | duality, Picard variety and Jacobian retracts | supplied with their field and rational-point hypotheses |
| `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, §§1.1–1.3, 5.2(c); PR 8864 at f01f9a3; §1.2 starts line 165 | bases, Sha, native restriction comparison and minimal finiteness | supplied on native objects; source transport expressly excluded, R01 |
| `TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md`, §§8.1, 9.4(c); PR 7690 at 02752b8; lines 627, 763 | `(R₀)` and compactification without a boundary condition | supplied conditionally on `(R₀)`; design retains that condition |
| `packages/AbelianDualityAndLifting/design/README.md`, §§1.1, 2.4, lines 130, 463 | group carriers, coverage, duals and tangent modules | board design supplies stated interfaces; coverage already native |
| `packages/NeronModelsAndHeights/design/README.md`, §§1.1, 2.2, 3.4, lines 131, 326, 676 | torus, models, rational components, Lie bundle and volumes | board design supplies the interfaces and the nonsplit `I₅` Check |
| `packages/NeronModelsAndHeightsPartII/design/README.md`, §§1.1, 1.6, 2.2, 2.8, 3.3–3.5, lines 115, 218, 324, 510, 579, 637, 718 | Frobenius and local polynomials, local setup, heights and Mordell–Weil | supplied as board design targets; their unconditional native statements explain removal of class assumptions |
| `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, §§1.4–1.5, 4.3, lines 486, 496, 874 | abelian-variety weights/counts and smooth projective purity | geometric normalization confirmed; does not already state the proposed arithmetic trace identity |
| `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, §§F.2.2, F.3.0, F.3, F.4.2, F.4.5, F.5–F.6, F.10.1–F.10.2b | closed-field extension, dimension/finiteness, adic realization, duality, Frobenius | hypotheses cover the smooth projective uses; F.5/F.6 retain invertible coefficients and appropriate finiteness |
| `TauCetiRoadmap/InverseGaloisAndArithmeticFundamentalGroups/README.md`, §IG.0.T3, line 196 | trace formula for all powers | supplies geometric trace formula, converted in Addition 1 |
| `TauCetiRoadmap/GL2AutomorphicRepresentationsAndTransfer/README.md`, §§R17.6.3a–R17.6.3b, lines 2974, 3008 | proper trace and contracting local terms | supports the semi-fixed-point route after composing with absolute Frobenius |
| `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §§2.1, 2.5, 2.6, 2.11, lines 4719, 4896, 4982, 5458 | cohomology pullback, Godement, coherent finiteness, Kummer | native comparison inputs; proposed additional compatibility has a valid home |
| `TauCetiRoadmap/SieveMethodsAndPrimePatterns/README.md`, §5.4, line 3454; `TauCetiRoadmap/WeilConjectures/README.md`, §0.2, line 104 | affine uniform bounds and Frobenius-orbit counts | cited inputs rather than new ownership claims |
| `TauCetiRoadmap/JacobianChallenge/README.md`, §E.2, line 935; `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md`, §0.31, line 530 | projectivity; comparison with model heights over algebraically closed constants | field restriction of the latter is explicitly distinguished from the finite-constant-field height supplier |

Both planned additions have owners on main and existing destination layers. `arith-normalised-weil` is a general smooth-projective, pure-dimension statement in DeligneWeightsAndPurity Layer DWP.4, not just the torus case; Poincaré duality converts inverse eigenvalues into the `q^(−d)`-scaled complementary eigenvalues. `godement-sheafh-naturality` belongs to SchemeAndStackFoundations Layer 2 and adds compatibility beyond the pinned topological comparisons. Both appear in `plan.json` and under their suppliers in the README. Neither is a missing unit at the design stage. The second remains insufficient for R01's additional source-site identification.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, and TateShafarevichFiniteness. The first owns the native BSD statement and headline, PartII the Picard variety and retracts, PartIII Sha and minimal finiteness; this design cites them. The twisted-bundle roadmaps use the Kummer and weight objects owned by SchemeAndStackFoundations and DeligneWeightsAndPurity, also cited here. TateShafarevichFiniteness concerns number-field reductions, not this function-field torus theorem. No second owner of the analytic sign/continuation construction was found.

Downstream use: rational continuation and leading coefficient, 7 clauses: degree data and divisibility → §2.5(d), with base specialization from DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; normalized fractions → TransferToTheTorus §1.2 (head unverified); local factors and trace identity → NeronModelsAndHeightsPartII §§1.1, 1.6 and TransferToTheTorus §1.3 (latter head unverified); unconditional germ → §2.3; contraction → §2.5(a), (b); arbitrary continuation → §1.1(b), §2.5(c); order and coefficient `a(log p)^r` → §2.4(c), §2.5(c). This is the analytic headline of the Summary.

Downstream use: one-primary implication over every base, 8 clauses: base and Sha → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1–1.2; prime including `p` → §1.2; dual and models → AbelianDualityAndLifting §2.4 and NeronModelsAndHeights §2.2; finite generation and regulator → NeronModelsAndHeightsPartII §§3.3–3.4; families/transfer → TransferToTheTorus §§1.1, 1.4–1.5 (head unverified); restoring ends → §4.10(e); formula comparison → §4.10(f); leading term for every continuation and all ten Claim fields → §4.10(g)–(i). The alternative native route is §5.15 using DivisorClassesOnSurfacesOverFiniteFields §10.7(c). This is the filed end-goal input.

Downstream use: comparison to the formal headline, 10 clauses corresponding to §5.12(a)–(j): bases/completions → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; coverage → AbelianDualityAndLifting §1.1(a2); native Sha restriction data → PartIII §1.2(e), but source Sha transport → R01; points/heights → NeronModelsAndHeightsPartII §§3.3–3.5; duality/degrees → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 and the degree normalization in §5.12(e); local setup/L-function → NeronModelsAndHeightsPartII §§2.2(g), 2.8 and §2.5; models/components → NeronModelsAndHeights §2.2(d); native Lie volume → NeronModelsAndHeights §3.4 and §4.10(a), but source cohomology transport → R01; standard native packages → DivisorClassesOnSurfacesOverFiniteFields §§10.1–10.2, with their source comparison covered by R01; nine-clause assembly → §5.12(j) and the owner's §10.7. Thus the native statement is substantially specified, but the filed source comparison is not delivered.

Filed text: 14 sections compared; departures: R01, R04.

Source independence: 20 prose/statement passages compared with 3 readable sources; no copied nonmathematical passage found. OAI26lib has the largest share: 18 of 23 keyed citation groups in the README, counting each grouped citation once and excluding bibliography entries and mentions without a locator (OAI26TCD: 2; MilneADT: 1; KT03: 2). It also supplies 47 of 49 target locator entries in the plan. Its module arrangement was compared with the roadmap: independent. The source files do not have a book-style contents page; their module headings and imports supply the comparison. KT03's wording could not be compared because its text is uncertified.

In particular, the internal predicates, the analytic continuation, the degree-one correction, the sign argument and the comparison were compared at their locators, together with the opening motivation, Frobenius convention, status paragraph, Euler-product proof paragraph and the two additions. The source's `Sign` material is divided between §§3.6 and 3.9; `BirchSwinnertonDyer` material is divided among Layers 1, 4 and 5; §3.8 combines Weil, Arith and MainTerms. The dependency chain correction → two main terms → quasi-projective estimate → sign is mathematical. The Euler theorem's forward dependence on §2.4 also shows that this is not a copied file sequence. No imported table, figure, exercise list or numerical dataset was found.

Research link: This is arithmetic geometry serving the function-field Birch–Swinnerton-Dyer formula and Tate's divisor conjecture. OAI26TCD (OpenAI, 2026), Theorem 1.2 and §13, explicitly connects these goals and cites Kato–Trihan (2003); Milne (2006), III Corollary 9.7, supplies the Jacobian comparison. This line rests on those texts and the README's stated end goal.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI mathematics collection's formalized BSD, sign and comparison statements despite its unrefereed status. The field is arithmetic geometry. OAI26TCD's bibliography records Kato–Trihan, Inventiones Mathematicae 153 (2003); MilneADT supplies the classical context. No identified personal-author match was available; the lowest layer uses native schemes, polynomials and sheaf cohomology.

## Filed text

The filing is board issue 45413. Its original numbered sections are compared below; this table does not reinterpret its source-object convention as a native-object convention.

| filed section | place in design | disposition |
|---|---|---|
| §1, internal predicates and class | §1.1 | formulas and fields reworded; native carrier replacement omits the filed identification, R01 |
| §2, one-primary class | §1.2 | reworded, including `ℓ=p` and the conditional route; source/native distinction subject to R01 |
| §3, counting and Euler product | §2.3(a)–(c) | reworded; conditional Frobenius hypothesis retained |
| §4, ghost components and positivity | §2.4 | reworded, including total division and signed lead order |
| §5, germ and continuation | §2.5(a)–(c) | reworded; contraction and `log p` coefficient retained |
| §6, point counts on torus | §3.6(a), (b) | reworded; R02 is an error in an added Check |
| §7, correction | §3.7(a) | reworded; Picard, Frobenius, universal-closedness and cohomology hypotheses retained |
| §8, Weil and two main terms; Addition 1 | §3.8(a), (b); supplier contract for Addition 1 | reworded; planned general arithmetic-normalization statement retained |
| §9, quasi-projective estimate and sign | §3.9(a), (b) | reworded; resolution and named classes retained |
| §10, six-class deduction | §4.10(a)–(i) | reworded; all end factors and ten Claim fields retained |
| §11, internal statement | §4.11 | reworded; one-primary and minimal-finiteness hypotheses retained |
| §12, source-to-statement comparison; Addition 2 | §5.12 and supplier contract for Addition 2 | NOT CARRIED in its filed form: native-to-statement comparison substitutes for source-to-statement comparison, R01; Addition 2 itself is retained |
| §13, headline and status | §5.13 | cited: DivisorClassesOnSurfacesOverFiniteFields §10.8; conditional form and source closed-term status retained, but the cited bridge is affected by R01 |
| §14, individual assembly correspondences | §5.14 | partly carried; unnamed family descriptions and a partial surface list replace explicit associations, R04 |

The Summary retains the filed end goal: finite Sha and the rank/leading-coefficient formula in DivisorClassesOnSurfacesOverFiniteFields. References to that owner's old §3 and §§12–13 follow the same material into its present §§10.4 and 10.7–10.8; this is not a reassignment to another owner. No earlier corrected finding changes the filed specification in this round.

## Beyond the filed text

The added targets are §2.3(d), the domain form of rotation and generic degree-data form §2.5(d), the arbitrary-base bound §3.6(c), the native unconditional correction §3.7(b), arbitrary-finite-field two-main-term and native Weil instances §3.8(c), (d), §3.9(c), the transfer-only deduction §4.10(j), and the Kato–Trihan/native internal route §5.15. They use the named general suppliers rather than restricting to selected primes. Additional Checks include the incorrect assertions R02–R03. The Milne comparison is also added; its assumptions are right and its middle phrase needs C01. The conventions' global replacement of source objects is not an innocuous generalization: R01 records that departure separately.

## Not verifiable

- KT03, main theorem of Chapter I, p. 541: settled uncertified/paywalled in `packages/FunctionFieldLeadingTermsPartIV/sources.toml`. Its direct theorem text, exact page and wording were not independently read. The existing owner and the secondary discussions were read; no new request for this settled source was made.
- Current numbered supplier interfaces for TransferToTheTorus and FunctionFieldLeadingTerms: target/filed board material exists, but no readable current design or open/main README was available. The board package index was consulted before recording this limitation. No finding asserts nonexistence of either roadmap.
- Lean elaboration, fully qualified native signatures and padding probes: not available in this lane, and no design-stage `Suggested.lean` was submitted. Reading source proof terms is not a build of that development.
- The source collection's full formal proof was not rebuilt or audited recursively. Closed-term status here means the named declarations and their applications were read at the recorded source commit.

Automatic checks set aside as false positives: section-check “no roadmap has that name” lines for AbelianDualityAndLifting, NeronModelsAndHeights and NeronModelsAndHeightsPartII are contradicted by the board designs and sections listed above. The analogous messages for TransferToTheTorus and FunctionFieldLeadingTerms are unresolved as interface checks, not adopted as findings of nonexistence. No upward or cycle message was set aside. Planned supplier additions are not missing deliveries.

Dependency-check output:

```text
candidate: FunctionFieldLeadingTermsPartIV is not in the merge order yet; checked as if placed after NeronModelsAndHeightsPartII (the intake inserts it when its design is accepted)
depcheck: 168 roadmaps, 1052 edges, 0 problem(s)
```

Section-check output (unaltered messages, split only for readability):

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:241: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:241: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:241: NeronModelsAndHeights §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:242: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:242: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:381: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:382: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:382: FunctionFieldLeadingTerms §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:382: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:382: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:382: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:444: FunctionFieldLeadingTerms §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:444: FunctionFieldLeadingTerms §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:444: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:500: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:564: NeronModelsAndHeights §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:564: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:564: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:565: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:612: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:612: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:613: FunctionFieldLeadingTerms §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:613: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:694: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:695: TransferToTheTorus §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:753: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:753: FunctionFieldLeadingTerms §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:753: NeronModelsAndHeights §1.1: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:753: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:862: NeronModelsAndHeightsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:862: NeronModelsAndHeightsPartII §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:862: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:862: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:862: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:863: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:863: NeronModelsAndHeights §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:863: TransferToTheTorus §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:863: TransferToTheTorus §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:863: TransferToTheTorus §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:863: TransferToTheTorus §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:864: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:864: FunctionFieldLeadingTerms §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:892: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1029: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1029: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1029: NeronModelsAndHeightsPartII §2.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1029: NeronModelsAndHeightsPartII §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1029: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1029: NeronModelsAndHeightsPartII §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1030: AbelianDualityAndLifting §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1131: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1131: NeronModelsAndHeightsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1131: NeronModelsAndHeightsPartII §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md:1131: NeronModelsAndHeightsPartII §3.5: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 54 finding(s) against 9ce5d6fa47f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Source issues

- none

## For the human reviewers

- KT03's direct text remains uncertified at its settled locator; the native supplier statement and Milne's narrower Jacobian result were readable. No new access or licence determination was made.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "81db33c85e5cea6cf6e87f4c6937f66dbd260b78", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartIV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
