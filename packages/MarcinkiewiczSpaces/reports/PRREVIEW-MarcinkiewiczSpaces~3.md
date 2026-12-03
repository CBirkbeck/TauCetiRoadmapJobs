# Review of MarcinkiewiczSpaces (pull request #3474 at ad57557)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the measure algebra of finite-measure classes that §4.8 builds and the Scope section claims is already planned, for arbitrary measures, by BochnerSpaces §3.3 on main, and its separability for a countably generated σ-algebra is a Mathlib instance (R01). All five findings of the previous review are repaired, and no statement of this head was found false: the rearrangement lemmas, the gauge estimates, the Layer 3 lattice statements and the whole sufficiency and necessity routes of Layer 4 were recomputed. There are five small corrections and three format notes; the thesis that carries most locators still cannot be read legally, which is left to the human reviewers.

## R01 (P2) — The algebra of finite-measure classes with the metric `μ(A ∆ B)` already has an owner on main (BochnerSpaces §3.3), and its separability for a countably generated σ-algebra is in Mathlib

§4.8 (lines 410–414) builds, for σ-finite `μ`, "measurable sets of finite measure modulo null symmetric difference, with union, intersection and relative complement and metric `μ(A ∆ B)`" and proves separability "when the sigma-algebra is countably generated"; the Scope section (line 495) says "This roadmap supplies the sigma-finite extension." An implementer would build this quotient a second time.

BochnerSpaces §3.3 on main ("Separability of Bochner spaces", README lines 376–405) already extends VonNeumannAlgebras Layer 2's construction "to arbitrary `μ`": the metric space of finite-measure measurable sets modulo null symmetric difference with `d([A],[B]) = μ(A△B)`, built as the `SeparationQuotient` of the finite-measure part of Mathlib's `MeasuredSets μ`; its API descends union, intersection and difference, identifies the finite case with VonNeumannAlgebras' algebra, proves compatibility with restriction and measure-preserving maps, and identifies separability of the quotient with `MeasureTheory.IsSeparable μ`. The pinned Mathlib has the separability statement itself: the instance `[CountablyGenerated X] [SFinite μ] : IsSeparable μ` (`Mathlib/MeasureTheory/Measure/SeparableMeasure.lean`, line 382; the σ-finite form `isSeparable_of_sigmaFinite` at line 352).

The smallest repair: in §4.8 cite BochnerSpaces §3.3 for the quotient, its metric, its operations and its transport, and Mathlib's instance for separability; keep as this roadmap's own target only what neither has, the classification of a separable atomless σ-finite algebra by the finite-measure classes of Lebesgue measure on `(0, μ(X))` (rescaling and patching a countable partition). Change the Scope sentence accordingly, and add BochnerSpaces §3.3 to the supplier contracts and to the `*Needs:*` lines of §§4.8–4.9.

## C01 — The lemma cited for the half-line in §4.1 proves one inequality with `a = 2`, not the two-sided comparison for every `a > 1`

Line 316 gives "de Pagter–Sukochev, Lemma 5.5(i) for the half-line" for `a⁻¹ f ≤ f* ∘ φ ≤ a f`. That lemma (GrothendieckMarcinkiewiczPaper lines 806–808) states only `g ≤ 2 (g* ∘ σ)` for `g > 0` with `g*(∞) = 0`, and refers to another paper for the proof. The two-sided statement is true (the bands `a^k < f ≤ a^(k+1)` and those of `f*` have equal finite measure once `d_f(s) < ∞` for `s > 0`, and they exhaust `(0, γ)` because `f > 0` almost everywhere), and §4.2 uses only `f ≤ 2 f* ∘ φ`. Say that the cited lemma gives the one-sided form with `a = 2` and that the band argument of the item proves the rest.

## C02 — §4.3 uses that each endpoint gap does not depend on `s`, which §2.4 states only for the uniform gap

The Conventions define the gap at zero and the gap at infinity each "for some `s > 1`", and §2.4 (line 145) proves the uniform gap from the two endpoint gaps "for a common `s`". §4.3 (line 362) and the criterion of §4.6 then pass from the two gaps, each with its own `s`, to the uniform gap. The missing step is true and one line: for `1 < s′ < s`, concavity gives `ψ(s′t) − ψ(t) ≥ ((s′ − 1)/(s − 1)) (ψ(st) − ψ(t))` pointwise, and for `s′ > s` monotonicity does, so each lower limit is `> 1` for one `s > 1` iff for every `s > 1`. Add that sentence to §2.4.

## C03 — Three hypotheses are not needed where they stand

(a) §1.2 and §1.3 (lines 75, 82) and the three Lean statements assume the space s-finite. The layer-cake identity `∫ f dμ = ∫_{(0,∞)} d_f` holds for every measure (Mathlib's `MeasureTheory.lintegral_eq_lintegral_meas_lt`, `Mathlib/MeasureTheory/Integral/Layercake.lean`, line 494, has no finiteness hypothesis), and so do `∫ (f − c)₊ dμ = ∫_{(c,∞)} d_f` and the truncation formula; a point of mass `∞` with `f = 1`, `t = 1` gives `1` on both sides. (b) §2.1 (line 118) asks for countable interpolation of `E_ρ(μ)` "under that same hypothesis" (Fatou): for `u_n ↑`, `v_n ↓`, `u_n ≤ v_n`, the pointwise supremum `w` of the `u_n` satisfies `|w| ≤ |u₁| ∨ |v₁|`, so `w ∈ E_ρ(μ)` for every function norm. (c) §4.1 assumes `f*` finite on `(0, γ)`, which follows from `f` finite almost everywhere when `γ < ∞` and from `f*(t) → 0` when `γ = ∞`. Each may be dropped, or kept with a word that it is a convenience.

## C04 — "Its elements are finite almost everywhere" in §2.1 says nothing for classes of real-valued functions

Line 117: `E_ρ(μ)` is defined inside `X →ₘ[μ] ℝ`, whose elements are finite everywhere. The statement with content is about the function norm: if `f : X → ℝ≥0∞` is measurable with `ρ(f) < ∞`, then `f < ∞` almost everywhere (`n ρ(1_A) ≤ ρ(f)` on `A = {f = ∞}` forces `ρ(1_A) = 0`). This is what the completeness proof and the passage from `ρ(f*)` to a class use; state it in that form.

## C05 — The pull request's description names one supplier; the head has three, and four after R01

The description says "BanachSpaceTheory supplies weak compactness, Gantmacher's theorem and the duality infrastructure." The head also consumes SchattenClassesAndSchurMultipliers §7.1 (atomless measures, Sierpiński's theorem, products) and VonNeumannAlgebras Layer 2 (finite measure algebras and the probability classification), both added since the description was written, and it imports `TauCeti.MeasureTheory.Measure.Atom`. Add a sentence naming them (and BochnerSpaces §3.3 once R01 is repaired).

## N01 — `Suggested.lean` imports five `Mathlib.<submodule>` lines instead of the single line `import Mathlib`

Lines 5–9. The house form is `import Mathlib` followed by the individual `TauCeti.*` modules (as in BanachSpaceTheory and SchattenClassesAndSchurMultipliers on main); the file elaborates either way.

## N02 — §§3.3 and 3.4 carry no locator

The Riesz–Kantorovich formulas, Dedekind completeness of the dual and the definition of an order continuous norm are standard; a textbook locator (for instance into Meyer-Nieberg, already in the References) would let a reader check the exact form.

## N03 — The Provenance section describes the state of a private repository

Lines 558–562 ("The repository and its Git history are local") is the only passage of the README that is not timeless mathematics; a reader a year from now cannot check it. It could move to the pull request's description.

## Verified sound

"dPS" is de Pagter–Sukochev, arXiv:1912.01162v1, source id `GrothendieckMarcinkiewiczPaper`.

Previous findings, each against this head. R01 (bijection on the half-line): repaired, §4.1 "For `γ = ∞` also assume `f*(t) → 0` as `t → ∞`", with the counterexample kept as a control and the case `f*(∞) > 0` handled in §4.2. R02 (`u₀` inverted): repaired, "Apply Lotz's theorem with `u₀ = 5Ψ`, where `Ψ(t) = ψ(t)/t`"; constant recomputed below. R03 (atomless predicate, Sierpiński): repaired, §1.4 and the Scope cite SchattenClassesAndSchurMultipliers §7.1 and the Lean hypothesis is `∀ A, ¬ μ.IsAtom A`. R04 (finite measure algebra): repaired for VonNeumannAlgebras Layer 2; the σ-finite extension it left here has another owner (R01 above). R05 (σ-finiteness in transport): repaired, §4.9 "For two sigma-finite measure spaces", with the control. C01–C06 and N01–N03 applied (order-unit norm in Kakutani; `condExp` extended to `L¹ + L^∞` as a target; "for sigma-finite measures this implies `NullSingletonClass`"; interpolation moved to the Conventions; the three pinned special cases named; the NoncommutativeIntegration sentence; numbered subsections with `*Needs:*`; `NullSingletonClass`; the `c₀` Check left to the README).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 duality `f*(t) ≤ s ↔ d_f(s) ≤ t` (Lean) | `t < 0`; `s = ∞`; non-measurable `f` | `ofReal t = 0`; `d_f(∞) = 0`; `{f>s} = ⋃{f>s+1/n}`, outer measure continuous from below | true | none |
| §1.1 `(cf)* = c f*`, `(f+g)*(s+t)`, `f_n* ↑ f*` | `c = 0`, `f* = ∞`; `t = 0` | `0·∞ = 0`; `{f+g>a+b} ⊆ {f>a}∪{g>b}`; `d_f(L) ≤ t` for `L = sup f_n*(t)` | true | none |
| §1.2 equimeasurability, integral (sample; Lean) | `d_f(s) = 0, ∞`; mass-`∞` point | `{t>0 : s<f*(t)} = (0, d_f(s))`; both integrals `∫₀^∞ d_f` | true; s-finite unused | C03 |
| §1.3 truncation, subadditivity (Lean) | `t = 0`; `f*(t) = ∞`; mass-`∞` point, `f = 1`, `t = 1` | `c = ∞`: `0`; both `∞`; `inf = 1` at `c = 1` | true | C03 |
| §1.4 supremum (Lean) | atom of mass 1, `t = 1/2`; `f = 1 − 1/x`; `t = μ(X)` | empty sup `0` vs `1/2`; both `t`, not attained; `A = X` | true | none |
| §1.5 Checks (sample) | indicator, measure `m`; `m = ∞` | `d = m` on `[0,1)`, `0` after: `f* = 1_{(0,m)}`; `f* ≡ 1` | true | none |
| §2.1 norm, completeness, interpolation | `ρ(f)<∞`, `f=∞` on `A`; `u_n↑, v_n↓` | `nρ(1_A) ≤ ρ(f)`; `w = sup u_n`, `|w| ≤ |u₁|∨|v₁|` without Fatou | true | C03, C04 |
| §2.2 full symmetry, `f ↦ ρ(f*)` (sample) | triangle inequality; `∫₀ᵗ f* = ∞` | `(f+g)* ≺≺ f*+g*`; then every `g ≺≺ f`, `ρ ≡ 0`: so `E ⊆ L¹+L^∞` | true; dPS lines 225–227, 907–909 | none |
| §2.3 Marcinkiewicz norm, `‖f‖′ ≤ ‖f‖` (sample) | indicator; `t ≥ γ` | `min(t,m)/ψ(t)` bounded since `t/ψ(t)` increases; sup attained at `γ` | true | none |
| §2.4 gaps, gauge integral, comparison (sample) | `1<s′<s`; flat stretch; blocks `(t/s^(k+1), t/s^k]` | `1+((s′−1)/(s−1))(c−1)`; flat forces constant, no gap at `∞`; `Σ c^(−k) ln s ψ(t)` | true; endpoint gaps need the first for each | C02 |
| §2.5 weak `L^p` | `ψ = t^(1−1/p)` | `‖f‖′ = ‖f‖_{p,∞}`; `∫₀ᵗ u^(−1/p) = (p/(p−1)) t^(1−1/p)`; `2^(1/p)` from `t/2` | true | none |
| §2.6 Checks (sample) | `min(t,1)`; `1+t`; `γ ≤ 1` | ratios `s` at `0`, `1` at `∞`; `→ 1` at `0`; `max(‖f‖₁,‖f‖_∞)` exactly; `‖f‖₁/(1+γ) ≤ ‖f‖ ≤ ‖f‖₁` | true | none |
| §3.1 operator form, surjection, complemented, separable reduction (Lean) | `c₀`; no completeness for complemented | identity not weakly compact; `ι*P* = id`; `T*` embedding by open mapping | true | none |
| §3.2 Checks (sample) | `e_n* ∈ ℓ¹` against `(1,1,…)` | weak-star null; value `1` for all `n` | true | none |
| §3.3 dual lattice (sample) | — | `x'⊓y'` on the ideal uses only `0 ≤ v ≤ u`; standard | consistent | N02 |
| §3.4 order continuity (sample) | `ℓ^∞` tails `1_{[n,∞)}` | infimum `0`, norm `1`: not order continuous | definition standard | N02 |
| §3.6 disjoint sequences (sample; Lean) | no interpolation assumed; `ℓ¹`; `β < 2` | `P y = Σ φ_n(y) x_n/φ(x_n)` bounded by `Cφ(|y|)/ε`: complemented `ℓ¹`; `2^k ε ≤ ‖x'‖ β^k C` | true; dPS lines 406, 411–449 | none |
| Lean lattice theorem, no ordered-scalar binder | cone closed, `n y ≥ 0 ⇒ y ≥ 0` | `‖x⁻−y⁻‖ ≤ ‖x−y‖`; `n y⁻ = (ny)⁻` | positive reals act positively; true | none |
| §3.7 AL and `C(K)*` criteria (sample) | `N` disjoint norm-one terms; finite `K` | `N(1−ε) ≤ ‖u‖`; condition vacuous, all bounded sets compact | true | none |
| §3.8 disjointification, norming (sample) | unbounded `x'_n`; `F = ∅`; Helly with `α_n = 1` | normalise by `x'_n(u₀)`; `E ≠ 0`; `‖x‖ ≤ 1/c+ε`, `δ = c/2` | true; dPS Proposition 3.8 (line 341) | none |
| §3.9 Kühn, §3.10 Lotz | clause by clause | dPS Theorems 4.2 (line 494), 4.3 (line 501); `|u| ≤ ‖u‖Tu₀` equals (a) | match | none |
| §4.1 comparison | `γ=∞`, `f = 1` then `2`; bands | `f* ≡ 2`, needs `2 ≤ a`; `|A_k| = d_f(a^k) − d_f(a^(k+1)) = |B_k|` finite | true two-sided; source one-sided | C01 |
| §4.2 sufficiency | slope `ℓ` at `t/2`; `b = f*(∞) > 0`, `ψ(t) = t` | `2(Cψ(t/2) − ℓt/2) + ℓt`; `β = 2/c₂`; `4 + 1 = 5`; `d_{sup} ≤ Σ d_{f_n} ≤ d_{u₀}` | true; dPS lines 813–896 | none |
| §4.3 endpoint gaps (sample) | `γ<∞`: `ψ̃ = ψ` on `(0,δ]`, `ψ(δ)(t/δ)^α` after | concave if `α ≤ (c−1)/(s−1)`, since `ψ′(δ) ≥ ((c−1)/(s−1))ψ(δ)/δ` | true | C02 |
| §4.4 necessity | `ψ(0⁺) = a > 0`; `ψ ≤ L` | `‖f‖₁/ψ(T) ≤ ‖f‖ ≤ ‖f‖₁/a`; `‖Σ a_n 1_{(n,n+1)}‖ ≥ Σ|a_n|/L` | true | none |
| §4.5 profiles | `P` on `(2^k, 2^(k+1)]`; `N` copies | `ψ(2^k) ≤ ∫₀ᵗ P ≤ ψ(2^(k+1)) ≤ 2ψ(t)`; norm `≥ ψ(τ)/(2ψ(Nτ)) ≥ 1/4` | true | none |
| §4.6 criteria, §4.7 Checks (headline) | `min(t,1)`; `1+t` | `L^∞(0,1)`; `L¹∩L^∞` with `ℓ¹` basis `1_{(n,n+1)}`; `L¹(0,1)` | match dPS Theorem 5.6 (line 858) | none |
| §4.8 measure algebra | BochnerSpaces §3.3; Mathlib instance | same quotient, metric, operations; `IsSeparable` at line 382 | two owners | R01 |
| §4.9–4.10 transport, expectation | mass-`∞` point vs `∅`; `t^(−1/p)` | algebras equal, functions `ℝ` vs `0`; not integrable, needs `L¹+L^∞` | true | none |
| §4.11 transfer (sample; headline) | atoms; `μ = 0`; swap of factors | complemented in `E(μ×λ)`; zero space; §7.1 gives `λ⊗μ` atomless | match dPS Proposition 6.2 (line 918) | none |
| §4.12 σ-finite and weak `L^p` (sample; headline) | `γ < ∞` with atoms; power gauge | by §4.6 then §4.11; ratio `s^(1−1/p) > 1` | match dPS Theorem 6.3, Corollary 6.4 (lines 1016, 1021) | none |

- Source locators checked against the text: 9 of dPS (Theorems 4.2, 4.3, 5.6, 6.3, Lemmas 5.4, 5.5(i), Proposition 6.2 and its Step 1, Corollary 6.4); 8 exact, Lemma 5.5(i) weaker than the statement (C01). Thesis, Lotz, Kühn, Meyer-Nieberg: 0.
- Library declarations opened at the pin: `MeasureTheory.Measure.IsAtom` (`TauCeti/MeasureTheory/Measure/Atom.lean:59`), `exists_mpModNull_equiv_unitInterval` (`AtomlessStandardBorel.lean:63`), `exists_subset_measure_eq_of_nullSingleton` (`Transport.lean:115`), `TauCeti.exists_isWeaklyCompact_apply_eq` (`WeaklyCompact/ZeroAtInfty.lean:46`), `IsWeaklyCompact` and `isWeaklyCompact_precomp_iff` (`WeaklyCompact.lean:60, 304`), the Eberlein–Šmulian module, Mathlib `NullSingletonClass` (line 31), `lintegral_eq_lintegral_meas_lt` (`Layercake.lean:494`), `IsSeparable` (`SeparableMeasure.lean:339, 352, 382`).
- By object, the pinned Mathlib and Tau Ceti have no distribution function or decreasing rearrangement of a function on a measure space (Tau Ceti's `decreasingRearrangement` is of families `ι → ℝ`), no weak `L^p`, no Grothendieck space, no order continuous norm, no lattice structure on the dual.
- Cross-roadmap citations resolved on main: BanachSpaceTheory §§1.2, 1.3, 2.1, 2.6, 5.4, 5.7; SchattenClassesAndSchurMultipliers §7.1 (predicate, Sierpiński, products, the countable–cocountable control); VonNeumannAlgebras Layer 2 (finite measure algebra, probability classification); NoncommutativeIntegration §1.1 and §1.6.
- Dependency check: `depcheck: 34 roadmaps, 259 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else; the 16 elaborated types were compared with the README, none differs in generality except that the Lean lattice theorem omits the ordered scalar action, which it does not need.
- One-tactic probe on a copy: `rfl`, `simp` with the four definitions unfolded and `infer_instance` close none of the 12 theorems.
- Headlines (endpoint criteria, transfer, σ-finite and weak `L^p`, Kühn, Lotz) are not statable at the pins; the module docstring names each with the missing carrier, and there is no stand-in.

Overlap check: read BanachSpaceTheory, SchattenClassesAndSchurMultipliers, BochnerSpaces, VonNeumannAlgebras Layer 2, NoncommutativeIntegration (main); searched the open heads, BanachSpaceTheory's revision, OperatorsOnBochnerSpaces and RandomClosedSetsAndBooleanModels among them, by object and found no owner of a shared object there. Finite-measure classes with metric `μ(A△B)` for arbitrary measures: BochnerSpaces §3.3 (R01). Atomless measures and Sierpiński: SchattenClassesAndSchurMultipliers §7.1. Finite measure algebra and probability classification: VonNeumannAlgebras Layer 2. Weak compactness and `C(K)*`: BanachSpaceTheory. Generalized singular values and weak `L^p` of a trace: NoncommutativeIntegration §§1.1, 1.6, on another carrier. Scalar rearrangements, Banach function spaces, Grothendieck spaces and the Banach lattice dual: this roadmap, no other owner found.

Source independence: 11 passages compared with 1 source (dPS), none shared beyond hypothesis lists the mathematics forces; largest share the thesis, 27 of 37 locators; its text and table of contents could not be read. By its numbering Layers 1–2 draw on its chapter 3, Layer 3 on chapters 1–2, Layer 4 on chapters 4–6, not in its order; against dPS §§2–6 the layers do not map one to one: independent as far as checked.

Research link: Layer 4 states the characterization of Grothendieck Marcinkiewicz spaces of de Pagter–Sukochev (2019, Theorems 5.6 and 6.3), which extends Lotz's theorem (2010) that weak `L^p` is Grothendieck and leaves the noncommutative case open. Rests on dPS as read (lines 30–51) and the README's References.

## Not verifiable

- Every thesis locator (27, among them those of the sampled §§1.2, 2.2, 2.3, 2.4, 3.6, 3.7, 3.8, 4.3): the TU Delft repository is a host the sources service places in no licence class, and it is not an author's page; nothing else was tried. The mathematics of each was recomputed instead.
- Lotz (Israel J. Math. 2010), Theorems 1 and 2; Kühn (Arch. Math. 1980), Proposition 1; Meyer-Nieberg, Theorems 2.4.14 and 5.3.13: not read; dPS quotes all of them for the same statements (lines 406, 488, 500).
- The Lean project named in the Provenance section: private, by the README's own account.

Automatic checks set aside as false positives: the report that the Eberlein–Šmulian module name of the Tau Ceti contract occurs nowhere (the module exists at the pinned Tau Ceti; the scanner looked for a declaration of that name).

## Source issues

- **Misprint** in GrothendieckMarcinkiewiczPaper at Lemma 2.1, proof, printed page 4: the source says the second set is the positivity set of `v`; it should be its intersection with `A`; affects nothing.
- **Misprint** in GrothendieckMarcinkiewiczPaper at Proposition 5.1, proof of (ii), printed page 14: the source says the submajorization by `ψ′` twice for `u`; it should be once for `u` and once for `v`; affects nothing.
- **Misprint** in GrothendieckMarcinkiewiczPaper at Proposition 5.3, printed page 15: the source says the space `M_ψ(0, γ)` has order continuous norm; it should be its dual, as the proof assumes; affects nothing.

## For the human reviewers

- **Not tested.** 27 of 37 locators point to a 2019 TU Delft master's thesis that could not be read legally; wording and arrangement were compared only with de Pagter–Sukochev, arXiv:1912.01162.
- **Scope.** The main source is a master's thesis by the pull request's author; the headline results are also in de Pagter–Sukochev (which cites the thesis as [1]) and, for weak `L^p`, Lotz (2010).
- **Licence.** README lines 558–562 name the author's private Lean project; whether `Suggested.lean` is adapted from it cannot be checked. The author holds both.
- **Licence.** The thesis host (TU Delft repository) is in no licence class; a human can classify it or supply the text.
