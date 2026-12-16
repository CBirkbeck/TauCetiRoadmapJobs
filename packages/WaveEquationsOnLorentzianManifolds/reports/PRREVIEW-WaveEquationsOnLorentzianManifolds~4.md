# Review of WaveEquationsOnLorentzianManifolds (pull request #6692 at 7c26380)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `36dba3e`. Accepted with no findings: in the added §10.4 (Maxwell's equations without global hyperbolicity), conservation, the trace `(1 − N/4)F_{αβ}F^{αβ}`, dominant energy in every dimension `N ≥ 2`, `T(X, X) = ½(|E|² + |B|²)`, the divergence `−F_{να}j^α` and both Checks were recomputed and hold, and the section covers what EinsteinEvolutionAndBlackHolesDictionary §1.2 uses without being stated in any other roadmap or pinned library. Four small corrections and one format note are not blocking: two on this change (the description, the consumers list) and three repeating unrepaired remarks of an earlier review on untouched text. For the human reviewers: §10.4's only locator, in Hawking and Ellis, could not be read.

## C01 — The description does not say which section it adds to this roadmap

A reviewer of this folder has to diff it to find the one added unit. The description says "new sections at the end of a layer", but the change adds a single section. Something like this would be right: "Supplier addition: WaveEquationsOnLorentzianManifolds §10.4, Maxwell's equations without global hyperbolicity, at the end of Layer 10; nothing else in that folder changes."

## C02 — The consumers list does not name the roadmap that §10.4 was written for

Downstream consumers (lines 1491–1506) names no roadmap. Its Einstein-equations bullet lists Layers 5–7 and 11, but not Layer 10. Yet EinsteinEvolutionAndBlackHolesDictionary §1.2 now uses §1.3, §10.2 and §10.4, and its Layer 5 uses §§11.1–11.3. One sentence appended at the end of that bullet (line 1501) would record it, for example: "EinsteinEvolutionAndBlackHolesDictionary uses §1.3, §§10.2 and 10.4 for the Einstein–Maxwell system, and §§11.1–11.3."

## C03 — Untouched text: README §3.3 (line 483) and §6.3 (line 791), two locators name an input of the route rather than the statement

This repeats an earlier review's remark, still unrepaired on `main`. §3.3 attributes the partial-sum identity `P(Σ_{k≤K}V^kR(2 + 2k)) = δ_p + (PV^K_p)R(2K + 2, p)` to Bär, Ginoux and Pfäffle, Lemmas 1.5.5–1.5.6. Those lemmas are the `P`-compatible connection and the product rule `P(fs) = fPs − 2∇_{grad f}s + (□f)s`. The formal series is their Definition 2.2.1, and the identity is their equation (2.13) in §2.4, with `N − 1` for `K`. Likewise the Uniqueness item of §6.3 is their Corollary 3.2.4, while Lemma 3.2.2 is the local formula it comes from. Adding Definition 2.2.1 and (2.13) to §3.3, and Corollary 3.2.4 to §6.3, is enough.

## C04 — Untouched text: README §12.1 (line 1394), Sbierski's theorem numbers stand at the construction, not at the sections that state them

This repeats an earlier review's remark, still unrepaired on `main`. Of the four theorems cited at §12.1, only Theorem 2.1 is the construction. Theorems 2.36 and 2.44 are the energy limit `−g(N, γ̇)` of §12.2. Theorem 2.50, with its companion Theorem 2.48, is the obstruction of §12.3. Yet §§12.2–12.3 cite the paper with no number. Moving 2.36 and 2.44 to §12.2, and 2.48 and 2.50 to §12.3, fixes it.

## N01 — Untouched text: README opening paragraph (line 48) or References, Bär, Ginoux and Pfäffle's `n` is the spacetime dimension

This repeats an earlier review's note. Their Lemma 1.2.2 reads `Re α > n` and `α(α − n + 2)` where the README has `Re α > n − 1` and `α(α − n + 1)`. One clause where the arXiv numbering is announced would save a reader the comparison.

## Questions for the author

- §10.4 cites Hawking and Ellis, Chapter 4, for all four items. Their book works in four dimensions with a `1/4π` normalisation, and Chapter 4 is where the energy conditions are treated. Is that chapter meant to support the trace and divergence identities as well, and the general-`N` statements? Or does the route carry `N ≠ 4`? No legal copy of the book could be read to check.

<details><summary>What was checked</summary>

- The previous review of this folder accepted with no findings. Its three remarks are on untouched text, and `main` still carries them unrepaired: C01 there (§3.3, §6.3) is C03 here, C02 there (§12.1) is C04 here, and N01 there is N01 here. Each was rechecked against the arXiv texts.
- The automatic checks ran on this head. The dependency check reports 0 problems. `Suggested.lean`, which the change leaves alone, elaborates with 20 `sorry` warnings and nothing else. The two remaining flags are false positives (below).
- The seeded sample lies entirely in untouched sections the change does not affect (§§2.1, 2.3, 4.1, 4.3, 5.3, 6.1, 7.2, 8.2, 8.3, 9.2, 10.3, 11.1–11.3, 12.1). Of them, §12.1's locators were rechecked for C04.
- Not verifiable: Hawking and Ellis, Chapter 4, has no legal open copy.

Automatic checks set aside as false positives: the section comment "Contracts consumed from Tau Ceti and Mathlib" in the Lean file was counted as a section with no declaration, but it heads the `#check` lines that pin library declarations. The three files of EinsteinEvolutionAndBlackHolesDictionary were counted as changes outside the folder, but that folder is the new roadmap this pull request adds.

</details>

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §10.4 sign of `δ` on 2-forms | pairing `½F_{μν}G^{μν}`, `F = dA` | `⟨dA, F⟩ = ∇_μA_νF^{μν}`, so after integrating by parts `(δF)_ν = −∇^μF_{μν}` | agrees with §1.3 and the Layer 10 opening | none |
| §10.4 Conservation | any `F` | `δj = δδF`, and `δδ = 0` as the formal adjoint of `dd = 0` | holds with no global hyperbolicity | none |
| §10.4 Trace | `F = dt ∧ dx` on `ℝ^{1,1}`, `ℝ^{1,2}`, `ℝ^{1,3}` | `F² = −2`; formula gives `−1, −½, 0`; directly for `N = 2`, `T = −½f²g`, so the trace is `−1` | agree; trace-free iff `N = 4` or `F² = 0` | none |
| §10.4 Dominant energy | `N = 2`; general `N` with `X = e₀` | `N = 2`: `T(X, Y) = −½f²g(X, Y) ≥ 0`. General: `T₀₀ = ½(|E|² + |B|²)`, `|T₀ᵢ| = |F_{sp}E| ≤ |B||E| ≤ T₀₀` (spectral norm ≤ `|B|`) | holds in every `N ≥ 2` | none |
| §10.4 `T(X, X)` | Minkowski `ℝ^{1,3}`, `|E| = 2`, `|B| = 3` | `F² = −2|E|² + 2|B|²`; `T₀₀ = ½(4 + 9) = 13/2` | matches §10.2's Check and LocalVariationalFieldTheory §6.1 | none |
| §10.4 Divergence | general | `∇^μ(F_{μα}F_ν{}^α) = −F_{να}j^α + F^{μα}∇_μF_{να}`; Bianchi gives `¼∇_νF²`; trace term gives `−¼∇_νF²` | `∇^μT_{μν} = −F_{να}j^α` | none |
| §10.4 Check 1 | `ℝ^{1,2}`, `ℝ^{1,3}`, `F = dt ∧ dx` | `(1 − ¾)(−2) = −½`; `(1 − 1)(−2) = 0` | true; separates `N = 3` from `N = 4` | none |
| §10.4 Check 2, the diamond | `p = (−2, ε, 0, 0)`, `q = (2, ε, 0, 0)`, `0 < ε < 2` | `(0, δ, 0, 0)` for `0 < δ < ε` is reached by straight timelike segments on the `x > 0` axis (`|Δx| < 2 = Δt`); the limit is the origin, outside `M` | diamond not compact, so not globally hyperbolic | none |
| §10.4 Check 2, Coulomb | `F = (q/r²)dt ∧ dr` | `dF = 0`; `g⁻¹(dt∧dr, dt∧dr) = −1` gives `⋆F = −q sinθ dθ∧dφ`, closed; `T_tt = q²/r⁴ − ½q²/r⁴ = q²/(2r⁴)` | true; `j = 0`, trace `0` | none |
| §10.4 against the consumer | EinsteinEvolutionAndBlackHolesDictionary §1.2: `N ≥ 3`, `δF = 0`, not globally hyperbolic | it uses: trace `(1 − N/4)F²`, divergence-free when `j = 0` | §10.4's hypotheses (`N ≥ 2`, any spacetime) cover the use | none |
| §10.4 against Scope (Excluded, line 1577) | non-globally-hyperbolic waves "beyond the local theory" | §10.4 is pointwise and local and asserts no solution theory, like Layer 5 | no contradiction | none |
| §3.3, §6.3 locators | Bär–Ginoux–Pfäffle arXiv:0806.1036v1 | Lemmas 1.5.5/1.5.6 at lines 1575/1634 (connection, product rule); Def. 2.2.1 line 1771; (2.13) line 2141, in §2.4; Cor. 3.2.4 line 3379 | identity is (2.13); uniqueness is Cor. 3.2.4 | C03 |
| §12.1 locators | Sbierski arXiv:1311.2477v2 | Theorem 2.36 line 918, 2.44 line 1068 (energy limit); 2.48 line 1100, 2.50 line 1120 (obstruction) | belong to §§12.2–12.3 | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.4 | LorentzianGeometry §1.1 | yes (main) | yes | Lorentzian forms, causal characters |
| §10.4 | LorentzianGeometry §1.2 | yes (main) | yes | (c) `b` positive definite on `v^⊥`; (d) `b(v, w) ≤ 0` for causal `v, w` in one closed cone: the decomposition the dominant-energy route uses |
| EinsteinEvolutionAndBlackHolesDictionary §1.2 (context) | WaveEquationsOnLorentzianManifolds §10.4 | yes (this head) | yes | Maxwell's equations without current on non-globally-hyperbolic spacetimes; divergence-free stress |
| its supplier contracts (context) | WaveEquationsOnLorentzianManifolds §10.4 | yes (this head) | yes | the contract line restates §10.4's four items exactly |

- Record: the head keeps all 12 layers and every unit of the merge-base README line for line (39 insertions, 0 deletions). §10.4 is the next free id after §10.3, and no old text names 10.4.
- Duplication by object: LocalVariationalFieldTheory §6.1 has only the flat Hilbert tensor with `T^{00} ≥ 0`. EinsteinConstraintEquations §11.3 has data on a hypersurface. GeometricWaveEquations and RelativisticQuantumFieldTheory §1.4 work on flat space. None states the trace, dominant energy or divergence on a general spacetime. The consumer's `maxwellStress` is a pointwise carrier for its own theorems and states none of §10.4.
- Pinned libraries: no Maxwell tensor or Lorentzian codifferential in Mathlib or Tau Ceti. Tau Ceti's `Orientation.codifferential` (`TauCeti/Analysis/Distribution/TestFunction/Codifferential.lean`) is Euclidean.
- Source locators checked against the text: 10 (6 in Bär–Ginoux–Pfäffle, 4 in Sbierski). §10.4's one locator, Hawking and Ellis Chapter 4, is not readable.
- Cross-roadmap citations resolved: 2 from §10.4 on main, and 3 citations of §10.4 by the consumer at this head.
- Dependency check: `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` is unchanged; `lake env lean` gives 20 `sorry` warnings and no error. The change adds no declaration and no headline. Layer 10 carries no signatures, and §10.4 follows that.
- Pull-request text read against this head: C01. No section removed or renumbered, no headline removed, no supplier added or dropped.

Overlap check: read LorentzianGeometry, EinsteinConstraintEquations, CompressibleEulerEquationsPartII, CompressibleEulerEquations, SemiRiemannianFoundations, GeometricWaveEquations and LocalVariationalFieldTheory §6.1. Nothing is shared with §10.4. The Maxwell tensor's identities on general spacetimes are owned here (§§10.2, 10.4) and cited by EinsteinEvolutionAndBlackHolesDictionary.

Source independence: changed passages only. 4 passages of §10.4 were compared with 3 sources: the definition sentence and the conservation step against Bär–Ginoux–Pfäffle Example 4.3.2 (lines 5297–5339), and the route against Pfenning §II and Sanders–Dappiaggi–Hack, neither of which has the stress tensor. Nothing is shared beyond formulas. §10.4's only locator, Hawking and Ellis Chapter 4, could not be read. The largest share is Bär–Ginoux–Pfäffle's, 14 of 66 locators. No layer was added, removed or reordered, so the earlier contents comparison stands: independent.

Research link: Layer 10 gives the Maxwell theory of Pfenning (2009) and Sanders, Dappiaggi and Hack (2014). §10.4 extends its stress-tensor identities (Hawking and Ellis 1973) to non-globally-hyperbolic spacetimes of any dimension, for the Einstein–Maxwell black-hole problems of Angelopoulos–Kehle–Unger and Hintz cited by EinsteinEvolutionAndBlackHolesDictionary. Based on the README and the consumer README.

## Not verifiable

- Hawking and Ellis (1973), Chapter 4, the only locator of §10.4: no legal open copy, as in earlier reviews.

Automatic checks set aside as false positives: the section comment "Contracts consumed from Tau Ceti and Mathlib" in the Lean file was counted as a section with no declaration, but it heads the `#check` lines that pin library declarations. The three files of EinsteinEvolutionAndBlackHolesDictionary were counted as changes outside the folder, but that folder is the new roadmap this pull request adds.

## Source issues

- none

## For the human reviewers

- **Not tested.** §10.4's only locator, Hawking and Ellis (1973), Chapter 4, has no legal open copy, so its wording and its support for the general-`N` statements were not compared with the source. The identities were checked by computation instead (Verified sound).
