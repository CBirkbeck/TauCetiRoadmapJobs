# Review of VectorBundlesAndIsocrystalsPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `e63e000`. Checked: the new §2.15 (finite-length exhaustion of period Pairs, the density test for natural maps from a Pair to a Hausdorff target, and the vanishing of all such maps into `B_dR⁺` and `B_dR`) with its route and three Checks; the replacement of the declared bounded-target gap by citations of the parent's new *Bounded period targets of BC maps* in §§6.1 and 6.4, in the Layer 2 and Layer 6 Dependencies and in the supplier contracts; and the new downstream line. Every cited section exists and states what is used, and the CN25 locators (Corollary 3.18 and proof, p. 18; proof of Theorem 9.8, p. 57) say what the text attributes to them. There is no finding. There is one small correction (the Summary still says that the parent has yet to supply the bounded-target statement) and one format note. Nothing is left for a human to decide.

## C01 — The Summary still says the parent has yet to supply the bounded-target statement that this change now cites from it

A reader of the overview is sent looking for a supplier gap that no longer exists. The last sentence of the third-direction paragraph (line 11) reads "This direction needs a statement the parent must still provide: every VS map `W → B_dR` lands in `t^(−N)B_dR⁺` for a single `N`." At this head, §6.1 (line 1044), §6.4 (line 1093) and the supplier contracts (line 1217) all cite VectorBundlesAndIsocrystals, Layer 5, *Bounded period targets of BC maps*. That unit (VectorBundlesAndIsocrystals README, the new subsection *Countable limits and bounded period targets*) states exactly this, with one `N` for every sympathetic `Λ`. Suggested wording: "This direction rests on the parent's statement that every VS map `W → B_dR` lands in `t^(−N)B_dR⁺` for a single `N`."

## N01 — The new locator in §2.15 is written "Theorem 9.8 proof, p.57"

In the second paragraph of §2.15 (line 502), the locator reads "(the presentation used in CN25, Theorem 9.8 proof, p.57)". The rest of the README writes such locators as "proof of Lemma 3.26, pp. 19–20" and "Corollary 3.18 and proof, p. 18". "(the presentation used in the proof of CN25, Theorem 9.8, p. 57)" would match.

## Verified sound

The previous AI review of this folder (for an earlier pull request) accepted it and raised no remark, so this head has no earlier remark to repair. Its note that the acceptance depended on the declared bounded-target gap is now moot: this head replaces that gap with a citation.

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §2.15: f.g. `N ⊆ M` has finite length and a canonical Banach topology, independent of the surjection | `m = 1`; `N = tB₂` via `b ↦ tb` and via `(b,c) ↦ t(b+c)`; `t^aB_m = ker t^(m−a)` at `a = 0, m`; `(m,a) = (2,1)` | `m = 1`: the unique Hausdorff topology on a finite-dimensional `C`-space; lifting along free modules gives mutual continuity; kernels `B_m`, 0, `tB₂` | README: kernel `⊕ t^(a_i)B_m` closed, so quotient Banach; `B_2 ⊕ B_1` has length 3 | Agree | none |
| §2.15: union of images of the `𝐍(Λ)` is a dense proper submodule (Check 2) | `m = 1`, `M = c₀(ℕ,C)`, `I = ℕ`; `Λ = C` | `x = (p^i e_i)`, `‖x_i‖ = p^(−i) → 0`, coordinates span an infinite-dimensional space, so `x ∉` union; at `Λ = C` the union is all of `M` | README: "dense and proper"; density from the algebraic tensor, §2.7 | Agree | none |
| §2.15: `g = 0` iff every `g ∘ ι_N = 0` (Q Hausdorff); Check 3 without Hausdorff | `Q = 𝐌/D` with the quotient topology, `I = ℕ`; `Λ = C` | Hausdorff: the zero set of `g_Λ` is closed and contains a dense subspace. Non-Hausdorff `Q`: projection nonzero at `I = ℕ` (class of `x`), zero at `Λ = C` | README Check 3: nonzero natural map vanishing on every `𝐍` | Agree; Hausdorff hypothesis is needed | none |
| §2.15: natural maps `𝐏 → [0 → Q]` are continuous maps `𝐌₂ → Q` vanishing on `𝐌₁` | `[M → M]` with identity; `[0 → 𝐌]` | Left exactness plus full faithfulness of `V ↦ [0→V]` (LocallyAnalyticDistributions §0.0) gives `{f : f∘u = 0}`; for `[M → M]` this is 0 | §2.8 Check: `[M → M]` represents zero | Agree | none |
| §2.15: every natural map from a Pair to `B_dR⁺` or `B_dR` is zero | `𝐏 = [0 → B_m]`; `𝐏 = [0 → c₀(ℕ,C)]`, `m = 1` | Each `𝐍 = ⊕ B_(m_j)(Λ)` is curvature-zero and killed by `t^m`, so parent's torsion vanishing gives `g ∘ ι_N = 0`, hence `g = 0` | §6.1 Check `h(B_m) = 0`; CN25 Thm 9.8 proof, p. 57: `h(A_{r,i}) = 0` for a `B_dR⁺`-Pair | Agree | none |
| §6.1 and supplier contract: one `N` bounds every VS map `W → B_dR` | `W = ℚ_p`, `f(1) = t^(−3)`; pointwise reading; non-BC `ℚ_p^(ℕ)`, `e_k ↦ t^(−k)` | `N = 3` works and `N = 2` fails. Pointwise, every element lies in some `t^(−N)B_dR⁺(Λ)`, so that reading says nothing. The non-BC map is unbounded | CN25 Cor. 3.18 proof, p. 18: image of any BC `W` factors through `t^(−N)B_dR⁺`; parent's new unit states it for every `Λ` | Agree | none |
| §6.4 (`*Needs:*` now cites the parent unit) | `W = V₁`; `W = C/ℚ_p` | `V₁`: each lattice `Ext¹ = C`, transitions 0, colimit 0, so `(rank h, rank Ext¹) = (0,0)`, height 0. `C/ℚ_p`: `Ext¹` rank 1 | §6.7: `0 = 0 + 0` and `0 = −1 + 1` | Agree | none |
| §6.5 (sample; cites the changed §§6.1, 6.4) | `k = 0`; locators | `Hom(V₁, t^(−1)B_dR⁺) = 0`, so `C = Hom(V₁, t^(−1)V₁) ↪ Ext¹(V₁, B_dR⁺)`; ALB25 Cor. 3.8 p. 3675, Thm 3.9 p. 3676, Cor. 3.11 p. 3680 | README: connecting map an isomorphism; pp. 3670–3681; LeBras18 Thm 4.1 p. 26; TVS25 pp. 24–30 | Agree | none |
| Summary, line 11 (C01) | parent at this head | VectorBundlesAndIsocrystals Layer 5 has *Bounded period targets of BC maps* | Summary: "the parent must still provide" | Out of date | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.15 | LocallyAnalyticDistributions §0.0 | yes, on main and at this head (*Left hearts and strict exactness*) | yes: `V ↦ [0→V]` fully faithful, both hearts | used for the Hom description |
| §2.15 | PadicPeriodRings §§3.1–3.3 | yes | yes: §3.1 complete DVR, §3.2 inverse limit of `p`-adic Banach quotients with jointly continuous multiplication, §3.3 `t` uniformizer | |
| §2.15 | VectorBundlesAndIsocrystals Layer 5 *Curvature-zero finite-length modules* | yes | yes: finite-length `B_dR⁺`-modules ≃ curvature-zero BC, realization `M ⊗ B_dR⁺(Λ)` | |
| §2.15 | VectorBundlesAndIsocrystals Layer 5 *VS Hom vanishing from torsion period modules* | yes | yes: BC `W` with `t^rW = 0` has no nonzero VS map to `B_dR⁺` or `B_dR` | |
| §6.1 | VectorBundlesAndIsocrystals Layer 5 *Bounded period targets of BC maps* | yes, added by this pull request | yes: one `N` for every `Λ`, every BC `W`, maps not assumed continuous | |
| §6.1 | VectorBundlesAndIsocrystals Layer 5 *Sympathetic Vector Spaces*, *VS Hom vanishing …* | yes | yes (period functors; torsion vanishing for the API bullet) | unchanged items |
| §6.1 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4 | yes, on main and at this head; the pull request only appends §5.7 and §7.5 after them | yes: §3.1 `B_dR⁺` complete DVR, `B_dR` its fraction field; §3.2 filtered union of `ξ⁻ʳB_dR⁺`; §3.3 `t` uniformizer, `Filⁱ = tⁱB_dR⁺` | citation unchanged from main; §§5.1–5.6, 7.1–7.4 are not used by §6.1's statement or route |
| §6.4 | VectorBundlesAndIsocrystals Layer 5 *Bounded period targets of BC maps* | yes | yes: Hom-level colimit used beside the `Ext¹` colimit | replaces the gap token on main |
| Supplier contracts | VectorBundlesAndIsocrystals Layer 5 *Bounded period targets of BC maps* | yes | yes, the same statement and locator | |
| Downstream consumers | CstConjectureForDaggerVarieties §5.4 | yes, its `*Needs:*` at this head cites §2.15 | n/a (consumer) | replaces its gap on main for dense finite-length presentations |

- Source locators read: CN25 Corollary 3.18 and proof (CN25 lines 828–842, printed p. 18); CN25 proof of Theorem 9.8 (CN25 lines 2824–2835, printed p. 57); CN25 §3.3 and Lemma 3.26 (lines 912–923, p. 19); LeBras18 Théorème 4.1 (line 1176, p. 26); AnschutzLeBras25 Cor. 3.8, Thm 3.9, Cor. 3.11 (lines 972, 993, 1169; pp. 3675, 3676, 3680); TVS25 Cor. 4.7, Lemma 4.21, Cor. 4.25 (pp. 26, 28, 30). The README flags no locator as unverified.
- Seeded sample: of the fifteen targets only §6.5 lies in text the change affects (it cites §§6.1 and 6.4); its locators were checked. The other fourteen are untouched, unaffected text.
- Library at the pins: no new Lean name in the changed text; `Suggested.lean` is unchanged (0 declarations added, removed or restated).
- Cross-roadmap citations resolved: 10 (table above), against this head for the folders of this pull request and main for the rest.
- Record: all 7 layers and every heading of the merge-base README are present with the same ids and titles; one heading added (§2.15). The ids 2.9–2.14 that were skipped all appear in the README as CN25 or Fontaine03 locators.
- Dependency check: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: PadicPeriodRings (24), LocallyAnalyticDistributions (49) and VectorBundlesAndIsocrystals (134) all come before this roadmap (135). CstConjectureForDaggerVarieties (193), its consumer, comes after.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 62, 83), nothing else. The three elaborated signatures match their README statements, with no lost binder.
- Changes outside the folder: all lie in folders of this pull request. No gap token or "must provide" contract remains in this README.
- Pull request text: the description's rows for VectorBundlesAndIsocrystalsPartII (§2.15 for CstConjectureForDaggerVarieties) and for VectorBundlesAndIsocrystals (*Bounded period targets of BC maps* for this roadmap) match the head, and so does its note that ids skipped because of source locators. Nothing a reader must know about this folder is left out.

Overlap check: read CstConjectureForDaggerVarieties (on main and at this head), PadicHodgeTheory (main), PadicPeriodRings and VectorBundlesAndIsocrystals (this head). Two objects are shared, each with one owner. The dense finite-length presentations of period Pairs and their vanishing test belong to this roadmap's §2.15, which CstConjectureForDaggerVarieties §5.4 cites in place of its earlier gap. The bounded period targets belong to VectorBundlesAndIsocrystals Layer 5, which this roadmap cites. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only. Four passages (the statement and the route of §2.15, the bounded-target paragraph of the supplier contracts, the changed sentence of §6.1) were compared with CN25 (Corollary 3.18 proof; proof of Theorem 9.8). The longest shared run is about five words of formula ("factors through `t^(−N)B_dR⁺`"), which the mathematics forces. No layer was added, removed or reordered, so the earlier comparison of contents (largest share CN25, 64 of 99 key-and-comma citations) stands: independent.

Research link: Layers 0–1 are Fontaine's almost `C_p`-representations (Fontaine, 2003). Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), used for their `C_st`-conjecture; the new §2.15 is the presentation step in their proof of Theorem 9.8. Sources: the README Summary and CN25 p. 57.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
