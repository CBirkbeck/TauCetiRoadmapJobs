# Review of EtaleDualityAndPerverseSheavesPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. The change replaces the declared supplier gap for the affine Lefschetz bound over a trait with citations of LefschetzPencilsAndVanishingCycles §6.7, which this pull request adds. That section exists at this head and states exactly what §5.5 uses, with the same dimension-function normalisation as §5.4 here and the supplier's own §6.2; the bound and its Checks hold on the trait, `𝔾_m` and closed-point test cases. Accepted with no finding. There is one small correction and two format notes, all but one about text the change leaves alone, and one question on whether Illusie's theorem covers traits that are not excellent. The previous review of this folder left no open finding, and the ownership overlap it deferred to PurityForFlatCohomology is now resolved on that roadmap's side. Nothing is left for a human to decide.

## C01 — Untouched text: four supplier contracts inherited from `main` still declare gaps

In `## Exact supplier contracts`, lines 1598, 1602, 1614 and 1632 still read "What … must provide (gap:…)". The gaps are for henselian quasi-excellence and catenarity, Elkik's finite-algebra equivalence, equicharacteristic Cohen coefficients and generic constructibility. The sections that rest on them therefore cite statements that no roadmap owns yet: for example §5.2 rests on the first, §1.6 on the second, §1.1 on the third and §4.1 on the fourth. The repair is the one this pull request makes for the trait bound. Each could be stated in its supplier as a new section at the end of the layer the contract names: the layers of SchemeAndStackFoundations holding §0.21 and §0.14, the layer of DeformationAndDerivedPatchingAlgebra holding §1.10, and the layer of EtaleCohomologyFoundations holding §F.3. Each would then be cited here. A statement special to this roadmap could be stated here instead. This belongs in a separate pull request.

## N01 — The changed source line in the supplier contracts still ends with extraction line numbers

The sentence on line 1650, "The source is Ill03, Théorème 2.4 … pp. 219, 224; ILO14 lines 10337, 10557.", already gives Remarque 1.1.3 and §3.3.2 with their printed pages. The trailing "ILO14 lines 10337, 10557" points into a text file that a reader does not have. It would be enough to drop that clause.

## N02 — Untouched text: about 110 other lines cite sources by extraction line number

For example, the Conventions (line 25: "ILO14 line 667") and §5.5 (line 841: "ILO14 lines 10337, 10552") give source locators of the form "ILO14 line N", and so do the SGA4, CS24, DJ97 and SGA4half citations. Those I read already give the theorem, section or printed page beside the line number. Dropping the "line N" clauses would be a separate pull request.

## Questions for the author

- Does Illusie 2003, Théorème 2.4, cover a trait that is not excellent? LefschetzPencilsAndVanishingCycles §6.7 now says that the trait "need be neither henselian nor excellent", and §5.5 here (line 841) states its consequence for every trait. ILO XV Remarque 1.1.3 says only "de type fini sur un trait", and the one use, in §5.6 through ILO XV 3.1.3, is over the spectrum of a Cohen ring, which is complete. If Illusie states the theorem for henselian or excellent traits, then restricting §5.5 to excellent traits would cost §5.6 nothing. The reduction from henselian traits to arbitrary ones is ind-étale and harmless. Ill03 is recorded as uncertified, so I could not open it.

## Verified sound

Earlier findings: the previous review (of the pull request that added this folder) had no open finding. Its R01 was already repaired there. Its deferred ownership remark D01 concerned PurityForFlatCohomology §§1.4–1.5, and that roadmap now cites this roadmap's §§7.1, 6.11, 6.12 and 7.3 for those statements instead of stating them (`TauCetiRoadmap/PurityForFlatCohomology/README.md:164–168` at #2272).

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Contract, line 1648 = LPV §6.7: `δ_X(R^q f_*F) ≤ f^*δ_X(F) − q` | X = S, Y = η, f = j, F = ℤ/n, n ≥ 2 | q=0: δ(j_*F)=1 (ℤ/n at η̄, s̄) vs 1; q=1: δ=0 (ℤ/n(−1) at s̄ only) vs 0; q≥2: R^q=0 | Holds; sharp at q = 0, 1 |
| Same | n = 1 | F = 0, δ_Y(F) = −∞; every R^q = 0, so −∞ ≤ −∞ | Holds (−∞ − q = −∞) |
| Same, wrong normalisation | constant δ_S = 0 on the trait | δ(R¹j_*F) = 0 against 0 − 1 = −1 | Fails, so δ_S(η)=1, δ_S(s)=0 is forced; 0 is no dimension function |
| Same | f : 𝔾_m,S → S, F = ℤ/n | δ_Y = 1+1 = 2; R¹ = ℤ/n(−1) at s, η: 1 = 2−1; R² = 0 (Gysin onto ℤ/n(−1)) | Holds; sharp at q = 1 |
| Same | j : 𝔸¹_S − {x₀} → 𝔸¹_S, x₀ = V(πt−1) | δ(x₀) = 1+0 = 1; R¹j_* = ℤ/n(−1) at x₀: 1 = 2−1 | Holds; "dimension of closure" (0 at x₀) is not the δ used |
| §6.7 δ against §5.4(1) f^*δ here | y ∈ Y over x ∈ X over x_S ∈ S | δ_S(x_S) + trdeg(k(x)/k(x_S)) + trdeg(k(y)/k(x)) = δ_S(x_S) + trdeg(k(y)/k(x_S)) | Equal (trdeg additive) |
| §6.7 δ against LPV §6.2 rectified δ | x over η with closure meeting X_s; x₀ above; x over s | trdeg+1 both; 0+1 = 1 both; trdeg both | Equal |
| §5.5 by the new route | X′ = strict localisation of 𝔸¹_S at origin of X_s, U = X′[1/t] | d = 2; δ_U(ℤ/n) − δ(origin) = 2 − 0 | Vanishing for q > 2 = d, as §5.5 states |
| §5.5, its Check (line 851) | X′ = S strictly henselian, U = η | d = 1; H¹ = ℤ/n(−1), H^q = 0 for q > 1 | Agrees with LPV §6.7's first Check |
| Overview, line 15 | LPV at this head | §0.10 (purity) and §6.7 (README line 3551) both present | True |
| Scope, line 1543 (ownership) | main and open heads, by object | only LPV §6.7 states the trait bound; EtaleCohomologyFoundations §F.3 has field-base Artin vanishing only | One owner |
| Source line 1650 | ILO14 XV 1.1.3 (line 10337), 3.3.2 (lines 10552–10561) | Remarque 1.1.3 on printed p. 219, 3.3.2 on p. 224, both citing Illusie 2003, 2.4 | Locators match |
| §5.4 (seeded sample; cited by the changed *Needs:*) | ILO14 XIV 2.5.1–2.5.2, 2.5.4; XVII 4.1.1–4.1.2 | Cor. 2.5.2 p. 216 (line 10198), Prop. 2.5.4 p. 217 (line 10258), XVII lines 13512, 13523 | Statements match; source misprint noted below |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.5 route and *Needs:* (lines 843, 845) | LefschetzPencilsAndVanishingCycles §6.7 | yes, at this head (README line 3551) | yes: any trait, finite-type X, affine finite-type f, constructible ℤ/n, n invertible | its first Check tacitly takes n ≥ 2, which is for that folder's review |
| §5.5 *Needs:* (line 845) | SchemeAndStackFoundations §2.15 | yes, on main (README line 5330) | yes: `etale_cohomology_limits`, for cofiltered limits of qcqs schemes with affine transitions | item unchanged |
| Layer 5 Dependencies (line 979) | LefschetzPencilsAndVanishingCycles §§0.10, 6.7 | yes | yes | §0.10 unchanged |
| Scope and ownership (line 1543) | LefschetzPencilsAndVanishingCycles §6.7 | yes | yes, as owner of the trait theorem | — |
| Exact supplier contracts (line 1648) | LefschetzPencilsAndVanishingCycles §6.7 | yes | yes; it restates §6.7, with δ_Y = f^*δ_X | — |
| Overview (line 15) | LefschetzPencilsAndVanishingCycles (§0.10, §6.7) | yes | yes | — |

- Source locators checked against the text: 9, namely ILO14 XV 1.1.1–1.1.3 (p. 219), 3.1.3–3.1.4 (p. 222, the trait is the spectrum of a Cohen ring) and 3.3.2 (p. 224); XIV 2.5.1, 2.5.2 (p. 216) and 2.5.4 (p. 217); and XVII 4.1.1–4.1.2.
- Library declarations opened: none needed. The change touches no Lean and names no library declaration, and `Suggested.lean` and `metadata.toml` are unchanged since the merge base.
- Cross-roadmap citations resolved: 6 (table above). I also read LPV §6.2 at this head for the normalisation and EtaleCohomologyFoundations §F.3 on main to rule out a second owner.
- Automatic checks rerun on this head: every check of this folder passes. Without the pull request's own list of folders, the run reports 24 of the other folders the pull request changes as changes outside the folder. This brief names all of them as the pull request's own, each with its own review, and the run recognises the LefschetzPencilsAndVanishingCycles change as a supplier addition. The four inherited gaps are C01.
- Dependency check (`--movable --pr 5304`), full output: `depcheck: 30 roadmaps, 151 edges, 0 problem(s)`. There is no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` exited 0. The only warnings are nine "declaration uses `sorry`" (lines 94, 117, 210, 254, 291, 311, 326, 349, 371). The file is unchanged, so the earlier binder check stands, and the elaborated signatures show no lost binder.
- Other open pull requests that change this folder (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) touch none of lines 15, 843, 845, 979, 1543, 1648 and 1650, and none conflicts in this folder. The description fixes the order #4172 → #4355 → #4628 → this pull request. LefschetzPencilsAndVanishingCycles has no §6.7 at #4355, #4396, #4628 or #4629, and its README on main names no §6.7 that the new id could be misread as.
- Title and description read against the head: the row "LefschetzPencilsAndVanishingCycles … §6.7 | EtaleDualityAndPerverseSheavesPartII (§6.7)" is true. The source of §6.7 is the locator of line 1650 here, as the notes say. "Every cited roadmap is on `main`" holds for this folder, and no supplier is added or dropped here: LefschetzPencilsAndVanishingCycles was already one. No sentence is contradicted.

Downstream use: §5.6 (Gabber's affine Lefschetz theorem, the route to the headline `affineLefschetz_strictlyLocal` of §5.7), at its trait step, 5 clauses: trait and finite-type model → §5.6 route (§0.5, ILO XV 3.1.3–3.1.4); affine open and its descent → LPV §6.7 (affine finite-type f); δ normalisation → §5.4(1) = LPV §6.7 formula; strict-local stalks → SchemeAndStackFoundations §2.15; the bound q > d → §5.5.

Overlap check: I read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles and AdicCoefficientsAndComparisonsPartII (scopes, for the object the change moves). The trait affine Lefschetz bound has one owner, LefschetzPencilsAndVanishingCycles §6.7, cited here. Nothing else touched by the change is shared, and PurityForFlatCohomology (#2272) cites §§6.11, 6.12, 7.1 and 7.3 here.

Source independence: changed passages only. I compared 6 passages (lines 15, 843, 845, 979, 1543, 1648–1650) with 1 source (ILO14 XV 1.1.1–1.1.3 and 3.3.2); they share nothing beyond the displayed inequality, which the mathematics forces. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the strict-local affine Lefschetz bound of Layer 5, which the changed citation supports, is Gabber's theorem of ILO14 Exposé XV (Illusie, Laszlo and Orgogozo, 2014). Layer 7's local Lefschetz is the input that Česnavičius and Scholze (2024; CS24 Theorem 3.2.4) use for purity of flat cohomology. The line rests on the README Summary and line 1530, and on ILO14 XV.

## Not verifiable

- Ill03 (Illusie 2003, Théorème 2.4) is recorded as uncertified, so its hypotheses on the trait were not read. It was checked only through ILO14 XV 1.1.3 and 3.3.2.
- The quoted description was cut off inside its table of declarations that are not closed. The rest was read from the pull request's present text, which may postdate this head.

## Source issues

- **Misprint** in ILO14 at Exposé XIV, Corollaire 2.5.2, p. 216: the displayed formula takes the transcendence degree of k(f(y)) over k(y); it should be that of k(y) over k(f(y)), as Proposition 2.5.1 and the proof require; affects nothing.
- **Misprint** in ILO14 at Exposé XIV, proof of Corollaire 2.5.2, p. 216: the proof invokes a "corollaire 2.5.1"; the result meant is Proposition 2.5.1 (the dimension formula); affects nothing.

## For the human reviewers

- none
