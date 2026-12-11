# Review of RandomMatrices (pull request #5420 at 90c5486)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `d2ef351`. The change makes the complex Ginibre eigenvalue density of §5.4 explicit (exchangeable form, with its constant and an `n = 2` Check), adds to §9.4 a paragraph placing §§9.2–9.4 as the case `d = 1`, `s = 0` of CoulombAndRieszGases §1.2, and adds a downstream-consumer entry and a Tau Ceti contract line; I recomputed the normalising constant and the Check, checked each factor of the `V/2` dictionary against CoulombAndRieszGases at this head, opened `ginibreComplex` at the pin, and reran the automatic checks, the dependency check and the elaboration. There is no finding: the folder is accepted, with two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — §5.4 gives the Ginibre density a name in code font that is declared nowhere

In §5.4 (line 682) the new statement is labelled `ginibreComplex_eigenvalue_density`. Every other code-font name of this roadmap's own is a declaration of `TauCetiRoadmap/RandomMatrices/Suggested.lean`, so a reader looks for this one there; the file is unchanged by the pull request and has no declaration about Ginibre matrices, and the pinned Tau Ceti has `ginibreComplex` but no eigenvalue density (its `Probability/RandomMatrices/Ginibre/` holds the entry density `ginibreComplexPDF` only).

Either say in prose that this is a proposed name, or declare the statement. It is statable at the pins: the following elaborates against `TauCeti.Probability.RandomMatrices.Ginibre.Basic`, with `sorry` the only warning, reading the unordered eigenvalues as `M.charpoly.roots`, as §10.3 does:

```lean
theorem ginibreComplex_eigenvalue_density (n : ℕ) (G : Multiset ℂ → ℝ)
    (hG : Measurable fun z : Fin n → ℂ ↦ G (Finset.univ.val.map z))
    (hb : ∃ C : ℝ, ∀ s, |G s| ≤ C) :
    ∫ M, G M.charpoly.roots ∂(ginibreComplex n n) =
      ∫ z : Fin n → ℂ, G (Finset.univ.val.map z) *
        ((Real.pi ^ n * ∏ k ∈ Finset.range n, ((k + 1).factorial : ℝ))⁻¹ *
          Real.exp (-∑ i, ‖z i‖ ^ 2) * ∏ i, ∏ j ∈ Finset.Ioi i, ‖z i - z j‖ ^ 2) := by
  sorry
```

## C02 — The explicit Ginibre density carries no source locator

The sentence added to §5.4 (lines 681–685) now states a formula with a constant, `(π^n ∏_{k=1}^n k!)⁻¹`, and the neighbouring formulas of the section each have a locator (Weyl's formula: AGZ Proposition 4.1.6); this one has none, and AGZ does not treat the Ginibre ensemble. The formula is right (computed below), and it is stated in exactly this symmetric-test-function form, with the same constant and the same entry normalisation `exp(-tr JJ*)`, at (18.2.3) of Khoruzhenko–Sommers, *Non-Hermitian ensembles* (Chapter 18 of the Oxford Handbook of Random Matrix Theory; arXiv:0911.5645v1, `KS line 109`), which attributes it to Ginibre (1965). Adding that locator, and the entry to the References, would do.

## N01 — The new Tau Ceti contract line omits the namespace and file

Under "From Tau Ceti" (line 1454) the entry reads "Ginibre: `ginibreComplex`", while its neighbours give full names and files. The declaration is `TauCeti.Probability.ginibreComplex` in `TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean`.

## Previous findings

- The previous review (of an earlier pull request, at head 21b200d) raised no finding. Its format note, that the correction sheet cited in §9.4 carries no date, lies in text this change does not touch, and is not raised again.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 5.4 Ginibre density `ϕ_n`, as changed | `n = 0, 1, 2`, general `n` | By orthogonality of `z^k` under `e^{-|z|²}`: `∫ e^{-∑|z|²}|Δ|² = n! ∏_{k<n} π k! = π^n ∏_{k=1}^n k!`; `n = 0`: 1; `n = 1`: `π`; `n = 2`: `2π²` | mass 1 for every `n`; agrees with the `n = 1` Check | none |
| 5.4 entry normalisation `E|Mᵢⱼ|² = 1` | `ginibreComplex` at the pin | pushforward of a product of `properComplexGaussianScalar`; density `e^{-∑|Xᵢⱼ|²}/π^{mn}` (`ginibreComplexPDFReal`) | matches the weight `e^{-∑|zᵢ|²}`; variance `1/2` would give `e^{-2∑|zᵢ|²}` | none |
| 5.4 exchangeable form | symmetric `F`; `n = 2` | `E F(λ) = ∫ F ϕ_n` needs only the unordered spectrum; with a uniform random labelling the labelled law is the symmetric density `ϕ_n` | the two readings agree | none |
| 5.4 Check, `n = 2` | direct | `π² E|z₁ - z₂|² = π²(1 + 1) = 2π² = π²·1!·2!` | true; distinguishes `∏_{k=1}^n k!` from `∏_{k<n} k!` (which gives `π²`) | none |
| 9.4 paragraph: energy | potential `W = V/2`, `g = -log` | `½∬g + ∫W = -½∬log|x-y| + ½∫V = E_V/2` | true | none |
| 9.4 paragraph: constants | `V = x²/2` | `h^μ + V/2 = c` gives `V - 2∫log = 2c`; Gaussian: `C = 1`, CoulombAndRieszGases Check `c = ½` | `C = 2c` true | none |
| 9.4 paragraph: hypotheses cover the use | §9.2's growth condition | `liminf V/log|x| > 2β'/β ≥ 2` gives `-log|x| + V/2 → ∞` (A2); continuity gives (A1); finite `V` gives (A3) | §9.2's potentials are admissible in §1.2 there | none |
| 9.4 paragraph: zero capacity = polar | measurable `A ⊂ ℝ`; a point; `[-2,2]` | AGZ: `γ(A) = 0` iff every probability measure on `A` has energy `+∞`; by inner regularity, iff every one on a compact subset has (`IsGasPolar 0 A`); point: both hold; interval: neither | agree on measurable sets | none |
| Downstream entry: agreement with §9.3 | `β`, `V = x²/2` | speed `βN²`, rate `E - min E` there; at speed `N²`: `β(E_V/2 - 3/8) = (β/2)(E_V - 3/4)` | equals §9.3's rate | none |
| 10.3 (affected: needs §5.4, "check against §5.4") | `n = 1` | `ϕ_1 = π⁻¹e^{-|z|²}`, the Example of Layer 10 | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.4 | RepresentationTheory/CompactGroups | yes, on main | yes (Haar measure on `U(n)`; untouched citation) | the change adds no new need |
| 9.4 | CoulombAndRieszGases §1.2 | yes, in this pull request | yes: owns the external-field problem for `-2 < s < d`; Frostman constant, `IsGasPolar` | a comparison, not a need ("Nothing here depends on it") |
| Downstream consumers | CoulombAndRieszGases §2.2 | yes, in this pull request | yes: names the bridge `gasMeasure_eq_ginibreEigenvalueLaw`, needs RandomMatrices §5.4, Checks against §§9.3, 10.3 (§9.4 in its §1.2) | consumer entry |

- Source locators checked against the text: 2 (AGZ's definition of capacity before Lemma 2.6.2, `AGZ line 3618`; Khoruzhenko–Sommers (18.2.3), `KS line 109`, for C02). The change itself adds no locator.
- Seeded sample: of the fifteen sampled sections only §5.4 is changed; its one existing locator (AGZ Proposition 4.1.6) is in untouched text and was checked in earlier reviews.
- Library declarations opened at the pin: `TauCeti.Probability.ginibreComplex` and the module docstring (`TauCeti/Probability/RandomMatrices/Ginibre/Basic.lean`), `ginibreComplexPDFReal` (`.../Ginibre/Density.lean`); no eigenvalue density of a Ginibre matrix in the pinned Mathlib or Tau Ceti.
- Cross-roadmap: no other roadmap, on main or open, states the Ginibre eigenvalue density; LargeDeviations and the open AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials cite §§9.2–9.5 as before, and no cited id changes.
- README at the merge base against the head: 11 layers, none removed, retitled or added; no item removed; one sentence of §5.4 made precise, nothing deleted from it.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RandomMatrices/Suggested.lean`: exit 0, 18 `declaration uses sorry` warnings and nothing else; the file is unchanged, so the signatures were not compared again.
- Pull request text: the title and the RandomMatrices bullet of the description agree with the head (§5.4 exchangeable density, the §9.4 paragraph, the downstream entry; §9.3 stays the owner); the only changes outside the folder are in the pull request's own seven other folders.

Overlap check: read FreeProbability, DysonBrownianMotion, MatrixSpectralStatistics; nothing shared with the changed passages. With CoulombAndRieszGases (same pull request): RandomMatrices owns the Ginibre eigenvalue density (§5.4) and the one-dimensional logarithmic problem in the matrix normalisation (§§9.2–9.4, its record on main); CoulombAndRieszGases owns the general external-field problem and cites these.

Source independence: changed passages only; 3 passages compared with 2 sources (AGZ, Khoruzhenko–Sommers), none shared beyond the formula itself; largest share AGZ, about 47 of the README's locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 4–10 state the semicircle, Marchenko–Pastur, Tracy–Widom, large-deviation and circular laws as in Anderson–Guionnet–Zeitouni (2010), Bai (1999), Rudelson–Vershynin (2008) and Tao–Vu (2008, 2010); the changed §5.4 density is Ginibre's (1965), used by Serfaty's Coulomb-gas theory. Rests on the README's sources and the two texts read.

## Not verifiable

- Ginibre (1965), the original source of the density: not opened (J. Math. Phys., no open copy looked for); the formula was computed and read in Khoruzhenko–Sommers instead.

## Source issues

- none

## For the human reviewers

- none
