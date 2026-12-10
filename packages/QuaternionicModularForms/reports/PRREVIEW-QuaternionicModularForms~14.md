# Review of QuaternionicModularForms (pull request #5144 at 389e90f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 434 changed lines since `280fad0`. It checked the new §§2.8, 2.9 and 3.5, the three amended sentences (Scope, Generality, Convention 3), the new supplier-contract entries and Dependencies lines, and every cross-roadmap and library citation in them, and recomputed their formulas and Checks. All of them hold; the previous review raised no finding. Accepted with no finding, two small corrections (the opening summary does not mention the new sections; the uniqueness of the coefficient form in §3.5 lacks an input when several real places ramify) and one format note, none blocking; one licence question is left to the human reviewers.

## C01 — The opening summary still describes the roadmap without the holomorphic forms that §§2.8, 2.9 and 3.5 add

A reader of the overview learns nothing of the indefinite case. The summary's list of what the roadmap builds ends with Bol's identity and the theta maps, and its end theorems end with §§2.5–2.6 (lines 3–24). Meanwhile the scope list (lines 50–54) and the reading guide (lines 362–365) now name §§2.8–3.5. One sentence would close the gap, for instance: "For a quaternion division algebra over a totally real field it also builds holomorphic forms at the split real places, compares them with definite and automorphic forms, and gives their Hermitian pairings, Hecke adjoints and simultaneous eigenbases (§§2.8, 2.9, 3.5)." If the finiteness of §2.8 or the eigenbasis of §3.5 is meant as an end theorem, the module docstring of `Suggested.lean` would then name it too.

## C02 — When two or more real places ramify, the uniqueness of the invariant form on `W` in §3.5 rests on a step the cited theorem does not give

§3.5 (lines 1493–1496) says that `⟨,⟩_W` is unique up to a positive scalar because `W` is irreducible under `∏_{τ∈Σ_r}SU(2)`, and it cites `TauCeti.SU2.isIrreducible_symPower`. That theorem treats one factor: `Sym^n` of a single `SU(2)` (`TauCeti/RepresentationTheory/SU2/Irreducible.lean`). For `#Σ_r≥2`, `W=⊠_τSym^{n_τ}` is an external tensor product. Neither the Tau Ceti pin nor Mathlib has a declaration giving the irreducibility of such a product. The claim is true and nothing later uses it, so no stated result is affected, but an implementer has no input for the step. Either add the step, or limit the sentence:

- The step: an external tensor product of irreducible finite-dimensional complex representations of two groups is irreducible, because by Burnside's theorem the group algebra of the product maps onto `End V⊗End V′=End(V⊗V′)`.
- The limited sentence: "unique up to a positive scalar when `#Σ_r≤1`; otherwise fix one".

## N01 — The new sections leave gaps in the numbering

Layer 2 now runs §§2.1–2.6 and then §2.8, and Layer 3 runs §§3.1–3.3 and then §3.5, with nothing in the README explaining the missing 2.7 and 3.4. In the README, 2.7 and 3.4 occur only as other roadmaps' sections (CompletedCohomologyAndLocalGlobalCompatibility §2.7, AdelicAlgebraicGroups §3.4), and the roadmap name already tells them apart. Numbering the new sections 2.7, 2.8 and 3.4 now, before anything cites them, would spare a reader from looking for deleted sections.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.8: slash is a right action of `G⁺`; `f|t=∏τ(t)^{ξ_τ}f` | `x,y∈G⁺`; `t∈Fˣ` | `j(xy,z)=j(x,yz)j(y,z)`, det multiplicative; at `Σ_s` `τ(t)^{2v}τ(t)^{−k}`, at `Σ_r` `t^{n+2v}` | Pass |
| §2.8: `v_τ=k_τ−1` gives Mathlib's slash | `ModularForm.slash_def` at pin | `σ g(f(g•τ))·|det|^{k−1}·denom^{−k}`; `σ=id` on `GL₂⁺` | Pass |
| §2.8 Components: inverse well defined | `γc_iu=γ′c_iu′` | `γ′⁻¹γ=c_iu′u⁻¹c_i⁻¹∈Γ_i⁺`, so `f|γ⁻¹=f|γ′⁻¹` | Pass |
| §2.8 Central units and Checks 2–3 | `ε=−1`; indefinite over `ℚ`, `k` odd; Hamilton, `n=1` | `(−1)^{2v−k}−1=−2`; `(−1)^1−1=−2`; so `φ=0` | Pass |
| §2.8 Twist `v→v+1` | `γ∈Dˣ₊` | `|nrd γ|_f=∏τ(nrdγ)⁻¹`; `W` gains `∏_{Σ_r}τ(nrdγ)`; net `∏_{Σ_s}τ(nrdγ)^{−1}`, as (iii) at `v+1` needs; `ξ+2` | Pass |
| §2.8 Splittings | `ψ_g=φ_g|x⁻¹`, `ι′=xιx⁻¹`; `x′=xι(y)⁻¹` | `ψ_{γg}|ι′(γ)=φ_{γg}|ι(γ)x⁻¹=φ_g|x⁻¹`; `det x′_τ=det x_τ/τ(nrd y)>0` | Pass |
| §2.8 Orientation Check | conjugation by `diag(1,−1)` | `((a,−b),(−c,d))`; `M′(−z̄)=−conj(Mz)`; `c′z′+d′=conj(cz+d)` | Pass |
| §2.8 Finiteness: invariant weighted norm | `γ∈Γ_i⁺`, `ξ` parallel | factor `∏_{all τ}τ(nrdγ)^{−ξ/2}=N(nrdγ)^{−ξ/2}=1` since `|nrd γ|_f=1` | Pass |
| §2.8 Finiteness: inputs | `TauCeti.montel`; AdelicAlgebraicGroups §3.4 | Montel needs proper `V`, `E`, open `Ω`, local bounds; §3.4 gives `Γ\(D_∞ˣ/ℝ_{>0})` compact for division `D` | Pass |
| §2.9 `Φ_φ` well defined | two decompositions | `δ=γ′⁻¹γ∈Dˣ₊`; `φ_{δg_f}|ι(δ)ι(g_∞)=φ_{g_f}|ι(g_∞)` | Pass |
| §2.9 (2) | `tκ_θ` at `z₀=i` | `κ_θ·i=i`, `c i+d=te^{−iθ}`; factor `t^{2v−k}e^{ikθ}` | Pass |
| §2.9 (3) lowering operator | any `k,v`, at `1` | `R(A)F=kf+2if_z−2if_z̄`, `R(B)F=−ikf+2f_z+2f_z̄`; `½(R(A)−iR(B))F=−2if_z̄=h(i)` | Pass |
| §2.9 (3) weight of `h` | `y²∂/∂z̄` under `γ` | gives `det^{v+1}j^{−k}j̄^{−2}`, the `(k−2,v′)` slash exactly for `v′=v−1`; `ξ` unchanged | Pass |
| §2.9 (4) inversion | `b_z` | `b_z·i=z`, `det b_z=1`, `j(b_z,i)=y^{−1/2}`, so `Φ(g_fb_z)=y^{k/2}φ_{g_f}(z)` | Pass |
| §2.9 brackets | `H`, `X^±` explicit | `[H,X⁺]=2X⁺`, `[H,X⁻]=−2X⁻`, `[X⁺,X⁻]=H`; equal Tau Ceti's `compactCartanH/X/Y` | Pass |
| §2.9 Casimir | `Ω=H²/4+(X⁺X⁻+X⁻X⁺)/2` | `=H²/4+X⁺X⁻−H/2`; with `R(X⁻)Φ=0`: `(k/2)(k/2−1)`; `gl2Casimir_apply` same normalisation | Pass |
| §2.9 `μ_τ=(v−1,v−k+1)` | `Sym^{k−2}⊗det^{v−k+1}` | Casimir `(k/2−1)(k/2)`; central `2v−k=ξ`; the dual would give `−ξ` | Pass |
| §2.9 Checks | `(k,v)=(2,1),(12,11)`; `f=z,z̄`; `R(X⁺)`, `k=2`, `f=1` | `ξ=0,Ω=0`; `ξ=10,Ω=30`; `0`, `−2i`; `kf+2if_z=2` | Pass |
| §3.5 `P` invariant | `γ∈Dˣ₊`; `γ=2` over `ℚ` | first two factors `×∏τ(nrdγ)^{−ξ}=|nrdγ|_f^{ξ}`; at `γ=2`: `4^{−ξ}·4^{ξ}=1` | Pass |
| §3.5 null fixed set | `#Σ_s=2` | `γ∉F` is nonscalar under each `ι_τ`, fixes at most one point per factor; countable union is null | Pass |
| §3.5 level formula, Check 1 | Hurwitz `U`, `U′=U∩U₁(3)` | `I_{U′}(1)=1/3`; `½·(8/12)=1/3`; `[U:U′(Fˣ∩U)]=4` | Pass |
| §3.5 adjoint, Check 2 | `φ=|nrd|_f`, `ξ=2`, prime `p` | `T_p:p(p+1)`; `T_{η⁻¹}:(p+1)/p`; `p²·(p+1)/p=p(p+1)` | Pass |
| §3.5 good places | `|nrd η_v|_f=q⁻¹`, `|nrd ϖ|_f=q⁻²` | `T_v^*=q^ξS_v⁻¹T_v`, `S_v^*=q^{2ξ}S_v⁻¹`; `q^{−ξ}S_v` unitary; example `S_p=p²=p^ξ` | Pass |
| §3.5 Check 4 | indefinite over `ℚ`, `U′=U∩U₁(3)` | `[U:U′]=8`, `Fˣ∩U={±1}`, `Fˣ∩U′=1`; ratio `4` | Pass |
| §3.5 uniqueness of `⟨,⟩_W` | `#Σ_r=2` | needs `Sym^{n₁}⊠Sym^{n₂}` irreducible; cited theorem covers one factor | C02 |
| §3.5 Tau Ceti identifications, `Σ_s=∅` | class sum, mass, pairing | weights `1/#(Γ∩gKg⁻¹)`; index `[UFˣ:U′Fˣ]=[U:U′]/[Fˣ∩U:Fˣ∩U′]` | Pass |
| Generality sentence | §§3.1–3.2 | first sentence of Generality already exempts §§3.1–3.2; new clause agrees | Pass |
| Summary against change | lines 3–24 | no mention of §§2.8–3.5 | C01 |
| Description: skipped ids | 2.7, 3.4 | README uses them only as CompletedCohomologyAndLocalGlobalCompatibility §2.7 and AdelicAlgebraicGroups §3.4 | Pass |
| Sample §2.6 (untouched) | williams Def. 1.1–1.2, Thm 1.3 | `Ω₁(n)` with `a,d∈1+n` (p. 4); five conditions (pp. 4–5); `h`-coset decomposition (p. 5) | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.8 | AdelicAlgebraicGroups §3.4, compactness of anisotropic quotients | yes, README:2997 at main `df6fd13` | yes | `Γ\(G(F_∞)/A_G(ℝ)^0)` compact iff `G^der` anisotropic; `SL_1(D)` case |
| §2.8 | AdelicAlgebraicGroups §4.1 *weak-approximation-gln* | yes, :3644 | yes | split tori over `F` |
| §2.8 | AdelicAlgebraicGroups §4.6 *quaternion-norm-images* | yes, :4696 | yes | `det=Nrd` under splittings; `ℝ_{>0}` at ramified real places; global image |
| §2.8 | AdelicAlgebraicGroups §5.3 *quaternion-class-sets* | yes, :5125 | yes | `Cl(U)` finite for every `D` |
| §2.9 | AdelicAlgebraicGroups §§3.4, 4.1, 4.6, 5.3 | yes | yes | as above |
| §2.9 | ArithmeticLocallySymmetricSpaces ALS.F.1 | yes, README:213 | yes | maximal compact subgroups |
| §2.9 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes, :629 | yes | smooth, `K_∞`-finite, `Z(𝔤)`-finite, moderate growth |
| §2.9 | ArithmeticLocallySymmetricSpaces ALS.F.7 | yes, :700 | yes | `V_λ` of `Res_{F/ℚ}G` |
| §2.9 | AutomorphicFormsOnReductiveGroups §7.4 | yes, README:1248 | yes | Gross's model `F(γg)=ρ(γ)F(g)`, `F(gu)=F(g)` |
| §3.5 | AdelicAlgebraicGroups §5.3 *definite-quaternion-stabilizers* | yes, :5150 | yes | `Γ_x/(Γ_x∩Fˣ)` finite |
| §3.5 | ArithmeticLocallySymmetricSpaces ALS.3.1 | yes, :2325 | yes | `[UαU]` on `M^U` is translation then trace |

- Source locators: the changed passages carry none; read williams Definitions 1.1–1.2 and Theorem 1.3 (williams lines 191–247, pp. 4–5) for the sampled, untouched §2.6.
- Library declarations opened at Mathlib `9a422c5b`: `Analysis/Complex/UpperHalfPlane/Measure.lean:48,88`; `NumberTheory/ModularForms/Petersson.lean:33,42`; `NumberTheory/ModularForms/SlashActions.lean:138`; `MeasureTheory/Group/FundamentalDomain.lean:407`; `Analysis/InnerProductSpace/JointEigenspace.lean:136` (namespace `LinearMap.IsSymmetric`).
- Library declarations opened at Tau Ceti `f98bd9c3` (19): `Montel/Basic.lean:65`; `MeasureTheory/Group/ProperlyDiscontinuous.lean:105`; `Fuchsian/RealSplitting.lean:93,222,267`; `NormOneImage.lean:43`; `Discrete.lean:180`; `GL2/CompactCartan.lean:70,77,84,91,98,105,289,301,330,341`; `DoubleCoset/WeightedPairing.lean:100,189,309,359,416`; `ClassSum.lean:101,166`; `Mass.lean:258`; `Coinduced/ClassSum.lean:53`; `Coinduced/Pairing.lean:136`; `Petersson/Basic.lean:107`; `SU2/Irreducible.lean:162`.
- Cross-roadmap citations resolved (11, table above), on main `df6fd13`.
- Automatic checks on 389e90f: every substance check 0; TeX-syntax 8 and changes-outside-the-folder 4, both set aside below. `lake env lean TauCetiRoadmap/QuaternionicModularForms/Suggested.lean`: exit 0, no output. `Suggested.lean` is unchanged and declares nothing, so there was nothing to `#check` or to probe for padding.
- Dependency check with `--movable --pr 5144`: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. `git diff --stat` outside the six folders of this pull request is empty.
- Previous review (of an earlier pull request): no finding to re-check.

Overlap check: read AutomorphicGaloisRepresentations, CompactOperators and GL2AutomorphicRepresentationsAndTransfer (the three listed), and HilbertModularForms, HilbertModularVarietiesAndShimuraCurves and ArithmeticFuchsianGroups; shared: Petersson adjoints and simultaneous eigenbases, owner HilbertModularForms §5.5 for `M₂(F)` and §3.5 here for division algebras (distinct objects); the definite adjoint formula, where HilbertModularVarietiesAndShimuraCurves R18.3.5 states an integral perfect `O`-pairing, a different object from §3.5's complex Hermitian product; the positive unit group and discreteness for one real splitting, owner ArithmeticFuchsianGroups §§1.8–1.9 (added in this pull request, later in the merge order), which §2.8 uses in general-`Σ_s` form only as proof steps, not as owned targets; none of the 36 open roadmap pull requests listed shares an object.

Source independence: changed passages only; the added §§2.8, 2.9 and 3.5 and the three amended sentences cite no source (their inputs are supplier sections and library declarations), so no locator applies; 6 added passages (§2.8 Splittings and Finiteness, §2.9 (2)–(4) and the Casimir paragraph, §3.5 Level and translation, and Adjoints) read for borrowed phrasing, none found; largest share of the README's locators buzzard-eigen, 6 of about 26 (williams also 6), unchanged; arrangement not compared again (no layer added, removed or reordered).

Research link: Layers 3–5 carry out the overconvergent quaternionic forms and Fredholm theory of Buzzard, *Eigenvarieties* (2007), Loeffler (arXiv:0901.2279) and Liu–Wan–Xiao (arXiv:1412.2584) for eigenvarieties over totally real fields (AutomorphicGaloisRepresentations §0.3); §§2.8–3.5 add holomorphic Shimura-curve forms, whose Jacquet–Langlands comparison the README leaves to consumers; rests on the README's References, Scope and Downstream consumers.

## Not verifiable

- Harder (1987), §3, and Gross (1999): paywalled, cited by locator only, untouched by this change.
- The description's results from `gen_umbrella.py --stats` and the topic and area scripts: not run by this review.
- A wording comparison of §§2.8–3.5 with textbook treatments of Shimura-curve forms and Maass operators: none is cited, and none is in the sources cache.

Automatic checks set aside as false positives:
- The TeX-syntax hits on lines 1290, 1566 and 1578. They lie inside fenced `text` code blocks indented under list items, where braces are allowed.
- The four changes-outside-the-folder hits. They are in the other roadmap folders this pull request owns (ArithmeticFuchsianGroups, AutomorphicGaloisRepresentationsPartII, HodgeTateAndCanonicalSubgroups, QuaternionArithmetic), each reviewed on its own.

## Source issues

- **Error** in williams at Theorem 1.3, p. 5: the source writes `GL₂(𝔸_K)` as `h` double cosets `GL₂(K)g_i(GL₂(ℂ)×Ω₁(n))`, one per ideal class; it should be indexed by `Kˣ\𝔸_{K,f}ˣ/det Ω₁(n)`, of order `h·#((𝒪_K/n)ˣ/image of 𝒪_Kˣ)`; affects a stated result.

## For the human reviewers

- **Licence.** The description names liubaiying101/extended-riemann-hypothesis-totally-real-CM (its pull request 12) as the survey behind the new sections. `Suggested.lean` is unchanged and declares nothing, and the README quotes no code from that repository. Its licence was not read.
- **Licence.** The README's "Existing Lean work" section (unchanged) links WilliamCoram/PhD at `eefb3d9`. Its licence was not read.
