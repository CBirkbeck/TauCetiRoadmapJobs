# Review of WaveEquationsOnLorentzianManifolds (pull request #6692 at 7c26380)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `36dba3e`. Accepted with no findings: the added §10.4 (Maxwell's equations without global hyperbolicity) was recomputed item by item, namely conservation, the trace `(1 − N/4)F_{αβ}F^{αβ}`, dominant energy for every `N ≥ 2`, `T(X, X) = ½(|E|² + |B|²)`, the divergence `−F_{να}j^α` and both Checks; all hold, the section states what EinsteinEvolutionAndBlackHolesDictionary §1.2 uses, and no other roadmap or pinned library states it. Three small corrections and two format notes are not blocking: one correction and one note on this change (the consumers list, the layer's Dependencies), the others repeating earlier remarks on untouched text. For the human reviewers: §10.4's only source, Hawking and Ellis, could not be read.

## C01 — The consumers list does not name the roadmap that §10.4 was written for

A reader of Downstream consumers (lines 1491–1506) cannot tell that a roadmap now cites Layer 10's stress-tensor identities: the bullet on the Einstein equations lists Layer 5, Layers 6–7 and Layer 11, not Layer 10. EinsteinEvolutionAndBlackHolesDictionary §1.2 cites §1.3, §10.2 and §10.4 in its *Needs* line, and its §5.4 cites §§11.1–11.3. A sentence appended to that bullet (line 1501) would record it, for example: "EinsteinEvolutionAndBlackHolesDictionary uses §1.3, §§10.2 and 10.4 for the Einstein–Maxwell system, and §§11.1–11.3."

## C02 — Untouched text: README §3.3 (line 483) and §6.3 (line 789), two locators name an input of the route rather than the statement

Repeated from the earlier reviews; `main` still carries it. §3.3 cites Bär, Ginoux and Pfäffle, Lemmas 1.5.5–1.5.6, for the partial-sum identity `P(Σ_{k≤K}V^kR(2 + 2k)) = δ_p + (PV^K_p)R(2K + 2, p)`. Lemma 1.5.5 is the decomposition `P = □^∇ + B` with its unique connection and Lemma 1.5.6 the product rule `P(fs) = fPs − 2∇_{grad f}s + (□f)s`; the identity is their equation (2.13), with `N − 1` for `K`. In §6.3 the Uniqueness item is their Corollary 3.2.4; Lemma 3.2.2 is the local representation formula on a causal domain that it rests on. Adding (2.13) to §3.3 and Corollary 3.2.4 to §6.3 is enough.

## C03 — Untouched text: README §12.1 (line 1394), Sbierski's theorem numbers stand at the construction, not at the sections that state them

Repeated from the earlier reviews; `main` still carries it. Of the four theorems cited at §12.1 only Theorem 2.1 is the construction. Theorems 2.36 and 2.44 give the energy of the beam, `−g(N, γ̇)` along the geodesic, which is §12.2; Theorem 2.50, with Theorem 2.48, is the obstruction of §12.3. §§12.2 and 12.3 (lines 1431 and 1457) cite the paper with no number. Moving 2.36 and 2.44 to §12.2, and 2.48 and 2.50 to §12.3, fixes it.

## N01 — Layer 10's Dependencies and the LorentzianGeometry contract do not record §10.4's direct use of LorentzianGeometry §§1.1–1.2

§10.4's *Needs* line cites LorentzianGeometry §§1.1–1.2, but the layer's Dependencies (line 1273) names only §7.3 of that roadmap, and the contract line for §§1.1–1.3 says "consumed in §§1.1, 2.1, 5.1". A clause at the end of each ("§§1.1–1.2 for §10.4"; "and §10.4") would keep the lists in step with the section.

## N02 — Untouched text: README opening paragraph (line 48) or References, Bär, Ginoux and Pfäffle's `n` is the spacetime dimension

Repeated from the earlier reviews. Their Lemma 1.2.2 reads `Re α > n` and `α(α − n + 2)` where the README, whose `n` is the space dimension, has `Re α > n − 1`. One clause where the arXiv numbering is announced would save a reader the comparison.

## Questions for the author

- §10.4 cites Hawking and Ellis, Chapter 4, for all four items, as §10.2 does. Chapter 4 is where that book treats the energy conditions; is the Maxwell tensor with its trace and divergence identities there too, or in the chapter on matter fields before it? And the book works in dimension four: the statements for general `N` then rest on the route alone, which is complete. No legal copy of the book could be read to check.

<details><summary>What was checked</summary>

- The previous review of this folder, at this same head, accepted with no findings. Its C01 (the description did not name the added section) is repaired: the description now reads "§10.4 (Maxwell's equations without global hyperbolicity) is a new section at the end of Layer 10, cited from this roadmap; nothing else in that folder changes". Its C02 (consumers list) is not repaired and is C01 here. Its C03, C04 and N01 are on untouched text, unrepaired on `main`, rechecked against the arXiv texts: C02, C03 and N02 here.
- The automatic checks ran on this head. The dependency check reports 0 problems. `Suggested.lean`, which the change leaves alone, elaborates with 20 `sorry` warnings and nothing else. One flag was set aside (below).
- The seeded sample (§§1.3, 2.3, 3.3, 4.1, 5.2, 6.2, 6.3, 7.3, 8.1, 8.2, 9.1, 10.1, 11.1, 11.3, 12.3) lies in untouched sections the change does not affect. Of them, §1.3 and §10.1, which §10.4 cites, were read against it and against their sources, and §§3.3, 6.3 and 12.3 were opened for C02 and C03.
- Not verifiable: Hawking and Ellis, Chapter 4, has no legal open copy.

Automatic checks set aside as false positives: the section comment "Contracts consumed from Tau Ceti and Mathlib" in the Lean file was counted as a section with no declaration under it, but it heads the `#check` lines that pin library declarations.

</details>

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §10.4 sign of `δ` on 2-forms | pairing `½F_{μν}G^{μν}`, `G = dA` | `∫⟨dA, F⟩ = ∫∇_μA_νF^{μν} = −∫A_ν∇_μF^{μν}`, so `(δF)_ν = −∇^μF_{μν}` | agrees with §1.3 (`δα = −∇^μα_μ`) and the Layer 10 opening | none |
| §10.4 Conservation | any `F`, any spacetime | `δj = δδF`; `δδ` is the formal adjoint of `dd = 0`; no orientation or Cauchy surface used | holds | none |
| §10.4 Trace | `F = f dt ∧ dx` on `ℝ^{1,1}`, `ℝ^{1,2}`, `ℝ^{1,3}` | `F² = −2f²`; formula: `−f²`, `−½f²`, `0`; directly for `N = 2`: `T_tt = ½f²`, `T_xx = −½f²`, trace `−f²` | agree; trace-free iff `N = 4` or `F² = 0` | none |
| §10.4 Dominant energy | `N = 2`; general `N`, `X = e₀`, `Y = e₀ + v`, `|v| ≤ 1` | `N = 2`: `T = −½f²g`, `T(X, Y) ≥ 0`. General: `T₀ᵢ = F_{0j}F_{ij}`, `|T₀ᵢ| ≤ ‖B‖_op|E| ≤ |B||E| ≤ T₀₀` since `Σ_{i<j}B²ᵢⱼ = Σλ_k² ≥ λ_max²` | holds for every `N ≥ 2`; null `X` by closure | none |
| §10.4 `T(X, X)` | `X = e₀`; `|E| = 2`, `|B| = 3` | `F_{0α}F_0{}^α = |E|²`, `F² = −2|E|² + 2|B|²`; `T₀₀ = |E|² + ¼F² = ½(4 + 9) = 13/2` | matches §10.2's Check | none |
| §10.4 Divergence | general | `(∇^μF_{μα})F_ν{}^α = −F_{να}j^α`; `F^{μα}∇_μF_{να} = ½F^{μα}(∇_μF_{να} + ∇_αF_{μν}) = ½F^{μα}∇_νF_{μα} = ¼∇_νF²`; trace term `−¼∇_νF²` | `∇^μT_{μν} = −F_{να}j^α` | none |
| §10.4 Check 1 | `F = dt ∧ dx` | `F^{tx} = −1`, `F² = −2`; `(1 − ¾)(−2) = −½`; `(1 − 1)(−2) = 0` | true; separates `N = 3` from `N = 4` | none |
| §10.4 Check 2, diamond | `p = (−2, ε, 0, 0)`, `q = (2, ε, 0, 0)` | `(0, δ, 0, 0)`, `0 < δ < ε`: segments from `p` and to `q` have `Δt = 2 > |Δx| = ε − δ`, stay on `x > 0`; limit is the origin, not in `M` | diamond not compact | none |
| §10.4 Check 2, Coulomb | `F = (q/r²)dt ∧ dr` | `dF = 0`; `⋆(dt ∧ dr) = ∓r² sinθ dθ ∧ dφ`, so `⋆F = ±q sinθ dθ ∧ dφ`, closed; `E = (q/r²)dr`, `B = 0`, `T_tt = q²/(2r⁴)` | true; `j = 0` | none |
| §10.4 against §§10.1–10.2 | globally hyperbolic `M` | same equations `dF = 0`, `δF = j`; same tensor; same `T(ν, ν)` and divergence | consistent; §10.4 adds the trace and removes the hypothesis | none |
| §10.4 against Scope (Excluded, line 1577) | waves on non-globally-hyperbolic spacetimes beyond Layers 3–4 | §10.4 is pointwise and local, asserts no solution theory; Layer 5 already assumes only a spacetime | no contradiction | none |
| §10.4 against the consumer | EinsteinEvolutionAndBlackHolesDictionary §1.2: `δF = 0`, trace, divergence-free stress | used: trace `(1 − N/4)F²`, `∇^μT_{μν} = 0` when `j = 0`, no global hyperbolicity | covered by §10.4 (`N ≥ 2`, any `j`) | none |
| §3.3, §6.3 locators | Bär–Ginoux–Pfäffle arXiv:0806.1036v1 | Lemma 1.5.5 line 1575, 1.5.6 line 1634, (2.13) line 2141, Lemma 3.2.2 line 3284, Cor. 3.2.4 line 3379 | identity is (2.13); uniqueness is Cor. 3.2.4 | C02 |
| §12.1 locators | Sbierski arXiv:1311.2477v2 | Thm 2.1 line 383; 2.36 line 918, 2.44 line 1068 (energy); 2.48 line 1100, 2.50 line 1120 (obstruction) | belong to §§12.2–12.3 | C03 |
| §2.1 against its source's `n` | Bär–Ginoux–Pfäffle Lemma 1.2.2, line 593 | source `Re α > n`, `α(α − n + 2)`; README `Re α > n − 1` | same statement after `n ↦ n + 1` | N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.4 | LorentzianGeometry §1.1 | yes (main) | yes | Lorentzian forms, causal characters |
| §10.4 | LorentzianGeometry §1.2 | yes (main) | yes | (c) positive definite on `v^⊥`; `b(v, w) ≤ 0` for causal `v, w` in one closed cone |
| EinsteinEvolutionAndBlackHolesDictionary §1.2 (context) | WaveEquationsOnLorentzianManifolds §10.4 | yes (this head) | yes | Maxwell's equations without current, divergence-free stress, not globally hyperbolic |
| its supplier contracts (context) | WaveEquationsOnLorentzianManifolds §10.4 | yes (this head) | yes | the contract line restates §10.4's four items |

- Record: 39 insertions, 0 deletions; all 12 layers and every unit of the merge-base README stand. §10.4 follows §10.3 before the layer's Examples, with the next free id; no old text names 10.4. The change adds no list line.
- Duplication by object: LocalVariationalFieldTheory §6.1 has the Hilbert Maxwell tensor and `T^{00}` on flat space only; EinsteinConstraintEquations §11.3 has data on a hypersurface; GeometricWaveEquations and RelativisticQuantumFieldTheory work on Minkowski space. None states the trace, dominant energy or divergence on a general spacetime.
- Pinned libraries: no Maxwell tensor and no Lorentzian codifferential in Mathlib or Tau Ceti; Tau Ceti's codifferential files (`TauCeti/Analysis/Calculus/DifferentialForm/Codifferential.lean`) are Euclidean.
- Source locators checked against the text: 13 (7 in Bär–Ginoux–Pfäffle, 5 in Sbierski, and Pfenning's Propositions II.7, II.8, II.12 counted once for §10.1). §10.4's one locator, Hawking and Ellis Chapter 4, is not readable; §10.2 already gives it.
- Cross-roadmap citations resolved: 2 from §10.4 on main; the consumer's citations of §10.4 at this head.
- Dependency check: `depcheck: 38 roadmaps, 139 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` is unchanged; `lake env lean` exits 0 with 20 `sorry` warnings and no other message. The change adds no declaration; Layer 10's manifold statements carry no signatures and §10.4 follows that.
- Pull-request text read against this head: the title names the new roadmap, the description states the addition of §10.4 and that nothing else in this folder changes; both agree with the diff. Nothing outside the two folders changes.

Overlap check: read LorentzianGeometry, CompressibleEulerEquationsPartII, CompressibleEulerEquations, SemiRiemannianFoundations, GeometricWaveEquations, EinsteinConstraintEquations, and LocalVariationalFieldTheory §6.1; nothing shared with §10.4. The Maxwell tensor's identities on spacetimes are owned here (§§10.2, 10.4) and cited by EinsteinEvolutionAndBlackHolesDictionary.

Source independence: changed passages only. 4 passages of §10.4 (the definition sentence, the conservation step, the route, Check 2) compared with 2 sources, Bär–Ginoux–Pfäffle Example 4.3.2 (line 5297) and Pfenning §II; none shared beyond formulas. §10.4's only locator, Hawking and Ellis Chapter 4, could not be read. Largest share Bär–Ginoux–Pfäffle; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 10 is the Maxwell theory of Pfenning (2009) and Sanders, Dappiaggi and Hack (2014); §10.4 gives its stress-tensor identities (Hawking and Ellis 1973) without global hyperbolicity, for the Einstein–Maxwell problems of Angelopoulos–Kehle–Unger and Hintz named by EinsteinEvolutionAndBlackHolesDictionary. Rests on the README and the consumer's README.

## Not verifiable

- Hawking and Ellis (1973), Chapter 4, the only locator of §10.4: no legal open copy.

Automatic checks set aside as false positives: the section comment "Contracts consumed from Tau Ceti and Mathlib" in the Lean file was counted as a section with no declaration under it, but it heads the `#check` lines that pin library declarations.

## Source issues

- none

## For the human reviewers

- **Not tested.** §10.4's only locator, Hawking and Ellis (1973), Chapter 4, has no legal open copy: its wording and its support for the four items were not compared with the source. The identities were verified by computation instead.
