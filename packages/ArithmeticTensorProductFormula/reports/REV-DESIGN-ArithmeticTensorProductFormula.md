<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41108#issuecomment-7908156850 -->
Review (codex) of f935337

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources (the 16 sampled targets and additional prose in §§3.2, 5.2, 8.1, 10.1 and 12.1); no copied expressive passage found. OAI26lib has the largest share, appearing in 48 of the 49 section locator blocks. Its module headings/import structure and OAI26RHE's tensor-chapter contents were compared with the design. The manuscript orders the mask/Bose material before its later score/volume sections; the design does not reproduce that run. The library-related order is mathematically forced by the Needs chain: widths → tariffs/prices → scores → generators/limits → volumes, and Bose/features → masks/root extraction → switch estimate. General clauses 1.2, 7.4, 9.2, 11.5 and 12.1 have their own statements and derivations. No source table, figure, exercise list or numerical dataset is reproduced.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor-geometry development behind the arithmetic and Euclidean product formulas. This connection is supported by the source declarations and manuscript, not inferred from the roadmap's title alone.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting the publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. The bottom interfaces are pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

1. **F01** (P1) The layout dictionary is false for the empty carrier.

   The claimed gluing bijection cannot supply the advertised dictionary on all the carriers that the definition admits. In `packages/ArithmeticTensorProductFormula/design/README.md`, §2.2, lines 227–237, X may be empty, but the map from X to the product of its classes over its support is said to be bijective without qualification. For X = ∅ every relation is the full relation, so the support is empty. The domain has cardinality 0 and the empty product has cardinality 1. Moreover, with an empty set of sites the stated unconditional gluing axiom asks the unique empty choice to have a representative in ∅.

   OAI26lib, `Transcendence/Tensor/Layout.lean`, `Layout` and its introductory explanation (lines 25–43), makes gluing conditional on an element of X and restricts the product interpretation to nonempty X. Keep empty layouts, make that condition explicit, and restrict the gluing-bijection part of the dictionary to nonempty carriers. Give the empty format its zero-tensor case separately; do not identify its carrier with the empty product. The example above then gives a permitted empty layout without asserting 0 = 1. Apply the same clarification to target 2.2 of `design/plan.json` (line 291).

2. **F02** (P2) The real-valued countable soft-maximum formulas require a nonempty index set.

   The countable formulas lose the empty value specified in the Conventions. In the README, §7.4, line 992, take I = ∅ and w = 1. The exponential sum is v = 0, and the supremum of the soft maxima of finite subfamilies is −∞, whereas the displayed real expression w·ln v is undefined in ordinary real analysis and is 0 with Lean's total real logarithm. The identical omission occurs in the countable GHZ formula of §10.4, line 1393.

   OAI26lib, `HeckeWeil/Prism/Ghz.lean`, `ghz_hasSum` (lines 42–49), explicitly assumes `Nonempty I`; together with convergence this gives v > 0. Add nonemptiness to the two real-valued formulas and retain the separate empty answer −∞. This preserves arbitrary countable families. For the nonempty control I = ℕ and c_i = −i, w = 1, the common value is −ln(1 − e⁻¹) ≈ 0.458675. Mirror the change in plan targets 7.4 and 10.4 (lines 1326 and 1805).

3. **F03** (P2) The concatenation fee bound needs a positive hub coordinate.

   The second bullet of §8.1(2), README line 1063, quantifies over the J ∈ ℝ introduced at line 1055, although only the preceding wire bullet imposes J > 0. At the cold tariff, take one row, one summand, g = wire_0 shifted by 1, zero row score, empty confinement sets, and J = 0. The atom and shift rules give fee(g) = 1; the proposed right side is 0·ln(exp(1/0)) + 0 = 0 under the stated total-function conventions. Thus even a one-summand concatenation would require 1 ≤ 0. This computation uses the price axioms, not an asserted construction of a price on Site in this part.

   OAI26lib, `HeckeWeil/T/FeeAPI.lean`, `fee_concat` (lines 41–48), has the explicit hypothesis `0 < J`. Add J > 0 to this bullet, also in plan target 8.1 (line 1416). At J = 1 the same example reads 1 ≤ ln(e) = 1, so the repair removes exactly the offending case.

4. **F04** (P2) Radial antitonicity holds on positive radii, not on all real radii.

   The statement in §9.3(a), README lines 1179–1183, asserts antitonicity without a domain restriction immediately after saying the statements hold for all parameters. Set q = 0 and s = 1. By §9.1, σ_0(1,0) = β(0) = 0, while σ_0(1,1) = β(1) ≈ 0.3170835603. Antitonicity at 0 < 1 would require 0 ≥ 0.3170835603. Evenness also rules out antitonicity on the whole real line.

   OAI26lib, `HeckeWeil/Prism/KernelAPI.lean`, `scaled_anti` (line 20), states antitonicity on `Set.Ioi 0`. Say “σ_0(s, ·) is antitone on (0, ∞)” and keep the separate assigned value at zero. This also fixes plan target 9.3 (line 1578). For example β(1) ≈ 0.317084 exceeds β(2) ≈ 0.018913944, consistent with the repaired domain.

5. **F05** (P2) The identity-wire Checks need their row-cardinality qualifications.

   The Checks in §5.3, README lines 731–736, assert an identity for every identity wire and then a nonzero archimedean residual. Empty rows are permitted in §5.1. With R = ∅ the wire is the zero tensor, so its hub price is −∞, not the real value of `(√(J² + r²‖a‖²) + c_C)·ln|R|` (0 with the total logarithm). With one row the residual c_C·ln|R| is 0, contradicting the displayed “≠ 0”.

   Require R nonempty in the real hub-price identity, and require |R| ≥ 2 only for the assertion that the residual is nonzero. Keep the empty volume convention v = 0. Then the empty hub price is −∞, the one-row residual is 0, and at λ = 1 and two rows the archimedean residual is (ln 2)/2 ≈ 0.346574. The corresponding plan target is 5.3 (line 996). These changes preserve all three ranks and the intended normalization test.

6. **F06** (P2) The scalar root proof route needs the full top-tap hypothesis.

   The phrase “under a top pair c” in §11.7, README line 1586, does not specify the conditions that make its displayed Bose integral finite. OAI26lib, `HeckeWeil/Prism/Root/Scalar.lean`, `TopTap` (lines 70–72), requires c to occur among the a_i and requires each a_i either to equal c or to have strictly smaller intercept. These conditions are used by `TopTap.near` (lines 86–98) and `scalar_eq` (lines 125–126).

   The distinction matters: for c = (0,0) and a = {c,(e,0)}, with ‖e‖ = 1, c has maximal intercept but `max_i a_i − c = ⟨e,·⟩⁺`, whose B_0 integral diverges, as §9.5 itself observes. If c is merely an external upper intercept, a = {(e,−1)} gives an integrand equal to −1 at the origin and nonintegrable near it. State the two `TopTap` conditions in this sentence. With a = {c,(e,−1)}, the corrected integrand vanishes near the origin and has integral ln Z_0(1) ≈ 0.458675. The root-extraction target need not be weakened; this repairs the precise intermediate theorem its route imports.

**Summary.** The design needs changes for six findings: the empty-layout dictionary, two empty/rank boundary cases, two missing domain restrictions, and an incomplete hypothesis in the scalar root proof route. These have local repairs; they do not call for a different roadmap or narrower arithmetic scope. There is one small correction and no format notes. All 16 seeded source targets were checked, and both dependency checks passed; Lean elaboration is unavailable in this design lane.

## C01 — The scored norm should explicitly use a magnitude on real vectors.

In §3.3, README line 419, the vector inside ‖·‖_C has real coordinates e^(s(i)/λ)|x_i|, while §2.1 defines ‖·‖_C on K-vectors using the absolute value of K. For K = 𝔽₂, x = 1 and s = λ = 1, the intended answer is the real number e; there is no K-coordinate e to which that absolute value applies. OAI26lib, `HeckeWeil/T/Generator.lean`, `Tariff.Fs` (lines 64–66), uses the real-vector magnitude here. Write the two explicit real formulas, the square root of Σ_i e^(2s(i)/λ)|x_i|² and the maximum of e^(s(i)/λ)|x_i|, with empty value 0; or name that real magnitude before reusing the norm notation. This is a clarification of the intended operation, also in plan target 3.3 (line 592).

## Verified sound

The review read all 49 target records and all 13 layers, including their Checks, routes, dependencies, scope, and supplier contracts. There was no earlier review or maintainer note to reconcile. The design is repairable, contains no computational algorithm or route-specific prime restriction, and does not replace a roadmap already on main. The general nonarchimedean tariff and the full archimedean tariff are distinguished correctly. The manuscript's stronger planar switch statement is explicitly distinguished from the library's estimate in §13.1. The conditional quantification over prices is disclosed; this review does not treat the later existence theorem as already proved here.

The following computations record the adversarial pass. Equalities in price examples on Site are consequences of the stated price axioms; explicit existing price models used elsewhere are the entry-size, cut-rank, and ℓ² models at the widths specified in the README. A successful instance is a check, not a proof of the general theorem.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Gaussian width and units | empty set, singleton, unit segment | 0 = 0; Gaussian mean 0 = width 0; √(2π)/√(2π) = 1, versus unscaled 0.398942 | normalization agrees | none |
| 1.2 intrinsic volume and far hub | dimensions 1, 2, 3; S = {0,(1,0)} | c_d = 2, π, 4; in dimension 3, 4·(1/4) = 1; W(S∪{(0,J)})−J = 0.524937811 at J=10 and 0.502499938 at J=100, tending to W(S)/2 = 0.5 | agrees | none |
| 1.3 width bounds and invariance | right triangle of sides 3,4,5; translation | half-perimeter 6 ≤ 3+4 = 7; translation adds a centered linear Gaussian term of mean 0 | agrees | none |
| 1.4 hub/cloud scale | hub(100), cloud with r‖a‖=1 | distance √10001 = 100.004999875; distance/J = 1.000049999 → 1 | agrees | none |
| 2.1 tariff correction | complex two-entry atom, λ=1; cold norm | ℓ² charge of (1,1) = ln√2 = 0.346573590; soft correction c ln2 gives the same iff c=1/2; cold nonzero vector norm = 1 | agrees | none |
| 2.2 layout | three binary words; all four; empty X | missing (1,1) gives 3 representatives versus 4 possible coordinate pairs; full product 4=4; empty support product has 1 element versus 0 in X | fails at empty X | R01 |
| 2.3–2.4 nonarchimedean local-price dictionary | cold two-site identity; scalar 3 with 3-adic norm | price ln(rank I₂)=ln2=0.693147; scalar charge ln(1/3)=−1.098612; nats = ln2 times bit value | agrees away from R01's carrier issue | R01 for dictionary carrier |
| 2.5 archimedean local price | T=(3,4), λ=1, zero width | ln‖T‖₂=ln5=1.609438; using maximum would give ln4=1.386294 | separates the norm conventions | none |
| 3.1–3.2 views, boxes, scores | {00,01,10}; dense binary square | closure of {01,10} also contains 00; mixed second difference of x₁+x₂ is 0 and of x₁x₂ is 1 | separates view/layout and score/non-score | none |
| 3.3 scored price and norm | cold entry size, T=(1,1), s=(0,3); K=𝔽₂ singleton with score 1 | sector supremum=max(0,3)=3; scored real magnitude=e rather than a K-valued coordinate | price agrees; notation needs clarification | C01 |
| 4.1 zero, constants, atoms, reindexing | zero tensor; cold atom; repeat one index | zero price=−∞; nonzero scored atom max(0,3)=3; repeating scores (0,3) as (0,0,3) still gives 3 | agrees; repetitions do not sum coefficients | none |
| 4.2 faces, products, scalars, shifts | cut T=(1,1) to first entry; tensor product with itself; add score 2 | face price 0≤3; product price 6=3+3; shifted price 5=3+2; nonzero 3-adic scalar adds −ln3 | agrees | none |
| 4.3 sums and copies | two cut-rank copies scored (0,1); cancellation in characteristic 2 | soft₁(0,1)=ln(1+e)=1.313261688; 1+1=0 gives price −∞≤max(0,0)=0 at zero width | block equality and general inequality distinguished | none |
| 4.4 relocation, convexity, translation | merge the two sites of I₂; midpoint of scores (0,2),(2,0) at zero width | cut rank 2→1 gives price ln2→0; midpoint price max(1,1)=1≤(2+2)/2=2; a translation changing the cut gives ln2→0 | hypotheses on width/placement are necessary; stated guarded laws survive | none |
| 4.5 entry bound, local matrix, expansion, homogeneity | select first entry of cold (1,1); A=3I over a 3-adic field; copy by identity | 0≤0+charge(1)=0; norm(A)=1/3 and toll=−ln3; identity expansion preserves coefficients and price 0 | agrees | none |
| 4.6 scored-price limit | two cut-rank copies at scores (0,1) | a_n/n=max_k(ln C(n,k)+k)/n gives 1,1,1.032871,1.180666,1.309702 for n=1,2,3,10,1000; supremum ln(1+e)=1.313262; a₃=3.098612≥a₁+a₂=3 | consistent with superadditivity and limit, not a claim of monotonicity | none |
| 5.1 generators | empty identity, I₁, I₂; tensor I₂⊗I₂ | ranks 0,1,2 equal row counts; tensor rank 4=2·2; collapse keeps identity coefficients | agrees, including empty full generator | none |
| 5.2 tagged sum | two one-row wires at 0 | block matrix I₂ has rank 2; 0 distinguishes two column tags, giving wire_0 on two rows | agrees | none |
| 5.3 hub normalization | empty, one, two rows; J=100, r‖a‖=1 | empty hub −∞ versus real RHS 0; singleton residual 0; two-row residual (√10001−100)ln2=0.003465649; archimedean correction (ln2)/2=0.346574 | first two contradict unqualified Checks | R05 |
| 5.4 laws and tilings | point evaluation on one admitted price; identity tiling | expectation of constant 2 is 2; expectation of 1+3 is 4; identity row/column counts are equal, including 0=0 | normalization and dimensions agree | none |
| 6.1–6.2 obtainability and local steps | identity comparison; zero test rows; coefficient map I₂ | compared arrays identical, so both costs 0; empty rank is 0 on both sides; local matrix norm 1 gives charge 0 | agrees | none |
| 7.1 limit/determinants/products | wire; collapsed diagonal(1,3), 3-adic tariff | wire volume 0; two-row determinant contribution −ln3=−1.098612 in total, −(ln3)/2 per row; empty determinant 1 has charge 0 | signs and per-row factor agree | none |
| 7.2 labels/faces/comparison | one label class; identity face | class weight 1, entropy −1·ln1=0; face rank and original rank both 1, price difference 0 | agrees | none |
| 7.3 collapse, homogeneity, frames | I₂; row scalars (1,3) 3-adically | nonarchimedean collapse bound 0≤0; archimedean bound ln√2−(ln2)/2=0; determinant/row-score sum 0−ln3=−ln3 | agrees, including c_C subtraction | none |
| 7.4 finite large-width limit | q=(1/2,1/2), c=(0,2) | w ln((1+e^(2/w))/2)=1.004999917 at w=100 and 1.0004999999 at w=1000; limit Σq_i c_i=1; entropy ln2=0.693147 | agrees | none |
| 7.4 countable limit | empty I; c_i=−i on ℕ at w=1 | empty supremum −∞ versus real log 0=0; nonempty sum 1/(1−e⁻¹)=1.581977 gives log 0.458675 | empty case fails | R02 |
| 7.5 tagged sums | two one-row wire_0 generators, tag a with ‖a‖=1, r=1, cold tariff | tagged total ln2=0.693147; entropy error with unit=1 is 2ln2=1.386294 | within bound | none |
| 8.1 fees | one shifted one-row wire, J=0 then J=1 | fee 1; at J=0 soft expression 0, giving false 1≤0; at J=1 expression ln e=1 | missing positive J | R03 |
| 8.2 partition fees | R with two rows, one class, q=1/2 per row | wire row score −Jln2 gives fee J ln(2e^(−ln2))=0; weighted class volume and one-class error both 0 | agrees | none |
| 9.1 Bose density/occupations | r=0,1; q=1,2; q=0,a=1; q=3,a=0 | β(0)=0; β(1)=0.317083560; β₁=0; β₂(1)=0.014460460; Z₀(1)=1.581976707; Z₃(0)=3 | normalization agrees | none |
| 9.2 invariant measure | δ₁+δ₋₁ in dimension 1; Gaussian dimension 3; noninvariant δ_e | 1=2·1/2; 0.398942280=1.595769122·1/4; δ_e gives 1 versus 1/4 | theorem and negative control agree | none |
| 9.3 radial monotonicity and splitting | s=1,r=0,1; q=1,s>0 | monotonicity would require 0≥0.317083560; B₁+F_(0,1)=0+B₀=B₀ | monotonicity fails only as globally stated | R04 |
| 9.4 lenses/spectra | star lens τ=2; Bose lens q=0,s=τ=1; capped q=2,s=1,τ=0 | star mass 1/4 from both integrals; Bose mass 0.920673594=1/(4sinh²(1/2)); capped occupation variance 1/4; star spectrum density at τ=1,x=0 is 1/2 | agrees within scope | none |
| 9.5 hinge and homogeneous formulas | unit u,a=1,q=0; u=0; q=1,2 | hinge 0.458675145=ln Z₀(1); u=0 gives 0=0; B₁ gives 0=ln1; ∫‖x‖dB₂=4ln2=2.772588722; uncapped zero-threshold hinge diverges | normalization and restrictions agree | none |
| 10.1–10.3 features and routes | one atom, scalar 1, scores 0 and 2; identity route | cold values 0 and 2; product value 2=0+2; identity route preserves coefficients 1=1 and score 2=2 | agrees | none |
| 10.4 GHZ | binary finite family; empty countable family | value ln2=0.693147 for two zero-score words at width 1; empty value −∞ versus real RHS 0 | empty countable case fails | R02 |
| 11.1 test profiles | a scalar context of price 3; cash shifts 2,−1 | (3+2)−1=4=3+(2−1); product/shift composition gives same evaluation | agrees | none |
| 11.2 masks and taps | no branches, d(*)=3,b=−1,y=1; one branch | score −3, coefficient 1, N=0 in tap case; main (0,−1), branch (e,0), d(*)=d(1)=1 gives score −2 and coefficient 2 (0 in 𝔽₂); N=ln Z₀(1)=0.458675 | signs, multinomial and minimum profile agree | none |
| 11.3–11.4 reads/root excess | one tap at pair p; raise by empty bank | read profile p; raise=p; excess ∫(p−p)=0; empty packet maps to cash 0 | agrees | none |
| 11.5 hinge uniqueness | μ=δ₁ and μ+δ₀; B₀ projection | at x=1,a=1/2 both hinges have integral 1/2; added mass at 0 is invisible; ∫₀∞f(1,a)da=1/2 for δ₁; B₀ value π²/6=1.644934, positive second moment π²/3=3.289868 | no-mass hypothesis is essential; constants agree | none |
| 11.6 reads/packets | tap mask, no branch | N=0, profile=p, packet=tap; idempotent evaluation gives tap²=tap | checks the declared specialization | none |
| 11.7 scalar route | c=(0,0), a={c,(e,0)}; then {c,(e,−1)} | first integral ∫⟨e,x⟩⁺dB₀=∞; second integral ln Z₀(1)=0.458675 and integrand 0 near 0 | top-intercept alone is insufficient | R06 |
| 12.1 weighted bound | p=0, d=1,10,1000 | left sides 0.651011,0.065436,0.022863 ≤ 189666.054616; at forbidden p=(−δ,0), d=1000 gives 3.98109·10¹⁰ > bound | bound and domain control agree | none |
| 13.1 switch estimate | one row; a=b=0,s=−2; constant integral | Gaussian call and volume both 2, error 0; ∫_(p₁>0)(1+‖p‖)⁻⁴=π, ρ=595853.483818, C=2383470.948528 | zero-distance and rank-one cases agree; constant is universal | none |

The numerical work used the displayed formulas, not downloaded executable source. In §12.1 the six-step analytic estimate was also checked: δ≥1, ν≤1/4, δν≤1, the convex secant bound on τ over [0,1/4], and `(2+u)^7 e^(−u)≤7!e²` give exactly the stated constant. No inference of truth rests on a random trial.

The source sample resolved as follows. OAI26lib paths are relative to its `lean/OAI/NumberTheory` at commit 25d68c0; extraction line numbers below are witnesses, not proposed roadmap locators. Manuscript pages are printed pages.

| sampled target | source passage opened | result of matching hypotheses and conclusion |
|---|---|---|
| 1.1 The Gaussian width | OAI26RHE Definition 3.4, p.114; OAI26lib `HeckeWeil/T/Defs.lean`, width, lines 25–30 | √(2π), centered Gaussian and finite maximum agree; empty case supplied separately |
| 2.2 Layouts and local matrices | `Transcendence/Tensor/Layout.lean`, Layout, atom, prod, Pure, lines 25–43, 65–82, 158–182; `HeckeWeil/T/Defs.lean`, IsLocal | local product structure agrees; source's nonempty qualification is missing: R01 |
| 4.1 Finiteness, constants, atoms and reindexing | `HeckeWeil/T/ScoreAPI.lean`, beginning of ScoreRules; `HeckeWeil/T/Generator.lean`, Full, score, Fs | full tariff, separating view, nonzero tensor, constant shift, atom and reindexing conditions agree |
| 4.3 Sums and copies | `HeckeWeil/T/ScoreAPI.lean`, sum/copies fields; OAI26RHE Lemma 3.150, p.302 | nonarchimedean/full distinction, block hypothesis and positive-width soft sum retained; manuscript is only the stated special setting |
| 4.4 Relocation, convexity and translation | `HeckeWeil/T/ScoreAPI.lean`; `HeckeWeil/T/Score/Joint.lean` | relocation's finite-support containment and pair-distance hypotheses retained; the joint route uses these metric data, not an extra Euclidean dimension hypothesis |
| 4.5 Bounds, local matrices, expansions and homogeneity | `HeckeWeil/T/ScoreAPI.lean`, final fields | entry lower bound, toll, expansion, scaling hypotheses match; C01 concerns notation for the toll's norm |
| 4.6 The scored price as a limit | OAI26RHE Lemma 3.150 and proof, p.302 (extraction lines 15415–15485) | source uses letter-count sectors; README supplies its own box-superadditivity derivation and Fekete input rather than attributing the wider box statement to the manuscript |
| 5.1 Generators | `HeckeWeil/T/Generator.lean`, Gen and operations, lines 115–207; OAI26RHE Definition 3.151, p.304 | finite columns, separating view, additive score, row matrix, full row rank and operations match |
| 5.3 Hub prices and the volume per row | `HeckeWeil/T/Generator.lean`, hubPrice, vol, total, lines 215–227; OAI26RHE Definition 3.151, p.304 | library subtracts (J+c_C)ln rank; manuscript subtracts Jln rank in its cold case; empty-volume convention matches; R05 affects the added Checks |
| 7.3 Translation, convexity, frames, collapse and homogeneity | `HeckeWeil/T/VolAPI.lean`, vol_transl through vol_hom, lines 100–164 | full generators, good-law qualifications and c_C correction retained |
| 7.4 Soft maxima at large width and countable soft maxima | `HeckeWeil/T/Volume/Gibbs.lean`, Prob expansion and entropy; `HeckeWeil/Prism/Ghz.lean`, ghz_hasSum, lines 42–49 | finite expansion agrees; countable source requires Nonempty: R02 |
| 9.1 Bose densities, occupations and lenses | `HeckeWeil/Prism/Therm.lean`; `HeckeWeil/Prism/Kernel.lean`; OAI26RHE Definition 3.57, p.178 | factors, capped subtraction and scope agree with library; README explicitly distinguishes the manuscript's other measure |
| 9.4 Lenses and spectra | `HeckeWeil/Prism/KernelAPI.lean`, lens_finite, spectrum_finite, spectrum_integrable, spectrum_star, spectrum_shift, lens_mass, lines 44–64 | scope and boundedness exception at s=0 retained; density identities interpreted as measure densities, hence up to null sets |
| 11.1 Test contexts and test profiles | `HeckeWeil/Prism/Bell.lean`, context/profile definitions, lines 19–88, multiplication and cash evaluation | target is an evaluation profile with pointwise order, not an asserted injective embedding of raw features |
| 11.2 Taps, masks, packets and banks | `HeckeWeil/Prism/Mask.lean`, Mask, Good, Data, cellScore, profile, normer, packet, Bank; OAI26RHE Definitions 3.55–3.56, p.177 | library's minimum profile and multinomial coefficients agree; manuscript conventions are distinguished rather than silently identified |

No locator was expressly labelled unverified. The “read by statements only” and “library was not built” notices describe limits of proof verification, not unread theorem locations. Besides the sample, the review opened the missing-hypothesis passages in FeeAPI, KernelAPI and Root/Scalar, the hinge uniqueness route, and the radial and switch headline declarations. Both cited works have a single manifest entry; no additional work was needed. No author's manifest entry was changed.

Pinned-library evidence was read at Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Paths below are relative to those library repositories.

| pinned declaration | file and line opened | what the use requires |
|---|---|---|
| `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.stdGaussian_map` | `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64`, `:125` | finite-dimensional real inner-product spaces; map by a linear isometry equivalence |
| `ProbabilityTheory.gaussianReal` | `Mathlib/Probability/Distributions/Gaussian/Real.lean:222` | mean 0, variance 1 specialization |
| `MeasureTheory.tendsto_integral_filter_of_dominated_convergence` | `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:68` | measurable approximants, integrable dominator and countably generated limit filter; |Y| supplies the dominator in 1.2 |
| `Isometry.affineIsometryOfStrictConvexSpace` | `Mathlib/Analysis/Convex/StrictConvexBetween.lean:143` | real strictly convex codomain, available for the Euclidean spaces used |
| `Subadditive.tendsto_lim` | `Mathlib/Analysis/Subadditive.lean:158` | lower bound on divided sequence; 4.1 and the supremum bound provide it for −a_n/n |
| `Filter.limUnder` | `Mathlib/Topology/Defs/Filter.lean:270` | selects a limit when available, otherwise a default; it does not prove convergence |
| `Matrix.diagonal_transvection_induction_of_det_ne_zero` | `Mathlib/LinearAlgebra/Matrix/Transvection.lean:732` | square matrix over a field with nonzero determinant |
| `ConvexOn.map_sum_le`, `convexOn_exp` | `Mathlib/Analysis/Convex/Jensen.lean:66`; `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:62` | nonnegative weights of total 1 |
| `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le` | `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`; `Mathlib/Analysis/Complex/Exponential.lean:564` | positive logarithm argument and |y|≤1 respectively |
| `Real.add_one_le_exp`, `Real.pow_div_factorial_le_exp` | `Mathlib/Analysis/Complex/Exponential.lean:659`, `:284` | real exponential estimate; latter applied at 2+u≥0 |
| `isLUB_hasSum` | `Mathlib/Topology/Algebra/InfiniteSum/Order.lean:101` | additive declaration generated from isLUB_hasProd; nonnegative terms and HasSum, not merely a total tsum equation |
| `MeasureTheory.Measure.map`, `MeasureTheory.Measure.withDensity` | `Mathlib/MeasureTheory/Measure/Map.lean:98`; `Mathlib/MeasureTheory/Measure/WithDensity.lean:38` | measure constructions, not automatic integrability or finiteness; nonnegative density uses ENNReal |
| `MeasureTheory.integral_fun_norm_addHaar` | `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:299` | radial integral formula used in the plane |
| `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` | `Mathlib/MeasureTheory/Integral/Layercake.lean:494` | nonnegative layer-cake integral, matching the hinge calculation |
| `MeasureTheory.Measure.ext_of_charFun` | `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259` | finite measures on a complete second-countable inner-product space; 11.5 applies it to finite weighted measures, not directly to μ |
| `riesz_extension`, `RealRMK.rieszMeasure` | `Mathlib/Analysis/Convex/Cone/Extension.lean:144`; `Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66` | positive functional extension; locally compact Hausdorff Borel carrier for the representing measure |
| `integrable_one_add_norm` | `Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:134` | exponent exceeds real dimension: 4>3 in 13.1 |
| `Nat.multinomial` | `Mathlib/Data/Nat/Choose/Multinomial.lean:69` | natural multinomial coefficient, subsequently mapped to the coefficient algebra |
| `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum`, `TauCeti.softMaximum_le_sup'_add_log_card_div` | `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51`, `:219`, `:235` | ordinary real soft maximum, with inverse temperature 1/w; empty real value is 0, so it does not supply the WithBot empty extension |
| `TauCeti.intrinsicVolume` | `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109` | native intrinsic volume; this roadmap's body is the convex hull of a finite set |
| `TauCeti.Probability.stdGaussian_map_norm`, `TauCeti.Probability.integral_id_chiMeasure` | `TauCeti/Probability/Distributions/Chi/Gaussian.lean:60`; `TauCeti/Probability/Distributions/Chi/Moments.lean:98` | chi distribution and its mean, with nonnegative degrees and positive scale |
| `TauCeti.Probability.uniformSphereMeasure`, `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` | `TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean:85`, `:283` | sphere direction/radius law; positive dimension prevents an empty sphere |
| `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` | `TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82` | s-finite invariant sphere measure; the weighted sphere measure of 9.2 is finite |

The names above supply genuine prerequisites. In particular, characteristic-function uniqueness does not already state §11.5, and sphere-law uniqueness does not already state the arbitrary invariant-measure integral formula of §9.2. The latter targets add the weighted-measure constructions and their arguments. The ordinary native carriers `AbsoluteValue`, `IsNonarchimedean`, `RingEquiv`, `Setoid`, `Matrix`, `EuclideanSpace`, and `EReal` are references, not this design's proposed API. The plan's proposed names are not evidence of declarations already at the pins.

Supplier citations were resolved against main, except the two new roadmaps explicitly supplied at open heads: SpectralPointsOfPlacedTensors, pull request #6836 at 811058e, and ArithmeticTensorPricesPartII, pull request #6991 at 571f6d5. The table covers each cross-roadmap citation in a Needs line; ranges are retained as the cited unit. A source comparison mentioned in ordinary prose is addressed after the table.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | yes, main README line 324 | yes | Gaussian width E sup; 1.1 is its explicit √(2π) rescaling |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes, #6836 README line 671 | yes | intrinsic volume and spherical normalization; Gaussian conversion is proved here |
| 1.2 | StandardDistributions §§10.4 and 12.1 | yes, main README lines 5776 and 8132 | yes | chi mean, uniform sphere and Gaussian polar law |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | yes, #6836 README line 671 | yes | finite-set intrinsic-volume laws |
| 1.4 | StandardDistributions §10.4 | yes, main README line 5776 | yes | chi mean for transverse Gaussian |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes, #6836 README line 79 | yes | placed tensors; R01 is in this design's additional dictionary |
| 2.3 | ArithmeticTensorPrices §§8.1 and 8.4 | yes, main README lines 525 and 577 | yes | WithBot soft maxima, widths and local prices |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5 and 9.2 | yes, main README lines 557–631 | yes | flexible/local/geometric price axioms and transport; unit conversion is explicit |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | yes, #6991 README line 68 | yes | translation and subadditivity |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | yes, #6836 README line 79 | yes | grouping of placed tensors |
| 2.5 | ArithmeticTensorPrices §§8.1 and 8.4 | yes, main README lines 525 and 577 | yes | reused width and block formalism; archimedean extension is new |
| 4.1 | ArithmeticTensorPrices §9.1 | yes, main README line 618 | yes | scalar atoms and entry bounds |
| 4.3 | ArithmeticTensorPrices §§8.4 and 9.2 | yes, main README lines 577 and 631 | yes | block/local-price and labelled-sum estimates |
| 4.3 | LargeDeviations §6.1 | yes, main README line 750 | yes | finite-alphabet type counts and entropy bounds |
| 4.4 | ArithmeticTensorPrices §9.2 | yes, main README line 631 | yes | relocation bounds |
| 4.4 | ArithmeticTensorPricesPartII §§1.1 and 1.2 | yes, #6991 README first layer | yes | convexity in placement and translation; score extension developed here |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | yes, main README line 139 | yes | superadditive/subadditive Fekete statement; finite limit follows from 4.1 |
| 7.4 | ArithmeticTensorPrices §8.1 | yes, main README line 525 | yes | soft maximum including empty value; R02 concerns the new limit formula |
| 7.4 | OnlineConvexOptimization §3.2 | yes, main README line 336 | yes | negative-entropy variational identity, specialized at θ=0 |
| 7.5 | OnlineConvexOptimization §3.2 | yes, main README line 336 | yes | entropy bound |
| 9.1 | StandardDistributions §1.3 | yes, main README line 504 | yes | geometric law and cumulants |
| 9.2 | StandardDistributions §12.1 | yes, main README line 8132 | yes | uniform sphere law |
| 9.5 | StandardDistributions §§1.3 and 10.4 | yes, main README lines 504 and 5776 | yes | geometric cumulants and Gaussian radial mean |

The same sections appear in the final supplier contracts and the layer dependency paragraphs. The ownership comparisons with MeanWidthAndCauchyFormulas §3.1 (main README line 233), InfinitelyDivisibleLawsAndTriangularArrays §3.2 (line 313), and AsymptoticExpansions §§5.2 and 5.9 (lines 731 and 964) were also opened. Respectively they state mean width of convex bodies, Lévy-triplet representation, and fixed-amplitude Laplace expansions. They do not state the arbitrary invariant-measure formula, the s-finite Hilbert-space hinge uniqueness theorem, or the weighted pointwise bound claimed here. The design correctly gives its new clauses their own targets rather than leaving a supplier gap. No supplier additions are declared.

Ownership was searched by objects, including scored prices, Bose densities, hinge integrals, tensor prices and volume per row, across main, available open roadmaps and the board packages. ArithmeticTensorPrices on main already owns the nonarchimedean local-price formalism and soft maximum extension; its open revisions #5447 and #7134 retain that scope (`TauCetiRoadmap/ArithmeticTensorPrices/README.md`, lines 901–927 at each head). The present design uses a dictionary and a rescaling, not another independent local-price theory. SpectralPointsOfPlacedTensors owns placed tensors and intrinsic volume; LowRankRandomizedAndTensorApproximation owns Gaussian width. The definition of §1.1 explicitly imports the latter, notwithstanding the shorthand ownership wording near the end. The Gaussian-model roadmap's leg-valued normal forms and binary models are distinct from the present views, boxes, scored prices and Bose kernel. No removed supplier id, conflicting change to this roadmap, or second copy of this roadmap was found.

Overlap check: read ArithmeticTensorPricesPartII (#6991), ArithmeticTensorPrices (main, #5447 and #7134), SpectralPointsOfPlacedTensors (#6836), GaussianModelsFromPlanarPricesPartII (#7258), PortfolioTheory (main), and DiscriminantAnalysisAndLogisticRegression (main); local prices/soft maxima belong to ArithmeticTensorPrices, placement convexity/translation to ArithmeticTensorPricesPartII, placed tensors/intrinsic volume to SpectralPointsOfPlacedTensors; Gaussian-model leg valuations remain with GaussianModelsFromPlanarPricesPartII and its suppliers; no shared owned object with PortfolioTheory or DiscriminantAnalysisAndLogisticRegression. The results/headings comparison list was empty.

The dependency check returned:

```text
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every layer has its dependency paragraph and every numbered target its Needs line. These checks and the manual resolution found no upward supply or cycle. Planned later parts are consumers, not prerequisites for the conditional theorems here; their existence is not certified by this review.

The README's headline list, lines 11–16, is: the Gaussian formula; the price/local-price dictionary; Bose hinge and homogeneous integrals plus hinge uniqueness; the weighted pointwise Bose-density bound; and the two-wire estimate. The two full product formulas named in the family title are explicitly outside Part I. The analytic headlines 1.2, 9.2, 9.5, 11.5 and 12.1 use native pinned carriers and simple density definitions. The dictionary and switch headline need the new tariff/layout/price/generator constructions; the package stage must assess the complexity of their encoding under the acceptance-file rule. There is no `Suggested.lean` in the design materials under review. Consequently this round makes no claim that a headline is already stated in Lean, and no claim that an ad hoc encoding would be acceptable.

Downstream use: Gaussian first-intrinsic-volume formula, 5 clauses: finite nonempty point set and intrinsic volume → SpectralPointsOfPlacedTensors §8.1; ambient finite-dimensional subspace → §1.2 and native subspaces; standard Gaussian → `ProbabilityTheory.stdGaussian`; normalization → §1.2 with StandardDistributions §§10.4 and 12.1; far orthogonal-point limit → §1.2's dominated-convergence argument.

Downstream use: Bose hinge/homogeneous formulas and measure determination, 6 clauses: density and scope → §9.1; integrability → §9.3(d); occupation partition function → §9.1 and StandardDistributions §1.3; hinge value and homogeneous value → §9.5(f)–(h); arbitrary invariant measure reduction → §9.2; s-finite separable-Hilbert uniqueness with no mass at zero and integrable hinge tails → §11.5 and finite weighted-measure characteristic-function uniqueness at the pin. R04 repairs an auxiliary global monotonicity overclaim; the headline retains its stated scope.

Downstream use: two-wire estimate, 8 clauses: finite nonempty rows and field → §13.1; nonarchimedean tariff and conditional price → §§2.1 and 2.3; switch → §§5.2 and 13.1; volume per row and existence of its limit → §§5.3 and 7.1; r>0 and destinations/scores → §13.1; Gaussian call → §13.1 and `ProbabilityTheory.gaussianReal`; universal constant independent of all those parameters → §§12.1 and 13.1; packet comparison route → §§10.4, 11.6 and 11.7. R02 and R06 repair intermediate statements in that route; no downstream clause asks a nonexistent supplier to provide it.

Source independence: 21 passages compared with 2 sources (the 16 sampled targets and additional prose in §§3.2, 5.2, 8.1, 10.1 and 12.1); no copied expressive passage found. OAI26lib has the largest share, appearing in 48 of the 49 section locator blocks. Its module headings/import structure and OAI26RHE's tensor-chapter contents were compared with the design. The manuscript orders the mask/Bose material before its later score/volume sections; the design does not reproduce that run. The library-related order is mathematically forced by the Needs chain: widths → tariffs/prices → scores → generators/limits → volumes, and Bose/features → masks/root extraction → switch estimate. General clauses 1.2, 7.4, 9.2, 11.5 and 12.1 have their own statements and derivations. No source table, figure, exercise list or numerical dataset is reproduced.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, Bose integrals and the switch estimate in the tensor-geometry development behind the arithmetic and Euclidean product formulas. This connection is supported by the source declarations and manuscript, not inferred from the roadmap's title alone.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI tensor-geometry development carrying these objects and headlines, meeting the publication, personal-mathematics and fit tests. The subject is mathematics: tensor inequalities, convex geometry and measure theory. The bottom interfaces are pinned Gaussian, sphere, intrinsic-volume and measure APIs; the analytic extensions state their own routes.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). No package acceptance file was supplied for this design review. The one-tactic padding probe, import check, declaration docstrings, `#check @name` binder audit and executable downstream signature probes therefore have no result here; there is no passing-build claim.
- The external OAI26lib development was read as text at the cited commit, not built or audited transitively for axioms or admissions. The located theorem signatures and selected proofs support the comparisons above; this report does not certify every imported proof beneath their instances.
- The historical random-sample maxima reported in §12.1 cannot be reproduced without the sampling distribution and seed. The explicit estimate and deterministic positive/negative controls were checked instead. This is not a finding about the theorem.
- The planned later parts are not available as current supplier contracts. Their intended uses were checked against this design's own clauses; no claim was made that a later price-existence proof has been verified.
- The brief supplies no pull-request author's identity for a personal-authorship comparison. Source authorship is OpenAI. The applicable maintainers' decision settles the scope treatment of that development regardless.
- No requested source text was inaccessible. There are no outstanding source requests. No automatic check was set aside as a false positive.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f9353378e4fa34aa37db0bf7d376a717c9e893e8", "job": "REV-DESIGN-ArithmeticTensorProductFormula", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
