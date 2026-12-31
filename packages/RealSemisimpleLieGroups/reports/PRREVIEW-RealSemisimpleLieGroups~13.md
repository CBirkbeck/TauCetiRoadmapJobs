# Review of RealSemisimpleLieGroups (pull request #8513 at 4c26f82)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 120 changed lines since `4ced384`. Accepted: the two added sections (§2.6, the Jordan decomposition and the Jordan projection; §5.9, the Jordan projection as asymptotic displacement), the new target `existsUnique_jordanDecomposition` and the added list entries were read in full, their statements and Checks recomputed, and the Kostant and Quint locators opened; no finding. The numbering collision recorded earlier is settled: the quaternionic hyperbolic section holds §5.8 on `main` and this addition is §5.9, cited as such by its consumer. There are four small corrections, two of them on text this pull request did not write, and no format note; nothing new is left for a human beyond the uncertified background source already reported.

## C01 — The module docstring's reason why §5.9 is not statable is half out of date at the pin

In `TauCetiRoadmap/RealSemisimpleLieGroups/Suggested.lean` (lines 42–43) the docstring says of §5.9 that “the pins lack the general symmetric-space construction and its vector-valued distance from §5.5”. The first half no longer holds: the pinned Tau Ceti has the smooth manifold `G ⧸ D.fixedSubgroup` of a `CartanInvolution` datum (`TauCeti/Geometry/Lie/RealReductive/Quotient.lean`, `instIsManifoldQuotient`) and its Killing metric as a complete Riemannian symmetric space (`TauCeti/Geometry/Manifold/Riemannian/SymmetricSpace/Killing.lean`, `killingMetric`, `isRiemannianSymmetricSpace_killingMetric`). The second half holds: the pin has no `KAK` decomposition with a chamber-valued middle factor, so `d_𝔞` cannot be written, and the headline stays out of the file. A reader who trusts the docstring looks for a missing carrier that is there. It would read correctly as “the pins have no `KAK` decomposition with its chamber-valued middle factor, hence no vector-valued distance (§5.5)”.

## C02 — The Jordan decomposition of §2.6 does not use that `G` is connected

§2.6 and `existsUnique_jordanDecomposition` assume `G` connected. Kostant states Proposition 2.1 for any Lie group with Lie algebra `𝔤` (p. 419, the sentence introducing `G` before the definitions), and the route of §2.6 uses only that `Ad(g)` is an automorphism of `𝔤₀`, that derivations are inner and that `ad` is injective. In `{g ∈ GL₂(ℝ) | det g = ±1}`, `g = diag(2, −1/2)` has `Ad(g)` with eigenvalues `1, −4, −1/4` and the triple `(diag(1, −1), diag(2, 1/2), 1)`, with `Ad(g_e)` of eigenvalues `1, −1, −1`. Connectedness is needed from the Jordan projection on, where `Ad(G) = Int(𝔤₀)` gives the unique conjugate in the closed chamber. The decomposition would be stated at the source's generality by moving “connected” to the sentence that defines `λ` and dropping `[ConnectedSpace G]` from the Lean target; keeping one standing hypothesis for the section is also defensible, and then a clause saying the decomposition holds without it would do.

## C03 — Untouched text: the module docstring of `Suggested.lean` says the pins have no smooth structure on `G ⧸ K`

The line of `TauCetiRoadmap/RealSemisimpleLieGroups/Suggested.lean` on §§5.2–5.7 (lines 40–41) gives as the reason “the pins have no smooth structure on `G ⧸ K`”. At the pin that structure exists (the two files named in C01). The line is `main`'s and this pull request does not touch it; it is for a separate revision of the roadmap, which would also decide which headlines of §§5.2–5.3 are now statable.

## C04 — Untouched text: the overview and the Layer 5 Examples of the README stop before the later sections

The guide to the layers (`TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, line 53) says Layer 5 is “ending with complex hyperbolic space”, and the Layer 5 Examples (line 1301) say the examples “are worked through §§5.2–5.7”, while Layer 5 now ends with §5.9 and Layer 2 with §2.6. A reader of the overview does not learn that the roadmap owns the Jordan projection. These are old lines that a supplier addition leaves as they stand: for a separate revision.

## Deferred findings

- D01 — resolved: quaternionic hyperbolic space holds §5.8 on `main`; this head adds §5.9, and NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 cite §5.9.

## Previous findings

- C01 (of the review of `e035924`) — not repaired: “Layer 5 is the geometry of G/K, ending with complex hyperbolic space”; untouched text, written again as C04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.6 Jordan decomposition, existence and uniqueness | `[[2,1],[0,½]]`; candidate `(1, diag(2,½), [[1,½],[0,1]])` | true triple `(1, g, 1)`; candidate has `(hu)₁₂ = 1`, `(uh)₁₂ = ¼`, so it fails `Commute`. | unique | none |
| same, infinite centre | central `z ≠ 1` in the universal cover of `SL₂(ℝ)` | `Ad(z) = 1`: elliptic; `exp(ad X) = 1` with real spectrum forces `X = 0`; triple `(z,1,1)`; `⟨z⟩ ≅ ℤ` discrete, in no compact subgroup. | holds, Check true | none |
| same, degenerate and disconnected | trivial group; `diag(2,−½)`, `det = −1` | zero algebra: `⨆` eigenspaces `= ⊥ = ⊤`, triple `(1,1,1)`; `Ad` eigenvalues `1,−4,−¼`, triple `(diag(1,−1), diag(2,½), 1)`. | holds without connectedness | C02 |
| §2.6 route | `Ad(g) = s·u`, `h`, `e` | `u = s⁻¹Ad(g)`; `h = |μ|` on `μ`-eigenspace, equal on conjugate pairs so real; `Ad(g)X = X` by injectivity of `exp∘ad` on real-diagonalizable elements. | sound | none |
| §2.6 `λ(g⁻¹) = ι(λ(g))` | `diag(e²,e⁻¹,e⁻¹)`; `diag(e²,1,e⁻²)` | `λ(g⁻¹) = (1,1,−2)`, `−w₀(2,−1,−1) = (1,1,−2)`; second: `(2,0,−2)` both sides, conjugating matrix `−antidiag`, `det = 1`. | holds | none |
| §2.6 eigenvalue moduli | `diag(2,1,½) ∈ SL₃(ℝ)` | `λ = (log 2, 0, −log 2)`; moduli of `Ad`: `2,2,4` and inverses, `1` twice `= dim 𝔞`, `𝔪 = 0`. | holds | none |
| §2.6 Check, `KAK` middle factor | `[[2,1],[0,½]]` | `tr(gᵀg) = 21/4`; `σ² = (21/4 + √(377)/4)/2 ≈ 5.052`, `σ ≈ 2.248 > 2`. | Check true | none |
| `existsUnique_jordanDecomposition`, README against Lean | elaborated type | connected, semisimple, finite-dimensional, Hausdorff, boundaryless kept; elliptic via `baseChange ℂ`, hyperbolic and unipotent via `lieExp`; no finite centre on either side. | same generality | none |
| §5.9 spectral radius formula | `u = [[1,1],[0,1]]` | `tr = n²+2`, `σ₁−σ₁⁻¹ = n`, `σ₁ = (n+√(n²+4))/2`; `2 log σ₁ /n → 0 = λ(u)`. | holds | none |
| same | `[[2,1],[0,½]]` | `b₁ = (2/3)(3/2) = 1`; `σ₁(gⁿ)² ≈ 4ⁿ(1+4/9)`, `σ₁ ≈ 2ⁿ√13/3`; limit `(log 2, −log 2) = λ(g)`. | holds | none |
| §5.9 reduction to `Int(𝔤₀)` | §§5.2, 5.3, 2.6 | §5.2 gives `G/K ≅ Int(𝔤₀)/K_θ` for any centre, §5.3 its isometry; `λ` depends on `Ad(g)` only (§2.6). | route's inputs are stated sections | none |
| §2.6 citation of Kostant | Kostant1973 lines 244–300 (printed pp. 418–420) | Proposition 2.1 on p. 419: unique commuting `g = e h u`, elliptic by `Ad`, hyperbolic and unipotent by `exp`; any Lie group with the given algebra. | supports the statement | C02 |
| §§2.6, 5.9 citations of Quint | Qui02 lines 509–550 (author's copy, pp. 14–15) | §II.2.4: elliptic as semisimple in a compact subgroup, `λ(g⁻¹) = ι(λ(g))`; §II.2.5: `μ(gⁿ)/n → λ(g)`. | locators right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | LieGroups Layer 9 | yes, on main (`TauCetiRoadmap/RepresentationTheory/LieGroups`, §§9.2, 9.5) | yes: the Cartan datum and `KAK` with restricted roots | |
| §5.9 | LieGroups Layer 9 | yes, on main, §§9.2, 9.5 | yes: the `CartanInvolution` datum and `kakDecomposition` | |

- Source locators checked against the text: 3 (Kostant1973 Proposition 2.1, p. 419; Qui02 §II.2.4 and §II.2.5). The seeded sample falls in no passage the change adds or affects; §§2.3, 2.4, 5.2, 5.3 and 5.5 were read as the sections the new ones rest on, and the change alters none.
- Library declarations opened at the pin: `Module.End.exists_isNilpotent_isSemisimple` (`Mathlib/LinearAlgebra/JordanChevalley.lean`); `LieDerivation.IsKilling.exists_eq_ad` (`Mathlib/Algebra/Lie/Derivation/Killing.lean`); `TauCeti.Lie.CartanInvolution.instIsManifoldQuotient` and `killingMetric` (C01, C03). No library statement matches the new target; no `KAK` decomposition under `TauCeti/Geometry/Lie`.
- Cross-roadmap citations resolved: LieGroups Layer 9 on main; the consumer sentence against NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 at this head, whose `*Needs:*` lines cite §§2.6 and 4.4 (3.1) and §§2.6, 5.5, 5.6 and 5.9 (3.2).
- Elaboration: `Suggested.lean` (343 lines) elaborates with 13 `sorry` warnings and nothing else. One-tactic probe on the new theorem (`rfl`, `simp`, `infer_instance`): none closes it.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 159 roadmaps, 1117 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4ced384b1b9b (CYCLE, UNRESOLVED and HELD block)`.
- Record: against the merge base no heading, layer or declaration is removed; §5.8 of `main` stands line for line; no fingerprint changes; nothing changed outside the two folders of the pull request; `core = true` present.
- Pull request text: title and description read against this head; they state the two added sections with the numbers §2.6 and §5.9, the acceptance-test target, the list entries and the Kostant and Quint locators. No sentence is contradicted.
- Downstream use: the limit-cone definition of NonpositiveCurvatureAndDiscreteGroupsDictionary §3.2, 4 clauses: Jordan projection `λ` → §2.6; `λ(g⁻¹) = ι(λ(g))` → §2.6; `μ` → §5.5; `λ(γ) = lim μ(γⁿ)/n` → §5.9.
- Filed text: none found.

Overlap check: read LieGroupsPartII, LieGroups and BallQuotientsAndComplexHyperbolicLattices; nothing shared by what this change adds. A search of the open roadmaps and of main for the Jordan projection finds it stated only here and cited by NonpositiveCurvatureAndDiscreteGroupsDictionary. The other open pull request that touches this folder merges cleanly with this head.

Source independence: changed passages only. 4 passages compared with 2 sources (Kostant1973, Qui02), none shared: the route of §2.6 goes through the additive Jordan–Chevalley decomposition and real polynomials where Kostant complexifies; largest share Knapp2002, 19 of 63 named citations, text uncertified; no layer added, removed or reordered, so the contents were not compared.

Research link: The Jordan projection and the spectral radius formula are inputs to Benoist's limit cone and Quint's growth indicator (Quint 2002); NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 uses them for proximality and limit cones. Rests on the consumer's README and Qui02 §§II.2.4–II.2.5.

Scope: mainstream mathematics — §2.6's decomposition is Kostant, Ann. Sci. ÉNS (4) 6 (1973), Prop. 2.1 (text read, running head of the journal). §§2.6 and 5.9 are stated in Quint, Comment. Math. Helv. 77 (2002) 563–608, §§II.2.4–II.2.5 (text from the author's page; venue as the README gives it). Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published text and numbering of Qui02 were not compared with the author's copy; the README says its locators are those of the author's copy.
- Knapp2002 is uncertified; no changed passage cites it.

## Source issues

- **Error** in Qui02 at §II.2.4, author's copy, printed p. 15: the source says the Jordan projection is real analytic over ℝ or ℂ; it should be continuous only, since `λ(diag(eᵗ,e⁻ᵗ)) = diag(|t|,−|t|)` is not differentiable at `t = 0`; affects nothing.
- **Error** in Qui02 at §II.2.5, author's copy, printed p. 15: the source says the Cartan projection is real analytic over ℝ or ℂ; it should be continuous only, since `μ(diag(eᵗ,e⁻ᵗ)) = diag(|t|,−|t|)` is not differentiable at `t = 0`; affects nothing.

## For the human reviewers

- **Not tested:** Knapp2002 supplies the largest share of the README's background citations and its text is uncertified. The changed passages cite only Kostant1973 and Qui02, both read; no layer arrangement changed.
