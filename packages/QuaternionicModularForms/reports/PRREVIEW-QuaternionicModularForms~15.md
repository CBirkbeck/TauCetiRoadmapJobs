# Review of QuaternionicModularForms (pull request #5144 at 15d8cfd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 434 changed lines since `280fad0`. It recomputed the formulas, proof steps and Checks of the new §§2.8, 2.9 and 3.5, read the three amended sentences and the new supplier-contract and Dependencies entries, and resolved every supplier section and library declaration they cite; all hold, and the folder is unchanged since the head the previous review read. Accepted with no finding, three small corrections (two carried over from the previous review, one in untouched text) and one format note, none blocking; two licence questions are left to the human reviewers.

## C01 — The opening summary does not mention the holomorphic forms that §§2.8, 2.9 and 3.5 add

A reader of the overview learns nothing of the indefinite case: its list of what the roadmap builds ends with Bol's identity and the theta maps, and its end theorems end with §§2.5–2.6 (lines 3–24), while the ownership list (lines 50–54) and the reading guide (lines 362–365) now name §§2.8, 2.9 and 3.5. This text is unchanged since the previous review raised the point. One sentence would do, for instance: "For a quaternion division algebra over a totally real field it also builds holomorphic forms at the split real places, compares them with definite and automorphic forms, and gives their Hermitian pairings, Hecke adjoints and simultaneous eigenbases (§§2.8, 2.9, 3.5)." If the finiteness of §2.8 or the eigenbasis of §3.5 is meant as an end theorem, the module docstring of `Suggested.lean` would then name it and the carrier it lacks.

## C02 — With two or more ramified real places, the uniqueness of the invariant form on `W` in §3.5 cites a theorem that covers one factor only

§3.5 (lines 1493–1496) says `⟨,⟩_W` is unique up to a positive scalar because `W` is irreducible under the product of copies of `SU(2)`, citing `TauCeti.SU2.isIrreducible_symPower`. That theorem is the irreducibility of `Sym^d(ℂ²)` under one `SU(2)` (`TauCeti/RepresentationTheory/SU2/Irreducible.lean`). For `#Σ_r≥2`, `W=⊠_τSym^{n_τ}⊗det^{v_τ}` is an external tensor product, and I found no declaration at the Tau Ceti or Mathlib pin giving the irreducibility of such a product. The claim is true and nothing later depends on uniqueness (every identity of §3.5 holds for any fixed invariant form), so no stated result is affected; an implementer simply has no input for the step. This text too is unchanged since the previous review. Either name the step (an external tensor product of irreducible finite-dimensional complex representations of two groups is irreducible, since by Burnside's theorem the image of the group algebra of the product is `End V⊗End V′`), or write "unique up to a positive scalar when `#Σ_r≤1`; otherwise fix one".

## C03 — Untouched text: README §1.3 (line 649) and References (line 1960) place Buzzard's weight dictionary in §8; it is in §9

A reader who opens §8 of *Eigenvarieties* for `k=n+2`, `w=v+n+1` does not find it. In the author's copy §8 ("Thickenings of K-points and weight") ends on p. 66 and §9 ("Classical automorphic forms") begins on p. 67; the sentence setting `k=n+2` and `w=v+n+1` is on p. 70, in §9 (buzzard-eigen lines 2374 and 2510–2511). The page is right, the section is not. Write "§9, p. 70" in both places. The pull request did not write this text; it is for a separate change.

## N01 — "For `D` not split" in the Splittings item of §2.8 (line 1203) restricts nothing

§2.8 assumes throughout that `D` is a division algebra, so the clause reads as a case distinction that is not there. "For `x∈G⁺` (so `det x_τ>0` on `Σ_s`)" says what is meant.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.8 slash, central exponent | `t∈Fˣ` scalar | `Σ_s`: `det^v j^{−k}=t^{2v−k}`; `Σ_r`: `t^{n+2v}` by §1.3's scalar rule | Pass |
| §2.8 `v=k−1` is Mathlib's slash | `ModularForm.slash_def` at pin | `σ g(f(g•τ))·|det g|^{k−1}·denom^{−k}`; `σ=id`, `|det|=det` on `GL₂⁺(ℝ)` | Pass |
| §2.8 (iii) rewritten | `γ∈Dˣ₊` | `φ(γz,γg)|γ=∏nrd^{−v}(cz+d)^{k}φ(z,g)` from `φ_{γg}|γ=φ_g` | Pass |
| §2.8 Central units; Checks 2, 3 | `ε=−1`; `k` odd over `ℚ`; Hamilton `n=1`, `v=0` | `φ_{εg}=φ_g`, so `(∏τ(ε)^ξ−1)φ=0`; `(−1)^{2v−k}=−1`; `(−1)^1=−1` | Pass |
| §2.8 Twist | `γ∈Dˣ₊`, `v→v+1` | slash gains `∏_{all τ}τ(nrd γ)=|nrd γ|_f⁻¹`; cancels `|nrd γg|_f=|nrd γ|_f|nrd g|_f`; `ξ+2` | Pass |
| §2.8 Splittings | `ι′=xιx⁻¹`; `y∈Dˣ`; `x′=xι(y)⁻¹` | `ψ_{γg}|ι′(γ)=φ_{γg}|ι(γ)x⁻¹=ψ_g`; `det x′_τ=det x_τ/τ(nrd y)>0`; `ι′(γ)=x′ι(yγy⁻¹)x′⁻¹` | Pass |
| §2.8 Orientation Check | `diag(1,−1)` | `((a,−b),(−c,d))`; `M′(−z̄)=−conj(Mz)`; `c′z′+d′=conj(cz+d)` | Pass |
| §2.8 Finiteness: invariant norm | `γ∈Γ_i⁺`, `ξ` parallel | `‖f(γz)‖Im(γz)^{k/2}=‖f(z)‖Im z^{k/2}·N(nrd γ)^{−ξ/2}`; `N(nrd γ)=1` (totally positive unit) | Pass |
| §2.8 Finiteness: finite index | `E=Fˣ∩U`, norm-one `Γ¹` | `nrd(E)=E²` of finite index in `𝒪_Fˣ`, so `[Γ_i⁺:Γ¹E]<∞` | Pass |
| §2.8 Finiteness: inputs | `TauCeti.montel`; AdelicAlgebraicGroups §3.4 | Montel: proper `E`, open `Ω`, locally bounded; §3.4: `Γ\(G(F_∞)/A_G(ℝ)^0)` compact iff `G^der` anisotropic | Pass |
| §2.9 definite case | `Σ_s=∅` | `φ(γg)=φ(g)|γ⁻¹=ρ(γ)φ(g)`; `W` with `a↦a|γ⁻¹` is `V_λ^∨`, `λ=(n+v,v)` (§2.5) | Pass |
| §2.9 `Φ_φ` well defined | two decompositions | `δ=γ′⁻¹γ∈Dˣ₊`; `φ_{δg_f}|ι(δ)ι(g_∞)=φ_{g_f}|ι(g_∞)` | Pass |
| §2.9 (2) | `tκ_θ` at `i` | `κ_θ·i=i`; `ci+d=te^{−iθ}`; factor `t^{2v−k}e^{ikθ}` | Pass |
| §2.9 (3), Check 2 | `f=z`, `z̄` (`k=v=0`); `f=1` (`k=2`, `v=1`) | `R(A)F=2if_z−2if_z̄`, `R(B)F=2f_z+2f_z̄`; `R(X⁻)F=−2if_z̄`: `0`, `−2i`; `R(X⁺)F=½(2+i(−2i))=2` | Pass |
| §2.9 (3) weight of `h` | `y²∂_z̄` under `γ` | factor `det^{v−1}(cz+d)^{2−k}`: weight `(k−2,v−1)`, `ξ` unchanged | Pass |
| §2.9 (4) | `b_z` | `b_z·i=z`, `det=1`, `j=y^{−1/2}`; `Φ(g_fb_z)=y^{k/2}φ_{g_f}(z)` | Pass |
| §2.9 Casimir, `μ_τ` | `Sym^{k−2}⊗det^{v−k+1}` | `R(H)=k`; `Ω=k²/4−k/2`; `V_μ`: `(k/2−1)(k/2)`, central `k−2+2(v−k+1)=2v−k` | Pass |
| §2.9 Checks 1, 3 | `(k,v)=(2,1),(12,11)`; `k=1` | `ξ=0,Ω=0`; `ξ=10,Ω=30=5·6`; `−1/4<0≤(m/2)(m/2+1)` | Pass |
| §2.9 central character | `z=au` | `φ_{ag}=∏τ(a)^{−ξ}φ_g`; `ω_∞(a)=∏τ(a)^{ξ}`; `r_z^m` scalar, so `r_z` diagonalisable | Pass |
| §3.5 `P` invariant; Check 3 | `γ∈Dˣ₊`; `γ=2` over `ℚ` | first two factors `×∏τ(nrd γ)^{−ξ}=|nrd γ|_f^{ξ}`; `4^{−ξ}·4^{ξ}=1` | Pass |
| §3.5 level formula; Checks 1, 4 | Hurwitz, `U′=U∩U₁(3)`; indefinite over `ℚ` | `1/12`; stabiliser order `3`, `1/3=½·8·(1/12)`; `[U:U′(Fˣ∩U)]=8/2=4` | Pass |
| §3.5 level formula, `Σ_s≠∅` | orbit `O` of `uU′` | `#O=[Γ̄_i:Γ̄′]·[E:E′]`; `E` fixes `Φ(z,c_iu)`; term `=[E:E′]⁻¹∫Σ_{u∈O}` | Pass |
| §3.5 adjoint; Check 2 | `φ=|nrd|_f`, `ξ=2`, prime `p` | `T_p:(p+1)p`; `T_{η⁻¹}:(p+1)/p`; `p²(p+1)/p=p(p+1)`; `S_p=p²` | Pass |
| §3.5 good places | `|nrd η_v|_f=q⁻¹`, `|nrd ϖ_v|_f=q⁻²` | `T_η=S·T_{η⁻¹}`; `T_v^*=q^ξS_v⁻¹T_v`; `S_v^*S_v=q^{2ξ}` | Pass |
| §3.5 definite comparison | `UηU=⊔Ux_t` | `Uη⁻¹U=⊔x_t⁻¹U`; `T^E_{η⁻¹}Φ=ΣΦ(·x_t⁻¹)=T_η` | Pass |
| §3.5 null fixed set | `#Σ_s≥1` | nonscalar in `GL₂⁺(ℝ)` fixes ≤1 point of `𝔥`; countable union, non-atomic `μ` | Pass |
| §3.5 uniqueness of `⟨,⟩_W` | `#Σ_r=2` | needs `Sym^{n₁}⊠Sym^{n₂}` irreducible; cited theorem is one `SU(2)` | C02 |
| Summary against change | lines 3–24 | no mention of §§2.8, 2.9, 3.5 | C01 |
| Sample §1.3 (untouched, used by §2.8) | buzzard-eigen | dictionary at p. 70 in §9 (§9 starts p. 67), README says §8 | C03 |
| Sample §3.3 (untouched) | buzzard-eigen Lemmas 12.2, 13.1 | Lemma 12.2 pp. 78–79 (lines 2880–2896); Lemma 13.1 pp. 79–80 (line 2920) | Pass |
| Sample §2.6 (untouched) | williams Def. 1.1, Thm 1.3 | `Ω₁(𝔫)`: `c∈𝔫`, `a,d∈1+𝔫` (line 196); `h` cosets (lines 237–241) | Pass; source issue |
| Description: skipped ids 2.7, 3.4 | README at merge base | lines 231 (`§3.4` under AdelicAlgebraicGroups) and 1525 (`2.7`) already use them | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.8 | AdelicAlgebraicGroups §3.4 | yes (*Arithmetic quotients of anisotropic groups are compact*) | yes | compact iff `G^der` anisotropic; `SL_1(D)` case |
| §2.8 | AdelicAlgebraicGroups §4.1 | yes (*weak-approximation-gln*) | yes | split tori over `F` |
| §2.8 | AdelicAlgebraicGroups §4.6 | yes (*quaternion-norm-images*) | yes | `det=Nrd` under splittings; global image positive at ramified real places |
| §2.8 | AdelicAlgebraicGroups §5.3 | yes (*quaternion-class-sets*) | yes | `Cl(U)` finite for every `D` |
| §2.9 | AdelicAlgebraicGroups §§3.4, 4.1, 4.6, 5.3 | yes | yes | as above |
| §2.9 | ArithmeticLocallySymmetricSpaces ALS.F.1 | yes | yes | real points, maximal compact subgroups |
| §2.9 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | smooth, `K_∞`-finite, `Z(𝔤)`-finite, moderate growth |
| §2.9 | ArithmeticLocallySymmetricSpaces ALS.F.7 | yes | yes | `V_λ` of `Res_{F/ℚ}G` |
| §2.9 | AutomorphicFormsOnReductiveGroups §7.4 | yes | yes | `F(γg)=ρ(γ)F(g)`, `F(gu)=F(g)` |
| §3.5 | AdelicAlgebraicGroups §5.3 | yes (*definite-quaternion-stabilizers*) | yes | `Γ_x/(Γ_x∩Fˣ)` finite |
| §3.5 | ArithmeticLocallySymmetricSpaces ALS.3.1 | yes | yes | `[UαU]m=Σα_im`; translation then trace |

- Source locators read against the text: 5 (buzzard-eigen §9 p. 70, Lemmas 12.2 and 13.1; williams Definition 1.1 and Theorem 1.3); the changed passages carry none.
- Library declarations opened at the Mathlib pin: `ModularForm.slash_def`, `UpperHalfPlane.volume_def`, `UpperHalfPlane.petersson`, `UpperHalfPlane.petersson_slash`, `MeasureTheory.IsFundamentalDomain.setIntegral_eq`, `LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute`, `NumberField.Units.dirichletUnitTheorem.unitLattice_span_eq_top`.
- Library declarations found at the Tau Ceti pin (30 names of the new contract entries), with the statements read of `TauCeti.montel`, `exists_isFundamentalDomain_of_properlyDiscontinuousSMul`, `TauCeti.RealSplitting`, `TauCeti.gl2Casimir_apply`, `TauCeti.heckeOperator`, `TauCeti.SU2.isIrreducible_symPower`, `UpperHalfPlane.peterssonInner`.
- Cross-roadmap citations resolved on `main` (`1410dc6`): 11, table above.
- Automatic checks on this head: every substance check clean; 8 TeX-syntax hits set aside below. `lake env lean` on `TauCetiRoadmap/QuaternionicModularForms/Suggested.lean`: exit 0, no output. The file is unchanged and declares nothing, so there was nothing to `#check` or to probe for padding.
- Dependency check: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The diff outside the six folders of this pull request is empty.
- Previous review (accepted, no finding): its two small corrections are not repaired (C01, C02 here; the folder is unchanged since that head). Its format note on the gaps in the numbering is withdrawn: the README at the merge base already uses `§3.4` and `2.7` for other roadmaps' sections, so the new sections rightly skip them.
- Downstream use: the Hecke adjoint `T_η^*=|nrd η|_f^{−ξ}T_{η⁻¹}` on `M^{hol}_{k,n,v}(U)`, 5 clauses: space → §2.8; finite dimension → §2.8 Finiteness; pairing → §3.5 with Mathlib fundamental domains and the Tau Ceti existence theorem; Hecke action → ArithmeticLocallySymmetricSpaces ALS.3.1; norm character → §0.2.

Overlap check: read AutomorphicGaloisRepresentations, CompactOperators and GL2AutomorphicRepresentationsAndTransfer, and also HilbertModularForms §5.5, HilbertModularVarietiesAndShimuraCurves R18.3.5, GrossZagierAndArithmeticHeights §9.6 and ArithmeticFuchsianGroups §§1.8–1.9 at this head; shared: Petersson adjoints and eigenbases, owner HilbertModularForms §5.5 for `M₂(F)` and §3.5 here for division algebras (distinct objects); the integral perfect pairing of R18.3.5 is a different object from §3.5's complex Hermitian product; positive units and discreteness at one real splitting, owner ArithmeticFuchsianGroups §§1.8–1.9 (later in the merge order, not cited here), which §2.8 uses in general-`Σ_s` form only as proof steps.

Source independence: changed passages only; the added §§2.8, 2.9 and 3.5 and the three amended sentences cite no source, so no locator applies to them; 6 added passages read for borrowed phrasing against the 2 sources in the cache (buzzard-eigen §§9–13, williams §1), none shared; largest share of the README's locators williams, about 15 of about 40 mentions of a source, unchanged by this pull request; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 3–5 are the overconvergent quaternionic forms and Fredholm theory of Buzzard, *Eigenvarieties* (2007), Loeffler (arXiv:0901.2279) and Liu–Wan–Xiao (arXiv:1412.2584), used for eigenvarieties over totally real fields; §§2.8–3.5 add holomorphic forms on Shimura curves and their higher-dimensional analogues, whose Jacquet–Langlands comparison is left to consumers. Rests on the README's References and Downstream consumers.

## Not verifiable

- Harder (1987), §3, and Gross (1999): cited by locator only, not in the sources cache; untouched by this change.
- Loeffler, Proposition 3.8.1 (used by the untouched §2.5, on which §2.9 relies): not in the sources cache; not read.
- The description's figures from the repository's cycle and topic scripts: not run by this review.
- A wording comparison of §§2.8–3.5 with textbook treatments of forms on Shimura curves: the sections cite none, and none is in the sources cache.

Automatic checks set aside as false positives: the eight TeX-syntax hits on lines 1290, 1566 and 1578 lie inside fenced `text` code blocks indented under list items, where braces and carets are allowed.

## Source issues

- **Error** in williams at Theorem 1.3, p. 5: the source decomposes `GL₂(𝔸_K)` into `h` double cosets for `Ω₁(𝔫)`, one per ideal class; it should be indexed by `Kˣ\𝔸_{K,f}ˣ/det Ω₁(𝔫)`, of order `h·#((𝒪_K/𝔫)ˣ/image of 𝒪_Kˣ)`; affects a stated result.

## For the human reviewers

- **Licence.** The description names liubaiying101/extended-riemann-hypothesis-totally-real-CM (its pull request 12) as the survey behind the new sections. `Suggested.lean` is unchanged and declares nothing, and the README quotes no code from it. Its licence was not read.
- **Licence.** The README's "Existing Lean work" section (unchanged) links WilliamCoram/PhD at `eefb3d9`. Its licence was not read.
