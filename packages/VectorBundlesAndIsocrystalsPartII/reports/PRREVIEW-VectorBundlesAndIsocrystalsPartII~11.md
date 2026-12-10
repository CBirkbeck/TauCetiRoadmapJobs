# Review of VectorBundlesAndIsocrystalsPartII (pull request #5289 at 95512ee)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `e63e000`. Checked: the new §2.15 (finite-length exhaustion of period Pairs, the density test for natural maps from a Pair to a Hausdorff target, the vanishing of all such maps into `B_dR⁺` and `B_dR`) with its route and three Checks; the citations of the parent's new *Bounded period targets of BC maps* that replace the declared gap in §§6.1 and 6.4, the Layer 2 and Layer 6 Dependencies and the supplier contracts; the new downstream line; and §6.6 of the sample, which rests on the changed §6.1. Every cited section exists and states what is used, and the CN25 locators say what the text attributes to them. There is no finding. One small correction (the Summary still says the parent has yet to supply the bounded-target statement) and one format note remain from the previous review, neither blocking. Nothing is left for a human to decide.

## C01 — The Summary still says the parent has yet to supply the bounded-target statement that this change now cites from it

A reader of the overview is sent looking for a supplier gap that no longer exists. The last sentence of the third-direction paragraph (line 11) reads "This direction needs a statement the parent must still provide: every VS map `W → B_dR` lands in `t^(−N)B_dR⁺` for a single `N`." At this head §6.1 (line 1044), §6.4 (line 1093) and the supplier contracts (line 1217) cite VectorBundlesAndIsocrystals, Layer 5, *Bounded period targets of BC maps*, and that unit (added by this pull request under *Countable limits and bounded period targets*) states exactly this, with one `N` for every sympathetic `Λ`. A wording that would be right: "This direction rests on the parent's statement that every VS map `W → B_dR` lands in `t^(−N)B_dR⁺` for a single `N`."

## N01 — The new locator in §2.15 is written "Theorem 9.8 proof, p.57"

In the second paragraph of §2.15 (line 502) the locator reads "(the presentation used in CN25, Theorem 9.8 proof, p.57)". The rest of the README writes "Corollary 3.18 and proof, p. 18" and "proof of Lemma 3.26, pp. 19–20"; "(the presentation used in the proof of CN25, Theorem 9.8, p. 57)" would match.

## Verified sound

The previous AI review (at `e8a2a56`) had no finding. Its small correction C01 (Summary, line 11: "This direction needs a statement the parent must still provide") is not repaired: the sentence is unchanged, and it is raised again as C01. Its format note N01 (line 502: "Theorem 9.8 proof, p.57") is not repaired either and is raised again as N01. The folder's text is the same as at that head; the statements below were computed again for this report.

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §2.15: a f.g. `N ⊆ M` has finite length and a canonical Banach topology, independent of the surjection | `m = 1`; two surjections `π, π′` onto `N`; `t^aB_m` for `a = 0, 1, m` with `m = 2` | `π = π′∘φ`, `φ` a matrix over `B_m`, continuous: topologies mutually finer. `ker(t^(m−a)) = t^aB_m`: `B₂`, `tB₂`, 0 | README: kernel `⊕ t^(a_i)B_m` closed, quotient Banach; `m = 1` gives the unique Hausdorff topology of `C^k` | Agree | none |
| §2.15 Check 1: for finite-length `M`, the union is all of `𝐌(Λ)` | `M = B_m`; a finite-length `M` with an a priori weaker topology | Induction on length via closed `M[t]` and the three-space property makes `M` Fréchet; open mapping gives the canonical topology, so `𝐍 = 𝐌` | README: `M` is the largest element of `F(M)` | Agree | none |
| §2.15 Check 2: the union of images is dense and proper | `m = 1`, `M = c₀(ℕ,C)`, `I = ℕ`; `Λ = C` | `x = (p^i e_i)`: `‖x_i‖ = p^(−i) → 0`, coordinates span an infinite-dimensional space, so `x` is outside every `c₀(I,N)`; at `Λ = C` the union is `M` | README: "dense and proper"; density from the algebraic tensor | Agree | none |
| §2.15: `g = 0` iff every `g∘ι_N = 0`, `Q` Hausdorff; Check 3 | `Q = 𝐌/D` with quotient topology, `I = ℕ` and `Λ = C` | Hausdorff: `ker g_Λ` closed and dense, so everything. `Q = 𝐌/D`: indiscrete, projection continuous, natural, nonzero at `I = ℕ` (class of `x`), zero on every `𝐍` | README Check 3; non-Hausdorff objects exist in the nonseparated heart of LocallyAnalyticDistributions §0.0 | Agree; hypothesis needed | none |
| §2.15: natural maps `𝐏 → [0 → Q]` are continuous `g_Λ : 𝐌₂(Λ) → Q(Λ)` vanishing on `𝐌₁(Λ)` | `[M → M]` identity; `[0 → 𝐌]` | Left exactness of Hom on `0 → 𝐌₁ → 𝐌₂ → 𝐏 → 0` and full faithfulness of `V ↦ [0→V]`: `{g : g∘u = 0}`; identity gives 0; `[0 → 𝐌]` gives all continuous maps | §2.8 Check: `[M → M]` represents zero | Agree | none |
| §2.15: every natural map from a Pair to `B_dR⁺` or `B_dR` is zero | `𝐏 = [0 → B_m]`; `𝐏 = [0 → c₀(ℕ,C)]`, `m = 1` | `𝐍 = ⊕ B_(m_j)(Λ)`, `t^m𝐍 = 0`; `g∘ι_N` is natural and `ℚ_p`-linear, so the parent's torsion vanishing gives 0; then density | §6.1 Check `h(B_m) = 0`; CN25 proof of Thm 9.8: `h(A_{r,i}) = 0` for a `B_dR⁺`-Pair | Agree | none |
| §6.1 and supplier contract: one `N` bounds a VS map `W → B_dR` | `W = ℚ_p`, `f(1) = t^(−3)`; pointwise reading; `ℚ_p^(ℕ)`, `e_k ↦ t^(−k)` | `N = 3` holds, `N = 2` fails; pointwise every element lies in some `t^(−N)B_dR⁺(Λ)`, an empty condition; the non-BC map has no bound | CN25 Cor. 3.18 proof: the image of a BC is generated by finitely many images, so lies in one `t^(−N)B_dR⁺`; parent unit: one `N` for all `Λ` | Agree | none |
| §6.1: `h(W) = Hom_VS(W, B_dR⁺) ⊗ B_dR` | `W = ℚ_p`; `W = B_m` | `B_dR⁺ ⊗ B_dR = B_dR`; `0 ⊗ B_dR = 0` | §6.3: `Hom_VS(ℚ_p, B_dR) = B_dR`; Check `h(B_m) = 0` | Agree | none |
| §6.4 (`*Needs:*` now cites the parent unit) | `W = V₁`; `W = ℚ_p` | `V₁`: each `Ext¹ = C`, transitions 0, colimit 0; `ℚ_p`: all 0 | §6.7: `0 = 0 + 0`, `1 = 1 + 0` | Agree | none |
| §6.6 (sample; rests on §6.1) | `0 → ℚ_p → ℚ_p ⊕ C → C → 0`; `W = C/ℚ_p` | `0 → 0 → B_dR → B_dR → 0` exact; `C/ℚ_p` has curvature `> 0` and `Ext¹` of rank 1, outside the claim | CN25 Lemma 3.26 (statement p. 19, proof p. 20) | Agree | none |
| Summary, line 11 (C01) | parent at this head | Layer 5 has *Bounded period targets of BC maps* | "the parent must still provide" | Out of date | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.15 | LocallyAnalyticDistributions §0.0 | yes (*Left hearts and strict exactness*) | yes: `V ↦ [0→V]` fully faithful in both hearts; monomorphism presentations | used for the Hom description |
| §2.15 | PadicPeriodRings §§3.1–3.3 | yes | yes: §3.1 complete DVR; §3.2 `p`-adic quotient topologies, jointly continuous multiplication; §3.3 `t` | |
| §2.15 | VectorBundlesAndIsocrystals, Layer 5, *Curvature-zero finite-length modules* | yes | yes: finite-length `B_dR⁺`-modules, realization `M ⊗ B_dR⁺(Λ)` | |
| §2.15 | VectorBundlesAndIsocrystals, Layer 5, *VS Hom vanishing from torsion period modules* | yes | yes: `t^rW = 0` gives no nonzero VS map to `B_dR⁺` or `B_dR`; maps not assumed period-linear | |
| §6.1 | VectorBundlesAndIsocrystals, Layer 5, *Bounded period targets of BC maps* | yes, added by this pull request | yes: one `N` for every `Λ`, any BC `W`, maps not assumed continuous | replaces the gap token |
| §6.1 | VectorBundlesAndIsocrystals, Layer 5, *Sympathetic Vector Spaces*, *VS Hom vanishing …* | yes | yes | unchanged items |
| §6.1 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4 | yes | yes (§§3.1–3.3 for `B_dR⁺`, `B_dR`, `t`) | unchanged from main |
| §6.4 | VectorBundlesAndIsocrystals, Layer 5, *Bounded period targets of BC maps* | yes | yes | replaces the gap token |
| Supplier contracts | VectorBundlesAndIsocrystals, Layer 5, *Bounded period targets of BC maps* | yes | yes, same statement and locator | |
| Downstream consumers | CstConjectureForDaggerVarieties §5.4 | yes; its `*Needs:*` cites §2.15 | n/a (consumer) | |

- Source locators read: CN25 Corollary 3.18 and proof (CN25 lines 828–842, printed p. 18); §3.3 (line 912, p. 19); Lemma 3.26 and proof (lines 921–938, pp. 19–20); Proposition 3.27 (line 939, p. 20); proof of Theorem 9.8 (lines 2824–2835, p. 57). The README flags no locator as unverified.
- Seeded sample: §2.15, §6.1 and §6.6 lie in changed or affected text and were checked; the other twelve targets are untouched text the change does not affect.
- Library at the pins: the changed text names no new Lean declaration; `Suggested.lean` is unchanged (a structure and two theorems).
- Cross-roadmap citations resolved: 10 (table above), at this head for the folders of this pull request.
- Record: all 7 layers and every heading of the README at the merge base are kept with their ids and titles; one heading added (§2.15). The ids 2.9–2.14 it skips occur in the README inside CN25 and Fontaine03 locators.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: PadicPeriodRings (24), LocallyAnalyticDistributions (49), VectorBundlesAndIsocrystals (134), this roadmap (135), its consumer CstConjectureForDaggerVarieties (193).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 62 and 83), nothing else; the three elaborated signatures agree with their README statements.
- Changes outside the folder all lie in folders of this pull request; no gap token remains in this README. Pull request text: its rows for this roadmap (§2.15, for CstConjectureForDaggerVarieties) and for the parent (*Bounded period targets of BC maps*, for this roadmap), and its note on skipped ids, agree with the head.

Overlap check: read CstConjectureForDaggerVarieties, PadicPeriodRings, PadicHodgeTheory and VectorBundlesAndIsocrystals. Two objects are shared, each with one owner: the dense finite-length presentations of period Pairs and their vanishing test are this roadmap's §2.15, which CstConjectureForDaggerVarieties §5.4 cites; the bounded period targets are VectorBundlesAndIsocrystals, Layer 5, which this roadmap cites. No other open pull request changes this roadmap or drops an id it cites. The one listed double addition (AlgebraicModuliForArithmeticGeometry §7.10.3, by this pull request and one other) is not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 4 passages (statement and route of §2.15, the bounded-target paragraph of the supplier contracts, the changed sentences of §6.1) compared with 1 source, CN25 (Corollary 3.18 and proof; proof of Theorem 9.8), none shared beyond a formula of about five words that the mathematics forces; largest share CN25, 64 of 99 locators; no layer added, removed or reordered, so contents not compared again.

Research link: Layers 0–1 are Fontaine's almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), built for their `C_st`-conjecture; §2.15 is the presentation step in their proof of Theorem 9.8. Rests on the README Summary and CN25, p. 57.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
