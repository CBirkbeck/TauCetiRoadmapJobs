# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 34bb553)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 199 changed lines since `6efc72c`. All 13 new units (§§2.10–2.14, 2.17, 2.18, 2.21, 2.23, 2.24, 2.26, 4.7, 6.9), the new supplier contracts, the consumer paragraph and the references were checked by computation and against six sources, and every statement and Check holds. The one finding is that §2.18 states only for split G₂ and PGSp₆ a unitarity theorem that its own argument proves for every group of the supplied class, contrary to the principle that the roadmap develops a general library. Five small corrections and one format note do not block. Two points are left to the human reviewers: a loop between roadmaps through SmoothRepresentationsOfLocalGroupsPartII, and Gan–Savin's published text, read only as arXiv v2.

## R01 (P2) — §2.18 states for split G₂(ℝ) and PGSp₆(ℝ) only a theorem that its own argument proves for every group of the supplied class

As written, a later roadmap that needs the same statement for any other group (Sp₄(ℝ), U(p,q), …) finds nothing to cite here. It would have to restate it. Yet the unit already proves the general step: it calls the classification of unitary modules with strongly regular infinitesimal character "part of the present target". The binding principle that the roadmap builds a general library, with no statement cut down to one route, rules this out, especially since the general statement costs nothing more.

Here is how I know the argument is uniform. Every step of the route in §2.18 (line 596) holds for any group. Strong regularity follows from `⟨Λ,α∨⟩>C_G≥⟨ρ,α∨⟩`. The `A_𝔮(λ)` classification follows. A root `α` of `𝔩` would give `⟨λ+ρ,α∨⟩=⟨ρ,α∨⟩≤C_G`, so `𝔩` is the compact Cartan subalgebra and `𝔮` a `θ`-stable Borel subalgebra. None of these steps uses anything about G₂ or C₃ beyond the value `C_G=5`. The unit's own third Check runs the same argument for `SL₂(ℝ)` (C=1), which is outside the stated scope, and the text already passes to the identity component for disconnected `G`.

The smallest change is one sentence. Replace "Let `G` be split `G₂(ℝ)` or split `PGSp₆(ℝ)`, both of equal rank" with "Let `G` be a group of the supplied class". The hypothesis that `Λ` is the infinitesimal character of a discrete series already forces equal rank. Keep the definition of `C_G` and the identity-component remark, and keep G₂ and PGSp₆ (`C_G=5`) and `SL₂(ℝ)` (`C=1`) as the Checks they already are. Whether the heading still names the two groups is the author's choice. The citations of §2.18 in ExceptionalThetaCorrespondencesForG2 and LocalLanglandsCorrespondenceForG2 stay valid by specialization. §2.21 (line 608) takes "`G` and `Φ⁺` as in §2.18", so after the change it would name split G₂ and PGSp₆ itself, unless its isolation statement is sourced in general (see the question below).

## C01 — §2.11 is narrower than its source and than its own reduction

Jiang–Sun–Zhu, §3.2 and Proposition 3.1 (p.6), prove the measure-zero reducibility for every irreducible `π₀` and `σ` of class FH and every `r≥0`. Their setting also covers `O(p,q)` and `O_n(ℂ)`: there the ring is `ℝ`, or `ℂ` with trivial involution, and `d=1`. §2.11 (line 524) asks in addition that `σ` have a Whittaker model, that `r≥1`, and that `E ∈ {ℂ, ℝ×ℝ, ℂ×ℂ}`. Its own rewriting as `I_P(τ,ν(s))` uses none of these restrictions. The half-modulus step also holds for orthogonal `U(W)`, which has no nontrivial positive character.

A possible change: drop "with a Whittaker model" and "`r≥1`", and admit `E=ℝ` and `ℂ` with trivial involution (with `d=1`). The case GanGrossPrasadUnitaryGroups uses stays a special case.

## C02 — Several classical theorems in the new units carry no locator

These targets name no published proof:

- the Iwasawa integration formula of §2.24. Knapp, *Lie Groups Beyond an Introduction*, Proposition 8.43, p.540, gives `dx=da dn dk` in the order `ANK`; substituting `an=(ana⁻¹)a` gives the README's factor `e^{−2ρ₀(log a)}` in the order `nak`;
- the Cartan integration formula of §2.24;
- the leading-exponent theorem of §2.17;
- in §2.18, the step that every irreducible unitary module with real, integral, strongly regular infinitesimal character is an `A_𝔮(λ)`.

The last is the most important. It is a deep theorem (Salamanca-Riba's classification in the strongly regular case, Duke Math. J. 96, 1999). The unit folds it into its target with only Gan–Savin's one-sentence assertion (proof of Lemma 8.3) behind it. The pull request's description also names this step as resting on the target. Would add a locator for each.

## C03 — The description leaves §2.21 out of its list of statements resting on a cited source

The description's list "Statements that are targets resting on a cited source, not derived in the unit" names §2.11, §2.13 and §2.18's classification step for this roadmap. §2.21 is missing, although both of its statements (isolation and genericity) have no derivation in the unit and rest entirely on the Gan–Savin citation. Would add "AutomorphicFormsOnReductiveGroups §2.21 (both statements)".

## C04 — The conflict and overlap with the open revision #3027 have no stated order

Pull request #3027 also changes this README, and the two heads conflict in it. #3027 adds §6.8a, "Holomorphic discrete series as lowest-weight modules": for semisimple Hermitian `G`, the discrete series in the holomorphic chamber is `U(𝔭⁺)σ₀` with `𝔭⁻σ₀=0`. That overlaps §6.9's `lowestWeight_discreteSeries` for `Sp₂g(ℝ)`. The description gives a merge order for #4811 and #4352 but says nothing about #3027.

Would state which pull request merges first. The second should then have §6.9 cite §6.8a for the identification. The conventions agree: `𝔭⁻` kills the lowest type, and `λ₀=λ+ρ_n−ρ_c` in both.

## C05 — The NoncommutativeGeometry contract credits N1.Tensor with what N1.Tensor takes from Tau Ceti

The new contract (line 1590) says N1.Tensor supplies the completed projective tensor product, its canonical bilinear map and `lift`. N1.Tensor itself says these are consumed from the pinned Tau Ceti: `CompletedProjectiveTensorProduct` and its `lift` (Analysis/Normed/Module/PiTensorProduct/Projective/Completion.lean), and `CompletedProjectiveTensorProduct.liftEquiv` (…/UniversalProperty.lean). N1.Tensor's own targets are the cross property, associativity and Fréchet completeness.

Would name the Tau Ceti declarations for the carrier and `lift`, and keep N1.Tensor for Fréchet completeness, which `tensor_sfRepresentation` needs.

## N01 — Two layer Dependencies paragraphs miss suppliers the new units add

Layer 2's paragraph (line 667) was extended by this change but omits:

- LieGroups Layer 6 (§§2.10, 2.14);
- LieHighestWeight Layer 6 (§2.14);
- ReductiveGroups Layers 1 and 4 (§§2.10, 2.13);
- AdelicAlgebraicGroups §3.5 (§2.24);
- Mathlib Lebesgue measure (§2.11).

Layer 4's paragraph (line 913) omits AdelicAlgebraicGroups §5.2 (§4.7). The *Needs:* lines list all of them.

## Questions for the author

- What source proves `regular_discreteSeries_isolated` in §2.21, which asserts isolation in the whole unitary dual `Ĝ`? In arXiv v2 of Gan–Savin, the cited proofs (Proposition 5.1, p.19; Lemma 8.3, pp.24–25) use "sufficiently regular" generic discrete series at the real places. They obtain isolation only inside the generic automorphic spectrum with bounded exponents (Proposition 10.7, Lemma 10.8 via Ichino–Lapid–Mao, Lemma A.2). They neither prove isolation in `Ĝ` nor the existence of a `ψ`-generic member in each packet. Does the published version (Forum Math. Pi 11, e28) prove either? If not, isolation would need its own source, and genericity could cite Kostant–Vogan. What stopped me: the published text could not be fetched from a legal host through the sources service.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.10 `induced_infChar` | `SL₂(ℝ)`, `P=B`, `M={±1}`, `Λ=0`; `P=G` | `I(ε,ν)`: `χ_ν=χ_{−ν}`; `χ_{±1}=χ_ρ`, trivial's; `P=G` gives `σ⊗e^ν` | holds |
| §2.10 `limit_infChar` | `D₁^±⊂I(1,0)` | `λ=0`; Casimir `(0²−1)/4=−1/4`, §2.3's value at `ν=0` | holds |
| §2.10 `tempered_infChar` and lattice | `SL₂(ℝ)`; conjugation on `𝔫`-roots | `P=B`: `χ_{it}`; `P=G`: lattice `1+ℤ`, `χ_n`; `χ_ν`, `0<ν<1`, none; root sum of `𝔫` has zero `𝔱_M`-part | holds, inclusion only |
| §2.11 `induced_family_generic_irreducible` | split `E`: `g∈GL(W₁)` on `Hom(W₁,X₁)`, `Hom(W₂,X₂)` | dets `det g^{∓(r+1)}`, product 1, half-modulus `\|det m\|^{s₀}`; `GL₂` twist reducible for all `s` | holds; narrower than JSZ (C01) |
| §2.11 Check `R(ε)` | `I(ε,ν)`, `ν∈ℤ` | even series reducible at odd `ν`, odd at even `ν` incl. `0` | holds |
| §2.12 `kostantCentralizer_free` | `𝔰𝔩₂` standard; adjoint | `End τ=V₂⊕V₀`, zero weight `1²+1²=2`; adjoint `3` | holds |
| §2.12 `kostantCentralizer_annihilator`, sign | `𝔤𝔩₁`, weight 1, `z=H`, `δ(H)=H+1` | README root `t_{−1}H=H+1`: `P=0`; `t_{+1}H=H−1` gives `2≠0` | README right; source slip below |
| §2.12 Check `𝔰𝔩₂`, `V` trivial | `α=1` | roots `((2)²−1)/4=3/4`, `−1/4`; `Ω` on standard `=(1+2)/4=3/4` | holds |
| §2.13 `Coll`, `Red` | `SL₂`, `ξ=1`, `τ` standard | `χ_{λ+1}=χ_{λ−1}` iff `λ=0`; `Red=2ℤ±1`, the odd integers | holds |
| §2.13 non-split at `λ=0` | weight-`m` basis `φ_{m−1}⊗e₁`, `φ_{m+1}⊗e₋₁` | `ΔΩ=[[m/2,−m/2],[m/2,−m/2]]`: trace 0, det 0, nonzero for odd `m` | holds |
| §2.13 `Coll` in affine subspaces | `w(Λ+λ+μ)=Λ′+λ+μ′` on open set | forces `w\|𝔞*=id`, `w` preserves `𝔥_M*`, `μ=μ′` | holds |
| §2.13 algebraicity Check | `ℝ^×`, `τ(x)=((1,log\|x\|),(0,1))` | `U(𝔤)` acts by `λ+N`, `N≠0` nilpotent | non-semisimple for all `λ` |
| §2.14 `dim_le_casimir` | `SO(2)`, `SU(2)`, `k=rank+2m` | `Σ(1+n²)^{−r}<∞` iff `r>1/2`; `Σ(n+1)²n^{−2r}` iff `r>3/2` | thresholds `k/2`; holds |
| §2.14 `isotypic_mult_le` | `σ\|K°=⊕σ_a`, `V\|=Σ≤[K:K°]` translates; compact `K` | `≤[K:K°]dim σ`; `(dim σ+1)σ` exceeds it | holds; length needed |
| §2.14 `isotypic_seminorm_le` Check | `C∞(S¹)` | `(1+n²)f̂(n)` coefficient of `f−f″`, `\|f̂(n)\|≤(1+n²)^{−1}sup\|f−f″\|` | holds |
| §2.17 `ρ_P` projection | coroots `h_β` of `M` | `ρ₀−ρ_M` kills `h_β` (trace on `𝔫_P`); `M`-roots `⊥𝔞_P*` | `\|ρ_P\|≤\|ρ₀\|` |
| §2.17 `unitary_exponent_bound` | `SL₂`: complementary, trivial, `n`-dim | `ν∈(0,1)`; `ν=1=ρ₀` equality; `ν=n>1` non-unitary | holds, sharp |
| §2.17 leading exponent ⇒ bound | `Y` dual to `Re ν` | `⟨Re ν−ρ_P,Re ν⟩≤0` gives `\|Re ν\|≤\|ρ_P\|` | holds |
| §2.18 `C_G` | `C₃`, `G₂` | `ρ=(3,2,1)`, `(e₁+e₂)∨`: 5; `(2α+β)∨=2α∨+3β∨`: 5; other `G₂` coroots 4,3,2,1,1 | `C_G=5`; argument uniform (R01) |
| §2.18 `regular_integral_unitary_discreteSeries` | `SL₂(ℝ)` | unitary at `Λ=k−1≥2`: `D_k^±`; at `Λ=1` trivial unitary | `C=1` sharp |
| §2.21 `regular_discreteSeries_isolated` | `SL₂(ℝ)` | `D₂^±` in closure of complementary series; `D_k`, `k≥3`, isolated | consistent; source asked |
| §2.21 `regular_discreteSeries_generic` | `SL₂`, `ψ(x)=e(x)`; `G₂` | `D_k^+` generic, `D_k^−` not; `\|W/W_K\|=12/4=3` | consistent |
| §2.23 `contragredient_pairing` Check | `I(ε,ν)`, `δ_e` | orbit smooth in strong `V′`; no smooth `h` with `∫_Kf h=f(1)` | `V^∨⊊(V′)^∞` |
| §2.23 `equivariantBilinear_curry` | `τ=(σ∘ι₂)⊗ν`; `K_H` trivial | `e_σT_B(x)=T_B(e_τx)` since `ν̄=ν⁻¹` on `K_H`; `T_B(1)=δ_e∉π₂^∨` | holds; hypothesis needed |
| §2.24 `whittaker_decay` | `Ad(a_t)X_i=(t_i/t_{i+1})X_i` | `ξ^N=Σ∏binom(N,α_i)(t_i/t_{i+1})^{α_i}` gives `p_N`; `ψ=1` no decay | holds |
| §2.24 `iwasawa_integral` | Knapp Prop 8.43; `SL₂` | `d(ana⁻¹)=e^{2ρ(log a)}dn`; `e^{−2ρ₀}da dn=dx dy/y²` | holds |
| §2.24 `cartan_integral`, `cartan_density_le` | `GL_k(ℝ)`, `GL_k(ℂ)`, `SL₂` | `sinh x<e^x/2`: `≤2^{−dim𝔫}e^{2ρ₀(Y)}`; `(t_i/t_j−t_j/t_i)/2`, squared; `sinh 2s` | holds |
| §2.26 `unitary_halfIntegral_conj_dual` | `\|·\|^{it}`, `(z/\|z\|)^m`, complementary, `\|·\|^{1/2}` | `it∉½ℤ`; `(m/2,−m/2)`, `π^c=π⁻¹`; `(β,−β)`; non-self-dual | holds |
| §4.7 components, `principalLevel_equivariant` | strong approximation; `N=5`, `N=3` | `SL₂(ℤ)`-orbits on `GL₂(ℤ/N)` by det; `d=2`: `1↦3`; `diag(1,−1)` swaps | holds |
| §4.7 `principalLevel_casimir` | `n(x)a(y)`, `κ=E₁₂−E₂₁` | `R(H)F=2y∂_yF`, `R(X)F=y∂_xF`, `[κ,X]=H`; `R(Ω)F=y²Δ F`; `y^s`: `s(s−1)` | holds |
| §4.7 `principalLevel_maass` | constant term at `(g_z,s⁻¹)` | `sn(Nℤ̂)s⁻¹⊂K(N)`; `sn(N)s⁻¹∈Γ(N)`; `N⁻¹∫₀^Nf(s(z+u))du` | holds |
| §6.9 `lowestWeight_infChar` | system `{e_i−e_j}∪{−e_i−e_j}∪{−2e_i}` | regular at `(−1,…,−g)`; `ρ=(−1,…,−g)`; `k+ρ=(k_i−i)` | holds |
| §6.9 `lowestWeight_unitary_iff` | `g=2`, `g=4` | `(1,0)`: `0≥1/2` fails; `(1,1)`: holds; `(2,2,1,1)`: `1≥1` | matches Chenevier–Taïbi fn. 15 |
| §6.9 `lowestWeight_discreteSeries` | `k_g>g` | `ρ_n−ρ_c=(1,…,g)`; lowest type `(k_i−i)+i=k`; `Sp₄`, `(3,3)`: `(2,1)` | holds |

- Source locators checked against the text: 7 locators in 6 sources. Jiang–Sun–Zhu §3.2 and Prop 3.1, p.6 (`jiang-sun-zhu-bessel` lines 189–216); BPLZZ Lemma 2.22, p.16 (`bplzz-isolation` lines 744–775), and Lemma 2.25, p.20 (lines 971–984); Gan–Savin Prop 5.1 with proof (`gan-savin-llc-g2`, arXiv v2, lines 746–767), Lemma 8.3 with proof (lines 931–981) and Prop 10.7 / Lemma 10.8 (lines 1145–1181); BLGGT Lemma 2.2.3, p.36 (`blggt-change-of-weight` lines 1631–1659); Chenevier–Taïbi §5.2 and footnote 15 (`chenevier-taibi-discrete-series` lines 1701–1723); Knapp Prop 8.43, p.540 (`knapp-lie-groups-beyond` lines 22625–22631).
- Seeded sample: the 5 targets in changed text (2.10, 2.11, 2.12, 2.14, 2.21) are in the table. The other 10 (0.2, 0.3, 1.2, 1.3, 2.3, 3.5, 4.1, 5.7, 7.3a, 7.4) lie in untouched text the change does not affect. The README flags no locator as unverified.
- Library declarations opened at the pin: Tau Ceti `CompletedProjectiveTensorProduct` and `lift` (Analysis/Normed/Module/PiTensorProduct/Projective/Completion.lean), `liftEquiv` (…/UniversalProperty.lean).
- Cross-roadmap citations resolved: 4 supplier citations on `main`, all present with the cited content: SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, NoncommutativeGeometry N1.Tensor, AdelicAlgebraicGroups §§3.5 and 5.2. The new consumer paragraph matches the citations of 8 consumer roadmaps at this head. The 13 units realize gap contracts declared on `main` (for example regular-real-unitarity, regular-real-isolation, kostant-centralizer).
- Dependency check: `depcheck: 48 roadmaps, 187 edges, 0 problem(s)`. Section-level trace: §2.21 → SmoothRepresentationsOfLocalGroupsPartII §1.7 → §1.6 → §0.7 → NoncompactQuantumSymmetry M0 → this roadmap §2.1, which does not need §2.21. There is no section cycle.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives one `sorry` warning (line 47). The file is unchanged since the merge base. Automatic checks: all passed.
- Record check: 8 layers at the merge base and at the head, none removed or retitled; 13 headings added. The only modified line is Layer 2's Dependencies paragraph, which gains a sentence. No change is outside the folders the brief names.
- Previous report (round 20, of #3027 at 18a262e): it had no finding. Its format note concerns §7.5a, which #3027 adds and this head does not contain, so it does not apply here.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII (on `main`), and this roadmap at #3027's head. AutomorphicSpectralTheoryPartII §1.4 consumes the Kostant centralizer that §2.12 owns, through a declared gap. #3027's §6.8a and this head's §6.9 both identify holomorphic discrete series with lowest-weight modules; this roadmap owns both (C04). Nothing else is shared.

Source independence: changed passages only; 9 passages compared with 6 sources (`jiang-sun-zhu-bessel`, `bplzz-isolation` ×2, `gan-savin-llc-g2` ×3, `blggt-change-of-weight`, `chenevier-taibi-discrete-series`, `knapp-lie-groups-beyond`); none shared beyond forced formulas (the induced-family transformation law, the Enright–Howe–Wallach inequality); §2.26's proof is ordered and argued differently from BLGGT's (it excludes twists and complementary pairs explicitly); largest share Bernstein–Krötz by name count (24 mentions); no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the Kostant-centralizer and generic tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021), used to isolate the cuspidal spectrum toward Gan–Gross–Prasad. §§2.18 and 2.21 enter Gan–Savin's (2023) proof of local Langlands for G₂. §2.26 is BLGGT (2014), Lemma 2.2.3. §6.9 is the Enright–Howe–Wallach criterion used by Chenevier–Taïbi (2019). Rests on the sources read.

## Not verifiable

- Gan–Savin, *The local Langlands conjecture for G₂*, Forum Math. Pi 11 (2023), e28: the published text was not fetched (its host is in no licence class of the sources service). Locators were checked in arXiv:2209.07346v2, whose pagination puts Proposition 5.1 on p.19, not the README's p.20.
- Salamanca-Riba (Duke Math. J. 96, 1999), named in C02 only as a pointer: not read.

## Source issues

- **Misprint** in bplzz-isolation at Lemma 2.22, proof, p.16: the source's annihilating polynomial uses translates `t_λz`, which under its convention `t_wP(α)=P(w⁻¹α)` evaluate `z` at `α−λ`; it should use `t_{−λ}z` (values `z(α+λ)`), since on `V⊗τ` the centre acts by `z(α+λ)` (for `𝔤𝔩₁`, `δ(H)=H+1`); affects nothing.

## For the human reviewers

- Roadmap-level loop: this roadmap (merge order 66) now cites SmoothRepresentationsOfLocalGroupsPartII (320) and NoncommutativeGeometry (not listed), both on `main`. The chain SRU §0.7 → NoncompactQuantumSymmetry M0 → this roadmap §2.1 closes a loop of roadmaps, acyclic by section; the description states it.
- Not tested: Gan–Savin's published version (cited for §§2.18, 2.21 with pages p.20 and pp.24–25) was not read; its locators were checked only in arXiv v2.
- No decision of the human reviewers recorded for this pull request bears on this folder; none was applied.
