# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #5289 at 06d96a8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `95512ee`: step 1 of the proof sketch of §RD.7.23, one consumer line, one supplier-contract line, one reference, and the section number of one AdicSpacesPartIV citation. The two small corrections of the previous review that concerned this change are repaired (the consumer line now names §RD.6.99, and the naturality in `A` used by §RD.7.23 has a stated origin), and the repairs introduce no false statement. No finding; three small corrections (one on the description, two carried over in untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The description does not say that §RD.7.23 now cites Berthelot–Breen–Messing by locator alone

A reader of the description's note on sources is told which locators were read and that "The other locators are those the consumers' or suppliers' READMEs already gave; they were not read again." Step 1 of §RD.7.23 (line 14014) now cites Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7. The first is the locator FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.27 already gives (as 2.5.6(ii)); Proposition 3.3.7 is given by no README before this change, and the book is behind the publisher's paywall. The note on §RD.7.23 in the description also still gives the route without the source of the naturality.

The attribution itself checks out in a readable text: Panny–Robert–Sferlazza, Appendix B (the text FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.20 already links; line 1818 of its extraction) displays the chain `D(A(p)) ≅ 𝓔xt¹(A, O) ≅ R¹π_crys* O` and credits it to exactly these two results. A sentence in the description would do: "§RD.7.23 takes the naturality in `A` from Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7, cited by locator alone; the chain of isomorphisms is quoted with these locators in Panny–Robert–Sferlazza, Appendix B."

## C02 — Untouched text: the statements of §§RD.2.31–RD.2.33 and the overview still give the supplier's domain as finite extensions of `ℚ_p`

Raised by the three previous reviews and outside this change. §RD.2.31 (line 4503) still has "When `K` is a finite extension of `ℚ_p` (so `k` is finite)", and the overview (line 53) "for `K` finite over `ℚ_p` and an overconvergent lift", while the *Needs:* lines beside them cite NoncommutativeAndEquivariantIwasawa §F.6.2 for perfect residue fields. For a separate pull request: replace the clause by "When `k` is perfect".

## C03 — Untouched text: citations still quote NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2 under former titles

Also raised before. Eight lines quote "*Field Robba and étale prefix*" or "*Slope and local-monodromy prefix*"; the supplier's headings are "F.6.1 Field Robba and étale realization" and "F.6.2 Field slopes and local monodromy". For a separate pull request: quote the headings as they are.

## N01 — Step 3 of the proof sketch of §RD.7.23 is not a step of the proof

Carried over. It records what Katz–Messing's Theorem 2 does not give; it would read better as a remark after the sketch, so that the route has two steps.

## Questions for the author

- §RD.5.118 rests on de Jong's Proposition 6.4, which I could not read (behind a paywall; no cached text quotes it). Does it assume a perfect or an algebraically closed residue field, and does it allow any Frobenius lift preserving `O_K[[t]]`, as the unit does? Unchanged since the previous review.

## Previous findings

The previous review (of `95512ee`) had no finding; its other remarks, one by one:

- C01 — repaired: line 14043 now reads "uses the dense-open convergence criterion §RD.3.54 in its §3.4 and the bound of boundary breaks by formal slopes §RD.6.99 in its §§6.3–6.4", which that roadmap's §§6.3–6.4 confirm.
- C02 — repaired: step 1 now derives the naturality: the maps of the Berthelot–Breen–Messing isomorphism "restrict an extension of `A` by `O` to `A[p^∞]` and take its underlying `O`-torsor on `A`, and both commute with pullback"; line 14702 no longer says "functorially".
- C03 — not repaired (untouched text): C02 above.
- C04 — not repaired (untouched text): C03 above.
- N01 — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.7.23 step 1, naturality of `D(A[p^∞]) ≅ 𝓔xt¹(A,O) ≅ R¹f_crys* O_A` | `α = [n]`, `g ≥ 1` | `𝓔xt¹` is additive in `A`: `[n]^* = n`; on `H¹_crys`: `[n]^* = n`; both give `(T − n)^{2g}` | Agree; none |
| §RD.7.23 step 1, restriction to `A[p^∞]` is defined and natural | `β : A → B`, `β(A[p^∞]) ⊆ B[p^∞]` | Pull back by `β`, then restrict, equals restrict, then pull back by `β|A[p^∞]`; torsor of a pulled-back extension is the pulled-back torsor | Squares commute; none |
| §RD.7.23, CM Check against the new step | `y² = x³ − x` over `𝔽_5`, `α(x,y) = (−x,2y)` | `M(α)` on `W ⊕ W`: roots `±i` of `T² + 1` in `ℤ_5`; `P_α = T² + 1`; trace `0`, `deg α = 1` | Agree; none |
| §RD.7.23, wrong model: covariant identification | non-commuting `α, β` | Contravariant on both sides: `(αβ)^* = β^*α^*`; a covariant module gives the transpose, same characteristic polynomial | Statement insensitive; none |
| §RD.3.39 *Needs:*, AdicSpacesPartIV section number | README of AdicSpacesPartIV on main and at this head | §F1.2 spans lines 2806–2947, §F1.3 lines 2948–3267; the unit *Finite algebras over a dagger algebra are dagger algebras* is at line 3142 | §F1.3 is right; none |
| Consumer line 14043 | KloostermanSheavesAndBesselIsocrystals at this head | §6.3 (*Needs:* line 1302) and §6.4 (line 1332) cite §RD.6.99; §3.4 cites §RD.3.54 | True; none |
| Contract line 14702 | step 1 of §RD.7.23 | The line now attributes only the identification and rank `2g` to §§R07.2.10, R07.2.20, R07.2.27, and the naturality to §RD.7.23's own step | True; none |
| Reference entry, line 14912 | Lecture Notes in Math. 930 | Cited by step 1; same work as the supplier's reference "Berthelot–Breen–Messing 1982" | True; none |

The rows for untouched statements stand as in the previous review, of `95512ee`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.3.39 | AdicSpacesPartIV §F1.3 *Finite algebras over a dagger algebra are dagger algebras* | yes, on main | yes: a finite algebra over a `K`-dagger algebra is a `K`-dagger algebra, with its presentation | section number corrected from §F1.2 |
| §RD.3.39 | SchemeAndStackFoundations §0.14 *Finite etale algebras over a henselian pair* | yes, on main (§0.14 *Henselian pairs: characterisations, permanence, finite étale algebras, Elkik*) | yes: for a henselian pair `(R, I)`, base change is an equivalence from finite étale `R`-algebras to finite étale `R/I`-algebras; applied to `(A†, πA†)`, henselian by §RD.3.38 | the title names the statement inside §0.14; untouched by this change |
| §RD.7.23 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.27 | yes | yes: `R¹f_crys* O` of an abelian scheme over a smooth base is the Dieudonné crystal of `A[p^∞]` | naturality now derived in step 1 |
| §RD.7.23 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.10 | yes | yes: `M(G)` free of rank the height, comparison preserving the variance | |
| §RD.7.23 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.20 | yes | yes: the two normalisations agree `W`-linearly | |
| §RD.7.23 | AbelianSchemesAndArithmeticModuliPartII §F1.3 | yes, on main | yes: the Dieudonné map has the integer characteristic polynomial | |
| §RD.7.23 | AbelianSchemesAndArithmeticModuli §§A6.10, A6.11 | yes | yes: `P_α ∈ ℤ[X]` and `P_α = det(X − V_ℓα)` for `ℓ ≠ p` | |

- Source locators checked against a text: 1 (the attribution of the chain to Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7, in Panny–Robert–Sferlazza, Appendix B, line 1818 of its extraction). The seeded sample names only kinds of statement; none falls in a changed passage other than §RD.7.23, which was checked.
- Library declarations opened at the pin: none (the change names no declaration; `Suggested.lean` is unchanged).
- Cross-roadmap citations resolved: 8 supplier sections (table) and 3 consumer sections (KloostermanSheavesAndBesselIsocrystals §§3.4, 6.3, 6.4).
- Record: 8 layers at the merge base and at the head; 0 headings removed, 6 added, as in the previous review; this change adds or removes no heading.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error.
- Dependency check output: "depcheck: 37 roadmaps, 183 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Files changed outside the folder: only the roadmap folders the pull request names as its own (24 folders, 27 files); none outside `TauCetiRoadmap/`. Two other open pull requests conflict with this one in other folders (CstConjectureForDaggerVarieties, AutomorphicCongruences), not in this one; another open pull request also adds AlgebraicModuliForArithmeticGeometry §7.10.3, and the second to merge renumbers its addition and its citations.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); nothing shared.

Source independence: changed passages only; 1 passage (step 1 of the proof sketch of §RD.7.23) compared with 1 source (Panny–Robert–Sferlazza, Appendix B, the readable text for the Berthelot–Breen–Messing chain), none shared beyond the formula; Berthelot–Breen–Messing itself could not be read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (2001–2005); the new units supply results of Drinfeld–Kedlaya (2017), Abe–Esnault (2019), André (2002) and de Jong (1998) to the Bessel-isocrystal, potential-automorphy and pro-étale roadmaps that cite them. Rests on the README and the three sources read.

## Not verifiable

- Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7 (step 1 of §RD.7.23): behind the publisher's paywall; the chain and its attribution were read in Panny–Robert–Sferlazza, Appendix B, which does not describe the maps. That the maps are restriction and extension-to-torsor is the README's description; either way both constructions are natural.
- de Jong, *Homomorphisms of Barsotti–Tate groups and crystals in positive characteristic*, Proposition 6.4 (§RD.5.118): behind the publisher's paywall, cited by locator alone; not read.

## Source issues

- none

## For the human reviewers

- none
