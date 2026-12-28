<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48210#issuecomment-8142240587 -->
Review (codex) of 597bf35

Verdict: needs_changes

**Source independence:** 15 prose passages compared with 2 sources; no copied explanatory passage or reused table found. Largest share OAI26lib, 38 of 39 non-bibliographic locator blocks, counting the manuscript's Lang paragraph once. Contents/module organisation compared with OAI26lib and the OAI26TCD contents page: the mathematical dependencies explain the order; no source-shaped chapter plan found.

**Research link:** OpenAI (2026), OAI26lib ExactResolution and Assembly/BirchSwinnertonDyer, uses the deep-tail package in the syntomic comparison entering its function-field BSD argument. This is the connection stated in the README and witnessed by `Depth.TailPackage.functionBSD` and its use in the assembly, not an attribution of the disk theorem to the manuscript.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development carrying the tail package and its auxiliary notions. It meets the non-refereed-source and fit tests here. The subject is arithmetic geometry; the closed package term and its BSD assembly use were read. Its lowest interfaces meet pinned scheme, series, adic-completion and filtration APIs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The extension theorem for complete filtrations needs an additive injection.

   The extension clause of 2.2(a), in `packages/CrystalsAndSyntomicWindowsPartVII/design/README.md`, lines 402–404, permits an injective function that does not preserve differences, so completeness need not pass to the middle group. Take the additive groups `X = ℝ[[t]]`, `Y = ℝ[t]`, `Z = 0`, with `F(n) = tⁿℝ[[t]]`, `G(n) = tⁿℝ[t]`, `H(n) = 0`, `i = 0` and `g = 0`. Each shell `F(n) ∖ F(n+1)` and `G(n) ∖ G(n+1)` has cardinality continuum. Choose a bijection on each pair of shells and put `f(0) = 0`. Then `f` is bijective, `f(F(n)) = G(n) = G(n) ∩ ker g`, and `g(G(n)) = H(n)`. The outer filtrations are complete. The middle one is not: the polynomials `y_n = Σ_(r<n) t^r` have successive differences `tⁿ ∈ G(n)`, but a limit would have coefficient 1 in every degree and therefore would not be a polynomial.

   Change the clause to “if `f : X → Y` is an injective additive homomorphism, `g : Y → Z` is additive, …”. The cited source already has precisely this hypothesis: OAI26lib, SelmerFiltrations/Complete.lean, `extension`, extraction lines 142–148, takes both `f : X →+ Y` and `g : Y →+ Z`. Its proof first applies `map` to the complete filtration through `f` (line 149). With additivity restored, the shell bijection is excluded and that proof applies. This omission is also present in the filed text, §2(a), board issue 45407; record this mathematical repair as `corrected: R01`, rather than restoring the omission in a fidelity pass.

2. **F02** (P2) The plan's Lang theorem must exclude the zero iterate.

   The statement of target `2.8.a` in `packages/CrystalsAndSyntomicWindowsPartVII/design/plan.json`, line 509, requires only that `d` be a multiple of `log_p q`; its hypotheses array is empty. That admits `d = 0`. For `q = p`, `G = 𝔾_a` over `𝔽_p[[u]]` and `j = 1`, the target subgroup is `u·𝔽̄_p[[u]]`, whereas `x − G(φ⁰)(x) = 0` for every `x`. Its image is `{0}`, which misses `u`.

   Write “`d ≥ 1` a multiple of `log_p q`” in that plan entry. This retains the statement of the README, 2.8, lines 653–655, rather than changing it. The positivity is also present in the supplier actually used by its route: `packages/CrystalsAndSyntomicWindows/design/README.md`, 1.1(f)(ii), lines 232–237, states the Lang property for `d ≥ 1`. At `d = 1` the coefficient equations are nonconstant Artin–Schreier equations and are soluble in the algebraic closure; at `d = 0` they reduce to `0 = b`. Keep the latter as a negative control if a Check is added.

**Summary.** The previous round's two findings, two small corrections and format note are repaired. Two missing hypotheses remain: the extension theorem for complete filtrations must require its injection to be additive, and the plan's congruence-level Lang theorem must retain the positive iterate required by the README. Both have explicit counterexamples and small repairs. There are no new small corrections or format notes.

## Questions for the author

- TransferToTheTorus still supplies its definition of a family in the filed text, §1(a), board issue 45400, but has no design README at the available board head. Is `§1.1` still the intended eventual section id? The mathematical content matches; the final section locator cannot yet be checked.

## Verified sound

I read the three design inputs, all seven numbered sections of the filed text, the previous review and repair, and the current supplier passages listed below. The plan has 3 layers, 40 targets, 32 registered Checks and one planned supplier addition. All nine seeded sections were checked against their source declarations and standing assumptions. I recomputed the changed Checks and searched the remaining passages for the two previous repair patterns: an unmarked graded isomorphism used to transport an operator, and an omitted prerequisite for a test ring. The tables below record computations, not merely successful locator searches. They do not assert a proof of the unfinished roadmap.

### Previous remarks

| Previous remark | Repaired passage read in the current design | Result |
| --- | --- | --- |
| F01: graded naturality | The planned addition now says the isomorphisms “are natural” and gives `ℓ ⊗ a ↦ ℓ′ ⊗ f(a)` in clause (v). The route of 2.8 explicitly applies that clause to `f = φ^d` and obtains `1 ⊗ φ^d`, lines 664–670. The plan's gap entry includes the same naturality. | Repaired. The twisted-coordinate computation below distinguishes the required map from an arbitrary group isomorphism. |
| F02: finite projective test rings | In 3.4(d), `Pair(w)` and `F[ε]` are asserted to be good test rings, and the route invokes CrystalsAndSyntomicWindows §1.2(a), lines 827–832. Layer 3 Dependencies includes “finite projective algebras over good test rings, for (d)”, lines 1114–1116; the contract and plan `3.4.d` also cite it. | Repaired. Both algebras are free of rank 2; the supplier includes weak completeness and preservation of regularity of `p` under flat maps. |
| C01: adic completeness already supplied | The route of 2.2(d) now uses `TauCeti.isCompleteFiltration_pow_smul_top`, lines 477–478, with the citation repeated in Needs and the Tau Ceti contract. | Repaired. The pinned declaration has the claimed complete-module hypotheses. |
| C02: location of tail vectors | Layer 3 Dependencies identifies the tail vectors as “defined at the opening of that section”, namely Part VI §3.7, lines 1123–1125. | Repaired. Part VI §3.6 supplies tails; its §3.7 opening supplies tail vectors. |
| N01: needs of the general slack theorem | The Needs line of 3.9 lists `3.4, 3.5, 3.6`; its Dependencies say the route reruns `3.4–3.7` and uses `2.2(e)` for the Check, lines 1103–1104 and 1127–1129. | Repaired, including the plan prerequisites. |

The earlier round's numerical counterexamples to zero-ring and zero-family negative controls remain corrected. The revised order calculation and periodicity correction equation from round 1 also remain in place. No previous finding is being re-raised.

### Source sample and proof routes

OAI26lib was read at the manifest's commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. All paths in the next table are relative to its `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` folder. These are file/declaration locators, not page-number locators. The source is a formal development read as text, not a build performed in this review. The only printed-page citation is the manuscript citation in the Lang paragraph.

| Seeded section | Source locations opened | Outcome |
| --- | --- | --- |
| 1.1, ends and deep condition | GlobalFunctionFields/Chart.lean (`toLaur`, `chart_j`, `chart_pullback`, `map_pullback`, `iota_toLaur`); Lift.lean (`exists_completion_factor`, `Base.V.lift_completion`); LineLocal.lean (`dvr_powerSeries_bijective`, the series point and completion comparison); SelmerFiltrations/Point.lean, Pair.lean, Cell.lean and Defs.lean | Charts, existence of the adic extension, regularity for joint evaluations, matching, the two-sided gap, and the family/deep-condition definitions agree. The uniqueness clause is identified as an additional argument, rather than attributed to an existence theorem. |
| 2.2, filtrations and cells | SelmerFiltrations/Complete.lean; Matches.lean, Finer.lean, Hensel.lean, Realize.lean, Cauchy.lean, Absorb.lean, Grid.lean, Depth.lean; CoherentSheaves/CutPush.lean | Source hypotheses include additivity of both maps in `extension`: R01. Other comparisons retain locality, smoothness, completeness, finite presentation, and the strict depth inequality where used. The dictionary to the pinned complete-filtration API is valid. |
| 2.3, disks and Frobenius | SelmerComplexes/Fixed.lean; SelmerFiltrations/Periodic.lean and Disk.lean (`signal_iff`, `Signal.φiter`, `disk_fixed`, `disk_lang`) | Coefficientwise inverse Frobenius, finite simultaneous periods, fixed points, signals and Lang on geometric disks match. The arithmetic non-example explicitly excludes relative dimension zero. |
| 2.8, Lang on levels | The supplied derivation, Complete.lean, Depth.lean, and Disk.lean, together with the planned addition's clauses (ii), (iii), (v) and the scalar Lang supplier | This is correctly marked as written here, not as a theorem of Disk.lean. The conormal map gives the stated Frobenius action. The README retains `d ≥ 1`, `e ∣ d`, and `j ≥ 1`; R02 concerns the plan alone. |
| 3.4, probes | OverconvergentLifts/Ocean.lean, Array.lean, Fleet.lean, Fast.lean, Tube.lean, Kiss.lean, Germ.lean, Lift.lean, Gather.lean; LaurentSeries/Bound.lean (`order_bound`) | The fleet bound is uniform over its index set. Tube.good and Kiss.goodDual use the restored finite projective test-ring input. The formulas preserve the pair relation, including at `p = 2`. |
| 3.5, rows | OverconvergentLifts/Row.lean (`band_complete`, `band_lang`) and Waves.lean (`matrix_estimate`, `matrix_gain`, `Insertion`, correction and bottom-map results) | Precision is positive where digits are used. Orders give inequalities, not an equality through cancellation. Correction is made at precision `n+1` before dropping to `n`. |
| 3.6, trays | OverconvergentLifts/Picture.lean, Reindex.lean, Error.lean, Launch.lean and Coherence.lean | The Lie block of `D`, the wing `j−γ`, reindexing divisibility, the two order bounds, and the precision shift in coherence agree with the source. |
| 3.7, collar and package | OverconvergentLifts/Collar.lean, Exact.lean, Return.lean, Enter.lean, ExactResolution.lean and Package.lean | The collar is formed from a constructed tray; it is not an arbitrary subgroup assumed to be exact. Descent uses Lang correction rather than a false assertion that any lift of a periodic point is periodic. `ExactResolution` constructs all tail-side fields and its instance gives one constant for both ends. |
| 3.9, arbitrary admissible slack | OverconvergentLifts/Picture.lean (`r`, `gap`), the routes in 3.4–3.7, and SyntomicCohomology/Tail.lean (`Tail`, `TailSide`) | `Tail` reads the geometric half alone. Replacing the selected gap by any geometric gap preserves the construction after increasing the eventual constant. The statement is correctly labelled an addition to the formal library's chosen-gap theorem. |

For the manuscript remark I opened OAI26TCD §13.2.2, proof of Lemma 13.7, printed p. 67: extraction lines 3308–3328 include the printed page number and the two uses of Lang for connected groups. This supports the limited historical remark; it is not used as a source for the disk or collar theorem. Its contents page, extraction lines 324–342, was also read. No author-flagged unverified locator remains beyond the source/build limitations stated below. Both cited works have manifest entries; no manifest entry was changed.

The headline's formal status has a concrete witness: OAI26lib, OverconvergentLifts/Package.lean, extraction lines 20–23 defines `TailPackage` with `∃ C, ∀ n > 0, ∀ j ≥ C*n, …`; ExactResolution.lean, lines 120–125 constructs its instance by taking both ends before choosing `C`; Assembly/BirchSwinnertonDyer.lean, lines 388–390 supplies the closed `Depth.TailPackage.functionBSD` term. The class definition alone was not treated as a proof.

### Adversarial computations

In the table, `O = k[[u]]`. A displayed power-series order is an actual order for the displayed nonzero monomial; zero has no nonzero coefficient. The entries using a general law record its evaluated input and output, not a claim that checking one group proves the general theorem.

| Statement | Instances tried | Values computed on the two sides | Result and change |
| --- | --- | --- | --- |
| 1.1(a), chart and end convention | Both ends; nonzero and zero coefficient rings | At infinity, `X ↦ T⁻¹ ↦ T`; using the zero-end map instead gives coefficient 1 at degree −1, whereas every power series has coefficient 0 there. Over the zero ring both coefficients are 0. | Correct; the nonzero condition on the negative control is retained. |
| 1.1(b), bijectivity criterion | `k[[t]] → k[[X]]`, `t ↦ X²` | Constants map onto `k`, but every image has zero coefficient of `X`, so `X` is missed. For `t ↦ X`, each coefficient and the valuation agree. | Correct; taking the value `X` is essential. |
| 1.1(c), completion and uniqueness | Two maps agreeing modulo every `Xⁿ` | Their difference has coefficient 0 in degree `r` by reduction modulo `X^(r+1)`, for every `r`; hence the difference is 0. The fraction coordinate at infinity is inverted twice. | The extra uniqueness route is sound. |
| 1.1(d)–(e), jointness and pair ring | `R = ℤ/4`, `w = 2`; also `w = 0` | `2ω ≠ 0` in the free pair algebra, but its evaluations are 0 and `2·2 = 0`. For `w = 0`, both evaluations coincide; no jointness is claimed. | Regularity is necessary and present. |
| 1.1(e), matching and tangent | Additive and multiplicative groups | For `𝔾_a`, matching is `x − wt ∈ w²R`; for `𝔾_m` at the identity it is `x − 1 − wt ∈ w²R`. At `w = 0`, the endpoint is respectively 0 or 1 while the tangent is unrestricted. | Correct source/target and identity conventions. |
| 1.1(f), gap and low depths | Rank 1, tangent coordinate `e = u⁻¹`, gap 1 | The relevant tangent coefficient is `u^(j+1)a`; the cells at `j = 0,1,2,3` are `O,O,u²O,u⁴O`. Gap 0 fails since `u⁻¹` is not integral. With rank 0 all modules and cells are 0. | Correct; the strict high-depth hypothesis is meaningful. |
| 1.1(g)–(h), base change and deep condition | Zero family; diagonal lattice `diag(u⁻¹,u²)` | The zero family's two conditions are 0. The diagonal lattice has minimal two-sided gap 2 over both `𝔽_p[[u]]` and `𝔽̄_p[[u]]`: the exponents are −1 and 2 in either ring. | Correct and compatible with 3.9. |
| 2.2(a), completeness and tails | `3ⁿℤ`, `3ⁿℤ₃`; tail shifted by `i = 1`, then `d = 3` | The proposed limit of `Σ_(r<n)3^r` satisfies `2a+1 = 0`, hence is `−1/2`: in `ℤ₃`, not in `ℤ`. The twice-shifted filtration is exactly `F(n+4)`. | Correct distinction between separation and completeness. |
| 2.2(a), graded surjectivity | Multiplication by 3 on `ℤ₃` | On `3ⁿ/3^(n+1)` the map is 0, whereas the class of `3ⁿ` is nonzero; on the full group the image is `3ℤ₃`, missing 1. | The Check detects the missing graded hypothesis. |
| 2.2(a), extension | The shell bijection of R01 | `f(F(n)) = G(n)`, `G(n) ∩ ker 0 = G(n)`, and `0(G(n)) = 0`, but `lim Σ_(r<n)t^r = (1−t)⁻¹` exists only in the series group. | Fails as written; R01 adds additivity. |
| 2.2(b), regularity in the tangent criterion | Localisation of `k[s,t]/(st)` at `(s,t)`, `w = a = s` | The pair with tangent `t` and endpoint 0 matches because `st = 0`; the endpoint belongs to `U(s²)`, but `t mod s ≠ 0`. | Correctly excluded by the local-domain hypothesis. |
| 2.2(c)–(d), lifting and complete realisation | Odd characteristic, equation `x² = 1+u`, starting at 1; pair algebra | The first lifted coefficients are `1 + u/2 − u²/8`; derivative at the start is 2. In characteristic 2 that derivative is 0, so this example does not satisfy the smooth lifting test. The pair algebra is `R ⊕ Rω`. | Smoothness and complete-module input are present; no exclusion of the prime 2 in the general theorem. |
| 2.2(e), base change of tangents | `R = k[ε]/ε² → k`, free rank 1 and rank 0 | The rank-1 kernel is `εR`, with quotient `k`; in rank 0 kernel and quotient are both 0. | Correct quotient/kernel direction. |
| 2.2(f), sandwich and multiplication | Additive rank 1 with coordinate `e = u⁻¹`, gap 1, `j = 4`; `𝔾_m` in characteristic 2 | The cell in this grid is `u⁵O`, so `u⁵O ⊆ cell ⊆ u³O`. Also `(1+uˡ)² = 1+u^(2l)`; multiplication by the characteristic is not invertible on the first graded piece. | The sandwich and invertibility restriction agree. |
| 2.3(a), inverse Frobenius | `𝔽₈`, `α³ = α+1` | `a(α) = α²`, `φ(α) = α⁴ = α²+α`, and `a(α²+α) = α`; the two Frobenius conventions differ. | Correct in this roadmap and Part I. |
| 2.3(b), returning points | Two periods 2 and 3; coefficients of unbounded field degree | The common iterate 6 fixes both finite coordinates. Coefficients generating `𝔽_(p^(2^i))` would require `2^i` to divide a single period for every `i`, which no positive integer satisfies. | Finite simultaneous periods do not imply every series returns. |
| 2.3(c)–(e), signals, fixed points and Lang | `p = 2`, `α ∈ 𝔽₄` with `α²+α+1=0`; positive rank and rank 0 | `α−φ(α) = α−α² = 1`; on `𝔽₂` the same map is identically 0. Fixed coefficients are `𝔽₂`; a nonzero arithmetic signal is missed, whereas `0 → 0` is onto in rank 0. | Correct geometric/arithmetic distinction. |
| 2.8(a), level restrictions | `𝔾_m`, `j ≥ 1`; constant `ℤ/2`, `j = 0`; `𝔾_a`, `d = 0` | `(1+u^jz)/(1+u^jφ^dz) ≡ 1+u^j(z−φ^dz) mod u^(j+1)`. Constant `ℤ/2` has level 0 equal to `ℤ/2` and Lang image 0. For `d=0`, the additive level has Lang image 0 and contains nonzero `u`. | README hypotheses correct; plan fails at `d=0`, R02. |
| 2.8(b), descent and base linearity | Coefficients in `𝔽₄`, `p=2`, iterates 1 and 2 | `φ(α)=α² ≠ α`, while `φ²(α)=α`; only the latter fixes the coefficient field `𝔽₄`. Fixed coefficients of `φ^d` are roots of `X^(p^d)−X`. | The condition `e ∣ d` supplies an `O`-algebra map. |
| Planned addition (iii), noncommutative test | `GL₂`, `A=E₁₂`, `B=E₂₁`, level 1 | `(I+uA)(I+uB)=I+u(A+B)+u²AB`; the reverse product differs first by `u² diag(1,−1)`. Modulo `u²` both give `A+B`, including in characteristic 2. In general `2j ≥ j+i`. | The quotient is additive without assuming the original group commutative. |
| Planned addition (iv), units and torsion | `𝔾_m/ℤ₂`, integer 2 | `−1 ∈ 1+2ℤ₂` and `(−1)²=1`, so multiplication by 2 is not injective. For a unit integer, its action on each Lie quotient is an invertible scalar. | The unit hypothesis is necessary and present. |
| Planned addition (v), naturality | `𝔾_a`, Frobenius and rescaling by `α ∈ 𝔽₄ ∖ 𝔽₂` | The specified conormal coordinate sends `z ↦ φ(z)`. The coordinate rescaled by `α` sends `z ↦ α φ(α⁻¹z)=α²φ(z)`; at 1 the values are 1 and `α²`. For `u ↦ u′²`, both specified maps carry the degree-`j` class to 0 modulo `u′^(j+1)`, `j≥1`. | F01 repaired; locality and ideal compatibility suffice for the stated naturality. |
| 3.4(a), derivation at an end | Monomial `u^r`, both signs | `δ_vσ(u^r)=sgn(v)·pr·u^(pr)=pσδ_v(u^r)`. At infinity `δ_∞(u⁻¹)=u⁻¹`, matching transport of `δ(T)=T`. | Signs and factor `p` agree with Part I. |
| 3.4(b)–(c), fleet and fast filter | Two indices with depths 1 and 3; `a=2,b=1,c=3` | Knob coordinates are `(u,u³)`. The threshold `j≥8n` gives `2(3n+1)≤8n` for `n≥1`, equality at `n=1`; `n+1≤2n` and halving are absorbed by doubling thresholds. For any fixed `C`, eventually `2ⁿ>Cn`. | The uniform quantifier and non-eventual exponential Check are correct. |
| 3.4(d), tube relation and test rings | `ω²=wω`, primes 2 and 3; dual numbers | Under `σω=w^(p−1)ω`, its square and `σ(w)σω` both equal `w^(2p−1)ω`: respectively `w³ω`, `w⁵ω`. Under `δω=λω`, both differentiated sides equal `2λwω`. Both algebras have basis `(1,ω)` or `(1,ε)`. | Formulas and repaired test-ring prerequisite hold. |
| 3.4(e)–(f), first-order lift and gathering | One coordinate, gap 1, wing 3 | A prescribed first-order value `wt+w²b` differs from `wt` by 0 modulo `w²`; `wc` is 0 modulo `w`. Taking tangent `uz` and `w=u³` gives endpoint `u⁴z`, depth `3+1=4`, and signal the residue of `z`. | The orders and depth shift agree. |
| 3.5(a), rows and reduction | `p=3`, precision 2, `x=4u^j+3u^(j+1)` | `row_j(x)=4 mod 9`, its digit is 1, and `x−4u^j` has order `j+1`; reduction of the row gives `1 mod 3`. Zero row is equivalent to membership in the next band. | Positive precision and the row convention are correct. |
| 3.5(b), estimates and correction | `j=16`, loss 1, precision 1; then precision 2 | `⌊j/4⌋=4`, `⌊3j/4⌋=12`, and `2·12−1=23≥17`. A row `r` satisfying `3r=0 mod 9` is a multiple of 3 and becomes 0 mod 3. `(3+u)²=6u+u² mod 9` has order 1 although each factor has order 0. | Correct inequalities and precision drop; no false equality of orders. |
| 3.6(a)–(b), key and divisibility | `D=diag(3,1)`, precision 2; wings 5 and 2 | `D(1,2)=(3,2)`, whose first digit is 0; swapping `D` and `E` would change the test. `u⁵/u²=u³` is integral. | Lie-block convention and direction of divisibility agree with Part VI. |
| 3.6(c), ticket thresholds | `C=2,n=1,b=1,j=12,h=11` | `4(Cn+b)=12`; `h−Cn=9=⌊3j/4⌋`; `2h−Cn=20≥j+1=13`. For `x=u^b` and `y=u^(h+b)+u^(2h)r`, the coefficient at `j=h+b` is 1. | Both bounds and the ticket's digit agree. |
| 3.6(d)–(e), launch and coherence | Gap 1, place depth 4; correction across precisions | Wing `4−1=3>2`. A kernel defect row annihilated by `D` at precision 2 has Lie coordinate divisible by 3 and vector coordinate 0; at precision 1 both coordinates are 0. | The route uses exactly the stronger precision it needs. |
| 3.7(a)–(c), collar and exactness | Zero picture; the stated image/kernel laws at a general tick | In rank 0, strip, disk, collar and all images/kernels are `{0}`. In the general defining equation, `q=cast(a)+ins(x)` has point `a.x+0=a.x`; when the point is 0, the required kernel conclusion is precisely `q∈ins(strip)`, not membership in the unrestricted insertion image. | The source's `ship_net` and exactness argument provide the nontrivial last step; no tautological exactness hypothesis is substituted. |
| 3.7(d), periodic lifts | Shear `(a,b)↦(a,b+a)` on `ℤ²`; Lang correction | `f^d(1,0)=(1,d)`, so a lift of a fixed quotient point need not return. With defect `f^d x−x=iz` and `w−α^dw=z`, the corrected defect is `iz+iα^dw−iw=0`. | The repaired correction has the right sign. |
| 3.7(e), one constant | End thresholds 4 and 7; `n=2` | Their maximum is 7; `j=14` meets `j≥4n=8` and `j≥7n=14`. In rank 0 every tail-side field has zero source and target and any constant works. | The source takes both ends before choosing the bound. |
| 3.9, all admissible gaps | `diag(u⁻¹,u²)`; gaps 2 and 3 | Both are gaps over either coefficient field; the strict initial bounds become `j>6` and `j>9`. Enlarging the fast-filter constant accommodates either. Intersection with the original Laurent space returns the original lattice coordinatewise. | The constant may depend on the gap; no arithmetic-gap input enters `Tail`. |

### Suppliers, ownership and pinned interfaces

The readable family designs are on the board's main branch; they were opened there rather than inferred from absent directories in the content checkout. The following table distinguishes those planned interfaces from declarations already in the pinned libraries. A design is not asked to write its planned supplier unit now.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| conventions, 1.1, 2.3, 3.4–3.7 | CrystalsAndSyntomicWindows §§1.1(a), 1.1(c), 1.1(f)–(l), 1.2(a), 2.3(g) | Board design | Yes | Returning rings at lines 116–130; scalar Lang 232–237; completed/local rings 302–342; uniform support 350–369; tails 380–403; `D,E` 418–430; test rings 455–464; natural tangent bases 823–840. |
| 1.1(d), 2.2(b), scope | CrystalsAndSyntomicWindowsPartIII §§1.1(a), 2.2(a), 2.2(c) | Board design | Yes | Affine probes and joint gluing are distinguished from the present probe notion; lines 418–430 define the same congruence kernel over an affine base. The present section uses a general base and adds matching results. |
| 3.4, 3.6, 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4(e) | Board design | Yes | Lines 766–798 state package objects, laws (L1)–(L7), reduction, naturality and the first-order law (N), including the good-test-ring hypotheses. |
| 1.1(h), 3.4–3.9 | CrystalsAndSyntomicWindowsPartVI §§1.1(g), 2.2(a), 2.2(f), 2.3, 3.6, 3.7(a), 3.7(e) | Board design | Yes | Conditions at the ends; probes at 485–493 and local probes 516–520; lift torsors and square at 607–624; §3.7 opens with tail vectors at 1036–1046. Its Tail reads geometric subgroups. |
| 1.1, 2.2(e), 2.8, addition | NeronModelsAndHeights §§1.1(a), 1.1(b), 2.2; additions (A2), (A3) | Board design | Yes | Bases and ends match the sign convention; (A3), lines 1003–1018, supplies finite locally free Lie bundles and all base changes. (A2) precedes the new Layer 2 unit. |
| 1.1(g), 3.7(e) | TransferToTheTorus §1.1 | Filed text only | Definition matches | Its filed §1(a), board issue 45400, includes the dual pair, both generic fibres and Néron models, and Cartesian arrows over the window. Final section id remains a question. |
| conventions, 1.1, 2.2 | AbelianDualityAndLifting §1.1(a), §1.1(g), Addition 8 | Board design | Yes | Group objects are separated and finite type; tangent modules have their scalar action and semilinear transport. Addition 8 identifies them with sections of the pulled-back Lie bundle for smooth groups. |
| 3.4, 3.6, 3.7 | AbelianDualityAndLiftingPartII §§1.1(a), 1.2(c), 3.5(e) | Board design | Yes | Weak completion relative to a subring; universal extensions; model data at lines 619–626. The theorem quantifies over a supplied model, rather than asserting an unprovided existence theorem. |
| 1.1(b), 1.1(c) | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | Open roadmap, pull request 8864 | Yes | `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, §1.1, supplies the bases, places, valuation rings and their completions; the present target is the chart-coordinate comparison. |
| conventions and scope | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | Available roadmap text | Yes | Points and transport, Lie algebra and the comparison of commutative group notions; it is not a supplier of the new disk construction. |
| 1.1(g), addition | NeronModelsAndSemistableAbelianVarieties §1.11 and planned Layer 2 section | Main and declared design addition | Yes | Main lines 555–572 give the invariant-differential lattice and affine conormal description. Layer 2 ends at §2.9; its existing §2.6 is elliptic reduction, not the proposed non-affine general theorem. |
| 1.1(d), scope | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | Main | Yes | Ferrand pinching and its universal property are stated there; the design cites this neighbour and owns its joint-map formulation. |
| 2.3, 2.8, addition comparisons | ReductiveGroupsPartII §§RG2.0.3, RG2.3.7 | Main | Yes, at the stated narrower generality | Smooth affine congruence quotients at lines 517–530; classical and inverse-limit Lang at 4871–4916. Neither supplies the present non-affine group over a general complete local noetherian ring. |
| addition comparison | HeightsRationalPointsAndObstructions §§1.15a–1.15b | Main | Yes | Lines 862–883 give commutative formal groups and formal identity charts over complete DVRs. Those hypotheses are narrower than the planned addition's. |
| completion comparison | AlgebraicCurves §5.7 | Main | Yes | Lines 750–763 include completions of arbitrary places; this roadmap adds the specified chart-coordinate identification, not a second general completion theory. |

The main-branch READMEs of NeronModelsAndSemistableAbelianVarieties, ReductiveGroupsPartII and HeightsRationalPointsAndObstructions were read for scope as well as the cited passages. The dependency and section outputs were:

```text
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
sections: 0 finding(s) against 986aaf99e266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line was emitted. The expected section at the end of the Néron supplier's Layer 2 is declared by `gap:congruence-filtration-smooth-group`, with a named owner and matching README contract. It is a planned addition, not an unfilled delivery at this stage. Its smooth group need not be affine or commutative, and its base is not restricted to a DVR or to good primes. Its local-chart route, square-zero quotient and conormal naturality were checked above.

The following pinned declarations were opened, including their relevant hypotheses. File paths in this table are library-relative.

| Pinned interface | Declaration and place | What it provides, and its boundary |
| --- | --- | --- |
| Complete filtrations | `TauCeti.IsCompleteFiltration`, `TauCeti/LinearAlgebra/Submodule/CompleteFiltration.lean:104`; `comp_add_right:120`; `surjOn:174` | Decreasing, separated, complete submodule filtrations; tail shift; graded lifting from a complete source to a separated target. The subgroup version uses the exact `ℤ`-module dictionary. |
| Adic completeness | `TauCeti.isCompleteFiltration_pow_smul_top`, `TauCeti/RingTheory/AdicCompletion/CompleteFiltration.lean:33` | Complete filtration of an `IsAdicComplete I M` module by `Iⁿ • ⊤`; now cited instead of re-planned. |
| Additive/module dictionary | `AddSubgroup.toIntSubmodule`, `Mathlib/Algebra/Module/Submodule/Lattice.lean:412`; `AddMonoidHom.toIntLinearMap`, `Mathlib/Algebra/Module/LinearMap/Defs.lean:708` | Same subgroup sets and same additive functions. This dictionary cannot turn the arbitrary injective function of R01 into an additive one. |
| Adic maps | `IsAdicComplete.liftRingHom`, `Mathlib/RingTheory/AdicCompletion/RingHom.lean:48`; `surjective_of_mk_map_comp_surjective`, `Mathlib/RingTheory/AdicCompletion/Functoriality.lean:456` | Compatible quotient maps lift to a complete ring; surjectivity has its precomplete/Hausdorff hypotheses. The latter is not injectivity by itself. |
| Smooth lifting | `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`, `Mathlib/RingTheory/Smooth/AdicCompletion.lean:97` | An algebra map into a quotient lifts to an adically complete algebra. The non-affine application first factors a point through an affine neighbourhood. |
| Local point factorisation | `AlgebraicGeometry.SpecToEquivOfLocalRing`, `Mathlib/AlgebraicGeometry/Stalk.lean:390`; `Scheme.fromSpecStalk:63` | Maps from a local spectrum correspond to a point and a local stalk homomorphism; this justifies the common affine neighbourhood. |
| Module completion/localisation | `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian`, `Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean:324`; `Module.FinitePresentation.exists_lift_of_isLocalizedModule`, `Mathlib/Algebra/Module/FinitePresentation.lean:368` | Finite-module completion over a noetherian ring, and clearing localisation denominators for finitely presented modules. The design keeps these restrictions. |
| Projective-line charts | `TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι`, `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine/Basic.lean:405`; `torusInclusion`, the adjacent `Scaling.lean:281` | Native charts and the torus inclusion through chart 1; the source/target identifications are used rather than rebuilt. |
| Laurent completion | `LaurentSeries.ratfuncAdicComplRingEquiv`, `Mathlib/RingTheory/LaurentSeries.lean:1033` | The rational-function adic completion as Laurent series, distinct from an unmarked arbitrary local-coordinate choice. |
| Affine congruence quotient | `TauCeti.HopfAlgebra.congruenceCotangentHom_surjective_of_formallySmooth`, `TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Quotient.lean:254`; `congruenceQuotientEquiv:264` | Hopf-algebra points and cotangent Hom, with `I²≤J≤I` and the lifting condition. This is the affine case, not the whole proposed addition. |
| Separation of affine congruence groups | `TauCeti.HopfAlgebra.iInf_congruenceSubgroup_pow_eq_bot`, `TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean:206` | Local noetherian ring and proper ideal. No assertion about a non-proper ideal is imported. |
| Finite periods and finite-field Frobenius | `Function.periodicPts`, `Mathlib/Dynamics/PeriodicPts/Defs.lean:199`; `Function.IsPeriodicPt.mul_const:122`; `ZMod.pow_card`, `Mathlib/FieldTheory/Finite/Basic.lean:557` | A period is positive; finite common multiples preserve periodicity; prime-field coefficients are fixed. These do not make every infinite coefficient family periodic. |

Object searches covered complete filtrations, affine congruence kernels and Lie quotients, non-affine formal identity neighbourhoods, pair rings, and the tail package. The general complete-filtration and affine Hopf-algebra APIs are cited; the stronger non-affine addition is assigned once to the Néron supplier. Neither a second copy of this roadmap on main nor an open revision dropping a cited id was found. There is no Suggested.lean declaration here to collide with another roadmap's fully qualified name.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864), ActivationOfProjectedProductsPartV (8490), ActivationOfProjectedProductsPartIV (9036), ExtractionOfGaussianFlagsPartVI (9390), and ArithmeticTensorProductFormulaPartVIII (8092), the five entries of the closest-roadmap lists. Bases, places and completions belong to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1. The other four own respectively signal/spot constructions, signal-bank constructions, Gaussian rays, and permutation/tensor constructions; their similarly named grids, trays and collars are different objects. No additional shared mathematical object was found; the other two closest-roadmap lists were empty.

### Headline and downstream-use check

The Summary's three headlines are deep tails, cells compared with congruence levels, and Lang on disks and levels. Section 3.9 strengthens the first to every admissible pair of gaps. The design also names the adic-coordinate and pair-ring results as intended statable acceptance targets. The principal tail theorem needs the actual family, model, package, lift-torsor and Tail interfaces, which are planned in the family roadmaps rather than present at the pins. No free predicate or arbitrary-group substitute is proposed for that theorem.

There is no `Suggested.lean` in this design deliverable. Consequently there are no sorried declarations on which to run the one-tactic probe, no section-variable elaboration to inspect and no imports or sorry'd data to audit. Elaboration: **not available (this lane does not elaborate; say so in the report)**. This is not a passing package elaboration claim. The package stage must still state the statable headlines and explain the missing carriers in its module docstring.

Downstream use: deep tails, 9 clauses: prime and family → TransferToTheTorus filed §1(a), board issue 45400, and 1.1(g); universal extension and model → AbelianDualityAndLiftingPartII §§1.2(c), 3.5(e); package and tangent basis → CrystalsAndSyntomicWindowsPartIV §3.4(e); deep condition → 1.1(h); Tail's required fields → CrystalsAndSyntomicWindowsPartVI §3.7(a); good tube and dual-number probes → 3.4(d) and CrystalsAndSyntomicWindows §1.2(a); collar image/kernel and descent → 3.7(b)–(d); bottom bijectivity and estimates → 3.5(b); one bound for all positive precisions and both ends → 3.4(c), 3.7(e). These interfaces fit after the local repair R01 to the general filtration lemma.

Downstream use: cells and Lang, 7 clauses: smooth group and finite tangent module → conventions and AbelianDualityAndLifting §1.1(g); specified grid and gap → 1.1(f); strict depth and sandwich → 2.2(f); completeness and prime-to-characteristic multiplication → 2.2(a), 2.2(f); signals and geometric disk → 2.3(c); scalar Frobenius and positive-iterate surjectivity → CrystalsAndSyntomicWindows §1.1(f)(ii), 2.3(e); general level filtration and its Frobenius compatibility → the planned addition (ii), (iii), (v), and 2.8. R02 aligns the plan's iterate quantifier with these providers.

Downstream use: tails for every admissible slack, 5 clauses: pair of natural gap constants → 1.1(f), 2.3(c); deep condition with those constants → 1.1(h), 3.9; geometric-only Tail → CrystalsAndSyntomicWindowsPartVI §3.7(a); construction for an arbitrary such gap → 3.4(f), 3.6(a)–(e), 3.7; a constant depending on the chosen gaps, preceding all `n,j` → 3.4(c), 3.9. No new choice of arithmetic descent data is required.

### Filed text and additions

The comparison is with the filed text, board issue 45407, preserving its T1/T2 statuses and its distinction between a class and the closed term instantiating it. The opening motivation still names finite Tate–Shafarevich groups and the BSD rank and leading-coefficient formula, with the stated intermediate comparison roadmaps.

| Filed section | Design location | Fidelity |
| --- | --- | --- |
| §1(a)–(h) | 1.1(a)–(h) | Reworded; ownership citations and the planned Néron addition are carried. |
| §2(a)–(f) | 2.2(a)–(f) | Reworded; the complete-filtration carrier, tail shift, graded-onto theorem and adic module completeness are carried by citations of their pinned owners. R01 is an error inherited from the filed extension statement, not a new departure. |
| §3(a)–(e) | 2.3(a)–(e) | Reworded; geometric and arithmetic conditions and positive Lang iterates retained. |
| §4(a)–(f) | 3.4(a)–(f) | Reworded; finite projective test-ring citation restored, and all probe and gathering data retained. |
| §5(a)–(b) | 3.5(a)–(b) | Reworded; the order calculation remains in the form corrected in round 1, with no false multiplicative equality through zero divisors. |
| §6(a)–(e) | 3.6(a)–(e) | Reworded; accuracy, faithfulness, coherence and precision shifts retained. |
| §7(a)–(e) | 3.7(a)–(e) | Reworded; the periodic-lift equation remains corrected as in round 1; the closed TailPackage instance remains the headline. |

Filed text: 7 sections compared; departures: none.

### Beyond the filed text

The additional targets are uniqueness in the completed-local-coordinate comparison of 1.1(c), Lang and descent on general congruence levels in 2.8, and deep tails for every admissible slack in 3.9. Clause (v) adds naturality to the planned supplier statement. The library comparisons, negative controls and explicit convention witnesses are also additional material. They were checked as mathematics rather than treated as implied by the filing; R02 concerns one of these added targets.

### Independence and scope

The wording comparison included the nine sampled sections and, separately, the completion route of 1.1(b), joint gluing in 1.1(d), smooth lifting in 2.2(c), the fast-filter argument in 3.4(c), and the periodic-lift argument in 3.7(d), plus the manuscript Lang paragraph. The prose expresses the formal declarations in mathematical language; shared formulas, declaration names and hypotheses are necessary content, not copied explanatory passages. No copied table, figure, exercise list or numerical dataset was found.

The formal library supplies the largest share of locators. Its modules divide the work into charts, filtration lemmas, probes, estimates and exact resolution; the roadmap groups these into three mathematical layers needed for the tail theorem. The dependency lines force ends/grids before cells, cells before signals, signals and probes before launch, and launch/coherence before collar exactness. The new level theorem and general-gap theorem are not chapters copied from that library. The manuscript's contents run from matrix-rank arguments through surface geometry to BSD and do not match these layers.

Source independence: 15 prose passages compared with 2 sources; no copied explanatory passage or reused table found. Largest share OAI26lib, 38 of 39 non-bibliographic locator blocks, counting the manuscript's Lang paragraph once. Contents/module organisation compared with OAI26lib and the OAI26TCD contents page: the mathematical dependencies explain the order; no source-shaped chapter plan found.

Research link: OpenAI (2026), OAI26lib ExactResolution and Assembly/BirchSwinnertonDyer, uses the deep-tail package in the syntomic comparison entering its function-field BSD argument. This is the connection stated in the README and witnessed by `Depth.TailPackage.functionBSD` and its use in the assembly, not an attribution of the disk theorem to the manuscript.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development carrying the tail package and its auxiliary notions. It meets the non-refereed-source and fit tests here. The subject is arithmetic geometry; the closed package term and its BSD assembly use were read. Its lowest interfaces meet pinned scheme, series, adic-completion and filtration APIs.

## Not verifiable

- Lean elaboration is not available in this lane. Neither the source collection nor a future acceptance file was built; the source's closed terms and variable scopes were read as text.
- TransferToTheTorus has only its filed definition at the available board head. Its future `§1.1` numbering, and the eventual publication order of the board-only family suppliers, are not certified by the content-repository dependency output. The mathematical supplier content was checked as listed above.
- The global BSD assembly was inspected only to verify the closed TailPackage term and its use. This review does not certify the entire source collection or the global theorem.

Automatic checks set aside as false positives: the eight “found nowhere” family-roadmap leads do not establish that the suppliers are absent. Seven resolve to readable board designs: CrystalsAndSyntomicWindows, its Parts III, IV and VI, NeronModelsAndHeights, AbelianDualityAndLifting and its Part II. TransferToTheTorus resolves only to its filed text; its final locator is the question above. No gate failure or mathematical counterexample was set aside.

## Source issues

- none

## For the human reviewers

- TransferToTheTorus is available only as filed text; the other family suppliers are board designs. Their mathematical interfaces were read, but their publication order is not established by the content-repository dependency output.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "597bf357a7ba25e9fcb79338610777c0377b0cd6", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartVII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
