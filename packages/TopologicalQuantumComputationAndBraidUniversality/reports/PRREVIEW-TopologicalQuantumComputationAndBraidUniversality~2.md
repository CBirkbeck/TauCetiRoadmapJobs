# Review of TopologicalQuantumComputationAndBraidUniversality (pull request #6810 at 33290e3)
**Verdict:** needs changes

**Summary.** Changes are needed: one finding (P1). Section 0.1 asks for a proof that the level-3 Temperley–Lieb quotient with the Kauffman braiding at `A = i·e^(πi/10)` is modular, and it is not: the label 3 is transparent and the S matrix has two equal rows, so the modular functor of ModularFunctorsAndAnomalyReconstruction cannot be applied to it. The braid representations and Layers 1–4 do not depend on this. The five findings of the previous review are repaired, apart from this consequence of its R05. There are two small corrections and two format notes; nothing is left for a human to decide.

## R01 (P1) — At `A = i·e^(πi/10)` the level-3 quotient is not modular: X₃ is transparent and its S matrix is singular

Section 0.1 (README lines 57–62) asks an implementer to prove that "the quotient is a unitary modular category: its S matrix is invertible", and then (lines 66–69) feeds the category to the modular-functor construction of ModularFunctorsAndAnomalyReconstruction, whose §2.1 requires a nondegenerate S matrix and lists `sVec` and `Rep(ℤ/2)` as inputs it rejects. The statement is false, so that target cannot be proved and the cited construction does not apply.

The computation. With the twist `θ₁ = −A³` of TemperleyLieb §3.5, the Jones–Wenzl objects have `θ_a = (−1)^a A^(a(a+2))`. At `A = e^(3πi/5)` one has `A⁵ = −1`, so `θ = (1, e^(4πi/5), e^(4πi/5), 1)`, with dimensions `(1, δ, δ, 1)`. Since `X₃ ⊗ X_b ≅ X_(3−b)`, the balancing formula gives `S_(3,b) = θ_(3−b) d_(3−b)/(θ₃θ_b) = d_b = S_(0,b)`. The whole matrix, from `S_ab = Σ_c N_ab^c θ_c d_c/(θ_aθ_b)`, is

    1   δ   δ   1
    δ  −1  −1   δ
    δ  −1  −1   δ
    1   δ   δ   1

of rank 2. So `X₃` is a transparent boson and the category is the Fibonacci category times `Rep(ℤ/2)`. No other choice of `A` helps while `δ = +2cos(π/5)`: the four solutions of `−A² − A⁻² = 2cos(π/5)` have order 5 or 10, the matrix depends only on `A²`, and rows 0 and 3 agree for each (Freedman–Larsen–Wang's own `A = i·e^(−πi/10)` makes `X₃` a transparent fermion, `θ₃ = −1`). The Kauffman category is modular when `A` is a primitive 20th root of unity, for instance `A = e^(πi/10)`, where `δ = −2cos(π/5)` and the unnormalised determinant is about 52.4. That is the case the cited comparison covers: QuantumGroupsAtRootsOfUnity §10.2 is stated with `δ = −[2]_q` and `A = s`, so at the README's `A` its quantum parameter is `A² = −e^(πi/5)`, not the `exp(πi/ℓ)` of QuantumGroupModularData §4.3 as line 62 says. The Check of 0.1 (lines 79–82) records the S matrix of that other category; its `(1,1)` entry is `+0.3717`, and here the normalised entry is negative. The previous review's R05 asked for this modularity target; that request was wrong on this point.

Nothing in Layers 1–4 uses modularity: they use the Hom spaces `H_n^a`, the unitary braiding, and sewing of planar surfaces. The smallest repair is in 0.1: say that the quotient is a unitary ribbon fusion category in which `X₃` is transparent, give the matrix above as the Check, define the disk spaces and prove the zero- and unit-label formulas and the planar sewing decomposition directly from semisimplicity and the positive Hom forms of TemperleyLiebOperatorAlgebras §§3.1–3.4, and remove the comparison with the modular functor together with its entries on the *Needs* line, in the Summary (lines 16–17), in the scope paragraph and in the first bullet of the `Suggested.lean` docstring. If the modular functor is wanted, the alternative is to compare with the modular SU(2) level-3 category of QuantumGroupModularData §4.3 (the Kauffman category at `A′ = e^(πi/10)`): its crossing has eigenvalues `A′` and `−A′⁻³` with ratio `−A′⁻⁴ = −q⁻¹`, the same as here, so the two braid actions on the path spaces differ by a character of `B_n`; that comparison would then be a stated target with its own unitary structure, since TemperleyLiebOperatorAlgebras covers `δ > 0` only. The description's sentence on "the braiding, twist and S matrix" and "the unitary modular functor" follows whichever is chosen.

## C01 — The Summary's "polylogarithmic overhead" for the noiseless simulation does not say in what, and 4.1 proves a polynomial bound

Lines 8–10 say every circuit "is simulated by braids, charge measurements and readout to any accuracy with polylogarithmic overhead". Section 2.3 gives a braid of length `C(1 + log(1/ε))^c` per gate, which is polylogarithmic in the inverse accuracy; 2.4 says routing of distant pairs is counted and not free, and 4.1 concludes "polynomial overhead". Read as overhead in the circuit size, the Summary claims more than 4.1 states. "With overhead per gate polylogarithmic in the inverse accuracy, and polynomial in total" would match the layers.

## C02 — `ArtinGroup.exponentSum` is a Tau Ceti declaration, listed under Mathlib

The *Needs* line of 1.3 (line 198) lists it after "Mathlib". It is `TauCeti.ArtinGroup.exponentSum` in `TauCeti/GroupTheory/Coxeter/Artin.lean`; the pinned Mathlib has no declaration of that name. The two Schreier lemmas on the same line are Mathlib's.

## N01 — The phrase "fresh ancilli" is on printed p. 9 of FLW00

Section 3.3 (line 306) cites p. 8 for it; the two hypotheses are discussed on p. 8 and the name is given at the top of p. 9. "pp. 8–9" covers both.

## N02 — Lists of a supplier's sections on *Needs* lines use one sign per id

`TemperleyLieb §3.5, §7.5` and `§3.1–3.4` are read correctly as written; the house form is `§§3.5 and 7.5`, `§§3.1–3.4`.

## Filed text

Filed text: none found.

## Verified sound

Previous findings: R01 (4.2 locality) repaired, "The per-gate bounds of §2.3 and §3.2 do not imply this hypothesis" and the theorem is conditional on the supplier's §3.3; R02 repaired, `jones_joint_density` is stated and the docstring names the three headlines without carriers; R03 repaired, 0.2 and 0.3 cite the Tau Ceti declarations; R04 repaired, LieGroups §7.13 stops at the classification and 1.2 holds the two exclusions; R05 partly: the *Needs* line of 0.1 now cites §1.1, §2.4–2.5, §4.3, and the added modularity target is R01 above; C01–C03, N01, N02 repaired.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, A | `A = e^(3πi/5)` | `A² = e^(6πi/5) = −e^(πi/5)`; `A⁴ = e^(2πi/5)`; `δ = 2cos(π/5) = 1.618` | true | none |
| Conventions, crossing | `e = 0`, `e = 1` | `A`, `A + A⁻¹δ = −A⁻³`; equal to `A⁻³·(q, −1)` | true | none |
| 0.1 modularity | S from twists and fusion; four roots `A` | rows 0 and 3 both `(1, δ, δ, 1)`; det 0; `θ₃ = 1` (order 10), `−1` (order 5) | false | R01 |
| 0.1 modular comparison | `A = e^(πi/10)` | order 20; `δ = −1.618`; det `52.36`; `θ₁ = e^(3πi/10)` as QuantumGroupModularData §4.3 | other category | R01 |
| 0.1 Check, wrong loop value | `E² = (A² + A⁻²)E` | eigenvalue `2A + A⁻³`, modulus `√(5 + 4cos 72°) = 2.497` | true | none |
| 0.1 Check, sMat | first row | `0.6325·(0.5878, 0.9511, 0.9511, 0.5878) = (0.3717, 0.6015, 0.6015, 0.3717)`; category's own S₁₁ is `−1` | not this category | R01 |
| 0.2 dimensions | walks on `{0..3}` | `H₃¹ = 2`, `H₃³ = 1`, `H₆⁰ = 5`, `H₆² = 8`; source (4) | true | none |
| 0.2 sewing summands | labels on the two disks | label 0: `2·2 + 1·1 = 5`; label 2: `4 + 2 + 2 = 8`, `(3,3,2)` has sum 8 > 6 | true | none |
| 0.2 shape [4,2] | hook lengths | 9 standard tableaux, one inadmissible, 8 | true | none |
| 0.3 multiplicities | matrices of source p. 16 | [3,3]: `−1` twice, `q` thrice; [4,2]: `−1` thrice, `q` five times | true | none |
| 0.3 determinants | both sectors | `(−1)²q³ = q³`; `(−1)³q⁵ = −1`; library: `A⁻¹⁵q³`, `−A⁻²⁴` | true | none |
| 0.3 Hecke comparison | `toTemperleyLieb_braidHom` at the pin | scalar `a^(exponentSum b)` | as stated | none |
| 1.1 hypotheses of §7.13 | ratio; finite subgroups of SO(3) | `−q⁻¹ = e^(3πi/5)`, order 10; `A₄, S₄, A₅` orders ≤ 5; order-10 elements of `C_n`, `D_n` are commuting rotations | true | none |
| 1.1 infinite projective image | restriction to `B₃` | a finite image in `PU(m)` restricts to a finite image in `PU(2)` on the invariant block | true | none |
| 1.2 dimension 5 | list of §7.13 | `C(l+1,i) = 5` only `(4,1), (4,4)`; `2^l ∈ {4,8}`, `2l ∈ {6,8}`, `2^(l−1) ≥ 8` | true | none |
| 1.2 dimension 8 | list of §7.13 | `C(8,1)`, `C(8,7)`; `B₃`; `C₄`; `D₄` three weights; self-dual ⇒ `(4,4)` or ratio ±1; `(3,5)` excluded | true | none |
| 1.3 joint density, Γ | exponent sum ≡ 0 mod 10 | `q³⁰ = 1`, `(−1)¹⁰ = 1`; `su(5) ≇ su(8)`; closure of finite-index image contains the identity component | true | none |
| `jones_joint_density` | four `a` with `jonesDelta a = 2cos(π/5)`; scalar twist | `a = ±e^(3πi/5), ±e^(2πi/5)`, all `|a| = 1`; `pathAlgebraRep_star` makes the blocks unitary; scalars leave the derived group | true; no one-tactic proof | none |
| 2.1 encoding | `k` odd, 0, 2 | `A_k` = closed walks of length `k`: 0, 1, 1 | parity present | none |
| 2.2 targets | dimensions | `4 + 1`, `4 + 4`; source (6)–(9), (10) | true | none |
| 2.3 length bound | source (11) | `l ≤ Cε⁻²` holds for the empty braid; README asks existence with an upper bound | README corrects source | none |
| 2.4, Summary overhead | `s` gates, far pairs | `s·(ε/s) = ε`; per gate `polylog(s/ε)`; routing linear in separation | Summary ambiguous | C01 |
| 3.2 leakage | `‖U − W‖ ≤ ε`, `W` preserves range `P` | `‖(1−P)Uψ‖ = ‖(1−P)(U−W)ψ‖ ≤ ε`; probability ≤ ε²; branch error ≤ 2ε | true | none |
| 3.3 ancillas | mixed versus `|0⟩` | source p. 7 (random state), p. 8 hypotheses, p. 9 the name | true | N01 |
| 4.1 universality | source Theorem 2.3 | "≥ 6" in source; proof gives about 0.8 | README flags it | none |
| 4.2 conditional threshold | exact braids, `η = 0` | operation is `g ⊗ V_env`, reduced channel `Ad g`: hypothesis satisfiable; `S(δ₀)η + δ₀` as supplier §3.4 | true, not vacuous | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TemperleyLieb §3.5, §7.5 | yes (main) | yes: braiding, `θ₁ = −A³`, quotient at quantum order 5 | none |
| 0.1 | TemperleyLiebOperatorAlgebras §1.4, §3.1–3.4 | yes (main) | yes | none |
| 0.1 | QuantumGroupsAtRootsOfUnity §10.2 | yes (main) | no: stated with `δ = −[2]_q`, another parameter | R01 |
| 0.1 | QuantumGroupModularData §4.3 | yes (main) | no: the modular category at `q = exp(πi/5)`, not this one | R01 |
| 0.1 | ModularFunctorsAndAnomalyReconstruction §0.1, §1.1, §2.1, §2.4–2.5, §4.3 | yes (open head) | sections exist; §2.1's input condition fails here | R01 |
| 0.2 | TemperleyLiebOperatorAlgebras §1.4 | yes | yes | none |
| 0.3 | TypeAHeckeAlgebras §1.1, §1.4 | yes (main) | yes | none |
| 1.1 | RepresentationTheory.LieGroups §7.13 | yes (this pull request) | yes | none |
| 1.1 | SatoTateGroups §6.2 | yes (main) | yes | none |
| 1.1 | TemperleyLiebOperatorAlgebras §1.4 | yes | yes, branching rule | none |
| 1.2 | RepresentationTheory.LieGroups §7.13 | yes | yes | none |
| 1.3 | RepresentationTheory.LieGroups §7.14 | yes (this pull request) | yes, both bullets | none |
| 2.1 | QuantumFoundations §6.1; QuantumCircuitsAndFaultTolerance §0.1 | yes | yes | none |
| 2.2 | QuantumCircuitsAndFaultTolerance §0.1, §0.2 | yes | yes | none |
| 2.3 | QuantumCircuitsAndFaultTolerance §2.1–2.3 | yes | yes, dense tuples in a product | none |
| 2.4 | QuantumCircuitsAndFaultTolerance §1.1, §1.2, §2.4 | yes | yes | none |
| 3.1 | QuantumFoundations §2.1, §2.3; QuantumCircuitsAndFaultTolerance §0.2, §1.1 | yes | yes | none |
| 3.2 | QuantumCircuitsAndFaultTolerance §0.2, §0.3, §1.2 | yes | yes, leakage bound of §0.3 | none |
| 3.3 | QuantumCircuitsAndFaultTolerance §0.1, §0.2, §1.1 | yes | yes | none |
| 4.1 | QuantumCircuitsAndFaultTolerance §1.1–1.3, §2.4 | yes | yes | none |
| 4.2 | QuantumCircuitsAndFaultTolerance §3.1–3.4 | yes | yes; §3.3 excludes carried environments, as 4.2 says | none |

- Source locators checked against the text: 24 in FLW00 ((2)–(12), (15), Theorems 2.1–2.3, 3.1(i)–(iv), 3.2(1), 4.1 with Claims 1–5, printed pp. 4–10, 13–16), 6 in the two-eigenvalue paper (Theorems 1.1, 1.4–1.6, Lemmas 1.2–1.3).
- Library declarations opened at the pin: 14 (`EndpointWalk`, `card_endpointWalk_zero`, `card_endpointWalk_succ`, `jones`, `jonesDelta`, `pathAlgebraRep`, `pathAlgebraRep_star`, `pathAlgebraStarRep`, `PathAlgebra.blockAt`, `discretePathWeight`, `discreteQuotientEquiv`, `toTemperleyLieb_braidHom`, `ArtinGroup.exponentSum`, Mathlib's two Schreier lemmas).
- Cross-roadmap citations resolved: 21 rows above, all sections found.
- Dependency check: `depcheck: 104 roadmaps, 463 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `0 finding(s)`, with ModularFunctorsAndAnomalyReconstruction read at its open head.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: one `sorry` warning, nothing else; the three elaborated types agree with README 0.2, 0.3 and 1.3. No change outside the pull request's own folders.
- Downstream use: joint density (FLW00 Theorem 4.1; README 1.3), 5 clauses: braid group → Tau Ceti `BraidGroup`; `ρ⁰ ⊕ ρ²` → 0.3 (`jones`, `pathAlgebraRep`, `blockAt`); `SU(5) × SU(8)` → Mathlib `Matrix.specialUnitaryGroup`; sector density → 1.1, 1.2 with LieGroups §7.13; product → LieGroups §7.14.
- Downstream use: noiseless universality (FLW00 Theorem 2.3; README 4.1), 5 clauses: register → 2.1; gates → 2.2–2.4 with circuit supplier §2.1–2.4; measurement → 3.1; leakage and ancillas → 3.2, 3.3; bounded-error families → circuit supplier §1.3.
- Downstream use: conditional fault tolerance (README 4.2), 3 clauses: local-noise hypothesis → stated in 4.2 from circuit supplier §3.3; threshold → circuit supplier §3.2–3.4; output amplification → circuit supplier §1.3.
- Filed text: none found.

Overlap check: read FiniteGroupLatticeAnyons, TypeAFusionReconstruction, TopologicalQuantumOrderAndSpectralStability, QuantumErrorCorrection, TypeAHeckeAlgebras; nothing shared (the first and third put gate universality and thresholds outside their scope, the second excludes anyon applications, the last two keep static codes and the Hecke tower, which this roadmap cites).

Source independence: 9 passages compared with 2 sources, none shared; largest share FLW00, 23 of 23 locators at claims; contents compared with FLW00 (its Sections 2, 3, 4 against Layers 2–4, 0, 1): independent, the order differs and its Section 2 is split over three layers.

Research link: Layers 0–2 are the density and encoding theorems of Freedman–Larsen–Wang (2002, Theorems 2.1, 2.3, 4.1) through their two-eigenvalue classification (2002, Theorem 1.1); Layer 4 applies the Aharonov–Ben-Or threshold and Solovay–Kitaev compilation through the circuit supplier. Rests on the README's references and the two texts read.

Scope: mainstream mathematics — Freedman–Larsen–Wang, Comm. Math. Phys. 227 (2002) 605–622, and Comm. Math. Phys. 228 (2002) 177–199, state the headline targets; both venues verified in the Crossref records of their DOIs; no cited author matches the pull request's author; the lowest rung is Tau Ceti's Jones and path representations.

## Not verifiable

- The Aharonov–Ben-Or and Dawson–Nielsen locators in the reference list are cited through the circuit supplier's sections; their texts were not reopened in this round, and the journal record of Aharonov–Ben-Or could not be retrieved.
- Whether a roadmap other than those cited states the comparison between the Kauffman category at `δ > 0` and the modular SU(2) level-3 category: a search of main and the open heads found none; absence over all of them was not established.

## Source issues

- **Error** in FLW00 at Section 3, printed pages 14–15: the source says the skein construction at its chosen A is a unitary modular functor for every r ≥ 3; it should exclude odd r, where the label r − 2 is transparent and the S matrix singular (rank 2 at r = 5); affects a stated result.
- **Misprint** in FLW00 at Section 3, printed page 14: the source sets A to i times exp(−2πi/4r) and q = A⁴, which gives exp(−2πi/r); it should be the conjugate A to agree with its q = exp(2πi/r); affects nothing.
- **Misprint** in FLW00 at (3)(ii), printed page 4: the source gives the second triangle inequality with the same label on both sides; it should be b ≤ a + c; affects nothing.
- **Error** in FLW00 at Theorem 2.1, (11), printed page 7: the source asks only that the braid length be bounded above by C/ε², which short braids satisfy; it should assert existence of a braid of at most that length achieving (10); affects a stated result.
- **Misprint** in FLW00 at Theorem 2.3, printed page 11: the source gives the success probability as at least 6; it should be a constant below one (the proof yields about 0.8); affects a stated result.
- **Misprint** in FLW00 at Theorem 3.2(1), printed page 15: the source writes the second row of the Young diagram as (m − n)/2; it should be [(n + m)/2, (n − m)/2]; affects a stated result.

## For the human reviewers

- none
