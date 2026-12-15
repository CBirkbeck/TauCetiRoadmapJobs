# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of the 125 lines changed since `bdfdddf`, and a reading of the title and description against this head. The change repairs the small correction of the previous review: §§0.1–0.3 keep their statements and name the Tau Ceti declarations that realise them, each of which exists at the pin with the stated content, and `Suggested.lean` no longer restates them. No finding. One small correction (the description's sentence on this roadmap's `Suggested.lean` leaves out the seven definitions removed and §0.1) and the two format notes carried from the previous review, none blocking; nothing is left for the human reviewers.

## C01 — The description says `Suggested.lean` "drops their three theorems"; it drops ten declarations and now states none, and the pin realises §0.1 as well

A reader of the description learns that three theorems left the Lean file, and would expect the seven definitions and the remaining file to stand. The sentence, in the paragraph on this roadmap, reads: "Its Tau Ceti contract names the pins (`f98bd9c`, Mathlib `9a422c5`), where Tau Ceti proves §§0.2–0.3; `Suggested.lean` drops their three theorems." Against the base the file loses `finite_rank_weierstrass_product`, `polynomial_zero_fiber_interpolation`, `affine_lattice_interpolation` and the seven definitions they were stated on (`HasRankBound`, `elementaryFactor`, `canonicalProduct`, `partialCanonicalProduct`, `HasFiniteEntireOrder`, `HasRapidVerticalDecay`, `affineSpectralLattice`); at this head its namespace is empty. The README's Tau Ceti contract (line 1613) and the new line of §0.1 (line 41) also name `Set.HasRankBound` and its API as the realisation of §0.1.

Text that would be right: "…where Tau Ceti realises §§0.1–0.3: these sections keep their statements and name the declarations on *In Tau Ceti:* lines, and `Suggested.lean` drops their three theorems and the seven definitions they were stated on, so that it now states no theorem."

## N01 — The second Check of §5.8 compares two data at one place, where a twist already relates them

Unchanged. The Check (line 1567) is true as written: `1+T²` and `1−2T+T²` differ. But occurrence (§5.1) allows a twist by `s ∈ (a_M^G)ℂ*`, which for the diagonal torus of `GL₂` multiplies the two values by `q^{−s}` and `q^{s}`: with `q^{−s} = −i` the pair `(i, −i)` becomes `(1, 1)`. One place therefore cannot show that the data lie in different classes. Two places `v`, `w` outside `T` with the same residue cardinality would: values `(i, −i)` at `v` and `(1, 1)` at `w` against `(1, 1)` at both need `q^{−s} = −i` and `q^{−s} = 1` at once.

## N02 — Four passages still write "SpectralManifolds SM3"

Unchanged. The *Needs:* lines of §§2.5 and 2.18 say "SpectralManifolds Layer 3", which is that roadmap's heading; the route of §2.5 (line 613), the Layer 2 Dependencies (line 946), Scope and ownership (line 1593) and the supplier contract (line 1719, "Consume SM3") keep the old label, so one supplier layer has two names in this README. Writing "Layer 3" in those four places would make them agree.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: §§0.1, 0.2 and 0.3 each carry an *In Tau Ceti:* line (lines 41, 71, 122) after their statements; `Suggested.lean` states no theorem and its docstring names the declarations; the Tau Ceti contract (line 1613) names the modules.
- N01 — not repaired: the Check still reads "values `i` and `−i`, or 1 and 1, at a place outside `T`"; written again as N01 (a format note, not blocking).
- N02 — not repaired: lines 613, 946, 1593 and 1719 still read "SM3"; written again as N02 (a format note, not blocking).
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Verified sound

**Adversarial table.** The diff changes no mathematical statement of the README; it rewords §§0.1–0.3 without their proposed Lean names and adds the lines naming the library's declarations. The rows compare each README statement with the declaration named for it at the pin (`f98bd9c`).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 rank bound against `Set.HasRankBound` | `Λ` uncountable; `Λ=∅`; `Λ={0}`; `Λ=ℤ`, `p=0,1` | README: countable and summable. Library: summable over `Λ∖{0}` only; positive summands force countable support, `HasRankBound.countable`. `∅`, `{0}`: empty sum, both hold. `ℤ`: fails at 0, holds at 1 on both | equivalent, as line 41 says | none |
| §0.1 API against `subset`, `mono_exponent`, `exists_hasRankBound_iff` | `Λ` with an accumulation point, `{1/(n+1)}` | library iff assumes finitely many points in each closed disk, the README's "locally finite"; `{1/(n+1)}` fails that hypothesis and has no rank | matches | none |
| §0.2 primary factor against `Complex.weierstrassFactor` | `p=0`; `p=2`, `w=2` | library `(1−z)exp(Σ_{k<p} z^{k+1}/(k+1))`: `p=0` gives `1−z`; `p=2`, `w=2` gives `−exp(2+2)=−exp(4)`, the README Check's value | same function | none |
| §0.2 canonical product and growth against `Set.canonicalProduct`, `norm_canonicalProduct_le_exp` | `Λ=∅`; `Λ={0}`; `Λ={0,a}`, `p=0` | origin factor `z` iff `0∈Λ`, else 1. `∅`: 1 ≤ exp((1+‖z‖)^{p+1}), `C=1`. `{0,a}`: `‖z(1−z/a)‖ ≤ (1+‖z‖)(1+‖z‖/‖a‖) ≤ exp((1+1/‖a‖)(1+‖z‖))`, `C=1+1/‖a‖ > 0` | library `C=1+(p+1)Σ‖λ‖^{−(p+1)}` is positive; README's "some C>0" holds | none |
| §0.2 zeros and derivative against `canonicalProduct_eq_zero_iff`, `deriv_canonicalProduct_ne_zero` | `Λ={0,a}`, `p=0` | zeros `{0,a}` exactly; derivatives 1 at 0 and −1 at `a`, both nonzero | matches | none |
| §0.3 decay predicate against `TauCeti.HasRapidVerticalDecay` | `M ≤ 0`; `C < 0` | library: all real `M`, any real `C`; README: `M>0`, `C≥0`. `M<0`: empty strip, any `C`. `M=0` lies in the strip for `M=1`. `C` replaced by `max(C,0)` | equivalent, as line 122 says | none |
| §0.3 polynomial interpolation against the three library theorems | `q=0`, `ψ(0)=0`; `ψ=1`; `ι` empty | each returns entire `ν` with decay and `ν z = 0 ↔ ψ(q z) = 0` (resp. `q z ∈ Λ`): both directions. `q=0`: `ν=0`. `ψ=1`: `ν=exp(Σ zᵢ²)`, never 0 | matches; hypothesis of the first is the bound `exp(C(1+‖w‖)^d)` of §0.2's predicate | none |
| §0.3 lattice interpolation against `LinearIndependent.exists_hasRapidVerticalDecay_affine_lattice_interpolation` | `κ` empty (rank zero); `A` off the lattice; `n=k=1`, `a=0`, `b=1`, `A={0}` | lattice `{a}`: `ν` zero at `a` unless `a∈A`, nonzero on `A`. `sin(πz)/(πz)·exp(z⁶)`: 1 at 0, 0 at `m≠0`. Library lattice is `a+Σ mᵢ•bᵢ`, `m:κ→ℤ` | matches; `A` arbitrary finite set | none |

The rows for untouched statements stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | AnalyticNumberTheoryPartI §0.15 | yes, heading "0.15 Weierstrass primary factors and locally uniform products" | yes: `E_p` with empty sum at `p=0`, locally uniform convergence, exact order of vanishing | on main; not changed by this pull request |
| §0.2 | GlobalHolomorphicFunctions §1.1 | yes, heading "1.1 Derivatives and logarithmic bounds of the primary factors" | yes: derivative identity of the primary factors | on main; not changed by this pull request |
| §0.2 | ZerosOfLFunctions, standing finite-order convention | yes, Conventions "Finite order" and §0.3 | yes: `OrderLE`, used only for the order-predicate comparison | on main; not changed by this pull request |

- Source locators checked against the text: 5 (bplzz Definition 2.1, Lemma 2.2, Proposition 2.4, Corollaries 2.5–2.6, printed pp. 9–10; bplzz lines 401–432). No target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: 20, all present under the names the README gives, in `TauCeti/Analysis/Complex/CanonicalProduct/` (`ElementaryFactor.lean`, `RankBound.lean`, `FiniteRank.lean`), `TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/` (`Basic.lean`, `Interpolation.lean`) and `TauCeti/Analysis/Normed/Module/AffineSpectralLattice.lean`, the six files the Tau Ceti contract names.
- README and Lean agree: no backticked name of the roadmap's own remains for the ten removed declarations; the only occurrences of the old names are inside the library names. No other roadmap of the repository names the removed declarations.
- Against `main`: 259 lines, 0 headings removed, 2 added (§0.11, §5.8), no layer removed or retitled; 10 Lean declarations removed, all restatements of what the pin proves or definitions only they used. §§0.1–0.3 keep their full statements, Checks and API.
- Title and description against the head (the live text, read in full): the paragraph on this roadmap holds except for C01; nine contracts cited and seven declared (7 distinct gap tokens at the head); "51 README files and twelve Lean files" agrees with the diff from the merge base (51 and 12); the list of new units gives "§0.11, §5.8" for this roadmap, as the head has. The description has no summary block.
- Dependency check: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Run again here, the only refusals are for the other roadmap folders of this pull request, which are its own. Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: no error and no warning (the file has no declaration, so the `#check` comparison of signatures has nothing to compare).
- Files changed outside the folder since `bdfdddf`: eight, all in roadmap folders the pull request names as its own (GeometricSatakeAndFusionPartII, IgusaVarietiesAndTorsionConcentrationPartII, PadicLocalLanglandsForGL2QpPartII, PeriodsAndSpecialValues, QSeriesPartitionsAndMockModularForms), each with a review of its own; none is a supplier of the changed passages.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. One other open pull request changes this roadmap and merges cleanly with this one. The ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 3 passages (the reworded sentences of §§0.1, 0.2 and 0.3) compared with 1 source, bplzz §2.1, none shared beyond the formulas; the added lines and the docstring name library declarations and restate no source; largest share bplzz, 49 of 93 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- That the three removed theorems follow from the library's on the removed definitions was not elaborated again: the previous review derived the two interpolation statements, and this one compared the definitions by reading them at the pin.
- The description's counts for the whole pull request (154 declarations, 106 units, 27 suppliers, 28 consumers) were not recounted.

## Source issues

- none

## For the human reviewers

- none
