# Review of CrystallineRepresentationsAndKisinModules (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 604 changed lines since `30bd232`. The new Layer 7 and the eighteen "In standard terms" paragraphs were checked statement by statement against the cited sections of PadicPeriodRings, PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, ArithmeticGaloisRepresentations and GaloisRepresentationsOfUnitaryEigenforms, and on computed cases (`p = 2`, ramified `K`, `ℚ_p(±1)`, the ranks of `Z_f(T)`). The comparisons, the sign conventions for jumps and weights, and the Weil–Deligne normalisation are all correct, and every layer, item and statement of the merge-base README is kept. Accepted, with three small corrections (the Lean docstring does not mention Layer 7, the description does not name the suppliers this roadmap gains, and one untouched ownership bullet now reads as a second owner) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The module docstring of `Suggested.lean` still lists only the route's results, not the comparisons of Layer 7

The revised overview now leads with Layer 7 (README lines 27–38). The docstring is meant to name every headline that cannot be stated at the pins and say what it lacks, but it still stops at 1.5 (c), 2.4 (b), 4.2 (a), 5.4–5.8, 6.2 (c) and 6.4. A reader of the Lean file therefore cannot tell that the comparisons were considered. If 7.2 (b), 7.4 (c) and 7.5 (a) count as headline statements, one bullet would cover them: they need Fontaine's `B_cris`, Colmez's `B_max` with Frobenius and Galois action, and `D_pst`, none of which exists at the pins. If they are not meant as headlines, no change is needed.

## C02 — The description does not say that this roadmap gains five supplier roadmaps

Layer 7's *Needs:* lines name five roadmaps that no *Needs:* line at the merge base named:
- PadicHodgeTheory §§0.1, 0.3, 0.5, 3.3, 3.5, 5.3;
- FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.P7.1, R07.P7.2;
- SelmerIwasawaCohomology §4.9;
- PadicHodgeRegulators §§1.1, 1.5;
- ArithmeticGaloisRepresentations §1.5.

They also add PadicPeriodRings §§1.5, 3, 4.1–4.3. All of these are on main, and the direction check is clean. The description says only that each proof route rests on "the general roadmaps that own the standard object". One sentence under "What changes" would make the new edges visible, for example: "In CrystallineRepresentationsAndKisinModules, Layer 7 adds PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, SelmerIwasawaCohomology, PadicHodgeRegulators and ArithmeticGaloisRepresentations as suppliers, all on main."

## C03 — Untouched text: README, Scope and ownership, "Owned here", first bullet

The bullet lists `A_inf`, `A_max`, `B⁺`, `B_max`, `B_dR⁺` and `B_dR` as owned here. The new 7.1 (a), (b) and (d), however, identify Layer 1's `A_max`, `B⁺` and `B_max` with the rings of PadicHodgeTheory §0.5, and its `B_dR⁺` and `B_dR` with Mathlib's `BDeRhamPlus` and `BDeRham` (brought in through PadicPeriodRings §1.5). Read next to Layer 7, the bullet gives these rings a second owner. A separate edit could say that Layer 1 owns these presentations of the rings and the properties the route proves of them (1.4–1.6), while the rings themselves are those of PadicHodgeTheory §0.5 and Mathlib.

## N01 — The notation table (line 96) gives `ι` as the inclusion `B_cris → B_max`, but `ι` is also a finite index set (1.6 (b), 3.3 (a), 3.5 (a), 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` (6.4). Adding "(Layer 7)" to that row would remove the clash.

## Questions for the author

- 7.1 and 7.2 are labelled "this roadmap's own formulation" and cite no literature. The introduction at the merge base, by contrast, said that the agreement of the `B_max` and `B_cris` definitions of "crystalline" is published. Do you intend to cite the published statement (Colmez 1998, where `B_max` is introduced, or Fontaine 1994) with a locator? I could not open Colmez's paper legally, so I could not check where, or whether, it states `φ(B_max⁺) ⊆ B_cris⁺ ⊆ B_max⁺` and `D_max(V) = D_cris(V)`.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Standard side (computed) | Result |
|---|---|---|---|---|
| 7.1 (a) `A_max` of 1.3 = PadicHodgeTheory's | `p·f = (pX−ξ)h`; `p = 2` | `ξh ≡ 0` in the domain `O♭[X]`, so `p ∣ h`; quotient `p`-torsion-free | isomorphic onto `A_inf[ξ/p]` after inverting `p` | holds |
| 7.1 (b) `B_dR⁺` = `BDeRhamPlus` | Mathlib definition at the pin; `n = 1, 2` | graded pieces `ξ^i A_inf[1/p]/ξ^{i+1} ≅ ℂ_p ≅ ξ^iB⁺/ξ^{i+1}B⁺` through `θ` | `BDeRhamPlus` is the `ker θ`-adic completion of `A_inf[1/p]` | holds |
| 7.1 (c) `φ(A_max) ⊆ A_cris ⊆ A_max` | `p = 2, 3`, `n = p` | `p^n/n!`: `4/2 = 2`, `27/6 = 9/2`, both in `ℤ_p` | `ξ²/2 = γ_2(ξ)`, `ξ³/3 = 2γ_3(ξ)`; `φ(ξ) ∈ (p, ξ^p)` (PadicPeriodRings §4.1) | holds |
| 7.1 (d) `t = c·log[ε]` | `p` odd | `t` = unit times `pμ` in `A_max` | `log[ε]/μ ≡ 1 mod pA_max`, so `c ∈ pℤ_p^×` | holds |
| 7.1 (e) `φ` injective on `B⁺` | `p = 2` | `τ^{p−1} ≡ ξ mod p`; at `p = 2`, `ξ − τ = 2` exactly | all powers of `τ` divide `y`; last clause of 1.4 (c) gives `y = 0` | holds |
| 7.1 (f) `B_max^{G_K} = K_0` | `K = ℚ_p(√p)`; `K = ℚ_{p²}` | injective `σ`-semilinear map into `K_0`: dimension at most 1 | invariants `ℚ_p`, resp. `ℚ_{p²}`; the wrong variant "`= K`" fails for ramified `K` | holds |
| 7.1 (g) fundamental sequence | `a = 0` against `a ≠ 0` | 1.5 (c), `a = 0`: onto `B_dR/B_dR⁺`; second clause: kernel `ℚ_p` | PadicPeriodRings §4.3 sequence; the `a ≠ 0` part correctly excluded | holds |
| 7.2 (a), (b) `D_max = D_cris` | `ℚ_p(1)`; ramified quadratic `η`, `p` odd | `D_max(ℚ_p(1)) = K_0·t^{−1}⊗e`, dimension 1; `D_max(η) = 0` | `D_cris(ℚ_p(1))` dimension 1 (PadicPeriodRings §4.2 Check); `D_cris(η) = 0` | holds |
| 7.2 (c) | `η` over its kernel field `L` | `D_pcris = ι(D_cris,L(η))`, dimension 1 | crystalline over `L`, not over `K` (PadicHodgeTheory §3.5 Check) | holds |
| 7.2 (e) automatic continuity | `Γ = G_K × ℤ`, unipotent `ρ` through `ℤ` | `(1, 1)` is near `1` and acts as `1 ⊗ ρ ≠ 1`: not potentially crystalline | consistent with "acts through `j`" | holds |
| 7.2 (f) `ℚ̄_p` coefficients | a `B_max`-span `S ⊂ B_max ⊗ V` | `S ⊗_E ℚ̄_p = B_max ⊗ W` exactly when `S = B_max ⊗ V` | `ℚ̄_p` faithfully flat over `E`; ArithmeticGaloisRepresentations §1.5 descent | holds |
| 7.3 (a), (b) jumps against weights | `ℤ_p(1)`, `ℤ_p(−1)` | `W(u)^{G_L} ≠ 0` only for `u = −1`, resp. `u = +1` | weights `+1`, `−1`; `gr^{−1}D_dR(ℚ_p(1)) ≠ 0`; FFG `HT(χ_p) = +1` | holds |
| 7.3 (b) labels | `E` containing the Galois closure of `K` | `γ`-part of `ℂ_p ⊗ V` is `⊕_q ℂ_p(−q) ⊗ gr^q e_τD_dR` with `γ∘τ` the inclusion | FFG §R07.P7.2 label `ι^{−1}|_K`; §R07.P7.1 weight `−i` at `gr^i` | holds |
| 7.4 (b), (c) | `ℚ_p(1)`, `K = ℚ_p`, `α(s) = −m` | `β_{s,m}(t^{−1}⊗e) = p^{−m}·t^{−1}⊗e` | `r_D(s) = p^{α(s)} = ω(s)`, `ω(Φ_K) = q_K` (PadicHodgeTheory §5.3) | holds |
| 7.4, `K_0^nr`-linearity | `c ∈ K_0^nr` | `s(φ^m c) = σ^{α(s)+m}(c) = c` | §5.3: the two semilinearities cancel | holds |
| 7.4 (d) | `diag(1,1,2)`, `diag(1,2,2)` | both killed exactly by the multiples of `(X−1)(X−2)` | different Weil–Deligne representations, so "determines neither" is right | holds |
| 7.5 (b) with 4.2 (a) | `K = ℚ_p`: `ℤ_p`, `ℤ_p(1)`, `ℤ_p(−1)`, `ℤ_p(2)`; `[K:ℚ_p] = 2`: `ℤ_p(1)` | 4.2 (a) ranks `1, 2, 1, 2; 3` | `rk T − h⁰ + h¹_f`: `1−1+1, 1+1, 1+0, 1+1; 1+2` (PadicHodgeRegulators §1.8) | holds |
| 7.5 (c) | `ℚ_p(1)`, `ℚ_p(−1)` | negative jumps `1`, `0` | `dim_K D_dR/Fil⁰ = 1, 0` | holds |
| 7.6 (b) | `ℚ_p` with `π = −p`; `ℚ_p(√p)`; `ℚ_p(ζ_p)` | `A = 1, c = 1`; `A = −1, c = −1`; `c ≡ −w` a unit | `E = u+p`; `E = u²−p`, `A(π) = −1 = −p/π²`; `e = p−1` | holds |
| 7.6 (c) unramified clause | `K` unramified, `π = p` against `π = −p` | `π = p`: `E = −z+p`, Kummer but not unramified; `π = −p`: `E = z+p` | the stated proviso `π = −p` is needed | holds |
| 3.7 (c), in standard terms | `ℚ_p(−d)` | `β_{s,m}(σ) = p^{md}·β_{s,m}(ρ)` | `ω^{−d}(s) = p^{−α(s)d} = p^{md}` | holds |
| 4.4 (c), in standard terms | unramified `ν` | `β_{s,k}` is multiplication by `ν(s)` | `r_D(s)(y⊗e) = σ^{α(s)+m}(y)⊗ν(s)e = ν(s)·(y⊗e)`; §5.4 `η_0|_W` | holds |
| 6.2, 6.4, in standard terms | jumps `[0, h]`; `A ∤ ℓ` | jumps `[0, h]`; away from `ℓ` good means unramified | weights `[−h, 0]`; GaloisRepresentationsOfUnitaryEigenforms §1.3 has the same clauses | holds |
| Seeded, changed: 1.3, 2.1, 3.7, 4.1, 5.6, 6.4 | cited sections opened | PadicHodgeTheory §§0.5, 5.3; PadicHodgeRegulators §1.1; FFG §R07.4.2; GaloisRepresentationsOfUnitaryEigenforms §1.3 | each states what is cited: `B_max⁺[1/t]`, the recipe, `H¹_f` functoriality, Kisin modules, good and kills | holds |
| Seeded, new: 7.2, 7.4, 7.6 | cited sections opened | PadicPeriodRings §§1.1, 4.1–4.3; ArithmeticGaloisRepresentations §1.5; PadicHodgeTheory §5.3; FFG §R07.4.1 | `B_cris^{G_K} = K_0`, regularity, `ker N = B_cris`, descent, the recipe, `u ↦ [π̃]` with `θ(u) = π` | holds |
| Seeded, untouched: 1.2, 2.5, 4.3, 5.1, 5.3, 5.9 | untouched and not affected | outside this review of the change | — | not reviewed |
| `Suggested.lean` | elaboration at the pins | no declarations; no messages | docstring headlines omit Layer 7 | C01 |
| Merge base against head | 6 layers | 6 kept with ids and titles; 1 added | 31 deleted lines, all reworded prose | holds |

- Cross-roadmap citations resolved: 28 sections in 8 roadmaps, on main and, for GaloisRepresentationsOfUnitaryEigenforms, at this head; each states what the new text cites.
- Library declarations opened at the pin: `BDeRhamPlus` (Mathlib/RingTheory/Perfectoid/BDeRham.lean:75), `BDeRham` (:88), `fontaineThetaInvertP` (:62), `WittVector.fontaineTheta` (Mathlib/RingTheory/Perfectoid/FontaineTheta.lean:166).
- Source locators: the changed text carries none; Brinon–Conrad (2009), from an author's page, opened for its contents and for wording.
- Automatic checks: all passed on this head. Direction check: `depcheck: 45 roadmaps, 392 edges, 0 problem(s)`. No *Needs:* line of Layers 1–6 cites Layer 7.
- Elaboration: `lake env lean` on `Suggested.lean` exit 0, no messages; the file has no declarations, so there was no `#check @` signature to compare.
- Record: merge base and head compared layer by layer; no layer, item, Check or statement removed or renumbered; no id dropped that other roadmaps cite.
- Outside the folder: only the other 21 roadmap folders this pull request names are changed.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts (open, at their head), SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory. The shared objects and their owners are:
- Colmez's `A_max` and `B_max`: owned by PadicHodgeTheory §0.5; Layer 1's construction predates this change (C03).
- Fontaine's `A_cris`, `B_cris` and `D_cris`: owned by PadicPeriodRings §§3–4.3 and cited here.
- `Z_f(T)` and its comparison with `H¹_f`: owned here (4.1, 7.5); SelmerBoundsForAnticyclotomicTwists cites it.

The comparisons of Layer 7 themselves are stated by no roadmap on main or in the open pull requests read. A search for `B_max` on main finds only PadicHodgeTheory §0.5 and this family.

Source independence: changed passages only. All 8,489 added words (Layer 7 and the eighteen "In standard terms" paragraphs) were compared with 1 source, Brinon–Conrad (2009): 3 shared 7-word sequences, all stock phrases ("continuous for the p-adic topology of"). The largest share of the README's attributions is Brinon–Conrad, 8 of 52 works named in Origin lines; Layer 7 cites no literature. Contents compared with Brinon–Conrad: independent. Layer 7's six sections follow this roadmap's own Layers 1, 3, 3, 3, 4, 2, not a run of chapters.

Research link: Layer 7 identifies the route's objects with standard ones: `B_max`-crystalline representations with Fontaine's (1994); the linear Frobenius with Fontaine's Weil–Deligne recipe (Astérisque 223, Exp. VIII); `Z_f(T)` with the Bloch–Kato `H¹_f` (Bloch–Kato 1990); Kummer charts with the Breuil–Kisin embedding (Kisin 2006). Rests on the README's overview and References.

## Not verifiable

- Colmez 1998 (Ann. of Math. 148): only the publisher's landing page was found, no legal copy, so the literature attribution of 7.1 (c)–(d) and 7.2 (a)–(b) is unchecked (question above).
- Berger (2004) and Liu (2007), named in the new paragraph of 6.2: not opened; the sentence attributes to them no claim beyond their subject.

## Source issues

- none

## For the human reviewers

- none
