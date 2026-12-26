# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #9283 at 3c75d60)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `19d1e78`. The restated group-structure bullet of §1.1 and its two new Checks are correct. I recomputed the `H⁰` group law, the connecting map for `A₃ → S₃` and the order-4 class in `H¹(C₂, ℤ/2 → ℤ/2)`. Nothing else in this roadmap, nor in the roadmaps on main that cite §1.1, relies on the claim the change removes. Accepted with one small correction: the pinned Tau Ceti already proves the new `H⁰` sentence, and §1.1 does not name it. No format notes, and nothing is left for a human to decide.

## C01 — The pinned Tau Ceti already proves the new sentence on the `H⁰` group, and §1.1 does not name it

The sentence added to the group-structure bullet of §1.1 (line 67) does two things. It gives the product of 0-cocycles, and it says that `H⁰(H) → H⁰(H̃→H)` is a homomorphism for every crossed module. The pinned Tau Ceti proves exactly this, in the module `TauCeti.RepresentationTheory.Homological.ContCohomology.Nonabelian.CrossedModule.H0`:

- the `Mul` instance on `TauCeti.CrossedModule.ZeroCocycle` is `(h, u)(h′, u′) = (hh′, g ↦ h′⁻¹·u_g · u′_g)`, the README's formula;
- `TauCeti.CrossedModule.H0` is the quotient group;
- `TauCeti.CrossedModule.H0.ofFixedPoints` is a homomorphism `Hᴳ →* H⁰(G, T → H)`.

The two maps the bullet says need not be homomorphisms are the pointed-set maps `TauCeti.CrossedModule.H0.toH1` and `TauCeti.CrossedModule.H1.ofH1`. From the README alone, a reader cannot tell that this part of §1.1 is already in the library.

The fix would be one line after the section's statement:

```
*In Tau Ceti:* `TauCeti.CrossedModule.H0`, `TauCeti.CrossedModule.H0.ofFixedPoints`, `TauCeti.CrossedModule.H0.toH1`, `TauCeti.CrossedModule.H1`, `TauCeti.CrossedModule.H1.ofH1`.
```

The statement stays as it is. Rerun the fingerprint check after adding the line.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 new: `H⁰(H̃→H)` is a group under `(hh′, (h′⁻¹·u)u′)` for every crossed module | general cocycles | `∂(u″_σ)=(hh′)⁻¹σ(hh′)`; cocycle identity holds, since `u′_σ⁻¹(h′⁻¹·y)u′_σ=σ(h′)⁻¹·y`; inverse `(h⁻¹, (h·u)⁻¹)`; product descends along `x`-twists on both sides | holds; equals the pinned `ZeroCocycle` product | none |
| 1.1 new: `H⁰(H) → H⁰(H̃→H)` is a homomorphism | `h,h′ ∈ H^Γ` | `(h,1)(h′,1)=(hh′, h′⁻¹·1·1)=(hh′,1)` | holds; pin `H0.ofFixedPoints` is `→*` | none |
| 1.1 new: two-term commutative case, every map is a homomorphism | trivial braiding; `[T_sc→T]` | braiding axiom `{m,∂l}=(m·l)l⁻¹=1` forces trivial action; `∂{x,y}=[x,y]=1` forces `H` commutative; `T` connected and `ker ρ` finite, so `T` acts trivially on `T_sc`; `{t,t′}` = lift of `1` | holds (hypercohomology long exact sequence) | none |
| 1.1 new: first map is multiplicative when `H` acts trivially on `H̃` | trivial action | `u″_σ=u_σu′_σ`, so `[u″]=[u][u′]` | holds | none |
| 1.1 new Check: `A₃ → S₃`, commutator braiding, `Γ=ℤ/3` by conjugation by `c` | `t` a transposition | `t⁻¹ct=c⁻¹`, so `u_g=c⁻²=c`; `∂u_{g^k}=c^k=t⁻¹c^kt c^{-k}`; `Γ` trivial on `A₃`, so `H¹=Hom(ℤ/3,A₃)=ℤ/3`; `H⁰=(S₃/A₃)^Γ=ℤ/2`; `δ[t]=[g↦c]` has order 3 | holds; exactness checked: `ker(H¹(A₃)→H¹(S₃))={0,[c]}=im δ` | none |
| 1.1 new Check: `C₂` trivial on `[ℤ/2 →0 ℤ/2]`, `{x,y}=xy` | `p` nonzero | braiding axioms hold, `{x,y}+{y,x}=0`, `{1,1}=1`; product cross term `h′_σh_τ` gives `[(0,p)]²=[(p∪p,0)]`; `(p∪p)(s,s)=1` vs `δa(s,s)=a(1)=δa(1,1)=0`, so not a coboundary; 2×2 classes | holds: `ℤ/4`; the map sends `p+p=0` to a non-base class | none |
| 1.1 new: second map is a homomorphism for the trivial braiding | `h,h′` cocycles | cross term `β(h′_σ,h_τ)=0`, so `(1,h)(1,h′)=(1,hh′)` | holds | none |
| 1.5 (sample; cites 1.1) | `G=T`; `GL_n`; `PGL₂/ℝ` | `G_sc=1`, `ab^i=id`; `ab⁰=det`, kernel `SL_n(F)=ρ(G_sc(F))`, consistent with `ab⁰` a homomorphism; `H¹(ℝ,μ₂→1)=H²(ℝ,μ₂)=ℤ/2` | holds; Labesse Lemmes 1.6.1–1.6.3 pp. 29–30 | none |
| 1.10 (b) (uses `ab⁰` a homomorphism) | `GL₂/ℚ` | `ab⁰(Z(ℝ))={a²}=ℝ_{>0}`; preimage in `ℚ^×` is `ℚ_{>0}`; `G(ℚ)_+/SL₂(ℚ)≅ℚ_{>0}` | holds; van Hoften Lemma 4.3.14 uses only the kernel of the connecting map | none |
| 2.18 (sample; cites 1.1) | `GL₂(ℚ_p)` | `p` odd: `|ℚ_p^×/ℚ_p^{×2}|=4`, so 4 classes; `p=2`: 8, so 7 fields plus split; `ℝ`: 2 | holds; HKW proof of Lemma 3.1.1, p. 16, gives finiteness | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | `TauCetiRoadmap.SchemeAndStackFoundations` §1.24 | yes (main) | yes | defines `CrossedModule Ht H` with the two crossed-module identities |
| 1.1 | `TauCetiRoadmap.ProfiniteCohomology` Layer 10 | yes (main) | yes | continuous cohomology in all degrees, used for the two-term complexes |
| 1.1 | `TauCetiRoadmap.ProfiniteCohomology` Layer 5 | yes (main) | yes | long exact sequences, the homomorphism case of the new bullet |

- Locators checked against the text: Labesse §1.6 (Lemmes 1.6.1–1.6.3 pp. 29–30, Proposition 1.6.8 p. 32, the definition after Corollaire 1.6.11 p. 34, Proposition 1.6.12 p. 35); Kisin (3.2.7) pp. 41–42; van Hoften §§4.3.12–4.3.15 pp. 56–58; HKW proof of Lemma 3.1.1 p. 16. All are as cited. The other seeded targets lie outside the changed and affected text.
- Library declarations opened at the pinned Tau Ceti (f98bd9c): `TauCeti.CrossedModule.ZeroCocycle` (its `Mul` instance), `TauCeti.CrossedModule.H0`, `TauCeti.CrossedModule.H0.ofFixedPoints`, `TauCeti.CrossedModule.H0.toH1`, `TauCeti.CrossedModule.H1`, `TauCeti.CrossedModule.H1.ofH1`.
- Affected text: a grep of the README for homomorphism claims on the sequence finds none outside §1.1. ReductiveGroupsPartIII, LanglandsParametersAndPacketsDictionary, BunGAndNewtonStrata and EndoscopicTransferAndUnitaryTraceComparisonPartII cite §1.1 on main; none of them uses the removed claim.
- Automatic checks: all passed. Dependency check: `depcheck: 157 roadmaps, 838 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19d1e784e0d3 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: exit 0, no messages; the file declares nothing.
- Fingerprints: §1.1 is recorded `strengthened`, and the check reads it so. The new text asks for more (an `H⁰` group law for every crossed module, two counterexamples), so it is not a pure rewording.
- Other open pull requests: #3027 conflicts with this README in three hunks (Layers 7–8 and the supplier list). It has the same three conflicts against main, and none is in §1.1. #7284 and #6810 merge cleanly with this head. Nothing changes outside the folder apart from the pull request's own fingerprint record.
- Headline theorems: the fundamental lemma; the stable–twisted unitary trace comparison; Scholze's trace characterization of local Langlands for `GL_n`; Lubin–Tate tower cohomology. The module docstring says why none is statable at the pins, and the change leaves this as it was. There are no declarations, so there is no padding. `metadata.toml` has `core = true`.
- Downstream use: `H⁰_ab(F,G)` is an abelian group, `ab⁰ : G(F) → H⁰_ab(F,G)` is a homomorphism, and the sequence `G_sc(F) → G(F) → H⁰_ab → H¹(F,G_sc)` is exact (§§1.5, 1.10). 5 clauses: group law → §1.1 new sentence (pin `TauCeti.CrossedModule.H0`); commutativity → §1.1 (5) through `[T_sc→T]` (§1.5, Labesse Lemme 1.6.1); `ab⁰` a homomorphism → §1.1 new sentence (pin `TauCeti.CrossedModule.H0.ofFixedPoints`); exactness → §1.1 (4); connecting map → used only through its kernel (§1.10 (b)).

Overlap check: read IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII and AutomorphicSpectralTheory: nothing shared, since none states crossed-module cohomology. For the object of the change: SchemeAndStackFoundations §1.24 defines the crossed module; BunGAndNewtonStrata §1.2 states the Weil-group variant and cites this §1.1. Galois cohomology of crossed modules is owned here (§1.1).

Filed text: none found.

Source independence: changed passages only. 3 passages (the new bullet and the two new Checks) compared with 3 sources (Labesse §1.2 pp. 15–19, Kisin (3.2.7), van Hoften §4.3.12): no shared wording, only formulas. Largest share of the README's linked citations: Shin, StableGal, 29 of 474. Arrangement not compared, since no layer was added, removed or reordered.

Research link: Layer 1's crossed-module and abelianized Galois cohomology is the input to Labesse (1999, §1.6) and Kottwitz's stable classes. These lead to the roadmap's headline fundamental lemma (Ngô 2010) and the unitary trace comparison. Based on the README's statement of purpose and on Labesse §1.6 and Kisin (3.2.7), which I read.

Scope: mainstream mathematics — Ngô, Publ. Math. IHÉS 111 (2010), and Labesse, Astérisque 257 (1999), both verified on Numdam. Scholze, Invent. Math. 192 (2013), not verified: the publisher page was unavailable. No cited author matches the pull request's author. The change is a correction and adds no target.

## Not verifiable

- The Tau Ceti counterexample named in the description, `TauCeti.CrossedModule.TwoTermComplexExample.ofH1_mk_sign_mul_self_ne`, is not in the pinned Tau Ceti (f98bd9c), so I did not open it. I recomputed the counterexample by hand instead (table above).
- Borovoi, Mem. AMS 626 (1998), §3, is not in the cache and was not opened. I checked the group law and the braided `H¹` product by direct computation and against the pinned Tau Ceti.

## Source issues

- **Error** in Kisin2017 at (3.2.7)(4), p. 42: the source says an abelian cokernel gives `H^i(Δ, H̃→H)` a canonical abelian group structure; it should require a symmetric braiding, since `∂ = 1 : ℤ/3 → ℤ/2` with inversion gives `H⁰ ≅ S₃`; affects nothing.
- **Error** in HKW (arXiv 1709.06651v4) at proof of Lemma 3.1.1, p. 16: the source says the classes of rational maximal tori biject with `H¹(F, N(T,G))`; it should be the kernel of `H¹(F,N) → H¹(F,G)`; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
