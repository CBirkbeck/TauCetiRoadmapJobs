# Review of LocalAnabelianGeometry (pull request #1811 at d291990)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, both repaired by rewriting a sentence or two. The `ℤ_p`-module structure on an abelian pro-`p` group, which 0.5 declares a target and the scope lists as owned, is already in the pinned Tau Ceti (`TauCeti.IsProP.module`, with its continuity and naturality), and a sentence of 1.3 says that `G_K^2` misses the maximal tamely ramified extension, which is false and contradicts the roadmap's own Check in 2.3. The reorganized Layers 1–6 were recomputed statement by statement and are otherwise sound. There are three small corrections and one format note, none blocking; three facts are left for the human reviewers.

## R01 (P2) — The `ℤ_p`-module structure of 0.5 is not a target: the pinned Tau Ceti already has it, with continuity and naturality

An implementer who follows 0.5 would define a second `Module ℤ_[p] (Additive A)` on abelian pro-`p` groups next to the library's, and every later statement using it (1.4, 2.4, 3.1) would then have to choose between two structures. In 0.5 (line 217) the text reads "this `Module ℤ_[p] (Additive A)` structure is a target, with continuity of the action and naturality in continuous homomorphisms", and the scope (line 866) lists "the kernel, image and `ℤ_p`-module structure of the logarithm" as owned.

At the pin, `TauCeti/Topology/Algebra/Group/Profinite/ProP/PadicPow.lean` declares `TauCeti.IsProP.module (hA : IsProP p A) : Module ℤ_[p] (Additive A)` for a compact totally disconnected commutative topological group, acting by `IsProP.padicPow`; `IsProP.continuousSMul_module` is the continuity of the action and `IsProP.map_padicPow` the compatibility with continuous homomorphisms. The lemma 0.5 already cites, `zpowHat_eq_padicPow_component`, says that `x ^ᶻ a` is this `padicPow` at the `p`-component, so the object is the same one.

The smallest change: in 0.5 cite these three declarations in place of "is a target", drop the module structure from the owned list in the scope, and add them under "From the rest of Tau Ceti". What is left to state is what the library does not have: that `log` on `U(K,1)` is `ℤ_p`-linear for this structure (the library has it only at deep depth and for the structure transported through the logarithm, `log_padicInt_smul_deepUnit`).

## R02 (P2) — `G_K^2` does contain the maximal tamely ramified extension; the last sentence of 1.3 is false

In 1.3 (lines 329–330): "The Sylow form used here also applies to `G_K^2`, which does not contain the image of the maximal tamely ramified extension of `K`." `Gal(K^tame/K) ≅ ∏_{ℓ ≠ p} ℤ_ℓ(1) ⋊ Ẑ` has abelian closed commutator subgroup, so it is `2`-step solvable and `K^tame ⊆ K^2`; hyeon2025 line 481 says so, and the Check of 2.3 (line 463) uses it: "tame inertia `∏_{ℓ ≠ 2} ℤ_ℓ(1)` survives in `G^{m+1}`". A reader takes from the sentence that tame inertia dies in `G_K^2`.

What fails in `G_K^2` is something else: an open subgroup `H` cut out by a non-abelian tame extension `L` does not contain `G^[1]`, so `H^ab` is not `G_L^ab` and `e(H^ab)` does not compute `e_L`; a definition of `P(G)` by ramification indices of tame extensions therefore needs `G_K^{m+1}` with `m ≥ 2` (Hyeon 2025, Remark after Lem. 4.1). Replacing the relative clause by that statement makes the sentence true.

## C01 — Two locators into Mochizuki 2012 are attached to more than they state

In 6.4 (line 833) the equivalence of the four conditions is cited to Thm. 3.5(ii), which gives only (3) ⇔ (4), of Hodge–Tate type if and only if geometric (mochizuki2012 line 1643). The filtered conditions enter through Mochizuki 1997, Thm. 4.2, or Mochizuki 2012, Cor. 3.7 (a) ⇔ (c); adding one of these beside the citation is enough. The description's last Layer 6 bullet repeats the same attribution.

In 4.6 (line 636) the criterion is cited to Mochizuki 2012, Prop. 3.3, which characterizes characters of qLT-type, with `E` embedded in `k`: exactly one summand of nonzero weight among `[E : ℚ_p]`. The criterion of 4.6 has `K` embedded in `E` and `[E : K]` of them; for `K = ℚ_p` and `E` quadratic the uniformizing character has `d^{−1} = 2`. The two agree only for `E = K`, as 4.4 itself explains. "Compare" before that locator, leaving Hyeon 2025, Prop. 5.5, as the source of the statement, would be accurate.

## C02 — The example of Layer 6 asserts outer automorphisms of `G_{ℚ_p}` for every `p`; the texts that cite the same passage state it for `p` odd

Line 853: "`G_{ℚ_p}` has outer automorphisms [Neukirch–Schmidt–Wingberg, VII §5]". The book was not readable, but Hoshi 2013, Remark 3.3.1 (hoshi2013 lines 633–646), and Hoshi's 2018 RIMS paper on mixed-characteristic local fields, Remark 7.5.2, both derive the statement from the final part of that section and both for `p` odd only. Writing "for `p` odd" in the example (and in the References entry) matches what the citation supports.

## C03 — In 1.5 the union defining `(𝒪_{k^m})_+(G)` is not shown to be a submodule for an abstract filtered group

Lines 364–365 define it as `p^{−ε}` times the union of the images of the `U'(H)`, and then take a `p`-adic completion. For `G = G_K^{m+1}` the union is directed because the transfer carries `U'(H_1)` into `U'(H_2)`, which Hyeon proves from `𝓂_{L_1}^{ε e_{L_1}} ⊆ 𝓂_{L_2}^{ε e_{L_2}}` (hyeon2025 lines 572–587), a fact about fields. For an abstract `(G, F)`, on which Layer 1 says every construction is defined, nothing relates `H_1(ε·e(H_1^ab))` to `H_2(ε·e(H_2^ab))`, so the union need not be closed under addition. "The `ℤ_p`-submodule generated by the images" gives the same object for `G_K^{m+1}` and a definition in general.

## N01 — Item labels of Hyeon's Theorem 1.5

In 5.5 (line 735) the items are cited as "Thm. 1.5(1)–(2)"; in the arXiv version read they are (i) and (ii).

## Earlier findings

The previous review, of `43dd052`, accepted the folder with no finding, correction or note, so there is nothing to check off. The head since then reorganizes the README into Layers 0–6 and adds Layer 5 (isomorphisms of Hodge–Tate type); it was reviewed in full.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 0.5 logarithm | `ℚ_2`, `ℚ_3(μ_3)`; pinned `IsProP.module` | `log(−1) = 0`; kernel `μ_3`; module, continuity, naturality all at the pin | kernel and image sound; module structure duplicated (R01) |
| 1.1 invariants | `ℤ/2 × ℤ_2 × Ẑ`; `μ_2 × μ_3 × ℤ_3² × Ẑ`; `μ_{p−1} × ℤ_p × Ẑ` | `(p,d,f,a,e) = (2,1,1,1,1)`; `(3,2,1,1,2)`; `#(A/tor/p) = p²` exactly | Checks true; formulas equal Hyeon's |
| 1.3 `I(G)`, `P(G)` | `G_K^2`, `K^tame` | `Gal(K^tame/K)` metabelian, so `K^tame ⊆ K^2`; `H ⊉ G^[1]` for non-abelian tame `L` | definition sound; closing sentence false (R02) |
| 1.4 `(k^m)_+(G)` | transfer on `H_1 ∩ P(G)`, abstract `G` | `Ver(x) = ∏ r_i x^{f_i} r_i⁻¹`, each factor in `P(G) ∩ H_2` since `P(G)` is normal | transfer restricts in general; direct system |
| 1.5 integral and complete modules | `G_K^{m+1}`; abstract `(G, F)` | directed for `G_K^{m+1}` by `𝓂_{L_1}^{εe} ⊆ 𝓂_{L_2}^{εe}`; no such relation abstractly | sound for Galois groups; C03 |
| 2.1 numerical invariants | `ℚ_2`, `ℚ_3(μ_3)`, `ℚ_p` | `G^ab ≅ μ_{q−1} × μ_{p^a} × ℤ_p^d × Ẑ`; values as in 1.1 | equals Hyeon Prop. 3.1 |
| 2.2 cyclotomic character | `ℓ = p`, `ℓ ≠ p`; constant sequence | `Art(u) ↦ u⁻¹`, `Art(p) ↦ 1`; Frobenius `↦ q`; `G^ab[ℓ^ν]` bounded | holds for every Kummer sequence; pinned lemma gives `u⁻¹` |
| 2.3 inertia | `ℚ_p(√p)`; `ℚ_2`; `m = 0` | `e(H^ab) = 2 ≠ 1`; `P ≠ I` by tame inertia; swap of two `ℤ_p` factors of `G^ab` moves inertia | sound; `m ≥ 1` needed |
| 3.1 integers and completion | `ℚ_p` odd; `ℚ_2`; `ℚ_3(μ_3)` | `e < (p−1)εe` holds for all `p`; `p⁻¹·pℤ_p = ℤ_p`; `2⁻²·4ℤ_2 = ℤ_2`, `ε = 1` gives `2ℤ_2`; `3⁻¹·3𝒪 = 𝒪` | sound; equals Hyeon Prop. 4.3 |
| 3.2 recovery | `(0, ∞)` versus `[0, ∞)` | `G(0)` is inertia, preserved by 2.3; restriction needs `[0, ∞)` | sound |
| 4.1–4.2 bounds, lines | `ℚ_p(1) ⊕ ℚ_p`; unipotent `log χ` extension; `E`-line | `d^1 = d^0 = 1`; `d^0 = 1`, sum `1 < 2`; `[K:ℚ_p]` orbits of size `[E:K]` | sound |
| 4.3 descent | `V` `m`-step solvable, twists | `χ` factors through `G^ab`, twist stays `m`-step; fixed points of `ker ρ` | equals Hyeon Lem. 5.1 |
| 4.4–4.6 uniformizing characters, criterion | `K = E = ℚ_p`: trivial, `χ`, `χ⁻¹`; `ϖ = pv`; `E` quadratic | `χ⁻¹`: `ℂ_p(−1−i)`, invariants only at `i = −1`; `Art(p) ↦ v⁻¹`; sum `[E:K] + [E:K]([K:ℚ_p]−1) = [E:ℚ_p]` | sign consistent with the stated convention; C01 |
| 5.1–5.2 Hodge–Tate type | `α` inner; `K = ℚ_p(√p)`, `V` trivial | `h = τ`: `h(σx) = (τστ⁻¹)h(x)`; `ℚ_p`-dimension `2 = [K:ℚ_p]·d^0` | definition is Mochizuki 2012 Def. 3.1(iv); 5.2 sound |
| 5.3 uniformizing characters preserved | characters of `G^ab` | `1`-step, so `m`-step; numbers of 4.6 equal on both sides with equal degrees | sound; wider than Hyeon Cor. 5.6, own proof |
| 5.4 criterion over the base | `u ∈ α_U⁻¹(I')` | `ι(u) = ι'(α_U u)`; spans equal, `ι(K) = ι'(K')`; two `f` agree on `I_1 ∩ I_2` | sound |
| 5.5 uniqueness | `m = 0`, `m ≥ 1` | `γ` commutes with `G^{m+1}`, fixes `K` by injectivity of `Art`; central, trivial for `m ≥ 1` | sound |
| 5.6 restriction | `L = K`; `L ⊆ K^{m+1}` | `G_L^[2] ⊇ G_K^[m+3]`; `L^1 ⊆ K^{m+2}`; `h` maps fixed points of `G_L^[1]` to those of `G_{L'}^[1]` | sound |
| 5.7 criterion over `K^{m+1}` | `L_1 ⊆ L_2`; `m = 0`, `K = ℚ_p`, `α = id` | `θ_{L_2}` and `θ_{L_1}` agree on an open subgroup of `𝒪_{L_1}^×`; every `σ ∈ G^1` solves at level 1 | sound; non-uniqueness example true |
| 5.8, 6.1 | levels `m + 2 ≥ 1` | `θ_{m+2}` restricts to `θ_{m+1}` by uniqueness, `m ≥ 1`; `h` of 3.2 is a homeomorphism | sound |
| 6.2 weak theorem (headline) | `m = 1` | 6.1 at level 1, then 5.4 | equals Hyeon Thm. 1.4, with the unit map made explicit |
| 6.3 strong theorem (headline) | `m = 0`, `m ≥ 1` | 6.1 at level `m + 2`, 5.7; uniqueness on `K` only at `m = 0` | equals Hyeon Thm. 1.5 |
| 6.4 Mochizuki's theorem (headline) | `S = (0,∞)`, `[0,∞)`; `K = K' = ℚ_p` | (4)⇒(2)⇒(1)⇒(3)⇒(4) closes; injectivity by `Art` injective; `Aut(ℚ_p) = 1` so filtered automorphisms inner | equals Mochizuki 1997 Thm. 4.2; C01, C02 |
| `Suggested.lean`, ten theorems | `simp`, `rfl` on each | none closes | no padding; binders as in the README |

- Source locators checked against the text: 27 (hyeon2025 14, mochizuki1997 8, Mochizuki 2012 §3 and Hoshi 2013 preprint 5, both read from the authors' or RIMS copies).
- Library declarations opened at the pin: 31, among them `IsProP.module`, `continuousSMul_module`, `map_padicPow` (`ProP/PadicPow.lean`), `injective_artinMap` (`[CharZero K]`), `localCyclotomicCharacter_artinMap_padic` (value `u⁻¹`), `isProPSylow_wildInertiaSubgroup`, `IsProPSylow.eq_of_normal`, `continuous_transfer`, `deepUnitExpLogEquiv`; `map_artinMap_unitFiltration_eq_upper`, `localAbsoluteUpperRamificationGroup` and `cyclotomicCharacter_artinMap` are absent, as the README says.
- Cross-roadmap citations resolved on main: FilteredLocalGaloisGroups Layers 0–1, §§2.0–2.2, 2.4, 3.1, 3.4; ClassFieldTheory Layers 4, 7, 8; PadicPeriodRings §§1.1, 1.2, 1.4; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1, R07.P7.3; AnabelianGeometryAndNonabelianChabauty §3.5; ColemanIntegration L0.10, L0.13.
- Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, ten `declaration uses sorry` warnings, nothing else. Elaborated types compared with the README: no binder lost, generality equal.
- No change outside the folder; no `set_option`, no `sorry`'d data, one `import Mathlib` and five existing `TauCeti` modules.
- Downstream use: Mochizuki's theorem 6.4, 5 clauses: finite extensions of `ℚ_p` → Conventions; `G_K` → Mathlib; upper filtration → FilteredLocalGaloisGroups §2.1; `Out_Filt` and the map from field isomorphisms → §§1.2, 2.4 (continuity by 0.6); bijectivity → 6.4.
- Downstream use: strong theorem 6.3, 5 clauses: `G_K^{m+3}` and induced `α_{m+1}` → FilteredLocalGaloisGroups Layer 0; `(0,∞)`-filtered → §§1.2, 2.1; `K^{m+1}` and `G_K^{m+1} ≅ Gal(K^{m+1}/K)` → Conventions; existence → 5.7; uniqueness → 5.5. Neither is statable at the pins (no solvable quotients, filtrations or absolute upper filtration there), as the module docstring says; so no Lean statement of either could be attempted.

Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, ClassFieldTheory (main and its open revision), FieldOfNorms, LocalFieldsRamification; nothing shared. Each names this roadmap as the owner of Mochizuki's and Hyeon's theorems; no `Suggested.lean` declaration name occurs in another roadmap.

Source independence: 12 passages compared with 4 sources, none shared; largest share hyeon2025, 18 of about 59 locators; contents compared with hyeon2025 (§§2–6 and appendix): independent, the layers now being constructions, comparisons, one-field Hodge–Tate theory, criteria and theorems, not its sections.

Research link: Layer 6 is Mochizuki 1997, Thm. 4.2, and Hyeon 2025, Thms. 1.4–1.5, local counterparts of Saïdi–Tamagawa's `m`-step solvable theorems for number fields; Layer 5 follows the geometricity criteria of Mochizuki 2012 and Hoshi 2013. Rests on the README and hyeon2025 §1.

## Not verifiable

- Hoshi 2021 (Lem. 3.4, Def. 3.5, Prop. 3.6, Def. 3.10, Prop. 3.11): the journal's host is not one the sources service reads and the fetch from the author's page did not complete; Prop. 3.6 and Prop. 3.11(iv) are used consistently with the README in Hoshi's cached 2018 RIMS paper.
- Neukirch–Schmidt–Wingberg VII §5, (12.2.7) and its footnote; Serre, *Local Fields* and *Abelian ℓ-adic representations* III App. §§4–5; Tate 1967; Neukirch II §5; Yamagata 1976; Jarden–Ritter 1979: not in the manifest and not opened.
- Hoshi 2013 was read as the RIMS preprint; agreement of its numbering with the Kodai version was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the board manifest entry `mochizuki1997` has no authors, title or year, and both entries' `cited_for` fields (`8.1`, `8.4`) use the section numbers of an earlier head (now 6.2 and 6.4).
- Not tested: the criterion 4.6 is stated at `i = −1` where Mochizuki 1997 §3 and Hyeon 2025 Prop. 5.5 print `i = 1`; the README's computation on `ℚ_p` was checked, Serre's appendix was not opened.
- Scope: the generated dependency block of the description still lists FilteredLocalGaloisGroups as an open supplier; it is on main.
