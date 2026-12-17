# Review of QuantumCircuitsAndFaultTolerance (pull request #6810 at d1860fd)

**Verdict:** needs changes

**Summary.** Changes are needed: five findings, all P2. The fault-tolerance layer rests its 17-level code on qubit-only sections of QuantumErrorCorrection and fixes one code where the source's theorem covers the whole family; the effective-compiler section states a complexity result that no cited source proves; the trace norm and its contraction are planned again although OperatorIdeals, TraceInequalitiesAndQuantumEntropy and the pinned Tau Ceti already have them; and `Suggested.lean` states no headline theorem although the Solovay–Kitaev length bound is statable on Mathlib carriers. The statements checked against the two sources agree with them, including the corrected commutator sign. There are four small corrections and three format notes; two points are left to the human reviewers.

## R01 (P2) — Section 3.1 cites the qubit theory of QuantumErrorCorrection for a code on 17-level systems, and the qudit Pauli and CSS theory it needs is stated nowhere

An implementer of 3.1 opens the cited sections and finds nothing that applies to `ℂ¹⁷`. In `TauCetiRoadmap/QuantumErrorCorrection/README.md` the state space is the functions on `𝔽₂^n`, the Pauli operators are `X(a)Z(b)` for `a, b ∈ 𝔽₂^n` (Conventions), §2.3 defines detection up to weight `t` through those operators, §§3.1–3.3 are groups of such operators with phases `c⁴ = 1`, and §§4.1–4.2 take binary linear codes `C₁, C₂`; its scope section lists "qudit, subsystem and topological codes" as outside. Only §2.1 and §2.2, which work on any finite index type, cover the use. What 3.1 actually needs is the shift and clock operators on `ℂ^p` with their basis property, the reduction of arbitrary errors on at most `t` positions to them, and the CSS construction and correction theorem for linear codes over `𝔽_p` (Aharonov–Ben-Or §3.4 and Theorems 1–2 as generalised there). The README gives this one clause ("Build the qudit CSS/Pauli and Knill–Laflamme adapter from actual finite-field evaluation maps", line 175), with no statement, and the scope sentence "QuantumErrorCorrection retains static codes" (line 250) is not true of these.

Smallest change: since QuantumErrorCorrection excludes qudit codes, state the three items above in this roadmap as targets with hypotheses (a section before 3.1 or the opening of 3.1), with the Aharonov–Ben-Or §3.4 locators; keep QuantumErrorCorrection §2.1–2.2 in the `*Needs:*` line of 3.1 and drop §2.3, §3.1–3.3, §4.1, §4.2 from it; and say in the scope section that the codes over `𝔽_p` are owned here.

## R02 (P2) — Section 3.1 builds one code, degree 4 and length 13 over 𝔽₁₇, where the source's construction and theorems hold for every degree d, length 3d+1 and prime p > 3d+1

A library that fixes the parameters cannot be reused for another polynomial code, and nothing in the mathematics singles this one out. Aharonov–Ben-Or define the code for any degree `d`, length `m` and `p > m` (§3.5, eqs. (3.22)–(3.23)), prove that it corrects `min(⌊(m−d−1)/2⌋, ⌊d/2⌋)` errors (Theorem 3), take `m = 3d+1` so that the degree-`2d` code still corrects (§5, before §5.1), and prove spread one for all of them (Theorem 5). At `(d, m, p) = (4, 13, 17)` these give `min(4, 2) = 2` for the code and `min(2, 4) = 2` for the degree-8 intermediate, as the README says; the same formulas give `⌊d/2⌋` in general, and `d = 2, m = 7` already satisfies the requirement `l ≤ d_err` with `k = 1`.

Smallest change: state the code, its correction radius `⌊d/2⌋`, the degree-`2d` intermediate, the gadgets and the spread for general `d ≥ 2`, `m = 3d+1` and a prime `p > m`, with `k = ⌊d/2⌋`, and keep `(4, 13, 17)` with its `17⁴` polynomials per logical value and the five-qubit embedding (`17 ≤ 32`) as the worked instance, a Check with the two computed minima.

## R03 (P2) — Section 2.3 asks for a polynomial bit-cost compiler that no cited source proves, and does not state the theorem

The section cannot be implemented or refereed as it stands: it gives no statement with quantifiers (which machine model, how gates and targets are encoded, what "polynomial-time computable gate entries" means, which exponent), and its only source says it does not prove it. Dawson–Nielsen state after eq. (4) that the precision of the arithmetic is ignored entirely (DawsonNielsen05 lines 296–302), and the README itself says "its omitted precision analysis is a construction target here" (line 150) and, in the references, that the bit analysis is not claimed of the article. A list of "certified finite-precision implementations of logs, Hermitian diagonalization and balanced commutators" is a specification of procedures, not a mathematical statement.

Smallest change: either state the result as one theorem with exact hypotheses (the encoding of the instruction set and of the target, the computability hypothesis on entries, the machine model, a bound `poly(log(1/ε))` on running time with the dependence on `d` and the instruction set made explicit) and cite a source that proves it with a locator, or give a proof route whose every input is a section of this roadmap or a pinned declaration; or restrict 2.3 to what 2.2 supports, the existence and length of the word, and leave the complexity statement out.

## R04 (P2) — Section 0.3 plans the trace norm and its contraction again; OperatorIdeals, TraceInequalitiesAndQuantumEntropy and the pinned Tau Ceti already have them

Two owners for one object: the text says "Construct the Schatten trace norm from singular values" and "Construct these finite norm facts here rather than treating a norm satisfying the desired axioms as a missing supplier" (lines 51, 60), but the supplier is not missing. `TauCetiRoadmap/OperatorTheory/OperatorIdeals/README.md`, item OI-B47 with OI-B48–OI-B51, owns the finite-dimensional Schatten norms with the triangle inequality, definiteness, adjoint invariance and the ideal inequalities; the pinned Tau Ceti has `TauCeti.matrixLpGauge` with `TauCeti.matrixLpGauge_eq_singularValues_sum`, `TauCeti.matrixLpGauge_add_le` and the trace-norm duality `TauCeti.exists_norm_le_one_and_trace_mul_eq_matrixLpGauge_one` in `TauCeti/Analysis/CStarAlgebra/Matrix/Schatten.lean`. "Prove trace-distance contraction" is the item "Contraction of the trace norm" of `TauCetiRoadmap/TraceInequalitiesAndQuantumEntropy/README.md`, `‖Φ X‖₁ ≤ ‖X‖₁` for Hermitian `X` and positive trace-preserving `Φ`.

Smallest change: replace the two constructions by citations (OperatorIdeals §B3 and the Tau Ceti declarations for the trace norm; TraceInequalitiesAndQuantumEntropy for the contraction), add both to the `*Needs:*` line of 0.3, and keep as this roadmap's own what is new: the diamond norm with its ancilla stabilization, multiplicativity, norm one on channels and the bound `‖Ad U − Ad V‖ ≤ 2‖U − V‖`. Would it help to define the diamond norm as the completely bounded norm of the dual map, citing CStarAlgebras §3.2? That is an offer, not a requirement.

## R05 (P2) — `Suggested.lean` states none of the roadmap's headline theorems, and the Solovay–Kitaev length bound of 2.2 is statable at the pins

The acceptance test tests nothing the roadmap builds: its two declarations are an inequality between arbitrary bounded operators and an inequality between four real numbers, and its docstring names no headline as not statable. The length bound of 2.2 needs only Mathlib carriers. This statement elaborates against the pinned Mathlib with `sorry` as its only warning:

```lean
open Matrix in
theorem solovay_kitaev (d : ℕ) (G : Finset (Matrix (Fin d) (Fin d) ℂ))
    (hG : ∀ g ∈ G, g ∈ specialUnitaryGroup (Fin d) ℂ) (hinv : ∀ g ∈ G, star g ∈ G)
    (hdense : specialUnitaryGroup (Fin d) ℂ ≤
      (Submonoid.closure (G : Set (Matrix (Fin d) (Fin d) ℂ))).topologicalClosure) :
    ∃ C : ℝ, ∀ U ∈ specialUnitaryGroup (Fin d) ℂ, ∀ ε : ℝ, 0 < ε → ε < 1 →
      ∃ w : List (Matrix (Fin d) (Fin d) ℂ), (∀ g ∈ w, g ∈ G) ∧
        (w.length : ℝ) ≤ C * (1 + Real.log (1 / ε)) ^ (Real.log 5 / Real.log (3 / 2)) ∧
        ‖Matrix.toEuclideanCLM (n := Fin d) (𝕜 := ℂ) (w.prod - U)‖ ≤ ε := by
  sorry
```

Smallest change: state this theorem (in whatever form the author prefers, with the operator norm as in the Conventions), and list in the module docstring the headlines that are not statable with the carrier each lacks: the local-noise threshold of 3.3 and its transfer in 3.4 (no circuit, location or noise-model carrier at the pins), and the diamond-norm bounds of 0.3 and 1.2 (no diamond norm at the pins) unless the author chooses to define the diamond norm with a real body on `TauCeti.matrixLpGauge 1`.

## C01 — The two declarations of `Suggested.lean` ask an implementer for nothing

`compilation_threshold_transfer` closes with `linarith [(lt_div_iff₀' hS).mp hηt]`; its hypotheses `0 ≤ δ`, `δ < t` and `0 ≤ η` are not used. `composition_error` follows from `AB − CD = A(B − D) + (A − C)D` and `norm_mul_le` in five lines, for arbitrary bounded operators on any normed space, and mentions no channel or diamond norm. The docstring itself calls them "admitted controls". If they are kept as sanity checks, say so in their docstrings; otherwise they belong in the README as Checks of 1.2 and 3.4.

## C02 — No statement carries a locator; the two sources are cited only as a whole in the references

A reader cannot find where a claim is proved. The places, as read: Aharonov–Ben-Or §2.8, eqs. (2.3)–(2.4) for the noise model of 3.3; §3.4 for qudit bit and phase flips; §3.5 and Theorem 3 for the code of 3.1; §5.1 and Theorem 5 for its set of gates and spread one; Theorem 4 for spread at most four of the CSS gadgets; Theorem 9 for universality when `p > 3`; Definitions 15–16 and (7.1) for computation codes and `l ≤ d`; Lemma 8, Definition 19 and Lemma 10 for 3.2; Definition 21, Lemma 11 and Theorem 11 for the general-noise threshold; Definition 23 and Theorem 12 for 3.4. Dawson–Nielsen: eqs. (1)–(4) for the recurrences and `ε₀ < 1/c²`, §5.2 with Lemmas 2 and 3 for the balanced commutator. Sections 0.3, 1.3 and 2.4 cite no source for the diamond-norm properties, error amplification, and the decomposition into one- and two-qubit gates; each needs one.

## C03 — The leakage bound of 0.3 needs `‖ψ‖ ≤ 1`

"‖(1−P)Uψ‖²≤ε²" (line 58) is stated for an unquantified `ψ`. With `W` the ideal isometry, `(1−P)Uψ = (1−P)(U−W)ψ`, so the bound is `ε²‖ψ‖²`; for `‖ψ‖ = 2` the stated inequality fails. Say "for every unit vector ψ".

## C04 — Section 1.3 takes polynomial time from Mathlib directly, although SatisfiabilityComplexity §4.1 on main owns the polynomial-time framework on the same Mathlib carrier

`TauCetiRoadmap/SatisfiabilityComplexity/README.md` §4.1 develops polynomial-time computable functions on `Turing.TM2ComputableInPolyTime`, with composition. The uniformity condition and the "polynomial classical/resource overhead" of 1.3 and 2.3 should cite it rather than "Mathlib Computability.TuringMachine", so that the two roadmaps use one notion.

## N01 — Instructions to the implementer and process wording in the statements

"fix the sign" (2.2), "do not copy the source's displayed …" (3.2), "do not substitute a one-error binary code" (3.1), "This charter" (scope), "Admitted controls" (the Lean docstring). State the fact instead: for instance "with this commutator convention the equation is `[F,G] = −iH`".

## N02 — The README has no Checks; three would pin its conventions

The commutator sign (for `d = 2`, `F`, `G` multiples of two Pauli matrices: the group commutator of `exp(iF)`, `exp(iG)` equals `exp(−[F,G])` to second order, so `[F,G] = −iH`); the code parameters of R02; and `η₀` of 3.2 (`eB(2η₀)^k ≤ 2^(−k) < 1` and `2η₀A ≤ 1/2`).

## N03 — Some `*Needs:*` items name an area, not a declaration, and one edge is missing

"Mathlib finite directed acyclic graphs" (1.1): the pinned Mathlib has acyclicity only for `SimpleGraph`; "finite algorithm encodings" (2.3) names nothing. Section 3.3 states its hypothesis in the diamond norm and does not list §0.3.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 registers, ancillas | empty register; supplier QuantumFoundations §6.1 | empty tensor product is `ℂ`; §6.1 states partial trace with pairing `Tr(Tr_K(ρ)A) = Tr(ρ(A⊗1))` | consistent | none |
| 0.2 channels, instruments | suppliers CStarAlgebras §4.1, §4.3; QuantumFoundations §2.1, §2.3 | §4.3 gives Kraus form and trace dual; §2.3 gives outcome law and update only when denominator positive | consistent | none |
| 0.3 `‖Ad U − Ad V‖ ≤ 2‖U−V‖` | `U = 1`, `V = −1` on one qubit; `V = e^{iθ}U` | left 0 both; right 4 and `2|1−e^{iθ}|`; inequality holds, not tight under phases | true | none |
| 0.3 leakage bound | `‖ψ‖ = 1` and `‖ψ‖ = 2` | bound `ε²‖ψ‖²`: `ε²` and `4ε²` against stated `ε²` | fails for non-unit ψ | C03 |
| 0.3 trace norm, contraction | OperatorIdeals OI-B47; Tau Ceti `matrixLpGauge`; TraceInequalitiesAndQuantumEntropy | all three present on main and at the pin | duplicate | R04 |
| 1.1 circuits | sections needed: 0.1, 0.2 | both listed; Mathlib DAG carrier absent, layer list alternative given | consistent | N03 |
| 1.2 telescoping | two locations, contractions `A, D` | `AB − CD = A(B−D) + (A−C)D`, norm `≤ ‖B−D‖ + ‖A−C‖`; proved in probe | true | C01 |
| 1.3 bounded-error classes | polynomial-time notion | SatisfiabilityComplexity §4.1 on the same Mathlib type | owner exists | C04 |
| 2.1 nets of words | `d = 0, 1`: `SU(d)` trivial | empty word has product `1 = U`; length 0 | true | none |
| 2.2 commutator sign | `A = iF`, `B = iG` | `e^A e^B e^{−A} e^{−B} ≈ e^{[A,B]}`, `[iF,iG] = −[F,G]`; with `[F,G] = −iH` gives `e^{iH}`; source's `iH` gives `e^{−iH}` | README correct | source issue |
| 2.2 norm bound | scaling `F→sF`, `G→G/s`, `G = diag(−(d−1)/2,…)` | `‖F‖ ≤ s√d‖H‖`, `‖G‖ = (d−1)/(2s)`; equal at `d^{1/4}((d−1)/2)^{1/2}√‖H‖` | matches Lemma 2 | none |
| 2.2 recurrences | `ε_n = c ε_{n−1}^{3/2}`, `l_n = 5 l_{n−1}` | `ε_n = c^{−2}(c²ε₀)^{(3/2)^n}`; exponent `ln 5/ln 1.5 = 3.97` | matches eqs. (1)–(4) | none |
| 2.3 effective compiler | source's own caveat | source ignores precision (DawsonNielsen05 lines 296–302); arithmetic count `ln 3/ln 1.5 = 2.71` | unsupported | R03 |
| 2.4 transfer | per-location error `ε/max(1,v)`, `v = 0` | sum over `v` locations `≤ ε`; `v = 0` gives divisor 1, no 0/0 | true | none |
| 3.1 code parameters | `(d,m,p) = (4,13,17)`; degree 8 | `min(⌊8/2⌋,⌊4/2⌋) = 2`; `min(⌊4/2⌋,⌊8/2⌋) = 2`; `17 > 13`; `17⁴` polynomials per value; `17 ≤ 2⁵` | true, one instance only | R02 |
| 3.1 supplier sections | QuantumErrorCorrection §2.3, §3.1–3.3, §4.1–4.2 | all over `𝔽₂^n`; qudit codes excluded in its scope | does not state what is used | R01 |
| 3.2 threshold inequalities | `η₀ = (1/4)min(1/A,(eB)^{−1/k})` | `2η₀A ≤ 1/2`; `eB(2η₀)^k ≤ 2^{−k} < 1`; source's `(1/2)e^{−k}B^{−k}`: `(2η)^k < (eB)^{−k²} ≤ (eB)^{−1}` | both sufficient | none |
| 3.2 spread and k | `d_err = 2`, `l = 1`; CSS `l = 4` | `k = ⌊2/1⌋ = 2`; CSS with one-error code: `4 > 1` violates `l ≤ d` | matches Thm 5, Thm 4, (7.1) | none |
| 3.3 noise model | `‖E − 1‖ ≤ η` in full norm | `E′ = E − (1−η)·1`, `‖E′‖ ≤ 2η`, as source (8.2) | consistent with conventions | none |
| 3.4 transfer | `S, δ, η, t` real, `S > 0` | `η < (t−δ)/S ⇒ Sη + δ < t`; closes by `linarith` with three hypotheses unused | true, padding | C01 |
| headline: Solovay–Kitaev | probe statement on `Matrix.specialUnitaryGroup` | elaborates, `sorry` only | statable, absent | R05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumFoundations §6.1 | yes | yes | tensor products and partial trace, general Hilbert spaces |
| 0.2 | CStarAlgebras §4.1, §4.3 | yes | yes | CP maps; Choi and Kraus on matrix algebras |
| 0.2 | QuantumFoundations §2.1, §2.3 | yes | yes | finite POVMs; instruments and Lüders operations |
| 2.1 | RepresentationTheory.LieGroups §0.4, §2.3 | yes | yes | matrix exponential; special unitary group as closed matrix group |
| 3.1 | QuantumErrorCorrection §2.1–2.2 | yes | yes | any finite index type |
| 3.1 | QuantumErrorCorrection §2.3, §3.1–3.3, §4.1, §4.2 | yes | no | qubits and binary codes only: R01 |

- Source locators checked against the text: 21 in Aharonov–Ben-Or (arXiv v1), 8 in Dawson–Nielsen (arXiv v2); all agree with the README's statements.
- Library declarations opened at the pin: `Matrix.specialUnitaryGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean`), `TauCeti.matrixLpGauge` and five companions (`TauCeti/Analysis/CStarAlgebra/Matrix/Schatten.lean`), `TauCeti/Analysis/CStarAlgebra/Kraus.lean`, `Matrix.partialTraceRight` (`TauCeti/LinearAlgebra/Matrix/Trace/Partial.lean`), `Mathlib/Computability/TuringMachine/`.
- Cross-roadmap citations resolved on main: 15 section citations in 4 roadmaps, 6 of them not stating what is used (R01).
- Dependency check: `depcheck: 41 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. All four suppliers are on main.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; `#check` types of both declarations compared with README 1.2 and 3.4, no binder lost. One-tactic probe: `compilation_threshold_transfer` closes; `composition_error` proved in five lines.
- Automatic checks: all passed; changes outside the folder are only the pull request's two other roadmap folders.
- Downstream use: Solovay–Kitaev length bound, 5 clauses: instruction set → 2.1; density → 2.1; word and length → 2.1; operator distance → Conventions and Mathlib; exponent → 2.2. Statable (R05).
- Downstream use: local-noise threshold (3.3, consumed by TopologicalQuantumComputationAndBraidUniversality), 7 clauses: circuit and locations → 1.1; noise tensor of local channels → 0.2, 0.3; computation code → 3.1; qudit error basis and CSS over `𝔽_p` → no provider (R01); r-simulation → 3.2; output error → 1.2, 1.3; overhead → 3.3.

Overlap check: read NEXPNotSubsetPPoly, FiniteGroupLatticeAnyons, QuantumErrorCorrection, AlgebraicCircuitsAndValiantsClasses; nothing shared with the first, second and fourth; QuantumErrorCorrection owns qubit codes only and excludes qudit codes (R01). Beyond the lists: trace norm owned by OperatorTheory/OperatorIdeals, its contraction by TraceInequalitiesAndQuantumEntropy (R04), polynomial time by SatisfiabilityComplexity (C04).

Source independence: 9 passages compared with 2 sources, none shared; largest share AharonovBenOr99, the larger part of the statements of Layer 3 (the README gives no per-statement locators, 2 reference entries in all); contents compared with AharonovBenOr99: independent (3.1 merges its §3.5, §5 and §6; 3.2 merges §7.2–7.6 and §8.2; the order 3.1 → 3.4 is forced by the `*Needs:*` lines).

Research link: Layer 2 is the Solovay–Kitaev theorem as in Dawson–Nielsen (2005); Layer 3 is the threshold theorem of Aharonov–Ben-Or (1999) for general local noise and its transfer to arbitrary universal gate sets; the sibling roadmap on braid universality consumes both. Rests on the two sources read and the README summary.

## Not verifiable

- The proofs of the gadget theorems of Aharonov–Ben-Or (Theorems 4, 5, 9) were read as statements only; their internal steps were not audited.
- The published versions of the two sources were not compared with the arXiv versions read; the README cites the arXiv versions.

## Source issues

- **Error** in DawsonNielsen05 at §5.2, Lemma 2, eq. (24), with Lemma 3, eq. (32), and eq. (33), printed pp. 11–13: the source says Hermitian F, G with [F,G] = iH make the group commutator of exp(iF), exp(iG) approximate exp(iH); it should be [F,G] = −iH, since Lemma 3's commutator approximates exp(−[F,G]); affects the proof.

## For the human reviewers

- Scope: the subject is quantum circuit compilation and fault tolerance (topic `math.MP`); both sources are cited by arXiv identifier only (quant-ph/9906129, quant-ph/0505030), with no published version named in the references.
- Not refereed: section 2.3 (bit-complexity of the compiler) has no source that proves it; the README says so in its references. See R03.
- The description states that the author ran no Lean locally and made no independent audit of the gadget proofs; the file elaborates at this head.
