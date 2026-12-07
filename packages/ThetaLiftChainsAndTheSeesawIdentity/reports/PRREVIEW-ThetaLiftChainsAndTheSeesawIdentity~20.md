# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `c5393aa`. The folder's text is the same as at the head the previous review read (`8ccf5b3`), so this round recomputed the changed passages (the Bessel-period reading of the Poincaré map in 2.19, the origin and supplier of 3.18, the remark under 3.20, and 4.1 (b), (c) with their *Needs*) and resolved every supplier section they cite again as those suppliers stand at this head and on `main`. Accepted, with no finding: the character identity `ψ_U(u) = ψ(c_Y ȷ·b(u))`, the last pair of the chain and the splitting characters of 4.1 (b) all come out as written. One small correction (the description still says nothing about this folder) and three format notes remain, none blocking; the human reviewers decide on the title's "seesaw identity" and on the scope of the main source.

## C01 — The description does not mention this roadmap's change

A reader of the description cannot tell that this folder changed, or how. The description names DeterminantsOfThetaLiftChains, CompositeThetaLiftsAndShortForms and most other roadmaps of the family, but ThetaLiftChainsAndTheSeesawIdentity appears in none of its tables, lists or paragraphs. The change to this folder:

- gives 2.19 an *In standard terms* reading of the Poincaré map as a global Bessel period (GanGrossPrasadUnitaryGroups §§1.2, 4.1), with no new dependency;
- adds WeilRepresentationsOnBanachSpacesOfData §7.3 to the *Needs* of 3.18;
- adds a remark under 3.20 on why the transfer of periods of SeesawForThetaChains §§6.2a–6.2d does not give 3.20;
- retitles 4.1 (b) from "The degenerate seesaw" to "Adjointness" under the same letter and derives it as an instance of MetaplecticAutomorphicForms §6.15 through Schwartz–Bruhat functions (new supplier sections §5.1, §5.6 of that roadmap and §§8.7, 10.6 of WeilRepresentationsOnBanachSpacesOfData);
- adds the last pair of the chain to 4.1 (c).

The smallest repair: add "ThetaLiftChainsAndTheSeesawIdentity 4.1 (b), (c)" to the list that begins "In the other roadmaps the heavier derivations are written out, in the comparison layers", and one sentence each for 2.19 and for the retitling of 4.1 (b).

## N01 — The introduction to Layer 4 does not list what Layer 4 now rests on

The introduction (lines 1817–1824) names AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.4, 10.7, 10.9 and HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9. 4.1 (b) now also uses WeilRepresentationsOnBanachSpacesOfData §10.6 and MetaplecticAutomorphicForms §§5.1, 5.6. The list could add these three.

## N02 — Untouched text: README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 and is also cited in 4.1 (c) (line 1948). Li (1990) is listed for 2.3 and 2.17 and is also cited in the Conventions (line 219), 2.4 (line 690) and 2.15 (line 1064).

## N03 — In the new paragraph of 2.19 (lines 1225–1228), two identifications are left to the reader

GanGrossPrasadUnitaryGroups §1.2 embeds `H = N ⋊ U(W)` in `U(V) × U(W)` by `(u, g) ↦ (u·i(g), g)`, so `R_0` is the image of `H` under the first projection, and "`r = ϱ`" is that section's `r` (the number of hyperbolic planes), not this roadmap's rank `r` of the Conventions. "`R_0` is the image in `U(Y_0)` of the Bessel subgroup `H`" and "with `r = ϱ` there" would say both.

## Previous findings

The previous review (at `8ccf5b3`) had no finding, one small correction and three format notes. The folder is unchanged since that head, and so is the description.

- C01 (the description does not mention this folder): not repaired; written again above as C01.
- N01 (Layer 4 introduction): not repaired; written again above as N01.
- N02 (References): not repaired; untouched text, written again above as N02.
- N03 (wording of the 2.19 paragraph): not repaired; written again above as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.19: `R_0` is `N ⋊ U(X_0)` for the flag `v_j = e_{j−1}`, `L = ⟨z⟩` | general `ϱ`; `ϱ = 0` | grade of `e_a` is `2ϱ − 2a`; `g e_k = e_k +` higher for `k ≤ ϱ`; no `X`-entry in `g e_ϱ`; induced action on `X ⊕ ⟨z⟩` fixes `z`. `ϱ = 0`: `g z = z`, `R_0 = U(X_0)` | agrees | N03 (wording) |
| 2.19: pairing of the frame | `v_j = e_{j−1}`, `v_j^* = e_{2ϱ+1−j}` | `(j−1) + (2ϱ+1−j) = 2ϱ = s − 1`, so the Gram entry is `1`; `e_ϱ` has norm `−N ∈ F^×` | agrees | none |
| 2.19: `b(u) = Σ_{b=1}^{ϱ} u_{b−1,b}` | `h` linear in the first slot | `h(u e_j, e_{2ϱ+1−j})` is the coefficient of `e_{j−1}` in `u e_j`; last term the coefficient of `e_{ϱ−1}` in `u z` | agrees | none |
| 2.19: `ψ_U(u) = ψ(c_Y ȷ·b(u))` | general `ϱ`, `β_b = u_{b−1,b}` | shift factors: `c` off grade `0`, `−Nc` at `e_ϱ`, no grade `1` (odd `s`). Unitarity: `u_{ϱ,ϱ+1} = β̄_ϱ/N`, `u_{a,a+1} = −β̄_{2ϱ−a}` (`a > ϱ`). `tr(𝔢u) = c(β − β̄)`; `½ȷc(β − β̄) = ½(w + w̄)`, `w = ȷcβ`; `Tr_{E/ℚ}` of it equals `Tr_{E/ℚ}(w)` | agrees | none |
| same | `ϱ = 0` | `N = 1`, `b = 0`, `𝔢 = 0`: both sides `1` | agrees | none |
| 2.19: `⟨y, 𝒫φ⟩` is the period of GanGrossPrasadUnitaryGroups §4.1 for `x ↦ ψ(−c_Y ȷ x)` | `P(f) = ∫_{[H]} f(h)ν(h)⁻¹`, `f(h, a) = conj y(hg)·t(φ)(a)` | `ν(u)⁻¹ = ψ(c_Y ȷ b(u)) = ψ_U(u)`; `f(u·a, a)·ν⁻¹ = 𝒲_φ(ua)·conj y(uag)`; `c_Y ȷ ≠ 0`, so the character is nontrivial | agrees up to Haar measure | none |
| 3.18 origin: (a) is WeilRepresentations §7.3 (c) | `e = l_Y(j)`, `ε′ = conj l_Y(j+1)` | §7.3 (c): `∫_{[T]} z·L_φy = ∫_{[S]} y·L^t_φz` for an arrow both ways; ShortProof `integral_mul_liftY` rewrites by `IsArrow.integral_mul_formLift_swap`; index `[K°:J]` on both sides | agrees | none |
| 3.20 remark on SeesawForThetaChains §§6.2a–6.2d | §6.2b on `main` | `♭_BF(ω(1, h)Ψ)` is a Schwartz function for `(V_A ⊥ ⟨ζ⟩, W₀)`, one for each `h`, integrated over `R_J(𝔸)\U(W)(𝔸)`; no finite-combination statement | agrees | none |
| 3.20 remark on CompositeThetaLifts §4.9 (d), §5.4 (b), (c) | at this head | 4.9 (d): "every chain datum `Ψ` for `ϑ`"; 5.4 (b): weak chain datum; 5.4 (c): chain datum | agrees | none |
| 4.1 route (b): convergence on `[U(Y_j)] × [U(Y_{j+1})]` | §6.4 (d), `c = id`, `w = 1` | `ht(c(z)) = ht(z) ≤ 1·ht(z)`; `w = 1` is moderate; `f`, `z` rapidly decreasing by 2.15 (a) | agrees | none |
| 4.1 route (b): splitting characters | characters of 2.15 are the rank twists `A`, `B` | §10.7 (b): `χ = A_{|n|}`, `B_{|n′|}`; §6.1: `a_k(x) = a(x/x̄)υ(x)^{−k}`; so `A(x/x̄)υ(x)^{−rank Y_j}`, `B(x/x̄)υ(x)^{−rank Y_{j+1}}` | agrees | none |
| 4.1 route (b): `θ(ω(g,h)Φ_j^ϑ) = 𝔠·θ(g,h;φ_j)`, `|𝔠| = 1` | §§10.4 (b), 10.6 (b), 10.7 (e) | 10.4 (b) covers `v_P ⊗` data modulo `𝔪`; 10.6 (b): `|𝔠_𝒳| = 1`; 10.7 (e) needs nonempty `n`, `n′`: ranks positive | agrees | none |
| 4.1 route (b): conjugates in §5.6 | MetaplecticAutomorphicForms §5.6 | `θ_φ(f)(g) = ∫ θ(g,h;φ)·conj f(h) dh`; so `∫∫ θ·f·z` pairs lifts of `conj f`, `conj z` | agrees | none |
| 4.1 (b): the pair with members exchanged is a seesaw pair | `G₁ = H₂ = U(Y_j)`, `G₂ = H₁ = U(Y_{j+1})` | `G₂ ⊂ H₁` and `G₁ ⊂ H₂` with equality; one representation, so the two agree on `G₁ × G₂` | agrees | none |
| 4.1 (c): last pair is `i = ϱ` with strings `1, 0, 0` | `m = 2ϱ + 2`; `m = 2`, `m = 4` | `2i + 2 = m` gives `i = ϱ`; string of `Y_k` has `m − 1 − k` vectors: `1, 0, 0`. `m = 2`: the only pair | agrees | none |
| 4.1 (c): Bessel subgroup of `Y_{m−2}` | `s = 1` | `e_0` has grade `0`; `g` agrees with `1` in the whole column of `e_0`, so `g z = z` and `g ∈ inc_X(U(X_{m−2}))` | agrees | none |
| 4.1 route (c): constant term is the theta value | §8.7 (b), all grades `0` | no entry with `d(b) − grade(a) > 0`; truncation `0`; mean of a constant is `θ(ϱ(w)f)` | agrees | none |
| Headline 3.20, size `M^{3fmn_m²}` | `B_M = M^{f n_m²}`, `m = 2ϱ + 2` | `B_M^{2m}·B_M^{2ϱ+2} = B_M^{3m} = M^{3fmn_m²}` | agrees | none |
| Description against this folder | the folder's diff since `c5393aa` | 2.19, 3.18, 3.20 and 4.1 changed; the description names none | omission | C01 |

- Folder: 102 lines changed since `c5393aa` (73 insertions, 29 deletions), README only; no heading or layer removed, retitled or added; no Lean declaration added or removed. No change in the folder since `8ccf5b3`.
- Source locators checked in [ShortProof]: the six pointer declarations of 3.18 and 3.20 (`transposedLiftY_apply`, `integral_mul_liftY`, `hasLevel_transposedLiftY`, `integral_mul_liftY_poincareAt`, `exists_integral_mul_lowerChainUpTo_eq_cutSum`, `seesaw_identity`), all found in `New/UpperBound/Seesaw/SeesawIdentity.lean`; the first three read in full (that file, lines 175–262).
- Cross-roadmap citations resolved: 21 sections that the changed text cites: GanGrossPrasadUnitaryGroups Conventions, §§1.1, 1.2, 4.1 (`main`); WeilRepresentationsOnBanachSpacesOfData §§6.1, 6.4, 6.15, 7.3, 8.1, 8.6, 8.7, 10.4, 10.6, 10.7 (this head; unchanged since `8ccf5b3`); MetaplecticAutomorphicForms §§5.1, 5.6, 6.15 (`main`); SeesawForThetaChains §§6.2a–6.2d, 6.3 (a) (`main`); CompositeThetaLiftsAndShortForms §4.9 (d), §5.4 (b), (c) (this head).
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged, so no one-tactic probe and no `#check` comparison applied.
- Files changed outside the folder: only the family's own folders and the family index under `TauCetiRoadmap/ShortGRH/`; the diff against `main` outside the family is empty. The family index entry for this roadmap reads as the roadmap does (kernels, source and target forms, chains of lifts, the chain identity).
- Dependency check: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no message.
- Downstream use: not run (review of the change); the change adds no target and alters no stated result.

Overlap check: read SeesawForThetaChains, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities (as cited sections on `main`), WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, CompositeThetaLiftsAndShortForms; the change adds no owned object. Bessel subgroups and periods: GanGrossPrasadUnitaryGroups. Theta kernel, global theta lift, seesaw identity: MetaplecticAutomorphicForms. Transfer of Bessel and Fourier–Jacobi periods: SeesawForThetaChains. Ownership against the open revision of SeesawForThetaChains was not checked at its head (no checkout given); no id this README cites is dropped by an open pull request.

Source independence: changed passages only. 2 passages compared with 1 source ([ShortProof]): the origin sentence of 3.18 against the docstrings of `integral_mul_liftY` and `hasLevel_transposedLiftY` (ShortProof `SeesawIdentity.lean` lines 201–204, 252–254), and the remark under 3.20 against that file's paragraph on the literature (lines 39–47); none shared beyond three consecutive words. The 2.19 paragraph and 4.1 (b), (c) are derivations from supplier roadmaps and follow no source text. Largest share of the README's locators: [ShortProof]. No layer added, removed or reordered, so the arrangement was not compared.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 relates it to the seesaw identity (MetaplecticAutomorphicForms §6.15), Gan–Gross–Prasad Bessel periods, Wang (2025) Theorem 4.5, Li (1990) and Godement (1958). Rests on the README's summary and References and [ShortProof]'s README.

## Not verifiable

- The pointer file of 2.19, `New/UpperBound/Objects/PoincareMap.lean`, was not found in the sources cache and was not reread; its declarations `poincareAt` and `integral_mul_poincareAt` are used in `SeesawIdentity.lean` (lines 362–417).
- Wang (2025), Theorem 4.5, named in a sentence of 4.1 (c) that the change rewords around it: the text is not in the sources cache; the citation itself is untouched (it stands in 3.13 on `main`).
- The seeded targets 1.3, 1.6, 2.1, 2.6, 2.9, 2.10, 2.12, 3.4, 3.8, 3.11, 3.13, 3.14, 3.15 and 3.19 are in untouched text; of these only 3.8, 3.13 and 3.14 are cited by the changed text, and they were read for what 4.1 (c) uses (the join, the plane of 3.8 (b), the double theta integral), not against their source files.

## Source issues

- none

## For the human reviewers

- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4), while the text calls 3.20 the chain identity and says it is not the literature's seesaw identity (lines 1795–1798).
- Scope: the main source [ShortProof] is an unpublished Lean repository (Apache 2.0) that credits the proof to Levent Alpöge; no refereed source states 3.20.
- Not tested: the wording of the 2.19 pointer file `PoincareMap.lean` of [ShortProof] could not be compared (the file is not in the sources cache).
