# Review of HeckeStacksAndLocalShtukas (pull request #4856 at 805936a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 146 changed lines since `cc01c42`. It checked the repaired sections HS2.19–HS2.20, the added list lines and the rewritten scope sentence against Pappas–Rapoport (2026), Gleason–Lim–Xu, Daniels–van Hoften–Kim–Zhang and the cited supplier sections. The four findings of the previous review are repaired: the class of `b` is `B(G,μ⁻¹)`, the generic fibre is the disjoint union over `Π_𝒢`, the prekimberlite structure and its reduction are stated, and the quasi-parahoric local model is cited to GeometricSatakeAndFusion §0.32. No finding remains, and there is no small correction and no format note. One earlier small correction stays deferred to other folders. Nothing is left for a human to decide.

## Previous findings

- R01 — repaired: item 1 now reads "for `b∈G(Q̆_p)` with `[b]` in `B(G,μ⁻¹)`", the *Needs:* line names `B(G,μ⁻¹)`, and the first Check records that `b=p` lies in `B(G_m,μ)` and gives the empty space.
- R02 — repaired: item 1 states the generic fibre as "the disjoint union, over the classes `β` of `Π_𝒢`", of the towers at the levels `𝒢_β(ℤ_p)`, with the case of trivial `Π_𝒢` separate; PaRa26 Theorem 4.5.1, p. 29, and Lemma 3.1.1, p. 12, are cited, and the Weil-restriction torus is a Check.
- R03 — repaired: item 1 states "It is a prekimberlite (**DiamondsAndVStacksPartII**, §D9.6) whose reduction is the affine Deligne–Lusztig variety `X_𝒢(b,μ⁻¹)`", defines that variety, and gives the route through item 2; §D9.6 is in the *Needs:* line.
- R04 — repaired: the opening paragraph defines `M^v_(𝒢,μ)` as a closure in the integral Grassmannian of `𝒢` and cites §0.32 for its equality with that of `𝒢°_x`; HS2.20 item 2 cites §0.32 for `G°→G^fix`; both *Needs:* lines and the Layer HS2 dependencies name it.
- C01 — repaired: the scope sentence now gives the v-sheaf local models to GeometricSatakeAndFusion and says how HS2.19–HS2.20 use them.
- C02 — repaired: the gloss is now attributed to §RG2.3.3, and §RG2.3.4 is cited only for the level `𝒢(ℤ_p)`.
- C03 — repaired: HS2.20 item 2 is stated on the stack `Sht_(𝒢,μ)`, with the scheme case as a pullback.
- C04 — not repaired: deferred (D01)
- C05 — repaired: item 5 defines abelian type by a central lift of Hodge type, and item 3 says when a torsor is bounded by `μ`, with the `ℤ_p(1)` instance.
- C06 — repaired: §D10.11 is gone from both *Needs:* lines and from the supplier-contract subsection.
- C07 — repaired: the description names DiamondsAndVStacksPartII §§D9.6 and D9.8 as a roadmap cited for the first time by HeckeStacksAndLocalShtukas.
- N01 — repaired: the supplier contracts gain rows for ReductiveGroupsPartII §§RG2.3.3–RG2.3.4, GeometricSatakeAndFusion §§0.31, 0.32, 0.37 and 4.17, and PadicHodgeTheory Layer 7.
- The question on items 3 and 4 for disconnected quasi-parahorics — answered: the source line now cites DvHKZ Corollary 3.3.9, p. 26, and Remark 4.1.3, p. 28, and both say what is used.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS2.19(1), class of `b` | `G_m`, `μ=id` | `B(G_m,μ⁻¹)={[p⁻¹]}`; HS2.1 and HS2.10 nonempty at `b=p⁻¹`; PaRa26 §2.1 assumes `B(G,μ⁻¹)` | agree |
| HS2.19(1), reduction | `G_m`, `b=p⁻¹` and `b=p` | `g⁻¹p⁻¹σ(g)∈p⁻¹Z̆_p^×` for all `g`: `Q̆_p^×/Z̆_p^×=ℤ`; `g⁻¹pσ(g)∈pZ̆_p^×`, never in `p⁻¹Z̆_p^×`: empty | agrees with PaRa26 Prop. 3.3.1, (3.3.2) |
| HS2.19(1), generic fibre | `Res_(ℚ_(p²)/ℚ_p)T₁`, `π₀(𝒢)=diag`, `μ=0`, `b=1` | `(1−σ)Ω=diag`, so `Ω_σ=ℤ/2`; `Π_𝒢=ker(diag→Ω/diag)=ℤ/2`; left side 2 points; right side 2 towers of 1 point each | agree; PaRa26 Thm 4.5.1 |
| HS2.19(1), parahoric case | `𝒢` connected | `π₀=1`, `H¹(ℤ_p,𝒢)=0`, `Π_𝒢=1`: one tower at `𝒢(ℤ_p)` | agrees with HS2.1 |
| HS2.19(1), `𝒢_β` | torus example, `β≠0` | `𝒢_β(Z̆_p)=γ̇𝒢(Z̆_p)γ̇⁻¹`; for a torus `𝒢_β(ℤ_p)=𝒢(ℤ_p)=G(ℚ_p)`; generic fibre of the twist is `G` since `β↦0` | sound; PaRa26 §§4.3, 4.6 |
| HS2.19(3), bounded by `μ` | `G_m`, `μ(z)=z`, `ℤ_p(1)` | `D_cris(ℚ_p(1))=(Q̆_p,p⁻¹σ)`, so `b=p⁻¹`; Hodge filtration jump at `−1`: type `μ⁻¹`; HS2.11 gives `(μ′)⁻¹` and `μ′` | consistent |
| HS2.19(3)–(4), quasi-parahoric | disconnected `𝒢` | DvHKZ Cor. 3.3.9: `Sht_(𝒢,μ,δ=1)` over `Spd E` is `[Gr_(G,μ⁻¹)/𝒢(ℤ_p)]`; Remark 4.1.3 reduces to PaRa24 Thm 2.7.7 | supported |
| HS2.19(5), abelian type | `G₁=G`; torus | definition reduces to Hodge type; a torus has trivial adjoint datum, lift `G₁=1`; matches PaRa26 Defs 2.1.1, 2.1.3 | agrees |
| HS2.19(5), completions | `G_m`, `b=p⁻¹` | completion of `ℤ×Spd O_Ĕ` at a point: `Spd O_Ĕ`; local model `Spd O_Ĕ` | agree; D9.8 applies by item 1 |
| HS2.19 Check 3 | as row 3 | `κ(G(ℚ_p))⊂Ω^σ=diag=π₀(𝒢)`, so `G(ℚ_p)=𝒢(ℤ_p)`: 1 point; `X_𝒢(1,0)(k)=Ω/diag`: 2 points | true |
| HS2.20(1) | `GL_n`; `PGL₂` edge midpoint | `π₀=1`; `π₀=ℤ/2`; DvHKZ Lemma 4.3.4 gives both exact rows | true |
| HS2.20(2) | `G°→G^fix`, `μ` minuscule | §0.32: closure unchanged from `𝓖` to `𝓖°`; DvHKZ (4.3.1) 2-commutative, applied there to `G°→G` | supported |
| HS2.19 source line, `λ=μ⁻¹` | GLX Thm 3.7 | GLX: `b∈B(G,μ)`, reduction `X_μ(b)`; here `B(G,μ⁻¹)`, `X_𝒢(b,μ⁻¹)`; Conventions set `λ=μ⁻¹` for GLX statements | same object |
| Sample: BunGAndNewtonStrata §1.23 | `G_m`, `{μ⁻¹}` | `κ(b)=(μ⁻¹)♯=−1`, Newton condition empty for a torus: `{[p⁻¹]}` | supports item 1 |
| Scope sentence | HS2.19(5), HS2.20(2) | owner of `M^v`: GeometricSatakeAndFusion §§0.32, 4.17; uses here: completions, local-model maps | consistent |
| Added list lines (dependencies, consumers, four contract entries, three references) | consumer's citations | ShimuraVarietiesPartII cites HS2.19 in the *Needs:* lines of its canonical-model sections and HS2.20 in its connected-level reduction; each contract row matches the cited section | true |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS2.19 | ReductiveGroupsPartII §RG2.3.3 *bruhat-tits-group-scheme*, *parahoric-group-scheme* | yes | yes | smooth model `𝒢_Ω` with fixer points, identity component `𝒢°_Ω` |
| HS2.19 | ReductiveGroupsPartII §RG2.3.4 *quasi-parahoric* | yes | yes | sandwich on `O`-points; used only for the level `𝒢(ℤ_p)` |
| HS2.19 | DiamondsAndVStacksPartII §D9.6 | yes | yes | prekimberlite, representable reduction, closed counit |
| HS2.19 | DiamondsAndVStacksPartII §D9.8 | yes | yes | formal neighbourhood of a locally closed subset of the reduction of a prekimberlite |
| HS2.19 | GeometricSatakeAndFusion GS0 §0.31 | yes | yes | Witt Grassmannian of any smooth affine model |
| HS2.19 | GeometricSatakeAndFusion GS0 §0.32 | yes | yes | minuscule closure unchanged from `𝓖` to `𝓖°` |
| HS2.19 | GeometricSatakeAndFusion GS0 §0.37 | yes | yes | `Adm(μ)` imported there from RG2.4; HS2.19 forms the double cosets itself |
| HS2.19 | GeometricSatakeAndFusion GS4 §4.17 | yes | yes | used for the connected parahoric `𝒢°_x` only |
| HS2.19 | PadicHodgeTheory Layer 7 | yes | yes | de Rham lisse sheaves (§7.2); the rigidity clause is D01 |
| HS2.19 | BunGAndNewtonStrata Layer 1 (§1.23) | yes | yes | `B(G,{μ})` for any class, here `{μ⁻¹}` |
| HS2.20 | ReductiveGroupsPartII §§RG2.3.3–RG2.3.4 | yes | yes | full fixer and identity component; the exact sequence is D01 |
| HS2.20 | GeometricSatakeAndFusion GS0 §0.32 | yes | yes | equality of the two local models |
| HS2.20 | GeometricSatakeAndFusion GS4 §4.17 | yes | yes | local model of `G°` |

- Source locators read in the text this round: 12 (PaRa26 (1.0.2) p. 3, Definitions 2.1.1 and 2.1.3 pp. 5–6, Theorem 2.5.5 p. 9, Lemma 3.1.1 p. 12, Proposition 3.3.1 and §3.4 pp. 14–15, Theorem 4.5.1 p. 29, Proposition 5.3.1 p. 35; GLX Theorem 3.7 p. 21; DvHKZ Corollary 3.3.9 p. 26, Remark 4.1.3 p. 28, (4.3.1) p. 37, Lemma 4.3.4 p. 39). The PaRa24 locators and PaRa26 Definition 2.4.1 and Propositions 3.2.1–3.2.2 stand in text unchanged since the previous review read them.
- Library at the pins: `Suggested.lean` is unchanged and declares nothing; the previous review's search found no shtuka, quasi-parahoric or kimberlite declaration, and the pins have not moved.
- Cross-roadmap citations resolved at this head: 13 (the table), plus the consumer's citations of HS2.19–HS2.20 in ShimuraVarietiesPartII; no other roadmap cites them, and no roadmap on `main` or at an open head states integral local Shimura varieties.
- Record: the README at the merge base has 5 layers; the head removes or retitles none and removes no heading. Two old lines change: the Downstream consumers paragraph grows by a sentence at its end, and the scope sentence is rewritten as the description says. HS2.19–HS2.20 follow HS2.18 at the end of Layer HS2 and carry no record line.
- Automatic checks: the worker's run on this head passed. Dependency check rerun: `depcheck: 30 roadmaps, 158 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; with no declaration there is no signature or padding probe.
- Seeded sample: BunGAndNewtonStrata (Layer 1, `B(G,μ⁻¹)`) falls in the changed text and is in the table. "Integral tensor generator", "Solid-dual Demazure generation", VStackSheavesAndLisseCategories and AutomorphicGaloisRepresentationsPartII lie in untouched passages the change does not affect.
- The description: its sentences on this roadmap (the scope sentence, the new §§HS2.19–HS2.20, the source exceptions for HS2.19, DiamondsAndVStacksPartII as a new supplier, the order against the two tree-wide pull requests) agree with the head.

Downstream use: ShimuraVarietiesPartII §1.7, the comparison of the completions of `S_K` at `x` and of `M_loc` at `y`, 4 clauses: the v-sheaf of the completion of `S_K` is the completion of `M^int` → the consumer's axiom (d), with `M^int` and its completion from HS2.19(1) and §D9.8; the completion of `M^int` is that of `M^v` → HS2.19(5); `M^v` is represented by `M_loc` → GeometricSatakeAndFusionPartII §§3.1, 7.6; v-sheaves to formal schemes → DiamondsAndVStacksPartII §D10.11, cited by the consumer.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata and GeometricSatakeAndFusion; the v-sheaf local model and the Witt Grassmannian are GeometricSatakeAndFusion's (§§0.31, 0.32, 4.17), `B(G,{μ})` is BunGAndNewtonStrata's (§1.23), both cited here and not restated; integral local Shimura varieties, their reduction and local-model maps are stated only here.

Source independence: changed passages only; 10 passages compared with 3 sources (PaRa26, GLX, DvHKZ), none shared beyond standard terms of at most 5 words; largest share PaRa26, 9 of the 19 locators of the changed passages; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: HS2.19–HS2.20 state Scholze's integral local Shimura varieties at quasi-parahoric level with the purity, reduction, generic-fibre and completion results of Pappas–Rapoport (2024, 2026) and the local-model functoriality of Daniels–van Hoften–Kim–Zhang (2026), used by ShimuraVarietiesPartII for canonical integral models. Rests on the README (HS2.19–HS2.20, Downstream consumers) and PaRa26 §1.

## Not verifiable

- The journal data of the three new references (Cambridge J. Math. 12, J. Inst. Math. Jussieu 25, Math. Ann. 395): only the arXiv versions cited for numbering were read.
- The exact connectedness hypothesis of Liu–Zhu's rigidity theorem in HS2.19(3): the README cites it through PaRa24 Proposition 4.1.2, and the paper itself was not opened.

Automatic checks set aside as false positives: the citation resolver's lead `dim.trg` is Scholze's dimension notation inside a formula in untouched text, not a Lean name.

## Source issues

- **Misprint** in DvHKZ at Corollary 3.3.9, printed page 26: the source says its proof follows from the exact sequence and Corollary 3.3.9 itself; it should be the preceding Corollary 3.3.8; affects nothing.

## For the human reviewers

- none
