# Review of ShimuraVarietiesPartII (pull request #4856 at 4276caa)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 8 lines changed since `49066d8`. The change renumbers the citation of the stable-lattice statement for full fixers from ReductiveGroupsPartII §RG2.3.8 to §RG2.3.10 in §5.4, in the Layer 5 Dependencies and in the supplier contracts, and that is correct at this head. It does not touch §0.6, so the previous finding stands unrepaired: the route of the theorem on étale tensor sections uses Faltings's comparison theorem and Ogus's proper descent, which no section here or in any supplier states. There are one small correction and one format note, both carried; nothing is left for a human to decide.

## R01 (P2) — The route of the theorem of §0.6 uses Faltings's comparison theorem and Ogus's proper descent, which no section here or in any supplier states

Carried from the previous report; the text of §0.6 is the same at this head. An implementer of the theorem "étale tensor sections give isocrystal tensors" (§0.6, line 157) finds every other input of its route behind a section number, and these behind an author's name. The proof sketch (line 159) says that the log F-isocrystal "is associated with H¹_p in Faltings's sense, and Faltings's comparison theorem turns s into Frobenius-invariant parallel sections", and that "Ogus's proper descent for convergent isocrystals carries s₀ from U₀ to U"; the uniqueness clause uses a third fact of the same kind, that a morphism of convergent isocrystals vanishing at every closed point vanishes. The Needs line (line 161) cites for this part PadicDifferentialEquationsAndRigidCohomology §§RD.3.33–RD.3.35 and RD.5.107, CrystallineCohomology §CR.7.1, ShimuraCompactifications §7.36(d) and SchemeAndStackFoundations §4.20: these give the categories of convergent and log convergent (F-)isocrystals, log crystalline coefficients, the log Dieudonné crystal and de Jong's theorem. None states descent of morphisms of convergent isocrystals along a proper (hyper)covering, faithfulness of the fibres at closed points, or a comparison between sections of an étale local system and Frobenius-invariant parallel sections of an isocrystal. I searched again at this head, on `main` and at the open heads: Ogus's Theorems 4.5–4.6 appear only as a step inside PadicDifferentialEquationsAndRigidCohomology §RD.5.8c (étale descent, X smooth, Frobenius structures present); the proper descent of §RD.5.74 and of CrystallineCohomologyPartII is a spectral sequence for cohomology, not descent of morphisms of isocrystals; Faltings's association is stated nowhere. HT uses exactly these inputs (Lemma A.4, Proposition A.6 and the proof of Corollary A.7, pp.38–39; `HT` lines 1746–1807). The comparison theorem is the substance of the proof, so the target cannot be planned from the sections it names.

The smallest change: give the three facts owners and cite them in the Needs line. Either state them in §0.6 beside the theorem, each with its hypotheses and the locators HT gives (the association of H¹_p with the log F-isocrystal of the semi-abelian extension on a semistable S with normal crossings boundary, and the resulting bijection between global sections of tensor constructions of the local system and Frobenius-invariant parallel sections on the formal charts; descent of morphisms of convergent isocrystals along a proper surjective map with its fibre square; faithfulness at closed points), adding Faltings 2002 and Ogus 1984 to the References; or add the two statements about convergent isocrystals as a new unit at the end of Layer RD.3 of PadicDifferentialEquationsAndRigidCohomology in this pull request (its References already list Ogus 1984) and cite it by its id, keeping Faltings's comparison here or in a supplier of p-adic comparison theorems.

## C01 — The alteration step of §0.6 does not say why the abelian scheme has a semi-abelian extension over the semistable compactifications

Carried from the previous report; the sentence is unchanged. The sketch (line 159) passes to "a proper truncated hypercovering U₁⇉U₀→U whose terms are dense opens of such schemes" and applies the semistable case to them. That case needs the pulled-back abelian scheme to extend to a semi-abelian scheme over each compactification, and de Jong's theorem chooses the compactification without reference to A. It is not automatic: for p≥5 the curve y²=x³+t is an elliptic curve over U=Spec W[t,1/t] (discriminant −432t², a unit), U is a dense open of the semistable P¹_W, and the reduction along t=0 is additive, becoming good only after t=u⁶. A clause saying how the alteration is chosen (for instance after a finite cover of U₀ trivializing the ℓ^n-torsion for a prime ℓ≠p with ℓ^n≥3, and a further alteration), with the section that gives the extension, would close it.

## N01 — One supplier id cited here is also added by another open pull request

AlgebraicModuliForArithmeticGeometry §7.10.3 (cited in the Needs lines of Layer 6, lines 1170 and 1192) is an id that another open pull request adds to the same supplier; the second to merge renumbers its addition and its citations. The other half of the previous note is settled: the stable-lattice unit is now §RG2.3.10, after the §RG2.3.8 and §RG2.3.9 that `main` has.

## Previous findings

- R01 — not repaired: "Faltings's comparison theorem turns s into Frobenius-invariant parallel sections … Ogus's proper descent for convergent isocrystals carries s₀ from U₀ to U" (§0.6, line 159, unchanged); Needs line unchanged. Written again as R01.
- C01 of the previous report — not repaired: "a proper truncated hypercovering U₁⇉U₀→U whose terms are dense opens of such schemes" (unchanged). Written again as C01.
- N01 of the previous report — partly repaired: "ReductiveGroupsPartII §RG2.3.10" now cites an id no other open pull request adds; §7.10.3 is still added twice. Written again as N01.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier / source / computed side | Result |
|---|---|---|---|---|
| §5.4 proof sketch, the lattice Λ₀ (citation changed to §RG2.3.10) | F=Q_p, G=G_2,Qp, x very special, ρ on V_2^0; G=G_m weight 1; GL₂ at the Iwahori midpoint | a lattice to which ρ extends as G_2^fix→GL(Λ_0), no tameness assumed | §RG2.3.10: any connected reductive G, any x, any ρ. G_m: Λ=O and ϖO both stable. Iwahori: O², O⊕ϖO stable; ϖO⊕O not, [[1,1],[0,1]](0,1)=(1,1), 1∉ϖO | agrees; hypotheses cover the use |
| §5.4 proof sketch, dual lattice stable | multiplier c on G_2^fix(Z̆_p); c on GSp(Λ)(Z̆_p) | c takes unit values on the bounded group, so Λ_0^∨ is stable | c(bounded subgroup)⊂ bounded subgroup of Q̆_p^× = Z̆_p^×; g·Λ^∨=c(g)(gΛ)^∨=Λ^∨ for c(g) a unit | agrees |
| Supplier contract for §RG2.3.10 (line 1380) | read against the unit at this head | finite extension F of Q_p, full fixer G_x, O_F-lattice stable under G_x(O_F̆); "no tameness, minuscule or closed-immersion hypothesis" | §RG2.3.10: K a model field, for a local field "stable under 𝒢_x(O_L), L=Ĕ"; same disclaimer; KZ §4.3.5 cited there too | agrees |
| §0.6 route (R01) | searched at this head, `main` and the open heads | Faltings's association and comparison; Ogus's proper descent; faithfulness at closed points | §§RD.3.33–RD.3.35, RD.5.107, CR.7.1, 7.36(d), 4.20: categories and de Jong only; §RD.5.8c uses Ogus 4.5–4.6 inside a sketch, X smooth | not supplied: R01 |
| §0.6 alteration step (C01) | y²=x³+t over W[t,1/t], p≥5 | terms are opens of semistable schemes to which the semistable case applies | Δ=−432t², unit on U; additive at t=0; good after t=u⁶ | step missing: C01 |

The rows for statements the change does not touch stand as in the previous review, of `49066d8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | ReductiveGroupsPartII §RG2.3.10 | yes | yes | stable lattice for the full fixer; the id follows §RG2.3.9 of `main` |
| §5.4 | PELModuli §§M4.5–M4.6, M6.1–M6.4 | yes | yes | unchanged citation; headings rechecked at this head |
| §5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | Zarhin's trick; unchanged citation |
| §5.4 | GeometricSatakeAndFusionPartII §§3.1, 7.6 and 7.9 | yes | yes | unchanged citation; §7.9 gives the irreducible, hence integral, geometric special fibre at very special level, §§3.1 and 7.6 the normal model with geometrically reduced special fibre |
| §5.4 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes | unchanged citation; §5.1 is Néron–Ogg–Shafarevich over a henselian discrete valuation ring, §5.2 isogeny invariance of good reduction |
| §5.4 | ShimuraCompactifications §7.36 | yes | yes | unchanged citation; part (c): a locally integral geometric special fibre makes the special fibre of each component over the completed maximal unramified ring irreducible |
| §5.4 | ShimuraVarieties §5.6 | yes | yes | unchanged citation; potential good reduction of CM abelian varieties at every finite place |
| Layer 5 Dependencies | ReductiveGroupsPartII §RG2.3.10 | yes | yes | as for §5.4 |
| Layer 5 Dependencies | the other supplier items of the line | yes | yes | unchanged since the review of `49066d8`; no citation of the README is unresolved at this head |
| Supplier contracts, ReductiveGroupsPartII | §RG2.3.10 | yes | yes | the contract sentence matches the unit |

- Source locators checked against the text: none new; the change alters no locator, and no target of the seeded sample other than through unchanged text falls in the changed passages (§5.3, §5.8, §5.10 of the sample are untouched).
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved: the 3 occurrences of §RG2.3.10, and the 7 other sections of the §5.4 Needs line; no citation of §RG2.3.8 for this statement remains in the README.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 37 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Change against `main`: no heading, layer or Lean declaration removed; the changes outside the folder are the pull request's other roadmap folders, among them the unit §RG2.3.10 added to ReductiveGroupsPartII with its list entries.
- Description against this head: it names no id of ReductiveGroupsPartII for this folder, so the renumbering contradicts none of its sentences; its sentences on this folder agree with the head.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared in the changed passages. One other open pull request changes this roadmap's folder and merges cleanly with this one.

Source independence: changed passages only; the 4 changed lines differ from the previous head in a section number alone, so no wording was added to compare; largest share KZ, as in the previous review; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers ReductiveGroupsPartIII §3.9 supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- Faltings 2002 (§5, Corollary 4) and Ogus 1984 (Theorems 4.1 and 4.6) were not opened: the README cites them through HT only, and R01 concerns their absence as stated sections, not their content.
- The description refers to a table of new units; the text of the description I was given holds no table, so the id it gives the stable-lattice unit could not be compared with §RG2.3.10.

## Source issues

- **Gap** in HT at the proof of Corollary A.7, p.39: the source says one may replace U and S by the terms of de Jong's hypercovering and their semistable compactifications; it should say why the abelian scheme extends to a semi-abelian scheme over those compactifications, as Proposition A.6 assumes; affects the proof.

## For the human reviewers

- none
