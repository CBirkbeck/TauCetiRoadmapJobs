# Review of TopologicalQuantumComputationAndBraidUniversality (pull request #6810 at d1860fd)

**Verdict:** needs changes

**Summary.** Changes are needed: five findings, all P2. The fault-tolerance theorem of 4.2 rests on locality assumptions that are never stated, and bounds per braid do not by themselves give the tensor-product noise hypothesis of the threshold supplier; the density theorem is statable against the pinned libraries but `Suggested.lean` does not state it; Layer 0 plans again the path model, braid representation and Hecke comparison that pinned Tau Ceti already has; Layer 1 and the new LieGroups §7.13 both own the same lemmas; and 0.1 uses the unitary modular functor without citing the sections that construct it. There are three small corrections and two format notes; one scope question is left for the human reviewers.

## R01 (P2) — The fault-tolerant simulation of 4.2 depends on "the stated environmental locality assumptions", and no such assumptions are stated

An implementer cannot write the theorem the roadmap exists for: 4.2 (lines 266–269) asks for a lemma "deriving this contract from the per-location braid/instrument bounds plus independent reset and the stated environmental locality assumptions", but the README states none, in 4.2 or elsewhere, and the next sentence concedes that the fusion environment can carry memory.

The missing hypothesis is not a formality. The contract to be derived is that of QuantumCircuitsAndFaultTolerance §3.3: each layer's noise is a tensor product of channels on bounded locations, each within `η` of the identity. An approximate two-disk braid acts on `H_6^0 ⊕ H_6^2`, that is, on `E_i ⊗ E_j` together with the label (0 or 2) on the boundary of `D_ij`. That label is a direct summand index of the environment `A_k`, not a tensor factor: it is shared with every other pair involving disk i or j and persists between layers. So the error of one gate, of operator norm at most `ε` by 2.3, is an operator on `E_i ⊗ E_j ⊗ A_k` and not a channel on two qubits tensored with the identity. The operator-norm bound of 2.3 and the leakage bound of 3.2 therefore do not imply the §3.3 hypothesis, and Freedman–Larsen–Wang (Theorem 2.2 and its proof, pp. 9–10) do not prove it either: they appeal to the liberal error model of Aharonov–Ben-Or without treating the environment.

The smallest repair is to write the assumption out as a hypothesis of 4.2, with its quantifiers. One form that makes the lemma true: after each charge measurement, the successful branch of every bounded location, restricted to `E_k ⊗ A_k`, is within `η` in diamond norm of (ideal logical channel) ⊗ (a unitary channel on `A_k`), uniformly in the state on `A_k` and any reference, and the readout never acts on `A_k`; then say which supplier statement covers noise of this form (an environment carried across layers is outside the §3.3 hypothesis as written, so either §3.3 gains that case in this pull request or 4.2 proves the fault-path expansion for it here). Alternatively state 4.2 as conditional on the §3.3 contract only and drop the claim that the CS5 model realises it.

## R02 (P2) — The joint density theorem is statable against the pinned libraries and `Suggested.lean` does not state it

`Suggested.lean` is the acceptance test, and it tests none of the roadmap's results. Its module docstring (line 10) calls its contents "controls" and names no headline theorem and no missing carrier. The headlines are: joint density of `ρ⁰ ⊕ ρ²` in `SU(5) × SU(8)` (1.3), noiseless universality (4.1) and the fault-tolerant simulation (4.2).

The first is statable now. Pinned Tau Ceti has `BraidGroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`), the Jones homomorphism `TauCeti.TemperleyLieb.jones` (`TauCeti/KnotTheory/TemperleyLieb.lean`), and the path representation `TauCeti.TemperleyLieb.pathAlgebraRep` with its endpoint blocks `PathAlgebra.blockAt` (`TauCeti/Algebra/TemperleyLieb/Quotient/PathAlgebra.lean`); Mathlib has `Matrix.specialUnitaryGroup`. The following elaborates at the pins with `sorry` as the only warning, and the two index types have 5 and 8 elements (checked with `card_endpointWalk_succ`):

```lean
open TauCeti TauCeti.TemperleyLieb SimpleGraph
abbrev Sector (u : Fin (5 - 1)) := (pathGraph (5 - 1)).EndpointWalk (0 : Fin (5 - 1)) 6 u
noncomputable def jonesBlock (a : ℂˣ)
    (ha : jonesDelta a = ((2 * Real.cos (Real.pi / (5 : ℕ)) : ℝ) : ℂ))
    (u : Fin (5 - 1)) (b : BraidGroup 6) : Matrix (Sector u) (Sector u) ℂ :=
  PathAlgebra.blockAt u (pathAlgebraRep (pathGraph (5 - 1)) (0 : Fin (5 - 1))
    (r := discretePathWeight 5) discretePathWeight_ne_zero
    (fun v ↦ by rw [ha]; exact sum_neighborFinset_discretePathWeight_sq v)
    ((jones 6 a b : (TemperleyLieb ℂ (jonesDelta a) 6)ˣ) : TemperleyLieb ℂ (jonesDelta a) 6))
theorem jones_joint_density (a : ℂˣ)
    (ha : jonesDelta a = ((2 * Real.cos (Real.pi / (5 : ℕ)) : ℝ) : ℂ))
    (U : Matrix.specialUnitaryGroup (Sector 0) ℂ) (W : Matrix.specialUnitaryGroup (Sector 2) ℂ) :
    ((U : Matrix _ _ ℂ), (W : Matrix _ _ ℂ)) ∈ closure (Set.range fun b : BraidGroup 6 =>
      (jonesBlock a ha 0 b, jonesBlock a ha 2 b)) := by sorry
```

(imports `TauCeti.KnotTheory.TemperleyLieb` and `TauCeti.Algebra.TemperleyLieb.Quotient.Positivity`). The library's crossing is `a + a⁻¹ e_i` with `e_i² = δ e_i`, so its eigenvalues are `a` and `−a⁻³`, that is `a⁻³ · (q, −1)` with `q = a⁴`; the scalar does not affect the conclusion. State this theorem (or the author's own form of it), and name 4.1 and 4.2 in the docstring as not statable with the carrier each lacks (the encoded register and instruments; the circuit and noise model of the circuit supplier).

## R03 (P2) — Layer 0 plans again the path model, the braid representation and the Hecke comparison that pinned Tau Ceti already has

A new roadmap cites what the library has; 0.2 and 0.3 instead ask an implementer to rebuild it, and `Suggested.lean` redefines it. In 0.2 (lines 57–59), "Construct the finite type of paths, endpoint recursion, its orthonormal basis and rank formula": the type is `SimpleGraph.EndpointWalk` on `pathGraph 4`, with the recursion `card_endpointWalk_zero` and `card_endpointWalk_succ` (`TauCeti/Combinatorics/SimpleGraph/EndpointWalk.lean`), and TemperleyLiebOperatorAlgebras §1.4 already owns paths on `A_(m−1)` enumerated by length and endpoint; 0.2's *Needs* line cites neither. In 0.3 (lines 71–74), the generators on path bases with their braid and distant relations are `pathAlgebraRep` composed with `jones`; the star-compatibility is `pathAlgebraStarRep`; the identification with the Jones quotient at `δ = 2cos(π/5)` is `IsMarkovTrace.discreteQuotientEquiv` (`TauCeti/Algebra/TemperleyLieb/Quotient/Positivity.lean`); and the relation to the native Hecke algebra and its `braidHom` is `TauCeti.TypeAHeckeAlgebra.toTemperleyLieb_braidHom` (`TauCeti/Algebra/TypeAHeckeAlgebra/TemperleyLieb.lean`). The function `fusionPathCount` of `Suggested.lean` is the cardinality of that walk type.

Repair: in 0.2 and 0.3 cite these declarations and TemperleyLiebOperatorAlgebras §1.4, and keep as targets only what is new: unitarity of the braid image when `|a| = 1`, the scalar relating the library's crossing to `q − (1+q)e_i`, the sewing splittings of `H_6^0` and `H_6^2`, the eigenvalue multiplicities (2,3) and (3,5), and the determinants. The four dimensions become a Check on the library's count.

## R04 (P2) — Layer 1 and the new LieGroups §7.13 each say they build the same lemmas

Two sections of the same pull request own one object, so an implementer cannot tell where the cyclic-block lemma or the dimension-5 and dimension-8 exclusions are to be proved. In 1.1 (lines 100–102): "Build the cyclic-block eigenvalue lemma and the normalizer/commutant reduction"; LieGroups §7.13: "Construct the cyclic weight/isotypic-block eigenvalue lemma, stable maximal-torus reduction, commutant/tensor-factor argument". In 1.2 (lines 109–111): "Supply the low-dimensional highest-weight exclusions"; §7.13: "For dimensions 5 and 8 supply the explicit candidate and eigenvalue-multiplicity exclusions used by the fifth-root Jones representations". Likewise 1.3 proves the finite-index closure step that §7.14 says it builds.

Give each a single owner. The general statements (the block lemma, the reduction, the classification, the finite-index closure lemma) belong to §7.13 and §7.14, and 1.1–1.3 then apply them, keeping only the verification of their hypotheses for the two sectors: the generators form one conjugacy class, the eigenvalues are `−1, q` with ratio of order 10, the multiplicities are (2,3) and (3,5). The exclusions special to dimensions 5 and 8 with these multiplicities are this roadmap's; state them in 1.2 only and let §7.13 stop at the classification.

## R05 (P2) — Section 0.1 uses the unitary modular functor of the level-3 category, and the sections that construct it are not cited

0.1 (lines 46–50) relates `H_n^a` "to the unitary modular-functor disk space by actual natural isometries" and proves "sewing formulas, compatibility with gluing", but its *Needs* line (line 53) cites ModularFunctorsAndAnomalyReconstruction §0.1, §0.2, §2.1 and §2.2 only. At that roadmap's head, §2.2 gives the handle-state modules; the state spaces with their sewing are §2.4–§2.5 (axioms in §1.1), and the positive Hermitian forms and unitary sewing weights are §4.3. Nothing cited provides an inner product to be isometric for.

The same supplier takes as input a ribbon category with invertible S matrix (its Conventions). TemperleyLiebOperatorAlgebras §3.1–3.4 gives the unitary fusion category and its fusion rules, with no braiding; 0.1 mentions "ribbon phases" but has no target stating the braiding and twist on the level-3 quotient or the invertibility of its `4 × 4` S matrix, and I found no roadmap that states them. Add §1.1, §2.4–§2.5 and §4.3 to the *Needs* line, and add to 0.1 the target "the Kauffman braiding and twist make the level-3 quotient a unitary modular category" with its S matrix as a Check (or cite its owner if there is one).

## C01 — The references give equation numbers (2.1)–(2.18) that the cited arXiv version does not have

The first reference (lines 311–312) cites "Section 2, equations (2.1)–(2.18)" of arXiv:quant-ph/0001108v2. That version numbers its displays consecutively: (1)–(12) in Section 2 and (13)–(15) in Section 3. A reader looking for (2.14) finds only the paper's own citation of an axiom of Walker. Cite (1)–(12), Theorems 2.1–2.3, and for the representation (13)–(15) and Theorems 3.1, 3.2 and 4.1.

## C02 — The two theorems of `Suggested.lean` ask an implementer for nothing

`computational_sector_dimensions` (line 25) closes by `decide`: it evaluates a recursive function at four points and mirrors the Check of 0.2. `conjugation_unit_scalar` (line 40) closes by commuting `z * star z` and one `simp`; it is about an arbitrary matrix and scalar and mentions no object of the roadmap. If they are kept as sanity checks, mark them as such; the dimensions are better as the README Check they already are.

## C03 — The module docstring of `Suggested.lean` counts three admitted controls and the file has two

Line 10 says "The three native algebraic/finite controls below have admitted proofs"; the file has two theorems and two definitions. Correct the count when the docstring is rewritten for R02.

## N01 — No target carries a locator at its claim

The references list sections only. The locators I checked, which could stand at the claims: 0.2 dimensions, Freedman–Larsen–Wang (4); 0.3, (15) and Theorems 3.1(iii),(iv), 3.2; 1.1–1.3, Theorem 4.1 with its Claims 1–5 and the two-eigenvalue paper's Theorem 1.1; 2.1–2.2, (5)–(9); 2.3, Theorem 2.1; 3.1–3.3, pp. 7–9; 4.1–4.2, Theorems 2.3 and 2.2; 4.2, Aharonov–Ben-Or (2.3)–(2.4) and Sections 8–9.

## N02 — Two points of wording

"The generic circuit/threshold and compact Lie suppliers are specified in the same contribution" (lines 33–34) describes the pull request, not the mathematics. The Lean names `fusionPathCount` and `conjugation` do not appear in the README.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 admissibility, labels | (1,1,0), (1,1,2), (3,3,0), (3,3,2), (1,3,2) | sums 2,4,6,8,6; bound 6: (3,3,2) excluded, rest admissible | agrees with source (3) at r=5 | none |
| 0.2 dimensions | path counts n=1..6 from 0 on {0..3} | n=3: {1:2, 3:1}; n=4: {0:2, 2:3}; n=6: {0:5, 2:8}; Lean: card 5, 8 | true | R03 |
| 0.2 sewing splittings | H_6^0, H_6^2 | 2·2+1·1 = 5; 2·2+2·1+1·2+0 = 8 (3⊗3 has no 2) | true | none |
| 0.2 nine-dimensional module | [4,2] for S_6 | hook lengths give 9; one tableau inadmissible, 8 | true | none |
| 0.3 formula and eigenvalues | e=0, e=1 | q and q−(1+q) = −1; τ⁻¹ = 2+q+q⁻¹ = 4cos²(π/5) = δ² | true | none |
| 0.3 determinants | rank e_1 = paths with second label 0 | ranks 2 of 5 and 3 of 8; (−1)²q³ = q³; (−1)³q⁵ = −1 | true | none |
| 0.3 against library crossing | a + a⁻¹e, e² = δe | eigenvalues a, −a⁻³; ratio −a⁴ = −q | consistent up to scalar a⁻³ | R02, R03 |
| 1.1 infinite projective image | ratio −q; finite subgroups of SO(3) | −q = exp(7πi/5), order 10; A4, S4, A5 have orders ≤ 5; dihedral order-10 elements commute | true | R04 |
| 1.2 exclusions | Sp(8), Spin, SU(2) Sym⁴/Sym⁷, SU(3) adjoint | multiplicities 3,5 not inverse-closed; Sym: ratio ±1; adjoint: eigenvalue 1 twice | true, as source Thm 4.1 | R04 |
| 1.2 sixth power | (−1)⁶, q⁶ | 1 and q; distinct, multiplicities kept | true | none |
| 1.3 Γ and joint density | exponent sum 10 | q³⁰ = 1, (−1)¹⁰ = 1; index 10; PSU(5) ≇ PSU(8); diagonal in SU(2)² proper | true | R04 |
| 2.1 encoding | k odd, k=0, k=2 | 3k odd: no label-0 space; k=0: ℂ; k=2: dim A_2 = 1 | parity hypothesis needed and present | none |
| 2.2 targets | dims | 4+1 = 5, 4+4 = 8; phases λ⁵det g = 1, μ⁸det g = 1 differ | true | none |
| 2.3 length bound | source (11) | l ≤ Cε⁻² holds for short words; README asks for existence with upper bound | README corrects source | none |
| 2.4 accumulation | s = 0, s gates | max(1,s) avoids 0/0; s·(ε/s) = ε | true | none |
| 3.1 instruments | curve ∂D_i | summands labels 1, 3 of dims 2, 1 | matches source p. 7–8 | none |
| 3.2 leakage | ‖U−V‖ ≤ ε, V preserves code | ‖P⊥Ux‖ = ‖P⊥(U−V)x‖ ≤ ε; probability ≤ ε²; same with reference | true | none |
| 3.3 fresh ancillas | mixed vs |0⟩ | maximally mixed has entropy 1 bit; unitaries preserve it | true | none |
| 4.1 universality | — | clauses provided by 2.4, 3.1–3.3, circuit supplier §1.3 | statable only with supplier carriers | R02 |
| 4.2 noise contract | error of one two-disk braid | acts on E_i⊗E_j⊗A_k via the label 0/2, a summand index | contract not implied | R01 |
| 4.3 Ising control | δ = √2 | image order 2^m m! (TemperleyLiebOperatorAlgebras §1.7) | true | none |
| `computational_sector_dimensions` | `decide` | closes | padding | C02 |
| `conjugation_unit_scalar` | `mul_comm`, `simp` | closes | padding | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TemperleyLiebOperatorAlgebras §1.1–1.4, §3.1–3.4 | yes (main) | yes for quotient, paths, fusion rules; no braiding | R05 |
| 0.1 | ModularFunctorsAndAnomalyReconstruction §0.1, §0.2, §2.1, §2.2 | yes (open head) | partly: no state spaces with sewing, no Hermitian form | R05 |
| 0.3 | TypeAHeckeAlgebras §1.1, §1.4, §3.1, §3.2 | yes (main) | yes | none |
| 0.3 | TemperleyLiebOperatorAlgebras §1.4 | yes | yes | R03 |
| 1.1 | RepresentationTheory.CompactGroups §2.1–2.3 | yes | yes | none |
| 1.1 | RepresentationTheory.LieGroups §7.13 | yes (this pull request) | yes | R04 |
| 1.2 | RepresentationTheory.LieGroups §7.13 | yes | yes | R04 |
| 1.2 | RepresentationTheory.LieHighestWeight §6.2 | yes | character formula only; candidate lists come from §7.13 | none |
| 1.3 | RepresentationTheory.LieGroups §7.14 | yes (this pull request) | yes | R04 |
| 2.1 | QuantumFoundations §6.1 | yes | yes | none |
| 2.1 | QuantumCircuitsAndFaultTolerance §0.1 | yes (this pull request) | yes | none |
| 2.2 | QuantumCircuitsAndFaultTolerance §0.1, §0.2 | yes | yes | none |
| 2.3 | QuantumCircuitsAndFaultTolerance §2.1–2.3 | yes | yes, products of SU(d) with joint density | none |
| 2.4 | QuantumCircuitsAndFaultTolerance §1.1, §1.2, §2.4 | yes | yes | none |
| 3.1 | QuantumFoundations §2.1, §2.3 | yes | yes | none |
| 3.1 | QuantumCircuitsAndFaultTolerance §0.2, §1.1 | yes | yes | none |
| 3.2 | QuantumCircuitsAndFaultTolerance §0.2, §0.3, §1.2 | yes | yes (§0.3 leakage bound) | none |
| 3.3 | QuantumCircuitsAndFaultTolerance §0.1, §0.2, §1.1 | yes | yes | none |
| 4.1 | QuantumCircuitsAndFaultTolerance §1.1–1.3, §2.4 | yes | yes | none |
| 4.2 | QuantumCircuitsAndFaultTolerance §3.1–3.4 | yes | §3.3 hypothesis excludes a persistent environment | R01 |
| 4.3 | TemperleyLiebOperatorAlgebras §1.7 | yes | yes | none |

- Source locators checked against the text: 21 (Freedman–Larsen–Wang 2000: (3)–(15), Theorems 2.1–2.3, 3.1, 3.2, 4.1 and Claims 1–5; two-eigenvalue paper: Theorems 0.1, 1.1; Aharonov–Ben-Or: Section 2 (2.3)–(2.4), organisation of Sections 7–9; Dawson–Nielsen: Theorem 1, Lemmas 2–3, (24), (32)–(33)).
- Library declarations opened at the pin: 14 (`BraidGroup`, `jones`, `jonesUnit`, `jonesDelta`, `PathAlgebra`, `blockAt`, `pathAlgebraRep`, `pathAlgebraStarRep`, `discreteQuotientEquiv`, `discretePathWeight`, `sum_neighborFinset_discretePathWeight_sq`, `walkEndpoints`, `card_endpointWalk_succ`, `TypeAHeckeAlgebra.braidHom`).
- Cross-roadmap citations resolved: 21 rows above, all found.
- Dependency check: `depcheck: 40 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else. `#check` of the four declarations: the theorems keep their binders; `conjugation` does not mention `DecidableEq` and does not need it.
- Downstream use: joint density (Freedman–Larsen–Wang Theorem 4.1; README 1.3), 5 clauses: braid group → Tau Ceti `BraidGroup`; ρ⁰⊕ρ² → 0.3 (Tau Ceti `jones`, `pathAlgebraRep`); SU(5)×SU(8) → Mathlib `Matrix.specialUnitaryGroup`; two-eigenvalue reduction → LieGroups §7.13; subdirect product → LieGroups §7.14.
- Downstream use: noiseless universality (Theorem 2.3; README 4.1), 5 clauses: register → 2.1; compiled gates → 2.3–2.4 and circuit supplier §2.1–2.4; measurement → 3.1; initial state and ancillas → 3.3 and model data of 4.1; bounded-error classes → circuit supplier §1.3.
- Downstream use: fault-tolerant simulation (Theorem 2.2; README 4.2), 4 clauses: threshold → circuit supplier §3.2–3.4; leakage as erasure → 3.2–3.3; local-noise contract → circuit supplier §3.3; realisation of the contract by the CS5 model → no provider (R01).

Overlap check: read FiniteGroupLatticeAnyons, TopologicalQuantumOrderAndSpectralStability, HiddenStateElimination, QuantumErrorCorrection; nothing shared (the first two exclude gate universality and thresholds from their scope, the last keeps static codes).

Source independence: 12 passages compared with 4 sources, none shared; largest share Freedman–Larsen–Wang 2000, 2 of 5 reference entries (no locator stands at a claim); contents compared with it (Sections 2, 3, 4 against Layers 2–4, 0, 1): independent, the order differs and the layers split its Section 2 three ways.

Research link: Layers 1–2 are the density and encoding theorems of Freedman–Larsen–Wang (2000, Theorems 2.1–2.3, 4.1), with the two-eigenvalue classification of Freedman–Larsen–Wang (2001, Theorem 1.1); Layer 4 applies the Aharonov–Ben-Or (1999) threshold and the Solovay–Kitaev theorem as in Dawson–Nielsen (2005). Rests on the README's references and the four texts read.

## Not verifiable

- Whether another roadmap owns the Kauffman braiding and modularity of the level-3 Temperley–Lieb category: a search of the roadmaps on main and at the open heads found none; absence over all of them was not established.

## Source issues

- **Misprint** in FLW00 at (3)(ii), printed page 4: the source gives the second triangle inequality with the same label on both sides; it should be b ≤ a + c; affects nothing.
- **Error** in FLW00 at Theorem 2.1, (11), printed page 7: the source states the approximation for braids whose length is bounded above by C/ε², a condition short braids also satisfy; it should be existence of a braid of length at most C/ε² achieving (10); affects a stated result.
- **Misprint** in FLW00 at Theorem 2.3, printed page 11: the source gives the success probability as at least 6; it should be a constant below one (the proof yields roughly 0.8); affects a stated result.
- **Misprint** in FLW00 at Theorem 3.2(1), printed page 15: the source writes the Young diagram with second row (m − n)/2; it should be [(n + m)/2, (n − m)/2]; affects a stated result.
- **Error** in DN05 at Section 5.2, Lemma 2 (24) with Lemma 3 (32) and (33), printed pages 12–13: the source takes [F,G] = iH, and its own Lemma 3 then makes the group commutator approximate exp(−iH); it should be [F,G] = −iH to approximate U = exp(iH); affects the proof.

## For the human reviewers

- **Scope.** Layers 3 and 4 take physical charge measurement, logical readout, fresh ancillas and local noise as hypotheses of a model, not as theorems (README lines 204–207, 232–236, 261–266); whether such operational assumptions belong in a roadmap is for a human.
