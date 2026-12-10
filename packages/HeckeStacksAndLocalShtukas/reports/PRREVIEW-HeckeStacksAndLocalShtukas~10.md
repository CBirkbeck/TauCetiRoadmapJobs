# Review of HeckeStacksAndLocalShtukas (pull request #4856 at 9a2c997)

**Verdict:** accepted

**Summary.** An incremental re-review of the 99 lines changed since `0eb9d1b`: the folder is accepted, with no finding, no small correction and no format note. The four findings of the previous review are repaired: HS2.19 now takes `[b]∈B(G,μ⁻¹)`, states the generic fibre as a disjoint union over `Π_𝒢`, states that `M^int` is a prekimberlite with reduction `X_𝒢(b,μ⁻¹)`, and cites GeometricSatakeAndFusion §0.32 for the local model of a quasi-parahoric. The repairs were checked against Pappas–Rapoport (2024, 2026), Daniels–van Hoften–Kim–Zhang, Gleason–Lim–Xu and the cited supplier sections, and introduce no new problem. Nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: item 1 reads "for `b∈G(Q̆_p)` with `[b]` in `B(G,μ⁻¹)`"; the Check adds that `b=p` lies in `B(G_m,μ)`, not `B(G_m,μ⁻¹)`, and gives the empty reduction.
- R02 — repaired: "Its generic fibre over `Spd Ĕ` is the disjoint union, over the classes `β` of `Π_𝒢` … at the levels `𝒢_β(ℤ_p)`", with the level `𝒢(ℤ_p)` only when `Π_𝒢` is trivial; the two-point instance is a Check.
- R03 — repaired: "It is a prekimberlite (**DiamondsAndVStacksPartII**, §D9.6) whose reduction is the affine Deligne–Lusztig variety `X_𝒢(b,μ⁻¹)`"; §D9.6 is in the *Needs:* line, PaRa26 Proposition 3.3.1 and §3.4 in the sources.
- R04 — repaired: `M^v_(𝒢,μ)` "equals that of `𝒢°_x` (**GeometricSatakeAndFusion**, §0.32), which is the integral local model of §4.17 for `𝒢°_x`"; HS2.20 item 2 cites §0.32 for `G°→G^fix`.
- C01 — repaired: the scope sentence now gives the v-sheaf local models to GeometricSatakeAndFusion (§§0.32 and 4.17) and says HS2.19–HS2.20 compare with them through formal completions and local-model maps.
- C02 — repaired: the quasi-parahoric model is defined from RG2.3.3's `𝒢_x` and `𝒢°_x`, and "`𝒢(ℤ_p)` is a quasi-parahoric level of §RG2.3.4".
- C03 — repaired: item 2 constructs `Sht_(𝒢,μ)→[M^v_(𝒢,μ)/𝒢^♢]` on the v-stack of shtukas, with the flat-scheme case as a pullback.
- C04 — not repaired: deferred (D01)
- C05 — repaired: abelian type is defined by a central lift of Hodge type; "bounded by `μ`" is fixed by Hodge type `μ⁻¹`, Hodge–Tate type `μ`, with the witness `ℤ_p(1)` for `G_m`, `μ(z)=z`.
- C06 — repaired: §D10.11 is gone from both *Needs:* lines, the Layer HS2 dependencies and the supplier-contract subsection.
- C07 — repaired: the description names DiamondsAndVStacksPartII (§§D9.6 and D9.8) as cited for the first time by HeckeStacksAndLocalShtukas.
- N01 — repaired: the supplier contracts gain rows for ReductiveGroupsPartII §§RG2.3.3–RG2.3.4, GeometricSatakeAndFusion §§0.31, 0.32, 0.37 and 4.17, and PadicHodgeTheory Layer 7.
- Question (items 3 and 4 for quasi-parahoric `𝒢`) — answered: the sources now add DvHKZ Corollary 3.3.9, p. 26, and Remark 4.1.3, p. 28, both of which treat quasi-parahoric models.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS2.19(1), class of `b` | `G_m`, `μ=id`, `b=p⁻¹` and `b=p` | `b=p⁻¹`: `g⁻¹p⁻¹σ(g)∈p⁻¹Z̆_p^×` for all `g`, reduction `ℤ`; `b=p`: `p·unit∉p⁻¹Z̆_p^×`, empty | agrees with PaRa26 §2.4 (PaRa26 line 285) and HS2.1 |
| HS2.19(1), reduction | `G_m`; norm-one torus instance | `X_𝒢(p⁻¹,μ⁻¹)(k)=Q̆_p^×/Z̆_p^×`; `X_𝒢(1,0)(k)`: `σ(w)−w∈diag` for all `w∈Ω`, so `Ω/diag`, 2 points | PaRa26 (3.3.2), Prop. 3.3.1 (lines 564–570) |
| HS2.19(1), generic fibre | `Res_(ℚ_(p²)/ℚ_p)T₁`, `π₀(𝒢)=diag`, `μ=0`, `b=1` | `H¹(ℤ_p,𝒢)=diag_σ=ℤ/2`; `Ω_σ=Ω/diag`, image 0, so `Π_𝒢=ℤ/2`; integral side 2 points; `G(ℚ_p)=𝒢(ℤ_p)`, each `𝒢_β`-tower 1 point, sum 2 | agrees with PaRa26 Thm 4.5.1 (lines 1187–1191) |
| HS2.19(1), parahoric case | `𝒢` connected | `π₀=1`, `Π_𝒢=1`, one tower at level `𝒢(ℤ_p)` | recovers HS2.1 and HS2.10 |
| HS2.19(3), "bounded by `μ`" | `G_m`, `μ(z)=z`, `ℤ_p(1)`; abelian scheme | `D_dR(ℚ_p(1))` jumps at −1: type `μ⁻¹`; PaRa24 (2.6.4): `T_pA` gives `g∼diag(ξ⁻¹,…,1)=μ(ξ)⁻¹` for `μ=(1^(g),0^(g))`; `b=p⁻¹` as HS2.1 | consistent with HS2.11 (cell of type `μ′`) and PaRa24 Def. 2.6.6 |
| HS2.19(5), abelian type | `GL_h`, `μ_d` | embedding `(G₁,μ₁)↪(GL_h,μ_d)` and `(G₁^ad,μ₁^ad)≅(G^ad,μ^ad)` | PaRa26 Defs 2.1.1, 2.1.3 (lines 211–224) |
| Local model of quasi-parahoric `𝒢` | `𝒢°⊂𝒢⊂𝒢_x`, `μ` minuscule | §0.32: closure unchanged on replacing `𝓖` by `𝓖°` when `𝓖°` parahoric; §4.17 for `𝒢°_x` | supplied |
| HS2.20(2), map on `Sht_(𝒢,μ)` | `𝒢₁→𝒢₂`; `G°→G^fix` | DvHKZ §4.3: `Sht_(𝒢,μ)→[M^v/𝒢^♢]`, square (4.3.1) for a morphism of quasi-parahoric group schemes (lines 1492–1502) | as stated |
| Sample: BunGAndNewtonStrata §1.23 | `B(G_m,{id}⁻¹)` | `κ(b)=(μ⁻¹)♯=−1`: `{[p⁻¹]}` | defines `B(G,{μ})` for every class, so `B(G,μ⁻¹)` is supplied |

Every statement the change does not touch stands as in the previous review, of `0eb9d1b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS2.19 | ReductiveGroupsPartII §RG2.3.3 (*bruhat-tits-group-scheme*, *parahoric-group-scheme*) | yes | yes | `𝒢_Ω`, `𝒢°_Ω` as smooth affine models |
| HS2.19 | ReductiveGroupsPartII §RG2.3.4 (*quasi-parahoric*) | yes | yes | levels `𝒢°_x(O)⊆𝒦⊆𝒢_x(O)` |
| HS2.19 | DiamondsAndVStacksPartII §D9.6 | yes | yes | prekimberlite, reduction a perfect scheme |
| HS2.19 | DiamondsAndVStacksPartII §D9.8 | yes | yes | formal neighbourhood of a locally closed subset of the reduction of a prekimberlite |
| HS2.19 | GeometricSatakeAndFusion §0.31 | yes | yes | Witt affine Grassmannian of a smooth affine model |
| HS2.19 | GeometricSatakeAndFusion §0.32 | yes | yes | minuscule closure unchanged from `𝓖` to `𝓖°` |
| HS2.19 | GeometricSatakeAndFusion §0.37 | yes | yes | admissible label sets and loci |
| HS2.19 | GeometricSatakeAndFusion §4.17 | yes | yes | local model of a connected parahoric |
| HS2.19 | PadicHodgeTheory Layer 7 | yes | yes | de Rham lisse sheaves (§7.2); rigidity is D01 |
| HS2.19 | BunGAndNewtonStrata Layer 1 (§1.23) | yes | yes | `B(G,{μ})` for any class |
| HS2.20 | ReductiveGroupsPartII §§RG2.3.3–RG2.3.4 | yes | yes | `G^fix`, `G°` |
| HS2.20 | GeometricSatakeAndFusion §§0.32, 4.17 | yes | yes | equality of local models for `G°→G^fix` |

- Source locators checked against the text: the 9 the change adds (PaRa26 Defs 2.1.1 and 2.1.3, pp. 5–6; Lemma 3.1.1, p. 12; Prop. 3.3.1 and §3.4, pp. 14–15; Thm 4.5.1, p. 29; GLX Thm 3.7, p. 21; DvHKZ Cor. 3.3.9, p. 26; Remark 4.1.3, p. 28), with printed page numbers read from the running heads, and PaRa24 §2.6 (Defs 2.6.4–2.6.6, pp. 40–41) and DvHKZ (4.3.1), p. 37, for the conventions.
- Cross-roadmap citations resolved on `main`: 12, in the table above; the consumer's citations of HS2.19–HS2.20 in ShimuraVarietiesPartII still resolve.
- Library at the pins: `Suggested.lean` is unchanged and declares nothing; no signature or padding probe applies.
- Record: no layer or heading removed or retitled; the change lies in HS2.19–HS2.20, the Layer HS2 dependencies, one scope sentence, three new supplier-contract rows and the DiamondsAndVStacksPartII subsection.
- Automatic checks: the worker's run passed. A rerun gives every counter 0 except the changes-outside-the-folder counter (below). Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output.
- Seeded sample: BunGAndNewtonStrata (Layer 1) falls in the changed text and is in the table; the other targets lie in untouched passages.
- Pull request text: the description's sentences on this roadmap (the scope sentence, the source exceptions of §HS2.19, the new supplier DiamondsAndVStacksPartII §§D9.6 and D9.8, the merge order) agree with this head.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion; the v-sheaf local model and the admissible loci are GeometricSatakeAndFusion's (§§0.32, 0.37, 4.17) and `B(G,μ)` is BunGAndNewtonStrata's (§1.23), both cited here and not restated; integral local Shimura varieties of quasi-parahoric models are stated only here.

Source independence: changed passages only. 11 passages compared with 4 sources (PaRa26, PaRa24, DvHKZ, GLX): the 9 new locators, the definition of `𝒢_β` and the Check on `Π_𝒢`; none shared beyond formulas. Largest share of the changed passages' locators: PaRa26, 6 of 9; roadmap-wide it is FS, as in earlier reviews. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: HS2.19–HS2.20 state Scholze's integral local Shimura varieties at quasi-parahoric level, with the purity, completion and ad-isomorphism results of Pappas–Rapoport (2024, 2026) and the local-model functoriality of Daniels–van Hoften–Kim–Zhang (2026). ShimuraVarietiesPartII uses them for canonical integral models. This rests on the README (HS2.19–HS2.20, Downstream consumers) and on PaRa26 §1.

## Not verifiable

- The journal data in the references (J. Inst. Math. Jussieu 25 (2026); Math. Ann. 395 (2026)): only the arXiv versions cited for numbering were read.
- The exact connectedness hypothesis of Liu–Zhu's rigidity theorem in HS2.19(3): the README cites it only through PaRa24 Prop. 4.1.2, and the paper was not opened.

Automatic checks set aside as false positives: the changes-outside-the-folder check, rerun without this pull request's list of its own roadmap folders, counts the changed files of the other folders it revises, each of which has its own review; the citation resolver's lead `dim.trg` is Scholze's dimension notation, defined in DiamondSixOperations, in untouched text.

## Source issues

- **Misprint** in DvHKZ at the proof of Corollary 3.3.9, p. 26: the source says the result follows from the exact sequence and Corollary 3.3.9 itself; it should be Corollary 3.3.8; affects nothing.

## For the human reviewers

- none
