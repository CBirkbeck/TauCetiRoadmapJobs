# Review of TwoKacMoodyAlgebras (pull request #4043 at 46610e0)

**Verdict:** needs changes

**Summary.** The roadmap needs changes for five findings. Two stated theorems are false as written. In 5.3, Queffelec–Rose's shifts are applied to a Rickard complex that uses the opposite homological convention, so the claimed isomorphism with the crossing complex fails already for labels (1, 1). The structure theorem in 4.2 uses the wrong functor, given the roadmap's own lowest-weight convention, and claims a finite filtration that the cited sources do not give. Three sentences are false: in 3.4, a Rickard complex is called bounded in 𝒰̇; in 1.4, rescaling is said to make 𝒰 cyclic in general, which fails when the Dynkin graph has a cycle; and in 0.1, Mathlib is said to have the 2-cell opposite bicategory, which it does not at the pin. There are also six small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## R01 (P1) — In 5.3 the shifted Rickard complexes are not isomorphic to the crossing complexes, because the shifts are Queffelec–Rose's and the complex is not theirs

An implementer who follows 5.3 is asked to prove an isomorphism of complexes that is false, so the comparison with colored link homology fails at its first case. The definition in 5.3 (lines 872–874), `Θ̃1_(a,b) = Θ1_(a−b)[min(a, b)]⟨−min(a, b)⟩`, takes its shifts from Queffelec–Rose (4.1)–(4.2). There, the complex is their (2.43), whose terms `F^(λ+s)E^(s)` sit in cohomological degree `+s`, with differentials going up in `s`. In 3.4 (lines 702–706) the terms `Fᵢ^(n+s)Eᵢ^(s)1_λ` sit in degree `−s`, and the differential uses the counit `ε′` to go down in `s`.

Take `(a, b) = (1, 1)`. In the README's convention, `Θ1₀` has `1_(1,1)` in degree 0 and `F₁E₁1_(1,1)` in degree −1, with the differential going from `F₁E₁` to `1`. So `Θ̃1_(1,1) = Θ1₀[1]⟨−1⟩` has its terms in degrees −1 and −2, or 1 and 0 under the other sign convention for `[1]`. EquivariantGlNLinkHomology §2.2 (at its head) puts the oriented smoothing in degree 0 and the merge–split web in degree +1 for a positive crossing, or −1 for a negative one. No reading of `[1]` gives either. The direction of the differential, from the merge–split term to the smoothing, is that of the negative crossing complex, which unshifted `Θ1₀` already matches.

The smallest repair is one of two:

- adopt Queffelec–Rose's convention in 3.4. Their convention is also Rouquier's (*2-Kac–Moody algebras*, §5.3.2): terms in degree `+s`, differential from the unit `η`.
- or recompute the shifts in 5.3 for the README's own `Θ`, and say which crossing sign `Θ̃` and `Θ̃⁻¹` match.

## R02 (P1) — The structure theorem in 4.2 uses `E` where the roadmap's convention needs `F`, and claims a finite filtration that neither cited source gives

The structure bullet (lines 796–800) assumes every object is "killed by long enough products of E's" and concludes "a finite filtration". As stated it is false outside finite type, so a consumer cannot rely on it. Rouquier, *Quiver Hecke algebras*, Thm. 4.19, assumes `E_(i₁)⋯E_(i_r)M = 0` in his highest-weight convention, where `E` is also the functor that kills highest-weight objects. The README translates to lowest weights, and in 4.2 its lowest-weight objects are the ones killed by the `Fᵢ`. The hypothesis should therefore be about long products of `F`'s.

With `E`'s the statement fails in affine type. Take the Chevalley twist (Rouquier, *2-Kac–Moody algebras*, §5.1.1) of the cyclotomic 2-representation `𝒱^Λ` of 4.1. Every object is killed by long products of `E`'s, because restriction lowers the height. But no nonzero object is killed by all the `Fᵢ`: its class would be a highest-weight vector of the integrable lowest-weight module, and in affine type that module has none. Yet any filtration with layers `L(Λ) ⊗ M` would contain such objects.

Separately, "finite" holds only under Rouquier's bounded-chain hypothesis (*2-Kac–Moody algebras*, Thm. 5.8). Thm. 4.19 gives an exhaustive filtration, `⋃_r V{r} = V`. Repair: replace "E's" by "F's", and either replace "finite" by "exhaustive" or add the hypothesis of Thm. 5.8.

## R03 (P2) — In 3.4 the Rickard complex is called "the bounded complex of 1-morphisms of 𝒰̇", but in 𝒰̇ it has infinitely many nonzero terms

An implementer building `Θᵢ` in `K^b` of 𝒰̇ cannot do so, and the Check of 5.3 depends on this. The sentence (line 702) lets `s` range over all `s ≥ 0`. The README's own 2.4 says `Fᵢ^(b)Eᵢ^(a)1_n` is a nonzero indecomposable whenever `n ≥ b − a`, so `F^(s)E^(s)1₀ ≠ 0` for every `s`. Queffelec–Rose (2.42)–(2.43) write these complexes in `Kom(Ǔ)` with terms for all `s`. Rouquier, *2-Kac–Moody algebras*, §5.3.2, places `Θ_(s,λ)` in `Comp`, not `Comp^b`. Boundedness holds only object by object in an integrable 2-representation (Chuang–Rouquier, Remark 6.2).

The Check of 5.3 (lines 882–884) inherits the error. It says `Θ̃1_(1,1)` "has terms `1_(1,1)` and `F₁E₁1_(1,1)`", but in `𝒰̇(gl₂)` the terms `F₁^(s)E₁^(s)1_(1,1)` with `s ≥ 2` are nonzero. They vanish only in the nonnegative quotient, where `E₁^(2)1_(1,1)` ends at `(3, −1)`. Repair: in 3.4, call `Θᵢ1_λ` a bounded-above complex whose image on each object of an integrable 2-representation is bounded; in 5.3, place `Θ̃` in `𝒰̇(gl_m)^(≥0)`.

## R04 (P2) — 1.4 says 𝒰(P) "in general … is cyclic after rescaling the parameters (§1.5)" to `tᵢⱼ = tⱼᵢ`, but no rescaling does this when the Dynkin graph has a cycle

6.2 rests its action on centres on this sentence (lines 956–957), so for such data that statement would have no proof. Under the rescaling of §1.5 with `aᵢⱼ = −1`, `Q′ᵢⱼ(μᵢu, μⱼv) = κᵢⱼκⱼᵢQᵢⱼ(u, v)` multiplies `tᵢⱼ/tⱼᵢ` by `μⱼ/μᵢ`. Around a cycle these factors telescope, so the product of the ratios is invariant.

Witness: affine `A₂^(1)` (`aᵢⱼ = −1` for `i ≠ j`), `t₁₂ = −1`, all other `t = 1`, `s = 0`. Here `(t₁₂/t₂₁)(t₂₃/t₃₂)(t₃₁/t₁₃) = −1` for every rescaled choice, so `tᵢⱼ = tⱼᵢ` is never reached. KLRAlgebras §1.3 records this invariant (a class in `H¹(Γ; kˣ)`). Cautis–Lauda, item (3) of the Remark at the end of their §2.3, claims the rescaling to `tᵢⱼ = tⱼᵢ = 1` only for trees.

Repair: say that the 2-category is cyclic for Brundan's biadjunction exactly when `tᵢⱼ = tⱼᵢ`, and that rescaling reaches this when the cycle products are 1 (for example, for forests). If cyclicity for every parameter is wanted in symmetric type, cite Beliakova–Habiro–Lauda–Webster Prop. 9.2, which uses a modified biadjoint structure. Correspondingly, the Check of 1.4 (lines 472–474) should say "not cyclic for Brundan's biadjunction".

## R05 (P2) — 0.1 says the 2-cell opposite is "Mathlib's `Bicategory` opposite on 2-cells", but at the pin Mathlib has only the 1-cell opposite

The Chevalley involution of §1.5, `T : 𝒰(′P) → 𝒰(P)^opp`, needs the opposite that reverses 2-morphisms only (Brundan §2). An implementer who takes Mathlib's opposite gets the wrong target. `Mathlib/CategoryTheory/Bicategory/Opposites.lean` defines `Bᵒᵖ` with 1-morphisms reversed and 2-morphisms kept, and lists "Define the 2-cell dual `Cᶜᵒ`" as a TODO. The pinned Mathlib and Tau Ceti have no other 2-cell dual. Repair (line 188): construct the 2-cell dual in 0.1 as one of this roadmap's targets, noting that Mathlib's `Bᵒᵖ` is the 1-cell dual.

## C01 — The Rickard complex of 3.4 is attributed to Chuang–Rouquier §6.1 and Rouquier §5.3.2, but neither defines it in this normalization

- **Rouquier.** His complex has `F^(l+r)E^(r)` in degree `+r`, with differential from `η`. His Thm. 5.18 is about that complex.
- **Chuang–Rouquier.** Their complex has `E^(λ+r)F^(r)` in degree `−r`. For `n ≥ 0` this gives terms `E^(s)F^(n+s)`, not `F^(n+s)E^(s)`.
- **Sign on the Grothendieck group.** With the README's normalization, `[Θᵢ]` is Chuang–Rouquier's `s` only up to sign. On `V(1)`, the README's complex sends `v₁ ↦ v₋₁`, while theirs (Lemma 6.1, `[Θ_λ] = s`) sends `v₁ ↦ −v₋₁`.

The README's complex is Chuang–Rouquier's for the dual categorification, so invertibility holds by their Thm. 6.4. It would help to say so, and to say "up to sign" in the invertibility bullet (line 713), as the second Check already does.

## C02 — The bubble bullet of 1.4 does not say which index `r` is

The bullet says that for `r ≥ 0` the dotted bubbles are the degree-`2dᵢr` endomorphisms, and that (1.20)–(1.22) "extend them to all `r ∈ ℤ`" (lines 468–470). Brundan's (1.20)–(1.22) index bubbles by the number of dots. A bubble with `r` dots has degree `2dᵢ(r + 1 ± ⟨hᵢ, λ⟩)`; the README's own Check of 1.3 gives degree 2 for the undotted bubbles at `λ = 0`. 2.1 indexes by degree instead. State which index is meant.

## C03 — Most of `Suggested.lean` asks an implementer for nothing

The root-datum and generator sections are used by no headline theorem: `KMRootDatum`, `typeA`, `glRootDatum`, `sl2Cartan`, `sl2RootDatum`, `Weight`, `Gen1`, `pathE`, `pathF`, `Gen2` and `Gen2.deg` (lines 55–193). The only headline stated is `drinfeld_presentation`. `deg_η_add_deg_ε` and `deg_σ_eq_zero` mirror Checks of 1.2. `deg_σ_eq_zero` is a ring identity in the pairings that never mentions `Gen2.deg`, so it cannot detect a wrong degree. `typeA`'s matrix is Mathlib's `CartanMatrix.A n`. Possible repairs:

- leave the section to the README, where these are already Checks;
- or keep it as a labelled sanity check, with `deg_σ_eq_zero` restated through `Gen2.deg` and `typeA` built on `CartanMatrix.A`.

## C04 — `SimplyLaced` requires every `dᵢ = 1`, which `drinfeld_presentation` never uses

`CurrentRel` and `Matrix.ToLieAlgebra` read only `D.cartan`. Take the one-index datum with `a = 2` and symmetrizer 2. Its Cartan matrix is `sl2Cartan`'s (`rfl`), so the conclusion is literally the same statement, yet it fails `SimplyLaced`; I checked both facts in Lean. Drop the symmetrizer clause (`Suggested.lean` line 247; README 6.1, line 892). With `aᵢⱼ ∈ {0, −1}`, symmetrizability already makes the matrix symmetric, so `PosDef` keeps its meaning.

## C05 — TensorProductAlgebrasAndKnotHomology expects "uniqueness of simple 2-representations" from this roadmap, which the README does not state

That roadmap's supplier contract (open pull request) consumes uniqueness of simple 2-representations (Rouquier; Losev–Webster, Prop. 3.2). Here, Rouquier, *2-Kac–Moody algebras*, Cor. 5.7, and *Quiver Hecke algebras*, Prop. 4.18, are cited only inside the structure bullet of 4.2. The equivalence `⊕_λ (L(λ) ⊗ V^lw_λ)^i ≃ V` for 2-representations generated by lowest-weight objects is not stated. Either state it as a target of 4.2, or record in Downstream consumers (lines 969–972) that it is not supplied here.

## C06 — Three locator slips

- In 3.3 (line 687), the affine/nil affine comparison is Rouquier's Thms. 3.16 and 3.19 (§3.2.6), as the remark after his Def. 5.20 says, not §3.1.
- In 3.3 (line 688), the 2-category of his Thm. 5.23 is `Ā′`, not `Ā`.
- In 5.2 (line 839), Queffelec–Rose–Sartori Thm. 4.1 gives a 2-functor to `∞Foam` for `m ≥ 2`, not to `NFoam`.

## N01 — `Suggested.lean` imports another roadmap's module (`import TauCetiRoadmap.KLRAlgebras.Suggested`, line 7)

The house rule is `import Mathlib` plus individual `TauCeti.*` modules only. Dropping the import means stating the Cartan data the current algebra needs locally, or on Mathlib's `Matrix`.

## N02 — `comm` (`Suggested.lean` line 213) collides with Mathlib's root `comm`

Opening the namespace makes `comm` an ambiguous term. A name such as `freeCommutator` avoids this.

## Questions for the author

- Layer 4 assumes only that the `αᵢ` are linearly independent in an arbitrary abelian group `X`. Rouquier, *Quiver Hecke algebras*, §4.1.1, assumes `X` and `Y` free of finite rank with a perfect pairing and both the roots and the coroots independent; *2-Kac–Moody algebras*, §5.1.2, assumes the coroots independent. Is the extension argued somewhere, as Conventions argues it for §1.2 through Remark 4.4? I found no argument in the text.
- 2.1 and 2.2 extend Khovanov–Lauda III, Props. 3.6 and 3.11, to every commutative ring and all, not necessarily homogeneous, parameters. Their proofs work over a field with `t = 1`, `s = 0`, by induction on "lower order terms", which for nonhomogeneous parameters needs a filtration. Is there a source for the general case?
- The first Check of 5.2 uses foamation at `N = 1`. Queffelec–Rose's Lemma 3.7 needs `n ≥ 2`, and Queffelec–Rose–Sartori Thm. 4.1 targets `∞Foam`. Which source gives `Φ_m` into `NFoam` for `N = 1`?

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
|---|---|---|---|
| 0.1 linear bicategories | Mathlib pin: `Bicategory`, `Strict`, `Pseudofunctor`, `StrictPseudofunctor`, `Functor.Linear`, `Cat`; Brundan §2 opp | Brundan: opp reverses 2-cells only; Mathlib `Bᵒᵖ` reverses 1-cells, `Cᶜᵒ` TODO | R05 |
| 0.2 free linear 2-category, Check | one object, `x : E ⇒ E`, `End(E²)` | interchange gives `k[x₁,x₂]`; without it `k⟨x₁,x₂⟩`; Mathlib `FreeBicategory` has only structural 2-cells | sound |
| 0.3 presentations, Check | `x² = 1`, `deg x = 2` | `1 ∈ A₀ ∩ A₄ = 0` unless the quotient is 0; quotient is `k[x]/(x²−1) ≠ 0` | sound |
| 0.5 split `K₀` | Tau Ceti `SplitK0`, `SplitK0.BiadditiveInvariant`, `LaurentK0`, `GradedExactStructure.split` (needs additive autoequivalence) | all exist at pin with stated roles; Check `End(E)=k×k`: `[E]=[(E,e₁)]+[(E,e₂)]` | sound |
| 1.2 Rouquier's definition | Brundan Def. 1.1, (1.2)–(1.9); Rouquier §4.1.3 | generators, adjunction, `σ`, `ρ` match; degrees `dᵢ(1±⟨hᵢ,λ⟩)` match Rouquier; zigzag `(1+λ)+(1−λ−2)=0`, wrong variant `2λ+4` | sound |
| 1.2 Check n = 2 | Rouquier shifts `dᵢ(2i+1−n)` | `i=0,1`: −1, +1; `[2]=q+q⁻¹` | sound |
| 1.4 cyclicity | `A₂^(1)`, `t₁₂=−1`, rest 1 | cycle product −1 invariant under `μⱼ/μᵢ` rescaling; KLRAlgebras §1.3, CL Remark (3) trees only | R04 |
| 1.4 bubbles | sl₂, `λ=0`, Brundan (1.20)–(1.22) | `r` dots: degree `2(r+1)`; undotted = 2 ≠ `2dᵢ·0` | C02 |
| 1.6 Serre, commutation | Rouquier Prop. 4.2 (`m_st=−a_st`); KLMS Thm. 5.9 | total `E`-count `1−aᵢⱼ` both; multiplicity `[n+a−b choose t]` = partitions in box; `A₂`: `E^(2)Eⱼ⊕EⱼE^(2)≅EEⱼE` | sound |
| 2.2 spanning, form, bound | KL III §3.2.3, Prop. 3.11, Def. 2.3, Prop. 2.4, 3.12, Cor. 3.14 | `τ(Eᵢ1_λ)=qᵢ^(−1−⟨i,λ⟩)…` matches; `Σq^deg = π⟨,⟩`; sl₂ `End(E1_λ)` rank `π/(1−q²)` | sound |
| 3.2 biadjointness, control | Rouquier Thm. 5.16, 5.27; QH Thm. 4.11, 4.12, Cor. 4.13; CL Thm. 1.1, Def. 1.2, Prop. 3.9 | README follows QH 4.12 (per-`i` sl₂ on `ℂ⊗K₀`); Rouquier 5.27 asks a `𝔤`-module; CL conditions (1)–(5) match | sound |
| 3.3 sl₂-categorifications | CR §5.1.1, §5.2.1, Lemma 5.13, Thm. 5.24, 5.27, Cor. 5.28; Rouquier Def. 5.20, Thm. 5.22, 5.23 | definitions match; `Eⁿ ≃ n!·E^(n)`; comparison is Thms. 3.16/3.19 (§3.2.6), 2-category `Ā′` | C06 |
| 3.4 Rickard complexes | `V(1)` minimal categorification; sl₂ `λ=1` Check | README: `v₁↦v₋₁`; CR: `v₁↦−v₋₁`; `F^(s)E^(s)1₀ ≠ 0` all `s`; Check terms `F`, `F^(2)E` correct | R03, C01 |
| 4.2 universality | QH Lemma 4.16, §4.3.3, §4.4.1, Thm. 4.24, 4.25; Check sl₂ `Λ=1` | lowest-weight characterisation translates correctly; `y+z=0`, `H₁≅k[z]`, `H₂=0`; `Z_Λ≅k_Λ` | sound |
| 4.2 structure | twisted `𝒱^Λ`, affine type | killed by long `E`-products, no object killed by all `Fᵢ`; QH 4.19 gives `⋃V{r}=V`, not finite | R02 |
| 5.1 `𝒰(gl_m)`, quotients | QR §2.3, Def. 2.4, Prop. 2.5; MSV Def. 3.2, Thm. 7.11; Check `a=(1,0)` | `t_(i,i+1)=−1`, `t_(i+1,i)=1` match; `E₁→(2,−1)` killed, `E₁F₁1_(1,0)≅1_(1,0)` | sound |
| 5.2 foamation | QR Lemma 3.7, 3.8, Thm. 3.9 (`m,n≥2`); QRS Thm. 4.1 (`∞Foam`); Checks `N=1`, `(1,1)` | `aᵢ=1` gives label 2 ⇒ 0; merge–split through `(2,0)`, `(0,2)` | C06, question |
| 5.3 crossing complexes | `(a,b)=(1,1)` | README `Θ̃`: degrees {−1,−2} or {1,0}; EquivGlN §2.2: {0,+1} or {−1,0}; differential direction negative | R01, R03 |
| 6.2 traces of `𝒰` | BHLW Thm. 8.1 (all symmetrizable, all scalars), 8.4 (ADE), Prop. 5.1, Thms. 6.1–6.2, Cor. 6.3, Props. 9.1–9.2, Cor. 9.3; QRS Thm. 4.3 | statements match; Check `ξ₀1₀↦⟨h,0⟩=0`; QR parameters give `t⁻¹ᵢⱼtⱼᵢ=−1=(−1)^(aᵢⱼ)` | sound (centres: R04) |
| H1 Brundan's theorem | Brundan Main Theorem; Rouquier Remark 4.4 | any ring `k`, all parameters; Brundan assumes `αᵢ`, `hᵢ` independent, construction uses only pairings | sound |
| H2 nondegeneracy | Webster Thm. A = Thm. 3.13 | `dᵢ` invertible, homogeneous `Q`, any Cartan datum; README adds `αᵢ` independent | sound |
| H3 categorification | KL III Thms. 1.1, 1.2, Prop. 1.4; KLMS Cor. 5.14 | surjective any field; injective if nondegenerate; sl₂ over ℤ | sound |
| H4 2-representations | as 3.2–3.4 | biadjointness, control as cited; Rickard normalization differs from sources | R03, C01 |
| H5 cyclotomic universality | KK Thms. 4.5, 5.1, 5.2, 6.2, Rem. 4.20(ii); QH Thms. 4.24–4.25 | projectivity, sl₂ isomorphisms, `K₀≅V(Λ)`, `Z_Λ≅k_Λ` | sound (generality: question) |
| H6 skew Howe | as 5.1–5.3 | functor and eventual fullness as cited; Rickard-to-crossing false as stated | R01 |
| H7 traces | as 6.2 | Chern character iso all data; ADE current algebra; gl_m via BHLW Thm. 7.5 | sound |
| `drinfeld_presentation` | BHLW §3.2 (C1)–(C6b), Thm. 3.1; Mathlib Serre relations | relations match `CurrentRel` (C2 = C3 at `r=0`); `[Hᵢ,Eⱼ]=Aᵢⱼ•Eⱼ`; sl₂ datum satisfies hypotheses | sound (C04) |
| `SimplyLaced` | symmetrizer 2, same `[[2]]` | not `SimplyLaced`; `cartan` equal by `rfl`; conclusion unchanged | C04 |

- Downstream use: `K₀(𝒰̇) ≅ U̇_𝒜`, 7 clauses: finite `I`, `CartanDatum` → QuantumEnvelopingAlgebras §0.1; field, homogeneous parameters → KLRAlgebras `IsHomogeneous`; `𝒰(P)` → 1.2 with 0.2–0.3; Karoubi envelope → 0.4; graded `K₀` → 0.5, `TauCeti.LaurentK0`; `U̇_𝒜` → QuantumEnvelopingAlgebras §5.3; divided powers → 1.6, KLRAlgebras Layer 3; nondegeneracy → 2.3.
- Downstream use: `vTr^•(𝒰(gl_m)^(≥0)) ≅ U̇(gl_m[t])^(≥0)` (AnnularKhovanovHomology §5.7), 6 clauses: `𝒰(gl_m)`, quotient → 5.1; `vTr^•` → 0.6; `U̇(gl_m[t])^(≥0)` → 6.1; `ρ` → 6.2 (BHLW Prop. 5.1, parameters of 5.1 satisfy `t⁻¹ᵢⱼtⱼᵢ=−1`); isomorphism → 6.2 (QRS Thm. 4.3, BHLW Thm. 7.5); foamation → 5.2, Foams §4.1; comparison with `hTr` → 0.7.
- Downstream use: `𝒰(𝔤)` acts on `T^λ`-modules (TensorProductAlgebrasAndKnotHomology 2.2), 5 clauses: `𝒰(𝔤)` → 1.2–1.3; Rouquier 2-representation → 3.1; Brundan comparison → 1.4; cyclotomic action → 4.1; uniqueness of simple 2-representations → none stated (C05).
- Overlap check: read KLRAlgebras, Foams, KacMoodyPartII (main), TensorProductAlgebrasAndKnotHomology, AnnularKhovanovHomology, EquivariantGlNLinkHomology, SpidersAndWebs, GlNLinkHomologyFunctoriality, CohomologyOfGroupSchemesAndCurrentAlgebras (open). Every shared object has one owner. `𝒰`, 2-representations and universality belong here; KLRAlgebras defers them in its Scope. Horizontal traces belong here; Annular cites §0.7. Categorified skew Howe duality belongs here; SpidersAndWebs and TensorProduct cite it. Crossing complexes belong to EquivariantGlNLinkHomology §2.2. `𝔤[t]` belongs to CohomologyOfGroupSchemesAndCurrentAlgebras §4.1. Tau Ceti's `TauCeti.CurrentAlgebra.currentAlgebra` is Laurent currents, not this presented algebra. Ownership against the open pull requests listed with files was checked.
- Source locators checked against the text: about 105, from Brundan, Rouquier (both papers), Khovanov–Lauda III, Cautis–Lauda, Chuang–Rouquier, Kang–Kashiwara, Khovanov–Lauda–Mackaay–Stošić, Webster (Unfurling), Queffelec–Rose, Queffelec–Rose–Sartori, Mackaay–Stošić–Vaz and Beliakova–Habiro–Lauda–Webster, all read from arXiv.
- Library declarations opened at the pins: 13 Mathlib (Bicategory `Opposites`, `FreeBicategory`, `Pseudofunctor`, `StrictPseudofunctor`, `Bicategory.Strict`, `EndMonoidal`, `Functor.Linear`, `Linear`, `Cat.bicategory`, `Bicategory.Adjunction`, `Matrix.ToLieAlgebra` with its relations, `CartanMatrix.A`, `LieAlgebra.ExtendScalars.instBaseLieAlgebra`); 9 Tau Ceti (`SplitK0`, `SplitK0.BiadditiveInvariant`, `LaurentK0`, `GradedExactStructure.split`, `exists_equiv_iso_of_iso_biproduct`, `PivotalCategory`, `Linear/Mat.lean`, `Linear/Karoubi.lean`, `CurrentAlgebra.currentAlgebra`).
- Cross-roadmap citations resolved: 27. On main: KLRAlgebras §§1.1–1.3, Layer 3, §§6.1–6.2 and `Suggested.lean`; QuantumEnvelopingAlgebras §§0.1, 5.3; Foams §§1.1, 2.2, 2.3, 3.1–3.3, 4.1, 4.3, 6.6; DGAInfinity §§1.2, 5.4; HochschildHomologyAndHKR §3.1; PivotalSpherical Conventions. At open heads: EquivariantGlNLinkHomology §2.2, QuantumGroupsAtRootsOfUnity §5.1, CohomologyOfGroupSchemesAndCurrentAlgebras §4.1. Inbound: Annular §§5.1, 5.7, 5.8 and TensorProduct 2.2 contracts.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (`drinfeld_presentation`). I compared `#check @` of all 24 declarations with the README: every binder (`DecidableEq`, `Fintype`, `Field`, `CharZero`) is present, and nothing was lost from section variables.
- Automatic checks: of the text and Lean checks, only the import rule fails (N01). The dependency check with the candidate order gives `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`.
- Source independence: 14 passages compared with 7 sources (Brundan Def. 1.1; Chuang–Rouquier §5.1.1; Cautis–Lauda Def. 1.2; QH Lemma 4.16 and Thm. 4.12; BHLW §3.2, Thm. 3.1, §9.1; KL III Prop. 2.4; QR Def. 2.4). Wording is shared only where the mathematics forces it: generator lists and relation formulas. Largest share is Brundan, about 31 of about 245 source citations, with Rouquier's *2-Kac–Moody algebras* comparable. Contents compared with Brundan §§1–5 and Rouquier's *2-Kac–Moody algebras* §§2–5: independent. The layers follow the dependencies (0 → 1 → 2 → 3 → 4, 5, 6), not either table of contents, and Layer 3 comes before Layer 4 where Rouquier orders his §5.1 before §5.3.
- Research link: Layers 5–6 are the skew Howe and trace theorems that Queffelec–Rose–Sartori (2018) use for annular gl(N) link homology, after Beliakova–Habiro–Lauda–Webster (2017). Layers 1–4 are the categorification of Rouquier (2008) and Khovanov–Lauda (2010) that Webster (2017) uses for knot invariants. This rests on the README's summary and on BHLW and QRS as read.

## Not verifiable

- Sign dictionary in Conventions (Brundan (1.2)–(1.4) and (1.26) against KLRAlgebras §1.1): these relations are diagrams. The arXiv text extraction loses strand positions, and page rendering was unavailable. I checked the algebra of the dictionary, not the diagrams.
- Lusztig, *Introduction to quantum groups*, §§23.2 and 26.1.1: a paywalled book; it is cited only as quoted by Khovanov–Lauda III (checked) and Rouquier (checked).

Automatic checks set aside as false positives: run against the default merge order instead of the candidate order, the dependency check reports that this roadmap is not yet in the merge order. The candidate order places it right after QuantumGroupsAtRootsOfUnity, and a roadmap that is not yet listed is not a defect.

## Source issues

- **Misprint** in Rouquier, *2-Kac–Moody algebras* (arXiv:0812.5023) at §5.1.2, p. 47: the source orders `X` by `λ ≥ μ` when `λ − μ` lies in the nonnegative span of the coroots `α∨ᵢ ∈ Y`; it should be the nonnegative span of the roots `αᵢ ∈ X`; affects nothing.

## For the human reviewers

- none
