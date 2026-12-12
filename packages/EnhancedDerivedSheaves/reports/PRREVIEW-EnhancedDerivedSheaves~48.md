# Review of EnhancedDerivedSheaves (pull request #5451 at 331e8ad)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `cf1c256`, and of the pull request's title and description against this head. The three small corrections of the previous review are repaired, and the repairs are mathematically right: the new statement of the universal property of stabilization is HA Corollary 1.4.4.5 with its hypotheses, its sketched derivation is sound, and GeneralizedCohomology G2.11 on main states everything the new bookkeeping lines attribute to it. The title and description agree with the head. No finding; one small correction (Joyal–Tierney is now named in §E0.9 without an entry in the References) and three format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — §E0.9 now names Joyal and Tierney's comparison, but the References have no entry for it

A reader who wants the proof of the essential-image clause of *catInfty_completeSegal* is told (proof route of §E0.9, line 307) that it is "the ∞-categorical form of Joyal and Tierney's model-categorical comparison of quasicategories with complete Segal spaces", and then finds no such work in `## References` (line 3261 on): the list has HTT, SAG, HA and seventeen others, none by Joyal and Tierney, and the route gives no title or year. HA Remark A.7.11 (p. 1440) refers to its bibliography item [83], A. Joyal and M. Tierney, *Quasi-categories vs Segal spaces* (2007). One entry for that paper at the end of the References, in the list's own form, would close the pointer; a locator inside it would have to be read from the paper, which I did not open.

## N01 — §E0.9 still writes "anima" (lines 298, 304, 305), a word used nowhere else in this README, whose Conventions call these objects spaces (`Spaces`); "complete Segal spaces" and "presheaves of discrete spaces" would match, and line 307 already says "complete Segal spaces".

## N02 — In §E0.9 (line 284, and the name *catInfty_compactlyGenerated*) "compactly generated" means presentable and `ω`-accessible, while the README's *IsCompactlyGenerated* (§E5:presentability.1) is a notion for stable categories; a clause saying which is meant would prevent the confusion.

## N03 — In the complete Segal condition (line 298) `Map(u, X)` applies `Map` to the spine inclusion u itself; the source of u (the spine) is meant.

## Previous findings

- none: the previous report (of `cf1c256`) had no finding R01, R02, …; it was an acceptance with three small corrections and three format notes, accounted for here.
- C01 of that report — repaired: line 307 now says HA proves the full faithfulness only (Proposition A.7.10), that Remark A.7.11 states the essential image without proof, and that the target includes the Joyal–Tierney comparison. The repair leaves the reference entry missing (C01 above).
- C02 of that report — repaired: the Layer E0 Dependencies (line 319) end with a sentence recording G2.11 for §E0.9, and the supplier table has a G2.11 row for §E0.9 (line 3250).
- C03 of that report — repaired: §E5:presentability.8 (line 1891) states `FunL(Sp(C_∗), D) ≃ FunL(C, D)` for stable presentable D with a derivation, and its *Needs:* (line 1901) adds *stabilization_stable*, *omegaInfinity* and *adjointFunctorTheorem*.
- N01–N03 of that report — not repaired; written again above as format notes.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| §E5:presentability.8, universal property of stabilization | `C = Spaces`, `D = Sp` | `FunL(Sp, Sp)` / `FunL(Spaces, Sp) ≃ Sp` by evaluation at the point; agrees with HA Corollary 1.4.4.6 | holds |
| same | `C = Δ[0]`, any stable D | `Sp(Δ[0]) = Δ[0]`, `FunL(Δ[0], D)` = initial objects of D, contractible / same on both sides | holds |
| same | `D = Δ[0]` | `FunL(Sp(C_∗), Δ[0]) ≃ ∗` / `FunL(C, Δ[0]) ≃ ∗` | holds |
| same, stability of D needed | `C = D = Spaces` | `FunL(Sp, Spaces) ≃ ∗`: `F(X) → F(0) = ∅` forces `F(X) = ∅` / `FunL(Spaces, Spaces) ≃ Spaces` | fails without stability; the README assumes it |
| same, against the source | HA Corollary 1.4.4.5, p. 157 | README: C presentable, D stable presentable, composition with `Σ^∞_+` / HA: the same hypotheses and map, `LFun(Sp(C), D) → LFun(C, D)` | matches |
| same, derivation on right adjoints | limit-preserving `G : D → C`, D stable | `G(0) = ∗`, so G lifts to `C_∗`; `G_n = G ∘ Σ_Dⁿ` satisfies `G_n ≃ Ω G_{n+1}` / tower limit of line 1690; right adjoint of `Σ^∞_+` is forget ∘ `Ω^∞` | sound |
| same, inputs named | *Needs:* line 1901 | *spectra*, *omegaInfinity*, *stabilization_stable* provided at line 1692; *adjointFunctorTheorem* at line 1166 / all four exist as targets | complete |
| *catInfty_completeSegal*, route | HA A.7.10, A.7.11, proof of A.7.10 | README: counit of `F ⊣ G` an equivalence, i.e. G fully faithful; image not proved in HA / HA: proof shows `F ∘ G → id` an equivalence; A.7.11 refers to [83] | matches; C01 for the reference entry |
| §E0.9 bookkeeping | line 319, line 3250, *Needs:* lines 296 and 309 | three uses of G2.11 named in both new lines / the same three in the two *Needs:* lines | consistent |

The rows of the previous review for statements the change does not touch stand as in the previous review, of `cf1c256`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E0.9, Layer E0 Dependencies, supplier table | GeneralizedCohomology G2.11 | yes, on main, "2.11 Enriched, quasicategorical and monoidal foundations (G2.11)" | yes: the homotopy (co)limit comparison of HTT 4.2.4.1 used to construct `Cat∞` colimits; `Δ[0]`/`Δ[1]` generate `Cat∞` by spines, finite cell attachment and filtered unions; the marked categorical simplicial model | Joyal–Tierney's comparison is not there and is owned by the target itself, as line 307 now says |
| §E0.9, Layer E0 Dependencies, supplier table | BordismFormalGroups F6.5 (as conduit) | yes, on main, "6.5 Local group actions and completion comparisons (F6.5)" | yes: it consumes G2.11's enriched, quasicategorical and monoidal foundations | — |
| §E5:presentability.8 | no other roadmap | — | — | internal names resolve to §E3 (*adjointFunctorTheorem*) and §E5:presentability.2 |

- Change read: 5 insertions and 4 deletions in `TauCetiRoadmap/EnhancedDerivedSheaves/README.md` since `cf1c256`; against main the folder has 59 insertions and 1 deletion (the Dependencies line, changed only by a sentence at its end), 3 headings added, none removed, no layer removed or retitled, `Suggested.lean` unchanged.
- Source locators checked against the text, 4: HA Proposition A.7.10 and Remark A.7.11 with the opening of the proof, p. 1440 (HA lines 55234–55244); HA Corollary 1.4.4.5 and its proof, p. 157 (HA lines 5922–5927); HA Proposition 4.8.2.18 and its proof, p. 722 (HA lines 27483–27491). The seeded sample (§§0.1–0.4) lies in untouched text the change does not bear on.
- The new clause of §E5:presentability.8 carries no source locator of its own and neither README of the pull request cites HA Corollary 1.4.4.5; it is derived in the text from *spectra*, *omegaInfinity* and *adjointFunctorTheorem*, and the derivation is checked in the table.
- Cross-roadmap citations resolved: 2 (table above), on main at `1635c47`.
- Pull request text: the title and the sentences on this folder (the three added sections; the Dependencies sentence and the table row for §E0.9; "nothing else in that folder changes"; "nothing changes outside the roadmap folder except the supplier additions") agree with the head; the diff outside the two folders of the pull request is empty.
- Overlaps: no id cited here is dropped by an open pull request, none dropped here, no id added twice; the open pull request that conflicts in this folder is listed in the description's shared-folders paragraph, which states the rule for it.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): exit 0, ten `sorry` warnings and nothing else.

Overlap check: read QuasicoherentSheavesOnPrestacks, DerivedInfinityCategories, PresheavesAndCompletions and PresentableInfinityCategories (open), DerivedModuleAlgebra, AnalyticStacks and SolidAnalyticRings (main), as in the previous review; the change adds no object: the universal property of stabilization is a clause of §E5:presentability.8, owned here; nothing else shared.

Source independence: 3 passages compared (changed passages only) with 1 source, HA: the route sentence of §E0.9 against Remark A.7.11 and the proof of A.7.10, the universal property against Corollary 1.4.4.5, its derivation against that corollary's proof; none shared beyond the forced "composition with `Σ^∞_+` … induces an equivalence"; largest share in the changed passages HA, 4 of 4 locators; contents not compared, no layer being added, removed or reordered.

Research link: the added sections state Lurie's results on compact objects of `Cat∞`, the complete Segal presentation (with Joyal–Tierney 2007), the closed structure of *PrL* and stabilization as `− ⊗ Sp` (HTT 2009, HA 2017); PresentableNCategories builds Stefanich's and Aoki's presentable (∞, n)-categories on them. Rests on both READMEs and on HTT and HA as read.

## Not verifiable

- Joyal–Tierney, *Quasi-categories vs Segal spaces*: not opened in this review; its existence and subject are taken from HA Remark A.7.11 and HA's bibliography item [83], and no locator inside it is asserted.

## Source issues

- none

## For the human reviewers

- none
