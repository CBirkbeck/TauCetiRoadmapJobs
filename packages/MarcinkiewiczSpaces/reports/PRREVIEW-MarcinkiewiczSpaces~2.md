# Review of MarcinkiewiczSpaces (pull request #3474 at c6226a7)

**Verdict:** needs changes

**Summary.** Changes are needed. The three findings of the previous review are repaired, but the rewritten Layer 4 now contains a false lemma (the rearranging bijection on the half-line, R01) and an inverted formula for the element `u₀` fed to Lotz's theorem (R02), and one transfer step lacks its σ-finiteness hypothesis (R05). Two objects the roadmap says it owns already have owners on main: the atomless predicate with Sierpiński's theorem (SchattenClassesAndSchurMultipliers §7.1, R03) and the measure algebra with its classification (VonNeumannAlgebras Layer 2, R04). There are six small corrections and three format notes; the thesis that carries most locators still could not be read, which is left to the human reviewers.

## R01 (P1) — The rearranging bijection of Layer 4 does not exist on the half-line unless `f*(t) → 0` as `t → ∞`

The first item of Layer 4 (line 183) claims, for `0 < γ ≤ ∞`, every measurable `f : (0, γ) → (0, ∞)` with `f*` finite and every `a > 1`, a measure-preserving bijection `φ` with `a⁻¹ f ≤ f* ∘ φ ≤ a f` almost everywhere. The next item uses it for every `0 < γ ≤ ∞`, so an implementer will try to prove it on `(0, ∞)`, where it is false.

Take `γ = ∞`, `f = 1` on `(0, 1)` and `f = 2` on `[1, ∞)`. Then `d_f(s) = ∞` for `s < 2` and `0` for `s ≥ 2`, so `f* ≡ 2`, which is finite, and `f* ∘ φ ≡ 2` for every `φ`. On `(0, 1)` the right-hand inequality reads `2 ≤ a`, false for `1 < a < 2`; replacing the value `2` by `M` refutes every `a < M`. The published form has the missing hypothesis: de Pagter–Sukochev, Lemma 5.5(i), assumes `g ∈ S₀(0, γ)`, that is `g*(∞) = 0`, and treats general `f` separately in part (iii) by splitting off the constant `f*(∞)`.

The smallest repair: add "and, when `γ = ∞`, `f*(t) → 0` as `t → ∞`" to the hypotheses, and add the sentence that handles `f` with `f*(∞) > 0` (write `f = (f − f*(∞))₊ + f ∧ f*(∞)` and bound the second part by `‖f‖ ψ(t)/t` directly), since the domination hypothesis of Lotz's theorem is needed for every element of the space.

## R02 (P2) — The element `u₀(t) = 2t/ψ(t)` in the application of Lotz's theorem is inverted; it must be a multiple of `ψ(t)/t`

In the second item of Layer 4 (line 188) Lotz's theorem is applied "with `u₀(t) = 2t/ψ(t)`". With this `u₀` the domination hypothesis `|u| ≤ ‖u‖ T u₀` fails, so the route as written proves nothing.

For `ψ(t) = t^(1/2)` (the weak `L²` gauge) the formula gives `u₀(t) = 2 t^(1/2)`. On `(0, ∞)` this is unbounded and increasing, its rearrangement is identically `∞`, and it is not in `M_ψ`. On `(0, 1)` it is bounded, so every `T u₀` is bounded, while `u(t) = t^(−1/2)` lies in `M_ψ(0, 1)` with norm `sup_t (2 t^(1/2))/t^(1/2) = 2` and is unbounded. The correct element comes from `f*(t) ≤ (1/t) ∫₀ᵗ f* ≤ ‖f‖ ψ(t)/t`: it is a multiple of `ψ(t)/t`, which lies in `M_ψ` because `∫₀ᵗ ψ(u)/u du ≤ C ψ(t)` (Layer 2); de Pagter–Sukochev take `u₀ = 5ψ(t)/t` (proof of Theorem 5.6).

Replace `2t/ψ(t)` by `2ψ(t)/t`. After the repair of R01, check the constant for `γ = ∞`: for `f` with `f*(∞) > 0` the splitting adds `‖f‖ ψ(t)/t` to the bound, so a constant larger than `2` may be needed there.

## R03 (P2) — The atomless predicate and Sierpiński's theorem are already owned by SchattenClassesAndSchurMultipliers §7.1 on main

Layer 1 (lines 68–70), the Scope section ("This roadmap owns … the atomless predicate and Sierpiński's theorem") and `Suggested.lean` (`IsAtomless`, `IsAtomless.exists_subset_measure_eq`) plan an object a roadmap on main already plans, so the library would get two predicates and two proofs.

SchattenClassesAndSchurMultipliers §7.1 ("Atomless measures") calls `μ` atomless when no set is a `MeasureTheory.Measure.IsAtom` (pinned Tau Ceti, `TauCeti/MeasureTheory/Measure/Atom.lean`, line 59), and states Sierpiński's theorem with the same hypotheses: `A` measurable, `μ(A) < ∞`, `0 ≤ t ≤ μ(A)`, a measurable `B ⊆ A` with `μ(B) = t`. Its Conventions carry the same countable–cocountable witness. The two predicates agree: a measurable set of positive measure is not an atom exactly when it has a measurable subset of measure strictly between `0` and its own. The pinned Tau Ceti also proves the standard Borel case, `MeasureTheory.Measure.exists_subset_measure_eq_of_nullSingleton` (`TauCeti/MeasureTheory/Measure/AtomlessStandardBorel/Transport.lean`, line 115).

Cite SchattenClassesAndSchurMultipliers §7.1 for the predicate and for Sierpiński's theorem, remove both from what this roadmap owns, and keep here only the supremum formula for `∫_{(0,t]} f*`. In `Suggested.lean`, drop `IsAtomless.exists_subset_measure_eq` and state the hypothesis of the supremum formula as `∀ A, ¬ μ.IsAtom A` (importing `TauCeti.MeasureTheory.Measure.Atom`).

## R04 (P2) — The measure algebra and its classification by the Lebesgue interval are already planned in VonNeumannAlgebras Layer 2 on main

The "Measure algebras" item of Layer 4 (lines 214–220) defines the measure algebra with the metric `μ(A ∆ B)`, proves its separability and classifies the separable atomless ones, with no supplier. VonNeumannAlgebras Layer 2 on main already states, for finite measures, "the measure algebra modulo null sets with metric `μ(A△B)`" and "the measure-theoretic classification of separable nonatomic probability measure algebras by the Lebesgue interval"; BochnerSpaces consumes exactly this from it (its supplier table, "Finite measure algebras … and nonatomic interval classification"). The pinned Tau Ceti also has the standard Borel point-map form, `MeasureTheory.Measure.exists_mpModNull_equiv_unitInterval` (`TauCeti/MeasureTheory/Measure/AtomlessStandardBorel.lean`, line 63).

Cite VonNeumannAlgebras Layer 2 for the finite measure algebra and the probability case, and state as this roadmap's own target only what is new: the passage to σ-finite measures (the algebra of finite-measure classes, separability from a countably generated σ-algebra, and the isomorphism with `(0, μ(X))` for `μ(X) ≤ ∞` obtained by rescaling and by patching a countable partition into sets of finite measure).

## R05 (P2) — The isomorphism of function spaces induced by a measure-algebra isomorphism needs both measures σ-finite

The item at line 221 states, for arbitrary measure spaces, that a measure-preserving Boolean isomorphism of measure algebras induces a lattice isomorphism of the spaces of measurable functions modulo null functions. With the measure algebra defined on line 214 from sets of finite measure, this is false without σ-finiteness: a single point of mass `∞` and the empty space both have the one-element measure algebra, while their function spaces are `ℝ` and `0`. Add "for σ-finite measure spaces" to the sentence; every use in the Transfer item is σ-finite.

## C01 — Kakutani's theorem needs the norm to be the order-unit norm

Line 143 states the representation for "an AM-space with order unit `u`", sending `u` to the constant one, isometrically. `C(K, ℝ)` with `u = 2` is an AM-space in which `2` is an order unit, and no isometric lattice isomorphism onto a `C(K′)` sends `2` to `1`. The intended hypothesis is that the norm is `‖·‖_u`, equivalently that the closed unit ball is `[−u, u]`, as it is for the principal ideal of the preceding sentence. Say so, and say the same of the unit of the dual of an AL-space.

## C02 — Mathlib's `condExp` is zero off `L¹`, so the conditional expectation on `E(μ)` is a construction of this roadmap

The Mathlib contract lists `MeasureTheory.condExp`, and line 227 says the conditional expectation "is a well-defined positive linear contraction of `E(μ)`". At the pin `condExp` returns `0` unless `f` is integrable (`Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean`, line 103), and `E(μ)` is not inside `L¹`: `t^(−1/p)` is in weak `L^p(0, ∞)` and is not integrable. Say that the operator is the extension of `condExp` to `L¹ + L^∞` and that building it is a target of this item; on the product `X × (0, 1)` it is the fibre integral, which could be defined directly.

## C03 — "Stronger than `NoAtoms`" needs σ-finiteness or measurable singletons

Lines 33 and the docstring of `IsAtomless` say the atomless predicate is stronger than null singletons. It implies null singletons when `μ` is σ-finite or singletons are measurable (take a measurable hull of the point inside a set of finite measure). In general it does not: on `{0,1}^I` with `I` uncountable and the product σ-algebra, fix `x` and uncountably many disjoint countable blocks `K_i ⊆ I`; let `ν_i` be the law of a point equal to `x` off `K_i` and fair coin tosses on `K_i`, and `μ = ∑ ν_i`. Every measurable set containing `x` has measure `∞`, yet every set of positive measure has a subset of smaller positive measure. "For σ-finite measures it implies `NullSingletonClass`, and it is strictly stronger" would be accurate.

## C04 — Layer 2 uses the countable interpolation property before Layer 3 defines it

Line 88 asks Layer 2 to prove that `E_ρ(μ)` "has the countable interpolation property of Layer 3", so a Layer 2 target needs a Layer 3 definition. The definition needs only an order; either move it to Layer 2 (or the Conventions), or move this one statement to Layer 3 after the definition.

## C05 — Three pinned or owned special cases are not named

A reader cannot tell what exists already. (a) `TauCeti.exists_isWeaklyCompact_apply_eq` (`TauCeti/Analysis/Normed/Operator/WeaklyCompact/ZeroAtInfty.lean`, line 46) builds, from a weakly null sequence of functionals, the weakly compact operator into `c₀`: it is one half of the characterization at line 121. (b) BanachSpaceTheory §5.7 states the Dunford–Pettis criterion for `L¹(μ)`, `μ` finite; the AL-space criterion at line 155 is its abstract form and would say how it relates. (c) The standard Borel results named in R03 and R04. Name them in the Tau Ceti and BanachSpaceTheory contracts.

## C06 — The Scope section says NoncommutativeIntegration "uses the rearrangement of Layer 1", which it does not

Line 253: "Its identification of `μ_t` with the decreasing rearrangement for a commutative algebra uses the rearrangement of Layer 1." NoncommutativeIntegration is on main and its §1.1 names no supplier for that identification (its `*Needs:*` line lists VonNeumannAlgebras and Mathlib); a roadmap on main cannot consume this one. "Its §1.1 identifies `μ_t` with the decreasing rearrangement for a commutative algebra; Layer 1 builds that rearrangement and consumes nothing from it" states the relation without the dependency.

## N01 — The layers are bullet lists without numbered targets or `*Needs:*` lines

No item has an id a later roadmap could cite ("Layer 3, Kühn's theorem" is the best available), and the dependencies of each item are implicit. Numbered subsections (`### 3.4 Kühn's theorem`) with a `*Needs:*` line each would fix both.

## N02 — `NoAtoms` is a deprecated alias at the pin

Lines 33 and 78 and the docstring of `IsAtomless`: the class is `MeasureTheory.NullSingletonClass` (`Mathlib/MeasureTheory/Measure/Typeclasses/NullSingletonClass.lean`, line 31; `NoAtoms` is deprecated at line 34).

## N03 — `not_isGrothendieck_zeroAtInfty` restates the Check of line 127

It is labelled a Check in its docstring, which is the right label; it could equally live only in the README.

## Questions for the author

- Does thesis Lemma 4.2 assume `f*(∞) = 0` on the half-line (R01), and is `u₀` in thesis Theorem 5.1 `2ψ(t)/t` (R02)? The thesis could not be read.
- Where is the Lean project GrothendieckMarcinkiewicz of the Provenance section hosted, and under what licence? The README gives no address, so the claim that it proves Layers 1 to 4 could not be checked.

## Verified sound

"dPS" is de Pagter–Sukochev, arXiv:1912.01162v1, source id `GrothendieckMarcinkiewiczPaper`.

Previous findings: R01 (rearrangement had no owner) repaired, Layer 1 "Define `d_f` and `f*` as in the Conventions" and the Tau Ceti contract now names only declarations present at the pin; R02 (no `Suggested.lean`) repaired, the file elaborates; R03 (targets named by topic) repaired, each item now has hypotheses and conclusion; C01, C02, N01–N03 applied.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `decreasingRearrangement_le_iff` | `t < 0`; `s = ∞`; non-measurable `f` | `ofReal t = 0`; `d_f(∞) = 0` so the set is nonempty; infimum attained by right continuity of the outer measure | true | none |
| `distribution_decreasingRearrangement` | `s = ∞`; `d_f(s) = ∞` | `{t > 0 : s < f*(t)} = (0, d_f(s))`; volumes `0`, `∞` | true | none |
| Truncation formula | `t = 0`; `f*(t) = ∞`; point of mass `∞`, `f = 1` | `c = ∞` gives `0 + 0·∞ = 0`; both sides `∞`; `t = t` at `c = 1` | true | none |
| Subadditivity; `(f+g)*(s+t) ≤ f*(s)+g*(t)`; `(cf)* = c f*` | `c = 0`, `f* = ∞` | `{f+g > a+b} ⊆ {f>a} ∪ {g>b}`; `0·∞ = 0` | true | none |
| Supremum over sets of measure `t` | atom of mass 1, `t = 1/2`; `f = 1 − 1/x` on `[1,∞)`; `t > μ{f>0}` | sup over no sets `0` vs `1/2`; both `t`; needs `t ≤ μ(X)` | true; Check true | none |
| Atomless vs null singletons | countable–cocountable; uncountable product | points null, whole space an atom; `μ*{x} = ∞` yet atomless | Check true; "stronger" needs σ-finite | C03, N02 |
| Sierpiński (Lean) | `t = 0`; no σ-finiteness | `∅`; restrict to `C`, finite | true; owner on main | R03 |
| Function norm, completeness, interpolation | `ρ(f) < ∞`, `f = ∞` on `A` | `nρ(1_A) ≤ ρ(f)` so `A` null; `w = sup u_n`, `|w| ≤ |u₁| ∨ |v₁|` | true | C04 |
| `‖f‖′ ≤ ‖f‖ ≤ ((s−1)c/(c−1))‖f‖′` | dyadic blocks | `∑ c^(−k) ψ(t) ln s = (c ln s/(c−1)) ψ(t)`, `ln s ≤ s−1` | true | none |
| Gauge conditions | common `s`; power bound; converse integral bound | flat stretch contradicts gap at `∞`; `α = log c/log s`; `ψ(t/s) ln s ≤ Cψ(t)` | true | none |
| Weak `L^p` | indicator; `ψ = t^(1−1/p)` | `m^(1/p)`; `∫₀ᵗ u^(−1/p) = (p/(p−1)) t^(1−1/p)`; constant `2^(1/p)` | true | none |
| Layer 2 Checks | `min(t,1)`; `1+t`; `γ ≤ 1` | ratios `s`/`1` at `0`, `1` at `∞`; norms `‖f‖_∞`, `max(‖f‖₁,‖f‖_∞)`, `≍ ‖f‖₁` | true | none |
| `isGrothendieck_iff_forall_isWeaklyCompact` | `E = c₀`; reflexive `E` | identity not weakly compact; all weakly compact | consistent | C05 |
| `of_surjective`, `of_closedComplemented`, `of_forall_seq` | no completeness in the second | `T*` embedding by open mapping; `ι* f* = id`; Eberlein–Šmulian on `T x_n` | true | none |
| Disjoint sequences weakly null (Lean) | `ℓ¹` basis | `e_n` not weakly null, `ℓ¹` not Grothendieck; scalar order follows from closed cone | true | none |
| Kakutani | `C(K)`, `u = 2` | no isometry sends `2` to `1` | needs order-unit norm | C01 |
| Dichotomy; ℓ¹ estimate ⇒ `δ` | `|∑ a_n v_n| = ∑ |a_n||v_n|`; Helly | `ε ∑|a_n| ≤ ‖x′‖‖∑ a_n v_n‖`; `δ = c/2` | true | none |
| Kühn; Lotz; dual disjointification | clause by clause | match dPS Theorems 4.2, 4.3, Proposition 3.8 (lines 494, 501, 341) | true | none |
| Rearranging bijection | `γ = ∞`, `f = 1` on `(0,1)`, `2` after | `f* ≡ 2`; needs `2 ≤ a` | false for `a < 2` | R01 |
| `u₀ = 2t/ψ(t)` | `ψ = t^(1/2)` on `(0,1)` and `(0,∞)` | `u₀ = 2t^(1/2)`: bounded vs `t^(−1/2)` of norm 2; `u₀* ≡ ∞` | false | R02 |
| Necessity; step function `P` | `ψ(0⁺) > 0`; `ψ` bounded; convex combinations | ℓ¹ lower bounds `a/ψ(T)`, `1/L`; `ψ(2^k) ≤ ∫₀ᵗ P ≤ ψ(2^(k+1))`; norm `≥ ψ(τ)/(2ψ(Nτ)) → 1/2` | true | none |
| Endpoint criteria and Checks | `min(t,1)`; `1+t` | `L^∞(0,1)`; `L¹ ∩ L^∞` has complemented `ℓ¹`; `L¹(0,1)` | match dPS Theorem 5.6 | none |
| Measure algebra isomorphism | point of mass `∞` vs empty space | algebras `{∅}`, functions `ℝ` vs `0` | needs σ-finite | R05, R04 |
| Conditional expectation; transfer; σ-finite spaces | `t^(−1/p)` on `(0,∞)`; `μ = 0` | not integrable, `condExp = 0`; zero space | match dPS Proposition 6.2, Theorem 6.3, Corollary 6.4 | C02 |

- Source locators checked against the text: 6 of dPS (Theorems 4.2, 4.3, 5.6, Proposition 6.2, Theorem 6.3, Corollary 6.4), all correct; 0 of the thesis, Lotz, Kühn, Meyer-Nieberg.
- Library declarations opened at the pin: `ContinuousLinearMap.IsWeaklyCompact` and `isWeaklyCompact_precomp_iff` (`WeaklyCompact.lean:60, 304`), the Eberlein–Šmulian module, `exists_isWeaklyCompact_apply_eq`, `Measure.IsAtom`, `exists_subset_measure_eq_of_nullSingleton`, `exists_mpModNull_equiv_unitInterval`, `NullSingletonClass`, `condExp`.
- Cross-roadmap citations resolved on main: BanachSpaceTheory §1.2, §1.3, §2.1, §2.6, §5.4 exist; NoncommutativeIntegration §1.1 read.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 14 `sorry` warnings and nothing else; elaborated types compared with the README, none differs (`CountableInterpolation` needs only the order, by design).
- One-tactic probe on a copy: `rfl`, `simp` with the definitions unfolded and `infer_instance` close none of the 14 theorems.
- Headlines (endpoint criteria, transfer, σ-finite and weak `L^p`, Kühn, Lotz) are not statable at the pins and the module docstring says so; no stand-in.
- Changes outside the folder: none.

Overlap check: read BanachSpaceTheory, NoncommutativeIntegration, SchattenClassesAndSchurMultipliers, VonNeumannAlgebras Layer 2, LocallyConvexDuality (scope); the atomless predicate and Sierpiński's theorem belong to SchattenClassesAndSchurMultipliers §7.1 (R03), the finite measure algebra and its classification to VonNeumannAlgebras Layer 2 (R04); weak compactness and `C(K)*` stay with BanachSpaceTheory; Grothendieck spaces, Banach lattice duality and the scalar rearrangement have no other owner. Ownership against the open pull requests was checked by search over their READMEs, not by reading each.

Source independence: 10 passages compared with 1 source (dPS), none shared beyond forced hypotheses; largest share the thesis, about 20 of 30 locator sentences; its text and table of contents could not be read. Against dPS §§2–6: Layer 2 draws on §2 and §5, Layer 3 on §§3–4, Layer 4 on §§5–6, not one to one; independent.

Research link: Layer 4 states the characterization of Grothendieck Marcinkiewicz spaces of de Pagter–Sukochev (2019, Theorems 5.6 and 6.3), extending Lotz's theorem (2010) that weak `L^p` is Grothendieck; the paper leaves the noncommutative case open. Rests on dPS as read and the README's References.

## Not verifiable

- Every thesis locator: the TU Delft repository is a host in no licence class of the sources service; nothing else was tried.
- Lotz (Israel J. Math. 2010), Theorems 1 and 2: paywalled. Kühn (Arch. Math. 1980), Proposition 1: no legal copy found. Meyer-Nieberg, Theorems 2.4.14 and 5.3.13: not read; dPS cites both for the same statements (lines 406, 488).
- The Lean project GrothendieckMarcinkiewicz: no address given.

Automatic checks set aside as false positives: the report that the Eberlein–Šmulian module name occurs nowhere (the module exists at the pinned Tau Ceti); the report that `CountableInterpolation` lost its Banach-lattice binders (its body uses only the order).

## Source issues

- none

## For the human reviewers

- **Not tested.** Most locators point to a 2019 TU Delft master's thesis that could not be read legally; wording and arrangement were compared only with de Pagter–Sukochev, arXiv:1912.01162.
- **Scope.** The main source is a master's thesis; the headline results are also in de Pagter–Sukochev (which cites the thesis as [1]) and, for weak `L^p`, Lotz (2010).
- **Licence.** README lines 299–303 name the author's Lean project GrothendieckMarcinkiewicz with no address or licence; whether `Suggested.lean` is adapted from it could not be checked.
- **Licence.** The thesis host (TU Delft repository) is in no licence class; a human can classify it or supply the text.
