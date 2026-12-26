<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45859#issuecomment-8081042536 -->
Review (codex) of 992eeae

Verdict: needs_changes

**Source independence:** 20 target passages compared with OAI26lib, plus seven provenance comparisons with OAI26TSF and OAI26BSD; no copied explanatory passage identified. OAI26lib has all 22 numbered-target locator blocks, the largest share; the seven separate provenance entries concern the manuscripts. The build order is constrained by the mathematical prerequisites (1.1→1.2/1.3→1.6; 1.6/2.8→3.10→3.12→3.13; 3.10→4.17→4.18→4.19), rather than a manuscript chapter sequence. The formal library has a module graph rather than a book table of contents; the new general Layer 0 and the native-integration extension are organized by their use here.

**Research link:** The roadmap's source comparisons connect weighted local lattice lengths, separation depths and node volumes with OpenAI (2026), OAI26TSF §§16.1–16.2 and OAI26BSD §§3.33–3.34, serving the stated rank and Tate–Shafarevich programme. This records the README's motivation and the texts inspected, not independent verification of the end results.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection carrying the station, berth and node results. The field is mathematics (number theory, module indices and nonstandard integration); publication and importance/fit are covered by that decision. Layer 0 connects directly to pinned Mathlib submodules, indices, logarithms and finite sums.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) A positive twist need not strictly change the residue-valued depth.

   The Check in 3.13, line 562 of `packages/RestrictionSpacesOfStationsPartV/README.md`, would teach a consumer that positivity before taking residues detects the sign afterwards. Take a valid mode a = canon, a live slot s and a prime p in the menu, and put e = 1. By F4, 1/n is tiny, while log p and ν_s are moderate by F2 and F5. Thus fare(p, 1)·ν_s = (log p)·ν_s/n is positive but tiny, its residue is 0, and 3.13(d) gives dep(canon.twist 1) = 0 = dep(canon). Even the opposite-sign formula would give 0, not the Check's asserted strict increase. The residue law is explicitly stated in HyperfiniteLengthCategoriesPartII §2.6(b), `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, lines 896–904; OAI26lib, Rectangle/Dock/Keel.lean, wharf_twist (extraction lines 101–102), likewise subtracts the residue, not a strictly positive real number.

   Keep the theorem and replace this Check with: “For p in the menu, s live and a valid, a positive twist with load(e) moderate at d makes the depth nonincreasing. It strictly decreases when res(fare(p,e)·ν_s) > 0. For e = 1 the residue vanishes and the depths agree. For a live slot of thickness 1 and band (1,2), e = n gives ν_s = 1/2 and depth decrement res(log p/2) > 0; reversing the sign gives a strict increase.” The first example tests the quotient convention and the second distinguishes the signs. No filed theorem needs changing: this is an added Check, and the filed §13(d), board issue 41564, already has the correct residue formula.

**Summary.** Changes are needed because the sign Check for depth asserts a strict inequality that need not survive taking residues. The five Lean targets elaborate, and the dependency and section checks report no problems. There is one P2 finding, no small corrections and no format notes; the verification limits below remain relevant to the next review.

## Verified sound

The package has 22 numbered targets: two in Layer 0 and twenty in Layers 1–4. `additions.json` is empty. The Lean file has two definitions with real bodies and five sorried theorems, no sorried data, no options, no roadmap imports and no computational procedure. The metadata correctly has `core = true` for the number-theoretic subject.

Elaboration from the content checkout passed, with exactly five warnings that declarations use `sorry` and no other warnings. A separate elaboration with `#check @name` for all seven declarations preserved their module, ring, finite-index and order hypotheses; no statement changed. A copy tested each of the five targets with `simp [weightedLength, weightedDebt]`, `rfl` and `infer_instance`; none closed. The relative-index lemmas below apply componentwise rather than directly to these weighted sums, so none is a direct `exact` replacement. No padding was identified.

The README headlines are weighted lengths (0.22), the floor volume (1.6(h)), clearing exponents (3.11), depth (3.13(d)), and the node volume (4.19(e)); 0.23 is the additional general telescoping target. The first and last general tools are stated in Lean. The module docstring names the remaining headlines and atlas existence as unavailable on the pinned carriers. The signatures use arbitrary rings and modules, arbitrary real weights for identities, and nonnegative weights for monotonicity, as the README does. The station statements require the internal atlas and prism carriers; replacing these by free predicates would not state the headlines.

### Computed adversarial checks

Finite atlas calculations below test local formulas; they are not represented as examples satisfying the nonstandard station scale assumptions. Asymptotic rows use those assumptions explicitly. “Pass” records the displayed instances, not a proof by numerical testing.

| Statement | Instances tried | Values on the two sides | Result; change |
| --- | --- | --- | --- |
| 0.22(a), weightedLength_add | ℤ, weight 1, 4ℤ ≤ 2ℤ ≤ ℤ; zero index type | log 2 + log 2 = log 4 = 1.386294; empty sums 0 = 0 | Pass |
| 0.22(a), finiteness | 0 ≤ 2ℤ ≤ ℤ | 0 + log 2 = 0.693147 versus 0 | Correctly excluded by commensurability |
| 0.22(b),(d) | X=4ℤ, Y=2ℤ, E=3ℤ | intersections 12ℤ,6ℤ; both indices 2 and both lengths log 2 | Pass |
| 0.22(c), weightedLength_le_of_commensurable | W=4ℤ, X=2ℤ, Y=Z=ℤ | log 2 ≤ log 4; with weight −1: −0.693147 > −1.386294 | Nonnegative weights necessary |
| 0.22(e), weightedLength_comap_eq_map | multiplication by 2; X=ℤ,Y=4ℤ; zero map | both indices 2, both lengths log 2; zero map gives index 1 on both sides, lengths 0 | Pass |
| 0.22(f), weightedDebt_add | X=2ℤ,Y=3ℤ,Z=ℤ | log(2/3)+log 3 = log 2; reversed debt −log(2/3) | Pass |
| 0.23, telescoping_geometricMesh | δ=log(2)/10, α=1.05, β=1.9 | log difference minus 8δ = 0.038545978 in [0,0.138629436]; reciprocal remainder 0.028918903 ≤ 0.136711357 | Pass |
| 0.23 endpoints and monotonicity | α=β=2^(3/10); f=−log on preceding band | empty sum and difference 0; decreasing f gives −0.038545978 < 0 | Pass; negative control rejects decreasing f |
| 1.1 atlas/ceiling | p=2, N=3 or 2, n=1; μ=.01, b_i=1.5, h=1.001 or −1 | err .259921 ≤ .367879; .414214 > .367879; depth 151 gives 1.5015 ≤ 1.51 ≤ 1.5115; negative h gives depth 0 | Pass |
| 1.2 lands/floor | empty lanes; K=ℚ, one lane, crate C(1,1) | empty vectors give index 1 and length 0; one lane gives index q and length μ | Pass |
| 1.3 measure/clipping/fog | p=2,N=10; fog (3,3.8) | mass .717734625 between .693147181 and .742896754; fog cells 6,7,8, mass .215320388; log ratio .236388778 ≤ .358867313 | Pass |
| 1.3 lap uniqueness | one cell, interval (.9,9.5) | three layers [1,2],[2,4],[4,8] instead of one; log(9.5/.9)−log 2 > 2log 2 | Correctly excluded by β≤pα |
| 1.4 native integration | counting H points, f=1/H, g=0, 1/H tiny | pointwise residues 0=0, integrals 1 versus 0; zero measure gives 0=0 | Mass hypothesis necessary |
| 1.5 pulses | h=−1; rhythm 8 | pulse −1 has height 0 versus −1; rhythm 8 has heights in [2bar,2bar+8/n²] | Nonnegative h necessary; correct factor 2 |
| 1.6 floor headline | empty I, I=L, I=L⊔L | multiple 0,1,2; volumes respectively 0, approximately 2bar³, approximately 4bar³; density normalization cancels [k:ℚ] | Pass under stated moderate-multiple hypothesis |
| 2.7 rods | r(x,y)=x+y, X=O×0,Y=0×O; r=U on a cabin | image of meet 0 versus meet of images O; cabin pullback and image indices both q^[k:ℚ] | Correctly states joins for images; volume agrees |
| 2.8 winds | p^(−1); integral scalar 1 versus 1/p | O maps to p^(−1)O, strictly larger; 1 preserves O, 1/p does not | Nonnegative exponent/integrality restrictions necessary |
| 2.9 walls/bows | wall(j,8)+U^4 wall(j,2); bands (1.05,1.9),(1.9,3.8) | surviving generators p^j,U^(6beat), wall(j,6); common active cells 1–8 give nonzero product | Pass; separation hypothesis necessary |
| 3.10 rooms | p=2,N=10, band (.55,.9) | active cells 2–7, lap −1, pitches .615572 through .870551; unlit order 0 gives ghost=F | Pass; natural-only shifts fail |
| 3.11 clearing headline | ℚ(i),p=2,m=3; unramified p; ℚ(√−3),p=3 | cl=1, sepBill=6, ratioBill=3, fullBill=9; unramified sepBill=0; at 3 ceil(1/2)=1 versus floor(1/2)=0 | Pass |
| 3.12 gaps/altitude | one lit lane, m=1; band (3,3.8) | positive U-gap [k:ℚ]μ, reversed gap its negative; altitude integral .061933612 versus .070175439, remainder .008241827 | Pass |
| 3.13 depth headline and Check | e=1,a=canon; diff=0 | res((log p)ν_s/n)=0; depth 0=0, not a strict change; separated depth res 0=0 | Theorem passes; Check fails, R01 |
| 3.14 score/exchange | p=3,j=1,e=2,n=10; ratio mode x=1,y=−e_j | score(2e_j)=2log 3/10=.219722458=fare(3,2); ratio tax and e_jx+y both 0 | Pass |
| 3.15 grids | i=0; m=2,k=1,d=e_j | grid(0,d,K)=K; e_jk+d=2e_j=e_jm and X_j² lies in (p,U^e_j) | Pass |
| 3.16 tax/visa | shift increment 1, A=1; A=p | scalar tax factor p^(−1), absolute value p>1; compensated factor p^(−1)p=1 | First rejected, twist visa admitted |
| 4.17 lens matches | p=2,k=1, bands (1.05,1.9),(2.1,3.8) | active cells both 1–8; shifts 0 and 1; k=0 would make both shifts 0 | Pass; positive k necessary |
| 4.18 selector | residue coordinates (a,b), focus (1,0) | fx=(a,0), x−fx=(0,b); opposite focus gives sum (a,b), identity | Pass; records the direction of the two ghosts |
| 4.19 node headline | p=3,k=1,bands (1,2),(3,6), thicknesses 1 | ν_t=1/6; both node formulas log 3/6=.183102048; m_t=5,p^k=2 requires j=3, giving 5≤6 | Pass |
| 4.20 trim/notch | q=0,m≥1; all weights w=0 | notch order min(m,max(0,1))=1, not 0; inverse diagonal product 1·1=1 | Pass |

### Sources checked

The seeded sample was checked against the available cached source text. The following locators identify the supporting statements; the generalizations 0.22 and 0.23 are derived tools, not claims that the source states their new generality.

| Target | Source inspected | Hypothesis/normalization checked |
| --- | --- | --- |
| 0.22 | OAI26lib Rectangle/Engine/Volume.lean, vol_add, Link.mono, vol_trim; Engine/Rod.lean, Rod.vol; Dock/Debt.lean, debt_add | linkedness for addition, nonnegative weights for inequalities, smaller lattice first |
| 0.23 | OAI26lib Rectangle/Probe/Clip.lean, clip, clip_ell, clip_mu, extraction lines 49–55,85–101 | monotonicity and endpoint increment bound; source specializes to a slim band |
| 1.1 | Engine/Atlas.lean, Atlas and Nonempty instance, lines 21–40; Probe/Depth.lean, ceilDepth_fit/over, lines 27–33 | PrismAPI; nonnegative h only for upper ceiling bound |
| 1.3 | Engine/Measure.lean, measure_vary/mass_est, lines 40–45; Probe/Clip.lean, clip | embedding weight, slimness and strict endpoint tests |
| 1.5 | Engine/Pulse.lean, pulse_le/pulse_est/beats_rhythm, lines 65–87 | h≥0, moderate multiplier; negative h maps to zero |
| 1.6 | Engine/Mass.lean, density_all/vol_constant/vol_all, lines 143–177; Engine/Volume.lean | finite lanes for density formula, moderate multiple for volume |
| 2.7 | Engine/Rod.lean, Rod.vol/adjoint/time_natural, lines 101–146 | map/comap direction and linearity |
| 3.10 | Dock/Room.lean, room/slot_lap/room_part/fog_of_sub, lines 36–82 | minimum with J, upper band bound and divisibility direction |
| 3.11 | Dock/Clear.lean, berth_sep/berth_ratio/fullBill_ratio/berth_low/high, lines 23–59 | all slots and primes; sum of bills |
| 3.13 | Dock/Keel.lean, stow/drag_twist/wharf_twist, lines 32–102 | stowing, live/menu hypotheses, valid mode, residue subtraction |
| 3.14 | Dock/Exchange.lean, balance/transfer_P/transfer_U, lines 28–53 and ballast_vs_gust/gust_vs_ballast, lines 88–104 | integer x,y and natural d; exchange directions |
| 3.15 | Dock/Grid.lean, crate_cover/grid_ghost/rim_grid, lines 29–30,63–80 | e_jk+d≤e_jm and lit-chip restriction |
| 4.17 | Lens/Match.lean, LensMatch/step/Pairing.fit, lines 26–30,41–55,82–90 | positive k, both bands below atlas bound |
| 4.18 | Lens/Polaris.lean, SplitJoint.residue/residue′/pull_polaris/polaris_mono, lines 49–113 | SplitJoint remains in scope; focus orientation |
| 4.19 | Lens/Measure.lean, LensMatch.len/Pairing.vol_joint_exact/vol_joint, lines 28–37,47–70; Lens/Depth.lean, joint_extra/stroke_slits | pairing, live/menu hypotheses and exact index equality before approximation |

The manuscript comparison was checked at OAI26TSF Definitions 16.5–16.6 and Example 16.7, printed p.439 (extraction lines 21910–21937), Definition 16.9 and Theorem 16.10, printed p.441 (21989–22035); OAI26BSD Definition 3.33, p.52 and Theorem 3.34, p.53 (2532–2564), and Definition 3.81, pp.104–105 with its killing inequality (5155–5189). The factor p^(−k) in the node comparison agrees with ν_t. The roadmap distinguishes these manuscript comparisons from its prism-ring statements and does not claim to prove Theorem 16.10 here. All three works are present under their existing manifest keys; no manifest entry was changed.

Pinned library declarations opened: `Mathlib/GroupTheory/Index.lean`, relIndex at line 63, relIndex_comap at 89, relIndex_map_map_of_injective at 94, relIndex_mul_relIndex at 126, inf_relIndex_right at 132, relIndex_sup_left at 149, and monotonicity/nonzero propagation at 404–416 (the additive versions are generated by to_additive); `Mathlib/GroupTheory/Commensurable.lean`, Commensurable at 62 and equivalence at 81; `Mathlib/Algebra/Module/Submodule/Map.lean`, map_inf at 124, comap_comp at 195, gc_map_comap at 217, map_sup at 225, comap_inf at 244. Infinite relative index is 0, not a positive finite cardinal. Commensurability imposes finite relative index in both directions. `TauCeti/RingTheory/Ideal/Norm/AbsNorm.lean`, Submodule.cardQuot_eq_relIndex_map_subtype at 138 and cardQuot_comap_subtype at 150, relates one quotient cardinal to one index; it does not state a weighted logarithmic sum theorem.

### Ownership and supply

Object searches covered relative indices, weighted lengths, the mesh telescoping target, native integrands, and polar/node terminology. The close-roadmap scopes distinguish station lattices from sampling rigs, tests on radios and realization of scripts. HyperfiniteLengthCategoriesPartII §4.11(b) assumes a slim measure and legal integrands; 1.4(a) here instead handles native integrands without slimness and explicitly locates the extension beside that supplier's Layer 4. No duplicate headline was established. The general weighted statements combine existing index laws rather than reclaiming those laws.

Overlap check: read RestrictionSpacesOfStationsPartIII, SamplingFromExpandingNetsPartII, PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartIV; station integrality/differents/tolls belong to PartIII, pressure setups and rebates to PressureLawsAndTaggedPacketsPartIV, sampling to SamplingFromExpandingNetsPartII, radio tests to PressureLawsAndTaggedPacketsPartX, script realization to SimultaneousArithmeticRealizationPartIII; atlas lands and their weighted lattice volumes belong here. The other two closest-roadmap lists were empty.

Dependency-check output:

    depcheck: 139 roadmaps, 697 edges, 0 problem(s)

Section-check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against fb57ae295251 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The next table records the numbered supplier citations on Needs lines. “Design” identifies the actual available text, not an assertion that it has merged; the supplier-head limitation is recorded below. The prose citation to PressureLawsAndTaggedPackets Conventions in 1.3 provides bands with positive endpoints and bounded ratio.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIII 3.7 | Yes, line 335 | yes | `packages/PressureLawsAndTaggedPacketsPartIII/README.md`; open-head text also consulted |
| 1.1 | PressureLawsAndTaggedPackets 1.1 | Yes, line 87 | yes | `packages/PressureLawsAndTaggedPackets/README.md`; open-head text also consulted |
| 1.1 | RestrictionSpacesOfStations 1.5 | Design, line 156 | yes in available design | `packages/RestrictionSpacesOfStations/design/README.md`; available design; current published head not established |
| 1.1 | RestrictionSpacesOfStations 1.7 | Design, line 209 | yes in available design | `packages/RestrictionSpacesOfStations/design/README.md`; available design; current published head not established |
| 1.1 | RestrictionSpacesOfStationsPartII 1.2 | Design, line 81 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 1.1 | HyperfiniteLengthCategories 2.4 | Design, line 159 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.1 | HyperfiniteLengthCategories 2.5 | Design, line 204 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.1 | HyperfiniteLengthCategories 3.7 | Design, line 301 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.2 | RestrictionSpacesOfStationsPartIV 1.1 | Design, line 103 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 1.2 | RestrictionSpacesOfStationsPartIV 1.4 | Design, line 213 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 1.2 | RestrictionSpacesOfStationsPartIV 2.6 | Design, line 285 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 1.2 | RestrictionSpacesOfStationsPartIV 2.9 | Design, line 371 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 1.2 | HyperfiniteLengthCategories 2.5 | Design, line 204 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.10 | Design, line 1150 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.4 | HyperfiniteLengthCategories 2.5 | Design, line 204 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.4 | HyperfiniteLengthCategories 3.6 | Design, line 248 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.1 | Design, line 647 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.10 | Design, line 1150 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.11 | Design, line 1240 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.5 | HyperfiniteLengthCategories 2.5 | Design, line 204 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.5 | HyperfiniteLengthCategories 3.6 | Design, line 248 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | Design, line 647 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.6 | Design, line 883 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 1.6 | RestrictionSpacesOfStations 1.7 | Design, line 209 | yes in available design | `packages/RestrictionSpacesOfStations/design/README.md`; available design; current published head not established |
| 1.6 | RestrictionSpacesOfStationsPartIV 1.1 | Design, line 103 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 1.6 | RestrictionSpacesOfStationsPartIV 2.9 | Design, line 371 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 1.6 | HyperfiniteLengthCategories 3.6 | Design, line 248 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.6 | HyperfiniteLengthCategories 4.10 | Design, line 423 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 2.7 | HyperfiniteLengthCategories 2.5 | Design, line 204 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | Design, line 81 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 2.8 | RestrictionSpacesOfStationsPartIV 1.4 | Design, line 213 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 2.8 | RestrictionSpacesOfStationsPartIV 4.15 | Design, line 569 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 2.9 | RestrictionSpacesOfStations 1.5 | Design, line 156 | yes in available design | `packages/RestrictionSpacesOfStations/design/README.md`; available design; current published head not established |
| 2.9 | RestrictionSpacesOfStationsPartII 1.1 | Design, line 50 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 2.9 | RestrictionSpacesOfStationsPartII 1.2 | Design, line 81 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 2.9 | RestrictionSpacesOfStationsPartIV 2.9 | Design, line 371 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 2.9 | RestrictionSpacesOfStationsPartIV 4.15 | Design, line 569 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 2.9 | HyperfiniteLengthCategories 3.6 | Design, line 248 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 3.10 | RestrictionSpacesOfStations 1.6 | Design, line 178 | yes in available design | `packages/RestrictionSpacesOfStations/design/README.md`; available design; current published head not established |
| 3.10 | RestrictionSpacesOfStationsPartII 1.1 | Design, line 50 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.10 | RestrictionSpacesOfStationsPartII 1.6 | Design, line 192 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.10 | RestrictionSpacesOfStationsPartIV 4.15 | Design, line 569 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.10 | RestrictionSpacesOfStationsPartIV 4.16 | Design, line 594 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 3.11 | RestrictionSpacesOfStationsPartII 1.2 | Design, line 81 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.11 | RestrictionSpacesOfStationsPartII 3.10 | Design, line 319 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.11 | RestrictionSpacesOfStationsPartIV 3.13 | Design, line 493 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.11 | RestrictionSpacesOfStationsPartIV 3.14 | Design, line 533 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.12 | RestrictionSpacesOfStations 1.6 | Design, line 178 | yes in available design | `packages/RestrictionSpacesOfStations/design/README.md`; available design; current published head not established |
| 3.12 | RestrictionSpacesOfStationsPartIII 1.2 | Yes, line 142 | yes | `packages/RestrictionSpacesOfStationsPartIII/README.md`; open-head text also consulted |
| 3.12 | RestrictionSpacesOfStationsPartIV 1.1 | Design, line 103 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.12 | RestrictionSpacesOfStationsPartIV 1.4 | Design, line 213 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.12 | RestrictionSpacesOfStationsPartIV 3.13 | Design, line 493 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.12 | RestrictionSpacesOfStationsPartIV 4.16 | Design, line 594 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | Design, line 50 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | Design, line 192 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | Design, line 319 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.2 | Yes, line 142 | yes | `packages/RestrictionSpacesOfStationsPartIII/README.md`; open-head text also consulted |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.6 | Yes, line 278 | yes | `packages/RestrictionSpacesOfStationsPartIII/README.md`; open-head text also consulted |
| 3.13 | RestrictionSpacesOfStationsPartIV 1.1 | Design, line 103 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.13 | HyperfiniteLengthCategories 4.10 | Design, line 423 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | Design, line 697 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | Design, line 765 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | Design, line 883 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 3.14 | PressureLawsAndTaggedPacketsPartIII 3.7 | Yes, line 335 | yes | `packages/PressureLawsAndTaggedPacketsPartIII/README.md`; open-head text also consulted |
| 3.14 | RestrictionSpacesOfStationsPartII 1.6 | Design, line 192 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.14 | RestrictionSpacesOfStationsPartIII 1.2 | Yes, line 142 | yes | `packages/RestrictionSpacesOfStationsPartIII/README.md`; open-head text also consulted |
| 3.14 | RestrictionSpacesOfStationsPartIV 3.14 | Design, line 533 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.14 | RestrictionSpacesOfStationsPartIV 4.16 | Design, line 594 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | Design, line 647 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 3.15 | PressureLawsAndTaggedPacketsPartIII 3.7 | Yes, line 335 | yes | `packages/PressureLawsAndTaggedPacketsPartIII/README.md`; open-head text also consulted |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.2 | Design, line 136 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.3 | Design, line 169 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.15 | RestrictionSpacesOfStationsPartIV 1.5 | Design, line 241 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.15 | RestrictionSpacesOfStationsPartIV 2.9 | Design, line 371 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.15 | RestrictionSpacesOfStationsPartIV 4.16 | Design, line 594 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.16 | PressureLawsAndTaggedPacketsPartIII 3.7 | Yes, line 335 | yes | `packages/PressureLawsAndTaggedPacketsPartIII/README.md`; open-head text also consulted |
| 3.16 | RestrictionSpacesOfStationsPartII 1.2 | Design, line 81 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.16 | RestrictionSpacesOfStationsPartII 1.6 | Design, line 192 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | Design, line 228 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.16 | RestrictionSpacesOfStationsPartII 3.10 | Design, line 319 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 3.16 | RestrictionSpacesOfStationsPartIII 1.2 | Yes, line 142 | yes | `packages/RestrictionSpacesOfStationsPartIII/README.md`; open-head text also consulted |
| 3.16 | RestrictionSpacesOfStationsPartIV 4.17 | Design, line 627 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 3.16 | HyperfiniteLengthCategories 2.5 | Design, line 204 | yes in available design | `packages/HyperfiniteLengthCategories/design/README.md`; available design; current published head not established |
| 4.17 | RestrictionSpacesOfStationsPartII 2.7 | Design, line 228 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.6 | Design, line 285 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.7 | Design, line 312 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.17 | RestrictionSpacesOfStationsPartIV 2.8 | Design, line 338 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.17 | RestrictionSpacesOfStationsPartIV 5.18 | Design, line 674 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.18 | RestrictionSpacesOfStationsPartIV 2.7 | Design, line 312 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.18 | RestrictionSpacesOfStationsPartIV 2.8 | Design, line 338 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.18 | RestrictionSpacesOfStationsPartIV 5.18 | Design, line 674 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.19 | PressureLawsAndTaggedPacketsPartIII 3.7 | Yes, line 335 | yes | `packages/PressureLawsAndTaggedPacketsPartIII/README.md`; open-head text also consulted |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | Design, line 50 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | Design, line 81 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | Design, line 228 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 4.19 | RestrictionSpacesOfStationsPartIV 1.3 | Design, line 169 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.19 | RestrictionSpacesOfStationsPartIV 5.18 | Design, line 674 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.1 | Design, line 647 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | Design, line 883 | yes in available design | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`; available design; current published head not established |
| 4.20 | PressureLawsAndTaggedPacketsPartIII 3.7 | Yes, line 335 | yes | `packages/PressureLawsAndTaggedPacketsPartIII/README.md`; open-head text also consulted |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | Design, line 192 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | Design, line 557 | yes in available design | `packages/RestrictionSpacesOfStationsPartII/design/README.md`; available design; current published head not established |
| 4.20 | RestrictionSpacesOfStationsPartIV 5.21 | Design, line 784 | yes in available design | `packages/RestrictionSpacesOfStationsPartIV/design/README.md`; available design; current published head not established |

Downstream use: floor volume, 5 clauses: atlas → 1.1; hyperfinite lanes/multiple → 1.2 and 1.6; floor → 1.2; menu and moderate multiple → 1.6(h); normalized estimate → 1.6(f)–(h). The pins lack the internal atlas carrier; the Lean docstring records this.

Downstream use: depth and clearing, 6 clauses: live slots → RestrictionSpacesOfStationsPartII §1.1; modes/twists → its §1.6; berths → 3.10; bills → 3.11; residue-valued depth → 3.13(d); exchange bounds → 3.14. The negative-control e=1 is R01, not a missing clause of the theorem.

Downstream use: node volume for a pairing, 5 clauses: Pairing → RestrictionSpacesOfStationsPartII §2.7; lit rooms and distinct shifts → 4.17(a); joint/freejoint → 4.17; exact index comparison → RestrictionSpacesOfStationsPartIV §5.18(c) and 4.19(e); integrated approximation → 3.12(c) and 4.19(e).

Filed text: 21 sections compared; departures: none.

The filed §1–§20 of board issue 41564 are carried at 1.1–4.20 with the same minor numbers, clauses and T1/definition statuses; §21 is carried as Provenance. Generalized 0.22 and 0.23 supplement rather than replace the filed station statements. The roadmap preserves the one-instance PrismAPI assumption and the distinction between the formal collection and manuscript-only claims.

Source independence: 20 target passages compared with OAI26lib, plus seven provenance comparisons with OAI26TSF and OAI26BSD; no copied explanatory passage identified. OAI26lib has all 22 numbered-target locator blocks, the largest share; the seven separate provenance entries concern the manuscripts. The build order is constrained by the mathematical prerequisites (1.1→1.2/1.3→1.6; 1.6/2.8→3.10→3.12→3.13; 3.10→4.17→4.18→4.19), rather than a manuscript chapter sequence. The formal library has a module graph rather than a book table of contents; the new general Layer 0 and the native-integration extension are organized by their use here.

Research link: The roadmap's source comparisons connect weighted local lattice lengths, separation depths and node volumes with OpenAI (2026), OAI26TSF §§16.1–16.2 and OAI26BSD §§3.33–3.34, serving the stated rank and Tate–Shafarevich programme. This records the README's motivation and the texts inspected, not independent verification of the end results.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection carrying the station, berth and node results. The field is mathematics (number theory, module indices and nonstandard integration); publication and importance/fit are covered by that decision. Layer 0 connects directly to pinned Mathlib submodules, indices, logarithms and finite sums.

## Beyond the filed text

Layer 0 generalizes weighted lengths/debts and geometric telescoping; the package adds the Lean acceptance signatures, numerical Checks, explicit ownership boundaries and source comparisons by printed pages. R01 concerns one of those added Checks.

## Not verifiable

The source collection was inspected as text, not compiled. The existence of a proof body in an OAI26lib file is not an independent kernel check of that development or its transitive assumptions. This review's successful build concerns Suggested.lean only.

For RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIV, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII, the available matching text was a board design, not a package README or a supplied open-head README. Their section content was compared as identified in the table, but publication/current-head identity was not established. No missing-owner finding is inferred from that limitation: these roadmaps are explicitly present in the merge order and their designs exist.

The adversarial table records the computed instances and source clauses inspected. It does not certify every proof body in the 48 cited Rectangle files, every transitive supplier theorem, or the complete formal assemblies of the three end goals. Basin/Basin.lean, Plays, plays_of_beats, Plays.low and Plays.high (extraction lines 43–72), was additionally inspected: the upper representative is the maximum height multiplied by 1+dust, and the lower representative is the minimum height, as in 1.5(d).

No automatic check was set aside as a proved false positive. The earlier unresolved-citation leads for the five design-only suppliers remain an availability limitation, not evidence of mathematical falsehood.

## Source issues

- none

## For the human reviewers

- Several supplier texts are available here only as designs, as identified in the citation table. Their current publishable heads should be established before treating this report as a complete supplier-head audit.
- OAI26lib is an unrefereed formal repository, consulted as text without a build. Its source manifest records Apache-2.0; no source code was copied into the package by this review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "992eeaeac1a16887a6391da3ffe67a1a04e85808", "job": "REV-PKG-RestrictionSpacesOfStationsPartV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
