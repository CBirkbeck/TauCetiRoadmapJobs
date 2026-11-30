# Review of PoincareBendixson (pull request #3293 at e5ad41f)

**Verdict:** needs changes

**Summary.** Changes are needed, all three of them short. The rewritten roadmap's mathematics held up under test: every route (the Whitney–Bebutov construction on an arbitrary space, sections on surfaces are arcs, the trapping lemmas, monotonicity, uniqueness of connecting orbits, the lift to the projective plane) and every Lean statement was checked and no stated result is false. The findings are one false sentence in a Check of 4.1 (the closed half plane does not have two components for every Jordan curve), one headline of the Summary (periodic orbits bounding discs in planar domains) that is statable and absent from `Suggested.lean`, and a 75-word verbatim quotation from a source in the Scope section. There are one small correction and two format notes. Left for a human: Ciesielski's two papers could not be read, and the Scope section's assessment that a published proof has two unjustified steps.

## R01 (P2) — The Check of 4.1 says that a definition asking only for two components would admit the closed half plane; it would not

The last sentence of the fifth Check of 4.1 (lines 576–577) reads "A definition asking only for two components would admit the closed half plane, in which sections of flows can end at the boundary." The same subsection uses "two components" for Hájek's dichotomic condition (every Jordan curve leaves two components), so a reader takes the sentence to say that the closed half plane is dichotomic, and that the closure condition is the only thing that excludes it. It is not dichotomic. In `H = {Im z ≥ 0}` let `J` be the union of the upper unit semicircle and the upper half of the ellipse `x² + 4y² = 1`; the two arcs meet only at `±1`, so `J` is a Jordan curve in `H`. Then `H \ J` has three components: the lens between the arcs, the set `{x² + 4y² < 1, y ≥ 0}` under the lower arc, and `{‖z‖ > 1, y ≥ 0}`; the last two are joined in `ℂ` only through the lower half plane.

What is true, and what the Check needs, is the weaker form: for every Jordan curve `J ⊆ H` the inside of `J` in `ℂ` lies in `H`, so `H \ J` is the union of two disjoint nonempty open sets (the inside, and `H` minus the closed inside). The smallest change: "A definition asking only for two disjoint nonempty open sets covering the complement would admit the closed half plane, …".

## R02 (P2) — The Summary's headline on planar domains, and the statement that each side of a periodic orbit on the sphere contains a fixed point, are statable at the pins and absent from `Suggested.lean`

The Summary lists among the headline theorems that "a periodic orbit that bounds a closed disc inside the subset encloses a fixed point, so a flow without fixed points on an annulus has only periodic orbits that separate the two ends", and that on the sphere each of the two sides of a periodic orbit contains a fixed point (7.2, 7.3). `Suggested.lean` states for Layer 7 only the existence of a fixed point on the plane's inside, on the sphere and on the projective plane; its module docstring names no headline as not statable. So the acceptance test does not test the one statement of 7.3 that the annulus theorem rests on.

It is statable with the carriers already in the file. The following elaborates against the built module (checked in a scratch file) and covers both statements, the sphere being the case `W = univ`:

    theorem Flow.exists_fixed_mem_of_closure_subset
        {W : Set (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)} (hW : IsOpen W)
        (φ : Flow ℝ W) {y : W} (hy : 0 < φ.minimalPeriod y)
        {A B : Set (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)}
        (hA : IsOpen A) (hB : IsOpen B) (hAB : Disjoint A B)
        (hunion : A ∪ B = (Subtype.val '' Flow.orbit φ y)ᶜ)
        (hJA : Subtype.val '' Flow.orbit φ y ⊆ closure A)
        (hJB : Subtype.val '' Flow.orbit φ y ⊆ closure B) (hsub : closure A ⊆ W) :
        ∃ p : W, (p : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) ∈ A ∧ ∀ t, φ t p = p

It is true by the route of 7.3: `closure A = A ∪ J` is a closed disc inside `W`, invariant, and Brouwer's theorem with the no-small-returns statement of 3.1 gives the fixed point. The smallest change is to add this statement (or the author's form of it) to Layer 7 of the file and name it in 7.3.

## R03 (P2) — The Scope section reproduces 75 consecutive words of van den Berg–Munaò–Vandervorst

A roadmap is published under the project's licence and states sources in its own words with locators; no passage of a source is copied. The fourth item of "Not in this roadmap" (lines 1414–1419) quotes, between quotation marks, three sentences of the paper: from "Transversals do exist for continuous" to "a slightly "less local" version". They are the paper's text word for word (arXiv:1604.05241v1, p. 10, lines 391–396 of its extracted text), 75 words.

The locator "(p. 10)" already carries the reference. A replacement in the roadmap's words: "They note (p. 10) that transversal curves exist for continuous flows on the whole plane, but that their flow lives on the projected closure of one orbit, a compact invariant set that may have empty interior, so that a section there need not be a curve; they therefore run the Jordan curve argument on a larger local configuration."

## C01 — Two Tau Ceti declarations cited as suppliers are not at the pinned revision

3.1 lists `Path.injective_trans` in its *Needs* line as a Tau Ceti declaration, and the Tau Ceti contract lists it with `Path.injective_symm_iff` and adds "These two are in Tau Ceti but not at the revision this repository pins." That is accurate (neither name occurs at the pinned revision 2fd255d; both are in `TauCeti/Topology/Path/Basic.lean` on Tau Ceti's main branch, lines 57 and 65), but a supplier contract is read as a statement at the pin, and the sentence dates the text. ArcwiseConnectedness 4.1, already a supplier here, states both facts and lists both declarations in its own contract, and the contract here already says that the two-path case of `exists_injective_path_of_chain` is what 4.2, step 5 uses. Citing ArcwiseConnectedness 4.1 for both, and dropping the two names from the Tau Ceti list and from the *Needs* line of 3.1, removes the dependence on an unpinned revision.

## N01 — Names in code font and declarations do not match in both directions

Seven names the README gives in code font as this roadmap's own are declared nowhere: `Flow.omegaLimit_restrictNonneg` and `Flow.extendOnInvariant` (1.3), `isInternallyChainTransitive_restrictNonneg_iff` (2.1), `isInternallyChainTransitive_image_iff` and `IsInternallyChainTransitive.image` (2.3), `Flow.eqOn_apply_of_isIntegralCurveOn` (8.2), `setOf_mapClusterPt_trichotomy` (8.3); and `Flow.field_eq_zero_iff_forall_apply_eq_self` (8.2) is declared without the `Flow.` prefix. A reader cannot tell a proposed name from a declared one: write the undeclared ones in prose. Conversely twelve declarations of `Suggested.lean` are not named at their README items (for instance `completelyRegularSpace_of_locallyCompact`, `hasJordanSeparation_sphere`, `Flow.exists_fixed_realProjectiveSpace`, `exists_eq_zero_of_filledHull_eq`).

## N02 — Three slips in the closing lists and the description

The References entry for Teschl still omits the example after Theorem 7.16 (p. 224) that the last Check of 8.3 uses. The entry for van den Berg–Munaò–Vandervorst gives Section 5 as pp. 15–22; it begins on p. 14. The docstring of `Flow.exists_isSection` says "a later point of its orbit" where the statement and the README allow any time. In the description, "(…, which must merge first), which merges first" says the same thing twice.

## Questions for the author

- 6.3 cites "Theorem 4.1 of Chapter 3 of Smith's monograph". Feng–Wang–Wu (proof of Theorem 5.1, line 690 of the arXiv v1 text) write only "[35, Theorem 4.1]". Was the chapter read in Smith's book? It is paywalled and could not be checked here.
- 4.1, 6.1, 6.2 and 7.1 attribute to Ciesielski's Theorems 7.2 and 7.3 (p. 2120) the theory on dichotomic 2-manifolds. Does Theorem 7.3 there assume, or prove, that each complementary component has the whole curve in its closure? The survey could not be fetched here, so the parenthesis of 4.1 that relates the two conditions is unchecked.

## Earlier findings

- R01 — not repaired: deferred (D01).
- C01 of the previous review — repaired. The third alternative of `omegaLimit_trichotomy` now carries `(∃ y ∈ omegaLimit atTop ψ {x}, ∃ t, ψ t y ≠ y)`, so the finiteness Check of 6.2 separates the Lean form as well as the README's.
- N01 of the previous review — partly. The References entry now reads "§6.3 (Lemmas 6.5, 6.6, 6.7)" and the Tau Ceti contract lists `Flow.ClosedOrbit.ext`; the example on p. 224 is still not listed (N02).

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 compactness, surjectivity (2 Lean theorems) | `x + t`; `x e^(−t)`; `f = pure 0`; `z ↦ −z` over ℕ | ω = ∅; ω = {0}, α = ∅; L = {x}; ω(1) = {1, −1}, `map (t + ·) atTop = atTop` on ℝ, ℝ₊, ℕ | holds; ultrafilter route sound for non-commutative τ |
| 1.2 connectedness (`Flow.isConnected_omegaLimit_of_hasBasis`) | `(t sin t, tanh(t cos t))`; ℕ-time | near `t = kπ`: `t sin t = c`, `tanh → (−1)^k`: two lines; `{1, −1}` disconnected | holds; both hypotheses needed |
| 1.3 bundle; bounded curve; extension (`existsUnique_flow_restrictNonneg_eq`) | Hilbert polygon; `max(x − t, 0)`; circle with segment `ẋ = −(1 − x)` | cluster set {0}, unbounded; reaches 0 at `log(1/(1 − x₀))`, time maps onto, not injective; `(t, a) ↦ (t, φ t a)` homeomorphism of `[0, T] × A` | holds; A = ∅ gives the empty flow |
| 2.1 definition, metric form, independence | A = ∅; periodic orbit; torus point, discrete uniformity | vacuous; one step; usual: returns within V, discrete: needs `φ t a = a` | agrees with Lean (`n + 1 ≥ 1` steps) |
| 2.2 ω(x) chain transitive (2 Lean theorems) | route with `W ○ W ⊆ V`, steps in `[T, 2T]`; ℕ with step `max T 1` | `(φ s yᵢ, yᵢ₊₁) ∈ W ○ W'`; source states only `a = b` (FWW lines 229–236) | holds |
| 2.3 no trapping, transport, connectedness | `sin x`, N = [π/2, π]; T₀ = 0; indiscrete target; non-Hausdorff X | `φ t N ⊆ (π/2, π]`; T₀ = 0: M = N, chain stays in N; indiscrete image transitive, source not | holds, also at T₀ = 0 and without T2 |
| 3.1 no small returns, orbit types, gluing | `(x^(1/3) + t)³`; m = 2 arcs | `φ_s φ_t x = (x^(1/3) + t + s)³`, no fixed point; two arcs meeting in `{c₁, c₂}` | holds |
| 3.2 Whitney–Bebutov (`Flow.exists_isSection`, `…_of_not_fixed`) | route on arbitrary space; return `φ_c s = s'`, `ε ≤ ‖c‖ < 2ε`; rotation ray | `θ(φ_t s)` strictly increasing on `[−2ε, 2ε]`; `(c/2, s)`, `(−c/2, s')` same image, so c = 0; length π exactly | holds with no separation axiom; Hájek pp. 208–209 |
| 3.2 complete regularity (`completelyRegularSpace_of_locallyCompact`) | pin: instance search for locally compact T2 | fails at the pin; `closure {x}` compact, disjoint from closed `t ∌ x` by R₀ | true, not in Mathlib |
| 4.1 class, transfer, plane, sphere (4 Lean items) | unit circle; `ℂ \ {‖z‖ = 3}`; torus; closed half plane with square and with two arches (R01) | two pairs of sides; `Circle × {1}` complement connected; bottom edge misses outside; arches: 3 components | definition sound; Check sentence false (R01) |
| 4.2 sections are arcs (2 Lean theorems) | steps 1–5; isolated p; half plane ray; `ℝ × C` | `B \ Γ` connected if `N ⊄ range κ`; `V \ {p}` nonempty in one half; ray ends at boundary; no arc in `{0} × C` | route sound; both hypotheses needed |
| 5.1 transversal (`Transversal`, `HasTransversal`) | `(1 + s) e^(ir)` on (−1, ∞) and (−2, ∞); `s + i r³`; vertical arc | injective / not injective at s = −1; height `Im^(1/3)` strictly increasing; height constant | definition determines object |
| 5.2 one arc and one piece; trapping | spiral `ṙ = r(1 − r)/(1 + r²)` from 1/2; `M = Γ₋` | `x₁ < x₂ < 1`, Γ₊ outside, contains axis beyond x₂; orbits leave Γ₋ through the piece | parts 1–3 hold; Teschl p. 221 |
| 5.3 monotonicity, at most one point (2 Lean theorems) | rotation; spiral; non-consecutive times; torus | equal; increasing to 1; `s₁ = s₂` forces period, all equal; dense crossings | three alternatives exhaustive |
| 6.1 (3 Lean theorems) | spiral; `e^(−t) z`; translation; torus | ω = unit circle; ω = {0}; ω = ∅; ω = torus | holds; each hypothesis needed |
| 6.2 trichotomy, uniqueness (2 Lean theorems) | `((1 − r)³ + i(1 − r)) z/(1 + r⁴)`; single fixed point; steps 1–4 | `dθ/dr = 1/(r(1 − r)²)`, ω = circle of fixed points: (iii) fails in README and Lean; (i) only; `j x₋ ∈ N₋` for σ₁ and σ₂ | exclusive; holds without finiteness |
| 6.3 (2 Lean theorems) | `ṙ = r(1 − r)(2 − r)/(1 + r³)`; rotation annulus | ṙ < 0 on (1, 2), `r ≤ 3/2` traps; J radius 3/2, a = 1, b = 2 on different sides | holds |
| 7.1 (3 Lean theorems) | box `φ(εr)(κ s)`; `ℂ × {0} ⊂ ℂ × ℝ`; `ℂ \ {0}` with `e^(−t) z` | height = time/ε; ω = unit circle of W; orbit closure not compact in W | holds |
| 7.2 (2 Lean theorems; Brouwer route) | rotation; annulus 1/2 ≤ r ≤ 2; `φ(1/n) yₙ = yₙ` | fixed point 0 inside; complement disconnected, 0 ∉ K; cluster point fixed by no small returns | holds |
| 7.3 planar domains (R02) | `i(z − 5)‖z‖²/(1 + ‖z‖²)`; cylinder; annular ends | radius < 5 bounds disc with 5 inside; > 5 has 0 inside; `closure A ⊆ W` iff A misses K₁ ∪ K₂ | true; not in Lean (R02) |
| 7.4 (2 Lean theorems) | axis rotation; `φ T y = y`; RP¹ | equator: half period, connected complement; `φ̃(2T) ỹ = ỹ`; rotation, no fixed point | holds |
| 8.1 (2 Lean theorems) | circle in ℂ, `w z = i z`; `(x^(1/3) + t)³` | `ℓ(w y) > 0` on `j⁻¹(box)` by embedding; `w 0 = 0`, 0 not fixed | holds; embedding used |
| 8.2 (4 Lean theorems) | `3x^(2/3)`; constant curve at a zero | zero not fixed without Lipschitz; uniqueness gives `φ t x = x` | holds; no completeness needed |
| 8.3 (`exists_periodic_isIntegralCurve_range_eq`) | `x²`, K = [−1, 0]; `(i + 1 − ‖z‖²) z`; Teschl's field, α = 1/4 | `γ = −1/(1 + t)`, Ω = {0}; `η = e^(it)`; field as on p. 224, Ω = boundary | holds; pin: `IsIntegralCurveOn` is `HasDerivWithinAt` |

- Source locators checked against the text: 25 of 36. Teschl 15 of 15 (author's copy; Lemma 6.5 p. 193, 6.6–6.7 p. 194, 6.9 p. 197, 7.9 p. 221, 7.10–7.14 p. 222, 7.15–7.16 p. 223, example p. 224, 7.17 p. 226); Hájek 1965 4 and Hájek 1966 1 (DML-CZ); Feng–Wang–Wu 2 (arXiv v1); van den Berg–Munaò–Vandervorst 3 (arXiv v1).
- Library declarations checked at the pins: 42 Mathlib names by `#check` against the built module, all present; 53 Tau Ceti names, 34 by `#check` and 19 searched in the pinned source, of which 51 exist where cited and two do not (C01). `TauCeti.IsJordanCurve C` is `Nonempty (C ≃ₜ Circle)` (Topology/JordanCurve/Basic.lean 107), `filledHull` is defined for any bornological space (Topology/FilledHull.lean 99), `Flow.stableSet` is convergence along `atTop` (Dynamics/Flow/Stable.lean 61).
- Cross-roadmap citations resolved: ArcwiseConnectedness 3.2, 4.1, 4.2 and the five names of the contract at its open head; ConformalMapping §5.3 (Completed); PopulationDynamics scope sentence (line 704). ConesOfRankKAndMonotoneFlows cites 1.1, 1.2, 1.3, 2.3, 3.1, 4.1, 5.1, 8.2, 8.3 here; each holds what it assumes.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Targeted build: succeeds, 42 `sorry` warnings and nothing else. Elaborated types of all 48 declarations compared with the README: every section hypothesis (`HasJordanSeparation X`, `hj`, `hinj`, `hP`, `hF`, `hφ`) is present; nothing lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a copy: 0 of 42 theorems close.
- Headline theorems: Whitney–Bebutov, sections are arcs, the theorem and its generalization, uniqueness of connecting orbits, chain transitive sets, plane, sphere and projective plane, velocity fields, Lipschitz fields, confined solutions: stated. Planar domains and the two sides on the sphere: absent (R02).
- Ownership against open pull requests was checked through the roadmap index (312 heads) by object: chain transitivity, sections and flow boxes, Jordan separation, transversals.

Overlap check: read ConesOfRankKAndMonotoneFlows, LyapunovStabilityOfODEs, ArcwiseConnectedness, EvolutionaryGameTheory, PlanarTopology (open); HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, Isoperimetry (main). The ω-limit set of a bounded forward solution: owner this roadmap, LyapunovStabilityOfODEs 2.2 to cite it (D01). Injective paths and their concatenation: owner ArcwiseConnectedness, cited. ConesOfRankKAndMonotoneFlows only consumes; the others share nothing.

Source independence: 9 passages compared with 4 sources (routes of 5.2, 6.1 twice, 6.2 and the docstring of `omegaLimit_trichotomy` with Teschl; the definition and route of 3.2 with Hájek 1965; the chain definition with Feng–Wang–Wu; the Scope item with van den Berg–Munaò–Vandervorst), one shared: the 75-word quotation (R03); largest share Teschl, 15 of 36 locators; contents compared with Teschl (Chapters 6 and 7): independent, since Layers 2, 3, 4, 7 and 8.1 have no counterpart there and the order 5.3 → 6.1 → 6.2 is forced by the *Needs* lines.

Research link: 2.2 and 6.3 are the planar input of Feng–Wang–Wu (2017, proof of Theorem 5.1) for semiflows monotone with respect to cones of rank 2; van den Berg–Munaò–Vandervorst (2016, Theorem 3.1) state the extension to compact planar subsets that the Scope leaves out. Rests on README 2.2, 6.3, Scope and both texts.

## Not verifiable

- Ciesielski 2012 (7 locator sites: 3.2, 4.1, 6.1, 6.2, 7.1, 7.2, Scope): the publisher's page is on a host the sources service does not classify and the Springer copy is paywalled.
- Ciesielski 1994 (Theorem 5.10, Corollary 5.13, pp. 176–177, in 7.2; Sections 3 to 5 in Scope): the journal's host timed out twice.
- Smith 1995 (appendix on chain recurrence; Chapter 3, Theorem 4.1; cited through Feng–Wang–Wu in 2.2 and 6.3): a paywalled monograph.
- The published versions of Feng–Wang–Wu and of van den Berg–Munaò–Vandervorst: only the arXiv v1 texts were read; the README says it cites their numbering.

Automatic checks set aside as false positives: the citation resolver lists as found nowhere 20 names that this roadmap's own `Suggested.lean` declares or that the README proposes, the module path of Brouwer's theorem, which exists at the pin, and one name that ArcwiseConnectedness declares (its other two leads are real and are C01); the signature lister reports section hypotheses as dropped from 13 declarations, but each is present in the elaborated type.

## Source issues

- **Gap** in van den Berg–Munaò–Vandervorst 2016 (arXiv:1604.05241v1) at the proof of Proposition 3.4, p. 21: the source says two disjoint periodic orbits whose planar images are close in the Hausdorff metric have nested images; it should be derived from the dynamics, since closeness alone allows a thin curve doubling back outside a circle; affects the proof.
- **Gap** in van den Berg–Munaò–Vandervorst 2016 (arXiv:1604.05241v1) at the proof of Proposition 3.2, Case 2, p. 13, with Remark 4.7, pp. 11–13: the source says the orbit arc between successive returns to a small piece of the section closes up with a straight segment to a Jordan curve; it should show the arc does not re-enter the balls through the rest of the section and cross the segments; affects the proof.

## For the human reviewers

- Licence: Ciesielski 2012 (README lines 451–1387, 7 sites) and Ciesielski 1994 (lines 1122, 1387) could not be fetched from a classified host; Smith 1995 is paywalled; none of their locators was compared with the text.
- Scope: the Scope section (README lines 1423–1435) states that the published proof of van den Berg–Munaò–Vandervorst has two unjustified steps. Both passages read as gaps here (Source issues); whether a roadmap should carry that assessment is yours to decide.
- Ownership: the description asks that PlanarTopology and this roadmap agree on the surface convention (boundaryless charts here, half-plane charts there); nothing in this folder settles it.
- Ownership: LyapunovStabilityOfODEs 2.2 at its open head (README lines 214–217) still states the ω-limit set of a bounded solution without citing 1.1 to 2.3 here (D01).
