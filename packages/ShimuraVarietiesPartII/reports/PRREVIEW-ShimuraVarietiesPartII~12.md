# Review of ShimuraVarietiesPartII (pull request #4856 at 49066d8)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 24 lines changed since `e022175`. The descent of étale tensor sections to convergent F-isocrystals (HT Corollary A.7) is now a theorem of §0.6 with the source's hypotheses, and PadicHodgeTheory §8.5 is described as it is, so the previous finding is repaired as a statement. Its new proof route, however, rests on Faltings's comparison theorem for an étale local system associated with a log F-isocrystal and on Ogus's proper descent for convergent isocrystals, which are named in prose only and which no roadmap states: one finding. There are one small correction (the route does not say why the abelian scheme extends semi-abelianly over the alterations) and one format note; nothing is left for a human to decide.

## R01 (P2) — The route of the new theorem of §0.6 uses Faltings's comparison theorem and Ogus's proper descent, which no section here or in any supplier states

An implementer of the theorem "étale tensor sections give isocrystal tensors" (§0.6, line 157) finds every other input of its route behind a section number, and these two behind an author's name. The proof sketch (line 159) says that the log F-isocrystal "is associated with H¹_p in Faltings's sense, and Faltings's comparison theorem turns s into Frobenius-invariant parallel sections", and that "Ogus's proper descent for convergent isocrystals carries s₀ from U₀ to U"; the uniqueness clause uses a third fact of the same kind, that a morphism of convergent isocrystals vanishing at every closed point vanishes. The Needs line (line 161) cites for this part PadicDifferentialEquationsAndRigidCohomology §§RD.3.33–RD.3.35 and RD.5.107, CrystallineCohomology §CR.7.1, ShimuraCompactifications §7.36(d) and SchemeAndStackFoundations §4.20. I read each at this head: §§RD.3.33–RD.3.35 define convergent (F-)isocrystals, their pullbacks and Zariski gluing, and the isocrystal of an F-crystal; §RD.5.107 defines log convergent isocrystals and their realization as log crystalline isocrystals; §CR.7.1 is log crystalline coefficients; §7.36(d) is the log Dieudonné crystal; §4.20 is de Jong's theorem. None states descent of morphisms of convergent isocrystals along a proper (hyper)covering, faithfulness of the fibres at closed points, or any comparison between sections of an étale local system and Frobenius-invariant parallel sections of an isocrystal. A search of every roadmap on `main` and at the open heads finds Ogus's Theorems 4.5–4.6 only as a step inside the proof sketch of PadicDifferentialEquationsAndRigidCohomology §RD.5.8c (étale descent of overconvergent F-isocrystals, X smooth), and Faltings's association nowhere; PadicHodgeTheory §8.4 is the smooth unramified case with constant coefficients and does not cover a semistable base with a log structure. HT uses exactly these inputs at these places: Lemma A.4 (association, by the argument of Faltings 1999 §6), Faltings 2002 §5 Corollary 4 in the proof of Proposition A.6, Ogus 1984 Theorems 4.6 and 4.1 in the proof of Corollary A.7 (`HT` lines 1746–1807, pp.38–39). The comparison theorem is the substance of the proof, so the target as written cannot be planned from the sections it names.

The smallest change: give the three facts owners and cite them in the Needs line. Either state them in §0.6 beside the theorem, each with its hypotheses and the locators HT gives (the association of H¹_p with the log F-isocrystal of the semi-abelian extension on a semistable S with normal crossings boundary, and the resulting bijection between global sections of tensor constructions of the local system and Frobenius-invariant parallel sections on the formal charts; descent of morphisms of convergent isocrystals along a proper surjective map with its fibre square; faithfulness at closed points), adding Faltings 2002 and Ogus 1984 to the References; or add the two statements about convergent isocrystals as a new unit at the end of Layer RD.3 of PadicDifferentialEquationsAndRigidCohomology in this pull request (its References already list Ogus 1984) and cite it by its id, keeping Faltings's comparison here or in a supplier of p-adic comparison theorems.

## C01 — The alteration step does not say why the abelian scheme has a semi-abelian extension over the semistable compactifications

The sketch of §0.6 (line 159) passes to "a proper truncated hypercovering U₁⇉U₀→U whose terms are dense opens of such schemes" and then applies the semistable case to them. That case needs the pulled-back abelian scheme to extend to a semi-abelian scheme over each compactification S_i, since the log Dieudonné crystal of ShimuraCompactifications §7.36(d) is attached to such an extension; de Jong's theorem (SchemeAndStackFoundations §4.20) chooses S_i without reference to A. It is not automatic: for p≥5 the curve y²=x³+t is an elliptic curve over U=Spec W[t,1/t] (discriminant −432t², a unit), U is a dense open of the semistable P¹_W with normal crossings boundary, and the reduction along t=0 is additive, becoming good only after t=u⁶. The source's proof of Corollary A.7 passes over the same point (see Source issues). A clause saying how the alteration is chosen (for instance after a finite cover of U₀ trivializing the ℓ^n-torsion for a prime ℓ≠p with ℓ^n≥3, and a further alteration), with the section that gives the extension, would close it.

## N01 — Two of the supplier ids cited here are also added by other open pull requests

Carried from the previous report: AlgebraicModuliForArithmeticGeometry §7.10.3 (cited in §6.3) and ReductiveGroupsPartII §RG2.3.8 (cited in §5.4) are ids that other open pull requests add to the same suppliers; the second to merge renumbers its addition and its citations.

## Previous findings

- R01 — repaired: "**Theorem (étale tensor sections give isocrystal tensors).** Let κ be a perfect field of characteristic p, S a flat normal W(κ)-scheme of finite type…"; the PadicHodgeTheory paragraph now describes §8.5 as the pointwise comparison. Its route raises R01 of this report.
- N01 of the previous report — repaired: "At the Tau Ceti pin: `TauCeti.AlgebraicGeometry.AbelianVariety` (TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean)"; no line numbers and no revision hash remain.
- N02 of the previous report — not repaired (nothing to change before one of the pull requests merges); written again as N01.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier / source / computed side | Result |
|---|---|---|---|---|
| §0.6 theorem, statement | HT A.2, A.5, Corollary A.7; Δ=∅; s the identity tensor of H¹⊗(H¹)^∨ | S flat normal finite type over W(κ), Δ relative Cartier, semi-abelian extension; unique s₀ with ξ^*s₀(W(κ′))=D_cris(ξ^*s) | `HT` lines 1727–1731, 1751–1755, 1794–1798, p.37–39: same hypotheses and conclusion. Identity tensor: s₀=id, unique | agrees |
| §0.6 theorem, convention of the comparison | G=μ_(p^∞) and G=Q_p/Z_p over O_K′ | H¹_ét=V_p^∨ compared with contravariant D | FiniteFlatGroups… §R07.4.19: D_cris(V_p(G)^∨)≅D(G_k); μ: Frobenius pσ, jump 1; covariant choice would give p⁻¹σ | agrees |
| §0.6 uniqueness clause | U=Spec W[x], closed point x=a∈κ′ | every closed point of the reduction is the reduction of some ξ | ξ: x↦[a] over W(κ′); in general a quasi-finite flat local curve through the point, normalized | true; the faithfulness it then uses is unowned (R01) |
| §0.6 route, semistable step and descent (R01) | read against every cited section | Faltings's association and comparison; Ogus's proper descent | §§RD.3.33–RD.3.35, RD.5.107, CR.7.1, 7.36(d), 4.20: none states them; `HT` lines 1746, 1780, 1803–1807 | not supplied: R01 |
| §0.6 route, alteration step (C01) | y²=x³+t over W[t,1/t], p≥5 | terms of the hypercovering are opens of semistable schemes to which the semistable case applies | Δ=−432t² a unit on U; at t=0 additive reduction; good after t=u⁶. No semi-abelian extension over P¹_W | step missing: C01 |
| §0.6 application to S_K⊗O_Ĕ | E unramified; E ramified of index e | flat, normal, finite type over O_Ĕ, hence over W(k) | O_Ĕ is finite free of rank e over W(k); Δ=∅, S=U | agrees |
| Contract sentence for PadicHodgeTheory §8.5 | endomorphism tensor; polarization | pointwise de Rham comparison; under good reduction the §R07.4.19 identification gives a Frobenius-invariant tensor with de Rham image t_dR | §8.5 at this head states both clauses; Checks: action of f on both sides; Weil pairing to Q_p(1) | agrees |
| Contract sentence for ShimuraCompactifications §7.36(d) | read at this head | complete local normal noetherian R, polarizable A, log Dieudonné crystal with Frobenius, Verschiebung, Hodge and weight filtrations | §7.36(d): same hypotheses; MP19 Proposition 1.3.5 at `MP19` line 652, printed p.14 | agrees |

The rows for statements the change does not touch stand as in the previous review, of `e022175`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.6 | ShimuraVarieties §7.0i | yes | yes | absolute Hodge tensors and their p-adic étale components |
| §0.6 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 | yes | yes | K/K₀ finite totally ramified, perfect residue field; D_cris(V_p(G)^∨)≅D(G_k)(W(k))[1/p] |
| §0.6 | ShimuraCompactifications §7.36(d) | yes | yes, over complete local normal rings and for polarizable A | the sketch says so; the global crystal on S is HT's reading of MP19 1.3.5 |
| §0.6 | CrystallineCohomology §CR.7.1 | yes | yes | finite locally free log crystals as coefficients |
| §0.6 | PadicDifferentialEquationsAndRigidCohomology §§RD.3.33–RD.3.35 and RD.5.107 | yes | yes for the categories; no descent, no faithfulness at closed points | R01 |
| §0.6 | SchemeAndStackFoundations §4.20 | yes | yes | de Jong 6.5 with a closed subset and a projective strict semistable pair; chooses nothing about A: C01 |
| §0.6 | MotivesAndAlgebraicCycles Layer 6 | yes | yes | unchanged since the review of `e022175`; existence rechecked |
| §0.6 | BunGAndNewtonStrata §0.8 | yes | yes | unchanged since the review of `e022175`; existence rechecked |
| Layer 0 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 | yes | yes | as for §0.6 |
| Layer 0 Dependencies | ShimuraCompactifications §7.36(d) | yes | yes | as for §0.6 |
| Layer 0 Dependencies | PadicDifferentialEquationsAndRigidCohomology §§RD.3.33–RD.3.35 and RD.5.107 | yes | yes for the categories | as for §0.6: R01 |
| Layer 0 Dependencies | SchemeAndStackFoundations §4.20 | yes | yes | as for §0.6 |
| Layer 0 Dependencies | PadicHodgeTheory §8.5 | yes | yes | now listed once, for §0.5: the pointwise comparison |
| Layer 0 Dependencies | the 26 other items of the line | yes | yes | unchanged since the review of `e022175`; existence of each rechecked at this head |

- Source locators checked against the text: 6 (HT A.2, Lemma A.4, Proposition A.6, Corollary A.7 and its proof, pp.37–39; MP19 Proposition 1.3.5, p.14), printed pages read from the running heads. No target of the seeded sample falls in the changed passages except through the Needs line of §0.5, which is unchanged.
- Library declarations opened at the pin: none; the change removes line numbers from the library citations and alters no name.
- Cross-roadmap citations resolved: 10 sections in 7 suppliers read at this head for §0.6; all 31 supplier items of the Layer 0 Dependencies resolve to an existing section.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 28 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Change against `main`: no heading, layer or Lean declaration removed; nothing changed outside the pull request's own roadmap folders.
- Description against this head: its sentences on this folder ("every contract that `main` declares but one becomes a citation"; "§0.6 states … Kisin–Madapusi Pera–Shin's Corollary A.7"; §§0.5, 1.1, 1.4 and 1.7 cite PadicHodgeTheory §8.5) agree with the head.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared in the changed passages. The theorem of §0.6 is stated in no other roadmap, open or on `main`, and Scope and ownership now names this roadmap as its owner. One other open pull request changes this roadmap's folder and merges cleanly with this one.

Source independence: changed passages only; 5 passages (the theorem of §0.6, the semistable step, the alteration step, the uniqueness clause, the contract sentence of §7.36(d)) compared with 2 sources (HT, MP19), none shared beyond formulas and a statement the mathematics forces; largest share KZ, as in the previous review; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers ReductiveGroupsPartIII §3.9 supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- Faltings 2002 (§5, Corollary 4) and Ogus 1984 (Theorems 4.1 and 4.6) were not opened: the README cites them through HT only, and R01 concerns their absence as stated sections, not their content.

## Source issues

- **Gap** in HT at the proof of Corollary A.7, p.39: the source says one may replace U and S by the terms of de Jong's hypercovering and their semistable compactifications; it should say why the abelian scheme extends to a semi-abelian scheme over those compactifications, as Proposition A.6 assumes; affects the proof.

## For the human reviewers

- none
