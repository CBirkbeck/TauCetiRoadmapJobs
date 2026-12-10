# Review of MarkovDiffusionOperators (pull request #5275 at 203fadb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `9e7230b`. Accepted: every changed passage was recomputed (the expansion behind `LS ⇒ P`, the `ℝ × ℕ` example against the new definition of weak hypo-ellipticity, the route of the `LS(C)` criterion, the first- and second-order expansions of the local Bobkov converse, the right-continuity in the enlargement argument, the form proof of operator monotonicity and its counterexample) and no false statement was found; the two small corrections and the format note of the previous review are repaired. There is one small correction (the description says no statement changes, while three are restated) and one format note; neither blocks. [BGL] remains unread, so the new locators into it and the new claim about its proof of Lemma 4.9.2 are left to the human reviewers.

## C01 — The description says the change touches "no statement", but the head restates three

The last paragraph of the description reads "The change touches only the README: no statement, and no `Suggested.lean`." Against `main`, the head rewords three statements, not only routes: the definition of weak hypo-ellipticity in 4.1 (now `u ∈ 𝒟(L*)` and "has a representative in `A`"), the hypothesis class of the `LS(C)` criterion in Layer 8 (now `f ≥ c` a.e. and essential bounds, with `log f` read through a smooth `ψ`), and the operator monotonicity of Layer 11 (formerly "as forms on a common core", now symmetric operators on a common dense domain and their Friedrichs extensions). The bullets of the fifth change mention the first two and present the third only as a change of proof. A sentence that would be right: "The change touches only the README; it makes precise the definition of weak hypo-ellipticity, the class of the `LS(C)` criterion and the hypotheses of Lemma 4.9.2, and changes no `Suggested.lean` declaration."

## N01 — In the local Bobkov converse, the cancellation at `α = 0` comes from `I I'' = −1`, not from `c₀(0) = 0` alone

Layer 10, line 233: "where `c₀(0) = 0` makes the first-order terms cancel identically". The `t`-derivative at `0` of the difference of the two sides is `(I''(f) + 1/I(f)) Γ(f)`, which vanishes because `I I'' = −1` (with `c₀(0) = 0` and `c₀'(0) = 2`). Naming the identity would tell an implementer what to use.

## Previous findings

The previous review, of `9e7230b`, had no finding; its other remarks:

- C01 (path of the entropy file) — repaired: "`MeasureTheory.Measure.entropy` (`MeasureTheory/Integral/Entropy/Basic.lean`)"; the Prékopa–Leindler path is now `MeasureTheory/Integral/PrekopaLeindler/Basic.lean`; both files exist at the pin.
- C02 (files "consumed from Tau Ceti after the pinned commit") — repaired: the sentence is gone; the line reads "File paths under `TauCeti/`. `Suggested.lean` restates the Gaussian isoperimetric profile with the formula of `TauCeti.Probability.gaussianIsoperimetricProfile`."
- N01 (the Witten Laplacian not tied to `𝐀`) — repaired: "The role of the Witten Laplacian `𝐀` below is already implicit in [HelfferSjostrand]", and the item identifies `𝐀` with `A_Φ^{(1)} = A_Φ^{(0)} ⊗ Id + Hess Φ`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Adjoint `L*` and `L ⊆ L*` (Layer 3, new) | generator `L` self-adjoint extension of `L|A₀` | `L = L^* ⊆ (L|A₀)^*`; for `u ∈ 𝒟(L)`, `∫ u Lg = ∫ g Lu`, bounded by `‖Lu‖₂‖g‖₂` | true | none |
| Weak hypo-ellipticity, representative in `A` (4.1) against the `ℝ × ℕ` Check | `u` = indicator of one copy | `u ∈ L²`, `ℰ(u) = 0` by cutoffs, `Lu = 0`; in `A` would need `c = 0` and `1` Schwartz: no. F9: `F' = 0`, `F − c` Schwartz ⇒ `F = c` | connected, not weakly hypo-elliptic, not ergodic; consistent with Layer 5 | none |
| `LS(C) ⇒ P(C)` (Layer 8) | `f = 1 + εg`, `δ = 2εg + ε²g²` | `Ent(1+δ) = ½Var(δ) + O(ε³) = 2ε²Var(g) + O(ε³)`; right side `2Cε²ℰ(g)`; quotient gives `Var(g) ≤ Cℰ(g)`, no centering | true | none |
| `LS(C)` criterion: `Λ''` formula | `u = P_t f = e^v` | `∫(2(Lu)²/u − Lu Γ(u)/u²) = ∫u(2(Lv)² + 3LvΓ(v) + Γ(v)²) = 2∫uΓ₂(v)`; both sides agree | true | none |
| `LS(C)` criterion: integrability and cutoffs | `w = Γ(v)`; `ψ = sin²(πx/2)` | `Γ(w) ≤ 4(Γ₂(v) − ρ'Γ(v))Γ(v) ∈ L¹`; `Lw = 2Γ₂(v) + 2Γ(v, Lv)`; `ψ(0)=0`, `ψ(1)=1`, `|ψ'| ≤ π/2 ≤ 2`, `Γ(ζ_j) ≤ 4Γ(φ_j)`; `I(c+h²) ≤ 4ℰ(h)` | true; such `ψ` exists | none |
| Local Bobkov converse (Layer 10), `f = ½ + εg` | `α > 0`, first order in `t`; `α = 0`, second order | `α > 0`: coefficient of `ε²/(2I₀)` is `2α(Γ₂(g) − ρΓ(g))`. `α = 0`: `F'(0) = (I'' + 1/I)Γ(f) = 0`; `F''(0) = (2ε²/I₀)(Γ₂(g) − ρΓ(g))` | both give `CD(ρ, ∞)`; second order needed at `α = 0` | N01 |
| Enlargement route, right-continuity (Layer 10) | `A` nonempty closed, `s > 0`; `A = ∅` | closure of `A_s` is `cthickening s A` (real normed space); `cthickening s A = ⋂_{s'>s} cthickening s' A`, so `m` right-continuous; `{m < 1}` open down-set `(0, s₁)`; `A = ∅`: `Φ(a) ≤ 0` vacuous | true | none |
| Operator monotonicity through forms (Layer 11) | scalars `A₁ = 1`, `A₂ = 2`, `u = 1`; general | `sup_v(2v − 2v²) = ½ ≤ sup_v(2v − v²) = 1`; `q₁ ≤ q₂` on `D(q₂) ⊆ D(q₁)` gives the inequality of suprema | direction right | none |
| Counterexample to `D(A₂) ⊆ D(A₁)` | `A₁ = −d²/dx²` Dirichlet on `(0,1)`, `A₂ = A₁ + x^{−3/2}` | `u = x + ax^{3/2}`: `(3a/4)x^{−1/2} = x^{−1/2}` ⇒ `a = 4/3`; `∫₀ x^{−1}dx = ∞`; Hardy: `∫x^{−3/2}u² ≤ ‖u'‖²∫x^{−1/2}`, `D(q₂) = H¹₀`; `A₂(χu)` smooth, supported away from `0` | `χu ∈ D(A₂) ∖ D(A₁)` | none |
| `𝐀 = M − L⃗` as `A^{(0)} ⊗ Id + Hess` | `V = x²/2`, `u = e₁` | `−L⃗ e₁ = 0`, `M e₁ = e₁`, `𝐀 e₁ = e₁`, as in the Check of Layer 11 | consistent | none |

The rows for untouched statements stand as in the previous review, of `9e7230b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 11 (Helffer–Sjöstrand item) | UnboundedOperators UO-D06 | `TauCetiRoadmap/OperatorTheory/UnboundedOperators/README.md`, §4.7 "Closed forms and the Friedrichs extension (UO-D06)", on `main` | yes: closed forms, the operator they represent, the Friedrichs extension | the variational formula for `⟨A⁻¹u, u⟩` is a target of the item itself |

- Source locators checked against the text: 0 of the 2 the change adds ([BGL, Definition 3.1.9]; the operator of [Helffer2002, §2.6]); neither text is legally readable. Of the seeded sample only 4.1 lies in changed text ([BGL, Definition 3.3.8]); unread.
- Library declarations opened at the pin: `TauCeti.hasPrekopaLeindler_volume` and `MeasureTheory.Measure.entropy` in the two files the contracts now name; `Metric.closure_thickening` (`Mathlib/Analysis/Normed/Module/Ball/Pointwise.lean`) and `Metric.cthickening_eq_iInter_cthickening` (`Mathlib/Topology/MetricSpace/Thickening.lean`) for the new sentence of Layer 10; the nine Tau Ceti files of the contracts exist.
- Cross-roadmap citations resolved: 1 in changed text (UO-D06), on `main`.
- Record: same 11 layers and headings as the merge base; no item removed; `Suggested.lean` unchanged; nothing changed outside the folder.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: ten `sorry` warnings, nothing else; no `set_option`, no sorried data. No signature changed, so the one-tactic probe and the `#check` comparison were not repeated.
- Description against the head: agrees except C01.
- The other open pull request that changes this roadmap (it adds to `Suggested.lean`) still merges cleanly with this head; no order is needed.

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; the change adds no object and moves no ownership. Shared objects and owners stand as the README states: Gibbs Poincaré and logarithmic Sobolev inequalities (LogConcaveFunctionalInequalities), the Ornstein–Uhlenbeck kernel semigroup (OrnsteinUhlenbeckSemigroup), the Gaussian profile and isoperimetry (GaussianIsoperimetryAndClusters); Prékopa's theorem is Tau Ceti's and is cited, not restated.

Source independence: changed passages only; 9 changed passages read, 0 compared with a source, since the 2 sources they cite ([BGL], [Helffer2002]) could not be read; the new text is proof-route detail and a counterexample that the README presents as absent from [BGL]; largest share BGL, unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 6–8 and 10 are the `Γ₂` results of Bakry–Émery theory as in Bakry, Gentil and Ledoux (2014); Layer 11 is the Brascamp–Lieb inequality (Brascamp and Lieb, 1976) by Hörmander's method, the Helffer–Sjöstrand covariance representation (1994; Helffer, 2002) and the second-order form of Prékopa's theorem. Rests on the README's references, none read.

## Not verifiable

- [BGL, Definition 3.1.9] (the adjoint) and [BGL, Definition 3.3.8] (weak hypo-ellipticity, `u ∈ 𝒟(L*)`): the book resolves only to the publisher's paywalled page.
- The sentence of Layer 11 that the proof of Lemma 4.9.2 in [BGL] uses `D(A₂) ⊆ D(A₁)`: same reason. The counterexample to that inclusion was computed and is right; what the book's proof does was not read.
- The operator `A_Φ^{(1)} = A_Φ^{(0)} ⊗ Id + Hess Φ` attributed to [Helffer2002, §2.6]: no legal copy, as in the previous review.
- [Davies, Theorems 1.3.2–1.3.3], [BrascampLieb, Theorem 4.2], [FOT, Theorem 1.4.1]: unread, as in the previous review.

## Source issues

- none

## For the human reviewers

- **Not tested.** The locators added since `main` ([Davies, Theorems 1.3.2–1.3.3], [Helffer2002, §2.6, (2.6.14)] and §2.7, [BrascampLieb, Theorem 4.2], [BGL, Definition 3.1.9]) were not read: no legal copy. The description says the author read them.
- **Not tested.** [BGL] carries most of the README's citations; its text and contents remain unread, so wording and arrangement were not compared with it.
- **Not tested.** README Layer 11 (line 257) now says the proof of Lemma 4.9.2 in [BGL] relies on an inclusion of operator domains that fails; the counterexample is right, the reading of the book's proof is unchecked.
