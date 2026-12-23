# Review of QuantumCircuitsAndFaultTolerance (pull request #6810 at 33290e3)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all P2, each a one- or two-sentence repair. The Fourier conjugation identity of 0.4 is false for every odd prime (a slip of the source carried over); the sentence of 3.2 about the source's threshold value fails at `k = 1`, the case of the roadmap's own `(2, 7, 11)` Check; "universal" in 2.4 and 3.4 is never defined, and under the cited definition the density statement of 2.4 is false; and the qubit embedding at the end of 3.1 uses the noise hypothesis of 3.3, which makes a hidden cycle 3.1 → 3.3 → 3.2 → 3.1. All five findings of the previous review are repaired. There are five small corrections and two format notes; one point is left to the human reviewers.

## R01 (P2) — In 0.4 the identity `W P^c W⁻¹ = B^c` is false for every prime p ≥ 3; with the stated B, P and W it is `W P^c W⁻¹ = B^(−c)`

An implementer who states the first bullet of 0.4 (line 101) as written states a false theorem. With `W|a⟩ = p^(−1/2) Σ_b w^(ab)|b⟩`, the vector `W|a⟩` is an eigenvector of `W P W⁻¹` with eigenvalue `wᵃ`, while `B·W|a⟩ = p^(−1/2) Σ_b w^(a(b−1))|b⟩ = w^(−a)·W|a⟩`. At `p = 3`, `a = 1` the two eigenvalues are `w` and `w⁻¹`, and `‖B·W|1⟩ − w·W|1⟩‖_∞ = 1` (computed), against `0` for `w⁻¹`; at `p = 2` they agree, which is why the qubit case hides it. The roadmap follows Aharonov–Ben-Or (3.21), which has the same slip. The other direction is correct as the source prints it: `W B^c W⁻¹ = P^c`.

Smallest change: write `W P^c W⁻¹ = B^(−c)` and `W B^c W⁻¹ = P^c` (equivalently `W⁻¹ P^c W = B^c`). The CSS theorem of the third bullet is unaffected, since `B^(−c)` has the same support as `B^c`.

## R02 (P2) — In 3.2 the sentence on the source's value `η′_c = (1/2)e^(−k)B^(−k)` is false at k = 1: there it gives equality in (8.5) and is exactly the root of (8.5)

Lines 291–293 say the source value "also satisfies (8.5) when eB ≥ 1 … it is a sufficient value, not the root of (8.5)". Condition (8.5) is `eB(2η)^k < 1`, that is `2η < (eB)^(−1/k)`. At `k = 1` the source value has `2η′_c = (eB)⁻¹`, so (8.5) holds with equality, not strictly, and `η′_c` is the supremum of the η satisfying it. With `A = 50`, `k = 1`: both sides of (8.5) equal `3.003·10⁻⁴`; with `k = 2` the left side is `2.3·10⁻²⁴` against `3.5·10⁻¹⁰`. The case `k = 1` is the Check `(d, m, p) = (2, 7, 11)` of 3.1.

It matters beyond the endpoint: at `k = 1` the exponent δ of (8.9) must satisfy `δ < 1 − log(eB)/log(1/(2η))`, which tends to 0 as `η → η′_c`, so the recursion of Lemma 11 gives no constants `c₁, c₂, c₃` uniform over `η < η′_c` for the source value. The roadmap's own `η₀` does (there `eB(2η)^k ≤ 2^(−k)` for all `η ≤ η₀`, so one δ serves).

Smallest change: say "every `η < η′_c` satisfies (8.5); for `k ≥ 2` the value is strictly below the root `(1/2)(eB)^(−1/k)`, for `k = 1` it equals it", and let 3.3 and 3.4 name the threshold they use (`η₀` of 3.2 gives the uniform constants in every case).

## R03 (P2) — "Universal" is not defined, and under the definition of the cited source the density statement of 2.4 is false

Section 2.4 (lines 226–228) states that "a universal set of gates on k ≥ 2 qudits generates a dense subgroup of U(p^m) on m > k qudits", and 3.4 takes "a finite universal inverse-closed instruction set"; the README never says what universal means. Aharonov–Ben-Or, Definition 14, call G universal when G together with all scalars `e^(iθ)` generates a dense subgroup of `U(p^k)`. Under that definition an instruction set in the sense of 2.1 on `(ℂ^p)^⊗k` is universal, yet every element it generates on m qudits has determinant 1 (`det(g ⊗ 1) = det(g)^(p^(m−k)) = 1`), so the closure lies in `SU(p^m)` and is not dense in `U(p^m)`. The source's Theorem 7 omits the scalars in the same way; the roadmap states Theorem 9 correctly in 3.1 ("G₂ with phase factors").

Smallest change: define universal in 2.4 (Definition 14) and state the conclusion as "G together with the scalars generates a dense subgroup of `U(p^m)`", or as density of the image in the projective unitary group; say in 3.4 which notion is meant there.

## R04 (P2) — The qubit embedding at the end of 3.1 uses the noise hypothesis of 3.3 and the diamond norm of 0.3, neither on its `*Needs:*` line; listing 3.3 closes the cycle 3.1 → 3.3 → 3.2 → 3.1

The last sentence of 3.1 (lines 260–265) asks to prove that the compressed channel "satisfies the noise hypothesis of §3.3 with the same η". That hypothesis is defined in 3.3, which needs 3.2, which needs 3.1; the `*Needs:*` line of 3.1 (line 267) lists §0.4, §1.1, §2.4 and QuantumErrorCorrection only. Section 3.1 therefore cannot be completed before 3.3, and the schedule read from the needs lines is wrong.

Smallest change: move that sentence to a new section 3.5 at the end of Layer 3, with `*Needs:* §0.3, §1.1, §3.1, §3.3`; 3.1 then stands on what it lists.

## C01 — The qubit embedding is stated for `p ≤ 2⁵` and five qubits only

Nothing in the argument uses 5. With `ι` the embedding of `ℂ^p` in `b` qubits, `2^b ≥ p`, and `C` the compression channel, `C∘ι = id`, so `‖C∘E∘ι − id‖♦ ≤ ‖C‖♦‖E − id‖♦‖ι‖♦ ≤ η`. The polynomial codes of 3.1 with `d ≥ 10` have `p > 31` and are not covered as written. State it for `b = ⌈log₂ p⌉` qubits and keep `17 ≤ 2⁵` as the Check it already is.

## C02 — In 3.3 the base of the logarithm, a leading constant and the quantifier on ε are missing

"replace v/ε by max(2, v/ε) in the logarithms" (lines 314–315) repairs `log ≤ 0` only for base 2: with the natural logarithm the bound on qudits is `n·(0.693)^(c₁) < n`, fewer than the inputs. Aharonov–Ben-Or's Theorem 12 carries leading constants; either write `c₀·n·log^(c₁)(…)` or fix the base as 2. The statement should also open "for every ε > 0", with the constants independent of ε, as the sentence on constants (lines 316–317) intends.

## C03 — "Spread at most four" does not show that (7.1) fails

In 3.1 (lines 258–260), Theorem 4 bounds the spread of the CSS procedures from above, so the conclusion "a code correcting fewer than four errors does not satisfy (7.1) with them" does not follow from it. Write "Theorem 4 gives (7.1) for these procedures only when the code corrects at least four errors".

## C04 — In 2.4, `Θ(n³4ⁿ)` should be `O(n³4ⁿ)`

"every unitary on n qubits is a product of Θ(n³4ⁿ) two-qubit gates" (line 225) asserts a lower bound for every unitary, the identity included. Barenco et al. §8 count their own construction as `Θ(n³4ⁿ)`; the theorem an implementer proves is the upper bound.

## C05 — The Summary names the consumer but not the result this roadmap is written for

The second paragraph says the roadmap "feeds TopologicalQuantumComputationAndBraidUniversality" (lines 18–19). That roadmap's §4.2 gives the result: the fault-tolerant simulation of circuits by braid computation under the local-noise hypothesis, through §§3.2–3.4 here. One clause in the first two sentences of the Summary would say so.

## N01 — `LinearMap.dualAnnihilator` in the `*Needs:*` line of 0.4 does not exist

The Mathlib declaration is `Submodule.dualAnnihilator` (`Mathlib/LinearAlgebra/Dual/Defs.lean`), and `C₂^⊥` in 0.4 is the orthogonal for the dot product on `𝔽_p^m`, which the text could say.

## N02 — "Signed" instructions and words (1.1, 2.1) are not defined

For an inverse-closed instruction set the sign carries nothing; say whether a signed word is a word in the letters and their inverses.

## Verified sound

Previous review (at d1860fd), finding by finding: R01 repaired (0.4 added, "stated here", 3.1 needs only QuantumErrorCorrection §2.1, §2.2; see new R01 for the slip inside it). R02 repaired ("Fix a degree d ≥ 2, the length m = 3d + 1, a prime p > m", two Checks). R03 repaired (the bit-cost compiler is gone; scope lists "Bit complexity of compilers" as outside). R04 repaired (0.3 cites OperatorIdeals OI-B47–OI-B52, the Tau Ceti declarations and TraceInequalitiesAndQuantumEntropy §3.2). R05 repaired (`solovay_kitaev` stated; docstring lists four non-statable headlines with carriers). C01–C04 and N01–N03 repaired.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 registers, ancillas | empty register; QuantumFoundations §6.1 | empty tensor product `ℂ`; §6.1 has tensor products and partial trace | consistent | none |
| 0.2 channels, instruments | CStarAlgebras §4.1, §4.3; QuantumFoundations §2.1, §2.3 | headings present; Kraus form, POVMs, instruments | consistent | none |
| 0.3 diamond norm (AKN Def. 8, Lemma 12) | `T = 0`; transpose on one qubit; channel changing dimension | 0; naive norm 1, stabilized 2 (source's example); TP CP gives 1 | matches parts 1–6; part 2 corrected to trace norm | source misprint |
| 0.3 `‖V·V† − W·W†‖♦ ≤ 2‖V−W‖` | `VXV† − WXW† = VX(V−W)† + (V−W)XW†` | each term `≤ ‖V−W‖‖X‖₁` when `‖V‖, ‖W‖ ≤ 1` | true | none |
| 0.3 measurement bound (AKN Lemma 11) | projective measurement on eigenvectors of `ρ−σ` | `Σ|pⱼ−qⱼ| = ‖ρ−σ‖₁`; any other `≤` | true, full ℓ¹ as in Conventions | none |
| 0.3 leakage | unit ψ; `‖ψ‖ = 2` excluded by "unit vector" | `(1−P)Uψ = (1−P)(U−W)ψ`, norm `≤ ε` | true | none |
| 0.4 orthonormal basis | `tr(B^c P^c′ (B^d P^d′)†)` | `p·δ_cd·δ_c′d′` | true (source's `tr(UB†)` corrected) | source misprint |
| 0.4 `W P^c W⁻¹ = B^c` | `p = 2, 3, 5`, `a = 1` | eigenvalue of `B` on `W|a⟩` is `w^(−a)`; error 0, 1.0, 0.85 against `w`; 0 against `w⁻¹` | false for `p ≥ 3` | R01 |
| 0.4 CSS over `𝔽_p` | `C₂ = 0`; normalisation | `t = 0` only; `|C₂| = p^(dim C₂)` so factor `p^(−dim C₂/2)` | true | none |
| 1.1 circuits, locations (AB Defs 3–4, 6) | idle qubit | location `(q,t)` as in Def. 6 | matches | none |
| 1.2 telescoping (AKN Lemma 13, Thm 4) | Check: `A = C = 2`, `B = 1`, `D = 0` | `‖AB−CD‖ = 2 > 1 = ‖B−D‖ + ‖A−C‖` | Check true and tests the norm bound | none |
| 1.3 BQP(a,b), error reduction (Watrous Def. 2, Prop. 3) | hypotheses `a−b ≥ 1/p`, `q ≥ 2` | as source (source allows finitely many exceptions) | matches | none |
| 2.1 instruction sets (DN Def. 1) | `d = 0, 1` | `SU(d)` trivial, empty word | matches | none |
| 2.2 commutator sign | `F = tσ_x`, `G = tσ_y` | `[F,G] = 2it²σ_z`; distance to `exp([F,G])` is `2 sin 2t² ≈ 4t²` | Check true; `[F,G] = −iH` correct | source error |
| 2.2 recurrences and exponent (DN (1)–(8)) | `ε_n = cε_(n−1)^(3/2)`, `l_n = 5l_(n−1)` | `ε_n = c⁻²(c²ε₀)^((3/2)ⁿ)`; `log 5/log 1.5 = 3.97` | matches | none |
| 2.3 products | block-diagonal H, each block traceless | `‖F_i‖ ≤ C√‖H_i‖ ≤ C√‖H‖`; Lemma 3 on block-diagonal matrices | route sound | none |
| 2.4 density on m qudits (AB Thm 7) | G dense in `SU(p^k)` | `det(g⊗1) = 1`, closure in `SU(p^m)` | false without scalars | R03 |
| 2.4 gate count (Barenco §8) | identity | 0 gates against `Θ(n³4ⁿ)` | upper bound only | C04 |
| 3.1 code parameters (AB (3.22)–(3.23), Thm 3) | general d; `(4,13,17)`; `(2,7,11)` | `min(d, ⌊d/2⌋) = ⌊d/2⌋`; degree 2d: `min(⌊d/2⌋, d)`; `2, 2`; `1`; `p^d` polynomials | true | none |
| 3.1 spread, universality (AB Thm 5, Thm 9, Defs 15–16, (7.1)) | `l = 1`, `d_err = ⌊d/2⌋ ≥ 1` | `k = ⌊d/2⌋`; Thm 9 with phases, `p > 3` | matches | C03 for the CSS remark |
| 3.1 qubit embedding | `C∘ι = id` | `‖C(E−id)ι‖♦ ≤ η`; uses 3.3 and 0.3 | true; misplaced, narrowed | R04, C01 |
| 3.2 `η₀` | `2η₀ ≤ (1/2)(eB)^(−1/k)` | `eB(2η₀)^k ≤ 2^(−k)`; `2η₀A ≤ 1/2` | true | none |
| 3.2 source value | `A = 50`; `k = 1`, `k = 2` | `k = 1`: `3.003e-4 = 3.003e-4`; `k = 2`: `2.3e-24 < 3.5e-10` | false at `k = 1` | R02 |
| 3.2 fault-path terms (AB (8.2)) | `E′ = (E−I) + ηI` | `‖E′‖ ≤ 2η` | true | none |
| 3.3 threshold (AB Thm 11, (8.16)–(8.17)) | `v/ε ≤ 2`; natural log | `n·0.693^(c₁) < n` | base or constant missing | C02 |
| 3.4 transfer (AB Def. 23, Thm 12) | `0 ≤ η < (η′_c − δ₀)/S` | `Sη + δ₀ < η′_c` | Check true | none |
| headline `solovay_kitaev` | `d = 0, 1`; one-tactic probes | trivial groups, empty word; `simp`, `rfl`, `infer_instance`, `exact?`, `aesop` all fail | not padding; equals 2.2 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumFoundations §6.1 | yes | yes | tensor products, partial trace |
| 0.2 | CStarAlgebras §4.1, §4.3 | yes | yes | CP maps; Choi and Kraus |
| 0.2 | QuantumFoundations §2.1, §2.3 | yes | yes | POVMs; instruments |
| 0.3 | OperatorIdeals OI-B47–OI-B52 | yes | yes | finite Schatten norms, `p = 1` endpoint |
| 0.3 | TraceInequalitiesAndQuantumEntropy §3.2 | yes | yes | contraction for Hermitian X, positive trace-preserving Φ |
| 0.4 | QuantumErrorCorrection §2.1, §2.2 | yes | yes | any finite index type |
| 1.3 | SatisfiabilityComplexity §4.1 | yes | yes | `IsPolyTime` |
| 2.1 | RepresentationTheory.LieGroups §0.4, §2.3 | yes | yes | matrix exponential; unitary matrix groups |
| 3.1 | QuantumErrorCorrection §2.1, §2.2 | yes | yes | as 0.4 |

- Source locators checked against the text: 31 in AharonovBenOr99, 9 in DawsonNielsen05, 7 in AharonovKitaevNisan98, 3 in Watrous08, 1 in Barenco95; all found where cited; two statements differ from the mathematics (R01, R03).
- Library declarations opened at the pin: `TauCeti.matrixLpGauge`, `TauCeti.matrixLpGauge_eq_singularValues_sum`, `TauCeti.matrixLpGauge_add_le`, `TauCeti.exists_norm_le_one_and_trace_mul_eq_matrixLpGauge_one` (`TauCeti/Analysis/CStarAlgebra/Matrix/Schatten.lean`); `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun` (`Mathlib/Probability/Moments/SubGaussian.lean`); `Submodule.dualAnnihilator`; `Matrix.toEuclideanCLM`.
- Cross-roadmap citations resolved: 9 rows above, 7 roadmaps, all on main or in this pull request's own folders.
- Dependency check: `depcheck: 103 roadmaps, 457 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`; the hidden edge of R04 is not on a needs line, so it is not seen.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning; `#check @solovay_kitaev` compared with 2.2, no binder lost. Automatic checks: all passed.
- Downstream use: Solovay–Kitaev bound, 5 clauses: instruction set → 2.1; density → 2.1; word and length → 2.1; operator norm → Conventions, `Matrix.toEuclideanCLM`; exponent → 2.2.
- Downstream use: threshold and transfer (TopologicalQuantumComputationAndBraidUniversality §4.2), 8 clauses: circuit, locations → 1.1; local noise within η → 0.2, 0.3; computation code → 0.4, 3.1; simulation, sparse faults → 3.2; computed function and error → 1.3; overhead → 3.3; block length S(δ) → 2.4; universal set → no definition (R03).
- Filed text: none found.

Overlap check: read NEXPNotSubsetPPoly, TopologicalQuantumOrderAndSpectralStability, FiniteGroupLatticeAnyons, BooleanCircuitsAndBitArithmetic, QuantumErrorCorrection, AlgebraicCircuitsAndValiantsClasses, TraceInequalitiesAndQuantumEntropy; nothing shared (the two lattice roadmaps and QuantumErrorCorrection list thresholds and gate sets as outside; trace norm contraction is cited, not restated; no other roadmap states the diamond norm, quantum circuits or Solovay–Kitaev).

Source independence: 14 passages compared with 5 sources, none shared; largest share AharonovBenOr99, about two thirds of the locators; contents compared with AharonovBenOr99: independent (0.4 ↔ §3.4, 2.4 ↔ §6.1, 3.1 ↔ §3.5, §5, §6.3, §7.1, 3.2 ↔ §§7.2–7.6, §§8.1–8.2, 3.3 ↔ §2.8, §§8.3–8.4, 3.4 ↔ §9; not one to one, and the order 3.1 → 3.4 is forced by the needs lines).

Research link: Layer 2 is the Solovay–Kitaev theorem as in Dawson–Nielsen (2006); Layer 3 the threshold theorem for general local noise of Aharonov–Ben-Or (2008), on the diamond norm of Aharonov–Kitaev–Nisan (1998); the sibling roadmap on braid universality consumes both. Rests on the sources read and the README summary.

Scope: mainstream mathematics — Aharonov–Ben-Or, SIAM J. Comput. 38 (2008); Dawson–Nielsen, Quantum Inf. Comput. 6 (2006); Aharonov–Kitaev–Nisan, STOC 1998 (ACM); Watrous, Encyclopedia of Complexity and Systems Science (Springer, 2009); Barenco et al., Phys. Rev. A 52 (1995). Venues verified from Crossref records and the arXiv journal reference.

## Filed text

Filed text: none found.

## Not verifiable

- The proofs of Aharonov–Ben-Or Theorems 5 and 9 and Lemma 8 were read as statements; their internal steps were not audited.
- The published versions of the five sources were not compared with the arXiv versions the README cites; their numbering may differ.

## Source issues

- **Error** in AharonovBenOr99 at §3.4, (3.21), printed p. 18: the source says conjugating the c-th power of the phase operator by the Fourier transform of (3.20) gives the c-th power of the shift; it should be the (−c)-th power; affects nothing.
- **Misprint** in AharonovBenOr99 at §3.4, after (3.19), printed p. 18: the source says the inner product is the normalised trace of U times the adjoint of B; it should be U times the adjoint of V; affects nothing.
- **Gap** in AharonovBenOr99 at §6.1, Theorem 7, printed p. 39: the source says a universal set extended to m qupits generates a dense subset of the unitary group; it should be the set together with all phase factors, as in Definition 14; affects a stated result.
- **Misprint** in AharonovKitaevNisan98 at §5.3, Lemma 12, part 2, printed p. 16: the source says the diamond norm of T applied to a state is bounded; it should be the trace norm of that operator; affects nothing.
- **Error** in DawsonNielsen05 at §5.2, Lemma 2, eq. (24), with Lemma 3, eq. (32), printed pp. 11–12: the source says Hermitian F, G with [F,G] = iH make the group commutator approximate exp(iH); it should be [F,G] = −iH, since (32) approximates exp(−[F,G]); affects the proof.

## For the human reviewers

- Licence and versions: the README cites all five sources by arXiv version only, although each has a published version (venues on the `Scope:` line); the README's locators are those of the arXiv texts, which were the ones read.
