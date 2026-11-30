# Review of RingsOfContinuousFunctions (pull request #3345 at e249a59)

**Verdict:** accepted

**Summary.** Accepted: I recomputed all eleven statements, including each one made for arbitrary spaces, on degenerate spaces and through their written routes, and found no false statement, no missing hypothesis and no overlap with Mathlib, Tau Ceti or another roadmap. There are one small correction and three format notes, none blocking. The thesis that carries most of the locators (Walus, 1991) could not be read through the project's source service, so eight locators are unchecked against its text; that and one licence remark are left to the human reviewers.

## C01 — The arXiv source of 3.3 states the theorem for Hausdorff spaces, not Tychonoff ones

The source line of 3.3 (line 261) ends "for Tychonoff `X`" and covers both Deb Ray–Mondal and Walus. Deb Ray–Mondal's standing assumption is that `X` is any Hausdorff space (DebRayMondal2021 line 69), and their Theorem 1.1 (lines 75–79) is stated under it. A reader checking the hypothesis against that paper finds a different one. Nothing stated here is affected, since 3.3 is proved for every space. It would be enough to write "Deb Ray–Mondal … Theorem 1.1, for Hausdorff `X`, and Walus, Theorem 3-3.3, for completely regular `X`".

## N01 — Four targets carry no source locator

1.1, 1.2, 3.4 and 4.1 say "(Proved here)" only. Their routes are complete, but all four are classical, and the references already list Gillman–Jerison and Gillman–Henriksen without any layer citing a place in them; Henriksen–Martínez–Woods, Definition & Remarks 1.2(c), which the references give for P-spaces, is not cited in 4.1 either. A locator at each would let a reader compare the statements with the literature.

## N02 — The Lean namespace and module docstring are not in the house form

`Suggested.lean` opens `namespace RingsOfContinuousFunctions`; roadmaps on main use `TauCetiRoadmap.<Name>` (for example `TauCetiRoadmap.BanachSpaceTheory`). The module docstring does not say that the roadmap is the README and that the file states its headline theorems against the pinned libraries.

## N03 — A declaration of an outside repository is in code font

`ContinuousMap.stoneCechRestrictEquiv` in the "Prior formalization" paragraph (line 425) is in neither pinned library, so a search of Mathlib or Tau Ceti for it finds nothing. The sentence does say it belongs to the outside development; writing the name without code font, or adding "(not in Mathlib)", would remove the doubt.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `zImage_bijOn` | `X = ∅`; discrete 3 points; route (a)–(e) | ∅: zero ring, 0 maximal ideals, 0 z-filters (`univ = ∅` excluded). 3 points: 7 z-filters (non-empty subsets), 3 maximal; 3 maximal ideals | holds |
| 1.2 `existsUnique_isMaximal_le` | zero ring; route with `h = |f₁| − |f₂|` | no primes in zero ring; on `Z(f₂)`: `f₁ = 1`, `a = 1 > 0`; on `Z(f₁)`: `b = −|f₂| < 0`; `ab = 0` | holds |
| 2.1 `isMaximal_iff_eq_stoneCechIdealSet` | `X = ∅`; indiscrete 2 points, Sierpiński; compact Hausdorff; discrete ℕ | ∅: both sides false, injectivity vacuous. `C(X) = ℝ`, `βX` one point, `M^p = {0}`. Compact: `M^{ι(x)} = {f(x)=0}`. ℕ: cofinite zero sets in `M^p`, free | holds |
| 2.1 route (d) | ultrafilter `u ≥ comap ι (𝓝 p)`, `C ∪ D = X` | `C ∈ u` gives `φ(p) ≥ 1/3`, but `φ(p) = 0`; `D ∈ u` gives `φ(q) ≤ 2/3`, but `φ(q) = 1` | `q = p` |
| 2.2 `exists_homeomorph_maximalSpectrum` | `X = ∅`; universes; route | both spaces empty; both sides in `Type u`; `Φ⁻¹(V(f)) = cl ι(Z(f))`; closed `K = ⋂ cl ι({φ∘ι ≤ 1/3})` | holds |
| 3.1 `compactSpace_iff_forall_isFixedIdeal` | `∅`; indiscrete 2 points (completely regular, not T₀); co-countable ℝ | ∅: compact, no maximal ideals. Indiscrete: compact, `{0}` fixed. Co-countable: not compact, `C = ℝ`, `{0}` fixed, not completely regular | holds; hypothesis needed |
| 3.2 `isPseudocompact_iff_forall_isRealIdeal` | `∅`; route both ways | ∅: both sides true. (⇒) `|h| ≥ n` on `Z(1−hg) ∩ {|g| ≤ 1/n}`; (⇐) `{g = r} ∩ {g ≥ n} = ∅` for `n > r` | holds |
| 3.3 `isRealIdeal_iff_iInter_mem` | tail of the series; (⇐) bound on `S` | `Σ_{n>N} 2⁻ⁿ = 2⁻ᴺ`, so `0 ≤ r ≤ 2⁻ᴺ`, `r = 0`; `S ⊆ [−n, n]` since `B_s ∩ {|f| ≤ n} = ∅` for `s > n` | holds; DebRayMondal2021 lines 75–79 |
| 3.4 `isRealcompact_of_lindelofSpace` | `∅`; co-countable ℝ | ∅: vacuous. Co-countable ℝ: Lindelöf, `{0}` fixed | holds |
| 3.5 `countableOrdinals_not_isRealcompact` | instances at the pin; cover `[0, α)` | `T35Space (Iio (ω₁))` and `CompactIccSpace Ordinal` resolve; finite subfamily covers `[0, α)`, misses `α` | holds |
| 4.1 `isPSpace_tfae` | zero ring; discrete; `ℝ` | ∅: all three true. Discrete: `g = 1/f` off `Z(f)`. ℝ: `Z(id) = {0}` not open; `f = f¹·1 ∈ S`, `f ∈ M_x \ P` | holds |
| 5.1 `exists_homeomorph_of_ringEquiv` | `X = ∅`, `Y ≠ ∅`; three spaces with `C = ℝ`; `[0, ω₁]` against `[0, ω₁)` | zero ring not isomorphic to non-zero ring. `C = ℝ` three times, pairwise non-homeomorphic (not T₀ or different cardinality). Restriction is an isomorphism, one space compact, the other not | holds; hypotheses needed |
| `IsRealIdeal`, `IsFixedIdeal`, `IsRealcompact` | `I = ⊤`; `M_x`; `X = ∅` | ⊤ real and not fixed; `M_x` real and fixed (`g − g(x)`); ∅ realcompact vacuously | determine the intended objects |

- Source locators checked against the text: 3 (DebRayMondal2021 Theorem 1.1, lines 75–79; HenriksenMartinezWoods2003 Definition & Remarks 1.2(c), lines 142–146, and 1.2(d), lines 153–164).
- Library declarations opened at the pin: 21, all present with the stated hypotheses (for example `ContinuousMap.setOfIdeal_eq_compl_singleton`, `Topology/ContinuousMap/Ideals.lean:349`; `MaximalSpectrum.zariskiTopology`, `RingTheory/Spectrum/Maximal/Topology.lean:45`; `T35Space`, `Topology/Separation/CompletelyRegular.lean:249`, which is T₀ plus completely regular; `Ordinal.iSup_lt_omega_one`, `SetTheory/Cardinal/Regular.lean:97`).
- Object search of the pinned Mathlib and Tau Ceti for pseudocompact, realcompact, zero sets and cozero sets of `C(X)`, P-spaces, von Neumann regular: no declaration.
- Cross-roadmap citations resolved: 1 (BanachSpaceTheory 5.5, on main, Banach–Stone; not used as a supplier).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else. `#check @name` for all 22 declarations: every binder of the README statement is present (3.1 carries `CompletelyRegularSpace`, 3.3 `M.IsMaximal`, 3.4 `LindelofSpace`, 5.1 both `T35Space` and both `IsRealcompact`).
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `aesop`) on a copy: none of the 11 theorems closes. All 11 headline theorems of the README are stated; the 11 definitions each serve one of them.
- The description's prose agrees with the head (11 theorems, 11 definitions, a new roadmap, no supplier roadmap).

Overlap check: read CardinalInvariantsOfTopologicalSpaces, SorgenfreyLineAndClassicalCounterexamples (the only roadmaps listed as close); nothing shared. CommRingFactorizationSystems defines von Neumann regular rings as a predicate; 4.1 states the condition inline and declares no such predicate.

Source independence: 6 passages compared with 2 sources (DebRayMondal2021, HenriksenMartinezWoods2003), none shared beyond the formula for `M^p`; largest share Walus1991, 8 of 11 locators; contents of Walus1991 not compared (text not readable through the source service). By its locators alone, Layers 1 and 4 cite no place in it and Layer 3 draws on its chapters 1 and 3, so the layers are not a run of its chapters.

Research link: The headline targets are the Gelfand–Kolmogoroff and Hewitt (1948) theorems of Gillman–Jerison (1960); Henriksen–Martínez–Woods (2003) use the homeomorphism of 2.2 and P-spaces to study quasi P-spaces, and Deb Ray–Mondal (2023) extend 3.3 to rings of Baire-one functions. Rests on the README's references and those two texts.

## Not verifiable

- Walus1991 (Theorems 1-2.4, 2-4.12, 3-2.4, 3-3.2, 3-3.3, 3-4.1, Corollary 2-4.13, Example 3-3.2): the University of Pretoria repository is a host the source service does not classify, so the text was not read; the sampled targets 2.1, 3.1, 3.2, 3.5 and 5.1 have no other locator. Each was checked through its route instead.
- Gillman–Jerison, Theorem 5.14: the book was not read; the number is confirmed only as Deb Ray–Mondal quote it.
- The outside Lean development named in the "Prior formalization" paragraph (its file, commit, licence and the absence of the roadmap's objects from it) was not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** Walus1991 has the largest share of the locators (8 of 11) and could not be read: wording and arrangement were not compared with it. It is an MSc thesis in a university repository, not a refereed publication.
- **Licence.** README line 421 says the outside development facebookresearch/atlas-lean is Apache-2.0 with a notice against use for model training, and that nothing is taken from it; I did not open that repository.
