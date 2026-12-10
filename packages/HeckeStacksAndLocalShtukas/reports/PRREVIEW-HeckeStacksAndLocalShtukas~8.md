# Review of HeckeStacksAndLocalShtukas (pull request #4856 at 0eb9d1b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 103 changed lines since `cc01c42`. It checked the two new sections HS2.19–HS2.20 and the added list lines against Pappas–Rapoport (2024, 2026), Daniels–van Hoften–Kim–Zhang and the cited supplier sections. Changes are needed for four findings:
- HS2.19 defines the integral local Shimura variety only for `[b]∈B(G,μ)`. The README's convention and the source need `B(G,μ⁻¹)`, so the space is empty for `GL_n` and contradicts the section's own Check (P1).
- Its generic-fibre claim fails for quasi-parahorics with nontrivial `Π_𝒢`.
- Item 5's formal completions need `M^int` to be a prekimberlite, which nothing states.
- The quasi-parahoric v-sheaf local model is cited to a section that treats only connected parahorics.

There are also seven small corrections and one format note. Nothing is left for a human to decide.

## R01 (P1) — HS2.19 defines `M^int_(𝒢,b,μ)` for the wrong class of `b`, so as written it is empty for `G_m`, `GL_n` and every group with `2μ♯≠0`

An implementer following item 1 (line 1639), "define, for `b∈G(Q̆_p)` with `[b]` in `B(G,μ)`", builds an empty space. The consumer's spaces `M^int_(𝒢,b_x,μ)` fall outside the definition. Items 5–6 and the section's own first Check then say nothing.

- **The README's convention.** Shtukas here bound `φ_P⁻¹` by `μ` (HS2.1), and the one-leg tower is nonempty exactly when `[b]∈B(G,μ⁻¹)` (HS2.10, line 1274; HS2.1 Check, line 932: for `μ(z)=z`, `b=p⁻¹` gives a nonempty space and `b=p` the empty one).
- **The cited supplier.** BunGAndNewtonStrata §1.23, cited for `B(G,μ)`, requires `κ(b)=μ♯`.
- **The Check.** For `G_m`, `μ=id` that is `b=p`, while HS2.19's own Check uses `b=p⁻¹`, which is not in `B(G_m,μ)`. For `GL_2`, `μ=(1,0)`, the two classes `κ=1` and `κ=−1` are disjoint.
- **The source.** PaRa26 §2.4, p. 7 (PaRa26 line 285), assumes `[b]∈B(G,μ⁻¹)` for the integral local shtuka datum.
- **The consumer.** PaRa24 §4.2, p. 77 (PaRa24 line 3258), puts the `b_x` of the consumer's axiom (d) in `B(G,μ⁻¹)`.

Replace `B(G,μ)` by `B(G,μ⁻¹)` in item 1.

## R02 (P2) — The generic fibre of `M^int_(𝒢,b,μ)` is the tower at level `𝒢(ℤ_p)` only when `Π_𝒢=ker(H¹(ℤ_p,𝒢)→H¹(ℚ_p,G))` is trivial

Item 1 (line 1641) states without hypothesis that the generic fibre "is the local Shimura variety of HS2.10 at the level `𝒢(ℤ_p)`". For a disconnected quasi-parahoric this is false: PaRa26 (1.0.2), p. 3, and Theorem 2.5.7, p. 10, give a disjoint union over `Π_𝒢` (PaRa26 lines 121–127, 393–398), and `Π_𝒢` is identified in Lemma 3.1.1, p. 12.

A direct instance, for `p` odd:
- Let `G=Res_(ℚ_{p²}/ℚ_p)T₁`, with `T₁` the norm-one torus of a ramified quadratic extension of `ℚ_{p²}`. Then `Ω=π₁(G)_I=(ℤ/2)²` and Frobenius swaps the two factors.
- Let `𝒢` be the open subgroup scheme of the full fixer with `π₀(𝒢)` the diagonal `ℤ/2`. Take `μ=0` and `b=1`.
- The integral space is constant on `X_𝒢(1,0)(k)=(G(Q̆_p)/𝒢(Z̆_p))^σ≅Ω/diag`, which has 2 points. So its generic fibre has 2 points over `Spd Ĕ`.
- But `κ(G(ℚ_p))⊂Ω^φ=diag`, so `G(ℚ_p)/𝒢(ℤ_p)` is 1 point.
- Here `Π_𝒢=ℤ/2`, since the diagonal dies in `Ω_φ=Ω/diag`.

HS2.1 avoids this by assuming connected special fibre. HS2.19 drops that assumption without adjusting the conclusion. Either restrict the sentence: "when `Π_𝒢` is trivial, for instance when `𝒢` is parahoric". Or state the decomposition over `Π_𝒢`, with the twisted quasi-parahorics `𝒢_β`, citing PaRa26 (1.0.2) and Lemma 3.1.1. These locators are not yet in either README, so the description's list of source exceptions would then name them.

## R03 (P2) — Item 5 takes formal completions of `M^int` "in the sense of" DiamondsAndVStacksPartII §D9.8, which is defined only for prekimberlites, and nothing states that `M^int` is one

Without that statement, and without an identification of the reduction of `M^int`, the objects compared in items 5 and 6 are undefined. The consumer's axiom (d) in ShimuraVarietiesPartII §1.7 inherits the gap.

- **What D9.8 needs.** D9.8 starts from a prekimberlite `F` and a locally closed subset of `|F^red|`.
- **What HS2.19 and its suppliers provide.** HS2.19 and its *Needs:* line state neither that `M^int_(𝒢,b,μ)` has this structure nor what its reduction is. No supplier states it either: DiamondsAndVStacksPartII names the reduction of integral shtuka moduli only as an application, not as a target.
- **Where the source gets it.** PaRa26 §3.4, p. 14 (PaRa26 lines 592–603), gets the specialization map by extending Gleason's argument with the purity of item 2. Proposition 3.3.1, p. 14, identifies the reduction with `X_𝒢(b,μ⁻¹)`.

Add to HS2.19 a clause stating that `M^int_(𝒢,b,μ)` is a prekimberlite (DiamondsAndVStacksPartII §D9.4) with reduction the affine Deligne–Lusztig variety `X_𝒢(b,μ⁻¹)`, derived from item 2. Add §D9.4 to the *Needs:* line, and give the PaRa26 locators as a named exception.

## R04 (P2) — The v-sheaf local model of a quasi-parahoric `𝒢`, and the equality used in HS2.20(2), are cited to GeometricSatakeAndFusion §4.17, which constructs it only for connected parahoric models

The citation is written as if supplied:
- §4.17 assumes "a connected parahoric `O_E`-model".
- HS2.19 items 5 and 6, and HS2.20 item 2, use `M^v_(𝒢,μ)` for quasi-parahoric `𝒢`.
- HS2.20 item 2 relies on "the equality of their v-sheaf local models" for `G°` and `G^fix` (line 1697).

The statement that provides both is on `main` and earlier in the merge order: GeometricSatakeAndFusion GS0 §0.32, "Integral parahoric ind-properness". It says that for minuscule bounds the closure is unchanged on replacing `𝓖` by `𝓖°` (SW 21.4.3). Add §0.32 to the *Needs:* lines of HS2.19 and HS2.20 and to the line added under the Layer HS2 dependencies.

## C01 — Untouched scope text: the Scope and ownership sentence now contradicts HS2.19–HS2.20

Line 2543 says that "Integral local models and integral deformation-space representability are outside this roadmap's comparison scope". HS2.19 item 5 compares completions of `M^int` with those of the v-sheaf local model, and HS2.20 item 2 constructs local-model maps.

A wording that fits: integral local models are GeometricSatakeAndFusion's; HS2.19–HS2.20 compare integral local Shimura varieties with them formally locally; representability of integral deformation spaces stays outside. The ownership paragraph (lines 2590–2594) could also list the integral local Shimura varieties of quasi-parahoric models.

## C02 — The gloss attributed to ReductiveGroupsPartII §RG2.3.4 is not what that section defines

§RG2.3.4 *quasi-parahoric* defines level subgroups `𝒢°_x(O)⊆𝒦⊆𝒢_x(O)` on `O`-points. HS2.19 (line 1633) attributes to it "a smooth open subgroup scheme of the full fixer … containing the connected parahoric". That gloss is HS2.19's own definition, built from RG2.3.3's `𝒢_x` and `𝒢°_x`. Over `ℤ_p` the `O`-points do not determine the model, as RG2.3.3 itself notes.

One wording: "open subgroup schemes of RG2.3.3's `𝒢_x` containing `𝒢°_x`; their `ℤ_p`-points are the quasi-parahoric levels of RG2.3.4."

## C03 — HS2.20 item 2 is stated only for shtukas over v-sheaves of flat `O_E`-schemes, which is the consumer's case

The construction needs no flatness and no scheme. DvHKZ (4.3.1), p. 37, gives a map `Sht_(𝒢,μ)→[M^v_(𝒢,μ)/𝒢^♢]` from the stack of `𝒢`-shtukas with one leg bounded by `μ`, natural in `𝒢`. Stating item 2 on that stack would put it in this roadmap's generality, with the scheme case as its pullback.

## C04 — Two clauses of the new sections belong by subject to other roadmaps

- The étale exact sequence `1→G°→G^fix→i_*π₀(G^fix)→1` over `Spec ℤ_p` in HS2.20(1) is Bruhat–Tits group-scheme theory. It would sit at the end of ReductiveGroupsPartII RG2.3, beside the RG2.3.8 this pull request adds.
- The rigidity "de Rham at one classical point is de Rham" in HS2.19(3) is relative `p`-adic Hodge theory (Liu–Zhu). It would sit at the end of PadicHodgeTheory Layer 7. That layer states de Rham lisse sheaves (§7.2) but no rigidity.

Moving them is optional. Both suppliers are already extended by this pull request.

## C05 — Two terms in HS2.19 are used without definition

- "`(G,{μ})` of abelian type" (item 5) is a local notion: a central lift of Hodge type (PaRa26 Definition 2.1.3, p. 6). It appears nowhere else in this README or its suppliers.
- "a de Rham pro-étale `𝒢(ℤ_p)`-torsor bounded by `μ`" (item 3) leaves the sign open. HS2.11 assigns Hodge type `(μ′)⁻¹` to points of the cell of type `μ′`.

One sentence each would settle them.

## C06 — DiamondsAndVStacksPartII §D10.11 is cited by HS2.19 and HS2.20, and the new supplier-contract line says it is "used in HS2.19 and HS2.20", but no statement of either section uses formal schemes

Full faithfulness of `𝔛↦𝔛^♢` on flat normal formal schemes is the consumer's step from v-sheaves to formal schemes (ShimuraVarietiesPartII §1.7). Either drop it from the two *Needs:* lines and from line 2746, or say which clause uses it.

## C07 — The description does not say that HeckeStacksAndLocalShtukas gains a supplier

DiamondsAndVStacksPartII is a new supplier of this roadmap: it is absent from the README at the merge base. It now appears in the HS2.19–HS2.20 *Needs:* lines, the Layer HS2 dependencies and a new supplier-contract subsection. The description says this for other roadmaps but not for this one. Text to add: "HeckeStacksAndLocalShtukas gains DiamondsAndVStacksPartII (§§D9.8 and D10.11) as a supplier, named in the Layer HS2 dependencies and in a new supplier-contract subsection."

## N01 — The Exact supplier contracts list only DiamondsAndVStacksPartII among the sections the new units cite

There is no row or sentence for ReductiveGroupsPartII §§RG2.3.3–RG2.3.4, GeometricSatakeAndFusion §4.17 (and §0.32, R04) or PadicHodgeTheory Layer 7. The existing rows for those suppliers name RG2.0, the GS4 Satake functor and PadicHodgeTheory §§0.1, 3.2–3.5, 7.1.

## Questions for the author

- Items 3 and 4 of HS2.19 are stated for quasi-parahoric `𝒢`, but PaRa24 §2.6.2 (p. 40) constructs the shtuka of a de Rham torsor for a parahoric model, and Corollary 2.7.10 (p. 50) is a Tannakian consequence stated in that setting. Which source, or which derivation, gives them for a disconnected quasi-parahoric? I did not read DvHKZ §3, which treats quasi-parahoric shtukas, far enough to tell.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS2.19(1), class of `b` | `G_m`, `μ=id`; `GL_2`, `μ=(1,0)` | `B(G,μ)`: `κ(b)=+1` (`b=p`); nonempty towers (HS2.1, HS2.10): `κ(b)=−1`; for `GL_2` the two classes are disjoint | empty for every allowed `b`: R01 |
| HS2.19(1), generic fibre | `Res_(ℚ_{p²}/ℚ_p)T₁`, `π₀(𝒢)` diagonal in `Ω=(ℤ/2)²`, `μ=0`, `b=1` | `X_𝒢(1,0)(k)`: 2 points; `G(ℚ_p)/𝒢(ℤ_p)`: 1 point; `Π_𝒢=ℤ/2`; PaRa26 (1.0.2) gives 2 copies | fails: R02 |
| HS2.19(2), purity | `C⁺=O_C`; rank-two `C⁺`; product of points | hypotheses and conclusion as in PaRa26 Props 3.2.1–3.2.2, pp. 12–13; `G_m`: `Pic W(C⁺)=0` | sound |
| HS2.19(4), extension of maps | `X=Spec O_E`; normal flat finite type | PaRa24 Thm 2.7.7 (p. 48) for vector shtukas, Cor. 2.7.10 (p. 50) for isomorphisms of `𝒢`-shtukas; maps of torsors are isomorphisms | sound at parahoric level; question above |
| HS2.19(5), completions | `G_m`, `b=p⁻¹`; `p=2` | both completions `Spd O_Ĕ`; source also allows some `p=2` (Condition (B)), narrower here | agree; prekimberlite input missing: R03 |
| HS2.19(6), ad-isomorphism | `f:G_m→1`, `𝒢=G_(m,ℤ_p)`, `b=p⁻¹` | completions `Spd O_Ĕ` and `Spd Z̆_p⊗O_Ĕ=Spd O_Ĕ`; global map `ℤ×Spd O_Ĕ→Spd O_Ĕ` not iso | agrees with PaRa26 Prop. 5.3.1, p. 35 |
| HS2.19 Check 1 | `G_m`, `μ=id`, `b=p⁻¹` | `M^int=ℤ×Spd O_Ĕ`; fibres `ℚ_p^×/ℤ_p^×` as HS2.1 Check; `b∉B(G_m,μ)` | Check true; contradicts item 1 (R01) |
| HS2.19 Check 2 | ramified norm-one torus; `GL_n` lattice chain | `Ω=X_*(T)_I=ℤ/2=π₀`, `−1∉𝒯°(O)`; `π₁(GL_n)=ℤ` torsion-free so `π₀=1` | true |
| HS2.20(1), exact sequence | `GL_n`; `PGL₂` midpoint; base `ℤ_p[1/p]` | kernel `G°` (complement closed in special fibre); étale-local lifts from `G^fix(ℤ_p^ur)`; over `ℤ_p[1/p]` quotient trivial | true |
| HS2.20(2), local-model maps | `G°→G^fix`, `μ` minuscule | DvHKZ (4.3.1), p. 37, 2-commutative; needs `M^v_(G°,μ)=M^v_(G^fix,μ)`: GS0 §0.32, not §4.17 | R04, C03 |
| HS2.20 Check 1 | `GL_n` | `Ω_tors=0`, so `π₀(G^fix)=1`, `G°=G^fix` | true |
| HS2.20 Check 2 | `PGL₂`, edge midpoint | `det[[0,1],[p,0]]=−p`, `κ=1∈ℤ/2`; normalises Iwahori; index 2; `π₀=ℤ/2` | true |
| Sample: BunGAndNewtonStrata §1.23 | `B(G_m,{id})` | `{κ(b)=1}={[p]}`; `B(G_m,{id}⁻¹)={[p⁻¹]}` | supports R01 |
| Sample: PadicHodgeTheory Layer 7 | §7.2, S13 Def. 8.3 | de Rham lisse sheaves on smooth adic spaces; no one-point rigidity statement | rigidity is HS2.19's own target (C04) |
| Scope line 2543 | HS2.19(5), HS2.20(2) | "integral local models outside comparison scope" against a completion comparison with `M^v` | C01 |
| Added list lines 1725, 2537, 2746 | consumer lines 296, 329, 655, 951 | 1725 and 2537 true; 2746 true for D9.8, "used in" false for D10.11 | C06 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS2.19 | ReductiveGroupsPartII §RG2.3.4 *quasi-parahoric* | yes | partly | levels on `O`-points, not group schemes (C02) |
| HS2.19 | ReductiveGroupsPartII §RG2.3.3 *bruhat-tits-group-scheme* | yes | yes | full fixer `𝒢_Ω`, identity component |
| HS2.19 | DiamondsAndVStacksPartII §D9.8 | yes | no | defined for prekimberlites; `M^int` not shown one (R03) |
| HS2.19 | DiamondsAndVStacksPartII §D10.11 | yes | not used | C06 |
| HS2.19 | GeometricSatakeAndFusion GS4 §4.17 | yes | no | connected parahoric only (R04) |
| HS2.19 | PadicHodgeTheory Layer 7 | yes | partly | de Rham objects yes; rigidity no (C04) |
| HS2.19 | BunGAndNewtonStrata Layer 1 (§1.23) | yes | yes | `B(G,{μ})`; class must be `B(G,μ⁻¹)` (R01) |
| HS2.20 | ReductiveGroupsPartII §§RG2.3.3–RG2.3.4 | yes | yes | `G^fix`, `G°`; quasi-parahoric as C02 |
| HS2.20 | GeometricSatakeAndFusion GS4 §4.17 | yes | no | equality `G°`/`G^fix` is GS0 §0.32 (R04) |
| HS2.20 | DiamondsAndVStacksPartII §D10.11 | yes | not used | C06 |

- Source locators checked against the text: all 12 in the changed passages (PaRa26: Def. 2.4.1 pp. 7–8, Props 3.2.1–3.2.2 pp. 12–13, Thm 2.5.5 p. 9, Prop. 5.3.1 p. 35, proof of Prop. 3.2.1 p. 12; PaRa24: Prop. 2.6.3 p. 40, Prop. 4.1.2 p. 77, Thm 2.7.7 p. 48, Cor. 2.7.10 p. 50, §4.9.1 p. 99; DvHKZ: Lemma 4.3.4 p. 39, (4.3.1) p. 37). Each also appears in ShimuraVarietiesPartII at the merge base, as the description says. A further 6 were read for the findings: PaRa26 (1.0.2) p. 3, Def. 2.1.3 p. 6, Thm 2.5.7 p. 10, Lemma 3.1.1 p. 12, Prop. 3.3.1 and §3.4 p. 14; PaRa24 §4.2 p. 77.
- Library at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): no shtuka, quasi-parahoric or kimberlite declaration, so there is no duplication.
- Cross-roadmap citations resolved on `main`: 11 (RG2.3.3, RG2.3.4, RG2.3.8, D9.4, D9.8, D10.11, GS §§0.32, 4.17, 4.18, PadicHodgeTheory Layer 7, BunGAndNewtonStrata §1.23), plus the consumer's citations of HS2.19–HS2.20 in ShimuraVarietiesPartII (lines 292–953, 1406–1408).
- Record: the merge-base README has 5 layers; the head removes or retitles none and removes no heading. The one line changed (2537) only grows at its end. HS2.19–HS2.20 follow HS2.18 at the end of Layer HS2.
- Automatic checks: the worker's run passed. A rerun of the gate gives every counter 0 except outside-folder (see below). Dependency check: `depcheck: 30 roadmaps, 158 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Merge order: HeckeStacksAndLocalShtukas 203, GeometricSatakeAndFusion 141, DiamondsAndVStacksPartII 143, PadicHodgeTheory 133, BunGAndNewtonStrata 201.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so there is no signature or padding probe.
- Previous review: it ended with no open finding, so nothing was carried over to check.
- Seeded sample: BunGAndNewtonStrata (Layer 1) and PadicHodgeTheory (Layer 7) fall in the changed text and are in the table. "Integral tensor generator", "Solid-dual Demazure generation", VStackSheavesAndLisseCategories and AutomorphicGaloisRepresentationsPartII lie in untouched passages that the change does not affect.

Downstream use: ShimuraVarietiesPartII §1.7, the comparison of the completions of `S_K` at `x` and of `M_loc` at `y`, has 4 clauses:
- the v-sheaf of the completion of `S_K` is the completion of `M^int` → the consumer's axiom (d);
- the completion of `M^int` is isomorphic to the completion of `M^v` → HS2.19(5), whose definition of completions needs R03;
- `M^v` is represented by `M_loc` → GeometricSatakeAndFusionPartII §§3.1, 7.6;
- v-sheaves to formal schemes → DiamondsAndVStacksPartII §D10.11.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata and GeometricSatakeAndFusion, the closest-roadmap lists, plus GeometricSatakeAndFusionPartII, DiamondsAndVStacksPartII and ShimuraVarietiesPartII. Shared objects and their owners:
- the v-sheaf local model: GeometricSatakeAndFusion (GS0 §0.32, GS4 §4.17), cited here and not restated;
- `B(G,μ)`: BunGAndNewtonStrata §1.23;
- integral local Shimura varieties, the component-group sequence and local-model maps: stated only here. No other roadmap on `main` or at an open head states them (searched with the repository's grep over all open heads).

The merge-order paragraph orders #4628 → #4629 → this pull request for this roadmap.

Source independence: changed passages only. 17 passages were compared with 3 sources (PaRa26, PaRa24, DvHKZ): the 12 locators above, plus HS2.19 items 2, 4 and 6, HS2.20 item 1, and the new supplier-contract line. The longest shared run outside formulas is 5 words, in hypotheses the mathematics forces. Largest share of the changed passages' locators: PaRa26, 5 of 12; roadmap-wide it is FS, as in earlier reviews. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: HS2.19–HS2.20 state Scholze's integral local Shimura varieties at quasi-parahoric level, with the purity, completion and ad-isomorphism results of Pappas–Rapoport (2024, 2026) and the local-model functoriality of Daniels–van Hoften–Kim–Zhang (2026). ShimuraVarietiesPartII uses them for canonical integral models. This rests on the README (HS2.19–HS2.20, Downstream consumers) and on PaRa26 §1.

## Not verifiable

- The journal data in the new references (J. Inst. Math. Jussieu 25 (2026); Math. Ann. 395 (2026)): only the arXiv versions cited for numbering were read.
- The exact connectedness hypothesis of Liu–Zhu's rigidity theorem in HS2.19(3): the README cites it only through PaRa24 Prop. 4.1.2, and the paper was not opened.

Automatic checks set aside as false positives:
- The changes-outside-the-folder check, rerun without this pull request's list of its own roadmap folders, counts the 41 changed files of the other folders it revises. Each of those folders has its own review.
- The citation resolver's lead `dim.trg` is Scholze's dimension notation, defined in DiamondSixOperations, and lies in untouched text.

## Source issues

- none

## For the human reviewers

- none
