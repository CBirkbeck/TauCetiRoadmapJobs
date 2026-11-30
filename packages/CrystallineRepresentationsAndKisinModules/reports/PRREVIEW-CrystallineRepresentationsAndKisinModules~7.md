# Review of CrystallineRepresentationsAndKisinModules (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 604 changed lines since `30bd232`. The new Layer 7 and the eighteen "In standard terms" paragraphs were recomputed statement by statement (the inclusions `φ(B_max) ⊆ B_cris ⊆ B_max`, the sign of jumps against weights, the Weil–Deligne normalisation, the rank of `Z_f(T)`, the Breuil–Kisin chart, with `p = 2`, ramified `K` and `ℚ_p(±1)` as test cases) and every cited section of the seven supplier roadmaps was opened on main; no statement is false and no layer or item of the merge-base README is lost. Accepted, with five small corrections (a published theorem stated as the roadmap's own formulation, the Lean docstring, the description's suppliers, one section pointer, and one untouched ownership bullet) and one format note, none blocking. One point is left for the human reviewers: Fontaine's three papers, the works the README attributes to most often, were not opened.

## C01 — The equivalence of `B_max`-admissibility with Fontaine's crystallinity (7.2 (b)) is a published theorem of a work the README already lists, but 7.2 is labelled the roadmap's own formulation and gives no locator

The Origin line of 7.2 (line 1647) reads "this roadmap's own formulation", and the overview no longer says that the agreement of the two definitions is published, which the merge-base overview did. A reader therefore cannot find the literature statement that the layer exists to connect with. Caruso, *An introduction to p-adic period rings* (2019), in the References and in the Origin lines of 1.2 and 1.5, states it: Theorem 4.3.6 (arXiv:1908.08424v1, p. 54) says that a finite-dimensional `ℚ_p`-representation of `G_K` is crystalline exactly when it is admissible for each of his rings `B_μ`, `μ ≥ 1`, with `B_max = B_1`; the paragraph after it (p. 55) gives `D_cris(V) ≅ D_max(V)` for crystalline `V`; the diagram of §3 (p. 29) has the inclusions between `B_cris` and `B_max`. His proof is the same Frobenius argument as the route of 7.1 (c)–(d).

Adding to the Origin line of 7.2, for (a) and (b), "Caruso (2019), Theorem 4.3.6 and the paragraph following it" would do; what 7.2 adds (invariants for every `V`, filters, groups over `G_p`, automatic continuity, `ℚ̄_p` coefficients) stays the roadmap's own. I read the arXiv version; the numbering of the published version was not compared.

## C02 — The module docstring of `Suggested.lean` lists only the route's results, not the comparisons of Layer 7

The revised overview leads with Layer 7 (README lines 27–38, "Layer 7 relates these objects to the standard ones …"), while the docstring, which is where a reader learns which headline statements cannot be stated at the pins, stops at 1.5 (c), 2.4 (b), 4.2 (a), 5.4, 5.5, 5.8, 6.2 (c) and 6.4. If 7.2 (b), 7.4 (c) and 7.5 (a) are meant as headline statements, one bullet covers them: they need `B_max` with its Frobenius and Galois action, Fontaine's `B_cris` and `D_pst`, none of which exists at the pins. If they are not, no change is needed.

## C03 — The description does not say that this roadmap gains five supplier roadmaps

At the merge base no `*Needs:*` line of this README names PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, SelmerIwasawaCohomology, PadicHodgeRegulators or ArithmeticGaloisRepresentations; at the head the `*Needs:*` lines of 7.1–7.6 name all five (PadicHodgeTheory §§0.1, 0.3, 0.5, 3.3, 3.5, 5.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.P7.1, R07.P7.2; SelmerIwasawaCohomology §4.9; PadicHodgeRegulators §§1.1, 1.5; ArithmeticGaloisRepresentations §1.5), and add PadicPeriodRings §§1.5, 3, 4.1–4.3. The description lists new suppliers for five other roadmaps of the family and for this one says only that each proof route rests "on the general roadmaps that own the standard object". A sentence under "What changes" would state it: "CrystallineRepresentationsAndKisinModules gains five suppliers, all on main, cited only by its Layer 7: PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, SelmerIwasawaCohomology, PadicHodgeRegulators and ArithmeticGaloisRepresentations."

## C04 — The paragraph "In standard terms" of 4.1 cites PadicHodgeRegulators §1.1 for stability under corestriction, which that section does not state

In 4.1 the new paragraph ends (lines 917–918) "(d) describes the image of `H¹_f(K, T)` modulo `p^m` and its stability under corestriction (PadicHodgeRegulators §1.1)". On main, §1.1 of that roadmap defines the three conditions, the conditions on `T` and `V/T`, and functoriality in `V`; corestriction and Shapiro's isomorphism for `H¹_f` are its §1.7 (b), (d). Citing "§§1.1, 1.7" there makes the pointer resolve.

## C05 — Untouched text: README, Scope and ownership, "Owned here", first bullet

The bullet lists "the period rings `A_inf`, `A_max`, `B⁺`, `B_max`, `B_dR⁺`, `B_dR` over `ℂ_p`" as owned here, while 7.1 (a), (b), (d) now identify `A_max`, `B⁺`, `B_max` with the rings of PadicHodgeTheory §0.5 and `B_dR⁺`, `B_dR` with Mathlib's `BDeRhamPlus`, `BDeRham` (PadicPeriodRings §1.5). Read beside Layer 7 the bullet names a second owner of those rings. A separate edit could say that Layer 1 owns these constructions of the rings and the properties 1.4–1.6 prove of them, the rings themselves being those of PadicHodgeTheory §0.5 and of Mathlib.

## N01 — The new row of the notation table gives `ι` as the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (3.3 (a), 3.5 (a), 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4; "(Layer 7 only)" in that row would remove the clash.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Standard side (computed) | Result |
|---|---|---|---|---|
| 7.1 (a) `A_max` of 1.3 is PadicHodgeTheory's | `p·f = (pX−ξ)h`; `p = 2` | `ξh ≡ 0` in the domain `O♭[X]` gives `p ∣ h`; quotient has no `p`-torsion | §0.5 defines `A_max` as the `p`-completion of `A_inf[ξ/p]` | holds |
| 7.1 (b) `B_dR⁺` is `BDeRhamPlus` | `n = 1, 2` | graded pieces `ξ^iA_inf[1/p]/ξ^{i+1}` and `ξ^iB⁺/ξ^{i+1}` both `≅ ℂ_p` through `θ` (1.4 (c)) | PadicPeriodRings §1.5: `ker θ`-adic completion of `A_inf[1/p]` | holds |
| 7.1 (c) `φ(A_max) ⊆ A_cris ⊆ A_max` | `p = 2, 3`; `n = 2, 3, 4` | `p^n/n!`: `4/2`, `8/6`, `16/24` at `p = 2` have valuation `1, 2, 1 ≥ 0`; `27/6` at `p = 3` valuation `2` | `φ(ξ) = pa + bξ^p`, `φ(ξ/p) = a + b(p−1)!γ_p(ξ)` | holds |
| 7.1 (d) `t = c·log[ε]`, `c ∈ ℚ_p^×` | — | `log[ε]/t ∈ B_max ∩ B_dR⁺`, `φ`-fixed since `φ(t) = pt` on both | 1.5 (c) second clause gives `ℚ_p`; nonzero as `ι` is injective | holds |
| 7.1 (e) `φ` injective on `B⁺` | `p = 2, 3` | `ξ ≡ (ε^{1/p}−1)^{p−1} mod p`, so `τ^{p−1} = ξ − pa`; at `p = 2`, `ξ − τ = 2` | all powers of `τ` divide `y`; 1.4 (c) last clause gives `y = 0` | holds |
| 7.1 (f) `B_max^{G_K} = K_0` | `K = ℚ_p(√p)`, `ℚ_{p²}` | contains `K_0`; `φ` injective, `σ`-semilinear into `K_0`: dimension `≤ 1` | `ℚ_p`, resp. `ℚ_{p²}`; the variant "`= K`" fails for ramified `K` | holds |
| 7.1 (g) | `a = 0` against `a ≠ 0` | 1.5 (c) with `a = 0`: onto `B_dR/B_dR⁺`; second clause: kernel `ℚ_p` | PadicPeriodRings §4.3 sequence with `Fil⁰ = B_dR⁺`; `a ≠ 0` correctly excluded | holds |
| 7.2 (a), (b) | `ℚ_p(1)`; ramified quadratic `η`, `p` odd; spanning set of a free rank-`d` module | `D_max(ℚ_p(1)) = K_0·t^{−1}e`; `D_max(η) = 0`; spanning gives `d` independent fixed vectors | `D_cris(ℚ_p(1))` of dimension 1 (PadicPeriodRings §4.2 Check); `D_cris(η) = 0`; Caruso Thm 4.3.6 | holds; C01 |
| 7.2 (c), (d) | `η` over its kernel field; torsion `T` | `D_pcris = ι(D_cris,L)`, dimension 1; `c∘j` well defined since `T → B_max ⊗ T` injective for lattices | crystalline over `L`, not over `K` | holds |
| 7.2 (e) | `Γ = G_K × ℤ`, unipotent action of `ℤ` | `(1, 1)` is near `1`, acts by `1 ⊗ ρ ≠ 1`, yet must fix a spanning set: excluded | `M_e(ρ'(g)) = P·diag(χ(g)^{−k_i})·g(P)^{−1} → 1` | holds |
| 7.2 (f) | a `B_max`-span `S ⊂ B_max ⊗ V` | `S ⊗_E ℚ̄_p` is everything exactly when `S` is | ArithmeticGaloisRepresentations §1.5: descent to a finite `E` | holds |
| 7.3 (a), (b) | `ℚ_p(1)`, `ℚ_p(−1)` | condition on `F` reads `gF = χ(g)^uF`; `W^∨{−u} = ℂ_p(−1−u)^{G_L} ≠ 0` only for `u = −1`; resp. `u = +1` | weights `+1`, `−1`; `gr^{−1}D_dR(ℚ_p(1)) ≠ 0`; FiniteFlatGroups… §R07.P7.1: weight `−i` at `gr^i`, `HT(χ_p) = +1` | holds |
| 7.3 (b) label | `a ⊗ b ↦ aγ(b)` on `K ⊗ E` | factors through `e_τ` exactly when `γ∘τ` is the inclusion of `K` | §R07.P7.2: label `τ = ι⁻¹∣_K` | holds |
| 7.4 (b), (c) | `ℚ_p(1)`, `ℚ_p(−d)`, `α(s) = −m` | `β_{s,m}(t^{−1}e) = p^{−m}t^{−1}e`; `β_{s,m}(t^de) = p^{md}t^de` | `r_D(s) = s̄φ^{−α(s)}`; `ω(s) = p^{α(s)}`, `ω(Φ_K) = q_K` (PadicHodgeTheory §5.3) | holds |
| 7.4 components | `L_0 ⊗ E' = ∏ E'`, `φ` cyclic on factors | `φ ⊗ 1` is `E'`-linear, bijective, commutes with `r_D(w)`: conjugates component `i` to `i+1` | §5.3 takes one component | holds |
| 7.4 (d) | `diag(1,1,2)`, `diag(1,2,2)` | same killing polynomials, multiples of `(X−1)(X−2)` | non-conjugate operators: "determines neither" is right | holds |
| 7.5 (a)–(c) with 4.2 (a) | `K = ℚ_p`: `ℤ_p`, `ℤ_p(1)`, `ℤ_p(−1)`, `ℤ_p(2)`; `[K:ℚ_p] = 2`: `ℤ_p(1)` | 4.2 (a): `1 + n·#{u<0}` = `1, 2, 1, 2; 3` | `rk T − h⁰ + h¹_f` = `1−1+1, 1+1, 1+0, 1+1; 1+2` (PadicHodgeRegulators §1.8) | holds |
| 7.6 (b), (c) | `ℚ_p`, `π = −p` and `π = p`; `ℚ_p(√p)` | `π = −p`: `w = −1`, `A = 1`, `E = z + p`; `π = p`: `A = −1`; `√p`: `A(π) = −1 = −p/π²` | `E(u) = u+p`, `u−p`, `u²−p`; image of `E` has tilt valuation `e·(1/e) = 1 = v(ξ)` | holds; proviso `π = −p` needed |
| 3.5, in standard terms | `x = b₂/b₁` fixed | `φ(x) ∈ Frac(B_cris)^{G_K} = K_0`, so `b₂ = σ⁻¹(a)b₁` | PadicHodgeTheory §0.5 states `Frac(B_cris)^{G_K} = K_0` | holds |
| 4.2, in standard terms | all weights negative; `ℚ_p(−a)`, `a ≥ 0` | jumps positive: `D_dR = Fil¹`, `H⁰ = 0`, so `H¹_f = 0` | PadicHodgeRegulators §1.8 (i), (iv): unramified line; `0` for `r ≤ −1` | holds |
| 4.4, in standard terms | unramified `ν`, period `y ∈ Ŵ(𝔽̄_p)[1/p] ⊗ E` | `r_D(s)(y ⊗ e) = sφ^m(y) ⊗ ν(s)e = ν(s)·y ⊗ e` | PadicHodgeTheory §5.4: parameter `η₀∣_W` at `h = 0` | holds |
| 5.6, in standard terms | `O` a DVR finite free over `ℤ_p` | integrally closed, so the full ring of integers of `Frac(O)` | jumps in `[−a, a]` ⇔ weights in `[−a, a]` | holds |
| 6.2, 6.4, in standard terms | jumps `[0, h]`; place away from `ℓ` | weights `[−h, 0]`; unramified, `P(r(s)) = 0` | LocalGaloisDeformationRings §6.11 (unramified `K`, no converse); GaloisRepresentationsOfUnitaryEigenforms §1.3 at this head | holds |
| Seeded, changed or new: 1.5, 2.1, 3.3, 4.1, 4.4, 4.5, 6.2, 7.1 | cited sections opened on main | each new paragraph cites roadmap sections only | all resolve and state what is cited, except the pointer of C04 | holds; C04 |
| Seeded, untouched: 1.4, 2.2, 4.3, 5.1, 5.2, 5.7, 6.1 | read as context where Layer 7 uses them (1.4 (c), 6.1 not used) | the change neither alters nor contradicts them | — | outside this review |
| `Suggested.lean` | elaboration at the pins | no declaration, no message | docstring omits Layer 7 | C02 |
| Merge base against head | 6 layers, 31 deleted lines | all 6 kept with ids and titles; every deleted line is a reworded remark | 1 layer, 7 headings added | holds |

- Cross-roadmap citations resolved on main: PadicHodgeTheory §§0.1, 0.3, 0.5, 3.1, 3.2, 3.3, 3.5, 5.3, 5.4; PadicPeriodRings §§1.1, 1.2, 1.5, 3, 4.1, 4.2, 4.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.16, R07.P7.1, R07.P7.2; PadicHodgeRegulators §§1.1, 1.5, 1.7, 1.8; SelmerIwasawaCohomology §4.9; ArithmeticGaloisRepresentations §1.5; LocalGaloisDeformationRings §6.11; and GaloisRepresentationsOfUnitaryEigenforms §1.3 at this head: 30 sections in 8 roadmaps.
- Source locators: the changed text carries none; Caruso (2019), arXiv v1, opened at Theorem 4.3.6 (p. 54), the following paragraph (p. 55), Definition 3.2.3 and the diagram of p. 29.
- Library declarations: none newly cited by the change beyond `BDeRhamPlus` and `BDeRham`, which PadicPeriodRings §§1.5 and 4.1 identify as stated; no Lean declaration is added.
- Automatic checks: all passed on this head. Direction check output: `depcheck: 45 roadmaps, 392 edges, 0 problem(s)`; no `*Needs:*` line of Layers 1–6 names Layer 7.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; the file has no declaration, so there is no signature to compare with `#check @`.
- Record: merge base and head compared layer by layer and deleted line by deleted line; nothing removed or renumbered.
- Outside the folder: the pull request changes only the other 21 roadmap folders of the family that it names.
- Earlier review of this head: no finding to repair; its three small corrections and its format note stand unrepaired (the head is unchanged) and are C02, C03, C05 and N01 here; its question on a literature locator for 7.1–7.2 is answered by C01.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts, SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory (all seven are on main at the copy read). Shared objects: Colmez's `A_max`, `B_max` — owner PadicHodgeTheory §0.5, cited by 7.1 (the older ownership bullet is C05); Fontaine's `A_cris`, `B_cris`, `D_cris`, `B_dR` — owner PadicPeriodRings §§1.5, 3, 4.1–4.3, cited; `Z_f(T)` and its comparison with `H¹_f` — owner this roadmap (3.1, 4.1, 7.5), cited by SelmerBoundsForAnticyclotomicTwists. On main `B_max` occurs only in PadicHodgeTheory §0.5 and this family, and no roadmap on main or in the open pull requests whose files were given states the comparisons of Layer 7.

Source independence: changed passages only. The 8,486 added words compared with 1 source (Caruso 2019, arXiv v1): 0 shared 7-word sequences; six further passages (7.1 route, 7.3 (b), 7.4 preamble, 7.5 (b), 7.6 route, the paragraph of 3.7) set beside the supplier sections they cite, none shared. Largest share of the README's attributions: Fontaine's three 1994 papers, 13 of 44 Origin lines, not opened; Layer 7 cites no literature. Contents compared with Caruso (four chapters): independent; Layer 7's sections follow this roadmap's own Layers 1, 3, 3, 3, 4, 2.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` recipe (Astérisque 223, 1994), Colmez's `B_max` (1998; the equivalence is Caruso 2019, Thm 4.3.6), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006). Rests on the README's References and on Caruso's text.

## Not verifiable

- Colmez (1998), Fontaine (1994, three papers), Berger (2004), Liu (2007): not opened; the changed text attributes no statement to them beyond their subject.
- The numbering of the published version of Caruso's notes: only the arXiv version was read.

## Source issues

- none

## For the human reviewers

- Not tested: Fontaine's three Astérisque 223 papers carry the largest share of the README's attributions (13 of 44 Origin lines) and were not opened; the changed passages cite no literature and were compared with Caruso (2019) only.
