<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48315#issuecomment-8145902335 -->
Review (codex) of e5b8db3

Verdict: accepted

**Source independence:** 17 passages compared with 5 sources; no copied prose or reused presentation found; largest share OAI26lib, 56 of 69 distinct file/theorem/section locators; contents comparison with its module organization: independent mathematical layers, with their order forced by the cited prerequisites.

**Research link:** The Cartier and pulse interfaces feed OpenAI's 2026 formal route to finite Tate–Shafarevich groups and the function-field BSD formula, as the README and assembly terms specify. OAI26TCD §13.2 uses restricted Lie algebras and Poincaré biextensions; MilneADT III §5 and SGA3-VIIA §§4 and 6 supply the classical surrounding theory.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the unrefereed OpenAI collection's Cartier and pulse classes. This is algebraic geometry; the general V comparison uses SGA3-VIIA (SMF, 2011). The lowest interfaces are native derivations, Frobenius and group tangent constructions. The named research use is function-field BSD; no personal mathematical source was identified.

**Summary.** Accepted: the preceding finding and small correction are repaired, and the source, mathematical and signature checks found no new blocking defect. Lean elaboration passes with only the three expected `sorry` warnings; all nine elementary tactic probes fail to close the headline goals. There is one small bibliographic correction and no format notes. The unavailable current package heads of three family suppliers remain explicit verification limits.

## C01 — The new MilneAG record lacks its bibliographic fields.

A reader of the manifest cannot identify the edition without following its URL. The entry appended by the sources service in `packages/CrystalsAndSyntomicWindowsPartII/sources.toml`, lines 72–83, records the locator and access information but omits `authors`, `title` and `year`. MilneAG's title page and bibliographic block, extraction lines 5–10 and 22–28, identify J. S. Milne, *Algebraic Groups (v2.00)*, 2015. Add those three fields to that entry; its Proposition 27.54 locator is correct. The four author-recorded entries have been preserved byte for byte.

## Previous review: verification of repairs

| previous remark | repaired passage inspected | status and evidence |
|---|---|---|
| F01, induction at n=0 | In the route of 1.1(b), `packages/CrystalsAndSyntomicWindowsPartII/README.md`, lines 145–146: “by induction on `1 ≤ n ≤ p`”, with “`c_(n,0) = c_(n,n+1) = 0`” | repaired. The old witness p=2, D=0, a=0, x₀=1, x₁=x₂=0 has 1 versus 0 at the now-excluded n=0; both allowed n=1,2 give 0=0. The recurrence gives Da, a² at n=2 and D²a, 3aDa, a³ at n=3. |
| C01, library inventory for Verschiebung | `packages/CrystalsAndSyntomicWindowsPartII/Suggested.lean`, lines 35–36: “the pinned library does not provide Verschiebung for an arbitrary smooth commutative group scheme over a base” | repaired. The Witt-vector-sheaf maps at `TauCeti/AlgebraicGeometry/Scheme/WittVector/Verschiebung.lean`, lines 59 and 78, exist but have a different carrier. Searches also locate elliptic-curve, formal-group, display and Dieudonné constructions, none supplying the general smooth-group map. |
| Earlier F01, zeroth Frobenius iterate | `packages/CrystalsAndSyntomicWindowsPartII/additions/lang-strictly-henselian.md`, lines 7–10: “`q = p^r` with `r ≥ 1`” | remains repaired. At q=1 on 𝔾_a, df=1 and Φ=0 misses 1; at q=p², p=2 on 𝔾_m, df=0 and Φ(x)=x⁻³ is surjective over 𝔽̄₂. |
| Earlier F02, root-coefficient uniqueness | `packages/CrystalsAndSyntomicWindowsPartII/additions/unit-p-basis-logarithmic-units.md`, lines 4–5: “`R` is reduced and `1, t, …, t^(p−1)` form a basis” | remains repaired. In 𝔽₂[ε]/ε², t=1+ε gives an ordinary basis over squares, but coefficient tuples (0,0) and (ε,0) both map to zero. Reducedness excludes it and makes p-th roots of coefficients unique. |
| Earlier C01, Milne attribution | `packages/CrystalsAndSyntomicWindowsPartII/additions/lang-strictly-henselian.md`, lines 26–28: “takes a closed orbit … the stabiliser … is finite” | remains repaired. MilneAG Proposition 27.54, printed p. 487, extraction lines 20248–20261, uses that argument; the addition separately proves its open-orbit route. |

The changed recurrence was checked throughout its range: when n<p, every term differentiated uses only the assumed equations with k≤n<p. Its coefficient comparison in the polynomial ring survives localization because a₀ is a non-zero-divisor there. The other induction routes (constants, lifting through p-power quotients and distribution powers) have no corresponding empty-sum claim. The README contains no recurrence of the old claim that all library Verschiebung maps are elliptic-curve maps. Both changed passages and the three complete addition units were reread adversarially.

## Questions for the author

- Which available delivered package head carries AbelianSchemesAndArithmeticModuli §A2.12? Its statement and owner are explicit in Addition 7 of `packages/AbelianDualityAndLifting/design/README.md`, line 1124. The earlier package review of that supplier records a delivered unit under this id, but the current package text is not available in the supplied inventory. Main's Layer A2 ends at A2.10. This asks for verifiable access, not a replacement owner or another copy of the statement.

## Verified sound

All eight numbered targets, their clause lists, proof routes, examples, dependencies and statuses were read, together with the three additions, the seven-declaration Lean file, metadata and source manifest. The previous round's computed rows below were retained only for unchanged text; the eight sampled targets, repaired passages and every available supplier citation were checked again. No maintainer notes were supplied. No computational algorithm, excluded small prime, sorry-valued datum, `set_option`, machine path or competing plan of the base roadmap was found. `topic = "math.AG"` and `core = true` fit the subject.

The following table records computations, including negative controls. Here `δ = T∂_T` and `π` extracts the p-th root of the coefficient of `T⁰` in the p-monomial decomposition. Calculations involving scalar values are in the displayed characteristic. These tests supplement the source and proof-route checks; they are not substitutes for proofs.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: dlog and tick | `𝔾_m`, `x=T`; units `a+bε`, `c+dε` | `(T+εT)/T=1+ε`, so dlog is `1`, reverse sign `−1`; tick of the product is `(ad+bc)/(ac)=b/a+d/c` | sign distinguished at p=3; denominators are units | none |
| 1.1(a), (b), derivation powers | `∂_T` and `δ` on `𝔽_p[T]`, p=2,3 | `∂_T^p=0`; `δ^p(T^j)=j^pT^j=jT^j`; the scaled formula at T gives `0+T=T` | correction term necessary | none |
| 1.1(b), repaired induction range and boundary coefficients | p=2, R=𝔽₂, D=0, a=0, x₀=1, x₁=x₂=0; general n=1,2,3 | the excluded n=0 gives 1 versus 0; allowed n=1,2 give 0=0. Generally c₁₁=a, c₂₁=Da, c₂₂=a², c₃₁=D²a, c₃₂=3aDa, c₃₃=a³ | the new range and zero boundary coefficients give both endpoints, and c₃₂=0 in characteristic 3 | previous F01 repaired |
| 1.1(b), finite chain | p=3, `Dx_i=a x_(i+1)` | `D³x₀=a³x₃+3a(Da)x₂+(D²a)x₁=a³x₃+(D²a)x₁`; p=2 gives `a²x₂+(Da)x₁` | agrees with both endpoints; the finite-chain route needs no infinite extension of the data | none |
| 1.1(c)–(e), edges, fixed points, dlog | identity point of `Spec 𝔽_p[T]`; its Frobenius image; additive and multiplicative groups | `∂T=1≠0`, `∂(T^p)=0`; additive dlog along δ at T is T, multiplicative dlog is 1; D=0 gives 0 | distinguishes fixed point from fixed p-th iterate and additive from multiplicative law | none |
| 1.1(f), detection and localization | `P=(x)` in `k[x]`, family `{∂_x}` versus `{0}`; localize at P | `f=xg`, `f'=g+xg'`, hence `f'∈P ⇒ g∈P ⇒ f∈P²`; with the zero family, `f=x` passes derivative test but `sx∉P²` for `s∉P` | detection condition and localized version distinguish the wrong family | none |
| 1.2(a)–(c), coefficients and Frobenius | `𝔽_p[T,T⁻¹]`, p=2,3; zero ring | `π(T^p)=T`, `π(T)=0`, `δT=T`, `δ(T^p)=0`; for `1+T`, both sides of the (p−1)-iterate formula are T; in the zero ring both coefficient sets are singletons | root extraction, not coefficient itself; zero ring causes no false assertion | none |
| 1.2(d), constants decomposition | `𝔽_p[T,T⁻¹,ε]/(ε²)`, `DT=T`, `Dε=0` | constants are `𝔽_p[T^p,T^−p,ε]`; basis `1,…,T^(p−1)` gives p summands; `D^p(T^jε)=jT^jε=D(T^jε)` | this clause does not wrongly require reducedness or identify constants with p-th powers | none |
| 1.2(e), (f), stability and fixed-point descent | localize at T; additive point `T^p`; `𝔽_p((T))` | `δ(T⁻¹)=−T⁻¹`; `δ(T^p)=0` and its unique Frobenius preimage is T; Laurent coefficient extraction sends `T^(pj)` to `T^j` | localization and Laurent instances agree; Frobenius descent is on schemes, not arbitrary presheaves | none |
| 1.2, lifting and dual numbers | dual numbers; an extra variable in a lift to `ℤ/p²` | `ε^p=0` gives colliding root coefficients; fixing the image of T leaves an extra X free to map to 0 or p | stated PB and prescribed-generator hypotheses exclude these failures | none |
| 1.6, finite bases | r=0; r=2; repeated `(T,T²)` | r=0 gives the map `c↦c^p`, so bijectivity is perfectness and the empty fixed-point condition has full image; r=2 gives eigenvalues `(a,b)` on `T₁^aT₂^b`, common kernel exponents `(0,0)` modulo p; repeated family gives two expansions of T², also at p=2 using coefficient T | generality and repeated-coordinate Check correct | none |
| 2.3(a), integration with a nilpotent extension | `D=0`, `A=R[z]/z^p`, additive group; multiplicative `y=1+z` | `Ez=v` gives dlog z=v and `E^pz=0`; `Ey=vy` gives dlog y=v and `E^py=v^py`; in both cases `(z)^p=0` | distinguishes additive zero restricted power from multiplicative Frobenius | none |
| 2.3(b)–(e), transport and scaling | `𝔾_a`, `𝔾_m`, `v=T`, D=δ; D=∂, a=T, v=1 | additive `Θδ(T)=T`; multiplicative `Θδ(T)=T^p+T`; the additive-group scaling test at v=1 gives `Θ_(T∂)(T)=T`, with RHS `T^p·0+δ^(p−1)(T)·1=T` | coordinate correction and scaling term agree | none |
| 2.3(f), smooth integration | rank-one additive and multiplicative cases | additive `Θδ(v)=v` means `πv=0`, solved on each nonzero eigencomponent by dividing its eigenvalue; multiplicative means `πv=v`, the horizontal-unit equation | agrees with the Euler-integration source, including strict henselian and smooth hypotheses | none |
| 2.4(1)–(4), (Cross), J and Cartier | `𝔾_a`, J=0; `𝔾_m`, J=1 | additive `ker π` consists of nonzero residue exponents and equals `im δ`; multiplicative `dlog T=1`, `(π−1)1=0`; replacing J by 0 gives 1, not 0 | (Cross) excludes arbitrary J; maps have matching domains | none |
| 2.4(5), `cartier_surjective` | empty I; rank one L=0; rank one L=1 over a strictly henselian PB ring | empty product is a singleton; L=0: `π(c^p)=c`; L=1: choose `x^p−x=−c`, then `(π−1)(x^p)=c` | rank zero not a hidden exception; rank-one equation has derivative −1 | none |
| 2.4(6)–(10), both unit theorems | `𝔽_p[T,T⁻¹]`; strictly henselian PB ring | units `cT^n` have dlog n; kernel is exponents divisible by p; `ker(π−1)=𝔽_p` in the Laurent polynomial ring; constant coefficient of every `(π−1)b` is 0 there, so 1 is missed | complex is unconditional under PB; final surjectivity genuinely needs an additional hypothesis | none |
| 2.4, comparison with Milne | relation `(Te)⊗ω=e⊗T^pω` in Frobenius-twisted forms, `Cω=ω`, `e^[p]=e` | both representatives give `(T−T^p)e⊗ω` under `C−p`; untwisted scalar balancing would not give this equality | README correctly specifies the twisted module action | none |
| 2.7, sheaf exactness | `R=𝔽_p[T,T⁻¹]`, étale `R'=R[x]/(x^p−x+1)` | polynomial derivative is −1; with `b=x^p`, `πb−b=x−x^p=1`, though 1 is absent from the image over R | sheaf surjectivity is not confused with surjectivity on global sections | none |
| 2.8, restricted power and dV | `𝔾_a`, `𝔾_m`; v=T for the latter | additive sides are 0; multiplicative sides are `T^p`; untwisted dV would give T | twist essential, p=2 and p=3 both covered | none |
| 2.8, Frobenius kernel calculation | `α_p`, `μ_p`, p=2,3 | on `α_p`, `(∂_z)^p=0`; on `μ_p`, `(y∂_y)^p=y∂_y`; symmetrization evaluated on p equal factors multiplies by `p!`, which is 0 in both characteristics | the distribution calculation separates zero from identity p-map and uses no division by p! | none |
| 3.5(a), notes and nonsmooth Y | trivial biextension, `X=0`, `Y=α_p` | row tangent sequence `0→R→R²→R→0`; tangent splittings are R, hence `G_B=𝔾_a`; n=0 gives the empty `0×1` matrix | A4.15(d) covers the example that A4.15(a) does not | none |
| 3.5(b)–(d), pulse laws at rank zero | trivial dual pair, local `𝔽_p(T)`, unit T, D=δ | P=1; Cartier LHS `1−0−1=0`, RHS empty dot product 0; Frobenius-frame value gives `dlog(T^p)=0`; sums of unit exponents give `m+n` on each side | sign, ink addition, Frobenius and Cartier normalization agree | none |
| 3.5(c), transpose convention | coordinate test `M=[[1,2],[0,1]]` over `𝔽₃`, `w=e₁`, `v=e₂` | `(Mw)·v=0=w·(Mᵀv)`; wrong `w·Mv=2` | distinguishes the stated transpose; does not assert this arbitrary matrix comes from a dual pair | none |
| 3.5(d), lifting fixed points | `Spec R[z]→Spec R`, local R, fixed base point | extend D with Ez=0 and localize over the closed point: tautological z has derivative 0 and maps to the original base point; R maps injectively since the local flat map is faithfully flat | illustrates the route's necessary flatness and localization | none |
| 3.5(e), (RV) | trivial dual pair; scalar action on v | rank zero gives `0=0`; replacing v by av multiplies each side by `a^p`, since dV is linear and Frob_* is semilinear | source and README have the same variance and hypotheses | none |
| Added logarithmic-unit section 2.5 | p=2, b=T; p=3, b=T² | p=2: `d b=dT=T·dT/T`; p=3: `d(δb)=d(2T²)=T dT=T²·dT/T`; πb=0 in both | exact-form formula includes the small primes correctly | none |
| Added section 2.5, explanatory equivalence | `𝔽₂[ε]/ε²`, t=1+ε | subring of squares is `𝔽₂`; basis determinant 1; two root-coefficient pairs map to 0; two distinct units square to 1 | reducedness now excludes the weaker characterization | prior F02 repaired |
| Added Lang section RG2.3.11 | q=1, `G=𝔾_a`, φ=id; q=p; disconnected constant `ℤ/2` | q=1: differential 1 and image `{0}`; q=p: differential 0; disconnected identity endomorphism has image only the identity despite zero Lie algebra | r=0 is now excluded and the positive iterate has differential 0 | prior F01 repaired |
| Added Lang section, noncommutative lifting | `GL₂`, infinitesimal matrices, f a positive Frobenius iterate | `f(I+εM)=I`; for a lift x′, the forced solution is `y f(x′)`, and its f-image equals f(x′) because it has the same reduction | no unjustified commutativity used in the general theorem | none |
| Added tangent-extension section A4.15 | trivial biextension; `μ_p/ℤ`; `α_p/𝔽_p` | split `G_B=X×V(ω_Y)`; `Lie μ_p` is 0 over ℤ but `𝔽_p` after reduction; `Lie α_p=𝔽_p` and is compatible with base change | distinguishes finite locally free, base-change-compatible Lie algebra from an insufficient fibrewise condition | none |
| Repaired 2.5 equivalence, positive and zero cases | Laurent ring, zero ring, and 𝔽_p with t=1 | Laurent basis rank p over 𝔽_p[T^(±p)] and unique roots; zero ring: both coefficient sets singleton; 𝔽_p: 1=1^p·1=1^p·t gives two tuples and the monomials are dependent | both formulations agree in all three cases | none |
| Repaired RG2.3.11, positive higher iterate | p=2, r=2, G=𝔾_m over 𝔽̄₂ | d(x⁴)=0; Φ(x)=x⁻³; solving x³=u⁻¹ gives Φ(x)=u for every u≠0 | checks the newly explicit exponent hypothesis beyond r=1 | none |
| A4.15(c), factor set normalization | X=0, V=𝔾_a, μ(a,b)=a+b+c | μ(e,e)=e forces e=−c; μ(a,−a−2c)=−c=e; associativity gives a+b+d+2c on both sides | the neutral point is determined, not assumed to be the chosen torsor origin | none |

### Sampled source verification

The OAI locators below are at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. `SY` and `BX` have the meanings in the README's Provenance section. File locators, rather than page numbers, apply to this formal library. No locator was explicitly flagged unverified by the author. The four author-recorded manifest entries were preserved verbatim. MilneAG was added through the sources service from Milne’s own page; its title page and bibliographic block identify J. S. Milne, Algebraic Groups v2.00, 2015. C01 records the bibliographic fields the appended entry lacks.

| sampled target | text opened and locator | result of hypothesis and statement comparison |
|---|---|---|
| 1.1 Derivations in characteristic p and logarithmic derivatives | OAI26lib `SY/DerPower.lean`, `SY/DerScale.lean`, `SY/Edge.lean`, `SY/Dlog.lean`, `SY/DlogAdd.lean`, `SY/FixedLocal.lean`, `SY/ADer.lean`; `RingTheory/AbsoluteDerivation/Localization.lean` | Prime characteristic, the base point fixed by D, local-ring tests and localization hypotheses are retained. `iterate_prime_chain` has an infinite sequence; the README explicitly supplies its separate polynomial argument for the finite sequence and does not attribute that stronger form to the declaration. The corrected range 1≤n≤p and explicit zero boundary coefficients make that separate argument valid. |
| 1.2 Rings with a unit p-basis | OAI26lib `SY/PB.lean`, PB and `exists_δ`, `δ_iterate`; `SY/PBBasis.lean`, `pushout_iff`, `faithfullyFlat`; `SY/EulerBasis.lean`; `SY/PBEtale.lean`, `stalk`; `SY/PBPad.lean`, `lift_step`, `lift_adic`; `SY/PBFixed.lean`, `SY/PBLaurent.lean`, `SY/DualPad.lean` | The expansion is uniquely in root coefficients. The constants decomposition is separately stated for `D^p=D`. The lifting paragraphs retain p-regularity, the specified generator and the nilpotence/completeness conditions; they do not replace them by arbitrary lifting. |
| 1.6 Finite unit p-bases | OAI26lib `RingTheory/Frobenius/PBasis.lean`, `IsPBasis`; one-generator routes above; pinned `TauCeti.sum_pow_mul_pMonomial_bijective` | Correctly labelled a generalization, not a theorem already proved there for arbitrary rings. The simultaneous eigenvalue argument and Frobenius descent extend to finite multi-indices, including r=0. |
| 2.3 Transport, restricted power and integration | OAI26lib `SY/Integrator.lean`, `split_patch`, `integrate_nil`; `SY/LocalIntegrator.lean`, `local_integrate`; `SY/PAction.lean`, `pAction`; `SY/PFormula.lean`; `SY/Restricted.lean`, `rpower`; `SY/GM.lean`, `SY/GMTan.lean`; `SY/PBIntegrate.lean`, `integrate` | Split nil extension and local integration are distinguished from smooth integration over a strictly henselian PB ring. The latter source has `[StrictHenselian R]` explicitly (extraction line 38). The invariant-derivation comparison is identified as the author's deduction, supported by SGA3-VIIA §6.1, p. 482. |
| 2.4 Cartier sequence | OAI26lib `SY/CartierSpec.lean`, `Cross` and the ten fields of `Cartier`; `SY/Cartier.lean`, its instance; `SY/PBLog.lean`, `SY/Lang.lean`; `FF/Assembly/BirchSwinnertonDyer.lean`, `Syn.Cartier.functionBSD` | All ten clauses, the finite tangent basis and the placement of smoothness/strict henselian assumptions agree. Assembly extraction lines 267–269 provide the closed term without a class argument. MilneADT III, Theorem 5.6 p. 268, Lemma 5.8 pp. 269–270 and Example 5.9 p. 270 are correctly presented as a comparison, with their smooth/perfect-base and height-one restrictions. |
| 2.7 Étale sheaves | The route from 2.4 and 1.2(e); pinned small-étale points, finite-presentation and strict-henselization declarations listed below | This is an added target with a proof route, not an attributed theorem in OAI26lib. Smoothness supplies local finite presentation for point descent, finite I supplies finite coordinate descent, and J is required to be natural and satisfy (Cross) after each étale base change. |
| 2.8 Restricted power and dV | SGA3-VIIA §§4.2.1, 4.3, 4.3.3, printed pp. 470–473; §6.1, p. 482; the two suppliers of Verschiebung below | The cited symmetric-tensor map is bijective under flatness, which the finite locally free Frobenius kernel supplies. The restriction to that kernel preserves the tangent module; its distribution p-th product computes the invariant p-map. This proves the displayed identity with the Frobenius twist, without an abelian/PID restriction. |
| 3.5 Notes, pulses and restricted power of a dual pair | OAI26lib `BX/Note.lean`, `TwillLift.lean`, `NotePerfect.lean`, `PulseSpec.lean`, `PulseProof.lean`, `RestrictedSpec.lean`, `RestrictedProof.lean`, `Horizontal.lean`; assembly `PulseTheory.functionBSD`, `RestrictedV.functionBSD` | `PulseSpec` extraction lines 112–128 give the Cartier, pc and restricted-power laws with exactly the displayed direction; lines 130–136 have PID and characteristic p. `PulseProof` assumes Dual, Rig, FV and AS; `RestrictedProof` assumes Dual, Rig, UV and Pulse. The assembly supplies these named arguments at extraction lines 234–240 and 259–265. The original conditional result remains beside the new deduction from 2.8. |

OAI26TCD §13.2.1, printed p. 64, has the restricted-Lie matrix operation and its height-one use, not the transport theorem; §13.2.2 and Lemma 13.7, pp. 64–65, use the Poincaré biextension and bilinearity, not a pulse. The README accurately treats these as contacts only. MilneADT Appendix B, Proposition B.4 and Corollary B.5, pp. 314–315, were also read with their regular quasi-projective and height-one hypotheses. The Lang addition’s attribution now accurately distinguishes its open-orbit proof from MilneAG Proposition 27.54’s closed-orbit proof, printed p. 487 (lines 20248–20261).

For 3.5’s internal proof citations, the additional modules were opened as well: `BX/TwillLift.lean`, `FrameDetect.lean`, `NoteDetect.lean`, `NoteMatrix.lean`, `NoteUnique.lean`, `TickForm.lean`, `NoteTick.lean`, `NoteV.lean`, `NoteF.lean`, `Tau.lean`, `NotePulse.lean`, `NotePower.lean`, `Cartier.lean`; `PH/FrameDerivative.lean`, `IntegralModels.lean`; and `FF/WeakCompletion/HomFrob.lean`. In particular, `RowFrames.detect` takes DualTheory and a field followed by a ring map; `NoteF.pc_vec` extends its local test to arbitrary rings; `NotePower.power` uses AS.totality; `Cartier.lift_division` uses the flat surjective multiplication isogeny; and `HomOver.versch_bc` supplies the final variance change. The locally Noetherian hypotheses for the note construction are present in README 3.5(a), and are automatic over the PID in (d). `TR/Deep/Et/Hensel.lean` defines StrictHenselian as henselian local with separably closed residue field, agreeing with the native predicate used in the acceptance file.

### Library, ownership and supplier audit

The native declarations were opened at Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008, not looked up in a newer library. This list gives file and line evidence for the principal interfaces and the near matches; declarations in the same row share the stated scope.

| pinned file and line | declarations inspected | scope relevant here |
|---|---|---|
| `TauCeti/RingTheory/Derivation/PPow.lean`, 174, 218, 225, 300, 396 | `Derivation.pPow`, `pPow_const_smul`, `pPow_baseChange`, `pPow_smul`, `pPow_extendOfIsLocalization` | already owns derivation p-powers and Hochschild; cited rather than a new theorem in the acceptance file |
| `TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean`, 148, 160, 273 | `rankOne_pCurvature_eq`, `pow_add_iterate_eq_of_unit`, `exists_unit_horizontal_iff` | last theorem requires local A, `D^p=0`, `Dx=1`; addition 2.5 verifies these for `D=t⁻¹δ` |
| `TauCeti/RingTheory/Derivation/DualNumber.lean`, 124, 340 | `Derivation.toDualNumberAut`, `TauCeti.derivationEquivInfinitesimalDualNumberAut` | infinitesimal automorphisms fixing ε and reducing to the identity; restriction to the original ring gives edges |
| `TauCeti/RingTheory/Derivation/Localization.lean`, 64, 89, 99; `TauCeti/RingTheory/Derivation/Ideal.lean`, 75 | `IsLocalization.eq_of_leibniz`, `Derivation.extendOfIsLocalization`, its algebraMap law, `apply_mem_pow_smul_top_of_mem_pow_succ` | localization and ideal-power facts are already supplied |
| `TauCeti/FieldTheory/Frobenius/PBasis.lean`, 97; `TauCeti/RingTheory/Derivation/PBasis.lean`, 108 | `TauCeti.IsPBasis`, `IsPBasis.coordDerivation` | field carrier; does not supply the arbitrary-ring PB hypothesis |
| `TauCeti/RingTheory/Frobenius/PMonomial.lean`, 143; `TauCeti/RingTheory/Derivation/PMonomialOperator.lean`, 175 | `sum_pow_mul_pMonomial_bijective`, `sum_pow_mul_pMonomial_injective` | bijectivity assumes an integrally closed domain with fraction field generated by the coordinates and dual derivations; injectivity explicitly requires reducedness |
| `TauCeti/Algebra/AlgebraicGroup/Tangent/InvariantDerivation.lean`, 92, 129, 168, 198 | `leftInvariantDerivation`, `counit_leftInvariantDerivation`, `iterate_leftInvariantDerivation_apply`, `eq_leftInvariantDerivation` | affine bialgebra derivations, not the general group-point transport operation |
| `TauCeti/RingTheory/MilnorK/DifferentialSymbol.lean`, 87, 164; `TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.lean`, 305 | `MilnorK.dlog`, `dlog_ofUnit_eq_zero_iff`, `inverseCartier_units_inv_smul_ι_D` | differential symbols and inverse Cartier; the kernel theorem is for fields, not all PB rings |
| `TauCeti/RingTheory/LaurentSeries/Cartier.lean`, 92 | `LaurentSeries.sum_single_mul_contract_pow_card` | finite-field Laurent-series decomposition, not the arbitrary-ring headline |
| `TauCeti/RingTheory/Henselian/Strict.lean`, 99, 141 | `IsStrictlyHenselianLocalRing`, `existsUnique_algHom_comap_maximalIdeal_of_etale` | henselian local ring plus separably closed residue field; retraction is for an étale algebra and a prime over the maximal ideal |
| `TauCeti/RingTheory/StrictHenselization/Algebra.lean`, 75, 88; `TauCeti/RingTheory/StrictHenselization/AffineResidueField.lean`, 101 | `StrictHenselization.algebra`, `algebraIsoColimitDiagram`, `isStrictlyHenselianLocalRing_algebra_of_residueField` | colimit of pointed étale neighborhoods; separable, separably closed residue target explicitly required |
| `TauCeti/AlgebraicGeometry/Frobenius/Etale.lean`, 107 | `AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius` | relative Frobenius of an étale morphism |
| `Mathlib/AlgebraicGeometry/Morphisms/Flat.lean`, 155; `Mathlib/AlgebraicGeometry/EffectiveEpi.lean`, 120 | `AlgebraicGeometry.Flat.epi_of_flat_of_surjective`, `isRegularEpi_of_flat_of_surjective_of_isAffine` | first is an epimorphism of schemes; second adds affine source and target for regular epimorphism |
| `Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`, 64, 124; `Mathlib/Algebra/Category/Ring/FinitePresentation.lean`, 164 | `Scheme.pointSmallEtale`, `Scheme.isConservative_pointSmallEtale`, `CommRingCat.preservesFilteredColimits_coyoneda` | conservative family of geometric points; finite presentation, not arbitrary point functors, gives filtered-colimit descent |
| `TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.lean`, 56, 112; `TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean`, 86 | `formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id`, `etale_qPowerFrobeniusCommGrpHom_comp_sub_id`, `surjective_qPowerFrobeniusCommGrpHom_comp_sub_id` | finite-field q, commutative group, with the stated finite-presentation/smoothness/connectivity assumptions; not relative Lang over arbitrary strictly henselian rings |
| `TauCeti/AlgebraicGeometry/Morphisms/FormallySmooth.lean`, 286; `TauCeti/AlgebraicGeometry/Morphisms/Etale/FormallyEtale.lean`, 58 | `formallyEtale_iff_existsUnique_lift_quotient`, `etale_of_formallyEtale` | square-zero lifting criterion, then locally finite presentation |
| `TauCeti/Algebra/Homology/Ext/BaerSum.lean`, 69, 138 | `CategoryTheory.ShortComplex.baerSum`, `ShortExact.extClass_baerSum` | short exact sequences in an abelian category, usable for tangent-module sequences |
| `TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean`, 265; `TauCeti/Algebra/AlgebraicGroup/Representation/PointsAction/VectorExtension.lean`, 129 | `CommHopfAlgCat.IsShortExact.regularVectorSection`, `vectorFactorSet` | extracts a section/factor set from an affine extension; does not construct the non-affine tangent-splitting extension |
| `TauCeti/AlgebraicGeometry/Scheme/WittVector/Verschiebung.lean`, 59, 78 | `AlgebraicGeometry.Scheme.truncatedWittVectorSheafIterateVerschiebung`, `wittVectorSheafIterateVerschiebung` | Witt-vector sheaf maps; confirms the earlier C01 was valid and is now repaired, without supplying general smooth-group V |
| `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean`, 61; `InfinitesimallyLinear.lean`, 319 | `TauCeti.FunctorOfPoints.tangentSpace`, its module instance | dual-number fibre and its linear structure; no group logarithmic transport, pulse or general Verschiebung |

No one-library-lemma near match proves an entire one of the three kept Lean theorems. The primitive library facts named in the README are imports or comparisons, and all seven declarations introduced by `Suggested.lean` are accounted for in the README. No duplicate fully qualified declaration was found. The library search by objects included root-coefficient p-bases, horizontal units, invariant derivations, Frobenius/Cartier, tangent splittings and Verschiebung, rather than only the proposed names.

The following table resolves the external prerequisite citations, including those expanded in a layer's Dependencies paragraph. “Design” means the actual available board design, not a claim that its future package was inspected. File locators in the note column are README line numbers unless otherwise indicated.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §§0.3 and 1.4 | main | yes | `TauCetiRoadmap/PCurvature/README.md`, 144, 310: p-power, Hochschild and rank-one formula |
| 1.1 | AbelianDualityAndLifting §1.1(a), (g) | design | yes | `packages/AbelianDualityAndLifting/design/README.md`, 130, 210: group points and tangent modules |
| 1.2 | DerivedDeRhamCohomology §0.23 | main | yes, field comparison | `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, 296 |
| 1.2 | PCurvature §§2.0 and 2.1 | main | yes, smooth comparison only | `TauCetiRoadmap/PCurvature/README.md`, 371, 397; no use to assume arbitrary PB rings smooth |
| 1.2 | SchemeAndStackFoundations §0.29 | main | yes | `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, 2458: relative Frobenius |
| 1.2 | GaussManinAndKatzPCurvature Layer 2, identified as §2.5 | added unit | yes under its explicit strong hypothesis | `packages/CrystalsAndSyntomicWindowsPartII/additions/unit-p-basis-logarithmic-units.md`, 3–14; the repaired equivalence now explicitly requires reducedness |
| 1.2 | CrystalsAndSyntomicWindows §1.1(a), (c), (h) | design | yes | `packages/CrystalsAndSyntomicWindows/design/README.md`, §1.1: Laurent rings and lifted derivation |
| 1.2 | AbelianDualityAndLiftingPartII §1.1(b) | design | yes | `packages/AbelianDualityAndLiftingPartII/design/README.md`, §1.1: reductions at p |
| 1.6 | SchemeAndStackFoundations §0.29 | main | yes | same relative-Frobenius statement |
| 2.3 | PCurvature §§0.2 and 0.3 | main | yes | `TauCetiRoadmap/PCurvature/README.md`, 118, 144: restricted structures and derivations |
| 2.3 | CrystalsAndSyntomicWindows §2.3(g) | design | yes | `packages/CrystalsAndSyntomicWindows/design/README.md`, 823: natural tangent bases |
| 2.3 | AbelianDualityAndLifting §1.1(g) | design | yes | tangent maps, scalar action, local equality tests |
| 2.4 | PCurvature §2.3 | main | yes | `TauCetiRoadmap/PCurvature/README.md`, 446: local horizontal-unit criterion |
| 2.4 | GaussManinAndKatzPCurvature Layer 2, identified as §2.5 | added unit | yes under its explicit strong hypothesis | clauses (3)–(5) supply unit clauses (6)–(10) |
| 2.4 | ReductiveGroupsPartII Layer RG2.3, identified as §RG2.3.11 | added unit | yes for q=p application | `packages/CrystalsAndSyntomicWindowsPartII/additions/lang-strictly-henselian.md`, 3–12; q=p satisfies r≥1 |
| 2.4 | CrystalsAndSyntomicWindows §2.3(g) | design | yes | finite tangent coordinates |
| 2.8 | ShimuraCompactifications §6.18 | main | yes | `TauCetiRoadmap/ShimuraCompactifications/README.md`, 2229: flat finitely presented commutative groups, finite locally free Frobenius kernel in the smooth case |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, 188: flat affine symmetric-tensor construction |
| 2.8 | AbelianDualityAndLifting §3.5(a) | design | yes | `packages/AbelianDualityAndLifting/design/README.md`, 595: Verschiebung and base change |
| 2.8 | CrystalsAndSyntomicWindows §2.3(a), (b) | design | yes | `packages/CrystalsAndSyntomicWindows/design/README.md`, 726, 736: tangent maps, F and V on fibres |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, 1716: vector extensions with linear kernel maps |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A4, identified as §A4.15 | added unit | yes, subject to availability of its biextension input | `packages/CrystalsAndSyntomicWindowsPartII/additions/biextension-tangent-vector-extension.md`, 1–43 |
| 3.5 | CrystalsAndSyntomicWindows §2.3(a), (b), (d)–(i) | design | yes | `packages/CrystalsAndSyntomicWindows/design/README.md`, 720: universal lift, coordinates, pc and ṽ with correct sign |
| 3.5 | CrystalsAndSyntomicWindows §3.4 | design | yes | same file, 907: AS, including local-ring totality, not only field-valued tests |
| 3.5 | AbelianDualityAndLifting §1.1(b), (f) | design | yes | pairings and faithfulness on arbitrary base changes of a field |
| 3.5 | AbelianDualityAndLifting §2.4 | design | yes | same design, 463: Dual, including exchange and dimension |
| 3.5 | AbelianDualityAndLifting §3.5(a), (b) | design | yes | same design, 595: V and FV adjunction |
| 3.5 | AbelianDualityAndLifting §3.6(a), (c) | design | yes | same design, 668: frames, biextensions and bends |
| 3.5 | AbelianDualityAndLiftingPartII §1.2(b), (c), (e) | design | yes | `packages/AbelianDualityAndLiftingPartII/design/README.md`, 231: cocycle universality and UV; linearity is explicit |
| added 2.5 | GaussManinAndKatzPCurvature §2.2 | main | yes | `TauCetiRoadmap/GaussManinAndKatzPCurvature/README.md`, 456: inverse Cartier map exists without smoothness; isomorphism needs smoothness |
| added 2.5 | PCurvature §§0.3, 1.4 and 2.3 | main | yes | Hochschild and rank-one formulas, local horizontal unit |
| added RG2.3.11 | ReductiveGroupsPartII §RG2.3.7 | main | yes, finite-field starting point | `TauCetiRoadmap/ReductiveGroupsPartII/README.md`, 4871; the addition proves its broader version separately |
| added A4.15 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | universal map among vector extensions |
| added A4.15 | AbelianSchemesAndArithmeticModuli Layer A2, identified as §A2.12 | earlier design's Addition 7 only | the planned text states it; delivered unit not verifiable | `packages/AbelianDualityAndLifting/design/README.md`, 1124; main Layer A2 ends at A2.10; see question above |
| added A4.15 | SchemeAndStackFoundations §1.15 | main | yes for torsors | `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, 3495; Zariski gluing of trivial vector torsors is the addition's explicit representability route |

The three new units belong at the ends of their stated layers, after 2.4, A4.14 and RG2.3.10 respectively. Their ids and `additions.json` agree. Each supplies general mathematics rather than a consumer-specific surrogate; none carries a completed-work record line. Their units have no Lean declarations to elaborate. The biextension unit's planned input is not claimed here to have reached main.

Comparison-only citations were also resolved: KTheoryFiniteLocalFields §3.0 at line 478 supplies differential norm residue for fields; CrystallineCohomology §CR.4.8 at line 7243 supplies the regular locally Noetherian étale logarithmic exact sequences; ReductiveGroups §7a.2 at line 3663 and Layer 9E at line 6619 distinguish Frobenius from Steinberg endomorphisms; AbelianSchemesAndArithmeticModuliPartII §P1.1 at line 311 concerns the Poincaré bundle with universal connection. GroupSchemesOverABase’s scope at lines 1482–1487 expressly excludes the general restricted-Lie theory. None of those restricted statements duplicates the arbitrary-ring, general-group target here.

The open-roadmap ownership search and the supplied main/open heads show no second copy, conflicting revision, dropped cited id or competing addition id for this package. The closest scopes read were the two main roadmaps below and their revision in pull request 6810, DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864, scope line 917), DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request 8589, scope line 711), and PolynomialsInWittCoordinatesPartII (pull request 7273, scope line 870). The board designs of the three family suppliers were read as well.

Overlap check: read PCurvature, GaussManinAndKatzPCurvature, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII and PolynomialsInWittCoordinatesPartII; derivation p-powers, restricted Lie structures and rank-one p-curvature belong to PCurvature; smooth logarithmic forms and the added unit sequence belong to GaussManinAndKatzPCurvature; native invariant derivations belong to Tau Ceti and the Witt-coordinate specialization belongs to PolynomialsInWittCoordinatesPartII; the two DivisorClasses scopes share the eventual arithmetic application but own none of this package's transport or pulse construction.

The dependency check returned:

```text
depcheck: 161 roadmaps, 1042 edges, 0 problem(s)
```

The section check returned:

```text
sections: 0 finding(s) against 0acbcf2b2e67 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward supplier or internal cycle in the inspected contracts. The finite-basis section uses the one-generator proof route; its statement that the one-generator results follow from the general theorem is not used to prove that same general theorem.

### Acceptance file and downstream use

Running the prescribed `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartII/Suggested.lean` from the pinned content checkout exited successfully. Its only warnings were the three declarations using `sorry`, at lines 83, 91 and 101. The imported Tau Ceti module already had its object file. A separate elaboration with `#check @name` for each of the seven declarations confirmed their types: all prime, ring, strict-henselian, PB and finite-index binders needed by the three theorems remain present. The PB structure, coefficient equivalence, π and Euler function have real bodies.

Each of the three admitted theorems was independently tried with `simp`, `rfl` and `infer_instance` on copies. All nine attempts failed to close the relevant goal. Reading the candidate library lemmas also found no exact single-lemma proof of a whole target: a field-only dlog kernel, a finite-field Lang theorem or an inverse-Cartier identity proves at most a component under different hypotheses. No declaration is a boundary-case target, a repeated Check or a restatement of a definition. There is no padding to delete.

| admitted theorem | `simp` | `rfl` | `infer_instance` |
|---|---|---|---|
| `cartier_surjective` | no progress; surjectivity goal remains | not reflexive | goal is not a typeclass |
| `cartier_units_complex` | unresolved conjunction of injectivity, kernel and Cartier identities | not reflexive | goal is not a typeclass |
| `cartier_units_exact` | no progress; exactness/surjectivity conjunction remains | not reflexive | goal is not a typeclass |

The four helper signatures were also checked: `HasUnitPBasis` and `coeff` quantify over a commutative ring; `pi` explicitly carries `[Fact p.Prime]` to form index zero; `euler` is the displayed finite-sum function. Every theorem explicitly carries `[Fact p.Prime]`, its PB witness and, exactly where required, strict henselianity and a finite index type. No section binder was lost and no signature change is needed.

The three headline families in README lines 19–33 are: the Cartier sequence including its scalar and étale forms; the general smooth-group restricted-power/Verschiebung identity; and existence of a pulse with its ten laws. The scalar Cartier clauses are exactly the three Lean theorems. The docstring names the nonstatable group Cartier/sheaf statement, general Verschiebung identity, (RV) and pulse, with the point/tangent transport, general V, biextension and UVE interfaces they lack. Native schemes, affine invariant derivations, elliptic-curve V and Witt-vector-sheaf V do not provide those combined carriers. The repaired docstring now states the precise missing general Verschiebung interface. No import of another roadmap was used as a substitute.

Downstream use: Cartier exact sequence, 6 clauses: PB and π/δ → 1.2 and added GaussManinAndKatzPCurvature §2.5; tangent basis → CrystalsAndSyntomicWindows §2.3(g); J with (Cross) → 2.4; first two exactness assertions → 1.2(f), 2.4(1)–(2); middle integration and final surjectivity → 2.3(f), added ReductiveGroupsPartII §RG2.3.11 at q=p; étale naturality and stalk passage → 2.7 and the pinned small-étale/strict-henselization declarations. The ring-only clauses are `cartier_surjective`, `cartier_units_complex`, `cartier_units_exact`.

Downstream use: restricted power equals Frobenius pullback of dV, 5 clauses: group/tangent points → AbelianDualityAndLifting §1.1; p-map → 2.3(c); V and its finite locally free Frobenius kernel → ShimuraCompactifications §6.18; symmetric-tensor/distribution comparison → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 and 2.8; semilinear variance and base change → CrystalsAndSyntomicWindows §2.3(a), (b) and 2.8. The PID dual-pair statement in 3.5(e) stays as filed; the module docstring correctly records the missing general carriers.

Downstream use: pulse of a biextension, 6 clauses: PID, dual pair and Dual → AbelianDualityAndLifting §§1.1 and 2.4; UVE and linearity → AbelianDualityAndLiftingPartII §1.2; note and tangent-splitting extension → 3.5(a), added A4.15 and the earlier design's Addition 7; FV and bends → AbelianDualityAndLifting §§3.5 and 3.6; pc, ṽ and AS including totality → CrystalsAndSyntomicWindows §§2.3 and 3.4; ten pulse laws and conditional existence → 3.5(c), (d). The package-head availability of the biextension provider is the limitation recorded above; no claim about its unseen delivered unit is made.

### Fidelity and additions beyond the filed text

The comparison is with the filed text of board issue 45402, including hypotheses, quantifiers, statuses and source attributions, not with a later source statement substituted for it.

| filed section | package location | result |
|---|---|---|
| §1, derivations and logarithmic derivatives | README §1.1 | reworded; clauses (a)–(f), finite-chain route and T1/T2 distinctions retained; native p-power and localization clauses cited. The route of §1(b) is corrected: F01 of the preceding review, now 1≤n≤p with zero boundary coefficients; verified against the original counterexample |
| §2, unit p-basis rings | README §1.2 | reworded; clauses (a)–(f), Laurent examples, lifting and dual numbers retained; initial ring laws cited through added §2.5 |
| §3, transport and integration | README §2.3 | reworded; clauses (a)–(f), invariant-derivation comparison and smooth integration retained |
| §4, Cartier | README §2.4 and the three Lean theorems | reworded; (Cross), all ten (Cart) clauses, their hypotheses and comparison with Milne retained |
| §5, notes and pulses | README §3.5 | reworded; note, ten pulse laws, conditional (Pulse), conditional (RV), source closed terms and fixed-point lifting retained; 2.8 gives an additional unconditional route without deleting the filed one |
| Addition 1, unit sequence | addition `packages/CrystalsAndSyntomicWindowsPartII/additions/unit-p-basis-logarithmic-units.md`, §2.5 | carried as the supplier unit; the original unique-root hypothesis is unchanged; prior F02 repairs an explanatory clause added beyond the filed text |
| Addition 2, tangent extension | addition `packages/CrystalsAndSyntomicWindowsPartII/additions/biextension-tangent-vector-extension.md`, §A4.15 | carried, with the further locally free/base-change-compatible Lie-algebra clause (d) |
| Addition 3, relative Lang | addition `packages/CrystalsAndSyntomicWindowsPartII/additions/lang-strictly-henselian.md`, §RG2.3.11 | corrected: F01 of the first review. The repair replaces the filed power-of-p phrase by q=p^r, r≥1; the general and vector-group statements remain as filed |

Filed text: 5 sections compared, together with all 3 filed supplier additions; departures: none.

### Beyond the filed text

§1.6 supplies finite unit p-bases over arbitrary rings; §2.7 supplies étale-sheaf exactness; §2.8 supplies the general smooth-group V identity; A4.15(d) supplies tangent splittings for nonsmooth groups with finite locally free, base-change-compatible Lie algebra. The earlier repaired units add the proof of reducedness plus basis equivalence and the zeroth-Frobenius negative control. The latest repair makes the zero boundary coefficients of the chain recurrence explicit. Additional sign, rank-zero, nilpotent, repeated-coordinate and sheaf/global-section Checks, explicit pinned-library contracts and three coordinate acceptance theorems were also reviewed. The original filed statements remain alongside these generalizations.

### Source independence and research scope

Seventeen prose/formulation comparisons were made: README lines 127–145, 146–170, 171–184, 200–209, 230–270, 310–332, 362–401, 425–477, 485–506, 535–583, 585–611, 671–719, 755–800, 810–900 and 909–910, the Lang addition's route, and the repaired module-docstring paragraph. They were compared with the cited OAI modules, MilneADT, SGA3-VIIA, OAI26TCD and MilneAG. The shared expressions are mathematical terminology and forced formulas; no reproduced explanatory sentence or clause-by-clause rewriting was found. In particular, the repaired Lang route now describes Milne’s different argument in its own words, and the repaired p-basis route supplies its own elementary proof. No copied table, figure or exercise list was found, and the seven Lean declarations do not reproduce a foreign declaration's name, binders and statement together.

OAI26lib is a module collection, not a book with a chapter table of contents. Its inspected file headings/import organization were compared with the roadmap: the many small SY files are combined into ring calculus and transport/exactness layers, and BX into the pulse target; the three generalizations are expressly additional mathematics. The order is forced by the stated needs: 1.1 before 1.2; these before 2.3 and 2.4; 2.4 before 2.7; 2.3 before 2.8; 2.3, 2.4 and 2.8 before 3.5. No layer is named for a source chapter, and no independent run of source chapters is used as the plan. Locator counts below collapse repetitions: 56 OAI file locators, three OAI26TCD section/theorem locators, five MilneADT locators, four SGA3-VIIA locators and the Lang addition’s one MilneAG locator, totaling 69.

The [SMF publisher record for SGA 3, Tome I](https://smf.emath.fr/node/44176) confirms Documents Mathématiques 7, 2011, including Exposé VII_A. The unrefereed OpenAI collection supplies the Cartier and pulse headline classes; the maintainers’ decision covers that publication-status test. The mathematical field and the function-field BSD application are explicit in the README and the inspected assembly.

Source independence: 17 passages compared with 5 sources; no copied prose or reused presentation found; largest share OAI26lib, 56 of 69 distinct file/theorem/section locators; contents comparison with its module organization: independent mathematical layers, with their order forced by the cited prerequisites.

Research link: The Cartier and pulse interfaces feed OpenAI's 2026 formal route to finite Tate–Shafarevich groups and the function-field BSD formula, as the README and assembly terms specify. OAI26TCD §13.2 uses restricted Lie algebras and Poincaré biextensions; MilneADT III §5 and SGA3-VIIA §§4 and 6 supply the classical surrounding theory.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the unrefereed OpenAI collection's Cartier and pulse classes. This is algebraic geometry; the general V comparison uses SGA3-VIIA (SMF, 2011). The lowest interfaces are native derivations, Frobenius and group tangent constructions. The named research use is function-field BSD; no personal mathematical source was identified.

## Not verifiable

- The OpenAI source development was read as text at its recorded commit, including the closed assembly terms, and was not rebuilt. Its filed statuses remain as filed.
- Current delivered package heads of CrystalsAndSyntomicWindows, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII were absent from the supplied package inventory and from the package READMEs available here. Their board designs were opened and provide the statements in the supplier table. In particular, the earlier review of AbelianDualityAndLifting records A2.12 as delivered, but the actual current unit was unavailable; its owner and precise statement are known. No absence or mathematical defect is inferred from that access limit.
- All mathematical source texts needed for the sampled locators were readable. MilneAG was checked in v2.00, whose numbering the addition specifies. The source authors are OpenAI, Milne and the SGA authors/editors; the material supplied does not identify the package operator sufficiently for a more detailed author-identity comparison.

Automatic checks set aside as false positives: the absent-on-main A4.15 and RG2.3.11 are this package's actual addition units; the three family names resolve to available board designs earlier in the merge order. Their unavailable delivered heads, especially the A2.12 input, remain the limits above rather than being marked verified on main.

## Source issues

- **Misprint** in MilneADT at Chapter III, after Lemma 5.8, printed p. 270: the source says item (ii) expresses p-inverse-linearity; it should be item (i); affects nothing.
- **Misprint** in MilneADT at Appendix B, proof of Proposition B.4, printed p. 315: the source says every finite group scheme over a field arises from a p-Lie algebra; it should be every finite commutative group scheme killed by relative Frobenius; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "e5b8db33549d60fcf8f3350975d579036bbbf721", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
