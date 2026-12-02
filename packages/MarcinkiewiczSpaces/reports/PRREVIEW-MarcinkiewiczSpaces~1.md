# Review of MarcinkiewiczSpaces (pull request #3474 at 44ca912)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons, none of which is a false theorem: every statement I could recompute or compare with de Pagter–Sukochev (arXiv:1912.01162) is true as written. The Tau Ceti rearrangement and Lorentz declarations that Layers 1 and 2 build on do not exist at the pinned Tau Ceti, so the base of the plan has no owner; the folder has no `Suggested.lean`; and about ten targets of Layers 3 and 4 are named by topic, without hypotheses or conclusion. There are two small corrections and three format notes. The thesis that carries every locator could not be read from a legal place, which is left to the human reviewers together with a licence question.

## R01 (P1) — The Tau Ceti rearrangement and Lorentz declarations that Layers 1 and 2 start from are not in the pinned Tau Ceti, so the scalar rearrangement has no owner

Layer 1 opens with "Use Tau Ceti's scalar decreasing rearrangement, including its order duality, equimeasurability, integral preservation and almost-everywhere congruence. Use its truncation formula", Layer 2 with "Use Tau Ceti's weak Lorentz quasi-norm, `eLorentzNorm`", and the supplier contracts name seven declarations "on Tau Ceti main". An implementer working at the pin finds none of them, and nothing in the roadmap says who proves them, so the Marcinkiewicz norm of the Conventions has nothing to stand on.

At the pin (`lake-manifest.json`, Tau Ceti revision `2fd255d`) the modules `TauCeti.MeasureTheory.Function.DecreasingRearrangement` and `TauCeti.MeasureTheory.Function.Lorentz` do not exist, and a search of the whole library for `decreasingRearrangement_le_iff`, `decreasingRearrangement_congr_ae`, `volume_restrict_setOf_lt_decreasingRearrangement`, `lintegral_decreasingRearrangement_eq_iInf_lintegral_sub`, `eLorentzNorm` and `MemLorentz` returns nothing. The only `decreasingRearrangement` there is the one for null sequences (`TauCeti/Topology/Order/DecreasingRearrangement.lean`, line 41, of type `(ι → ℝ) → ℕ → ℝ`), and the only measure-theoretic rearrangement is the symmetric one on a normed space (`TauCeti/MeasureTheory/Function/SchwarzRearrangement.lean`, line 129), a different object. Mathlib at the pin has neither a distribution function nor a Lorentz norm. NoncommutativeIntegration §1.1 and §1.6, which the contracts also cite, state singular numbers and the weak `Lp` and Lorentz gauges for operators affiliated with a semifinite von Neumann algebra; they do not state the measure-space objects `d_f`, `f*` or the truncation formula.

The smallest repair is to make these Layer 1 and Layer 2 targets of this roadmap, with their hypotheses: the definition of `f*` on a measure space, `f*(t) ≤ a ⇔ d_f(a) ≤ t`, equimeasurability, invariance under almost-everywhere equality, `∫ f dμ = ∫₀^∞ f*`, the truncation formula on an s-finite space, and the weak `Lp` quasi-norm `sup_{t>0} t^(1/p) f*(t)`; and to delete the seven names from the Tau Ceti contract. If Tau Ceti has gained them after the pin, they can be named again as library declarations once the pin contains them; the roadmap cannot rest on them before.

## R02 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and its module cannot be built

A roadmap folder carries `Suggested.lean`, which states the headline theorems that are statable at the pins and names in its module docstring those that are not. Here the folder holds only `README.md` and `metadata.toml`; there is no module `TauCetiRoadmap.MarcinkiewiczSpaces.Suggested` to build.

Some of the roadmap's results are statable now. The Grothendieck property is a short definition on Mathlib's `StrongDual`, `WeakDual` and `WeakSpace`, and with it the first item of Layer 3 can be stated against the pinned Tau Ceti: a Banach space is Grothendieck iff every bounded operator into `C₀(ℕ, 𝕜)` satisfies `ContinuousLinearMap.IsWeaklyCompact` (`TauCeti/Analysis/Normed/Operator/WeaklyCompact.lean`, line 60), as can stability under quotients and complemented subspaces. The endpoint criteria and the weak `Lp` corollary need the Marcinkiewicz space as a normed space, which does not exist at the pins.

Add the file: `import Mathlib` and the `TauCeti.*` modules used, the definition of the Grothendieck property with a real body, the Layer 3 statements that are statable, each with `sorry`, and a module docstring saying that the finite-interval and half-line criteria, the transfer theorem and the weak `Lp` corollary are not statable because the Marcinkiewicz Banach lattice is missing. No stand-in for `M_ψ`.

## R03 (P2) — About ten targets of Layers 3 and 4 are named by topic, with no hypotheses and no conclusion

An implementer cannot tell what to prove, and a reader cannot tell whether what is meant is true, for these items: "Kakutani representation", "the norm characterization of abstract L-spaces", "the equivalence between order continuity of the dual norm and weak nullity of bounded disjoint sequences" (disjoint sequences of the lattice or of its dual?), "the disjoint subsequence dichotomy", "Kühn's sufficient condition for weak convergence from testing disjoint sequences", "the dual disjointification result" (Layer 3, lines 73–84); and "Use the classification of atomless sigma-finite standard Borel measures up to null sets", "Establish the required isomorphism and projection lemmas along the way" (Layer 4, lines 104–108). The only locator for each is a theorem number in a thesis; the statement has to be in the README.

That the hypotheses matter is visible in the published account. Kühn's theorem there is an equivalence under a hypothesis the README attaches only to Lotz's theorem: for a Banach lattice `E` with the σ-interpolation property, `E` is Grothendieck iff `E*` has order continuous norm and every disjoint sequence in the positive cone of `E*` that is weak-star null is weakly null (de Pagter–Sukochev, Theorem 4.2). Order continuity of the dual norm is there equivalent to weak nullity of norm-bounded disjoint sequences of `E`, not of `E*`. The classification step is, in the same source, a measure-preserving isomorphism of measure algebras for a separable atomless σ-finite measure of total mass `γ` with Lebesgue measure on `(0, γ)` (Proposition 6.2, Step 1); neither library has it at the pin (Mathlib's `NoAtoms` file is the only atomless material), so "Use" hides a target.

For each item, write the sentence: the standing hypotheses, the quantifiers and the conclusion, in the style of the Lotz item of the same layer, which is complete. For the classification and for "the required isomorphism and projection lemmas", say that they are targets of Layer 4 and state them (the measure-algebra isomorphism; that `f ↦ f ⊗ 1` is an isometric lattice embedding of `E(μ)` into `E(μ × m)`; that averaging over the second factor is a positive contractive projection onto its range on a fully symmetric space).

## C01 — The one refereed source is listed without authors and carries no locator

The second reference reads "*The Grothendieck property in Marcinkiewicz spaces*, for the published endpoint characterization", with a link to a university record and no authors. It is B. de Pagter and F. A. Sukochev, arXiv:1912.01162, and it is the text in which a reader can check the headline results today: Theorem 5.6 (the two endpoint criteria), Theorem 4.3 (Lotz), Proposition 6.2 (transfer), Theorem 6.3 and Corollary 6.4 (σ-finite measures and weak `Lp`), in the numbering of the arXiv version 1.

Give the authors and add these locators beside the thesis numbers in Layers 3 and 4. Lotz's own paper (*Weak convergence in the dual of weak Lp*, Israel J. Math.) would be the primary locator for the Lotz item and the weak `Lp` corollary.

## C02 — The description says the work "starts with Tau Ceti's scalar rearrangement and weak Lorentz interfaces", which the pinned Tau Ceti does not have

This is the description's counterpart of R01. Once the rearrangement and the weak `Lp` quasi-norm are targets of the roadmap, the sentence would read: "The proposed library work starts with the scalar decreasing rearrangement and the weak Lorentz quasi-norm, adds the Marcinkiewicz Banach lattice …". The description would also say that the pull request adds a new roadmap and, after R02, that it carries a `Suggested.lean`.

## N01 — `NormedSpace.Dual` is not a name at the pinned Mathlib

The Mathlib contract lists `NormedSpace.Dual`; at the pin the continuous dual is `StrongDual` (`Mathlib/Topology/Algebra/Module/ContinuousLinearMap/Basic.lean`, line 96).

## N02 — "on Tau Ceti main" and four names of an external project in code font

"on Tau Ceti main" (line 143) dates the text; a contract states what the pin has. The four `GM.thesis_…` names in the References are declarations of the external formalization, not of this roadmap or the libraries; plain text, or a link to the repository, would keep a reader from searching the pins for them.

## N03 — Two Checks that would pin the endpoint criteria, and the constant of the norm comparison

For Layer 4, the gauge `ψ(t) = min(t, 1)` separates the two criteria: `ψ(st)/ψ(t) = s` near zero, so on a finite interval the space is `L∞` and Grothendieck, while `ψ(st)/ψ(t) = 1` for `t ≥ 1`, so on the half-line (where the space is `L¹ ∩ L∞`) the criterion fails. The gauge `ψ(t) = 1 + t` has lower limit `1` at zero and gives `L¹` on a finite interval. For Layer 2, "compare the two norms explicitly" could give the constants: `sup t^(1/p) f*(t) ≤ ‖f‖_{M_ψ} ≤ (p/(p−1)) · sup t^(1/p) f*(t)` for `ψ(t) = t^(1−1/p)`.

## Questions for the author

- Does thesis Theorem 5.5 assume more of `ψ` than the README's "real, positive and concave on `(0, ∞)`"? The published Theorem 5.6 takes `ψ : [0, γ) → [0, ∞)` non-zero, concave, continuous on `(0, γ)` with `ψ(0) = 0`. I could not open the thesis; my own computation finds no case where the README's wider class breaks the statement (see the table).
- Where is the Lean project `GrothendieckMarcinkiewicz` hosted, and under what licence? The README gives a revision hash and no address, so the claim that the four named theorems exist there could not be checked.

## Verified sound

Source abbreviations: "dPS" is de Pagter–Sukochev, arXiv:1912.01162v1, manifest id `GrothendieckMarcinkiewiczPaper`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `f*(t) = inf{a : d_f(a) ≤ t}` | `f = 1_E`, `μ(E) = m` | `d_f = m` on `[0,1)`, `0` after; `f* = 1` for `t < m`, `0` for `t ≥ m` | agrees with dPS line 69 | none |
| Conventions: weak `Lp` gauge `t^(1−1/p)` | `f = 1_E`; `p = 1`; `p = ∞` | `sup min(t,m)/t^(1−1/p) = m^(1/p)`; `p=1` gives `‖f‖₁`; `p=∞` gives `‖f‖∞` | consistent with dPS lines 583–585 | none |
| 1: truncation formula | `f = 0`; `f = ∞` on positive measure; point of mass `∞`, `f = 1`; `t > μ(X)` | `0 = 0`; `∞ = ∞`; `t = t` at `a = 1`; `∫f = ∫f` at `a = 0` | true | none |
| 1: subadditivity of `∫₀ᵗ f*` | from `(f+g−a−b)₊ ≤ (f−a)₊ + (g−b)₊` | infimum over `a + b` | follows | none |
| 1: supremum over sets of measure `t`, atomless | Lebesgue, `f = 1_[0,m)`, `t < m`, `t > m` | both sides `min(t, m)` | true; dPS lines 82–91 has `μ(A) ≤ t`, same value for `f ≥ 0` | none |
| 1: Check, atom of mass one | `t = 1/2`, `f = 1` | no set of measure `1/2`, supremum `0`; `∫₀^{1/2} f* = 1/2` | Check true, tests atomlessness | none |
| 2: `M_ψ` norm ≍ `sup t f*(t)/ψ(t)` under uniform gap | `ψ(st) ≥ cψ(t)`; `ψ = 1` (no gap) with `f = 1/u` on `(0,1)` | `t f*(t) ≤ ∫₀ᵗ f*`; converse constant `c ln s/(c−1)`; for `ψ = 1`: `sup t f*(t) = 1`, `‖f‖₁ = ∞` | true; dPS Lemma 5.4, lines 748–790 | none |
| 2: `∫₀ᵗ ψ(u)/u du ≤ Cψ(t)` | dyadic blocks `[t/s^(k+1), t/s^k]` | each `≤ c^(−k) ψ(t) ln s`; sum `ln s · c/(c−1) · ψ(t)` | true; dPS lines 756–788 (`s = 2`, `C = 1/(β−1)`) | none |
| 2: Checks | indicator; `ψ = t^(1−1/p)`; `ψ = 1` | `sup_{t<m} t^(1/p) = m^(1/p)`; ratio `s^(1−1/p) > 1`; ratio `1` | true | none |
| 2: weak `Lp` = `M_ψ`, `1 < p < ∞` | `ψ = t^(1−1/p)` | `∫₀ᵗ u^(−1/p) du = (p/(p−1)) t^(1−1/p)` | equivalent norms, constant `p/(p−1)` | N03 |
| 3: definition of Grothendieck | `c₀`: `eₙ* ∈ ℓ¹` | weak-star null, `⟨1, eₙ*⟩ = 1` in `ℓ∞`, not weakly null | `c₀` not Grothendieck; dPS lines 18–21 | none |
| 3: iff every operator to `c₀` weakly compact | `X = c₀`, identity; reflexive `X` | identity of `c₀` not weakly compact; all operators weakly compact | both directions consistent; `TauCeti.exists_isWeaklyCompact_apply_eq` is one half | R02 (statable) |
| 3: Grothendieck ⇒ dual norm order continuous | `ℓ¹`; `L∞` | `ℓ¹* = ℓ∞` not order continuous, `ℓ¹` not Grothendieck; `L∞` Grothendieck | true; dPS lines 861–862 via Theorem 4.2 | none |
| 3: Lotz's condition | compared clause by clause | σ-interpolation; `E*` order continuous; `x ≤ ‖x‖ T u₀`; `Tₙxₙ ≤ v` for disjoint `xₙ ∈ [0,u₀]` | README matches dPS Theorem 4.3, lines 501–508; README's disjointness hypothesis is what the proof uses (lines 527–530) | none |
| 3: Kühn, dual disjointification, Kakutani, L-space items | — | no statement to compute | not checkable | R03 |
| 4: finite interval iff gap at zero | `ψ = t`; `min(t,1)`; `1 + t`; `t^(1−1/p)` | ratios at `0`: `s`, `s`, `1`, `s^(1−1/p)`; spaces `L∞`, `L∞`, `L¹`, weak `Lp` | matches dPS Theorem 5.6 and (B), lines 596–600, 858–860 | N03 |
| 4: "some `s > 1`" versus `s = 2` | concavity: `ψ(st) ≤ ψ(t) + (s−1)(ψ(2t)−ψ(t))` for `s ≥ 2` | ratio at `s` tends to `1` when ratio at `2` does; `s < 2` by monotonicity | equivalent | none |
| 4: half-line iff gaps at `0` and `∞`; uniform gap | `ψ = min(t,1)`; `ψ = t`; middle range `[a,b]` | ratio at `∞`: `1`, `s`; `ψ(s^k t) ≥ cψ(s^(k−1)t) ≥ cψ(t)` once `s^(k−1)a` is past the threshold | matches dPS (A) and lines 607–616 | none |
| 4: transfer; `M_ψ(μ)`; weak `Lp(μ)` | counting measure on `ℕ`; finite set; `μ = 0`; finite `μ` with `ψ` on `(0,∞)` | complemented by averaging; finite-dimensional; zero space; `sup_{t ≥ γ}` equals value at `γ` | matches dPS Proposition 6.2, Theorem 6.3, Corollary 6.4, lines 918–919, 1016–1025 | none |

- Source locators checked against the text: 0 of the thesis (not readable); 14 statements compared with dPS at the lines given.
- Library declarations opened at the pin: `HasSolidNorm` (`Mathlib/Analysis/Normed/Order/Lattice.lean:47`), `WeakDual` and `WeakSpace` (`Mathlib/Topology/Algebra/Module/Spaces/WeakDual.lean:59, 199`), `StrongDual` (`…/ContinuousLinearMap/Basic.lean:96`), `ContinuousLinearMap.IsWeaklyCompact` (`TauCeti/Analysis/Normed/Operator/WeaklyCompact.lean:60`), `TauCeti.exists_isWeaklyCompact_apply_eq` (`…/WeaklyCompact/ZeroAtInfty.lean:46`), `schwarzRearrangement` (`TauCeti/MeasureTheory/Function/SchwarzRearrangement.lean:129`); seven cited Tau Ceti names and `NormedSpace.Dual` absent.
- Cross-roadmap citations resolved on main: BanachSpaceTheory B1 (§1.2 bidual), §2.1 (relative Eberlein–Šmulian), §2.6 (Gantmacher, adjoint), §5.4 (`C(K)* ≅ M(K)`); NoncommutativeIntegration §1.1, §1.6, §2.4. All exist; §1.1 and §1.6 are stated for von Neumann algebras (R01).
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are on main.
- Duplication: no Grothendieck-space definition, Banach-lattice dual, Marcinkiewicz or Lorentz function space in the pinned libraries or in another roadmap (searched by object on main and at the open heads). MeansMajorizationAndDiscreteInequalities lists rearrangements of functions as outside its scope.
- Overlap check: read BanachSpaceTheory, NoncommutativeIntegration, ApproximationSpaces, OperatorsOnBochnerSpaces (headings only for the last two); nothing shared. Weak compactness and `C(K)*` stay with BanachSpaceTheory, operator singular values and noncommutative Lorentz gauges with NoncommutativeIntegration; the scalar rearrangement on a measure space has no other owner (R01).
- Elaboration: none possible, the folder has no `Suggested.lean` (R02); no one-tactic probe and no `#check` comparison was run for the same reason.
- Changes outside the folder: none.

Source independence: 8 passages compared with 1 source (dPS), none shared; largest share the thesis `vandenBosch2019`, all 12 locator sentences; its text and table of contents could not be read, so wording and arrangement were not tested against it. By the theorem numbers cited, Layers 1–2 draw on Chapter 3, Layer 3 on Chapters 1–2, Layer 4 on Chapters 5, 6 and 4: not a run of chapters in order. Against dPS §§2–6: independent.

Research link: Layer 4 states the characterization of Grothendieck Marcinkiewicz spaces of de Pagter–Sukochev (2019, arXiv:1912.01162, Theorems 5.6 and 6.3), which extends Lotz's theorem that weak `Lp` is Grothendieck (Israel J. Math.); Layer 3 is Lotz's lattice criterion. Rests on the paper as read, and on the README's References.

## Not verifiable

- Every thesis locator of the README (Lemmas 1.25, 1.28, 2.31, 3.4, 3.17, 3.20, 3.26, 3.29–3.32; Theorems 1.27, 2.7, 2.13–2.14, 2.21, 2.24, 2.26, 2.34, 4.3, 5.5, 6.4, 6.8; Propositions 2.22, 2.33, 3.24, 6.5–6.7; Corollary 6.9; Definitions 3.1, 3.3, 3.21, 3.28): the thesis is on the TU Delft institutional repository, a host the sources service places in no licence class; I looked nowhere else.
- The Lean project `GrothendieckMarcinkiewicz` and its four named theorems: the README gives no address.
- Ownership against the open pull requests was checked by search over their READMEs at their heads, not by reading each.

## Source issues

- none

## For the human reviewers

- **Not tested.** All locators point to a 2019 TU Delft master's thesis (`vandenBosch2019`) that could not be read legally; wording and arrangement were compared only with de Pagter–Sukochev, arXiv:1912.01162.
- **Scope.** The main source is a master's thesis; the headline results are also in de Pagter–Sukochev (arXiv:1912.01162, which cites the thesis as its reference [1]) and, for weak `Lp`, in Lotz (Israel J. Math.).
- **Licence.** README lines 153–157 and the description say the roadmap is based on the author's Lean project `GrothendieckMarcinkiewicz` at a named revision; no address or licence is given. The folder contains no Lean adapted from it.
- **Licence.** The thesis host (TU Delft repository) is in no licence class of the sources service; a human can classify it or supply the text.
