# Review of NilmanifoldsAndNilsequences (pull request #3270 at 01de711)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 135 lines changed since `031fa5c`, and all five findings of the previous review are repaired without a new defect (the Lazard–Leibman statements now carry the ordering axioms, the topological-group statement has its presentation, no definition has `sorry` in its body, and the two false README statements in 1.3 and 3.2 are corrected). There is one small correction (a sentence of the new Check in 2.4) and no format note; neither blocks. One licence question remains for the human reviewers.

## C01 — Only the first coordinate axis of `ψ` in the Check of 2.4 fails to be a one-parameter subgroup

The last sentence of the new Check in 2.4 (README line 447) reads "The coordinate axes of `ψ` are not one-parameter subgroups". For `ψ(x, y) = (x, y + x²)` the first axis `{ψ = (t, 0)} = {(t, −t²)}` is not a subgroup of `ℝ²` (the sum of `(1, −1)` with itself is `(2, −2)`, not `(2, −4)`), but the second axis `{ψ = (0, t)} = {(0, t)}` is a one-parameter subgroup. A reader who checks the sentence on the second axis finds it wrong. Write "The first coordinate axis of `ψ`, `{(t, −t²)}`, is not a one-parameter subgroup".

## Previous findings

- R01 — repaired: `theorem isTopologicalGroup (P : MalcevPresentation G d s) : IsTopologicalGroup G`; the elaborated type now has `(P : MalcevPresentation G d s)`.
- R02 — repaired: `IsPolynomialMap.mul`, `IsPolynomialMap.inv` and `polyMap` take `[IsOrderedAddMonoid I] (hI : ∀ i : I, 0 ≤ i)`; README 0.3 records the `S₃` counterexample for an incomparable index monoid.
- R03 — repaired: `exists_lowerCentralFiltration` is a theorem (`∃ F : GroupFiltration ℕ G, ∀ n, F.layer n = …`); `antitone` is proved for `weightedFiltration` and `multidegreeFiltration` (no `sorryAx` in either).
- R04 — repaired: 3.2 now compares the two metrics "with constant `C (M T)^E` at points `x, y` with `|ψ x|, |ψ y| ≤ T`" and gives the non-global example; 2.4 has the pair of charts as a Check.
- R05 — repaired: "For an `(σ → ℕ)`-filtration `F` with `F_0 = 𝔤` of degree in a finite downset `J`, polynomial maps … are the `P(n) = Σ_{a ∈ J} n^a v_a`", with the `2^n` control.
- C01 (previous) — repaired: 3.2 and the docstring of `malcevDist_mul_left_le` say "extending GT, Lemma A.5, which assumes `x`, `y`, `g` bounded", with the two-step route.
- C02 (previous) — repaired: the module docstring names the nilsequence algebra (5.2), the nilcharacter decomposition (5.4), the statements on `ZMod N` (6.3) and the multivariable Taylor expansion as not stated, each with what it lacks.
- C03 (previous) — repaired: `LipschitzWith.mul` is gone from the supplier contract; 3.4 says the product bound is "proved directly from the sup norms".
- N01 (previous) — repaired: both titles read `U^(s+1)[N]` in a code span.
- N02 (previous) — repaired: the three declarations have docstrings.
- N03 (previous) — repaired: 3.4 cites LSS, Lemma B.3 and 5.4 cites LSS, Lemma B.4 (for `|ξ| ≤ M`); the references list both.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `exists_lowerCentralFiltration` | trivial group; `S₃`; `n = 0, 1` | layers `S₃, S₃, A₃, A₃, …`; `⁅S₃, A₃⁆ = A₃ ≤ G_3 = A₃`; `⁅A₃, A₃⁆ = 1`; `0 − 1 = 0` gives `G_0 = G_1 = G` | sound; not closed by `simp` or `⟨_, fun _ => rfl⟩` | none |
| `IsPolynomialMap.mul`, `.inv`, `polyMap` | `I = ℕ²` discrete order, `G = S₃`; `I = ℕ` | discrete order: `0 ≤ e₁` fails, so excluded; recomputed `∂_{e₁}∂_{e₂}(gg')(0) = (12)(13)(12) = (23) ∉ {1, (13)}`; GTZ proof of B.3 (lines 4100–4155) uses axioms (ii), (iii) only | sound | none |
| README 0.3, sentence on the incomparable index monoid | the same pair `g, g'` | `g`, `g'` polynomial: mixed derivatives `1` and `g'(a, b) ∈ ⟨(13)⟩` in both orders; product fails | true | none |
| `MalcevPresentation.isTopologicalGroup` | elaborated type | `∀ {G} [Group G] [TopologicalSpace G] {d s} (P : MalcevPresentation G d s), IsTopologicalGroup G` | sound; `infer_instance`, `simp` do not close | none |
| `weightedFiltration`, `multidegreeFiltration` | `a ≤ b`, `a ≠ 0`, `b = e_i` | then `a = e_i`, so layers agree; elaborated, axioms `propext, Classical.choice, Quot.sound` | complete definitions | none |
| 1.3 multidegree form | `J = {0, e₁, e₂}`; `J = {0, 1, 2}`, one variable | `∂_{e₁}∂_{e₂} g = 0` gives `c + a n₁ + b n₂`; `c₂ binom(n, 2)`: coefficient of `n` is `c₁ − c₂/2 ∈ F_1 ⊇ F_2` | sound | none |
| 2.4 Check | `ψ(x, y) = (x, y + x²)` on `ℝ²` | `ψ(g g')_2 = t_{0,2} + t_{1,2} − t_{0,1}² − t_{1,1}² + (t_{0,1} + t_{1,1})²`; weighted degree `2`; `ψ⁻¹(ℤ²) = ℤ²`; second axis is a subgroup | sound except last sentence | C01 |
| 3.2 change of presentation | `z = (R, −R²)`, `R ≥ 1` | `d°(z, 1) = max(R, R²) = R²`; `ψ z = (R, 0)`, `d(z, 1) ≤ R`; ratio `R` unbounded | sound | none |
| 3.2 left translation, route | `d(x, y) ≥ 1`; `d(x, y) < 1`; `G = ℝ` | `d + 2‖ψ g‖ ≤ (1 + 2‖ψ g‖) d`; conjugation polynomial vanishes at `ψ u = 0`; torus: equality with constant `1`; GT A.5 assumes `≤ Q` (line 2712) | sound | none |
| 3.4, 5.4 new locators | LSS B.3, B.4 | B.3: `Σ τ_j² = 1`, count `(1/ε)^{O_s(d^{O_s(1)})}`, Lipschitz `(M/ε)^{…}` (lines 3930–3938); B.4: height `≤ M`, dimension `2^{O_s(d^{O_s(1)})}` (lines 4036–4039) | supported as cited | none |

The rows for the statements the change does not touch stand as in the previous review, of `031fa5c`.

- Source locators checked against the text: 6 (LSS Lemmas B.3, B.4 in arXiv:2402.17994v3; GT Lemmas A.2 (ii), A.5 in arXiv:0709.3562; GTZ Definition 6.7, Theorem B.3 and Corollary B.4 in arXiv:1009.3998v5).
- Library declarations opened at the pins: `IsOrderedAddMonoid`, `Subgroup.lowerCentralSeries`, `AddSubgroup.closure_mono` (through elaboration of the new bodies).
- Cross-roadmap citations: the change adds none; all resolve at main and the open heads.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else; `#check @` on a copy for the eight changed declarations, compared with the README: all keep their hypotheses.
- One-tactic probes on `exists_lowerCentralFiltration`, `isPolynomialMap_one`, `isTopologicalGroup`: none closes; no padding.
- Automatic checks: all passed on this head; no file changed outside the folder.
- Pull request text read against the head: no sentence contradicted (it already states that 3.4 and 5.4 are compared with LSS, Lemmas B.3 and B.4).

Overlap check: read PolynomialOrbitsAndCubeGroups, NilsequenceEquidistribution, GowersInverseTheorem, GowersUniformityNorms and NilpotentLieHeightsAndFiltrations; as in the previous review, filtered groups, polynomial maps, Mal'cev presentations, metrics, characters, nilsequences and nilcharacters are owned here; the Leibman square and cube nilmanifolds by PolynomialOrbitsAndCubeGroups; Lie-algebra filtrations and heights by NilpotentLieHeightsAndFiltrations. The change moves no object and no roadmap on main shares one.

Source independence: changed passages only; 6 passages compared with 3 sources, none shared beyond formulas and standard names; largest share GT, 34 of 75 locators; the change adds, removes or reorders no layer, so the contents were not compared again (previous result: independent of GT).

Research link: Layers 2–5 are the quantitative nilmanifold framework of Green–Tao (2012) and the nilsequence and nilcharacter calculus of Green–Tao–Ziegler (2012), in the form Leng–Sah–Sawhney (2024) use for the quasipolynomial inverse theorem; rests on the README's references and on the three texts read.

## Not verifiable

- Corwin–Greenleaf, Chapter 5: a book with no legal open copy; cited as background only, no statement rests on it.
- Lazard (1954) and Leibman (2002): credits without locators; their texts were not read.
- openai/math at `adc7f124`: the repository was not read, so the Lean of `Suggested.lean` was not compared with it.
- LSS was read as arXiv v3; the README cites no version.

## Source issues

- none

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). The declarations of `Suggested.lean` were not compared with that repository.
