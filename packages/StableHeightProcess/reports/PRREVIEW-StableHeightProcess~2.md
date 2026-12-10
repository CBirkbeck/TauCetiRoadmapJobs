# Review of StableHeightProcess (pull request #5303 at 9ce5528)

**Verdict:** needs changes

**Summary.** Changes are still needed, for the one reason of the previous review: `Suggested.lean` does not build at this head, because the branch does not contain StableSupremumLadder. That roadmap is now on main, so the repair is to merge main into the branch; no statement has to change, and with main's copy of that file the Lean file elaborates with `sorry` as its only warning. The mathematics of the changed passages (the null zero set of `X − I`, the route and Check of §4.4, the level `a = 0` in §3.6, the corrected locators) was checked and holds. There are two small corrections and no format note; the questions for the human reviewers stand as before.

## R01 (P2) — `Suggested.lean` still does not build at this head: the branch lacks the StableSupremumLadder folder it imports

The acceptance test has to elaborate at the head under review. Line 3 of `TauCetiRoadmap/StableHeightProcess/Suggested.lean` imports `TauCetiRoadmap.StableSupremumLadder.Suggested`; the branch was cut from main before that roadmap was merged and has not taken main in since, so the folder `TauCetiRoadmap/StableSupremumLadder/` is absent and `lake build TauCetiRoadmap.StableHeightProcess.Suggested` stops with "no such file or directory … StableSupremumLadder/Suggested.lean" and "bad import".

The supplier is now on main, with the same pins as this branch. Elaborated on a copy against main's `TauCetiRoadmap/StableSupremumLadder/Suggested.lean`, the file gives 41 `sorry` warnings and no other message, and the fifteen names the README takes from that roadmap (`reverseAt`, `map_reverseAt`, `supApprox`, `IsSupLocalTime`, `IsGoodSequence`, `freezeTime`, `ae_supZeroSet`, `IsSupLocalTime.ladder`, `IsSupLocalTime.ae_lt_iff`, `IsSupExcursionMeasure.lintegral_terminalJump`, `lintegral_reverseAt_excursion`, `IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`, `IsSupLocalTime.isSupMarkovLocalTime`, `exists_isSupLocalTime`, `IsSupLocalTime.ae_eq`) are each declared there. The smallest change: merge main into the branch (a trial merge has no conflict) and rebuild. Nothing in the folder needs editing.

## C01 — The description still calls StableSupremumLadder an open supplier

Under "Suppliers" the description reads "StableSupremumLadder (open, #5302)", and under "Checks run at this head", "Upstream CI cannot build it until #5302 merges". That roadmap is on main now, so a reader is told to wait for something that has happened; what blocks the build is that the branch has not merged main (R01). Text that would be right: list StableSupremumLadder with the roadmaps on main, and, once main is merged in, replace the CI sentence by the result of the build at that head. The "Checks" paragraph also describes runs made before the edits of this head (the derivation in §2.1, the route and Check of §4.4, the locators); a line saying so, or a fresh run, would bring it up to date.

## C02 — "unbounded variation, its §1.4" points at a section that does not say it

In the new derivation of §2.1, step 3 (line 493), `d = 0` is justified by "(unbounded variation, its §1.4)". SpectrallyPositiveLevyProcesses §1.4 gives `ψ(λ) = λ^α` and the Lévy measure but does not mention variation; the criterion (`ψ(λ)/λ → ∞` iff unbounded variation) is in its §1.2, and the statement that the stable processes with `α < 2` have unbounded variation is in the Checks of its §2.4, which the *Needs* line of §2.1 already lists. Writing "its §§1.2, 1.4" or "its §2.4" would let a reader find it. The mathematics is right: `λ^α/λ = λ^{α−1} → ∞`.

## Previous findings

- R01 — not repaired: line 3 still imports `TauCetiRoadmap.StableSupremumLadder.Suggested` and the branch has no such folder; the supplier is on main now, so merging main repairs it (R01 above).
- C01 — repaired: §2.1, step 3 now derives the null zero set from stated results (`E e^{−q∑ζ_b} = e^{−aΦ(q)} = E e^{−qT_a}`, `∑ζ_b ≤ T_a`); §§3.1 and 3.4 cite "§2.1, step 3" and list §2.1 in *Needs*.
- C02 — repaired: the Check of §4.4 now takes `F = 1{b < h'(0) ≤ c}`, with `c − b` on both sides.
- C03 — repaired: K is cited with "§2.1, p. 547 (arXiv p. 8)" and "§2.2, after Proposition 5, p. 548 (arXiv p. 9)"; (1.32) is placed on p. 39 with Theorem 1.4.1, (1.33)–(1.34) on p. 40.
- N01 — repaired: no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.1 step 3, `{X = I}` Lebesgue-null | Laplace functional at `f = qζ·1{b ≤ a}`; stable `Φ(q) = q^{1/α}`, `d = 0`; `T_a = ∞` | `exp(−aN(1 − e^{−qζ})) = e^{−aq^{1/α}} = E e^{−qT_a}`; nonnegative difference of mean `0`; `[0, T_a]` minus intervals has measure `T_a − ∑ζ_b = 0` | holds | C02 (pointer only) |
| §3.6 `rayKnight`, step 5 at `a = 0` | `a = 0`, `G` of `Z_0 = r` | left `G(r) E e^{−λZ_b} = G(r)e^{−r u_b(λ)}` by (1.33); right `G(r)e^{−u_{b−0}(λ) r}` | holds | none |
| §4.4 `lintegral_height_pair`, route | `F = F₁ ⊗ F₂` through §4.3, §4.2, §4.3, §4.1 | `N∫F₁(past)Q_{ρ}(F₂)` → `N∫F₁(future)Q_{η}(F₂)` → `N∫Q_{ρ}(F₁)Q_{η}(F₂)` = `∫da∫M_a Q_μ(F₁)Q_ν(F₂)`: past gets `μ`, as stated | holds | none |
| §4.4, extension to all `F` | windows `{b < h'(0) ≤ c}`; `b ↓ 0`, `c ↑ ∞` | both sides `c − b < ∞`; complement `{h(t) = 0}` has `dt`-measure `0`, `{a = 0}` is Lebesgue-null; `M_a`, `Q_ν` probabilities | holds | none |
| §4.4 Check | `F = 1`; `F = 1{b < h'(0) ≤ c}`, `b = 0` | `∞ = ∞`; left `N∫1{b < h(t) ≤ c}dt = c − b`, right `∫_b^c da = c − b`; at `b = 0` both `c` | holds | none |
| `Suggested.lean`, build | at head; against main's StableSupremumLadder file | stops on the missing module; 41 `sorry` warnings, no other message | fails at head | R01 |

The rows for the statements the change does not touch stand as in the previous review, of `b6f3722`.

Supplier citations of the changed sections, resolved on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | SpectrallyPositiveLevyProcesses §4.2 | yes | yes | `IsExcursionMeasure` is Poisson with intensity `Leb ⊗ n`; `IsSpectrallyPositive.ae_excursionAt` gives `ζ(e_a) = T_a − T_{a−}` and positivity inside |
| §2.1 | SpectrallyPositiveLevyProcesses §4.3 | yes | yes | `Φ(q) = dq + n(1 − e^{−qζ})`, `d = 0` iff unbounded variation: a stated result now, not a route step |
| §2.1 | SpectrallyPositiveLevyProcesses §2.2 | yes | yes | `E[e^{−qT_x}; T_x < ∞] = e^{−xΦ(q)}` |
| §2.1 | SpectrallyPositiveLevyProcesses §1.4 | yes | partly | gives `ψ(λ) = λ^α`; unbounded variation is in its §§1.2, 2.4 (C02) |
| §2.1, Layer 2 Dependencies | SpatialPointProcessFoundations §5.2 | yes | yes | Laplace functional, no finiteness assumption |
| §2.3 | SpectrallyPositiveLevyProcesses §§5.1, 5.2, 5.3, 5.4 | yes | yes | §5.3 states `IsNormalizedExcursionLaw.lintegral_stop`, the density `q_{1−t}(ω(t))/p₁(0)` of the stopped path for `0 < t < 1`, as step 2 uses it; §5.2 the disintegration by lifetime; only the K locator changed |
| §2.4 | SpectrallyPositiveLevyProcesses §§4.2, 5.4 | yes | yes | §4.2 states `IsExcursionMeasure.ae_inf_pos`; §5.4 `IsNormalizedExcursionLaw.ae_shape` (zero at `0` and on `[1, ∞)`, positive on `(0, 1)`); only the K locator changed |
| §3.1 | LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §§3.2, 4.2 | yes | yes | *Needs* line gained §2.1 only |
| §3.4 | SpectrallyPositiveLevyProcesses §§2.1, 4.2 | yes | yes | *Needs* line gained §2.1 only |
| §3.6 | LevyProcesses §5.1 | yes | yes | strong Markov property at an almost surely finite stopping time, right-continuous paths; *Needs* line unchanged |
| §3.6 | SpectrallyPositiveLevyProcesses §§2.1, 2.4, 4.2 | yes | yes | §2.1 first passage (`firstPassageBelow`); §2.4 regularity of `0` and unbounded variation for `α < 2`; §4.2 the Poisson excursions; *Needs* line unchanged |
| §3.6 | SpatialPointProcessFoundations §5.2 | yes | yes | Laplace functional `E e^{−∫f dN} = exp(−∫(1 − e^{−f}) dΛ)` for measurable `f ≥ 0`, which gives (1.33) from (1.30) |
| §4.4 | none outside the roadmap | – | – | *Needs* gained §1.5, §2.2 |

Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read StableSupremumLadder (now on main), StableLevyTrees, SpectrallyPositiveLevyProcesses; nothing shared, as in the previous review; the change adds, removes and renames no section.

- Source locators checked against the text: 9 changed ones (DLG: (1.30) p. 38; (1.31) and the paragraph before it, with the restriction to `[0, a)`, p. 39; Theorem 1.4.1 and (1.32) p. 39; (1.33)–(1.34) p. 40; Corollary 1.4.2 (ii) pp. 40–41. K, arXiv v3: §2.1 p. 8; §2.2 after Proposition 5, p. 9. DLG05: Lemma 3.4 and its proof, p. 17).
- Cross-roadmap citations resolved: the 13 rows above; 15 names in main's StableSupremumLadder Lean file; its §§1.1, 1.3, 2.2, 2.3, 3.2, 3.3, 4.1, 4.3 exist on main under the cited numbers.
- Elaboration: at head, fails on the missing module (R01); on a copy against main's supplier file, 41 `sorry` warnings only. The diff changes docstring line breaks only, no statement.
- Automatic checks: the dependency check passes; no file changed outside the folder; no `set_option`, no `lemma`.
- Pull request text read against the head: one sentence out of date (C01).

Source independence: changed passages only; 5 passages compared with 3 sources (DLG, DLG05, K), none shared; largest share DLG, as in the previous review; the change adds, removes and reorders no layer, so the arrangement was not compared again. LGLJ and D03 could not be read.

Research link: Layers 1–3 are Chapter 1 of Duquesne–Le Gall (2002) at `ψ(u) = u^α`; Layer 4 is Lemma 3.4 and Corollary 3.5 of Duquesne–Le Gall (2005), which that paper uses for the fractal properties of Lévy trees; Layer 2 is the height under the normalized excursion used by Duquesne (2003) and Kortchemski (2013). Rests on the README's sources, read.

## Not verifiable

- LGLJ (Le Gall–Le Jan 1998) and D03 (Duquesne 2003): not read, as in the previous review; the change touches none of their locators.
- K, the printed pages 547 and 548: only the arXiv version was read; the content is at its §2.1 (p. 8) and §2.2 (p. 9), which the reference now gives.

Automatic checks set aside as false positives: the fifteen hits for TeX-only syntax are braces inside inline code spans that run over a line break, where ASCII is allowed; the two names reported as undeclared stand in the Prior work section and are declarations of an external library, as the sentence says; the names reported as found nowhere are declared in the `Suggested.lean` files of this roadmap and of its suppliers, not in the pinned libraries, and the "FolderName §k.n" citation is the sentence of the Conventions that explains the citation form.

## Source issues

- **Misprint** in DLG at the proof of Theorem 1.4.4, p. 44: the source says the `q`-th moment of an increment is at most a constant times `φ(1/s)` to the power `q`; it should be the power `−q`, as Lemma 1.4.6 gives; affects nothing.
- **Misprint** in DLG at the proof of Proposition 1.3.3, p. 36: the source says the occupation integral runs to `s` on the left of the first display and to `t` on the right; it should be the same upper limit on both sides; affects nothing.
- **Misprint** in DLG05 at §3.3, p. 17 (the subordinator `(U¹, U²)`): the source says the Laplace functional at time `t` has no factor `t` in the exponent; it should be `exp(−t(ψ*(λ) − ψ*(λ'))/(λ − λ'))`; affects nothing.
- **Misprint** in DLG05 at (18), p. 17: the source says the right side integrates `M_a(G)`; it should be `M_a(Φ)`, the test function of the left side; affects nothing.
- **Misprint** in DLG05 at §3.1, p. 13: the source says the continuous modification of `H` is Theorem 4.7 of the monograph; it should be Theorem 1.4.3 there (Theorem 4.7 is Le Gall–Le Jan's); affects nothing.

## For the human reviewers

- Policy: `Suggested.lean` states its theorems on carriers declared in other roadmaps' `Suggested.lean` files (lines 2–3), not in the pinned Tau Ceti; SpectrallyPositiveLevyProcesses and StableSupremumLadder on main do the same. Whether acceptance tests may import roadmap modules is yours to decide.
- Licence: the README's Prior work section names the author's own Lean library random-trees-lean (Apache-2.0), with `heightApprox` and `exploration` on other path types. That repository was not opened.
- Not tested: LGLJ and D03 could not be read (Project Euclid); wording and locators were not compared with them. The source with the largest share, DLG, was read for the cited pages.
