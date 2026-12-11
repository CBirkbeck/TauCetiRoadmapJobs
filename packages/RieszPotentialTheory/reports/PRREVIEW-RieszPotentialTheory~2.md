# Review of RieszPotentialTheory (pull request #5419 at 1630cd8)

**Verdict:** needs changes

**Summary.** Changes are needed, all of them small: the domination principle, a headline of the Summary and the statement the consumer cites, is statable at the pins and absent from `Suggested.lean`; the closure properties of §4.2 lack the hypothesis that the limit is not identically `∞`; and §3.2 calls sets of inner capacity zero Lebesgue-null, which fails for non-measurable sets. The constants, the worked Checks and the Lean statements that are present were recomputed and agree. There are three small corrections and two format notes; Landkof's text could not be read, so most locators are unverified and a human should know that the wording and arrangement were not compared with it.

## R01 (P2) — The domination principle is a headline, is statable at the pins, and is not stated in `Suggested.lean`

The Summary names "the principle of domination and α-superharmonic functions" among the headline theorems, and the Downstream section gives §4.2's domination principle as what CoulombAndRieszGases consumes. `Suggested.lean` declares `IsAlphaSuperharmonic` (line 304) but no theorem mentions it: the file states only the special case `f = U^ν_α` (`rieszPotential_le_of_ae_le_rieszPotential`), which does not need the definition, and the module docstring lists the domination principle among the targets left in prose without saying it is not statable. So the acceptance test does not test the one statement the definition was written for, and the consumer's use with `f = U^ν_α + c` is not covered.

It is statable: appended to a copy of the file, the following elaborates with `sorry` as its only warning.

```lean
theorem IsAlphaSuperharmonic.rieszPotential_le {α : ℝ} (hn : 2 ≤ n) (hα : 0 < α) (hα2 : α < 2)
    {μ : Measure 𝔼} [IsLocallyFiniteMeasure μ] {f : 𝔼 → ℝ≥0∞} (hf : IsAlphaSuperharmonic α f)
    (hfin : ∀ᵐ y ∂μ, rieszPot α μ y < ∞) (h : ∀ᵐ y ∂μ, rieszPot α μ y ≤ f y) (x : 𝔼) :
    rieszPot α μ x ≤ f x := by
  sorry
```

Add it (the README already uses this name for the item, line 532) and drop the domination principle from the docstring's list of unstated targets.

## R02 (P2) — The closure properties of §4.2 omit the hypothesis that the result is not identically `∞`

In the closure-properties item of §4.2 (lines 520–523), "increasing limits and `f ∗ μ`" are listed as α-superharmonic without condition. The definition two items above requires `f ≢ ∞`, and the constants `f_k = k` are α-superharmonic (the sweeping measure is a probability measure) and increase to `∞`; likewise `1 ∗ μ ≡ ∞` for an infinite `μ`. An implementer who states the item as written states something false. Add "provided the limit (respectively `f ∗ μ`) is not `≡ ∞`"; the integrability condition at infinity then follows from `(ε^{(r)}_α ∗ f)(x₀) ≤ f(x₀) < ∞`.

## R03 (P2) — A set of inner capacity zero need not be Lebesgue-null

The first item of §3.2 is about arbitrary sets `A` and ends "Sets of inner capacity zero are Lebesgue-null" (lines 400–401). For a Bernstein set `A ⊆ E` every compact subset is countable, so `C_α(K) = 0` for every compact `K ⊆ A` and `A` has inner capacity zero (also in the sense of `capacity (n − α) A`, since `Aᶜ` has full outer measure for every atomless measure charging `E`), while `A` has full outer Lebesgue measure. What the item's own equivalence gives is inner Lebesgue measure zero. Write "have inner Lebesgue measure zero; Lebesgue-measurable ones are null". The same words in §3.1 (line 341) are about compact `K` and are correct.

## C01 — `rieszMutualEnergy_self` holds by unfolding the two definitions

`rieszMutualEnergy α μ μ = energy (n − α) μ` closes with `simp [rieszMutualEnergy, energy, edist_eq_enorm_sub]` on a copy of the file, so as a target it asks an implementer for nothing. If it is kept as the sanity check that the mutual energy and the copied `energy` agree, say so in its docstring; otherwise the sentence in the Conventions already carries it.

## C02 — The README presents `TauCeti.energy`, `TauCeti.capacity` and their API as Tau Ceti's without saying they are not at the pin

The Conventions (lines 58–67), the Needs lines of §§3.1–3.2 and "From Tau Ceti" (lines 658–661) cite `TauCeti/MeasureTheory/Measure/RieszCapacity.lean` with `capacity_ne_zero_iff`, `capacity_eq_zero_iff`, `capacity_mono`, `energy_cond_le` and `capacity_eq_iSup_isCompact`. At the pinned Tau Ceti revision (`f98bd9c`) that file does not exist; it is on Tau Ceti's main branch, where the two definitions agree word for word with the copies in `Suggested.lean` and the five lemmas are present with the cited meaning. The module docstring of `Suggested.lean` says this; the README does not, so a reader checking the contract at the pin finds nothing. Add to the "From Tau Ceti" entry that the file is newer than the pin and that `Suggested.lean` therefore copies the two definitions.

## C03 — The Summary says the roadmap is built "following Landkof's *Foundations of Modern Potential Theory*", which the layers do not do

Line 4. The layers are the roadmap's own: by the page numbers of its own locators, Layer 1 draws on pp. 59–74, then 44–45, then 260–262 (the Kelvin transform, from Landkof's chapter on balayage), Layer 2 on pp. 79–90 and 353, Layer 3 on pp. 131–163 and the Appendix, and Layer 4 returns to pp. 66–71 and 112–129; the Fourier transform and the composition formula are proved by Gaussian subordination, not by Landkof's route. A roadmap does not describe itself as following a source; "with Landkof's … as its main source" says what is true. The title's "(after Landkof)" and the description's "after Landkof" are the same phrase.

## N01 — Backticked names that are declared nowhere, and Tau Ceti lemmas without their namespace

Five of the roadmap's own item names (the Fourier and square forms of the energy in §2.1, the capacitary inequality of §3.2, the minorant and domination principles of §4.2) are in code font but are neither declared nor named in the module docstring, so a reader cannot tell a proposed name from a declaration; write them as proposed names or declare them (R01 declares one). The Tau Ceti lemmas of C02 are written bare (`capacity_mono`), which reads as this roadmap's own; write `TauCeti.capacity_mono` and so on.

## N02 — "Lemmas 1.3 and 1.17" in the proof route of §2.2 (line 313): 1.17 is cited as a Theorem in the item above.

## Questions for the author

- §1.1's monotone-limits item is cited as "[L, Lemma 1.0], p. 63". Is the number right? Landkof could not be read, and a lemma numbered 1.0 between Theorem 1.3 (p. 62) and Theorem 1.5 (p. 66) looks unusual.
- §3.1 cites the variational characterization as "[L, Theorem 2.3], p. 138"; Dragnev–Orive–Saff–Wielonsky (arXiv:2104.03733, footnote 1) give p. 139 for the de la Vallée-Poussin form. Does the theorem run over both pages?
- Layer 4 assumes `n ≥ 2`, and Scope puts "the line `n = 1` for Layer 4" outside. For `n = 1` and `0 < α < 1` the kernel is convex off its pole and the first maximum principle holds by the same argument, and §3.1's ball item already covers `n = 1`. Does CoulombAndRieszGases need Layer 4 in dimension one? Not checked beyond its Needs lines.
- The proof route of §4.2 says Landkof, p. 401, writes "superharmonic" where the function is subharmonic. The mathematics in the README is right (the potential is subharmonic off the ball for `α < 2`); the claim about the printed page could not be checked.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `A(n, α)`, `c_{n,α}` | `n=3`, `α=1, 2`; general `α=2` | `A(3,1)=π⁻¹`, `A(3,2)=π`; `A(n,2)=π^{2−n/2}Γ(n/2−1)=4π²/((n−2)σ_{n−1})`; `A/(2π)^α = Γ((n−α)/2)/(2^α π^{n/2}Γ(α/2))` | agree with CapacityAndFinePotentialTheory §8.2 | none |
| §1.1 semicontinuity, descent, Theorem 1.5 | `δ₀`; atomic `μ` of the Check; `μ=0`; filter `⊥`; `M=∞` | `U(0)=∑2^{−k/2}<∞`, `U(x_k)=∞`; `|y−y₀| ≤ 2|y−x|` gives `2^{n−α}`; `μ=0`: `0 ≤ M` | true; Lean matches | none |
| §1.1 sphere potential Check | `n=3, α=3/2`; `n=5, α=3` | direct integral `2^{α−2}/(α−1)=√2`; formula `3/4`; `U(0)=1` both | agree | none |
| §1.2 Fourier transform (`integral_rpow_mul_eq_integral_fourier`) | Parseval with even kernel | `𝓕(|x|^{α−n}) = A⁻¹|ξ|^{−α}`; subordination constant `π^{s/2}/Γ(s/2)` | true | none |
| §1.2 composition (`integral_rpow_mul_rpow`) | `n=3, α=β=1` | `A(3,2)/A(3,1)² = π³`; `∫|x−y|⁻²|y|⁻²dy = π³/|x|` | true | none |
| §1.2 smooth potentials | `α=2` | `ψ̂ = A|ξ|^α f̂`; density `A(n,2)(−Δf)/(4π²) = −Δf/((n−2)σ_{n−1})` | true | none |
| §1.3 uniqueness | shell versus `δ₀` (`α=2`) | equal outside the ball, differ inside | a.e. hypothesis needed; true | none |
| §1.4 Kelvin transform | `ν=δ_y`; mass; double transform; `x₀` atom | `U^{ν*}(x*) = |x−x₀|^{n−α}U^ν(x)`; `ν*(E)=U^ν(x₀)`; `ν*(B(x₀,R))` finite by the tail condition; tail of `ν*` is `ν(B(x₀,1))` | true; Lean identity holds in `[0,∞]` | none |
| §2.1 energy principle | `δ_a−δ_b`; uniform on `[0,1]`, `n=1`; `μ₁=μ₂` | `rieszEnergyDiff = −2|a−b|^{α−n}` (junk `toReal ∞ = 0`); `I=2/(α(1+α))`; `0` | hypotheses needed and present; iff true both ways | none |
| §2.1 square form | `α/2+α/2=α<n` | constant `A(n,α/2)²/A(n,α)` from §1.2 | true | none |
| §2.2 Cartan (`exists_tendsto_rieszEnergyDiff`) | translates `μ_k` on `B(ke₁,1)` | `‖μ_k−μ_l‖² → 2I ≠ 0`, vague limit `0` | Check true; statement matches README | none |
| §2.2 incompleteness | `1<α<n` | sphere measures have finite energy iff `α>1` | true as restricted | none |
| §3.1 equilibrium (`IsRieszEquilibrium`, `existsUnique_…`) | `γ=Cλ`; point `K`; wrong model `γ=λ` | `I(γ)=C²W=C`; `C(K)<∞` since `W ≥ diam^{α−n}`; `λ` fails `measure_univ` unless `C=1` | structure determines `γ`; true | none |
| §3.1 Frostman | `γ=Cλ` | `U^γ=CU^λ`: `≥1` off inner capacity zero, `≤1` on support | true; Lean matches | none |
| §3.1 ball, `α<2` (`capacity_closedBall_of_lt_two`) | `y=0`; `n=1, α=1/2`; `n=3, α=1`; `α→2` | `κ=σ·½B(α/2,1−α/2)=π^{n/2+1}/(Γ(n/2)sin(πα/2))`; `4.44288`; mass `π^{n/2}R^{n−α}Γ(1−α/2)/Γ(1+(n−α)/2)`; `C=R²/2`; `R^{n−2}` | formula recomputed, agrees | none |
| §3.1 ball, `α≥2` Check | `α=2` | `√πΓ(n/2)/(Γ(n/2)Γ(½))=1` | agrees with §3.2 of the supplier | none |
| §3.2 null sets, capacitability | Bernstein set; `ℚⁿ`; `C(A)=∞` | inner capacity `0`, outer Lebesgue measure full; `C*(ℚⁿ)=0` by points `C*({x}) ≤ cr^{n−α}` | Lean statements (Borel) true; prose sentence false | R03 |
| §3.2 `rieszQE`, finiteness q.e. | `B=univ`; finite unions | `C*(univ)>0` so filter proper; `C*({U≥m}) ≤ ‖μ‖²/m² → 0` | true | none |
| §3.2 Check with §8.2 | `n=3, α=2`, ball | `c_{3,2}⁻¹·r = 4πr` | agree | none |
| §4.1 first maximum principle | `n=5, α=3` (fails); `n=3, α=3/2`; `U≡∞`; `μ=0` | `3/4` on sphere, `1` at `0`; `√2 ≥ 1`; `Δ|x|^{α−n}=(α−n)(α−2)|x|^{α−n−2}` | true for `α<2`; `α<n` follows from `2≤n` | none |
| §4.2 sweeping measure (`rieszSweep`, `rieszPotential_rieszSweep`) | mass; `n=3, α=1, r=1` | `σr^α∫=σπ/(2sin(πα/2))`, total `1`; `U(0)=4π·(π/4)/(2π²)=½` | agree | none |
| §4.2 `IsAlphaSuperharmonic` | constants `c`; `f_k=k↑∞` | constants satisfy all four fields; limit `≡∞` fails the second | definition sound; closure item incomplete | R02 |
| §4.2 domination, second maximum principle | `μ=λ_{B̄}`, `ν=Wδ₀`, `n=3, α=1` | `W=Γ(½)Γ(2)/Γ(3/2)=2 ≥ 1` | Check true; general form absent from Lean | R01 |
| `rieszMutualEnergy_self` | one-tactic probe | closes with `simp` | holds by unfolding | C01 |

Citations of other roadmaps:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | CapacityAndFinePotentialTheory §1.1 | yes | yes: `IsSuperharmonicOn`/`IsSubharmonicOn` (`n ≥ 2`, not `≡ ±∞` on components), minimum principle with the condition at infinity | covers `M − U` on `E ∖ supp μ` |
| §4.2 | CapacityAndFinePotentialTheory §1.1 | yes | yes | (A.2) on `{|y|>r}`, connected for `n ≥ 2` |
| §4.2 route, Scope | CapacityAndFinePotentialTheory §5.1 | yes | yes: domination principle, finite energy | comparison only |
| §§2.1–2.2 Checks | CapacityAndFinePotentialTheory §3.1 | yes | yes: `greenEnergy`, pre-Hilbert space | factor `(n−2)σ_{n−1}` |
| §§3.1–3.2 Checks | CapacityAndFinePotentialTheory §§3.2, 3.3 | yes | yes: ball Check, `outerGreenCapacity`, Choquet route | |
| §§1.2, 3.2 Checks | CapacityAndFinePotentialTheory §8.2 | yes | yes: `rieszKernel`, `c_{n,α}`, dual-form Check | |
| §2.1 Check, Scope | ProjectionsSlicesAndKakeya §1.1 | yes | yes: `capacity s`, energy `2/((1−s)(2−s))` | |
| §§1.3–1.4 Checks | NewtonianPotentialAndKelvinTransform Layer 1, §4.1 | yes | yes | |
| Scope | FractalGeometry §3.3 | yes | yes: energy and dimension | |

- Source locators checked against a text: 2 of 4 in Serfaty (Lemma 2.1, `Serfaty2024` line 1058, proved by Gaussian mollification, line 1084; Theorem 2.1, line 1237); of 83 in Landkof, 6 confirmed indirectly through `DOSW2021` (arXiv:2104.03733): Theorem 1.15 (line 1131), Theorem 1.29 and p. 115 (lines 552, 646), (1.6.11) p. 121 (line 1430), p. 163 with the ball density (lines 730–734, constant recomputed), p. 400 (line 1468), Chapter IV §5 (line 691).
- Library declarations opened at the pin: 14 Mathlib (all cited ones found, e.g. `exists_norm_eq_iInf_of_complete_convex` in `Analysis/InnerProductSpace/Projection/Minimal.lean`, `EuclideanGeometry.dist_inversion_inversion`, `MeasureTheory.Measure.support`); Tau Ceti `rieszPotential` (`MeasureTheory/Integral/RieszPotential/Basic.lean`), `IsChoquetCapacity`, `.of_compactSpace`, `.analyticSet_eq_biSup_isCompact`, Lusin, vague compactness, `LocallyFiniteMeasure`, `kelvinTransform` found; `RieszCapacity.lean` absent at the pin, present on Tau Ceti main (C02).
- Cross-roadmap citations resolved: 9 rows above, all found on main.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: succeeds, 24 `sorry` warnings and nothing else. Elaborated signatures of the 38 declarations compared with the README: no binder lost.
- One-tactic probes: `rieszMutualEnergy_self` closes (C01); `lowerSemicontinuous_rieszPotential` does not; the remaining statements are not of that shape.
- Automatic checks: the only failure is the list of backticked names (N01).
- Downstream use: energy principle for CoulombAndRieszGases, 4 clauses: locally finite `μᵢ` → Conventions; finite energy → `energy` copy; `I(μ₁−μ₂) ≥ 0` → §2.1, `rieszEnergyDiff_nonneg`; equality → `rieszEnergyDiff_eq_zero_iff`.
- Downstream use: capacity and equilibrium density of the ball, `α<2`, 3 clauses: `0<α<min(2,n)`, `n ≥ 1` → §3.1; density `∝ (R²−|x|²)^{−α/2}` → §3.1 (prose); value → `capacity_closedBall_of_lt_two`.
- Downstream use: domination principle, 4 clauses: `f` α-superharmonic → §4.2, `IsAlphaSuperharmonic`; `U^μ<∞` μ-a.e. → §4.2; `U^μ ≤ f` μ-a.e. ⇒ everywhere → §4.2, no Lean statement (R01); `U^ν+c` admissible → closure item of §4.2.

Overlap check: read CapacityAndFinePotentialTheory, NewtonianPotentialAndKelvinTransform, ProjectionsSlicesAndKakeya (main) and CoulombAndRieszGases (open, the consumer); `capacity s` is owned by ProjectionsSlicesAndKakeya §1.1 and cited; the case `α = 2` and `rieszKernel` are owned by CapacityAndFinePotentialTheory and compared in Checks only; the Kelvin transform of functions is NewtonianPotentialAndKelvinTransform's; the external-field problem is CoulombAndRieszGases's; the general-order kernel, energy, capacity and Robin-case principles have no other owner (AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, open, is logarithmic and planar). The other open pull request touching this folder is the consumer's and merges cleanly.

Source independence: 2 passages compared with 1 source (Serfaty), none shared; largest share Landkof, 83 of 87 locators, whose text and table of contents could not be read; contents compared only through the page numbers of the README's own locators, which are not in Landkof's order (C03): independent as far as that shows.

Research link: The energy principle, the ball's equilibrium measure and the domination principle are what Dragnev–Orive–Saff–Wielonsky (arXiv:2104.03733) and Serfaty, *Lectures on Coulomb and Riesz gases* (2024, Theorem 2.1) use for Riesz equilibrium problems with external fields; rests on the README's Downstream section and on both texts as read.

## Not verifiable

- Landkof, *Foundations of Modern Potential Theory*: the publisher's page is paywalled and no legal copy was found; 77 of its 83 locators (theorem numbers, pages, hypotheses) were not checked against the text, among them every locator of §§1.1–1.3, 2.2 and 3.2. The mathematics of those items was checked by computation, as in the table.
- The README's remark that Landkof, p. 401, has "superharmonic" for "subharmonic".
- Ownership against open pull requests was checked through the search over their heads, not by reading each.

## Source issues

- none

## For the human reviewers

- **Not tested.** Landkof (83 of 87 locators) could not be read: neither its wording nor its table of contents was compared with the README; only six locators were confirmed through arXiv:2104.03733.
- **Pin.** `TauCetiRoadmap/RieszPotentialTheory/Suggested.lean` lines 50–65 copy `energy` and `capacity` from a Tau Ceti file newer than the pinned revision; whether to bump the pin instead is yours to decide.
