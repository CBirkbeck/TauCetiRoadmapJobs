# Review of TopologicalQuantumOrderAndSpectralStability (pull request #6798 at 9684c7a)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings, none of them a false theorem. The main spectral-band theorem can be written against the pinned libraries but `Suggested.lean` does not state it; three sections restate what the same pull request places in OperatorAlgebraDynamics, whose second-order section in turn uses a notion defined only here; and two clauses of §1.2 (the geometric bound for local codes, and the code distance for qudit sites) have no statement or no owner. There are three small corrections and two format notes. The corrected sign and Hermiticity conventions for the spectral-flow generator were recomputed and are right. Nothing but the usual scope and licence reading is left to a human.

## R01 (P2) — The spectral-band theorem of §3.5 is statable at the pins and `Suggested.lean` does not state it

The file is the roadmap's acceptance test, and its three theorems are one corollary of TQO-2 and two facts about conjugation by a unitary. None of the headline results (the band theorem of §3.5, the band transport of §4.1, the toric application of §5.1) is stated, and the module docstring says only that the signatures "do not implement Hamiltonian flow or prove the spectral-stability theorem", without saying that the theorem cannot be stated or which carrier is missing.

It can be stated. I wrote it against the pinned Mathlib and Tau Ceti and it elaborates with `sorry` as the only warning. It needs two small definitions beyond the two already in the file: the periodic cube `{y | ∀ i, (y i - x i).val < r}` in `Fin D → ZMod L`, and a predicate "P is the Hermitian idempotent whose range is the intersection of the kernels of the included terms with support in B". Everything else is native: `TauCeti.QuantumSpin.inclusion` and `partialTrace` along `Finset.subset_univ`, `Matrix.PosSemidef` for `G` and `G * G - G`, the operator norm of `Matrix.Norms.L2Operator`, and `spectrum ℝ`. The conclusion reads

    ∃ E : ℝ, ∀ lam ∈ spectrum ℝ (∑ x, ι _ (G x) + ∑ r ∈ Finset.Icc 1 L, ∑ x, ι _ (V r x)),
      ∃ k ∈ spectrum ℝ (∑ x, ι _ (G x)),
        |lam - E - k| ≤ c₁ * J * k + C * (L : ℝ) ^ p * Real.exp (-c₂ * (L : ℝ) ^ (3 / 8 : ℝ))

with `J₀ c₁ c₂ C p L₀` quantified before `L`, `S`, `G`, `V`. Writing it showed three things the prose of §3.5 leaves to "the stated Hamiltonian family": the bound `Fintype.card S ≤ d` on the local dimension, the threshold `L₀ ≤ L`, and the position of the collar block (the cube of side `r + 2` at corner `x − 1`). The smallest change is to add this theorem with its two definitions and to say in §3.5 which of the constants depend on `d`, `D`, `μ` and `c`. If you judge §4.1 or §5.1 not statable, the docstring should name each and the carrier it lacks.

## R02 (P2) — §§2.2, 4.1 and 4.2 state again what this pull request gives to OperatorAlgebraDynamics, and D9.SecondOrder depends on a definition that exists only in §2.1

An implementer cannot tell which roadmap proves the second-order remainder bound or the transport identity, and the supplier section cannot be proved without this roadmap.

§2.2 asks to "construct e^S O e^(−S) and its second-order remainder" and to recover, in dimension two, the hypotheses α,β≥6 and the output `cr e^(−μr/2)`. OperatorAlgebraDynamics D9.SecondOrder, added by the same pull request, asks for the same remainder `R_S(O)` and the same `(cJK²,μ/2,−1)`-decaying conclusion under α,β≥6 (both are Lemma 6.1 of the source). §4.1 asks to prove `P(s)=U_sP(0)U_s†`, `P′=[A_s,P]` and composition of parameter paths; D9.SpectralFlow asks to prove "P′=[A_s,P], hence P(s)=U_sP(0)U_s†, and parameter-path composition". §4.2 asks for quasi-locality of `U_s` and `U_s†` and for supported approximants of the generator; D9.SpectralFlow asks for the same.

In the other direction, D9.SecondOrder is phrased with "(K,μ,α)-decaying" decompositions. OperatorAlgebraDynamics defines that notion nowhere (the word occurs only in D9.SecondOrder); it is §2.1 of this roadmap (Definitions 4.1–4.2 of the source). So §2.2 needs D9.SecondOrder and D9.SecondOrder needs §2.1 of its consumer.

Give each object one owner. The smallest change that I can see: move the definition of a decaying local decomposition (the part of §2.1 that D9.SecondOrder uses) into D9.LiebRobinson, keep the general statements in D9, and reduce §§2.2, 4.1 and 4.2 to what is special here, namely the application to `H_s=H₀+sV` with the band of §3.5, the verification of the weighted per-site hypotheses for `H₀` and `V`, and the dimension-two constants as used in §3.4.

## R03 (P2) — The "stronger source geometric bound" of §1.2 is not stated, the cited source does not prove it, and in dimension D≠2 it is not linear in the distance

§1.2 says: "For local stabilizer codes develop the cleaning/union argument giving the stronger source geometric bound, with its locality assumptions", with source "BHM subs:stabilizer, subs:unstable". A reader cannot tell what is to be proved. In Bravyi–Hastings–Michalakis the bound appears only as a remark (Remark 1 of §2.2 and the paragraph before Lemma 2.1 in §2.3): TQO-1 holds for `L* = Ω(d)`, with the proof referred to Bravyi–Poulin–Terhal, arXiv:0909.5200. There the result is Corollary 1 with the Disentangling Lemma (Lemma 1) and the union Lemma 2: for a code given by commuting projectors of range `w` (not only stabilizer codes) a square block of side `R` is correctable once its boundary layer of about `cwR` sites has fewer than `d` sites, so `R ≥ d/(cw)` in dimension two; the same paper notes that in dimension D the condition is `|∂M| < d`, that is `R^(D−1) ∼ d`.

Since the Conventions fix an arbitrary dimension D≥1, the linear bound is the two-dimensional case only. State the target with its hypotheses and conclusion (for instance: commuting projectors with supports in cubes of side `w`; every cube whose boundary layer of thickness `w` has fewer than `d` sites is correctable, hence satisfies TQO-1), cite Bravyi–Poulin–Terhal for it with those locators, add that paper to the References, and say that the linear form `L* ≥ d/(cw)` is the case D=2.

## R04 (P2) — The distance used in §1.2 has no supplier for sites that are not qubits, and the section that defines it for qubits is not in the Needs line

§1.2 says "For an arbitrary code derive TQO-1 when the block contains fewer than the code distance many sites (r^D<d in the unit-qudit cube model)" and needs QuantumErrorCorrection §§1.1–1.4 and 3.1–3.3. In QuantumErrorCorrection the distance is defined only for codes on `n` qubits, through the weight of Pauli operators (its Conventions and §2.3, `DetectsUpTo`), and the statement actually used, that a code detecting Pauli errors of weight at most `t` detects every operator acting on at most `t` qubits, is the bullet of §2.3 after `isCorrectable_pauliOp_iff`. §2.3 is not cited, and for a site with a local space of dimension other than a power of two no roadmap defines a distance, so "unit-qudit" has no referent.

Either add QuantumErrorCorrection §2.3 to the Needs line and restrict the clause to sites that are finite sets of qubits (with the coarse-graining of qubits into sites made explicit, as §5.1 does), or define here the distance of a subspace of the site tensor product as the least `d` such that some operator supported on `d` sites is not detectable in the sense of QuantumErrorCorrection §2.1; the clause is then immediate from the definition and its content is the comparison with the Pauli-weight distance for qubit sites.

## C01 — The source locators are labels of the TeX file, which a reader of the arXiv or the journal version cannot see

Every `Source:` line cites labels such as "lemma:relb", "corol:tqo3", "flow1–flow4", "DlocBnd". They are not printed in the paper. The numbering of arXiv:1001.0344v1, which I read, gives: §0.2 ↔ §2.1, equations (2.1)–(2.3); §1.1 ↔ §2.2 (TQO-1, TQO-2) and Corollary 2.1; §1.2 ↔ Lemma 2.1 in §2.3 and §2.4; §2.1 ↔ Definitions 4.1–4.2 and Lemmas 4.2–4.3; §2.2 ↔ Lemmas 4.1, 6.1 and 6.2; §2.3 ↔ (3.1) and Lemma 3.1; §3.1 ↔ Lemma 3.2 and Corollaries 3.1–3.2; §3.2 ↔ Lemma 5.1, Propositions 5.1–5.2, equations (5.4), (5.11)–(5.19); §3.3 ↔ Corollary 5.1 and Lemma 4.2; §3.4 ↔ (4.2)–(4.6), (4.17)–(4.20), (4.26)–(4.29); §3.5 ↔ Theorem 1; §4.1 ↔ (7.2)–(7.7) and Lemma 7.1; §4.2 ↔ (7.12)–(7.17) and Lemma 7.2; §4.3 ↔ (7.9)–(7.11). The Kitaev entry of the References has no locator at all. Use these numbers (or the published article's, saying which version is cited).

## C02 — `dressed_mul` and `dressed_commute` each follow from one Mathlib lemma, and `dressed` is Mathlib's conjugation automorphism

`dressed U O` is definitionally `Unitary.conjStarAlgAut ℂ (Matrix ι ι ℂ) U O` (the equality elaborates by `rfl`); `dressed_mul` is closed by `exact map_mul (Unitary.conjStarAlgAut ℂ (Matrix ι ι ℂ) U) O R` and `dressed_commute` by `exact h.map (Unitary.conjStarAlgAut ℂ (Matrix ι ι ℂ) U)`. As targets they ask an implementer for nothing. Mark them as sanity checks, or replace them by a statement of §4.3 with content, for instance the quasi-local approximation of a dressed operator supported in a region. The corollary `annihilates_local_of_reducedKernelsAgree` is a real target: it is true for all positive semidefinite `P`, `Q` (both sides are equivalent to `O` vanishing on the range of the reduced operator) and no single tactic closes it.

## C03 — §0.1 asks to prove facts the pinned Tau Ceti already has, and the contract "From Mathlib and Tau Ceti" names no declaration

§0.1 lists "support enlargement, disjoint commutation, normalized partial-trace expectations" among the things to prove. At the pin, `TauCeti.Analysis.CStarAlgebra.QuantumSpin.LocalAlgebra` has `TauCeti.QuantumSpin.inclusion_inclusion`, `commute_inclusion_inclusion`, `partialTrace`, `partialTrace_inclusion`, `expectation`, `expectation_expectation` and `Matrix.PosSemidef.quantumSpinPartialTrace`. Name these in the supplier contract and keep in §0.1 only what is new (the norm contraction of the expectation, the cube geometry and counting, the bounded-dimension adapter).

## N01 — "the same-PR D9.LiebRobinson" in the supplier contracts refers to the pull request; a reader a year on needs only the section names.

## N02 — The definitions `IsLocallyIndistinguishable` and `ReducedKernelsAgree` do not use `[Nonempty S]` (it is dropped from their elaborated types, harmlessly), and the theorem carries it and `[DecidableEq S]` without need.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 supports | disjoint regions; Λ ⊆ Λ′ ⊆ Λ″ | pin has `commute_inclusion_inclusion`, `inclusion_inclusion`, `expectation` | already in Tau Ceti | C03 |
| 0.2 `G_A²≥G_A` ⇒ `H₀≥ΣQ_A` | eigenvalue g of G_A: g²≥g, g≥0 | g=0 or g≥1, so G_A≥Q_A; projector case g∈{0,1} gives integer spectrum | true | none |
| 1.1 TQO-2 corollary (Lean) | P,Q PSD; A=∅; P=0 | (O⊗1)P=0 ⇔ Oρ_A=0 ⇔ range ρ_A ⊆ ker O; A=∅: tr P=0 ⇔ P=0; P=0: ρ=0, kernel everything, forces Q=0 | true for all PSD P,Q | none |
| 1.1 TQO-1 scalar | P=0; rank P=1 | P=0: every c works (uniqueness needs P≠0, as stated); rank 1: POP=⟨ψ,Oψ⟩P | true | none |
| 1.2 stabilizer criterion | G(A) vs G_B(A) | reduced P ∝ projector of G(A); reduced P_B ∝ projector of G_B(A); kernels equal ⇔ groups equal | matches Lemma 2.1 | none |
| 1.2 distance clause | standard d vs source Remark 1 | standard: weight<d detectable, so r^D<d; source uses r²≤d with erasure-of-d convention | true for qubits; unowned for qudits | R04 |
| 1.2 geometric bound | D=2, D=3 | BPT: boundary layer cwR<d ⇒ R≥d/(cw); D dims R^(D−1)∼d | not stated; linear only for D=2 | R03 |
| 1.2 controls | modified toric; Ising | H′ ground space = toric (TQO-1 holds), field h∼4/N_p moves ground sector; Ising: rank P=2, Z_i not scalar on P | as source §2.4 | none |
| 2.1 decay | Def 4.2 | ‖V_(r,A)‖ r^α e^(μr) ≤ J; reset: J′=cJ^(1−ε), rate reduced | matches | none |
| 2.2 commutator, remainder | Lemma 4.1 vs 6.1 | commutator needs α,β≥4 → (cKJ,μ); remainder needs α,β≥6 → (cJK²,μ/2,−1) | README's 6 and μ/2 are the remainder's | R02 |
| 2.3 relative bound | H₀=0; b=0; λ₀<0 | H₀=0 ⇒ W=0; b=0 ⇒ W=0; H₀≥0 keeps [λ(1−b),λ(1+b)] ordered | true | none |
| 3.1 block-diagonal bound | Lemma 3.2 | b=O(wq²), G≤H₀² from one unit of energy per defect | matches | none |
| 3.2 map E_A | norm | two terms with orthogonal ranges and supports, QH₀(A)≥Q ⇒ ‖E_A(O)‖≤‖O‖ | true | none |
| 3.3 reset | Lemma 4.2, Cor 5.1 | degree raised by α at cost J→cJ^(1−ε), μ→μ−δ | matches | none |
| 3.4 flow | (4.17)–(4.20) | J(k+1)≤c₁J(k)^(2(1−ε)); μ halves minus a J^ε term; ε=0 excluded | matches | none |
| 3.5 band theorem | k=0; projector vs general G | k=0 band of width 2δ; k∈spec H₀; δ=poly(L)·exp(−c₂L^(3/8)) | matches Theorem 1; a trial statement elaborates | R01 |
| 4.1 generator sign | H_s=[[0,s],[s,1]] at s=0 | A_ij=−H′_ij/(E_i−E_j): A=[[0,1],[−1,0]]; [A,diag(1,0)]=[[0,−1],[−1,0]]; P′ from eigenvector (1,−s): [[0,−1],[−1,0]] | README convention right; source sign wrong | none |
| Conventions filter | F=i(sign/2−∫φ) | F odd imaginary ⇒ ∫F·X anti-Hermitian; F̂(ω)=−∫f sin(ωt)=−1/ω; exponential tail would make F̂ analytic through ω=0, impossible | true | none |
| 4.2 quasi-locality | (7.12), (7.16) | ‖D_s(Z)‖≤(∫|F|)‖V_Z‖; (7.12) needs bounded ‖H₀,Z‖, not implied by G²≥G | matches | R02 |
| 4.3 dressed operators | Lean `dressed` | `rfl` to `Unitary.conjStarAlgAut`; `map_mul`, `Commute.map` close both | padding | C02 |
| 5.1 toric TQO-2 | Z-type stabilizer in a square A | c=∂F; F or its complement lies in plaquettes meeting A when the complement of A is connected | true with the size exceptions the text keeps | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | OperatorAlgebraDynamics D9.Core | yes, at this head | yes | local algebras, inclusions, partial traces |
| 1.1 | QuantumErrorCorrection §§2.1–2.2 | yes, main | yes | `IsDetectable`, Knill–Laflamme |
| 1.2 | QuantumErrorCorrection §§1.1–1.4, 3.1–3.3 | yes, main | partly | distance is §2.3, qubits only (R04) |
| 2.2 | OperatorAlgebraDynamics D9.LiebRobinson, D9.SecondOrder | yes, at this head | yes, and restated here | R02 |
| 4.1 | OperatorAlgebraDynamics D9.SpectralFlow | yes, at this head | yes, and restated here | R02 |
| 4.2 | OperatorAlgebraDynamics D9.LiebRobinson, D9.SpectralFlow | yes, at this head | yes, and restated here | R02 |
| 5.1 | FiniteGroupLatticeAnyons §§0.1–0.2, 1.1–1.2, 2.2, 4.2 | yes, open head | yes | C₂ model, CSS comparison, distance k, ribbons |
| 5.1 | QuantumErrorCorrection §§3.1–3.3, 4.1–4.2 | yes, main | yes | stabilizer and CSS codes |

- Source locators checked against the text: 15 sampled targets against arXiv:1001.0344v1 (Theorem 1; §§2.1–2.4; Lemmas 3.1, 3.2, 4.1–4.3, 5.1, 6.1, 6.2, 7.1, 7.2; Corollaries 2.1, 3.1, 3.2, 5.1; Propositions 5.1, 5.2), plus Bravyi–Poulin–Terhal Corollary 1, Lemmas 1–2, and EGNO §8.27.13 (exists, "Modular categories and anyons").
- Library declarations opened at the pin: `TauCeti.QuantumSpin.inclusion`, `partialTrace`, `expectation`, `commute_inclusion_inclusion`, `inclusion_inclusion`, `Matrix.PosSemidef.quantumSpinPartialTrace` (TauCeti/Analysis/CStarAlgebra/QuantumSpin/LocalAlgebra.lean); `TauCeti.QuantumSpin.Interaction` (Interaction.lean); `Unitary.conjStarAlgAut` (Mathlib/Algebra/Star/UnitaryStarAlgAut.lean).
- Cross-roadmap citations resolved: 8 rows above; QuantumErrorCorrection and OperatorAlgebraDynamics on main, FiniteGroupLatticeAnyons at its open head.
- Dependency check output: `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (three). `#check @name` types of the six declarations compared with the README: both definitions lose `[Nonempty S]` (N02), nothing else changes.
- One-tactic probe: `dressed_mul` and `dressed_commute` close with one lemma each; `annihilates_local_of_reducedKernelsAgree` does not close with `simp_all`.
- Automatic checks: all passed on this head; no change outside the two folders of the pull request.
- Ownership search over main and the open heads for Lieb–Robinson bounds, quasi-adiabatic continuation, relative bounds and the TQO conditions: no other owner (LatticeTransferMatrixZ2Gauge and OpenTightBindingChain cite Lieb–Robinson for context only; UnboundedOperators' relative bounds are the unbounded Kato–Rellich setting).

Downstream use: spectral-band theorem (§3.5, Theorem 1 of the source), 9 clauses: periodic lattice → §0.1 (cube definition as in R01); local spin algebra and inclusion → Tau Ceti `inclusion`; commuting positive terms with `G²≥G` → §0.2, `Matrix.PosSemidef`; ground projectors P, P_B → §0.2; TQO-1 → §1.1 `IsLocallyIndistinguishable`; TQO-2 → §1.1 `ReducedKernelsAgree`, `partialTrace`; scale `L*≥cL` → Conventions; decaying perturbation → §2.1, operator norm of `Matrix.Norms.L2Operator`; spectrum inclusion with shift → `spectrum ℝ`. All provided; the statement itself is absent from the Lean file (R01).

Downstream use: band transport and dressed operators (§§4.1–4.3), 4 clauses: isolated band → §3.5; unitary `U_s` → OperatorAlgebraDynamics D9.SpectralFlow; quasi-locality → D9.SpectralFlow and §4.2 (two owners, R02); dressed operators → `Unitary.conjStarAlgAut`.

Downstream use: toric stability (§5.1), 4 clauses: C₂ model and CSS code → FiniteGroupLatticeAnyons §§0.2, 1.2; TQO-1 → §1.2 and QuantumErrorCorrection §2.3 (uncited, R04); TQO-2 → §1.2 stabilizer criterion; conclusion → §3.5, Layer 4.

Overlap check: read FiniteGroupLatticeAnyons, TopologicalQuantumComputationAndBraidUniversality, QuadraticMajoranaHamiltonians; nothing shared (FiniteGroupLatticeAnyons places perturbative stability outside its scope and owns the toric model and ribbons, which this roadmap cites). The shared objects are with OperatorAlgebraDynamics in this same pull request: second-order conjugation and exact spectral flow, owner OperatorAlgebraDynamics D9 (R02).

Source independence: 9 passages compared with 2 sources (the TQO definitions, the stabilizer criterion, the relative-bound lemma, the flow recurrences, the filter and generator, the dressed operators, the toric control, the Conventions paragraph on norms, the Lean docstrings), none shared; largest share BHM (arXiv:1001.0344v1), all but two of the README's source locators; contents compared with BHM: independent (Layer 2 draws on §§3.1, 4.2 and 6, Layer 3 on §§3.2, 4.1, 4.3 and 5, not in the source's order).

Research link: Layer 3 is the stability theorem of Bravyi–Hastings–Michalakis (2010) for frustration-free commuting Hamiltonians with topological order; Layer 4 is the exact quasi-adiabatic continuation of Hastings and Osborne as used there; Layer 5 applies both to Kitaev's toric code. Rests on the README's sources and the text of the first, which I read.

Scope: mainstream mathematics — mathematical physics with theorems: Bravyi, Hastings, Michalakis, J. Math. Phys. 51, 093512 (2010), carries every headline target (journal reference read on the arXiv record of 1001.0344; text read in v1).

## Not verifiable

- The claim of the pull request's description that 51 TeX labels resolve: the labels are not in the PDF I could read (C01).
- §3.5 in dimension D≠2: the source proves D=2 and asserts the general case; the exponent 3/8 for other D rests on the source's Theorem 1 as stated, not on a written proof.
- Kitaev's paper was not opened: the README cites it without a locator and relies on FiniteGroupLatticeAnyons for the construction.

## Source issues

- **Error** in BHM10 at §7.1, after equation (7.3), printed page 34: the source says the operator D_s of (7.2) is anti-Hermitian; it should be Hermitian, since a filter with real odd transform −1/ω is purely imaginary and D_s carries a further factor i; affects the proof.
- **Error** in BHM10 at equation (7.7), printed page 35: the source passes from the perturbation-theory sum with coefficient 1/(E_i−E_j) to minus the filtered matrix element; by (7.8) that element already equals the coefficient, so the minus sign is wrong and the derivative is −i[D_s,P]; affects the proof.
- **Misprint** in BHM10 at Remark 1 of §2.2, printed page 9: the source defines the distance as the smallest d such that erasure of any d particles is correctable; it should be the largest such number (plus one, in the usual convention); affects nothing.
- **Misprint** in BHM10 at the proof of Lemma 4.1, printed page 19: the source calls a pair of squares with nonempty intersection non-overlapping; it should say overlapping; affects nothing.

## For the human reviewers

- Licence: the README says its locators were taken from the TeX source of arXiv:1001.0344v1 (`long_proof.tex`); arXiv's default licence permits reading, and no passage is reproduced. Nothing else to settle.
