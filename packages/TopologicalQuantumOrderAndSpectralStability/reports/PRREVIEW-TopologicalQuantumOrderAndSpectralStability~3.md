# Review of TopologicalQuantumOrderAndSpectralStability (pull request #6798 at d529692)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, neither a false theorem. The repair that moved the generic locality calculus to OperatorAlgebraDynamics left the commutator lemma for decaying decompositions (Lemma 4.1 of the source, used at every step of the flow) stated in neither roadmap, and §§0.1 and 2.1 still ask for the periodic cubes, their counting and the sum, collar and per-site estimates that D9.LiebRobinson now asks for. The four findings of the previous review are otherwise repaired, and the spectral-band theorem now stated in `Suggested.lean` agrees with §3.5 and with Theorem 1 of the source. There are three small corrections and three format notes; nothing beyond the usual scope and licence reading is left to a human.

## R01 (P2) — The commutator lemma for decaying decompositions is stated nowhere: §2.2 hands it to D9.SecondOrder, which does not state it

The flow of §3.4 and the recursion of §3.2 cannot be carried out without it. The source's raw perturbation is `Ṽ = [S,V] + ω(H)`, equation (4.23), and the first term is bounded by Lemma 4.1: if `S` is (K,μ,α)-decaying and `V` is (J,μ,β)-decaying with α,β≥4 (dimension two), then `[S,V]` has a (cKJ,μ)-decaying decomposition on squares of side `p+q`. The same lemma gives the decomposition of `[S⁽ⁱ⁾,W]` in the proof of Lemma 5.1 and the bound on `W⁽ⁱ⁾` in Corollary 5.1.

§2.2 is titled "Local commutators and second-order conjugation" and cites Lemma 4.1 as its source, but its text only applies D9.SecondOrder and says "The generic commutator/exponential construction and second-order theorem have their sole owner in D9.SecondOrder" (lines 181–183). I read D9.SecondOrder and D9.LiebRobinson at this head: D9.SecondOrder states the remainder `R_S(O)=exp(S)O exp(−S)−O−[S,O]` and its (cJK²,μ/2,−1) bound under α,β≥6, and D9.LiebRobinson states sums, restriction, collar and per-site conversion. Neither states a bound for `[S,O]` itself, and the hypothesis α,β≥4 appears in neither roadmap.

The smallest change: state the lemma in §2.2 with its hypotheses and conclusion (for the fixed-D form, the count of sub-cubes of a cube of side `p+q` replaces the exponent 4 by the dimension-dependent one, which the section should give), or state it in D9.SecondOrder and cite it; then the sentence on sole ownership is true.

## R02 (P2) — §§0.1 and 2.1 still ask for constructions and estimates that D9.LiebRobinson asks for

An implementer cannot tell in which roadmap the periodic cube and the calculus of decaying decompositions are to be built. D9.LiebRobinson, in this pull request, defines the decomposition over "the specified periodic r-cube", asks to "Prove sums, restriction, collar and per-site conversion estimates using volume-independent counting", and "For periodic cubic lattices prove the shell/counting estimates in each fixed dimension". §0.1 asks to "Construct periodic cubic blocks, embedded proper blocks, collars" and to prove "covering and counting estimates uniformly in lattice size" (lines 68–70); §2.1 asks to "Develop finite range, sums, collar enlargement, support truncation" and to "Prove conversion between per-block bounds and weighted per-site bounds" (lines 161–164). The cube, its counting, sums, collar enlargement and the per-site conversion each have two owners. This is what remains of the previous review's finding on single ownership; §§2.2, 4.1 and 4.2 are now applications only.

The smallest change: in §§0.1 and 2.1 say which of these are taken from D9.LiebRobinson and keep as this roadmap's own only what that section does not state: properness and wraparound of collared blocks at the TQO scale, the truncation at `L*` with its volume-bound remainder, the degree reset of Lemma 4.2 and the idle-layer form of Lemma 4.3. If instead the cube is to be this roadmap's, D9.LiebRobinson cannot name it, and its statement needs its own carrier.

## C01 — The module docstring leaves open whether the band transport is statable, and the ground-band rank of §3.5 can be stated with what the file already has

The docstring says of §§4.1 and 5.1 that "These omissions do not assert that either theorem is unstatable". For §5.1 the reason given is a missing carrier (the toric model of FiniteGroupLatticeAnyons is in no pinned library), which is what a reader needs. For §4.1 the reader is not told whether the statement can be written. One clause can: that the number of eigenvalues of `H₀+V` in `[E−δ, E+δ]`, counted with multiplicity, equals the rank of `P`. A trial statement `(Finset.univ.filter fun i => |hH.eigenvalues i − E| ≤ δ).card = P.rank`, with `hH : H.IsHermitian`, elaborates against the pinned Mathlib. `spectral_band` alone does not give it: a spectrum contained in the bands does not say that the lowest band is occupied. Would you add it as a second conclusion or a companion theorem, and say in the docstring that the quasi-local unitary of §§4.1–4.2 waits for the spectral-flow construction of D9.SpectralFlow, which no pinned library has?

## C02 — Corollary 5.1 of the source is on printed page 28, not 29

The source line of §3.3 (line 250) reads "BHM v1 Corollary 5.1, p.29". In arXiv:1001.0344v1 the corollary is stated on page 28 and its proof ends on page 29. Write "pp.28–29".

## C03 — Two Needs lines list a second section of OperatorAlgebraDynamics with no sign of its own

In §2.2 (lines 185–186) and §4.2 (lines 340–341) the lines read "TauCetiRoadmap.OperatorAlgebraDynamics D9.LiebRobinson, D9.SecondOrder" and "… D9.LiebRobinson, D9.SpectralFlow". The repository's reader of these lines takes the second id as OperatorAlgebraDynamics's only by a fallback for bare lists; I ran it on the README and both edges are read today. The form the tools read without the fallback is `TauCetiRoadmap.OperatorAlgebraDynamics §§D9.LiebRobinson and D9.SecondOrder` (checked on a copy of the line).

## N01 — The README names the library declarations of §0.1 and the supplier contract without code font, and names none of `spectral_band`, `cube`, `fullTerm`, `IsLocalGroundProjector`, `IsLocallyIndistinguishable`, `ReducedKernelsAgree`; "The prototype" in §3.5 is the Lean statement, and saying so with its name would let a reader match the two.

## N02 — `FullConfiguration` in `Suggested.lean` has no docstring.

## N03 — The README has no Check. Two that would earn their place: for TQO-2 on the toric code, the product of the four plaquette operators of a 2×2 block of plaquettes is a stabilizer supported on its boundary edges and is generated inside the block, while for the modified Hamiltonian of §1.2 a single plaquette operator supported in `A` is not generated by the pair terms in the collar; and the 2×2 sign check of the generator, which at present lives only in D9.SpectralFlow.

## Verified sound

Previous findings at this head. R01 (band theorem absent from the Lean file): repaired, `spectral_band` with `cube`, `fullTerm`, `IsLocalGroundProjector`; the remainder is C01. R02 (two owners): partly; §§2.2, 4.1, 4.2 are applications, "this section owns the Hamiltonian-flow application and support adapter"; remainder is R02, and the repair opened R01. R03 (geometric bound): repaired, §1.2 lines 133–143 state the commuting-projector bound with the D=2, D≥2 and D=1 cases and cite BPT. R04 (distance for qudits): repaired, §1.2 lines 124–131 define the site-weight distance through QuantumErrorCorrection §2.1 and cite §2.3. C01 (TeX labels): repaired, printed locators throughout (one page slip, C02). C02 (padding): repaired, both marked as sanity checks and proved. C03 (Tau Ceti declarations): repaired, named in §0.1 and the contract. N01, N02: repaired.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 supports | named declarations at the pin | `inclusion_inclusion`, `commute_inclusion_inclusion`, `partialTrace_inclusion`, `expectation_expectation`, `quantumSpinPartialTrace` all present | cited, not restated | R02 for the cubes |
| 0.2 `G²≥G` | eigenvalue g | g²≥g, g≥0 ⇒ g=0 or g≥1; `G≥Q`; projectors give integer spectrum | true | none |
| 1.1 TQO-1, TQO-2 | P=0; rank 1; smaller block | P=0 any c; rank 1 scalar automatic; operators on A′⊆A are operators on A | matches §2.2, Cor 2.1 | none |
| 1.1 Lean corollary | one-tactic probe | `simp_all`, `rfl`, `exact?` leave the goal open | real target | none |
| 1.2 stabilizer criterion | G(A) vs G_B(A) | reduced projectors of the two groups; kernels equal iff groups equal | Lemma 2.1 | none |
| 1.2 site distance | rank P ≤1; whole lattice | rank ≤1: all detectable, d=+∞; rank ≥2: rank-one projector on a code vector not detectable, d≤\|Λ\| | consistent | none |
| 1.2 BPT bound | induction on side m; m≤2w; D=1,2,3 | inner cube m−2w: layer B′C′ ≤ \|∂M\| <d, ∂⁺M′ ⊆ C′ <d; base m≤2w is inside its own layer; D=1 layer 4w; D=2 ~cwR; D: wR^(D−1) | true as stated | none |
| 1.2 controls | H′ with field h | sectors cross at h=1/N_p (N_p even); Ising rank 2, TQO-1 fails | as §2.4 | none |
| 2.1 decay class | Def 4.2 | ‖V_(r,A)‖ r^α e^(μr) ≤ J, same as D9.LiebRobinson | duplicated estimates | R02 |
| 2.2 commutator | Lemma 4.1 vs D9 | α,β≥4 → (cKJ,μ); D9.SecondOrder has only R_S(O), α,β≥6 | unowned | R01 |
| 2.3 relative bound | b=0; λ₀=0 | b=0 ⇒ W=0; kernel of H₀ in kernel of W; intervals ordered for λ≥0 | Lemma 3.1 | none |
| 3.1 block-diagonal bound | Lemma 3.2 | b=O(wq²) from box counting, Cor 2.1 | matches | none |
| 3.2 map E_A | (5.14), (5.17) | `Q_A H₀(A)⁻¹` on the complement of the local kernel; `Q_A H₀(A) ≥ Q_A` gives norm ≤1 | matches | none |
| 3.3 reset | Lemma 4.2, Cor 5.1 | J′=cJ^(1−ε), μ′=μ−J^(ε/α); J̃_d ≤ cJ/(1−cJ_d) | matches; page | C02 |
| 3.4 flow | θ=2(1−ε), decay b^n | θ^n = L b^n ⇒ exponent log θ/(log θ−log b) → 1/2 as θ→2, b→1/2; 3/8<1/2 | README's choice sound; source (4.29) has √L | none |
| 3.5 / `spectral_band` | \|S\|=1; J=0; cL<1; r=L; c>1/4 | \|S\|=1: G=0, E=ΣV; J=0: E=0; cL<1 excluded by L₀; r=L terms ≤ L^D J e^(−μL) inside δ; larger c implies c=1/4 | README = Lean = Theorem 1 with `g`, `d` explicit | C01 |
| 3.5 bound g on ‖G_x‖ | source proof §4.3 | H=H₀+W+V taken (c,μ,β)-decaying with c=O(1): needs bounded ‖G_A‖ | hypothesis needed | none |
| 4.1 generator sign | H_s=[[0,s],[s,1]] | A_ij=−H′_ij/(E_i−E_j); [A,P]_ji = H′_ji/(E_i−E_j) = first-order P′; G=−iA, D=iA both Hermitian, iG=−iD=A | conventions agree in Conventions, §4.1 and References | none |
| 4.2 hypotheses | N_μ for decaying V | Σ_r r^(2D) J e^(−(μ−μ′)r) finite for μ′<μ; bound on ‖G_A‖ separate | consistent with D9.LiebRobinson | none |
| 4.3 dressed | Lean | `Unitary.conjStarAlgAut`; `map_mul`, `Commute.map`; marked sanity checks | repaired | none |
| 5.1 toric | distance | FiniteGroupLatticeAnyons §1.2: k×k torus, distance k; source's L−1 is the erasure convention | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | OperatorAlgebraDynamics D9.Core | yes, this head | yes | local algebras, inclusions, partial traces |
| 1.1 | QuantumErrorCorrection §§2.1–2.2 | yes, main | yes | `IsDetectable` on any finite index type; Knill–Laflamme |
| 1.2 | QuantumErrorCorrection §§1.1–1.4, 2.1–2.3, 3.1–3.3 | yes, main | yes | §2.3 Pauli-weight distance, qubits |
| 2.1 | OperatorAlgebraDynamics D9.LiebRobinson | yes, this head | yes, and restated here | R02 |
| 2.2 | OperatorAlgebraDynamics D9.LiebRobinson, D9.SecondOrder | yes, this head | remainder yes; commutator lemma no | R01 |
| 4.1 | OperatorAlgebraDynamics D9.SpectralFlow | yes, this head | yes | P′=[A,P], path composition |
| 4.2 | OperatorAlgebraDynamics D9.LiebRobinson, D9.SpectralFlow | yes, this head | yes | N_μ, quasi-locality both directions |
| 5.1 | FiniteGroupLatticeAnyons §§0.1–0.2, 1.1–1.2, 2.2, 4.2 | yes, open head | yes | C₂ model, CSS comparison, distance, ribbons |
| 5.1 | QuantumErrorCorrection §§3.1–3.3, 4.1–4.2 | yes, main | yes | stabilizer and CSS codes |

- Source locators checked against the text: all 15 sampled targets. BHM arXiv:1001.0344v1: Theorem 1 (p.5), §2.1 (2.1)–(2.3), §2.2, Cor 2.1, Lemma 2.1, §2.4, (3.1), Lemmas 3.1, 3.2, Cor 3.1–3.2, Defs 4.1–4.2, Lemmas 4.1–4.3, (4.2)–(4.6), (4.17)–(4.20), (4.26)–(4.29), Lemma 5.1, Props 5.1–5.2, (5.4), (5.11)–(5.19), Cor 5.1, Lemmas 6.1–6.2, (7.2)–(7.17), Lemmas 7.1–7.2: pages agree except C02. BPT arXiv:0909.5200v1: Corollary 1 p.3, Lemma 1 p.4, Lemma 2 p.5. Kitaev quant-ph/9707021v1: §1 pp.2–6, (1)–(4).
- Library declarations opened at the pin: the seven of `TauCeti/Analysis/CStarAlgebra/QuantumSpin/LocalAlgebra.lean` named in §0.1; `Unitary.conjStarAlgAut` (`Mathlib/Algebra/Star/UnitaryStarAlgAut.lean`). No Lieb–Robinson declaration in either library.
- Cross-roadmap citations resolved: 9 rows above.
- Dependency check: `depcheck: 99 roadmaps, 419 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, FiniteGroupLatticeAnyons read at its open head.
- Elaboration: `Suggested.lean` elaborates; the only warnings are the two `sorry` (lines 51 and 118). Elaborated types of the 11 declarations compared with the README: no binder lost; `spectral_band` has its constants before `L`, `S`, `G`, `V`, `P`, `J`.
- One-tactic probe: `annihilates_local_of_reducedKernelsAgree` not closed; `dressed_mul`, `dressed_commute` are proved sanity checks.
- Ownership search over main and the open heads (TQO conditions, quasi-adiabatic continuation, spectral flow, relative bounds, disentangling and cleaning lemmas): no other owner; the Floer-theoretic spectral flow and the unbounded relative bounds of SelfAdjointSpectralTheory are other objects.
- Pull request text read against the head: 16 sections, two admitted targets, five files, supplier FiniteGroupLatticeAnyons named; nothing contradicted.

Downstream use: spectral-band theorem (§3.5, `spectral_band`), 10 clauses: periodic cube → `cube` (and D9.LiebRobinson, R02); inclusion → Tau Ceti `inclusion`; commuting positive terms, `G²≥G`, `‖G‖≤g` → §0.2, `Matrix.PosSemidef`; P, P_B → `IsLocalGroundProjector`; TQO-1 → `IsLocallyIndistinguishable`; TQO-2 → `ReducedKernelsAgree`, `partialTrace`; scale c → Conventions; decaying V → §2.1, D9.LiebRobinson; flow step → §§3.2–3.4, D9.SecondOrder, and the commutator lemma with no provider (R01); spectrum with shift → `spectrum ℝ`, §2.3.

Downstream use: band transport and dressed operators (§§4.1–4.3), 4 clauses: isolated band and its rank → §3.5 (statable, absent from Lean, C01); unitary → D9.SpectralFlow; quasi-locality → D9.LiebRobinson, D9.SpectralFlow, §4.2; dressed operators → `Unitary.conjStarAlgAut`.

Downstream use: toric stability (§5.1), 4 clauses: C₂ model and CSS code → FiniteGroupLatticeAnyons §§0.2, 1.2; TQO-1 → §1.2 with distance k; TQO-2 → §1.2 stabilizer criterion; conclusion → §3.5, Layer 4.

Overlap check: read FiniteGroupLatticeAnyons, QuantumCircuitsAndFaultTolerance, TopologicalQuantumComputationAndBraidUniversality, QuantumErrorCorrection, QuadraticMajoranaHamiltonians; nothing shared with them (FiniteGroupLatticeAnyons places perturbative stability outside its scope). Shared with OperatorAlgebraDynamics in this pull request: the periodic cube and the sum, collar and per-site estimates of decaying decompositions, owner D9.LiebRobinson (R02).

## Filed text

Filed text: none found.

Source independence: 10 passages compared with 2 sources (TQO definitions, Theorem 1, the stabilizer criterion, the relative-bound lemma, the map E_A, the flow recurrences, the generator convention, the toric control, the BPT enlargement argument, the Lean docstrings), none shared; largest share BHM (arXiv:1001.0344v1), cited on all 15 source lines (two also cite BPT or Kitaev); contents compared with BHM: independent (Layer 2 draws on §§3.1, 4.2 and 6, Layer 3 on §§3.2, 4.1, 4.3 and 5, Layer 5 returns to §§2.3–2.4).

Research link: Layer 3 is the stability theorem of Bravyi–Hastings–Michalakis (2010) for commuting frustration-free Hamiltonians with topological order; Layer 4 is the exact quasi-adiabatic continuation used there; §1.2 uses the disentangling argument of Bravyi–Poulin–Terhal (2010); Layer 5 applies them to Kitaev's toric code. Rests on the README's sources and the three texts, which I read.

Scope: mainstream mathematics — mathematical physics with theorems: Bravyi, Hastings, Michalakis, J. Math. Phys. 51, 093512 (2010), carries every headline target (journal reference read on the arXiv record of 1001.0344 in the previous round; text read in v1); no cited manuscript or repository is the pull request author's.

## Not verifiable

- §3.5 in dimension D≠2: the source states Theorem 1 for every D and writes the proof for D=2, calling the general case straightforward; the exponent 3/8 for other D rests on the theorem as stated, as the README says.
- The published version of BHM was not read; locators are those of arXiv v1, which the README cites.

## Source issues

- **Error** in BHM10 at §7.1, after equation (7.3), printed page 34: the source says the operator D_s of (7.2) is anti-Hermitian; it should be Hermitian, since a filter with real odd transform −1/ω is purely imaginary and D_s carries a further factor i; affects the proof.
- **Error** in BHM10 at equation (7.7), printed page 35: the source passes from the perturbation-theory sum with coefficient 1/(E_i−E_j) to minus the filtered matrix element; by (7.8) that element already equals the coefficient, so the minus sign is wrong; affects the proof.
- **Gap** in BHM10 at Theorem 1, printed page 5, against (4.28)–(4.29), printed page 22: the source proves the bound exp(−c√L) after replacing θ=2(1−ε) by 2 and the decay of μ(n) by exactly 2^(−n); it should keep θ<2 and a rate below 1/2, which gives an exponent below 1/2 such as the 3/8 of the statement; affects the proof.
- **Misprint** in BHM10 at Remark 1 of §2.2, printed page 9: the source defines the distance as the smallest d such that erasure of any d particles is correctable; it should be the largest such number (plus one, in the usual convention); affects nothing.
- **Misprint** in BHM10 at the proof of Lemma 4.1, printed page 19: the source calls a pair of squares with nonempty intersection non-overlapping; it should say overlapping; affects nothing.

## For the human reviewers

- Licence: the three sources were read on arXiv (1001.0344v1, 0909.5200v1, quant-ph/9707021v1) under arXiv's default licence; no passage, table or figure is reproduced. Nothing else to settle.
