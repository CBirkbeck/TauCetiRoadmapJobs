# Review of EtaleDualityAndPerverseSheavesPartII (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. The folder and the supplier section it now cites, LefschetzPencilsAndVanishingCycles §6.7, are both unchanged since the head the previous review read, so every changed line was checked again at this head: §6.7 exists, states the affine Lefschetz bound over a trait with the normalisation of §5.4 here, and §5.5 follows from it by the route given. Accepted with no finding. One small correction and two format notes are carried over from the previous review, none blocking and two of the three about text the change leaves alone, with one question on whether Illusie's theorem covers traits that are not excellent. Nothing is left for a human to decide.

## C01 — Untouched text: four supplier contracts inherited from `main` still declare gaps

In `## Exact supplier contracts` of the README, lines 1598, 1602, 1614 and 1632 still read "What … must provide (gap:…)": henselian quasi-excellence and catenarity, Elkik's finite-algebra equivalence, equicharacteristic Cohen coefficients, and generic constructibility over a noetherian base. The sections that rest on them (§5.2 and §5.4 on the first, §1.6 on the second, §1.1 on the third, §4.1 on the fourth) therefore cite statements no roadmap states yet. The repair is the one this pull request makes for the trait bound: state each in its supplier as a new section at the end of the layer the contract names (the layers of SchemeAndStackFoundations holding §0.21 and §0.14, of DeformationAndDerivedPatchingAlgebra holding §1.10, of EtaleCohomologyFoundations holding §F.3) and cite it here, or state here what is special to this roadmap. This belongs in a separate pull request.

## N01 — The changed source line in the supplier contracts still ends with extraction line numbers

The sentence on line 1650, "The source is Ill03, Théorème 2.4 … pp. 219, 224; ILO14 lines 10337, 10557.", already gives Remarque 1.1.3 and §3.3.2 with their printed pages. The trailing "ILO14 lines 10337, 10557" points into a text file a reader does not have; dropping that clause would be enough.

## N02 — Untouched text: about 110 other lines cite sources by extraction line number

For example the Conventions (line 25) and §5.4–§5.5 (lines 823, 841: "ILO14 line 10198", "ILO14 lines 10337, 10552"). Those I read already give the theorem, section or printed page beside the line number, so the "line N" clauses could be dropped in a separate pull request.

## Questions for the author

- Does Illusie 2003, Théorème 2.4, cover a trait that is not excellent or not henselian? LefschetzPencilsAndVanishingCycles §6.7 says the trait "need be neither henselian nor excellent", and §5.5 here (line 841) states its consequence for every trait. ILO XV Remarque 1.1.3 says only "de type fini sur un trait", and the one use here, in §5.6 through ILO XV 3.1.3, is over a complete trait. If Illusie assumes more, restricting §5.5 to such traits would cost §5.6 nothing. Ill03 is recorded as uncertified, so I could not open it.

## Verified sound

Earlier findings: the previous review (at bcc3230) had no finding. Its C01, N01 and N02 stand as above, since `git diff bcc3230 840ca8d` is empty for this folder and for `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/`; its question stands too.

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| Contract, line 1648 = LPV §6.7: `δ_X(R^q f_*F) ≤ f^*δ_X(F) − q` | X = S strictly henselian, f = j : η → S, F = ℤ/n, n ≥ 2 | q=0: stalks at η̄ and s̄, δ = 1 vs 1; q=1: ℤ/n(−1) at s̄ only, δ = 0 vs 0; q ≥ 2: zero | Holds, sharp at q = 0, 1 |
| Same | n = 1 | F = 0, δ_Y(F) = −∞, all R^q = 0: −∞ ≤ −∞ | Holds |
| Same, wrong normalisation | δ_S ≡ 0 | δ(R¹j_*F) = 0 against 0 − 1 = −1 | Fails; δ_S(η) = 1, δ_S(s) = 0 needed, as stated |
| Same | f : 𝔾_m,S → S, F = ℤ/n | δ_Y(F) = 1 + 1 = 2; R¹ = ℤ/n(−1) on all of S: 1 = 2 − 1; R² = 0 | Holds, sharp at q = 1 |
| §6.7's δ_X against §5.4(1) here | y over x over x_S | δ_S(x_S) + trdeg(κ(x)/κ(x_S)) + trdeg(κ(y)/κ(x)) = δ_S(x_S) + trdeg(κ(y)/κ(x_S)) | Same function, so `f^*δ_X = δ_Y` |
| §5.5 from §6.7 (lines 841–845) | X′ strict localisation at x̄ of finite-type X, model with all components through x | nonzero stalk forces q ≤ δ(y) − δ(x) = codim of x in closure of y ≤ dim O_(X,x) = d | Vanishing for q > d, as stated |
| §5.5, Check line 851 | X′ = S strictly henselian, U = η | d = 1; H¹(η, ℤ/n) = K^×/K^×n twisted = ℤ/n(−1); H^q = 0, q > 1 | True; agrees with §6.7's first Check |
| §5.5, Check line 853 | strict localisation of 𝔸¹_S at the origin of the special fibre | δ(generic) = 1 + 1 = 2, δ(origin) = 0, d = 2 | Consistent with bound q > 2 |
| Overview, line 15 | LPV at this head | §0.10 and §6.7 (its README line 3551) present | True |
| Scope, line 1543 | owner of the trait bound, by object | LPV §6.7 only; `main`'s LPV has §§6.1–6.3, 6.5, 6.6 and no 6.7 | One owner, new id unused on `main` |
| Source line 1650 and §5.5 locator | ILO14 XV 1.1.3 (line 10337), 3.3.2 (lines 10552–10561), 3.1.4 (lines 10481–10486) | Remarque 1.1.3 on printed p. 219; 3.3.2 on p. 224 (running head "224 XV"), both citing Illusie 2003, 2.4 | Locators match |
| §5.4 (seeded sample; cited by the changed *Needs:*) | ILO14 XIV 2.5.1, 2.5.2 (lines 10193, 10198), 2.5.4 (line 10258); XVII 4.1.1–4.1.2 (lines 13512, 13523) | pp. 216, 216, 217 printed; XVII p. 280 printed | Statement (1) matches Cor. 2.5.2 with the transcendence degree the right way round |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.5 route and *Needs:* (lines 843, 845) | LefschetzPencilsAndVanishingCycles §6.7 | yes, at this head | yes: any trait, finite-type X, affine finite-type f, constructible ℤ/n-sheaf, n invertible | added by this pull request |
| §5.5 *Needs:* (line 845) | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: `etale_cohomology_limits` for cofiltered limits of qcqs schemes with affine transitions | item unchanged |
| Layer 5 Dependencies (line 979) | LefschetzPencilsAndVanishingCycles §§0.10, 6.7 | yes | yes | §0.10 unchanged |
| Scope and ownership (line 1543) | LefschetzPencilsAndVanishingCycles §6.7 | yes | yes, as owner of the trait theorem | — |
| Exact supplier contracts (line 1648) | LefschetzPencilsAndVanishingCycles §6.7 | yes | yes; the contract restates §6.7 | — |

- Source locators checked against the text: 8 (ILO14 XV 1.1.2–1.1.3, 3.1.4, 3.3.2; XIV 2.5.1, 2.5.2, 2.5.4; XVII 4.1.1–4.1.2). The other seeded targets lie in untouched text the change does not affect.
- Library declarations opened: none needed; the change touches no Lean and names no library declaration, and `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations resolved: 5 (table above), at this head and on `main` (5c95ab4).
- Automatic checks rerun at this head: every check of this folder passes; the four inherited gaps are C01. No `gap:ILLUSIE-2003` token remains in any README of the tree.
- Dependency check (`--movable --pr 5304`), full output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EtaleDualityAndPerverseSheavesPartII/Suggested.lean` exited 0; the only warnings are nine "declaration uses `sorry`" (lines 94, 117, 210, 254, 291, 311, 326, 349, 371). The elaborated signatures show no lost binder.
- Record: the README at the merge base has 9 layers; the head keeps all, removes no heading and no Lean declaration.
- Other open pull requests (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629): their conflicts with this pull request are in other folders' READMEs, none in this folder. Title and description: the row "LefschetzPencilsAndVanishingCycles … §6.7 | EtaleDualityAndPerverseSheavesPartII (§6.7)" is true at this head; no supplier is added or dropped here, and no sentence about this folder is contradicted.

Downstream use: §5.6 (Gabber's affine Lefschetz theorem, on the route to §5.7), at its trait step, 5 clauses: trait and finite-type model → §5.6 route (§0.5, ILO XV 3.1.3–3.1.4); affine open and its descent → LPV §6.7 (affine finite-type f); δ normalisation → §5.4(1) = LPV §6.7's formula; passage to the strict localisation → SchemeAndStackFoundations §2.15; vanishing for q > d → §5.5.

Overlap check: read ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles and AdicCoefficientsAndComparisonsPartII (for the object the change moves); the trait affine Lefschetz bound has one owner, LefschetzPencilsAndVanishingCycles §6.7, cited here; nothing else touched by the change is shared.

Source independence: changed passages only; 6 passages (lines 15, 843, 845, 979, 1543, 1648–1650) compared with 1 source (ILO14 XV 1.1.1–1.1.3 and 3.3.2), none shared beyond the displayed inequality, which the mathematics forces. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5's strict-local affine Lefschetz bound, which the changed citation supports, is Gabber's theorem of ILO14 Exposé XV (Illusie, Laszlo and Orgogozo, 2014); Layer 7's local Lefschetz theorem is used by Česnavičius and Scholze (2024) for purity of flat cohomology. Rests on the README Summary and on ILO14 XV.

## Not verifiable

- Ill03 (Illusie 2003, Théorème 2.4) is recorded as uncertified: its hypotheses on the trait were not read, only its recall in ILO14 XV 1.1.3 and 3.3.2.
- The quoted description is cut off inside its table of declarations that are not closed; the rest of that table was not read against this head.

Automatic checks set aside as false positives: a run of the checks by hand, without the pull request's list of its own folders, reports the other roadmap folders this pull request changes as changes outside this folder; they are the pull request's own, each with a review of its own, and nothing outside those folders is changed.

## Source issues

- **Misprint** in ILO14 at Exposé XIV, Corollaire 2.5.2, p. 216: the source says the induced function adds the transcendence degree of k(f(y)) over k(y); it should be that of k(y) over k(f(y)), as Proposition 2.5.1 requires; affects nothing.
- **Misprint** in ILO14 at Exposé XIV, proof of Corollaire 2.5.2, p. 216: the source says the proof uses a "corollaire 2.5.1"; it should be Proposition 2.5.1, the dimension formula; affects nothing.

## For the human reviewers

- none
