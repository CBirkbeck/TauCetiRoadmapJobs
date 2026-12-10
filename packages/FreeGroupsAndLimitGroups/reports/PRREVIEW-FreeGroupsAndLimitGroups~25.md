# Review of FreeGroupsAndLimitGroups (pull request #2221 at 3afa773)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `3afa773`: the folder is as the previous review accepted it, and this round reads the pull request's title and description, rewritten since, against the head. Accepted: the description now presents the change as a revision of main's text with #2205 on main, its counts and its fourteen items agree with the diff against main, and the three claims of its *Checks* that can be elaborated do elaborate. There are two small corrections (the list of changed targets leaves out §11.6, and the title and the description name different layers) and one format note, none blocking, and one question for the author carried over. The status of §10.9, the description's six questions and two points of licence remain for the human reviewers.

## C01 — The description's list of changed targets leaves out §11.6, whose statement is widened to finite systems

The paragraph "Targets change as follows" names §§7.2, 6.5, 7.11, 2.4 and 4.11(2) and then says that "The remaining items correct proof sketches, a Check and locators." A reader who relies on it takes §11.6 to read as on main. It does not: main's "Every equation `V(X, Y, A) = 1` compatible with `U`" is at this head "Every equation, or finite system of equations, `V(X, Y, A) = 1` compatible with `U`", with a closing sentence reducing a finite system to one equation over `F` and over `F_{R(U)}` by §7.9, and the *Needs* line of §11.6 gains §7.9. Item 14 mentions finite systems only as a property of the Lean theorem `hasCompleteLift_of_isRegular_ntq`.

Would the paragraph add: "§11.6 is stated for finite systems `V` as well as single equations, by the conjunction encoding of §7.9, which its *Needs* line now lists"? One further passage of main's text changes without being listed, with no change of statement: in §4.11 the description of `TauCeti.GrushkoDecomposition` now says how the free factor is given (elements `t₁, …, t_q` such that the induced map from `G₁ ∗ ⋯ ∗ G_p ∗ F_q` is bijective); a clause in the first paragraph's list would cover it.

## C02 — The title and the description name different layers, and neither names the layers the corrections are in

The title reads "second batch of corrections from formalising Layers 6, 7 and 10"; the description says that items 1–10 come from formalising "sections of Layers 7, 8, 10 and 11". The items themselves correct §§7.1–7.3, 7.10 and 7.11 (items 1–7), §6.5 (item 8), §10.9 (item 9) and §2.4 (item 10): Layers 2, 6, 7 and 10, and none of Layers 8 or 11 apart from locators and the Lean file. A reader cannot tell from the two which layers were formalised and which were corrected.

Would the title read "FreeGroupsAndLimitGroups: corrections to Layers 2, 6, 7 and 10 from formalisation, and `Suggested.lean` restated on Tau Ceti's carriers", and the sentence of the description say which layers were formalised and that the corrections fall in Layers 2, 6, 7 and 10?

## N01 — About thirty-eight names in code font are declared nowhere

Unchanged since the previous review: names such as `SerreGraph.graphPresentation_rank`, `LimitGroup.NTQ.finite_tower_cover` and `FreeGroup.GenEq.exists_bounded_solution` are neither among the twelve declarations of `Suggested.lean` nor in the pinned libraries, so a reader who searches for them finds nothing. A sentence in the Conventions saying that such names are proposed names, or writing them in prose, would settle it.

## Questions for the author

- Carried over: is Makanin's bound (§7.6), which the overview states with its hypotheses, meant as a headline, and is it statable on the pin's `TauCeti.FreeGroup.GenEq`? I did not find which declaration of the pin is the size `‖Ω‖`, so I did not write the statement.

## Previous findings

- C01 — repaired: the description now opens "This pull request revises `TauCetiRoadmap/FreeGroupsAndLimitGroups/` … as it stands on main, which contains #2205"; item 14 counts against main's file (four theorems and twelve definitions leave, six theorems are added); the list "From #2205 come" is gone.
- N01 — not repaired: the names in code font stand as before (the folder did not change); written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Description item 1 and §7.2: nonempty items alone do not encode `x y ≠ 1` | table `(z₁, z₂, z₂⁻¹z₁⁻¹)` of `x y z⁻¹`, `U = (a, a⁻¹, a, a⁻¹)` | `x = a`, `y = a⁻¹`, `x y = 1`; `z = (h₃h₄)⁻¹ = (a a⁻¹)⁻¹ = 1`; duals `h₃ = h₂⁻¹`, `h₄ = h₁⁻¹` hold | the counterexample is right; README and description agree | none |
| Item 2 and the §7.2 Check on `x = a`: `N` and the four items | system `x a⁻¹ = 1`, `T = ∅`, `X = {x}` | word length 2, `3·0 + 2·1 = 2`, `N = 4`; tables `(a, a⁻¹)` of `x a⁻¹` and of `x x⁻¹`: 4 items, `x = h₁` | "four items" and the formula for `N` agree | none |
| Item 7 and §7.11: the criterion read for "some equivalent equation" is vacuous | a true sentence; a false sentence | true ⇔ `∀x∃y (1=1)`, formal solution `q = 1`; false ⇔ `∀x∃y (a=1)`, no formal solution since `a ≠ 1` in `F[X]` | vacuous as the description says; the head states it for every `S` | none |
| Item 8 and §6.5: a spare variable breaks §6.9 | `G = 1`, `S = [x, y]`, spare `x′` | `G_S = ⟨x, y, x′ ∣ [x,y]⟩ = ℤ² ∗ ℤ`, abelianisation `ℤ³`; `G ∗ S⁺(1,0) = ℤ²` | not isomorphic, as stated | none |
| Item 12 and the §4.1 Check on non-injective `ω_e` | `ℤ → ℤ/2` on both sides; `ℤ → 1 ≤ A`, `ℤ = B` | `⟨a, b ∣ a², b², a = b⟩ = ℤ/2`, both embed; `⟨A, b ∣ b = 1⟩ = A`, `B ↦ 1` | both examples as the head gives them | none |
| Item 13 and `rank_coprod` without nontriviality | `G = 1`, `H` any; `G = H = 1`; `ℤ/2 ∗ ℤ/3` | `rank(1 ∗ H) = rank H = 0 + rank H`; `0 = 0 + 0`; `2 = 1 + 1` | true without the hypothesis; Lean has no `Nontrivial` binder | none |
| Item 14: counts against main's file | main's file; this head's file | main: 10 theorems, 12 definitions; head: 12 theorems, 0 definitions; removed 4 theorems + 12 definitions, added 6; `10 − 4 + 6 = 12` | as the description says | none |
| *Checks*: main's two removed headlines close by the pin's theorems; lift predicates agree | main's file with five `example`s appended, elaborated at the pins | `IsCompatible`, `HasLift`, `HasCompleteLift` ↔ the pin's with `MonoidHom.id G`: `Iff.rfl`; `merzljakov` by `FreeGroup.exists_formalSolution_of_skolem` with letters `0 ≠ 1` of `Fin n`; the §5.12 (4) statement by `coordGroup_iso_iff_wordMap_iso ι S T` | all five elaborate without error | none |

The rows of the earlier reviews for the roadmap's statements stand as in the previous review, of `3afa773`: the folder did not change.

- The description against the diff of the folder with main: the seven rewritten paragraphs of the overview, the six *In Tau Ceti* lines (§§2.10, 2.11, 5.12, 7.10, 8.6, 9.1), the two names added in §§2.11 and 8.6, items 1–14 and every locator of item 11 were each found in the diff as described; no hunk touches §§7.4, 7.5 or 10.1a, and §7.10's statement keeps "of finite rank", as "Further corrections not made here" says.
- Library declarations opened at the pins: 11 (Tau Ceti: FreeGroup/Schreier.lean 3, LimitGroup/CentralizerExtension/Discrimination.lean 1, GroupAlgGeom/WordMap.lean 1, FreeGroup/Merzljakov/FormalSolution.lean 1, FreeGroup/ConjugateBasis.lean 2, LyndonLength/Basic.lean 2, GroupAlgGeom/Lift/Basic.lean 3 definitions read). All exist under the names the description and the README write. Pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`, Lean 4.37.0-rc1, as the description says.
- Source locators the description quotes, checked in IFT: Lemma 13 on p. 21 (IFT line 897), Lemma 14 (3) on p. 23 (IFT line 980), Merzljakov's theorem on p. 25 (IFT line 1083), Corollary 9 on p. 26 (IFT line 1140), Theorem 9 on p. 67 (IFT line 3133). The seeded sample falls in no changed passage: the folder has none.
- Record against main at the merge base `cc01c42`: 11 layers, no heading removed, renamed or added; `b32aa5d` is an ancestor of the head; no file outside the folder changes; whitespace check of the diff clean.
- Cross-roadmap citations: no changed section cites another roadmap, so there is no citation table.
- Elaboration: `sorry` the only warning, twelve times (lines 58, 68, 75, 90, 110, 122, 134, 148, 156, 169, 183, 194); twelve theorems, no definition, no `set_option`.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 146 edges, 0 problem(s)`.
- Overlap check: read SurfaceTopology, RandomGraphs, GraphsOfSpaces, AutomorphismsOfFreeGroups, SequentCalculusAndCutElimination; nothing shared (the three on main cite this roadmap's §§2.8, 3.1, 4.1, 4.5 and 6.0a–6.0b as a supplier, and this pull request removes no id). No cited id is dropped by an open pull request; the eight tree-wide revisions the description names (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) are the eight that change this folder, and each is reported to merge cleanly with this head.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources, none shared; largest share IFT, 58 of 266 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Makanin's decidability of equations and of the positive theory of free groups (1982, 1984), Merzljakov's theorem, limit groups and Makanin–Razborov diagrams (Kharlampovich–Myasnikov 1998, Sela 2001), abelian JSJ decompositions (Guirardel–Levitt 2017) and the implicit function theorem of Kharlampovich–Myasnikov (2005), a prerequisite of their work on Tarski's problems; README overview and IFT §1.

## Not verifiable

- The description's account of what the eight tree-wide revisions change in this folder (two API bullets and the *Needs* line of §2.1, a clause of §8.9) and of the three-way merge: their heads were not among the materials of this review.
- The description's statements about merged Tau Ceti pull requests (#38205, #38225, #38255, #38942), the bound `(2(|S|+|A|)+1)^{|S|}` and the Lean counterexamples compiled there.
- Which layers were formalised (the subject of C02): only where the corrections fall could be checked.
- Source locators as in the previous review (ALG, VAR-I, VAR-II, SUBGROUPS, MRS-REGULAR unread; TREES, CHISWELL, KM06, INFINITE-WORDS by locator only); the folder did not change.

## Source issues

- none

## For the human reviewers

- **Scope.** README §10.9 says that no listed source proves its statements: JSJ Theorem 3.23 (p. 125) and KM06 Theorem 32 state decidability over a limit group without proof and attribute it to an unpublished 2002 preprint.
- **Open questions.** The description ends with six questions for the maintainers (§§6.5, 7.1, 7.2, 7.10, 10.9, 11.4) and lists five corrections to §§7.4, 7.5, 7.10 and 10.1a that it does not make.
- **Licence.** The references [ALG], [VAR-I], [VAR-II], [SUBGROUPS] and [MRS-REGULAR] link to copies on one author's institutional page whose status the sources service could not classify.
- **Licence.** The reference [DIESTEL] links to a copy of the book on another person's university page, not the author's or the publisher's.
