# Review of HopfieldModelThermodynamics (pull request #3007 at ff40931)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review is one added passage of the scope section, on prior formalizations (M. Cipollina's SpinGlass, HopfieldNet2, MCMC), and every claim it makes about those repositories was checked at the commits it names and holds; no statement, layer, supplier or Lean declaration changed. There are three small corrections (two correspondences in the 1.1 bullet stated without their qualifier; one backticked name that denotes two different energies; the description does not mention the new passage) and two format notes, none blocking. Three facts are recorded for the human reviewers.

## C01 — Two correspondences in the 1.1 bullet of *Prior formalization* hold only with a qualifier the bullet omits

A reader who wants to reuse the SpinGlass theorems for 1.1 is told the match is closer than it is. In the bullet for 1.1 (README lines 588–597):

- "summed over `σ` this is the total weight of the first clause". Summing `exp(−H(σ)) = ∫ exp(√(βN)⟪m(σ), z⟫) dγ(z)` over `σ` gives `hopfieldPartition ξ β`, because `γ` is a probability measure; the first clause of 1.1 is `∫ gaussBinaryWeight = (2π)^{P/2} hopfieldPartition ξ β`, with Lebesgue measure. The two differ by the factor `(2π)^{P/2}`. For `N = 2`, `P = 1`, `ξ = (1, 1)`, `β = 1`: the sum is `2e + 2 ≈ 7.437`, the total weight `√(2π)(2e + 2) ≈ 18.64` (the value the Example of Layer 1 gives).
- "Up to the scaling `z ↦ √(βN) z`, that convolution is the hidden marginal of the fourth clause". The cited theorem is stated for the energy with field `hopfieldEnergyWithField β h Ξ k0`; the fourth clause has no field, so the identification holds at `h = 0` only (and needs `β > 0`, `N ≥ 1` for the scaling to be invertible). The next bullet does say "At `h = 0`".

The smallest change: "summed over `σ` this is the total weight of the first clause divided by `(2π)^{P/2}`", and "At `h = 0` and for `β > 0`, up to the scaling …".

## C02 — In the lead paragraph of *Prior formalization*, `hopfieldEnergy` in code font is SpinGlass's energy, not the declaration of that name in this roadmap

A backticked name of this roadmap's own is read as the declaration of `Suggested.lean`, and this roadmap declares `hopfieldEnergy` (copied from HopfieldNetworks 1.1). The sentence "the energy `hopfieldEnergy` has Gibbs weight `exp((βN/2)‖m(σ)‖²)`" (README line 583) is true of SpinGlass's `hopfieldEnergy N M β Ξ = −(βN/2)‖m(σ)‖²` (`SpinGlass/Hopfield.lean:140` at dc1d382) and false of this roadmap's: by the Conventions, `hopfieldEnergy (hebb ξ) 0 x = PN/2 − ½ Σ_μ (Σ_i ξ^μ_i σ_i)²`, with no `β` and no `1/N`, and its Gibbs weight is taken at `β/N`. The same sentence uses `Z` for SpinGlass's partition function. Writing "its energy (also called hopfieldEnergy there, with `β` and `N` inside: `−(βN/2)‖m(σ)‖²`)" without code font, as the other SpinGlass names in the passage are written, removes the ambiguity.

## C03 — The pull request's description does not mention the *Prior formalization* passage

The description's **Prior work** section ends "No outside formalisation was used", which remains true (the README says nothing was taken), but a reader of the description does not learn that the README now records that the Hubbard–Stratonovich identity of 1.1 and ingredients of the routes of 2.1 and 2.2 are proved in SpinGlass, in Talagrand's normalisation. One sentence there would do: "The README's scope section records prior formalization: SpinGlass (M. Cipollina) proves the identity of 1.1 and ingredients of 2.1–2.2 in Talagrand's normalisation; HopfieldNet2 and MCMC prove convergence of the samplers without mixing-time bounds."

## N01 — Two phrases of the new passage are time-bound

"The author states that the Hopfield material is being formalized there" (line 614) cannot be checked in the repository (its README and `SpinGlass/Talagrand/MainResults.lean:2049` list the localization theorems among what is not yet done, which the previous sentence already says) and will date; it would be dropped or replaced by the commit-pinned fact. The facts pinned to a commit are fine as they stand.

## N02 — Talagrand's book is cited by locator (Vol. I §4.2–4.3, Lemma 4.2.1, Theorem 4.3.2; Vol. II Theorem 10.3.1) but has no entry under References

An entry (M. Talagrand, *Mean Field Models for Spin Glasses*, Vols. I–II, Springer, 2011), marked as cited through the repository's own locators, would let a reader find it.

## Previous findings

- R01 — repaired: stands as at af6708e ("if `P ≥ 1`, the columns … are independent and uniform … For `P = 0` the partition function is `2^N`"); the change does not touch it.
- C01 — repaired: stands as at af6708e ("with the Hamming metric on Mathlib's type synonym `Hamming`"); untouched.

(The previous report, of af6708e, raised nothing new; these are the two points it accounted for.)

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `gaussBinaryLaw_hubbardStratonovich`, first clause, against SpinGlass `hubbardStratonovich_hopfield` (cited by the change) | `N=2, P=1, ξ=(1,1), β=1`; general `c=βN ≥ 0` | `∫exp(√c m·z)dγ = exp(c‖m‖²/2)`; `Σ_σ = 2e+2 = 7.437 = hopfieldPartition`; total weight `√(2π)·7.437 = 18.64` | identity matches; factor `(2π)^{P/2}` unstated: C01 |
| 1.1 fourth clause against SpinGlass ψ-density theorem (Talagrand Lemma 4.2.1) | completing the square; `h=0` and `h≠0`; constant pattern | density of `m+g` ∝ `exp(−βN‖z‖²/2) Π_i 2cosh(β η_i·z + h η_{i,k0})`; equals `exp ψ` iff `η_{i,k0}=1`; `√(βN)(m+g) = hiddenMean + G` at `h=0` | true with `IsConstantPattern`, as stated; hidden-marginal match only at `h=0`: C01 |
| 2.1 `pressureFunctional`: "`ψ(m)/N = Φ_{ν_N}(m) − log 2` at `h = 0`" | `N=2, ξ=(1,1), β=1, m=0.5` | `ψ = −0.25 + 2·0.12011 = −0.00977`, `ψ/N = −0.00489`; `Φ − log 2 = 0.12011 − 0.125 = −0.00489` | true |
| 2.2: critical point on the `k₀` axis solves `m = tanh(βm + h)` | derivative along `e_{k0}`, constant pattern | `∂ψ = −Nβm + Nβ tanh(βm+h)`; zero iff `m = tanh(βm+h)` when `β ≠ 0`, `N ≠ 0` (the hypotheses of the cited lemma) | true |
| Lead paragraph: "energy `hopfieldEnergy` has Gibbs weight `exp((βN/2)‖m‖²)` … `Z` is `hopfieldPartition` here" | SpinGlass def at `Hopfield.lean:140`, `Defs.lean:216`; this roadmap's `hopfieldEnergy` | SpinGlass: `H = −(βN/2)‖m‖²`, `Z = Σ exp(−H)` = `hopfieldPartition`; this roadmap's: `PN/2 − ½Σ_μ(Σ_i ξσ)²` | true of SpinGlass's object; name ambiguous: C02 |

The rows for the untouched statements stand as in the previous review, of `af6708e`.

- Changed passage reviewed: 1 (55 added lines of the scope section, README only); `Suggested.lean` unchanged, so no elaborated signature changed.
- Outside declarations opened at the commits the README names: SpinGlass at dc1d382 (the head of its main branch; `lean-toolchain` v4.34.0-rc2; Apache licence file): all 14 named declarations exist (`SpinGlass/Hopfield.lean:129, 171, 241, 337, 464, 570`; `Hopfield/Psi.lean:326`; `HopfieldPsiDeriv.lean:353, 431, 441, 602, 708, 737`; `HopfieldFixedPoint.lean:80`), statements read and agree with the README's descriptions; no `sorry`, `admit` or `axiom` in any `.lean` file; root module imports the five files (lines 34–38); `Talagrand/MainResults.lean:1337, 2049` as described; `HopfieldLocalizationLumps` at `SpinGlass/HopfieldLocalization.lean:97` of c001b46 (branch `Refactor`), a `Prop` on the annealed overlap law under a pattern measure.
- HopfieldNet2 at 2be5b57: `NeuralNetwork/NeuralNetwork/Ergodicity.lean:1147` and `ErgodicityR.lean:321` exist and say what the README says; MCMC at 581afc0: Dobrushin coefficient in `MCMC/Finite/TotalVariation.lean:132–639`; no mixing-time declaration found in either.
- Cross-roadmap citations flagged by the tools: 2 (LargeDeviations `LargeDeviationPrinciple.exists_pos_eventually_log_le`, `Suggested.lean:118`; `LargeDeviationPrinciple.tilted`, `Suggested.lean:232`, in `namespace TauCetiRoadmap.LargeDeviations`); both exist on main. Untouched by the change.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else.
- Pull request text read against this head: one omission (C03); no sentence contradicted.
- The seeded sample does not fall in the changed passage, which cites 1.1, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2 by number only; those citations resolve.

Overlap check: read CurieWeissModel, GlauberDynamicsOfTheIsingModel, HopfieldNetworks, LargeDeviations, RestrictedBoltzmannMachines; the one-pattern model is owned by CurieWeissModel (cited through the gauge, not restated); fast mixing on graphs is owned by GlauberDynamicsOfTheIsingModel 3.1 (4.2 here is the real-coupling generalisation and recovers it as a Check); Gaussian hidden units are outside RestrictedBoltzmannMachines' scope and owned here; nothing else shared. The change touches none of these objects.

Source independence: changed passages only; 6 passages compared with 3 sources (the docstrings and index of SpinGlass, HopfieldNet2, MCMC), none shared beyond formulas and declaration names; largest share BovierGayrard, 6 of 12 locator groups; arrangement not compared again, since the diff adds, removes and reorders no layer. Talagrand's book could not be read: its locators are the repository's.

Research link: Layers 1–3 give, for a fixed number of patterns and deterministic column laws, the free energy and overlap large deviations that Bovier–Gayrard (1996) treat for random patterns; Layer 4 extends Levin–Peres (2017) Theorems 15.1 and 15.4 from graphs to Hebbian couplings. Rests on the README's citations and the three texts read.

## Not verifiable

- Talagrand, *Mean Field Models for Spin Glasses*, Vol. I §4.2–4.3, Lemma 4.2.1, (4.34), Theorem 4.3.2; Vol. II Theorem 10.3.1: the book is behind a paywall; the locators were checked only against the SpinGlass repository's docstrings and index, which give the same ones.
- "The author states that the Hopfield material is being formalized there": no such statement found in the repository at dc1d382 (N01).
- That HopfieldNet2 is a fork of M. Karatarakis's HopfieldNet: only the commit authorship (M. Cipollina and M. Karatarakis) was read.

## Source issues

- none

## For the human reviewers

- **Scope.** By the description's own account, the routes of 2.1, 2.2, 3.1, 3.2, 4.1 (for `P ≥ 2`) and 4.2 (real couplings) are the author's proofs, not found in the cited sources in this form; the first review rechecked each by hand and numerically.
- **Licence.** LPW was read from the copy on David Levin's own page (pages.uoregon.edu), an author's page; the README cites it as "the edition made available by the authors".
- **Licence.** The README now names three outside Lean repositories (SpinGlass and MCMC, Apache-2.0; HopfieldNet2, licence file not opened) and says nothing was taken. `Suggested.lean` predates the passage and is unchanged; only the name `hopfieldEnergy` coincides, with a different signature.
