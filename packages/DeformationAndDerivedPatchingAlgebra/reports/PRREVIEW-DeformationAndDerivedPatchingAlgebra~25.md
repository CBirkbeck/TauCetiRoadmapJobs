# Review of DeformationAndDerivedPatchingAlgebra (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `61d121e`. Accepted: the six changed lines are `main`'s own rewording of six `*Needs:*` and Dependencies citations (supplier sections named by the ids their headings carry, and the Mittag–Leffler input named by its three Tau Ceti declarations); each new citation resolves and states what the citing section uses. There is no finding, one small correction (two other open pull requests rewrite the same two sentences of this README differently, and no order is stated) and two format notes; nothing is left for a human to decide.

## C01 — Pull requests #5277 and #5289 rewrite the same two sentences of this README in other words, and the description states no order

Whichever of the three merges second meets a conflict in §3.2 and in the PurityOfBranchLocus entry of "Exact supplier contracts", and a reader of the description is not told which wording is meant to stand. A three-way merge of this head with the head of #5277 (`b36d07d`) and with the head of #5289 (`82c8fb4`), each from its merge base with this branch, conflicts in exactly those two lines. Here §3.2 reads "The regular-local finite-module bound `pd_A M≤dim A` follows from PurityOfBranchLocus §0.3's `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`"; both other heads read "The regular-local finite-module bound is PurityOfBranchLocus §0.3's `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`", and their contract entry keeps the length-`d−e` resolution of a depth-`e` module that this head replaced by "so that every finite module has projective dimension at most `d`". All three are the same repair of the same declaration name and all are true; this head's §3.2 sentence is the more exact one (the declaration is an equality of dimensions, from which the bound follows).

The smallest change: one sentence in the description saying which of the three merges first and that the other two take its wording of these two sentences; or put the same two sentences in all three branches, so that they merge without a conflict.

## N01 — §2.5's `*Needs:*` line points at supplier contracts "above" that the contracts section does not list

Line 420 still reads "the exact SchemeAndStackFoundations §§4.3–4.4 contracts above (hulls, smooth morphisms of deformation functors)". "Exact supplier contracts" stands after the layers, and what §2.5 consumes is in the paragraph before the line. It would read true as "the SchemeAndStackFoundations §§4.3–4.4 comparisons of the preceding paragraph". The line is the same on `main`.

## N02 — The same supplier sections carry two labels in this README

After the change the `*Needs:*` lines of §§1.1, 1.2, 1.6 and the Dependencies of Layers 3 and 6 say "GroebnerGeometry Layer 4", "`ModularCurves` §7.4", "ModularCurves §0.9" and "SchemeAndStackFoundations Layer 5", while the surrounding text keeps "GroebnerGeometry G4" (lines 19, 55, 69, 337, 1922, 1965), "`ModularCurves` §§4D and 7D" (lines 135, 570, 1926, 1973), "SF.2" and "SF.5" (lines 1390, 1972) and "`DerivedModuleAlgebra` §1.T" (lines 337, 1968). The first two and the last resolve through the tables of former labels in GroebnerGeometry, ModularCurves and DerivedModuleAlgebra; SchemeAndStackFoundations has no such table, so "SF.2" and "SF.5" are read as Layers 2 and 5 only by guessing. One spelling per supplier would spare a reader the comparison. These lines are the same on `main`.

## Previous findings

- The previous review (of `61d121e`) had no finding and no small correction.
- N01 (previous) — not repaired: line 420 unchanged; carried as N01 above.

## Verified sound

The diff changes no statement of the roadmap; the rows are for the statements the six changed citation lines cite.

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §1.1 `*Needs:*`: GroebnerGeometry Layer 4 (§4.2) gives `gr_I A=⊕ I^n/I^(n+1)` with classes and maps | `A=k[[x]]`, `I=(x)`; `I=A`; `A=k[x]/(x²)`, `I=(x)` | degree-`n` piece: `k·[x^n]`; `0`; `k,k,0,…` | §1.1's Checks: nonzero class of `x^n`; zero ring; supplier's Check `k[X]/(X²)` | agree; the supplier section states carrier, product `[a]_r[b]_s=[ab]_(r+s)` and class maps |
| §1.2 `*Needs:*`: generator, functoriality and coefficient-change maps of the same section | `k[[x]]→k[[t]]`, `x↦t²`, `J=(t²)`; `k[[t²,t³]]⊂k[[t]]`, `I=t²A` | class of `x` ↦ class of `t²` in `J/J²`, nonzero; class of `t⁵` in `I/I²` nonzero | `t²∉(t⁴)`; `t⁵∈J²=t⁴B`, image zero | §1.2's Checks hold with the supplier's functoriality in `(R,I)`; injectivity fails as stated |
| §1.6 `*Needs:*`: coefficient objects of SchemeAndStackFoundations Layer 4 (§4.2) and ModularCurves §7.4 | `k`, `k[ε]/(ε²)`, `W(k)`, `k×k`; `k=𝔽_(p²)` with Frobenius as residue map | Artinian local with residue `k`: yes, yes, no (not Artinian), no (not local); residue square fails | §7.4's Check lists the same four and excludes the Frobenius-labelled `k` | the two suppliers' objects are those §1.6 labels; its 𝔽_(p²) Check is the same exclusion |
| §1.13 `*Needs:*`: Mittag–Leffler towers have `lim¹=0`; cofinal subsequences preserve `lim` and `lim¹` | `ℤ/p^n` with surjections; `ℤ ←p ℤ ←p …`; `φ(n)=2n` | `lim¹=0`; `lim¹=ℤ_p/ℤ≠0` (not Mittag–Leffler); `lim ℤ/p^(2n)` | `0`; nonzero; `ℤ_p=lim ℤ/p^n` | the three named declarations state exactly these (hypothesis `∀ n, ∃ m, n ≤ φ m` for the subsequence) |
| Layer 3 Dependencies: ModularCurves §0.9, miracle flatness for a finite map of regular local rings of equal dimension (used in §3.4, line 570) | `k[[t²]]→k[[t]]`; control `k[[t²,t³]]→k[[t]]` (source not regular) | free of rank 2, flat; fibre dimension 2, generic rank 1 | flat; not flat | §0.9 states the finite-map case; the control shows regularity of the base is used |
| Layer 6 Dependencies: SchemeAndStackFoundations Layer 5 cycles | `Spec` of a DVR, `k=0`,`1`; `k<0` | cycles of dimension `k` supported at points of height matching `k`: closed point; generic point; none | §5.1: `cyclesOfDimension`, zero for `k<0` | the layer supplies the geometric cycle carriers the contracts name; module cycles stay PadicLocalLanglandsForGL2Qp §0.5's |

The rows for every other statement stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GroebnerGeometry Layer 4 | yes: `## Layer 4: Rees algebras and flat initial families`, §4.2 | yes | `gr_I R` on direct sums and quotients, graded product, homogeneous class maps; the supplier's table maps the former label G4 to Layer 4 |
| 1.2 | GroebnerGeometry Layer 4 | yes: §4.2 | yes | generator map from `(R/I)[X_i]`, coefficient-change maps, functoriality in `(R,I)` with identity and composition |
| 1.6 | SchemeAndStackFoundations Layer 4 | yes: §4.2 (the Artinian coefficient category and its complete counterpart) | yes | objects `A→k` with `A` Artinian local, maps over `k` |
| 1.6 | ModularCurves §7.4 | yes: `### 7.4 Universal deformations of elliptic curves` | yes | complete local Noetherian `W(k)`-algebras with residue identification, test algebras; the supplier's table maps Layer 7D to Layer 7.4 |
| 1.13 | Tau Ceti `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`, `limSubsequenceEquiv`, `limOneSubsequenceEquiv` | yes, at the pin | yes | DerivedModuleAlgebra's scope section says citations of its §1.T.1 resolve to these tower declarations |
| Layer 3 Dependencies | ModularCurves §0.9 | yes: `### 0.9 Henselisation, regularity, and flatness` | yes | regularity, completion and miracle flatness for finite maps; the supplier's table maps Layer 4D to Layers 0.9 and 3.6, and only the 0.9 part is used here |
| Layer 6 Dependencies | SchemeAndStackFoundations Layer 5 | yes: `## Layer 5: intersection theory and Riemann–Roch`, §5.1 | yes | cycles graded by dimension on locally Noetherian schemes |

- Library declarations opened at the pin: 3, all in namespace `TauCeti.ModuleTower` (`subsingleton_limOne_of_isMittagLeffler` in `TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean`, `limSubsequenceEquiv` in `…/Tower/Subsequence.lean`, `limOneSubsequenceEquiv` in `…/Tower/Subsequence/LimOne.lean`).
- Cross-roadmap citations resolved: 6 changed citations in 4 supplier READMEs on `main` (table above), with the three tables of former labels read.
- Seeded sample: none of the fifteen targets lies in a changed line; §1.14 follows §1.13 but does not use the changed `*Needs:*` line.
- Against `main`: the six changed lines are identical to `main`'s; the folder still differs from `main` by the same 39 lines of `README.md` as at `61d121e` (§3.12a with its accompanying clauses and the two sentences on the global dimension). `Suggested.lean` is unchanged.
- README record: the 9 layers of the merge base are kept with their titles; nothing is removed.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 18 `sorry` warnings and nothing else; no declaration changed, so the one-tactic probe has nothing new to test.
- Pull request text: the description's sentence on this folder ("DeformationAndDerivedPatchingAlgebra §3.12a from a Tau Ceti determinant formula") agrees with the head; the six relabelled citations are `main`'s and need no mention. The missing order with #5277 and #5289 is C01.

Overlap check: read DirectSummandsAndBigCohenMacaulay, IntegralClosureOfIdealsAndReductionsPartII, DeformationAndDerivedPatchingAlgebraPartII (as in the previous review; the change adds no object); nothing shared by the changed lines, which only cite GroebnerGeometry (owner of `gr_I A`), SchemeAndStackFoundations, ModularCurves and Tau Ceti's module towers.

Source independence: 6 passages compared (changed passages only: the six citation lines) with 4 supplier sections and 3 pinned docstrings; none shared beyond section titles and declaration names. Largest share of the change's locators: none added. Arrangement not compared: no layer is added, removed or reordered.

Research link: The roadmap is the commutative algebra of Taylor–Wiles–Kisin and derived patching (Kisin; Khare–Wintenberger 2009; Calegari–Geraghty 2018), used in modularity lifting (Boxer–Calegari–Gee–Pilloni 2021; Allen et al. 2023); §3.12a is the order function of Stacks §10.121, consumed by ReducibilityIdealsAndUltrafilterPatching 3.17. Rests on the README's summary and References.

## Not verifiable

- Five open pull requests by another author that revise many roadmaps tree-wide (#4186, #4189, #4349, #4628, #4629) are reported to conflict with this one; whether any of those conflicts lies in this README was not checked. The two conflicts that do lie in it, with #5277 and #5289, were computed and are C01.

## Source issues

- none

## For the human reviewers

- none
