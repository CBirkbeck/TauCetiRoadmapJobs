# Review of StableHeightProcess (pull request #5303 at b6f3722)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason only: `Suggested.lean` does not build at this head, because it imports the Lean file of StableSupremumLadder, which exists only in an open pull request. No mathematical defect was found: every statement checked against Duquesne–Le Gall (2002, 2005) and by computation holds, and with the supplier's file supplied the Lean file elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking. Two questions are left for the human reviewers (acceptance tests that import other roadmaps' Lean files, and the author's own prior Lean library).

## R01 (P2) — `Suggested.lean` does not build at this head: it imports a module that exists only in an open pull request

The acceptance test of a roadmap has to elaborate at the head under review, and here it cannot: line 3 of `TauCetiRoadmap/StableHeightProcess/Suggested.lean` imports `TauCetiRoadmap.StableSupremumLadder.Suggested`, and no folder `TauCetiRoadmap/StableSupremumLadder/` exists on main or on this branch (it is added by the open pull request #5302). `lake build TauCetiRoadmap.StableHeightProcess.Suggested` stops with "no such file or directory … StableSupremumLadder/Suggested.lean" and "bad import". The description says as much; it remains the state of the head.

Nothing else is wrong with the file. Elaborated on a copy, with StableSupremumLadder's `Suggested.lean` at its open head compiled beside it, it gives 41 `sorry` warnings and no other message, and every name it takes from that file is declared there (`reverseAt`, `IsSupLocalTime`, `IsGoodSequence`; the README's further citations `map_reverseAt`, `supApprox`, `freezeTime`, `ae_supZeroSet`, `IsSupLocalTime.ladder`, `IsSupLocalTime.ae_lt_iff`, `IsSupExcursionMeasure.lintegral_terminalJump`, `lintegral_reverseAt_excursion` and the rest resolve too).

Two repairs, either sufficient. The smaller: once StableSupremumLadder is on main, merge main into this branch and rebuild; no statement changes as long as those names keep their signatures. To build before then: drop the import and the eight theorems whose hypotheses use `IsSupLocalTime` or `IsGoodSequence` (`tendstoInMeasure_heightApprox`, `ae_explorationProcess`, `explorationProcess_strongMarkov`, `ae_explorationProcess_restart`, `ae_explorationProcess_cadlag`, `lintegral_explorationProcess`, `IsHeightProcess.ae_exploration`, `IsExcursionHeight.ae_exploration`), and name them in the module docstring as not statable until that supplier is on main; the other 33 theorems need only SpectrallyPositiveLevyProcesses. The first is the better one: it keeps the whole test.

## C01 — That `{X = I}` is Lebesgue-null is taken from inside a supplier's route, and two *Needs* lines omit it

§2.1 (step 3, line 489) cites "SpectrallyPositiveLevyProcesses §4.3, route step 1 with drift `0`" for the null zero set of `X − I`; §3.1 (step 1, line 696) and §3.4 (line 915) use the same fact with no citation, and their *Needs* lines (lines 760 and 944) do not list §4.3. That section's stated results are `Φ(q) = dq + n(1 − e^{−qζ})` with `d = 0` iff unbounded variation, and `ω(0) = 0`; the identity `Z_a = da` for `Z_a = Leb{s ≤ T_a | X_s = I_s}` is step 1 of its route, which an implementer proving §4.3 another way need not expose.

The fact does follow from stated results, in the way §1.3 here treats `J`: by §4.2 and §4.3 there with `d = 0`, `E e^{−q∑ζ_b} = e^{−aΦ(q)} = E e^{−qT_a}` (its §2.2), and `∑_{b≤a} ζ_b ≤ T_a`, so the two are equal almost surely. Saying this once (in §2.1, or as a short item of Layer 2) and adding SpectrallyPositiveLevyProcesses §§2.2, 4.3 to the *Needs* lines of §3.1 and §3.4 would close it.

## C02 — The second Check of §4.4 compares two infinite quantities

In the Checks of §4.4 (line 1241), `F(h, h') = 1{h'(0) > b}` gives `N(∫_0^ζ 1{h(t) > b} dt) = ∫_b^∞ da`; both sides are `∞`, as for `F = 1` in the line before, so the Check would pass for a wrong normalisation of `M_a` or of the occupation measure. With `F(h, h') = 1{b < h'(0) ≤ c}` both sides are `c − b`, which does test that the occupation measure of `h` under `N` is Lebesgue measure and that `H(ν) = a` under `M_a`.

## C03 — Two page locators do not match the copies the README points to

`K` is cited "by journal pages" (p. 547 in §§1.1, 1.6, 1.7, 2.1, 2.3, 2.4; p. 548 in §2.3), but the link given in the References is the arXiv version, paginated 1–16, where the definition of `H` under `P`, `N` and `N(· | ζ = 1)` with the prefix measurability is at the end of §2.1 (p. 8) and the bound on `q_s` follows Proposition 5 in §2.2 (p. 9). Adding "§2.1" and "§2.2, after Proposition 5" beside the journal pages lets a reader of either copy find them. In §3.6 (line 1040), "(1.32)–(1.34), p. 40": in the revised version (1.32) is on p. 39, with Theorem 1.4.1; (1.33) and (1.34) are on p. 40.

## N01 — Lines over 100 characters in `Suggested.lean`

Seven lines exceed 100 characters (for instance line 21 of the module docstring and the docstrings at lines 55 and 147).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 `heightApprox`, `heightApprox_scale` | `x(s) = −s`; `α = 3/2`, `c = 8`; `ε ≤ 0`; arbitrary `α` | `min(t,ε)/ε`; both sides `min(8t/ε, 2)`; both `0`; `c·c^{−1/α} = c^{1−1/α}` | holds | none |
| §1.2 `tendstoInMeasure_heightApprox` | reversal identity for `0 < s < t` | drawdown of reversed path `= x_{s−} − min(x_{s−}, inf_{[s,t)} x)`; sets differ at jump times only | holds | none |
| §1.3 `ae_explorationProcess` | `x = −s + 2·1_{[1,∞)}`, `t = 0, 2, 3` | mass `0`; mass `1 = X_2 − I_2`; no ancestral time, `X_3 = I_3 = −1` | holds | none |
| §1.4 `killTop`, `concatMeasure`, (1.13) | `μ = δ_0 + δ_1`, `a = ½, 1, 2`; exponential law, `a = 0`; under `N` past `ζ` | `δ_0 + ½δ_1`, `δ_0`, `0`; `μ` (branch `a ≤ 0`); both sides `0` | holds | none |
| §1.5 `IsAncestralPairLaw`, `lintegral_explorationProcess` | intensity integral; `a = 0`; `Φ = e^{−λμ(ℝ)}`, `α = 3/2`, `λ = 4` | `(ψ(u) − ψ(v))/(u − v)`; forces `δ_{(0,0)}`; both `λ^{1−α} = ½` | holds | none |
| §1.6 `exists_isHeightProcess` | increment bound; Kolmogorov exponent | `2^{q−1}·2C_q = 2^q C_q`, `φ(1/s)^{−q} = s^{q(1−1/α)}`; `q > 3` at `α = 3/2` | holds | none |
| §1.7 `IsHeightProcess.ae_scale` | `α = 3/2`, `c = 8`; wrong exponent `1/α` | height ×2, path ×4; wrong exponent gives ×4, contradicting §1.1 | holds | none |
| §1.8 `IsHeightProcess.ae_holder` | `γ > 1 − 1/α`; `γ = 0` | `s^γ φ(1/s) = s^{γ−(1−1/α)} → 0`, so `limsup s^{−γ}H_s = ∞`; boundedness | holds | none |
| §1.9 `ae_eq_zero_iff` | `t = 0`; `t > 0` | `0 = 0`; `H_t > 0 ⇔ ρ_t ≠ 0 ⇔ X_t > I_t` (mass, no atom at `0`, top) | holds | none |
| §2.1 `IsExcursionHeight` | pre-start bound; scaling of `Leb ⊗ N`; `t > ζ` | `E[1 ∧ T_ε/ε] ≤ (e/(e−1))(1 − e^{−ε^{1−1/α}})`; factor `c^{1/α−1}`; approximation `≥ (t − ζ)/ε` | holds | none |
| §2.3 `isExcursionHeight_excursionHeightAt`, `lintegral_eq` | image of `N^{(1)}` under `scale α a`; `F = 1{ζ > 1}` | approximation `a^{1−1/α}`× that at `t/a`; `ζ ∘ scale a⁻¹ = ζ/a`; `1/Γ(1 − 1/α)`, `1/√π` at `α = 2` | holds | none |
| §2.4 `ae_shape` | `α = 2`, `t = ½` | excursion mean `4σ/√(2π)` with `σ = ½`: `√(2/π)`; times `√2`: `2/√π ≈ 1.1284` | holds | none |
| §3.2 `IsLevelLocalTime.ae_eq` | two candidates; `⊤·Leb` | `{|F − F'| > δ} ⊂ {err > δ/2} ∪ {err' > δ/2}`, Markov needs a.e.-measurability; `toReal ⊤ = 0` | holds | none |
| §3.3 local times under `N`, exploration at a mark | level `0`; `K = 1`, `δ = ¼`; `Φ = 1` | `Λ⁰ = 0` consistent with total mean `1` carried by short excursions; 4 starts ≤ 5; `N(Λ^a_ζ) = 1` | holds | none |
| §§3.4–3.5 killed height, marks | mean of the limit; erasure at `δ_0`, `δ_1`; `μ = 0` | `∫_0^{μ(ℝ)} 1 db = μ(ℝ)`; `k_{½} = δ_0 + ½δ_1`, `k_{3/2} = ½δ_0`; zero path | holds | none |
| §3.6 `rayKnight`, `rayKnight_excursion` | `α = 3/2`, `λ = 1`, `b = 2`; `α = 2`; `G = 1{z(a) > 0}`; `λ = 0` | `¼ + ¾ = 1`; `λ/(1 + bλ)`; both `v(a) − u_b(λ)`; junk `v(b)`, hence `λ > 0` | holds | none |
| §4.1 `lintegral_exploration_pair` | §1.3's path at `t = 2`; diagonal test | `η_2` weight `1`, `ρ_2 + η_2 = 2 = Δx(1)`; both `1/(αλ^{α−1})` | holds | none |
| §4.2 `lintegral_reverse` | reversal `t ↦ ζ − t` | past of the reversed path is `r ↦ h(t + r)`; truncation gives `h(0) = 0`, future `0` after `ζ` | holds | none |
| §4.3 `lintegral_stop_mul_future` | `μ = 0`; `μ = cδ_0`; `t = 0`; depletion | zero path; `H` up to `T_c`; value `H(μ)`; `k = 0` and `H_T = 0` | holds | none |
| §4.4 `lintegral_height_pair` | `F = 1`; `F = 1{h'(0) > b}`; `F = 1{b < h'(0) ≤ c}` | `∞ = ∞`; `∞ = ∞`; `c − b` on both sides | holds | C02 |
| §4.5 `lintegral_levelLocalTime_height_pair` | `F = 1`; `δ_0 + n⁻¹δ_1 → δ_0` | `1 = 1`; tops `1` and `0`, kernels not weakly continuous | holds | none |
| null zero set of `X − I` (§§2.1, 3.1, 3.4) | derivation from stated supplier results | `E e^{−q∑ζ_b} = e^{−aΦ(q)} = E e^{−qT_a}`, `∑ζ_b ≤ T_a` | holds | C01 |
| `Suggested.lean`, build | at head; with the supplier's file at its open head | stops on the missing module; 41 `sorry` warnings, no other message | fails at head | R01 |

Supplier citations of the sections (all new), resolved on main and, for StableSupremumLadder, at the head of its open pull request:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | SkorokhodSpace §§1.1, 1.4, 1.5 | yes | yes | `Cadlag`, evaluations, `Cadlag.stop` |
| §1.1 | SpectrallyPositiveLevyProcesses §§2.1, 5.1 | yes | yes | `runningInf`, `scale` |
| §1.2 | StableSupremumLadder §§1.1, 3.2 | yes (open) | yes | `map_reverseAt`, prefix functionals, good sequences |
| §1.2 | SpectrallyPositiveLevyProcesses §1.1 | yes | yes | no negative jumps |
| §1.3 | StableSupremumLadder §§1.1, 1.3, 2.2, 2.3, 3.2, 3.3, 4.1 | yes (open) | yes | `ae_supZeroSet`, `ae_lt_iff`, terminal jump |
| §1.3 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | |
| §1.4 | LevyProcesses §5.1 | yes | yes | same filtration hypotheses as the Lean binder |
| §1.4 | SpectrallyPositiveLevyProcesses §§2.1, 3.2, 4.2, 4.4 | yes | yes | |
| §1.5 | StableSupremumLadder §§2.2, 2.3, 3.2, 3.3, 4.3 | yes (open) | yes | `lintegral_reverseAt_excursion` has the form used |
| §1.5 | SpatialPointProcessFoundations §§5.1, 5.2 | yes | yes | |
| §1.5 | SpectrallyPositiveLevyProcesses §§2.3, 4.2 | yes | yes | Checks only for §2.3 |
| §1.6 | StableSupremumLadder §§2.2, 3.3 | yes (open) | yes | `κ(q, 0) = q^{1−1/α}` |
| §1.6 | SpectrallyPositiveLevyProcesses §2.2; LevyProcesses §5.1 | yes | yes | |
| §1.6 | StochasticCalculus §1.1 | yes | yes | exponents `< (q − d)/p` |
| §1.7 | SpectrallyPositiveLevyProcesses §§1.4, 5.1; SkorokhodSpace §§1.4, 1.5 | yes | yes | |
| §1.8 | StableSupremumLadder §§1.1, 3.2, 3.3; StochasticCalculus §1.1 | yes | yes | |
| §1.9 | SpectrallyPositiveLevyProcesses §2.1 | yes | yes | |
| §2.1 | SpectrallyPositiveLevyProcesses §§1.4, 2.2, 2.4, 4.1–4.4, 5.1 | yes | §4.3: in its route only | C01 |
| §2.2 | SpectrallyPositiveLevyProcesses §§2.1, 2.2, 4.2, 4.3 | yes | yes | |
| §2.3 | SpectrallyPositiveLevyProcesses §§5.1–5.4 | yes | yes | |
| §2.4 | SpectrallyPositiveLevyProcesses §§4.2, 5.4 | yes | yes | |
| §3.1 | LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §§3.2, 4.2 | yes | yes | also uses the null zero set (C01) |
| §3.2 | StableSupremumLadder §4.3; SpectrallyPositiveLevyProcesses §4.2 | yes | yes | |
| §3.3 | StableSupremumLadder §§2.2, 2.3, 3.2, 3.3, 4.3 | yes (open) | yes | `freezeTime` |
| §3.3 | SpectrallyPositiveLevyProcesses §§4.1, 4.2 | yes | yes | |
| §3.4 | SpectrallyPositiveLevyProcesses §§2.1, 4.2 | yes | yes | also uses the null zero set (C01) |
| §3.5 | LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §§4.2, 4.4 | yes | yes | |
| §3.6 | LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §§2.1, 2.4, 4.2; SpatialPointProcessFoundations §5.2 | yes | yes | |
| §4.1 | StableSupremumLadder §§2.3, 3.2, 4.1, 4.3; SpatialPointProcessFoundations §5.2 | yes | yes | |
| §4.2 | SpectrallyPositiveLevyProcesses §§4.2, 4.4; SpatialPointProcessFoundations §5.3 | yes | yes | `IsPoissonRandomMeasure.lintegral_mecke` |
| §4.3 | SpectrallyPositiveLevyProcesses §§2.1, 2.4, 4.4 | yes | yes | |
| §4.5 | SpectrallyPositiveLevyProcesses §2.2 | yes | yes | |

Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read StableSupremumLadder, StableLevyTrees, SpectrallyPositiveLevyProcesses (and the scope lines of ContinuumRandomTrees and BienaymeGaltonWatsonTrees); nothing shared: each leaves the height process, the exploration process, its level local times and Ray–Knight to this roadmap, and StableLevyTrees cites its sections.

Downstream use: the normalized excursion height `H^exc` at every lifetime (Downstream consumers; StableLevyTrees §1), 4 clauses: stable law → SpectrallyPositiveLevyProcesses §1.4; `e = N^{(1)}` → its §5.2; existence and shape → §§2.3, 2.4 (`exists_isExcursionHeight_normalized`, `IsExcursionHeight.ae_shape`); every lifetime → §2.3 (`excursionHeightAt`).
Downstream use: stable Ray–Knight (Summary), 5 clauses: `H` → §1.6; `ℓ` → §3.2; `T_r` → SpectrallyPositiveLevyProcesses §2.1; `u_b` → §3.6 `csbpExponent`; transitions and entrance law → `rayKnight`, `rayKnight_excursion`.
Downstream use: the two height paths at a mark of `Λ^a` (Downstream consumers; DLG05, Corollary 3.5), 5 clauses: `h` → §2.1; `Λ` → §3.3; `M_a` → §1.5; `Q_μ` → §3.4 `killedHeight`; identity → §4.5. All three are in `Suggested.lean` and elaborate there.

- Source locators checked against the text: 46 (DLG: Chapter 1, pp. 24–44, and §3.1, pp. 71–80; DLG05: pp. 12–18; K: arXiv §§2.1–2.2).
- Library declarations opened at the pin: `Cadlag` (`TauCeti/Probability/Process/SkorokhodSpace/Basic.lean`), `IsLevyProcess` (`TauCeti/Probability/LevyProcesses/Basic.lean`), `IsPoissonRandomMeasure` (`TauCeti/Probability/PointProcess/Poisson/Basic.lean`); no height process, local time or stable excursion theory in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 32 rows above; 20 names in StableSupremumLadder's Lean file, 33 in SpectrallyPositiveLevyProcesses', 5 in the other suppliers'.
- Elaboration: at head, fails on the missing module (R01); on a copy with the supplier's file, 41 `sorry` warnings only. `#check` of seven declarations compared with the README: no binder lost (all hypotheses are explicit).
- One-tactic probe: `heightApprox_stop`, `heightApprox_scale`, `IsHeightProcess.ae_eq`, `IsExcursionHeight.ae_eq` do not close by `simp` or `rfl`; no padding found.
- Pull request text read against the head: no sentence contradicted; no change outside the folder.

Source independence: 21 passages compared with 3 sources (DLG, DLG05, K), none shared; largest share DLG, 63 of 106 locators; contents compared with DLG: independent (its §1.4.2–1.4.3 on continuity and Hölder regularity stand in Layer 1 before the local times, by a route that avoids Ray–Knight; Layer 2 has no counterpart section; Layer 4 joins its §3.1 with DLG05 §3.3). LGLJ and D03 could not be read.

Research link: Layers 1–3 are Chapter 1 of Duquesne–Le Gall (2002) at `ψ(u) = u^α`; Layer 4 is Lemma 3.4 and Corollary 3.5 of Duquesne–Le Gall (2005), which that paper uses for the fractal properties of Lévy trees; Layer 2 is the height under the normalized excursion used by Duquesne (2003) and Kortchemski (2013). Rests on the README's sources, read.

## Not verifiable

- LGLJ (Le Gall–Le Jan 1998), all six locators: the DOI's Project Euclid page gave no readable text. Each stands beside a DLG locator that was read.
- D03 (Duquesne 2003), all seven locators: same; they support Checks and statements that the README proves by its own route.
- K, the journal page numbers 547 and 548: only the arXiv version was read; the content is there in §§2.1–2.2 (C03).

Automatic checks set aside as false positives: the fifteen hits for TeX-only syntax are braces inside inline code spans that run over a line break, where the rule allows ASCII; the two names reported as undeclared stand in the Prior work section and are declarations of an external library, which the sentence says.

## Source issues

- **Misprint** in DLG at the proof of Theorem 1.4.4, p. 44: the source says the `q`-th moment of an increment is at most a constant times `φ(1/s)` to the power `q`; it should be the power `−q`, as Lemma 1.4.6 gives; affects nothing.
- **Misprint** in DLG at the proof of Proposition 1.3.3, p. 36: the source says the occupation integral runs to `s` on the left of the first display and to `t` on the right; it should be the same upper limit on both sides; affects nothing.
- **Misprint** in DLG05 at §3.3, p. 17 (the subordinator `(U¹, U²)`): the source says the Laplace functional at time `t` has no factor `t` in the exponent; it should be `exp(−t(ψ*(λ) − ψ*(λ'))/(λ − λ'))`; affects nothing.
- **Misprint** in DLG05 at (18), p. 17: the source says the right side integrates `M_a(G)`; it should be `M_a(Φ)`, the test function of the left side; affects nothing.
- **Misprint** in DLG05 at §3.1, p. 13: the source says the continuous modification of `H` is Theorem 4.7 of the monograph; it should be Theorem 1.4.3 there (Theorem 4.7 is Le Gall–Le Jan's); affects nothing.

## For the human reviewers

- Policy: `Suggested.lean` states its theorems on carriers declared in other roadmaps' `Suggested.lean` files (lines 2–3), not in the pinned Tau Ceti; SpectrallyPositiveLevyProcesses on main does the same. Whether acceptance tests may import roadmap modules is yours to decide.
- Licence: the README's Prior work section (line 1425) names the author's own Lean library random-trees-lean (Apache-2.0), with `heightApprox` and `exploration` on other path types. That repository was not opened.
- Not tested: LGLJ and D03 could not be read (Project Euclid); wording and locators were not compared with them. The source with the largest share, DLG, was read in full for the cited pages.
