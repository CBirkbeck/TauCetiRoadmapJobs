# Review of MarkovProcesses (pull request #6683 at d59ab1d)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: Doeblin's bound and the drift-and-minorization theorem of Hairer and Mattingly for Markov kernels on a general measurable space, which §12.1 states and the scope paragraph claims, are already a layer of FiniteGibbsPointProcesses on main, and the text neither cites it nor says how its statements differ. No statement of the roadmap was found false: every Check and worked example that could be recomputed was recomputed, the seven sources that could be read agree with the text at their locators, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and three format notes, none blocking. Left for a human: the two books that carry most locators (Ethier–Kurtz, Davis) could not be read, the two prior Lean libraries the README names were not compared with the Lean file, and StochasticCalculus §10.2 now takes this new roadmap as a supplier.

## R01 (P2) — Doeblin's and Harris's theorems for kernels on a general state space already have an owner on main, which §12.1 and the scope paragraph do not cite

An implementer would formalize the Hairer–Mattingly contraction twice, and a reader cannot tell which roadmap states the theorem. FiniteGibbsPointProcesses, on main, has a "Layer 7: ergodicity of Markov kernels on general state spaces" (`TauCetiRoadmap/FiniteGibbsPointProcesses/README.md`, §§7.1–7.3, lines 712–765): §7.2 is Doeblin's bound under an `n₀`-step minorization, §7.3 is `V`-uniform ergodicity under `κV ≤ aV + b`, proved by the weighted total variation contraction and cited to Hairer and Mattingly, Theorems 1.2 and 1.3; its scope lists "Markov kernels on general state spaces: Doeblin's bound … and `V`-uniform ergodicity under a geometric drift condition" (line 28), and its `Suggested.lean` declares both (lines 848–866). Here §12.1 (README lines 2223–2230) states the same two theorems for a Markov kernel on a measurable space, and the scope paragraph (lines 2504–2505) says the roadmap owns "Doeblin's and Harris's theorems for Markov kernels on general state spaces". FiniteGibbsPointProcesses is nowhere named in the README.

The statements are not identical, and that is what the text should say. There the invariant law `π` is given, the chain lives on an absorbing set, and every level set is small for some power; here existence and uniqueness of `π` are conclusions, the minorization is one-step on one sublevel set with `R > 2C/(1 − ρ)`, the constants depend only on `(ρ, C, α, R)`, and there is a continuous-time part. The smallest change: in §12.1 and in the scope paragraph cite FiniteGibbsPointProcesses §§7.2–7.3 for the convergence bounds with a given invariant law, say in one clause what §12.1 adds, and reword the ownership sentence to that addition (existence and uniqueness, the one-set form with uniform constants, semigroups).

## C01 — §§7.5 and 10.1 list StochasticCalculus §10.2 as a need although they use it only as a hypothesis, which makes the two roadmaps each other's supplier

In this pull request StochasticCalculus §10.2 needs MarkovProcesses §§1.2, 6.1, 6.3, 6.6, 6.8 and 6.9 (its new `*Needs:*` line), while the `*Needs:*` lines of §7.5 (line 1222) and §10.1 (line 1587), the Dependencies of Layers 7 and 10 and the contract "From TauCetiRoadmap.StochasticCalculus" (lines 2593–2595) name §10.2 back; the same section also stands under "Downstream consumers" (line 2484). I traced the sections by hand and found no cycle among them (none of §§1.2, 6.1, 6.3, 6.6, 6.8, 6.9, or what they need, reaches §10.2), so an order of work exists. But neither statement nor route of §7.5 or §10.1 uses anything §10.2 proves: both say "suppose that the martingale problem for `A` … is well posed", and that hypothesis is written with §6.1 and §6.9 alone. As listed, the two targets wait for all of StochasticCalculus Layers 4.3, 6 and 9.

Dropping §10.2 from those two `*Needs:*` lines, from the two Dependencies lines and from the contract, and keeping the parenthetical pointer as the place where instances of the hypothesis are proved, would leave one direction: StochasticCalculus §§1.2, 2.2–2.4 supply this roadmap, and this roadmap supplies §10.2.

## C02 — The overview says the roadmap follows Ethier–Kurtz and Davis, while its arrangement is its own

Line 8 has "following Ethier and Kurtz" and line 49 "Following Davis:". A reader takes the plan to be the books' tables of contents, which the layers are not (the pairs are in the report's evidence: Ethier–Kurtz Chapter 4 is spread over Layers 2, 3, 4, 6, 8 and 9, Chapter 8 over Layers 5 and 7, and Layers 7.1–7.2, 7.4–7.5, 11.9–11.14 and 12 come from neither book). A roadmap's organisation is stated as its own, with the sources cited at the results. "with Ethier and Kurtz as the main source" and "(Davis)" at the PDMP bullet would say what is true.

## C03 — `PDMPData` names the general local characteristics in §11.1 and a special case in `Suggested.lean`

§11.1 (line 1681) says "Define `PDMPData`" for Davis's data: a countable index set, open sets with their boundaries, locally Lipschitz fields, a Borel rate integrable along the flow, a kernel on `E ∪ Γ*`. The structure of that name in `Suggested.lean` (lines 262–279) is one component `ℝ^d`, no boundary, a globally Lipschitz field and a bounded rate; its docstring says so, the README does not. A reader matching §11.1 to the Lean file finds another object, and the theorem stated on it is §11.7's third item in that case only. One sentence in §11.1 saying which case the Lean structure is, or a name of its own for the Lean structure, settles it.

## C04 — The module docstring calls its content "a selection" and does not say which headline theorems are left out or what each lacks

Of the six headline groups of the overview, the file states Hille–Yosida in one direction, existence of the Feller process, three statements on martingale problems, Courrège's theorem, the PDMP martingale problem in the boundary-free case and Harris's theorem. It is silent on the strong Markov property (§4.3), the convergence theorems (§§4.2, 8.1–8.4, Layer 10), localization (§6.6), Stroock's theorem (§7.6), PDMPs with an active boundary (§§11.1–11.6) and the ergodicity theorems of §§12.3–12.6. A reader cannot tell an omission from an obstruction. The docstring would name each and its missing carrier (for instance: the time-dependent martingale problem of §6.8 for §7.6; the PDMP semigroup as a constructed object for §§12.3–12.6). Where the carrier is one the file already uses, such as weak convergence of laws on `Cadlag E` for the convergence theorem of §4.2, the statement would fit beside `exists_fellerProcess`.

## N01 — Seventeen of the twenty-four Lean names never occur in the README, and one backticked name is declared nowhere

Only `SubMarkovSemigroup`, `IsMartingaleSolution`, `WellPosed` and `PDMPData` are named in the text, so a prose target cannot be matched to its formal statement (`exists_fellerProcess` in §4.2, `courrege` in §7.2, `wellPosed_add_jumpGenerator` in §6.7, and so on). `IsPositiveSemigroup.kernel` in §2.4 (line 395) is a proposed name: say so in prose, or declare it.

## N02 — `Suggested.lean` imports another roadmap's module

Line 5 imports `TauCetiRoadmap.SkorokhodSpace.Suggested` for the topology and Borel structure of `Cadlag E`, which the pinned Tau Ceti (`TauCeti/Probability/Process/SkorokhodSpace/Basic.lean`) does not have yet; the docstring says so. SkorokhodSpace's own file on main imports four roadmap modules, so this is the repository's practice, but every path-space statement here is then stated against a carrier outside the pins.

## N03 — Harris's theorem in §12.1 has no locator

"**Harris** ([HM])" (line 2226): the statement is Theorem 1.2 of Hairer and Mattingly under their Assumptions 1 and 2, with the contraction of Theorem 1.3 for the constants.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 dissipativity Checks | `f = 1 − x`, `λ = 3`, `Af = −f'`; `A = {(0, g)}` | sup norm of `2 − 3x` on `[0,1]` is `2 < 3`; `‖g‖ ≥ 0 = λ‖0‖`; `λf − f' = g` solved by `∫_x^1 e^{−λ(s−x)} g` | agree | none |
| §1.2 cores | `A = I`; `{f'(0) = 0}` in `C_c^∞` | `R(λ − I) = L` for `λ ≠ 1`, `{0}` at `λ = 1`; graph limits keep `f'(0) = 0` | agree | none |
| §1.3 full generator, bp control | ultrafilter limit `P` on `B(ℕ)` | `exp(t(P − I)) = e^{−t}I + (1 − e^{−t})P`; pairs `(1_{≤n}, −1_{≤n}) → (1, −1)`, but `(1, P1 − 1) = (1, 0)` | agree | none |
| §1.4 positive maximum principle | `Af = f`; `A = −I` on a point; `½f'' − f` | `‖f − Af‖ = 0 < ‖f‖`; `e^{−t} < 1`; mass `e^{−t}` | agree | none |
| §3.1 bounded jump generator | `E = {0,1}`, `λ ≡ 1`, flip | `exp(tQ)` entries `½(1 ± e^{−2t})`; `p(x,{x}) = 1 − λ(1 − μ(x,{x}))/λ̄` | agree | none |
| §4.6 killing | Brownian motion on `(0,∞)`; shift identity | `P(min B > −x) = 2Φ(x/√t) − 1`; `{τ_U > s+t}` splits with the left limit at `s` on the first side | agree | none |
| §6.9 continuity criterion | `ψ(z) = ‖z‖⁴`; Poisson; `(t, N_t)` control | `½∂²(x−y)⁴ = 6(x−y)²`, zero at `x = y`; `g(y,y) = f(y+1,y) − f(y,y) > 0`; control has `g → 1 ≠ 0` | proof rechecked step by step; agree | none |
| §7.5 bounded jump intensity | step 1 at the diagonal; OU with Poisson jumps | `Aφ(x,·)(x) = 0`, `Bφ(x,·)(x) = λ∫φ(x, x+y)μ`; `0 = −θm + λ`, `m = λ/θ` | agree | C01 |
| §8.2 finite-dimensional laws | walk at times `kδ`, `f = x²` | `f(X) − ∫A_n f = −t` on `[0, δ)`; corrected `ξ_n − ∫φ_n` is the chain's martingale, error `≤ δ‖A_n f‖` | agree | none |
| §10.3 central limit theorem | pure death; `β_{±q} = q^{−5/2}` | `Var = e^{−t}(1 − e^{−t})`; first moments `2Σq^{−3/2} < ∞`, second moments `2Σq^{−1/2} = ∞` | agree | none |
| §11.6 expectations | telegraph; reset on `[0,1)`; copies `k ≥ 2` | `V₊ = ½(1/α + 1/(α+2λ))`; `V(0) − V(1⁻) = −1`; `∏(1 − 1/k) = 1/n`, sum diverges | agree | none |
| §11.7 Feller PDMPs | `(x + t) mod 1`; `x' = −x³`; `f = sin`, field `x` | `P_{1/2}f` jumps by `1` at `½`; `φ_t(x) → 1/√(2t)`; `𝔛f = x cos x` unbounded | agree | none |
| §11.10 locally bounded rates | Prop. 9 of [DGM21]; three-state example | source statement matches; `Σ_k 2^{−k} 2^k t/2 = ∞`; bounded local martingale is a martingale | agree | none |
| §12.2 switched flows | [BLMZ15] 3.13, 3.14, 4.1–4.4, Def. 4.3; annulus | statements match; `F₁ − F₂` is minus the unit radial field, angle `θ₀ + t` | agree | none |
| §12.6 zig-zag | [BRZ] Thm 2, Lemma 11, Thm 4, Lemma 8 | Growth Condition 3 is `max(1, ‖Hess U‖)/‖∇U‖ → 0`, `‖∇U‖/U → 0`; `δγ < α < 1` | agree (README adds `U → ∞`, implied) | none |
| `exists_positiveSemigroup_of_positiveMaximumPrinciple` | point space, `A = −I`; `E = ∅` | hypotheses hold, `e^{−t}` positive contraction, not Feller, not claimed; zero space | true as stated | none |
| `exists_fellerProcess` | `½f'' − f`; non-complete locally compact `E` | mass `e^{−t} < 1 − ε` fails `IsFellerSemigroup`; no completeness used by the source | true as stated | none |
| `wellPosed_of_oneDimensional` | `3 x^{2/3} f'` (absolute value of `x`) from `δ_0` | paths `0` and `t³` differ at `t = 1`, so `h1` fails; conditioning keeps càdlàg solutions | true as stated | none |
| `exists_isMartingaleSolution` | `(0, g) ∈ A`; `E = ∅` | principle at `±` gives `g = 0`, single-valued; no probability on `∅` | true as stated | none |
| `wellPosed_add_jumpGenerator` | Gronwall route; `{0,1}²` control | `u(t) ≤ 2‖λ‖∫_0^t u`; control gives `0` against `½(1 − e^{−4t})`, its domain has dimension 3 of 4 | true as stated | none |
| `courrege`, `levyTypeOperator` | Poisson generator; `d = 0`; `1_V`, `V` not Borel | `ν = δ₁` forces `b = 1`; `½Σ_i D²f(a e_i, e_i) = ½ tr(a D²f)`; excluded by `hBorel` | true as stated | none |
| `PDMPData.exists_isMartingaleSolution` | `f = sin`, field `x`; bounded rate | excluded by the bound on `𝔛f`; `‖λ(Qf − f)‖ ≤ 2C‖f‖`, pair admissible | true; special case of §11.7 | C03 |
| Harris, Lean and §12.1 | `{0,1}`, `P = I`, `V = x`, `ρ = 0`, `C = 1`; empty level set | `R > 2` gives `{V ≤ R} = E`, minorization fails; `inf V ≤ C/(1 − ρ) < R/2` | true; [HM] Thm 1.2 | R01, N03 |
| §12.1 against FiniteGibbsPointProcesses §§7.2–7.3 | hypotheses side by side | there `π` given, absorbing `E`, all level sets small; here one step, one set, existence | same theorem, two owners | R01 |
| §12.5 drift for BPS | four ranges of `s = v·∇U` | `−γ + γδ/8`; `−3γδ/8`; `−7γδ/8`; `s(2a − δ/2) − γδ`; all `≤ −γδ/4` | agree | none |
| §§11.12, 11.14 stationarity | BPS, zig-zag, jump OU | `(−s)₊ − s₊ = −s` cancels `∫f v·∇U`; `φ'/φ = (cos ξ − 1)/ξ` | agree | none |
| §12.3 Check | `F₀ = −x`, `F₁ = 1 − x`, rates `a`, `b` | `p₀ ∝ x^{a−1}(1−x)^b`, `p₁ ∝ x^a(1−x)^{b−1}` solve both equations; sum is Beta`(a, b)` | agree | none |
| §6.7 control, §5.1 control | bits; jumps `1/(k+1) → 1/(k+2)` at rate `2^k` | `2p(1−p) = ½(1 − e^{−4t})`; `E ζ = Σ2^{−k} = 2` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | SkorokhodSpace §1.1 | yes | yes | `Cadlag E`, compact closure of `x([0,T])` |
| 3.2 | SkorokhodSpace §1.4 | yes | yes | evaluations Borel, `E` separable |
| 4.1 | SkorokhodSpace §1.1 | yes | yes | |
| 4.1 | StochasticCalculus §2.3 | yes | yes | optional sampling |
| 4.2 | SkorokhodSpace §2.6 | yes | yes | tightness and finite-dimensional laws |
| 4.2 | SkorokhodSpace §2.9 | yes | yes | added in this pull request; one-point compactification |
| 4.2 | SkorokhodSpace §2.10 | yes | yes | added in this pull request; unital algebra remark covers `C(E^Δ)` |
| 4.3 | SkorokhodSpace §1.4 | yes | yes | joint measurability of `(x, t) ↦ x(t)` |
| 4.3 | SkorokhodSpace §1.5 | yes | yes | shift |
| 4.5 | SkorokhodSpace §1.2 | yes | yes | closed embedding of continuous paths |
| 4.5 | StochasticCalculus §1.2 | yes | yes | Wiener measure, vector case included |
| 5.3 | ContinuousTimeMarkovChains §2.1 | yes | yes | uniqueness for both equations |
| 5.3 | ContinuousTimeMarkovChains §2.2 | yes | yes | `exp(tQ)` |
| 6.1 | SkorokhodSpace §1.4 | yes | yes | |
| 6.2 | SkorokhodSpace §1.1 | yes | yes | |
| 6.2 | StochasticCalculus §2.2 | yes | yes | upcrossings and regularization |
| 6.3 | SkorokhodSpace §1.2 | yes | yes | Polish |
| 6.3 | SkorokhodSpace §1.4 | yes | yes | |
| 6.3 | StochasticCalculus §2.3 | yes | yes | |
| 6.5 | SkorokhodSpace §2.6 | yes | yes | |
| 6.5 | SkorokhodSpace §2.9 | yes | yes | |
| 6.5 | SkorokhodSpace §2.10 | yes | yes | |
| 6.6 | SkorokhodSpace §1.5 | yes | yes | concatenation |
| 6.7 | SkorokhodSpace §1.5 | yes | yes | |
| 6.9 | SkorokhodSpace §1.2 | yes | yes | |
| 7.1 | LevyProcesses §5.2 | yes | yes | `levyGenerator`, same truncation at jumps of size at most 1 |
| 7.3 | LevyProcesses §1.4 | yes | yes | existence in law, dimension one |
| 7.5 | StochasticCalculus §10.2 | yes | yes | used as a hypothesis only; C01 |
| 7.6 | SkorokhodSpace §2.9 | yes | yes | |
| 7.6 | SkorokhodSpace §2.10 | yes | yes | |
| 7.6 | StochasticCalculus §1.2 | yes | yes | vector Brownian motion |
| 7.6 | StochasticCalculus §2.2 | yes | yes | maximal inequality |
| 7.6 | StochasticCalculus §2.3 | yes | yes | |
| 7.6 | PDE §1.4 | yes | yes | Morrey's inequality |
| 7.6 | PDE §2.3 | yes | yes | isotropic theory; the README says its proof is adapted |
| 8.3 | SkorokhodSpace §2.6 | yes | yes | |
| 8.3 | SkorokhodSpace §2.9 | yes | yes | compact containment condition |
| 8.3 | SkorokhodSpace §2.10 | yes | yes | bounds on `[0,∞)`, handled by stopping |
| 8.4 | SkorokhodSpace §2.6 | yes | yes | |
| 8.4 | SkorokhodSpace §2.9 | yes | yes | |
| 8.4 | SkorokhodSpace §2.10 | yes | yes | |
| 10.1 | StochasticCalculus §10.2 | yes | yes | used as a hypothesis only; C01 |
| 10.1 | SkorokhodSpace §2.10 | yes | yes | |
| 10.1 | SkorokhodSpace §3.5 | yes | yes | added in this pull request |
| 10.3 | SkorokhodSpace §2.1 | yes | yes | mapping theorem |
| 10.3 | SkorokhodSpace §3.3 | yes | yes | composition with time changes |
| 10.3 | SkorokhodSpace §4.2 | yes | yes | Donsker |
| 10.3 | StochasticCalculus §2.2 | yes | yes | Doob's inequality |
| 10.3 | StochasticCalculus §2.3 | yes | yes | |
| 11.2 | SkorokhodSpace §1.1 | yes | yes | |
| 11.2 | SkorokhodSpace §1.4 | yes | yes | |
| 11.2 | RandomTelegraphProcess §2.3 | yes | yes | used by the Check |
| 11.4 | StochasticCalculus §2.4 | yes | yes | `IsLocalMartingale` |
| 11.14 | LangevinAndHamiltonianMonteCarlo §3.1 | yes | yes | flow and energy |
| 11.14 | LangevinAndHamiltonianMonteCarlo §3.4 | yes | yes | invariance of `exp(−H)` |
| 12.1 | StochasticCalculus §2.4 | yes | yes | |
| 12.4 | ContinuousTimeMarkovChains §4.3 | yes | yes | stationary law |
| 12.4 | ContinuousTimeMarkovChains §4.4 | yes | yes | convergence |

Downstream use: StochasticCalculus §10.2's diffusion martingale problem (README "Downstream consumers"), 5 clauses: pairs `(f, Lf)`, `f ∈ C_c^∞` → §6.1 with `levyTypeOperator` at `ν = 0` (bounded Borel for locally bounded coefficients); solution law → `IsMartingaleSolution`; continuous paths → SkorokhodSpace §1.2 `Cadlag.ofContinuous` and §6.9; time dependence → §6.8; well-posedness → `WellPosed`. A statement of 12 lines written against the built module elaborated with no further instance argument.

Downstream use: the Feller process of a Feller semigroup (overview, first headline), 4 clauses: `E` locally compact separable → Mathlib; Feller semigroup → `IsFellerSemigroup` on Tau Ceti's `ContractionSemigroup`; Markov family on `D` → `IsMarkovFamily` on SkorokhodSpace's `Cadlag`; one-time laws → `exists_fellerProcess`.

Downstream use: geometric ergodicity of a PDMP sampler (§§12.5–12.6), 4 clauses: the process → §§11.9–11.10, 11.14; drift → §11.5 and §12.1; minorization at one time → §12.2's argument; conclusion → §12.1 (see R01 for its owner).

- Source locators checked against the text: 28, in [BRZ] (4), [BLMZ15] (8), [BLMZ12] (2), [DGM20] (1), [DGM21] (11), [HM] (1), Courrège (1); none disagreed.
- Library declarations opened at the pins: 18 of Tau Ceti (for example `Analysis/Semigroups/Generation/LumerPhillips.lean`, `Analysis/Semigroups/Dissipative/Perturbation.lean`, `MeasureTheory/MeasurableSpace/Selection.lean`), 20 of Mathlib; all present under the names and files the README gives.
- Cross-roadmap citations resolved: 58 rows above, all found on main or at this head.
- The dependency check printed `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `TauCetiRoadmap/MarkovProcesses/Suggested.lean`: 8 `sorry` warnings, nothing else; `#check` of all 24 declarations compared with the README (the four definitions on paths keep `[MetricSpace E] [MeasurableSpace E]` only, the theorems carry `[BorelSpace E]`; nothing lost).
- One-tactic probe (`rfl`, `infer_instance`, `simp`) on a copy: all 8 theorems stay open; no padding.
- Pull-request text read against the head: title and description agree with the change (four folders, the sections named exist).
- Changes outside the four folders of the pull request: none.

Overlap check: read LevyProcesses, PositiveSelfSimilarMarkovProcesses, LevyItoDecomposition, StochasticCalculus, SkorokhodSpace, MarkovDiffusionOperators, ContinuousTimeMarkovChains, MarkovChainsAndRenewal, FiniteGibbsPointProcesses; Feller semigroups of Lévy generators: this roadmap (LevyProcesses excludes them); absorbed self-similar families: PositiveSelfSimilarMarkovProcesses (named in the scope); diffusion martingale problem: StochasticCalculus §10.2 on §6.1 here; Doeblin and Harris for general kernels: FiniteGibbsPointProcesses §§7.2–7.3 and §12.1 here (R01).

Source independence: 28 passages compared with 7 sources, none shared; largest share EK, about 110 of about 176 locators; contents compared with EK through the chapter and section numbers of the README's own locators only (its text and contents page could not be read): independent. Pairs: Layer 1 ↔ Ch. 1 §§2–7 with 4.2 inserted; Layer 2 ↔ 4.1; Layers 3–4 ↔ 4.2; Layer 5 ↔ 8.3; 6.1–6.2 ↔ 4.3; 6.3–6.4 ↔ 4.4; 6.5 ↔ 4.5; 6.6 ↔ 4.6; 6.7 ↔ 4.10; 6.8 ↔ 4.7; Layer 8 ↔ 4.8; Layer 9 ↔ 4.9; Layer 10 ↔ 7.4, 11.2. The run 6.1–6.6 is forced by the needs 6.2 ← 6.1, 6.3 ← 6.1–6.2, 6.4 ← 6.3, 6.6 ← 6.3, 6.5. Davis was not compared.

Research link: §7.6 is Stroock's 1975 well-posedness theorem for Lévy generators; Layers 11–12 are what Benaïm, Le Borgne, Malrieu and Zitt (2012, 2015), Bierkens, Roberts and Zitt (2019) and Durmus, Guillin and Monmarché (2020, 2021) prove or start from, with Hairer and Mattingly (2011); rests on the README's references and the papers read.

## Not verifiable

- Ethier and Kurtz, *Markov Processes*: no legal copy (the publisher's page refuses access); every EK locator, among them those of the sampled §§1.1–1.4, 3.1, 6.9, 8.2 and 10.3, was checked for mathematics only, not against the text.
- Davis, *Markov Models and Optimization*: paywalled; the locators of the sampled §§11.6 and 11.7, and the README's remark that Davis prints the first condition of (26.14) on a half-open interval, are not confirmed.
- Kolokoltsov, Theorems 3.6.6 and 3.6.7, and Stroock 1975, Theorem 4.3 and (A.4)–(A.7): publisher pages only; not read.
- The erratum to [BLMZ15] and the pages of Stroock–Varadhan: not opened.

Automatic checks set aside as false positives: the scan for TeX-only subscripts flagged 22 places (for instance in §§2.2, 4.3, 4.6, 6.9, 7.5, 7.6, 11.4); each lies inside an inline code span that runs over a line end, where `_{…}` is ASCII inside code as the house style asks.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of locators, Ethier–Kurtz (about 110 of 176), and Davis could not be read; wording and arrangement were compared with the README's own locators only.
- Licence: `TauCetiRoadmap/MarkovProcesses/README.md` lines 2621–2640 say Layers 1–4 follow the layers of S. Armstrong's MarkovProcess (Apache-2.0) and that M. Cipollina's MCMC proves §12.1; the Lean file was not compared with either repository.
- Design: StochasticCalculus §10.2, a roadmap on main and earlier in the merge order, now needs MarkovProcesses §§1.2, 6.1, 6.3, 6.6, 6.8, 6.9; no section cycle was found (C01).
