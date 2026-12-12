# Review of ShimuraVarietiesPartII (pull request #4856 at 37fb632)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `4276caa`: accepted. The previous finding is repaired: §0.6 now states the semistable case by Faltings's comparison and the descent and closed-point faithfulness theorem for convergent isocrystals as theorems with hypotheses and locators, and its alteration step says how the semi-abelian extension is obtained; the statements, the two new Checks and every new supplier citation were recomputed and hold. There are two small corrections (a sentence of Scope and ownership that gives the descent theorem a second home, and a description that does not mention the two new theorems), neither blocking; nothing is left for a human to decide.

## C01 — Scope and ownership says both that this roadmap owns the descent theorem and that it belongs to another roadmap

The paragraph of Scope and ownership (line 1320) lists among what this roadmap owns "the descent and closed-point faithfulness theorem for convergent isocrystals that its route uses (Layer 0)", and then ends: "The descent and closed-point faithfulness theorem of §0.6 belongs with the convergent isocrystals of PadicDifferentialEquationsAndRigidCohomology Layer RD.3 and is stated here in the generality its route uses." A reader who follows the second sentence to PadicDifferentialEquationsAndRigidCohomology finds no such statement: its Layer RD.3 defines the categories (§§RD.3.33–RD.3.35) and states neither descent of morphisms along a proper surjection nor faithfulness at closed points, and this pull request does not change that roadmap. The theorem as stated (any κ-scheme of finite type, any two convergent isocrystals) is not special to Shimura models, so the sentence is not a statement of generality either.

Either would do: drop the closing sentence, so that §0.6 is the one owner; or move the theorem to the end of Layer RD.3 of PadicDifferentialEquationsAndRigidCohomology in this pull request (its References already list Ogus 1984) and cite it from §0.6 by its id.

## C02 — The description does not say that §0.6 now states two further theorems and cites two new sources

The description says of this folder only: "§0.6 states `gap:cr-isocrystal-tensor-descent` (CrystallineCohomology), Kisin–Madapusi Pera–Shin's Corollary A.7: étale tensor sections give morphisms of convergent F-isocrystals." At this head §0.6 states two more theorems, which Scope and ownership lists as owned here, and the References gain two entries. A sentence after the quoted one would make it right, for instance: "§0.6 also states the semistable case by Faltings's comparison (HT Lemma A.4 and Proposition A.6) and descent and closed-point faithfulness for convergent isocrystals (Ogus 1984, Theorem 4.6), which its route uses; the route obtains the semi-abelian extension over the semistable alterations from the Siegel toroidal model (ShimuraCompactifications §§6.8 and 7.31, PELModuli §M2.8, AbelianSchemesAndArithmeticModuli §A2.8), and the References gain Faltings 2002 and Ogus 1984."

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "**Theorem (the semistable case, by Faltings's comparison).**" and "**Theorem (descent and closed-point faithfulness for convergent isocrystals).**" are stated in §0.6 with hypotheses, locators (Fal02, Ogu84, HT) and a route; the Needs line cites every section the route names.
- C01 of the previous report — repaired: "The S_i are chosen so that A extends to a semi-abelian scheme over them, which the semistable case needs and de Jong's theorem alone does not give"; the route goes through the Siegel toroidal model, and the curve y²=x³+t is a Check.
- N01 of the previous report — not repaired: deferred (D01)

## Verified sound

| Statement | Instances tried | Roadmap side | Source / supplier / computed side | Result |
|---|---|---|---|---|
| §0.6 semistable case, (a) | read against HT Lemma A.4 and Fal02 §5 | comparison maps from E on the period rings to H¹_p ⊗ those rings, on small affines, Galois- and Frobenius-compatible | HT line 1746: L and E^vlog associated, [Fal02, p.258]; Fal02 Remark 3 (p.257) Frobenius, Remark 5 (pp.258–259) maps E(A_crys,ε(R))→L⊗A_crys,ε(R) | agrees; direction of the map the same |
| §0.6 semistable case, (b) | S=U=Spec O_K; chart t_1⋯t_e=π, boundary t_1⋯t_r, r≥e | s gives s₀:1→D(A)^⊗ on U with ξ^*s₀(W(κ′))=D_cris(ξ^*s), K′/K finite | HT Prop. A.6 (lines 1757–1793): same chart, lift over W[[T]], t_i↦t_i^p, T↦T^p; Fal02 Cor. 4 p.256, Remark 1 p.257 | agrees; HT's s₀ on S restricts to U as stated |
| §0.6 semistable case, "not onto" | ordinary elliptic curve over O_K, V non-split | image of s↦s₀ is Q_p·id; slope-zero projector is Frobenius-invariant and not in the image | End_Gal(V)=Q_p (unique invariant line, characters differ); End_φ(D)=Q_p×Q_p; Hodge line v₀+v₁, both ≠0, e(v)=v₀∉Fil¹ | Check true |
| §0.6 descent theorem, (a) | X a point; X=A¹; X nonreduced | a morphism with zero fibres at all closed points is zero | image is a convergent isocrystal (abelian category, locally free) of rank 0 at every closed point, so 0; on ]x[_P horizontal maps of constant objects are constant | true |
| §0.6 descent theorem, (b) and hypercovering clause | X′=X; X′=X⊔X; X₁→X₀×_X X₀ surjective | bijection onto ψ with p₁^*ψ=p₂^*ψ; agreement on X₁ suffices; Frobenius-compatibility descends | X′=X: identity. X⊔X: ψ=(ψ₁,ψ₂), condition gives ψ₁=ψ₂. Closed points of X₀×_X X₀ lie under closed points of X₁, so (a) gives p₁^*ψ=p₂^*ψ; Fψ−ψF pulls back to 0 | follows from (a) and Ogus's theorem as cited by HT (line 1803) |
| §0.6 alteration step | y²=x³+t over W(κ)[t,1/t], p≥5 | no semi-abelian extension over P¹; S_i chosen through M̄ | Δ=−16·27·t²=−432t², 432=2⁴·3³ unit for p≥5; c₄=0, v(Δ)=2: additive; t=u⁶ gives y′²=x′³+1 | Check true; route: graph closure in S_i×M̄, idempotent extends over regular S_i (§6.8), kernel of 1−e a direct factor |
| §0.6 first theorem, pullbacks to U₁ agree | U₁ flat of finite type over O_K | both pullbacks have the pointwise property, so agree by uniqueness | a point ξ of U₁ maps to points of U₀ under both projections; closed points of the reduction lift to some ξ | holds; the semistable case is needed on U₀ only |
| §0.6 polarization step | A over normal U | A projective, hence polarized; (A×A^∨)⁴ principally polarized | §A2.8(1): projective over a Noetherian normal base; a relatively ample bundle gives a global polarization; §RD.5.116 then applies globally | holds |

The rows for statements the change does not touch stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | SchemeAndStackFoundations §4.20 | yes | yes | strict semistability over a trait and de Jong's Theorem 6.5 with a closed subset containing the special fibre |
| §0.6 | AbelianSchemesAndArithmeticModuli §A2.8 | yes | yes | part (1): an abelian scheme over a Noetherian normal base is projective |
| §0.6 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | Zarhin's trick for a polarized abelian scheme over any base |
| §0.6 | PadicDifferentialEquationsAndRigidCohomology §§RD.3.33–RD.3.35 | yes | yes | convergent (F-)isocrystals on a k-scheme of finite type, realization on a smooth formal lift, the point case, fibres at perfect points |
| §0.6 | PadicDifferentialEquationsAndRigidCohomology §RD.5.107 | yes | yes | unchanged citation |
| §0.6 | PELModuli §M2.8 | yes | yes | at neat level an algebraic space, smooth, separated, of finite type over the localization at the good primes |
| §0.6 | ShimuraCompactifications §6.8 | yes | yes | homomorphisms of semi-abelian schemes over a locally noetherian normal base extend uniquely from a dense open |
| §0.6 | ShimuraCompactifications §7.31 | yes | yes | normal projective flat toroidal model over the localization at p with its tautological degenerating families, level neat away from p |
| §0.6 | ShimuraCompactifications §7.36(d) | yes | yes | unchanged citation; polarizability now justified by §A2.8 |
| §0.6 | CrystallineCohomology §CR.7.1 | yes | yes | unchanged citation |
| §0.6 | ShimuraVarieties §7.0i; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19; MotivesAndAlgebraicCycles Layer 6; BunGAndNewtonStrata §0.8 | yes | yes | unchanged citations; headings rechecked at this head |
| Layer 0 Dependencies | AbelianSchemesAndArithmeticModuli §A2.8; PELModuli §M2.8; ShimuraCompactifications §§6.8 and 7.31 | yes | yes | as for §0.6 |
| Supplier contracts | PELModuli §M2.8; AbelianSchemesAndArithmeticModuli §A2.8; ShimuraCompactifications §§6.8 and 7.31 | yes | yes | each contract sentence matches the unit |

- Source locators checked against the text: 7. HT Lemma A.4 (p.38, `HT` line 1746), Proposition A.6 (pp.38–39, lines 1757–1793), Corollary A.7 and its proof (p.39, lines 1794–1807, citing Ogus's Theorems 4.6 and 4.1); Fal02 Corollary 4 (printed p.256, `Fal02` line 2828), Remark 1 (p.257, line 2845), Remark 3 (p.257, line 2865), Remark 5 (pp.258–259, lines 2888–2963). None of the seeded sample's targets lies in the changed passages.
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved: 14 sections in 9 roadmaps (the table above); no citation of the README is unresolved at this head.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 35 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Change against `main`: no heading, layer or Lean declaration removed; the files changed outside the folder since `4276caa` are in three of the pull request's other roadmap folders.
- Overlaps: one other open pull request changes this roadmap's folder and merges cleanly with this one; no id cited here is dropped by an open pull request.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared in the changed passages. A search of `main` and the open heads for proper descent of convergent isocrystals and for Faltings's comparison of local systems with isocrystals finds them stated only here.

Source independence: changed passages only; 7 passages compared with 2 sources (HT, Fal02), none shared (the chart, the lift and the Frobenius lift of the route are forced by the mathematics); Ogu84 could not be read; largest share KZ, as in the previous review; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers ReductiveGroupsPartIII §3.9 supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- Ogus 1984, Theorems 4.1 and 4.6: the text is behind a paywall and is cited by its locator; that Theorem 4.6 is proper descent for convergent isocrystals and that Theorem 4.1 gives the uniqueness was read in HT, proof of Corollary A.7, p.39, only.
- Whether Faltings 2002 uses the word "associated" for the relation of part (a): the recognised text of the scan does not show it on pp.257–259; HT uses it with that page, and the README defines the relation where it names it.

Automatic checks set aside as false positives: a run of the checks by hand reports the pull request's other roadmap folders as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- **Gap** in HT at the proof of Corollary A.7, p.39: the source says one may replace U and S by the terms of de Jong's hypercovering and their semistable compactifications; it should say why the abelian scheme extends to a semi-abelian scheme over those compactifications, as Proposition A.6 assumes; affects the proof.

## For the human reviewers

- none
