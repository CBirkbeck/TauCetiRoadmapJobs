<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41682#issuecomment-7921109663 -->
Review (codex) of 281f783

Verdict: needs_changes

**Source independence:** 20 selected passages compared with 4 source keys (the 15 sampled sections, plus 1.1, 1.2, 11.3, 13.2 and 15.2; Fritz additionally in 8.1). No copied prose identified. Largest share OAI26lib: 32 of 35 Locators paragraphs, counting one paragraph once per source. Its source is a module collection, not a monograph with a table of contents: module headings/imports were compared. The design interleaves Exact, Cube/Coffer, Core, Extract, Cloud and Parity according to its prerequisites; it does not reproduce a contiguous source chapter sequence. A whole-repository arrangement comparison was not completed.

**Research link:** OpenAI (2026), OAI26lib Exact/Exists and Parity/Correction, supplies the flat-to-anchor and anchor-to-thermal constructions underlying arithmetic tensor-price comparisons. ACT Theorem A.1 and OAI26RHE Theorem 3.27 state the related adelic and Euclidean product formulas; this link rests on the opened declarations and manuscript statements.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the opened openai/math declarations carry anchors, candidates, thermal families and multiplicative extraction. That decision covers the unrefereed status and research-fit questions for these constructions. The field is mathematics (arithmetic tensor geometry, convexity and probability); the pinned product formula and measure APIs provide the lower layers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The tilt route reverses the inequality supplied by its supporting function.

   The proposed ConvexAnalysisAndDuality addition does not yet have the claimed complete proof. In its route, packages/ArithmeticTensorProductFormulaPartIII/design/README.md line 1108, g ≤ f and g(u) = f(u) imply f(u) − f(u − x_i) ≤ g(u) − g(u − x_i), whereas the text asserts ≥. Take G = ℝ², f the Euclidean norm, x₁ = (1,0), x₂ = (0,1), and u = (1,1). The first tilt at u is already the linear function g(z) = (z₁+z₂)/√2, so subsequent tilts leave it unchanged. Each asserted comparison reads √2 − 1 ≥ 1/√2, or approximately 0.414214 ≥ 0.707107, which is false. These data satisfy the theorem's premise with b = 2 by the triangle inequality; the counterexample concerns the proof step, not the theorem.

   Keep the theorem and replace the final comparison by preservation of the slope premise under each tilt: evaluate the premise at z+n·y, subtract the common n·φ(y) terms, and pass to the finite sum of limits. The resulting g satisfies Σ_i(g(z)−g(z−x_i)) ≤ b. Additivity along each x_i then gives f(u)=g(u)=Σ_i g(x_i)≤b. This is precisely the missing mechanism in OAI26lib, HeckeWeil/T/Parity/Tilt.lean, Sublinear.tilt_slope (extraction lines 90–94) and Sublinear.slope (98–112). On the counterexample the repaired sum is √2 ≤ 2. Carry that preservation step into the tilt entry of design/plan.json as well.

2. **F02** (P2) Tensoring with an empty spectator does not preserve the operator norm.

   The compatibility route must cover every finite spectator in the cost definition. In 14.1, packages/ArithmeticTensorProductFormulaPartIII/design/README.md line 847, the assertion that ι(A) ⊗ 1 has the operator norm of ι(A) fails when the spectator index set is empty. Take A = [1] over ℝ: its operator norm is 1, but tensoring with the identity of the zero-dimensional space gives the zero operator on that space, of norm 0. Empty layouts are expressly allowed in packages/ArithmeticTensorProductFormula/design/README.md §2.2, line 231; its §2.1, line 207, assigns norm 0 to a matrix with empty domain. Section 1.2 of the design quantifies over every finite Z.

   Restore “operator norm at most that of ι(A),” as in the filed text, §14 of board issue 40701. That is all inherited costs require; the empty case becomes 0 ≤ 1 and the nonempty identity spectator gives equality. No nonemptiness restriction should be added to costs.

3. **F03** (P2) The sum of the place weights in the non-example need not be one.

   The non-example in 4.1 gives a false equality for its stated finite sets of places. In packages/ArithmeticTensorProductFormulaPartIII/design/README.md line 288, a_v = −1 at every v in s is said to give Σ n_v a_v = −1. For K = ℚ and s = {∞,2}, both weights are 1, so that sum is −2. Only the sum of the infinite-place weights is necessarily 1.

   Replace the equality by Σ n_v a_v = −Σ_(v∈s)n_v ≤ −1 < 0, or explicitly take s to consist of the infinite places. The claimed failure of the height predicate is unchanged: Z=T^⊗n has error 0, and the corrected example still contradicts a nonnegative sum.

4. **F04** (P2) The continuity Check computes the difference of the norms incorrectly.

   The numerical witness in 14.1 does not evaluate its own formula. In packages/ArithmeticTensorProductFormulaPartIII/design/README.md line 866, T=(3,4) and T′=(3,0) have norms 5 and 3, while T−T′=(0,4) has norm 4. Thus the displayed reverse-triangle inequality reads 2 ≤ 4, not 1 ≤ 4. Change that one number; the theorem and the chosen Check remain valid.

**Summary.** Changes are needed: the proposed tilt proof reverses an inequality, and the compatibility proof asserts an operator-norm equality that fails for an empty spectator. Two Checks also give incorrect numerical values. There are four P2 findings, no small corrections and no format notes; the dependency and section checks pass, and the sampled source statements support the principal constructions, subject to the verification limits below.

## Verified sound

Read all 35 numbered design sections and the proposed supplier statements, and compared the 16 numbered sections of the filed text. No earlier review or maintainer notes were supplied. The findings above concern explicit false sentences, not a claim that the headline existence theorems are false. No algorithmic target, copied source passage, sorry'd data, set_option, or machine path was found in the design. This is a design, with no Suggested.lean under review: package-only padding, import, binder and elaboration checks do not yet apply.

The four headline groups in the opening are: thermal families from a rational flat (15.1); AP/BAP given flats and their planar consequence (15.2–15.3); recognition from a crude bound (3.2); dominated multiplicative extraction (8.1). Sections 7.2 and 14.1 are the two principal intermediate existence results. In the package, 8.1 is statable on native monoids and real functions without the tensor infrastructure; the other headlines require the actual tariff/layout/price definitions and must not be replaced by arbitrary predicates.

### Adversarial computations

These are mathematical spot checks, not proofs of the general statements. Values of logarithms are natural unless explicitly marked bits. The table covers the seeded sample, all headline groups and every finding.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 coefficient fields | ℚ(i), v above 2, x=1+i | standard extension: abs(x)=1/√2; squared Mathlib norm=1/2; abs(x²)=1/2 | normalisation consistent | none |
| 1.2 costs | one-dimensional identity, then zero operator | identity cost 0; composition 0+0=0; zero output −∞≤input | consistent | none |
| 1.3 thermal/product clauses | x=1+i over ℚ(i), t=1 | infinite gain ln√2; finite gain −ln√2; sum 0 | consistent | none |
| 1.4 compactness bounds | one site, T=(3,4), flag on/off | ln4≤ln5≤ln5; flag off ln4=ln4 | bounds separate the flags | none |
| 2.1 pull-back of a flat | dilation by 2, wire endpoints 0,3 | pulled-back distance 6 versus required 3; multiplying price by 1/2 restores 3 | isometry hypothesis matters | none |
| 3.1 shared-bit rate | one-site ℓ², λ=1 | ln√2/ln2=1/2 | correct | none |
| 3.2 recognition | two identical scalar summands, λ=1 | ln2 versus soft_(1/2)(0,0)=ln2/2; soft_1(0,0)=ln2 | extra folding width needed | none |
| 3.3 price rate | cold wire of length 3, two labels | value 3ln2; rate 3=W({a,b})+0 | correct | none |
| 4.1 height predicate | Q=−∞, ℚ, s={∞,2}, a_v=−1 | error 0≤e^(−n); weighted sum −2, not −1 | false Check equality | R03 |
| 4.2 subadditivity | a wire, displacements 1 and −1 | combined distance 0≤1+1=2 | consistent | none |
| 4.3 added infinite term | integral T=(1,1) over ℚ | log₂ norm∞=log₂√2=1/2; finite term 0 | resulting bound 1/2≥0 | none |
| 5.1 square-device outline | E={0} | all distances 0, required unit distance 1 | no outline, as claimed | none |
| 5.2 composition | J=1, menu {(1,x)}, x∈V | word x^⊗n tests itself with one test: entropy log₂1=0≤εn | consistent special case | none |
| 5.3 height from devices | one-site T=1, δ>0 | nonzero Z has H(Z)=0>−nδ for n>0; Z=0 gives norm error 1 | rates ≥0, sum ≥0 | none |
| 6.1 CN inequality | ℓ¹ square x=(0,0), y=(1,1), o=(1,0), z=(0,1) | left 4; right (1+1)/2−4/4=0 | excludes ℓ¹ | none |
| 6.2 homogeneity | right-triangle binary label, dilation 3 | (2+√2)/2=1.707107 bits; scaled 5.121320=3 times original | consistent | none |
| 6.3 positive dimension | E={0} | minimal zero price has wire 0; outline still requires 0=1 | square assertion must exclude dimension 0 | exclusion present |
| 7.1 exact-price conversion | length-3 binary wire | ln2·3log₂2=3ln2 | bits/nats agree | none |
| 7.2 anchor conversion | saving δ=1 bit | new saving ln2>0; −1 bit rate becomes −ln2 | positivity and sign preserved | none |
| 8.1 eigenvector | p(g^n)=(2^n+1)/2, n=1,2 | p(g)=1.5≤q(g)=2; p(g²)=2.5≤q(g²)=4; growth limit 2 | compatible with extraction | none |
| 8.1 degenerate growth | p(g^0)=1, p(g^n)=0 for n>0 | forced q(g)=0; for b>0, 0<b^n for n≥1 | no positive eigenvalue needed | none |
| 9.1 burst | U=(1), T=(1,1), t=1 | P(T)=ln√2=0+ln2/2 | sharp | none |
| 9.2 rate bound | singleton s at infinity | width 0, rate 1/2≤0+1/2 | sharp | none |
| 10.1 extraction | one-site T=1, A=−1, B=2 | q(T)=0<1; Z=0: H(Z)=−∞≤−n; log error 0≤2n | consistent | none |
| 11.1 separation | X={*}, S=nonnegative constants | δ_* mass 1; integral of constant c is c≥0 | consistent | none |
| 11.2 cloud/climate | one-site T=1 | surplus n_v(0−0)=0; finite sum 0 | consistent | none |
| 11.3 feasibility | one-site integral T=2 over ℚ | s={∞}: ln2≥0; s={∞,2}: ln2−ln2=0 | correct finite-set direction | none |
| 12.1 summability | T=1/2 over ℚ | gains −ln2 at ∞ and +ln2 at 2; total 0 | non-integral reduction works | none |
| 13.1 grid | one direction, n=1 | two origin bits, one check; board has 2 choices, versus 4 raw choices | stated board correct | none |
| 13.2 parity upper/lower | same grid, t=1 | upper: ln√2≤2ln√2−ln2/2=ln√2; lower: 0≥2·0 | consistent | none |
| 14.1 inherited cost | A=[1], empty spectator | norm(A)=1; norm(A⊗id₀)=0 | equality false | R02 |
| 14.1 continuity | (3,4), (3,0) | abs(5−3)=2≤4 | printed left side wrong | R04 |
| 15.1 completion family | ℚ(√2), two real places | weights 1/2+1/2=1; each completion ℝ; image closure in ℂ is ℝ | real completions covered, ℂ density excluded | none |
| 15.2 AP/BAP | ℚ(i), d=2 | one infinite completion ℂ; weight 2/2=1; 2≥1 | dimensional and density inputs fit | none |
| 15.3 plane | ℚ(√−3), E=ℝ² | dim 2; infinite weight 2/2=1; planar seed at ℚ extends along ℚ→K | valid conditional composition | none |
| 16.1 scalar comparison | c=2, K=ℚ(i) | ln2 at infinity, −ln2 at the place above 2, sum 0 | scalar normalisation agrees | none |
| 16.2 logarithm conversion | c=2, λ=1 | 1 bit·ln2=ln2 nats | temperature unchanged | none |
| proposed max-norm descent | ℚ→ℚ₃, T=(1,0), U=(3,1) | a=1/3 residual norm 3; b=0 residual norm 1≤3 | consistent; field assumption needed | none |
| proposed tilt | Euclidean norm, x₁=e₁,x₂=e₂ | claimed individual bound 0.414214≥0.707107; corrected slope sum √2≤2 | route false, theorem retained | R01 |

### Sources and sampled locators

OAI26lib was read as source text at commit 25d68c0, without executing it or importing it into the pinned library. The source service fetched additional modules under the existing key and preserved the manifest entry. Line numbers below are extraction locators qualified by module, not Lean source line numbers.

| seeded section | text opened and comparison |
|---|---|
| 1.3 | OAI26lib HeckeWeil/T/Defs.lean, Thermal lines 214–230, ArithmeticPrices 249–253, BigArithmeticPrices 275–279: six clauses, totally complex hypothesis and dimension ≥2 agree. |
| 1.4 | Core/Compact.lean, compact_rules 107–110 and continuous_real 112 onward: compactness and real-coordinate topology. Source is on normed additive site spaces; the design supplies its own arbitrary-site argument. |
| 3.1 | Core/Book.lean Rules 48–58; Core/Fold.lean 26–43; Core/Shared.lean rate and ghz_eq 115–122. Empty sums add no constraint because their price is −∞. |
| 3.2 | Core/Direct.lean split 64–71, with the type and folding arguments in Core/Words.lean and Core/Fold.lean Split.crude 125 onward. Source is on normed site spaces; general sites are a design extension. |
| 3.3 | Core/Fold.lean Split.rate 106–108 and Split.crude 125–132 agree with the rate and padding term. |
| 5.1 | Cube/Spec.lean Outline 25–35, Good 48–64, Square 71–74, compared with ArithmeticTensorPricesPartII §9.0: the unit pair, finite menus and arbitrarily large N match. |
| 7.1 | Exact/Convert.lean price 144–157, subadd 162–178, exactPrice 181 onward: cold conversion and homogeneity agree. |
| 7.2 | Exact/Exists.lean anchor_exists 60–85: number field, finite-dimensional real inner product space, Nontrivial E and the rational seed are present. |
| 8.1 | ExtendedRiemannHypothesis/Price/Envelope/Extract.lean extract 65–68 and Transcendence/Schanuel/ThermalPrice/Eigenvector.lean find 215–217: commutativity, domination, unit normalisation and eventual growth conclusion agree. FritzVS2 Theorem 2.4, printed p.10, extraction 378–390, does require a semiring order and a power universal element. |
| 10.1 | Cloud/Feasible.lean candidate_for 30–36: density only at infinite v, arbitrary T, and quantifier order q then A,B then eventual n agree. |
| 11.2 | Cloud/Feasible.lean Cloud 68 and surplus 73–74; Cloud/System.lean gain 148–149, Climate 164–171: weights, regularity, stationarity and integral tensors agree. |
| 12.1 | Cloud/Arithmetic.lean Climate.arithmetic_int 33–35, gain_smul 58–60 and arithmetic 86–92: unconditional HasSum and clearing denominators agree. |
| 14.1 | Parity/Correction.lean Anchor.thermal 116–123; Cloud/Close.lean thermal 97 onward: no totally complex assumption, density at infinity, and all six thermal clauses. The false operator-norm equality is the design's strengthening, R02. |
| 15.3 | ACT Theorem A.1, printed p.6, extraction 283–312, with preceding conventions: planar and totally imaginary. It is a comparison, not a source for the design's real-place extension; the latter follows through 15.1 from the planar supplier. |
| 16.2 | OAI26RHE Definition 3.25, printed p.124, extraction 6303–6327; Theorem 3.27, printed p.125, 6342–6364. The integral-input restriction, primewise laws, joint convexity, scalar charge and binary logarithms agree. |

### Supplier resolution and ownership

ArithmeticTensorProductFormula is present as a board design in packages/ArithmeticTensorProductFormula/design/README.md, although the roadmap service does not yet list a main/open-roadmap folder for it. It is in the supplied merge order. Its §§1.3, 2.1–2.5 and 3.1–3.2 carry the cited general-site definitions. This is a board-design dependency, not a claim that those carriers are already pinned library declarations.

ArithmeticTensorPricesPartII was opened through the roadmap service, and PlanarPricesInPositiveCharacteristic at pull request 7654, head 36ed10d. The latter's §§1.2, 1.4 and 5.1–5.3, at README lines 48, 89, 416, 431 and 447, own pull-backs, conversion to local prices, convexity, shared-bit widths and minimal homogeneity. The present design cites these and adds number-field nonemptiness and the general-dimensional anchor construction. ArithmeticTensorPricesPartII §8.4, README line 776, owns the dual-test carrier, its laws, insertion, change of field and the plane; §9.0, line 819, owns planar square devices. The present square-device definition imports that definition, changing the site space explicitly.

On main, ArithmeticTensorPrices §§2.1, 8.3, 9.2 and 11.1 supply the product formula, flexible-price laws, moving-leg bounds and the finite-place height predicate. The proposed adelic predicate is stronger and is explicitly assigned to its §11.4. PadicFunctionalAnalysis Layer 1 ends at §1.4, and ConvexAnalysisAndDuality Layer 3 does not yet contain §3.9: the full proposed statements are in this design's supplier contracts. Their absence from main is not treated as an already-existing supplier declaration. They must be materialised as additions at the package stage, with R01 repaired.

The table resolves each roadmap item of the numbered sections' Needs clauses. “Board” means the Part I design just identified; “proposed” means the full addition in this design, not an existing main section. A list of ids in a row is the single list citation in that Needs clause.

| section | cites | found | states what is used? | note |
| 1.1 | ArithmeticTensorProductFormula §2.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.2 | ArithmeticTensorProductFormula §2.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.2 | ArithmeticTensorProductFormula §2.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.2 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.3 | ArithmeticTensorProductFormula §1.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.3 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.4 | ArithmeticTensorProductFormula §2.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.4 | ArithmeticTensorProductFormula §2.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 1.4 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 2.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 2.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | pull-backs, local-price conversion, convexity or minimal homogeneity |
| 3.1 | ArithmeticTensorProductFormula §2.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.1 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.1 | ArithmeticTensorProductFormula §3.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.1 | ArithmeticTensorProductFormula §3.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.2 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.2 | ArithmeticTensorProductFormula §3.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.2 | LargeDeviations §6.1 | yes | yes | §6.1, lines 750–771; number of types, sample-size shift n+1→n |
| 3.3 | ArithmeticTensorProductFormula §1.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.3 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.3 | ArithmeticTensorProductFormula §3.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 3.3 | ArithmeticTensorProductFormula §3.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 4.1 | ArithmeticTensorProductFormula §2.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 4.2 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 4.3 | ArithmeticTensorPrices §8.3 | yes | yes | product formula and local/height predicates |
| 4.3 | ArithmeticTensorPrices §11.1 | yes | yes | product formula and local/height predicates |
| 4.3 | ArithmeticTensorProductFormula §2.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 4.3 | ArithmeticTensorProductFormula §2.4 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 5.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 5.1 | ArithmeticTensorPricesPartII §9.0 | yes | yes | dual tests, means, wire geometry or planar devices |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 5.3 | ArithmeticTensorPrices §2.1 | yes | yes | product formula and local/height predicates |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 5.3 | ArithmeticTensorPricesPartII §9.0 | yes | yes | dual tests, means, wire geometry or planar devices |
| 6.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes | dual tests, means, wire geometry or planar devices |
| 6.1 | ArithmeticTensorPricesPartII §6.2 | yes | yes | dual tests, means, wire geometry or planar devices |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 6.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3 | yes | yes | pull-backs, local-price conversion, convexity or minimal homogeneity |
| 6.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | dual tests, means, wire geometry or planar devices |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 6.3 | ArithmeticTensorPricesPartII §9.0 | yes | yes | dual tests, means, wire geometry or planar devices |
| 7.1 | ArithmeticTensorProductFormula §1.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 7.1 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 7.1 | ArithmeticTensorProductFormula §2.4 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 7.1 | ArithmeticTensorPrices §9.2 | yes | yes | product formula and local/height predicates |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | yes | yes | dual tests, means, wire geometry or planar devices |
| 7.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |
| 7.1 | PlanarPricesInPositiveCharacteristic §1.4 | yes | yes | pull-backs, local-price conversion, convexity or minimal homogeneity |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.1 | yes | yes | pull-backs, local-price conversion, convexity or minimal homogeneity |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.2 | yes | yes | pull-backs, local-price conversion, convexity or minimal homogeneity |
| 9.1 | ArithmeticTensorProductFormula §2.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 9.1 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 9.2 | ArithmeticTensorProductFormula §1.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 9.2 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 9.2 | ArithmeticTensorProductFormula §3.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 9.2 | ArithmeticTensorProductFormula §3.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 10.1 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 10.1 | ArithmeticTensorProductFormula §3.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes | yes | dual tests, means, wire geometry or planar devices |
| 11.1 | ClassicalErgodicTheory §0.6 | yes | yes | §0.6, lines 353–363; nonemptiness follows from 0∈S |
| 11.1 | AmenableGroups §9.2 | yes | yes | §9.2, lines 1293–1310; affine commuting push-forwards |
| 11.3 | ArithmeticTensorPrices §2.1 | yes | yes | product formula and local/height predicates |
| 12.1 | ArithmeticTensorPrices §2.1 | yes | yes | product formula and local/height predicates |
| 12.1 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 13.1 | ArithmeticTensorProductFormula §2.2 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 13.1 | ArithmeticTensorProductFormula §3.1 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 13.2 | ArithmeticTensorProductFormula §1.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 13.2 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 14.1 | ArithmeticTensorProductFormula §2.3 | board | yes | §§1.3, 2.1–2.5, 3.1–3.2 as appropriate |
| 15.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | dual tests, means, wire geometry or planar devices |

The proposed ArithmeticTensorPrices §11.4 also cites its §§2.1, 8.3 and 11.1, which give exactly the norms, flexible-price conventions and two weaker predicates used in its implications. The proposed tilt section cites ConvexAnalysisAndDuality §3.1 (README line 414): that is the vector-space directional derivative, and does not by itself prove the abelian-group theorem. The design's separate group argument is therefore necessary and is the subject of R01. The max-norm addition has only library needs and its pivot argument is independent of completeness.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPrices (the distinct names in all three closest-roadmap lists); dual-test laws and planar devices belong to ArithmeticTensorPricesPartII, convexity/shared-bit widths/minimal homogeneity to PlanarPricesInPositiveCharacteristic, local prices and the finite-place height predicate to ArithmeticTensorPrices; thermal families, candidates and the anchor-to-climate construction are owned here. No second-copy claim was established. The overlap data reports no dropped supplier id or conflicting head for this roadmap.

### Mechanical checks

Dependency check output:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 236 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Opened pinned declarations include Mathlib/MeasureTheory/Measure/Regular.lean, InnerRegularCompactLTTop.map_of_continuous, line 994 (Borel spaces and continuity); Mathlib/MeasureTheory/Measure/Support.lean, support_mem_ae_of_regular, line 177; Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean, FinitePlace.norm_embedding, line 192; Mathlib/NumberTheory/NumberField/Completion/InfinitePlace.lean, denseRange_coe, line 192, isometry_extensionEmbedding, line 257, and surjective_extensionEmbedding_of_isComplex, line 297; TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean, hasFiniteMulSupport_normAbs, line 323, and finprod_normAbs_eq_one, line 329; TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean, softMaximum, line 51. The product formula is multiplicative at the pin; finite support and positivity justify the stated logarithmic consequence. The soft maximum is log(partition)/β, so β=1/w agrees for w>0; w=0 is a separate convention.

Downstream use: 15.1, 5 clauses: number field/coefficient norms → 1.1; positive-dimensional rational flat → 2.1; one exact anchor chosen independently of k,t → 7.2; every family dense at infinity and every t>0 → 14.1; six thermal requirements → 1.3 and 14.1, with summability → 12.1. R01 and R02 affect routes supplying this chain.

Downstream use: AP/BAP, 4 clauses: totally complex K → 1.1; dimensions d≥2 or dim E≥2 → 1.3(e); fixed H before quantifying t → 15.1; ℂ-family/extended family density → 1.1 and OAI26lib Prices.lean completion_dense/big_dense. The planar seed is ArithmeticTensorPricesPartII §8.4(d), used only in 15.3.

Downstream use: dominated extraction, 4 clauses: commutative monoid and unit-normalised nonnegative p → 8.1; orbitwise growth bounds → 8.1 cone slice; preservation of linear orbit inequalities → 8.1 domination; multiplicativity and eventual exponential bound → 8.1 steps 4–5 and OAI26lib extract. This interface matches the envelope use in 10.1.

Filed text: 16 sections compared; departures: none in the filed theorem statements, hypotheses or statuses. R02 also restores the filed proof inequality.

## Filed text

All rows refer to the filed text of board issue 40701. The design makes the originally grouped sections into numbered subsections without deleting their mathematics.

| filed section | design location | comparison |
|---|---|---|
| 1 | 1.1–1.3 | reworded; all six thermal clauses retained |
| 2 | 2.1 | reworded; flat and isometric pull-back retained |
| 3 | 3.1–3.3 | reworded; arbitrary-site extension also includes the filed normed-space form |
| 4 | 4.1–4.3 and proposed §11.4 | reworded; both comparison predicates retained |
| 5 | 5.1–5.3 | moved: composition addition is now 5.2 |
| 6 | 6.1–6.3 | reworded; CN input stated locally as the brief assigns it |
| 7 | 7.1–7.2 | reworded; exactness, subadditivity and anchor retained |
| 8 | 8.1 | reworded; eigenvector statement and status retained |
| 9 | 9.1–9.2 | reworded; fairness, rate bound and compactness retained |
| 10 | 10.1 and proposed §1.5 | reworded; extraction and descent retained |
| 11 | 11.1–11.3 | moved: invariant probability addition stated locally |
| 12 | 12.1 | reworded; unconditional summability retained |
| 13 | 13.1–13.2 and proposed §3.9 | reworded; all four parity clauses retained; added tilt proof needs R01 |
| 14 | 14.1 | reworded theorem; source hypotheses retained; proof correction R02 |
| 15 | 15.1–15.2 | reworded; both given-flat results retained |
| 16 | 16.1–16.2 | reworded; manuscripts' status and comparisons retained |

The filed PlanarPricesInPositiveCharacteristic §4 citations follow the corresponding material to §§1.2, 1.4 and 5.1–5.3. The treatment of the planned second part's crude-price and CN inputs follows the ownership assignments in this review's brief; it is not a new assertion that that supplier already exists.

## Beyond the filed text

Added: explicit compactness bounds (1.4); arbitrary-site forms in Layer 3; the separately stated CN input (6.1); dimension-by-dimension AP/BAP and the planar consequence (15.2(c), 15.3); the Fritz comparison; additional Checks, pinned-library normalisations, and expanded proofs of the three supplier additions. These additions were included in the review, in particular R01–R04.

Source independence: 20 selected passages compared with 4 source keys (the 15 sampled sections, plus 1.1, 1.2, 11.3, 13.2 and 15.2; Fritz additionally in 8.1). No copied prose identified. Largest share OAI26lib: 32 of 35 Locators paragraphs, counting one paragraph once per source. Its source is a module collection, not a monograph with a table of contents: module headings/imports were compared. The design interleaves Exact, Cube/Coffer, Core, Extract, Cloud and Parity according to its prerequisites; it does not reproduce a contiguous source chapter sequence. A whole-repository arrangement comparison was not completed.

Research link: OpenAI (2026), OAI26lib Exact/Exists and Parity/Correction, supplies the flat-to-anchor and anchor-to-thermal constructions underlying arithmetic tensor-price comparisons. ACT Theorem A.1 and OAI26RHE Theorem 3.27 state the related adelic and Euclidean product formulas; this link rests on the opened declarations and manuscript statements.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the opened openai/math declarations carry anchors, candidates, thermal families and multiplicative extraction. That decision covers the unrefereed status and research-fit questions for these constructions. The field is mathematics (arithmetic tensor geometry, convexity and probability); the pinned product formula and measure APIs provide the lower layers.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; no Suggested.lean is supplied). No one-tactic probe or #check experiment was run, and no build success is claimed.
- The external formal library was read, not built. This report does not certify its transitive axiom footprint or all detailed proofs below its declarations.
- The full bond/vault/cash/finance proofs, Cube/Micro and MicroConclusion proofs, the parity rotation/restriction proofs, and every transitive dependency of the sampled declarations were not independently verified. The sampled declaration comparisons above do not certify those unread bodies. The design labels these routes T2; a later review must not treat this report as computed verification of those steps.
- Exhaustive negative duplication claims for every object and every pinned declaration, and a whole-repository source-arrangement audit, are not certified. The overlap conclusion is confined to the named scopes and supplied overlap information.
- Automatic checks set aside as false positives: none. Planned supplier additions were read as proposed design content, not as declarations already present on main.

## Source issues

- none

## For the human reviewers

- The external Lean development was not built, and a complete source-repository arrangement comparison was not made. The scope decision applies to its formal constructions; the report does not independently certify the repository's complete proof chain.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "281f7837aa0d4f8816483ef39bf4234bb8f975d1", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
