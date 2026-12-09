# Review of MatroidZetaFunctions (pull request #4817 at 96e2ccb)

**Verdict:** needs changes

**Summary.** Needs changes: three findings. Two are the same missing hypothesis in different statements: the direct-sum description of `M_F` (1.1, used by the flag formulas of 2.1 and 2.3) and the Hilbert-series identity for the Chow ring (2.2) are stated for every matroid, but hold only for loopless ones, and `U_(1,1) ⊕ loop` refutes both as written. The third is ownership: the maximum-weight base predicate and its existence are already owned by MatroidOptimization 1.1 on main and are restated here under new names. All other formulas were recomputed on `U_(1,m)`, `U_(2,2)` and `U_(2,3)` and agree with the source. There are two small corrections and four format notes; one point is left for the human reviewers.

## R01 (P2) — The decomposition `M_F = ⊕ M|F/predecessor` of 1.1 is stated without the looplessness it needs, and `M_F` has no other definition, so the flag formulas of 2.1 and 2.3 are false for a matroid with a loop

An implementer who follows 1.1 and 2.1 ("Construct the loopless initial matroid for each flag", line 76) builds `M_F` on `E ∖ cl(∅)`, and for a matroid with a loop the three formulas of 2.1 and the formula for `Z_M^top` in 2.3 then have a zero left side and a nonzero right side, contradicting the Conventions' own sentence that the zeta functions vanish when `M` has a loop.

Take `M = U_(1,1) ⊕ loop` on `E = {e, l}`: `r = 1`, flats `{l} = cl(∅)` and `E`, so `N(M) = {∅, {E}}`. Every `M_w` has the loop `l`, so `Z_M = 0`. With `M_F` as 1.1 describes it (`M|E/{l} = U_(1,1)` on `{e}`): the empty flag contributes `q − 1`, the flag `{E}` contributes `1 · A_E`, and the right side of the first formula is `q⁻¹(q−1)/(1 − q⁻¹T²) ≠ 0`; the formula of 2.3 gives `1/(2s+1) ≠ 0`. The source defines `M_F` as `M_w` for `w` in the relative interior of the cone of `F` (Jensen–Kutler–Usatine, Definition 2.8), proves the decomposition only for loopless `M` and `F ∈ N*(M)` (Proposition 2.9), and the support statement for the flag fan is likewise for loopless `M` (Theorem 2.7); Theorem 3.1 then holds for all matroids because with a loop every `χ_(M_F)` is zero.

Smallest change: in 1.1 define `M_F` as the common value of `M_w` on the relative interior of the cone of `F` (Definition 2.8), state the direct-sum decomposition and the identification of the fan's support with the Bergman fan "for loopless `M`", and in 2.1 replace "Construct the loopless initial matroid for each flag" by a sentence saying that `M_F` is loopless when `M` is, and that with a loop both sides are zero. The looped example would serve as a negative-control Check.

## R02 (P2) — The Hilbert series of the Chow ring equals the Poincaré polynomial only for loopless `M`; 2.2 states it and the duality with top degree `r − 1` for every matroid

The target "Prove its Hilbert series equals the flag Poincaré polynomial used in the source, and establish the needed Poincaré duality with top degree r−1" (lines 96–98) carries no hypothesis, and the opening says only "finite nonempty ground set".

For `M = U_(1,1) ⊕ loop` the source's Poincaré polynomial `P̄_M = Σ_(F∈N°) χ̄_(M_F)/(q−1)^|F|` is `0` (every `M_F` has the loop), while any quotient of a polynomial ring by the homogeneous relations of 2.2 has `ℤ` in degree `0`, so its Hilbert series is not `0`. The source states both results for loopless matroids only (Theorem 1.7 and Theorem 4.6, "Let M be a loopless matroid"), and deduces Theorem 1.6 for a matroid with a loop separately (both sides vanish).

Smallest change: add "for loopless `M`" to the Chow ring, Hilbert-series and duality sentences of 2.2, and one clause that the functional equation for a matroid with a loop is `0 = 0`.

## R03 (P2) — The weight of a set, the bases of maximum weight and their existence are owned by MatroidOptimization 1.1 on main and are restated here under other names

A reader meets the same predicate twice with two names and cannot tell that MatroidOptimization's criteria and symmetric exchange apply to `InitialBase`; the table at the top cites MatroidOptimization for "weighted greedy/exchange" but 1.1 then lists `basisWeight`, `InitialBase` and `exists_initial_base` as this roadmap's own.

MatroidOptimization 1.1 on main defines `weight w X` and `IsMaxWeightBase w M B` ("`B` is a base of `M` and `weight w B' ≤ weight w B` for every base `B'`") and states that a matroid with finite ground set has a base of maximum weight; its scope section says it "owns … the weight of a set and bases of maximum weight with the symmetric exchange property". On a finite type with integer weights `InitialBase M w` is that predicate, and `exists_initial_base` is that existence statement (it also closes with the single library lemma `Set.exists_max_image` applied to `M.exists_isBase`, in a scratch copy of the file). The pinned Tau Ceti has neither declaration, so the two definitions are needed in `Suggested.lean` for the statements to be written.

Smallest change: in 1.1 say that `InitialBase` is MatroidOptimization 1.1's maximum-weight base for integer weights on a finite type, repeated in the Lean file only so that the statements can be written; cite MatroidOptimization 1.1 for existence and 1.2 (symmetric exchange) in the `*Needs:*` line; and drop `exists_initial_base` from the Lean file and from the list of this roadmap's statements. What this roadmap owns is what MatroidOptimization does not state: that the maximum-weight bases satisfy exchange and form a matroid on the same ground set.

## C01 — The duality, the monomial basis and the specialization that 2.2 and 2.3 rest on have no reference of their own

2.2 names "the matroid Poincaré-duality theorem" and "the source Definition 4.3" and 2.3 asks to prove the specialization well-defined, but the cited article does not prove these: its proof of Theorem 4.6 takes the duality from Adiprasito–Huh–Katz (its reference [AHK18], Theorem 6.19), its proof of Theorem 1.7 takes the monomial basis from Feichtner–Yuzvinsky ([FY04], Section 3, Corollary 1), and Section 7 takes the ring morphism `μ_top` from [CLNS18], Chapter 7, Proposition 3.1.4. An implementer needs those texts. Add the three works to the references with these locators (after checking them in the texts; this review read them only as quoted by the article), and say in 2.2 which of them the roadmap proves and which it cites.

## C02 — The description speaks of "textbooks and papers credited in the README"; the README cites one article

"using the **textbooks and papers** credited in the README" does not match the head: the only work cited is the arXiv article of Jensen, Kutler and Usatine. Text that would be right: "using the article of Jensen, Kutler and Usatine cited in the README". The description also does not say that the Lean file restates MatroidOptimization's maximum-weight base under a new name (R03).

## N01 — Process and ownership wording in the README

"the user's basic matroid and generating-function inventory" (line 18), "Native … " (lines 43, 161), "no new open-PR dependency", "optional lattice examples" (lines 152–153), "unless a separately verified existing supplier is substituted" (line 114), "All sorry goals are unproved specifications", and the closing credits line describe how the text was produced or leave ownership open; a reader a year on cannot use them. MobiusFunctionsOfLattices is cited without a section.

## N02 — The module docstring does not say which carriers the zeta headlines lack

It says the flag, series and zeta constructions "remain explicit README targets". Naming the reason would help: `M_w` as a `Matroid` needs the exchange theorem (so its definition would rest on `sorry`), and the characteristic polynomial of a matroid is not in the pinned libraries.

## N03 — `[DecidableEq E]` is used by no declaration

The two definitions drop it (they use `classical`), and the four theorems carry it as an unused instance argument.

## N04 — Several Checks name a case without a value

"Boolean matroids" and "constant weight shifts" state nothing that could fail. Values that would: for `U_(2,2)`, `Z_M = ((q−1)q⁻¹/(1−q⁻¹T))²`, `Z̄_M = q⁻¹(q−1)(1+q⁻¹T)/(1−q⁻¹T)` and `Z_M^top = 1/(s+1)²`; for `U_(2,3)`, `Z_M^top = (2−s)/((s+1)(3s+2))`, with value `1` and derivative `−3` at `0`.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 maximum convention, `M_w`, shift | `U_(2,3)`, `w=(a,a,c)`, `c>a` | arc measure `(L−1)²L^(−2−a−c)`; `wt_max=a+c`, `χ_(M_w)=(q−1)²` | agree; max is right | none |
| 1.1 decomposition `M_F=⊕…` | `U_(1,1)⊕loop`, `F={E}` | `M_w` on `{e,l}` with loop, `χ=0`; direct sum `U_(1,1)` on `{e}`, `χ=q−1` | false with a loop | R01 |
| 1.2 series and Prop. 3.3 relations | `U_(1,m)` | `Z=Σ_k (q−1)q^(−1−k)T^(mk)=(q−1)q⁻¹/(1−q⁻¹T^m)`; `q⁻¹(q−1)/(1−q⁻¹T^m)·Z̄`, `Z̄=1` | agree | none |
| 2.1 flag formula for `Z_M` | `U_(1,m)`; `U_(2,2)` | `q⁻¹[(q−1)+A_E]=(q−1)q⁻¹/(1−q⁻¹T^m)`; `(q−1)²(1+2a+b+2ab)=(q−1)²(1+a)²`, `a=x/(1−x)`, `b=x²/(1−x²)` | agree | none |
| 2.1 with a loop | `U_(1,1)⊕loop` | left `0`; right `q⁻¹(q−1)/(1−q⁻¹T²)` with 1.1's `M_F` | fails | R01 |
| 2.2 functional equation | `U_(1,m)`; `U_(2,2)`; `U_(2,3)` | `1=q⁰·1`; `Z̄=q⁻¹(q−1)(1+x)/(1−x)` ↦ `(q−1)(1+x)/(1−x)=qZ̄`; `q⁻¹[q−2+(2q−1)x]/(1−x)` ↦ `qZ̄` | agree | none |
| 2.2 Hilbert series = Poincaré polynomial | `U_(1,m)`; `U_(1,1)⊕loop` | ring `ℤ`, `P̄=1`; ring has `ℤ` in degree 0, `P̄=0` | loopless needed | R02 |
| 2.3 specialization and `Z^top` formula | `U_(1,m)`; `U_(2,2)`; `U_(2,3)` | `1/(ms+1)`; `2·1/((s+1)(2s+2))=1/(s+1)²`; `(2−s)/((s+1)(3s+2))` | agree with Checks | none |
| 2.3 recurrence (with `χ̄`, not `χ`) | `U_(2,3)` | `[−1+3/(s+1)]/(3s+2)` = flag formula value; with `χ` it would give `[0+…]`, wrong | `χ̄` correct | none |
| 2.3 `Z^top(0)=1`, derivative `−|E|` | `U_(2,2)`, `U_(2,3)` | `1`, `−2`; `1`, `−1/2−1−3/2=−3` | agree | none |
| `exists_initial_base` | scratch probe | closes with `Set.exists_max_image … M.exists_isBase` | restates MatroidOptimization 1.1 | R03 |
| `initial_base_exchange` | symmetric exchange on two maximal bases | weights of the two exchanged bases sum to `2·max`, each `≤ max`, so both maximal | true | none |
| `exists_initial_matroid`, `initial_base_shift` | empty type; `simp` probe | only base `∅`, weight `0`; shift adds `c·|B|`, equal for all bases; `simp` does not close | true, not padding | none |

- Source locators checked against the text: 12 (JKU Definitions 1.1, 2.5, 2.8, 4.3; Propositions 2.9, 3.3, 7.1; Theorems 1.6, 1.10, 1.11, 3.1; Corollary 7.2), all at the stated numbers; JKU lines 55–69, 319–328, 363–372, 464–511, 642–653, 1085–1130.
- Library declarations opened at the pin: `Matroid.ExchangeProperty`, `Matroid.isBase_exchange`, `Matroid.exists_isBase` (Mathlib `Combinatorics/Matroid/Basic.lean`), `Matroid.IsFlat` (`Combinatorics/Matroid/Closure.lean`); no `IsMaxWeightBase` and no matroid characteristic polynomial in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: TuttePolynomialAndArrangements 1.1–1.5 and 2.1–2.2 (main; Whitney form of `χ_M`, vanishing with a loop, same convention as the source), MatroidOptimization (main; 1.1, 1.2 and its scope), MobiusFunctionsOfLattices (open, a new roadmap).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MatroidZetaFunctions/Suggested.lean`: four `sorry` warnings, nothing else. `#check` signatures compared with the README: the two definitions drop the unused `[DecidableEq E]`, no hypothesis lost. No change outside the folder.
- Downstream use: flag formula for `Z_M` (JKU Theorem 3.1), 7 clauses: `χ_M` → TuttePolynomialAndArrangements 2.1; `wt_M`, maximal bases → MatroidOptimization 1.1; `M_w` → 1.1; series in `ℤ[q,q⁻¹][[T]]` → 1.2; flats → Mathlib `Matroid.IsFlat`; flags `N(M)` → 2.1; `M_F` → 1.1, defined only through the loopless decomposition (R01).
- Downstream use: functional equation (JKU Theorem 1.6), 4 clauses: `Z̄_M` → 1.2; rational-function identity → 2.1; Chow ring and Hilbert series → 2.2 (loopless missing, R02); duality → 2.2, external reference missing (C01).
- Downstream use: `Z_M^top(0)=1`, `(Z_M^top)'(0)=−|E|` (JKU Theorem 1.11), 3 clauses: specialization → 2.3; recurrence → 2.3; loopless `M` → stated. None of the three is statable at the pins (`M_w` as a matroid needs the exchange theorem; `χ_M` is roadmap-only).

Overlap check: read TuttePolynomialAndArrangements, MatroidOptimization, MobiusFunctionsOfLattices, SwitchingGamesForestCountsAndBracedGrids, OrderAndChainPolytopes, KazhdanLusztigCombinatorics; weight of a set and bases of maximum weight — owner MatroidOptimization 1.1 (R03); characteristic polynomial — owner TuttePolynomialAndArrangements 2.1, cited; initial matroid, Bergman fan, matroid Chow ring, matroid zeta functions — no other roadmap states them, owner this roadmap.

Source independence: 9 passages compared with 1 source, none shared; largest share JKU, 12 of 12 locators; contents compared with JKU: independent (1.1 ↔ §2.2, 1.2 ↔ §1.1 and Proposition 3.3, 2.1 ↔ §3, 2.2 ↔ §4–§5, 2.3 ↔ §7 with part of §6; §8–§9 absent; the order is forced by the Needs lines of 2.1, 2.2 and 2.3).

Research link: the headline targets are Theorems 3.1, 1.6 and 1.11 of Jensen–Kutler–Usatine (2019), which extend motivic Igusa zeta functions of hyperplane arrangements to all matroids, use the matroid Poincaré duality of Adiprasito–Huh–Katz and answer questions of van der Veer on topological zeta functions; rests on the source's introduction.

## Not verifiable

- Adiprasito–Huh–Katz Theorem 6.19, Feichtner–Yuzvinsky Section 3 Corollary 1, CLNS Chapter 7 Proposition 3.1.4 and van der Veer's definition: read only as quoted in the cited article; the README gives no locator for them (C01).
- "ordinary lattice reciprocity alone is insufficient" (2.2): a claim about proof routes, not checked.
- The pair of matroids with equal characteristic polynomial and distinct zeta functions (Checks): the source asserts it in Remark 1.3; the example of its Section 8 was not recomputed.
- Ownership against open pull requests was checked by search over their heads, not by reading each.

## Source issues

- none

## For the human reviewers

- Scope: every locator is into one arXiv preprint, version 1 (arXiv:1910.01291v1); the README cites no published version, and agreement of numbering with one was not checked.
- The README ends with a credits line naming an AI-assisted campaign (README line 165–166); whether that belongs in a roadmap is yours to decide.
