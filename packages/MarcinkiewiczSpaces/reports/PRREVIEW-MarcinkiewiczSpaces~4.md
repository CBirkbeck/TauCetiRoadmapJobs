# Review of MarcinkiewiczSpaces (pull request #3474 at 8f9ed7d)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (§4.8 now cites BochnerSpaces §3.3 for the quotient of finite-measure sets and Mathlib for its separability, and keeps only the sigma-finite classification), and the repairs of the five small corrections were recomputed and introduce no false statement. No finding remains; there is one format note (the import lines of `Suggested.lean`), not blocking. The thesis that carries most locators still cannot be read legally, which is left to the human reviewers.

## N01 — `Suggested.lean` imports five `Mathlib.<submodule>` lines and has no `import Mathlib` line

Lines 5–9. The house form is the single line `import Mathlib` followed by the individual `TauCeti.*` modules used (as in BanachSpaceTheory and SchattenClassesAndSchurMultipliers on main). The file elaborates either way; replacing the five lines by `import Mathlib` is the whole change.

## Previous findings

- R01 — repaired: §4.8 "Use BochnerSpaces §3.3 for the quotient of finite-measure measurable sets by null symmetric difference, its metric `μ(A ∆ B)`, its set operations"; Scope: "This roadmap owns the classification of the separable atomless sigma-finite quotients".
- C01 — repaired: §4.1 "de Pagter–Sukochev, Lemma 5.5(i), gives `f ≤ 2 f* ∘ φ`, the one-sided estimate used in §4.2. The band matching above proves the two-sided comparison for general `a > 1`."
- C02 — repaired: §2.4 "Each endpoint gap also holds for every dilation once it holds for one", with the concavity inequality for `1 < s′ < s` and monotonicity for `s′ ≥ s`.
- C03 — repaired: §§1.2–1.3 "for measurable `f` and any measure `μ`" and the three Lean statements without `[SFinite μ]`; §2.1 interpolation "for any function norm"; §4.1 derives finiteness of `f*`.
- C04 — repaired: §2.1 "Prove that a measurable `f : X → ℝ≥0∞` with `ρ(f) < ∞` is finite almost everywhere", with the argument on `{f = ∞}`.
- C05 — repaired: the description now names SchattenClassesAndSchurMultipliers §7.1, VonNeumannAlgebras Layer 2 and BochnerSpaces §3.3 and the two imported Tau Ceti modules.
- N01 — not repaired: `Suggested.lean` lines 5–9 are still `import Mathlib.<submodule>` lines (N01 above).
- N02 — repaired: §3.3 "See thesis §2.1, Definition 2.2 and the discussion following it"; §3.4 "See thesis §2.1, immediately after Definition 2.3" (locators not readable, see below).
- N03 — repaired: the Provenance section is gone from the README; the description carries the sentence about the local formalization.

## Verified sound

"dPS" is de Pagter–Sukochev, arXiv:1912.01162v1, source id `GrothendieckMarcinkiewiczPaper`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2 `∫_{(0,∞)} f* = ∫ f dμ`, any measure (sample; Lean) | point of mass `∞`, `f = 1`; `f = ∞` on a positive set | `d_f = ∞` on `[0,1)`, `f* ≡ 1`: both `∞`; both `∞`; in general both `∫₀^∞ d_f` | true without s-finiteness | none |
| §1.3 truncation formula, any measure (Lean) | `t = 0`; `f*(t) = ∞`; `c = f*(t)` finite | `c = ∞`: `0 + 0·∞ = 0`; left `∫₀^∞ t = ∞`, right `≥ ∫_c^∞ t = ∞` or `t·∞`; `min(t, d_f(a)) = t` for `a < c`, `d_f(a)` for `a ≥ c` | true | none |
| §1.3 subadditivity (Lean) | `t = 0`; thresholds `a = f*(t)`, `b = g*(t)` | `0 ≤ 0`; `∫(f+g−a−b)₊ + t(a+b) ≤` sum of the two optimal objectives | true | none |
| §1.5 Check, point of mass `∞` (sample) | `f = 1`, `t = 1` | objective `∞` for `c < 1`, `c` for finite `c ≥ 1`, `∞` at `c = ∞`: infimum `1`; left side `∫₀¹ 1 = 1` | true | none |
| §2.1 finiteness, interpolation | `A = {f = ∞}`; `u_n ↑`, `v_n ↓` | `n·1_A ≤ f` so `ρ(1_A) ≤ ρ(f)/n → 0`; `sup u_n ≤ v₁` finite, `|w| ≤ |u₁| ⊔ |v₁|` | true for every function norm | none |
| §2.4 endpoint gaps for every dilation (sample) | `1 < s′ < s`, `θ = (s′−1)/(s−1)`; `s′ ≥ s` | `s′t = (1−θ)t + θst`, so `M(s′,t) − 1 ≥ θ(M(s,t) − 1)`; `M(s′,t) ≥ M(s,t)` | true | none |
| §2.4 uniform gap iff both endpoint gaps | flat stretch `[t, st]` | concave increasing and flat once forces constant after, so no gap at `∞`; `M > 1` continuous on compacts | true | none |
| §3.3, §3.4 added locators (sample) | — | thesis not readable; statements unchanged from the previous head | not verifiable | none |
| §4.1 finiteness of `f*`, two-sided comparison (sample) | `γ < ∞`; `γ = ∞` with `f* → 0`; bands | `d_f(s) ↓ μ{f = ∞} = 0`; `f*(t) ≤ s` gives `d_f(s) ≤ t < ∞`; both bands of measure `d_f(a^k) − d_f(a^(k+1))`, `{f* = 0}` null | true; dPS lines 806–808 give `g ≤ 2 g* ∘ σ` | none |
| §4.8 classification | `μ = 0`; `μ(X) = ∞`; pieces of a partition | `(0,0)` empty, one class; `(0,∞)`; subspace of a separable metric space separable, each piece `≅ (0, m_i)` | true; dPS lines 921–927 | none |
| §4.8 supplier citations | BochnerSpaces §3.3; Mathlib | README lines 374–403 on main: quotient, metric, operations, restriction and measure-preserving maps, `IsSeparable`; `isSeparable_of_sigmaFinite` needs `[CountablyGenerated X] [SigmaFinite μ]` | match | none |

The rows of the previous review for the untouched statements (§§1.1, 1.4, 2.2, 2.3, 2.5, 2.6, 3.1, 3.2, 3.5–3.10, 4.2–4.7, 4.9–4.12) stand as in the previous review, of `ad57557`.

- Source locators checked against the text: 2 of dPS (Lemma 5.5(i), lines 806–808; Proposition 6.2, Step 1, lines 921–927), both exact. Thesis: 0 (unreadable).
- Library declarations opened at the pin: `MeasureTheory.IsSeparable` and `MeasureTheory.isSeparable_of_sigmaFinite` (`Mathlib/MeasureTheory/Measure/SeparableMeasure.lean`, lines 339 and 352), the s-finite instance (line 382).
- Cross-roadmap citations resolved on main: BochnerSpaces §3.3 (README lines 374–403), VonNeumannAlgebras Layer 2, SchattenClassesAndSchurMultipliers §7.1; the citation scan reports no cross-roadmap citation found nowhere.
- Dependency check: `depcheck: 34 roadmaps, 259 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else. The elaborated types of the three restated theorems were compared with §§1.2–1.3: no measure hypothesis on either side.
- One-tactic probe on a copy of the three restated theorems (`rfl`, `simp` with both definitions unfolded, `exact` with the layer-cake lemma): none closes.
- Pull request text against the head: suppliers, imported modules and pins (Lean `v4.36.0-rc2`, Mathlib `1b1ccf4b`, Tau Ceti `2fd255d`) agree with the head and its manifest.
- Headlines: unchanged; the module docstring still names each as not statable with its missing carrier.

Overlap check: read BochnerSpaces, SchattenClassesAndSchurMultipliers, BanachSpaceTheory (main) and the listing for the open BanachSpaceTheory revision and OperatorsOnBochnerSpaces; quotient of finite-measure sets with metric `μ(A△B)`: BochnerSpaces §3.3, now cited; atomless measures and Sierpiński: SchattenClassesAndSchurMultipliers §7.1; finite measure algebra and probability classification: VonNeumannAlgebras Layer 2; weak compactness and `C(K)*`: BanachSpaceTheory; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (dPS: §4.1 against Lemma 5.5, §4.8 against Proposition 6.2 Step 1, §2.4 against §5), none shared; largest share the thesis, 29 of 39 locators, whose text and table of contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 4 states the characterization of Grothendieck Marcinkiewicz spaces of de Pagter–Sukochev (2019, Theorems 5.6 and 6.3), which extends Lotz's theorem (2010) that weak `L^p` is Grothendieck and leaves the noncommutative case open. Rests on dPS as read (lines 30–51) and the README's References.

## Not verifiable

- Every thesis locator, among them the two added in §§3.3 and 3.4 (§2.1, Definitions 2.2 and 2.3): the TU Delft repository is a host the sources service places in no licence class, and it is not an author's page. The mathematics of each changed passage was recomputed instead.
- Lotz (2010), Kühn (1980), Meyer-Nieberg: not read; no changed passage cites them.

Automatic checks set aside as false positives: the report that the Eberlein–Šmulian module name of the Tau Ceti contract occurs nowhere (the module exists at the pinned Tau Ceti; the scanner looked for a declaration of that name).

## Source issues

- none

## For the human reviewers

- **Not tested.** 29 of 39 locators point to a 2019 TU Delft master's thesis that could not be read legally; wording and arrangement were compared only with de Pagter–Sukochev, arXiv:1912.01162.
- **Scope.** The main source is a master's thesis by the pull request's author; the headline results are also in de Pagter–Sukochev (which cites the thesis as [1]) and, for weak `L^p`, Lotz (2010).
- **Licence.** The pull request's description names the author's local Lean formalization "with no published source licence"; whether `Suggested.lean` is adapted from it cannot be checked. The author holds both.
- **Licence.** The thesis host (TU Delft repository) is in no licence class; a human can classify it or supply the text.
