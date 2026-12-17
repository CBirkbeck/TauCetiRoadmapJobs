# Review of TypeAFusionReconstruction (pull request #6695 at 4e36205)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The recovery step of §2.1 is false as written (for odd N with 4 | N+k the twists of ω₁, 2ω₁, ω₂ do not determine the braiding parameter; N = 3, k = 5 is a witness); the reconstruction route of §1.1 rests on type-A Hecke algebras, their tower and root-of-unity quotient without citing their owner, TypeAHeckeAlgebras on main; and two supplier citations point at sections that do not state what is used. There are nine small corrections and four format notes, none blocking. For the humans: the classification layers rest on an unrefereed preprint of December 2026, and the 1993 Kazhdan–Wenzl paper was read by neither the author nor this review.

## R01 (P2) — For odd N with 4 | N+k, the twists of ω₁, 2ω₁ and ω₂ do not determine the braiding parameter

§2.1 (line 231) says "Recover the braiding parameter from the twists of ω₁, 2ω₁ and ω₂". An implementer following this route cannot complete it: the three twists fix only s⁴ when N is odd, and two inequivalent marked ribbon categories then share them.

The exponents N(λ,λ+2ρ) are N²−1, 2N²+2N−4 and 2N²−2N−4. Their gcd is 1 for even N and 4 for odd N, so for odd N the three twists are unchanged under s ↦ i·s. This x = i·s is an admissible parameter exactly when −q² again has order u, that is when 4 | u. Witness: N = 3, k = 5, u = 8, s = exp(πi/24) (v = 1) and x = exp(13πi/24) (v = 13, gcd(13,8) = 1). The exponents are 8, 20, 8 and 12·8/24 = 4, 12·20/24 = 10, 12·8/24 = 4 are even, so all three twists agree; at ω₁+ω₂ the exponent is 3N²−9 = 18 and 12·18/24 = 9 is odd, so the twists differ by −1. The two classes are distinct since v is taken modulo Nu = 24 for odd N ([CGY] Corollary 2.5.3(i)). The proof of [CGY] Proposition 2.3.1 uses the four weights ω₁, 2ω₁, ω₂, ω₁+ω₂ for N > 2; the sentence after its Theorem 2.5.2 names three, and the README follows that sentence.

The recognition theorem itself (the whole of Tθ) is unaffected. The smallest change: "from the twists of ω₁, 2ω₁, ω₂ and, for N ≥ 3, ω₁+ω₂" (ω₁+ω₂ lies in P(N,k) for k ≥ 2), and say that for odd N it is s² that is recovered. A Check with the instance above would guard it.

## R02 (P2) — The route of §1.1 uses type-A Hecke algebras, their tower and their root-of-unity quotient, and cites no owner for them

§1.1 (lines 153–162) builds the reconstruction on "centralizer towers and the Hecke relations, the negligible-kernel relations at level k", and its *Needs:* line lists only QuantumGroupsAtRootsOfUnity, TemperleyLieb §7.1, ConcreteFusionCategories and "Mathlib … algebra representations". The scope section says this is "not a second general Hecke-algebra library" and names nobody. An implementer is left to rebuild Hₙ(q), its tower and its semisimple quotient at a root of unity, which is planned elsewhere.

TypeAHeckeAlgebras is on main: its §1.1 fixes the finite and infinite algebras and the tower (in the library as `TauCeti.TypeAHeckeAlgebra`, file `TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean`), §1.4 constructs the semisimple quotient when `∏ [r]_Q = 0`, and §§2.1–2.2 the Markov trace and its finite radicals with the induced tower of quotients. Mathlib has none of this. The two open sibling roadmaps on the infinite SL_N and SU(d) cases cite TypeAHeckeAlgebras for exactly these objects.

Add TypeAHeckeAlgebras §§1.1, 1.4, 2.1–2.2 to the *Needs:* line of §1.1 and a paragraph for it under the supplier contracts, with its convention (`Tᵢ² = (q − q⁻¹)Tᵢ + 1`, eigenvalues q and −q⁻¹; compare with the eigenvalues s⁻¹q and −s⁻¹q⁻¹ of §1.2). What stays this roadmap's own is the homomorphism from Hₙ to End(X^⊗n) for an arbitrary input category and the identification of its kernel.

## R03 (P2) — Two supplier citations point at sections that do not state what is used

A reader who opens the cited section does not find the statement.

- §0.1 cites PivotalSpherical §§6.1–6.3, and the contracts (line 387) say they "supply split fusion categories and their based rings". Those sections state squared norms, the global dimension and pseudo-unitarity without a pivotal structure. Split simple families are PivotalSpherical §3.3, and the based ring of a fusion category is the library's: `TauCeti.SplitK0.simpleBasis` and `TauCeti.fusionCoeff` (`TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`), with the duality involution in `TauCeti/CategoryTheory/Semisimple/Rigid.lean`. Cite those.
- §1.2 cites BraidedFusionAndModularData §0.2 for the description of braidings by sections of the centre functor, and the contracts (line 380) say §0.2 "supplies the centre-product theorem under nondegeneracy". §0.2 constructs the functor `C ⊠ C^revBraided → Z(C)`; that it is an equivalence exactly when the transparent centre is trivial is §1.2 of that roadmap. Cite §§0.2 and 1.2. (The use of §0.2 in §3.1, for the braided Deligne product and two centralizing images, is as stated.)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumGroupsAtRootsOfUnity §§0.3–0.4 | yes | yes | alcove, `d_λ(q)`; Sawin's bound ℓ ≥ N holds for u = N+k, k ≥ 0 |
| 0.1 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes | yes | braiding, twist `q^((λ,λ+2ρ))`; SL₂ eigenvalues s, −s⁻³ agree with §1.2's formula |
| 0.1 | QuantumGroupsAtRootsOfUnity §§9.2–9.5 | yes | yes | every q, ℓ = ord(q²); Kac–Walton in characteristic 0 |
| 0.1 | PivotalSpherical §§6.1–6.3 | yes | no | R03 |
| 0.2 | CohomologyOfGroups §6.1 | yes | yes | normalized cochains; the cyclic H³ computation is this roadmap's |
| 0.2 | ConcreteFusionCategories §§0.1, 2.1 | yes | yes | cochain transport; abelian cocycles and hexagons |
| 0.2 | PivotalSpherical §8.1 | yes | yes | `Vec^ω_G`, cohomologous cocycles |
| 1.1 | QuantumGroupsAtRootsOfUnity §4.3 | yes | in part | Weyl filtrations in type A; tensor generation is not there (C05) |
| 1.1 | QuantumGroupsAtRootsOfUnity §§9.3–9.5 | yes | yes | |
| 1.1 | TemperleyLieb §7.1 | yes | yes | monoidal linear `Karoubi (Mat_ C)` |
| 1.1 | ConcreteFusionCategories §§0.1–0.2 | yes | yes | pointed case k = 1 |
| 1.2 | BraidedFusionAndModularData §0.2 | yes | no | R03: the equivalence is its §1.2 |
| 1.2 | QuantumGroupsAtRootsOfUnity §§2.2–2.3, 3.4 | yes | yes | |
| 1.2 | QuantumGroupModularData §§1.1–1.2 | yes | yes | for a primitive phase s only, as the README says |
| 2.1 | PivotalSpherical Layer 10 | yes | yes | spherical ⇒ ribbon twist |
| 2.1 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | quadratic forms, ribbon twist = q |
| 2.1 | QuantumGroupModularData §§1.1–1.2, 4.1 | yes | yes | T = diag(θ⁻¹) there; README transports |
| 2.2 | QuantumGroupModularData §§2.1–2.2, 4.1 | yes | yes | A_n extra symmetry for odd ord(q), n odd: consistent with gcd(v,N) ≠ 1 |
| 2.2 | BraidedFusionAndModularData §1.1 | yes | yes | S-matrix identities; the invertibility criterion is its §1.2 (C05) |
| 3.1 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | |
| 3.1 | FiniteTensorAndExactModuleCategories §0.4 | yes | yes | finite Deligne product |
| 3.1 | BraidedFusionAndModularData §§0.2, 1.1 | yes | yes | braided Deligne product, functor from two centralizing images |

## C01 — The braidings of §1.2 are listed twice

Line 184: "For q and q⁻¹ and the N choices of sᴺ = q, construct the R-matrix braidings and their reverse counterparts, prove they are distinct". Read literally this is 4N braidings to be proved distinct. By [CGY] Proposition 2.4.3 the reverse of c(s) is c(s⁻¹), transported along C(q) ≅ C(q⁻¹), so the 2N braidings are c(s) and c(s⁻¹) for sᴺ = q. Say "the R-matrix braidings c(s) for the N roots s of q and their reverses, which are the c(s⁻¹) of the q⁻¹ model".

## C02 — The count of spherical structures in §2.1 is not scoped in k

Line 222, "for even N there are two", fails at k = 0, where the category is Vec and the grading has support {0} (as §0.1 says): there is one. The third paragraph of §2.1 treats k = 0, so adding "for k ≥ 1" to the first is enough.

## C03 — "The rank-two specialization" in §2.1 is the case N = 2

Line 232 says the rank-two specialization is stated separately; the case that needs separate statement is N = 2, where ω₂ denotes 0 and the Check of the same section calls it rank one (exponents 3 and 8). Write "N = 2".

## C04 — The tensor functor M ⊠ P → C of §3.1 is defined in the source only for braided C

Line 305 asks for "the tensor functor M ⊠ P → C" for every C of type R(N,k) with k > 0; [FMR] Proposition 3.1 assumes a braiding, which is what makes (Y, h) ↦ Y ⊗ h monoidal. The equivalence does hold without one (by §1.1, C is a cyclic twist of a quantum model, and a class in H³(ℤ/N, ℂ×) with N = mn, gcd(m,n) = 1 is a product of classes of the two factors), but the monoidal structure of the functor then comes from that decomposition, not from the tensor product alone. Say which construction is meant for unbraided C, or state the first sentence for braided C as the source does.

## C05 — Three *Needs:* lines omit or misdescribe what the section uses

§2.1 classifies spherical structures through the universal grading but lists neither PivotalSpherical Layer 9 nor the library's `TauCeti.PivotalCategory.characterEquiv` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Grading.lean`). §2.2 proves modularity by a transparent-object calculation and lists BraidedFusionAndModularData §1.1 only; the criterion relating invertibility of S to the transparent centre is its §1.2. The contracts call QuantumGroupsAtRootsOfUnity §4.3 "type-A tensor-generation/Weyl-filtration material"; §4.3 has the Weyl filtrations only, and tensor generation by X is §0.1's own target.

## C06 — `Suggested.lean` elaborates with a deprecation warning besides `sorry`

`import Mathlib.Data.Complex.Basic` is a deprecated module at the pin; the warning names its replacement, `import Mathlib.Basic.Complex.Basic`.

## C07 — `cyclic_crossing_unit` is closed by `simp` and asks an implementer for nothing

It is proved in the file in one tactic from the definition. If it is kept as a sanity check of the normalization r(0,j) = r(i,0) = 1, say so in its docstring; otherwise it is the README's Check of §0.2 and can live there.

## C08 — The module docstring names two of the headline families as not statable and is silent on the rest

It names the reconstruction of §1.1 and the ribbon recognition of §2.1. The 2N braidings of §1.2, the counts and the modularity criterion of §2.2 and the factorization of §3.1 are headline statements too and need the same missing carriers (the tilting quotient and the Kac–Walton ring are not in the pinned Tau Ceti; QuantumGroupsAtRootsOfUnity states them in its own file only). One sentence listing them completes the docstring.

## C09 — The cyclic cocycle and its pentagon are stated in three open roadmaps

§0.2 and `cyclic_pentagon` state ωη(i,j,l) = η^(l·⌊(i+j)/N⌋) and its cocycle identity; the open roadmaps SLTypeTensorReconstruction (§2.3) and SUTypeUnitaryReconstruction state the same cocycle, written with a carry function, each with its own pentagon proof. The three carriers differ, so the twisted categories are three objects, but the scalar cocycle is one. Whichever merges first should hold it, and the others cite it; a sentence in the scope section saying so would settle it here.

## N01 — TeX-style exponents and subscripts outside code spans

Nine lines (for example `s^{N(λ,λ+2ρ)}` in the conventions, `s₀^{ij}` in §0.2, `id_{2ω₁}` in §1.2) use `^{…}` or `_{…}` in running text; put them in code spans. In the conventions P(N,k) is written with ℕⁿ⁻¹ and λₙ₋₁ for N−1.

## N02 — Process sentences in the README and the docstring

"Prepared aided by Muse Spark and Codex" (README, last line, and the docstring), "no claim is made that the original 1993 text has been inspected" (References) and "These signatures have not been Lean-checked by the author on this head" describe the preparation, not the mathematics.

## N03 — The five Lean declarations have no docstrings and their names do not occur in the README

A reader cannot match `cyclicAssociator`, `cyclicCrossing` and the three theorems to §0.2 except by reading the bodies.

## N04 — [CGY] now has a second arXiv version

The README pins its locators to v1 (30 November 2026); v2 is dated 9 December 2026 and carries every cited number unchanged.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 ring, models, marking | N=2 any k; N=3,k=2, ord q=5; k=0 | Pieri X⊗Uⱼ=Uⱼ₋₁⊕Uⱼ₊₁; ord(q²)=5=u; alcove {0}, Sawin bound u≥N holds | sound | R03 (citation) |
| 0.2 cocycle ωη, pentagon | N=1..9, all i,j,k,l<N, η primitive | exponent difference ≡ 0 mod N in all 1+16+…+6561 cases | sound | — |
| 0.2 sign hexagons, r=s₀^(ij) | N=1..9 all triples; N=2, s₀=i; wrong r=s₀^(i+j) | both hexagons: 0 failures; ω(1,1,1)=−1, r(1,1)=i; wrong r(0,1)=i≠1 | sound; holds for odd N too, `hEven` not needed | — |
| 1.1 reconstruction ([CGY] 2.1.2, [FMR] 5.1) | k=0, k=1, N=2,k=2 | Vec; N classes of H³(ℤ/N); Ising: q²=±i, q=±: 2 fusion categories | sound; q ↦ −q redundancy kept explicit | R02 |
| 1.2 braidable twists ([CGY] 2.1.3) | N odd, N even | η=1 only; η=±1, C(q)⁻¹≅C(−q) | sound | — |
| 1.2 2N braidings, identity for c_X,X | N=2: eigenvalues; N=2,k=2 | s⁻¹q=s, −s⁻¹q⁻¹=−s⁻³; squares s², s⁻⁶ = θ ratios s⁸/s⁶, 1/s⁶; 4 per fusion category, 8 Ising braidings | sound | C01 |
| 1.2 gauge autoequivalences braided ([FMR] 5.5) | k≥2: X⊗X=2ω₁⊕ω₂; k=1 | multiplicity-free; at k=1 excluded by the Check | sound | — |
| 2.1 recovery from three twists | N=3,k=5, v=1 vs 13; N even | exponents 8,20,8 agree, 18 differs by −1; gcd of exponents 1 (N even), 4 (N odd) | false for odd N, 4∣u | R01 |
| 2.1 recognition by Tθ and dim X ([CGY] 2.5.2) | N=2,k=2, s=e^(πi/8) vs −s with sign | twists s³, s⁸ equal; dim X = √2 vs −√2; s⁹/s⁸=s | sound | C02, C03 |
| 2.2 counts Nφ(u), 4Nφ(u) | N=2,k=2; N=3,k=2 | 16 = 8 braided Ising × 2; 12 = 4 Fibonacci × 3 pointed | sound | — |
| 2.2 modular iff gcd(v,N)=1; φ(Nu), 4φ(Nu) | N=2,k=2; N=3,k=2; N even general | 4φ(8)=16 all modular; φ(15)=8=4×2; φ(2Nu)=2φ(Nu), two orbits | sound | C05 |
| 3.1 factorization ([FMR] 3.1) | N=12,k=6; gcd(N,k)=1; N=2,k=3 | m=1,n=12 (not 2); m=N, M neutral; m=2, M even part; gcd(m,nk)=1 so am+jnk=d solvable | sound for braided C | C04 |
| 3.1 residual braidings ([FMR] 5.4, 5.6) | N=2,k=2; N=4,k=2; k=1 | M=C, no degenerate braiding; M=Vec nondegenerate | sound as restated (count 2n not restated) | — |
| `cyclic_pentagon`, `sign_hexagons` | one-tactic probe with `simp` | goals remain (nested if-then-else) | not padding | — |
| `cyclic_crossing_unit` | `simp [cyclicCrossing]` | closes | padding | C07 |

- Source locators checked against the text: 20 ([CGY] 10: Thm 2.1.2, Cor 2.1.3, §§2.2–2.3, Thm 2.4.2, Prop 2.4.3, Thms 2.5.1–2.5.2, Cors 2.5.3–2.5.4, read in v2; [FMR] 10: Prop 3.1, Cor 3.2, §3.6, Thm 4.1, Thm 5.1, §5.1, Thms 5.3–5.4, Lemma 5.5, Thm 5.6; [EGNO] §§8.4, 8.10, 8.27.5).
- Library declarations opened at the pin: `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff` (`TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`), `TauCeti.PivotalCategory.characterEquiv` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Grading.lean`), `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), `TauCeti.balancedOfBraidedPivotal`, `TauCeti.TypeAHeckeAlgebra` (`TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean`); no tilting quotient, Kac–Walton ring or Verlinde ring in the pinned Tau Ceti.
- Cross-roadmap citations resolved on main: 22 rows above, 2 not stating what is used.
- Dependency check: `depcheck: 38 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. All eight suppliers are on main.
- Elaboration of `TauCetiRoadmap/TypeAFusionReconstruction/Suggested.lean`: succeeds; warnings: two `sorry`, one deprecated import (C06). `#check` types compared with §0.2: no binder lost; README and Lean agree on ωη and r.
- Automatic checks: the TeX-syntax hits are real (N01); the build warning is real (C06).

Downstream use: reconstruction (§1.1; taken from the summary and from the open consumer FiniteTypeAVOARealization, which cites §§1.1, 1.2, 2.1, 2.2), 5 clauses: fusion category over ℂ → Tau Ceti `IsFiniteSemisimpleCategory`, `SimpleClasses`; marking of type R(N,k) → §0.1; model C(N,k;q,s) with ord(q²)=u → QuantumGroupsAtRootsOfUnity §9.2 through §0.1; twist by ωη → §0.2; label-preserving tensor equivalence → §0.1.

Downstream use: ribbon recognition (§2.1), 6 clauses: k ≥ 2 → stated; ribbon categories → `TauCeti.RibbonCategory`, PivotalSpherical Layer 10; type R(N,k) → §0.1; equal Tθ → twist of `TauCeti.balancedOfBraidedPivotal`, conventions; equal dim X → `TauCeti.quantumDim`; ribbon equivalence preserving labels → §0.1. Neither statement was written in Lean: the Kac–Walton ring and the tilting quotient are not at the pins, as the docstring says.

Overlap check: read SUTypeUnitaryReconstruction, G2TensorCategoryReconstruction, FiniteTypeAVOARealization, SLTypeTensorReconstruction, BasedRingsAndFusionGradings (open), QuantumGroupModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, TypeAHeckeAlgebras (main); finite Verlinde reconstruction: this roadmap (the three open siblings say so); Hecke tower and root-of-unity quotient: TypeAHeckeAlgebras (R02); quantum modular data: QuantumGroupModularData; pointed cochain transport: ConcreteFusionCategories; the scalar cyclic cocycle: stated here and in two open siblings (C09).

Source independence: 11 passages compared with 3 sources, none shared beyond formulas; largest share [CGY] and [FMR], 10 each of 23 locators; contents compared with [CGY] §2 (2.1 fusion, 2.2 spherical, 2.3 twist, 2.4 braidings, 2.5 classification) and [FMR] §§3–5: independent (braidings precede spherical structures here, cocycles come first, the factorization last; the order is forced by the *Needs:* lines of §§1.2, 2.1, 3.1).

Research link: Layers 1–2 are the Kazhdan–Wenzl (1993) classification and its ribbon refinement by Creutzig–Gannon–Yang (2026); Layer 3 is Feng–Ming–Rowell (2022). The open roadmap FiniteTypeAVOARealization uses §§1.1–2.2 for the VOA reconstruction of [CGY] §4. Rests on the README's references and the two texts read.

## Not verifiable

- Kazhdan–Wenzl, *Reconstructing monoidal categories* (1993): no legal copy found; the README cites it only through [CGY] Theorem 2.1.2 and [FMR] Theorem 5.1, which were read.
- [CGY] v1: the text read is v2; that v1 carries the same numbers was not checked.
- The case counts in the description (2274, 576, 1350) were not reproduced; the identities were checked independently for N ≤ 9.

## Source issues

- **Misprint** in FMR at §5.1, p. 10: the source says the sign-twisted braiding multiplies c(Y,Z) by s to the sum of the two degrees; it should be s to the product of the degrees, as in the proof of its Proposition A.1; affects nothing.
- **Error** in FMR at Proposition 3.1 (proof), p. 6: the source solves im + jn = ℓ and treats the power jn of g as having degree jn; it should use the degree k of g, im + jnk = ℓ, solvable since gcd(m, nk) = 1; affects the proof.
- **Error** in CGY at the paragraph after Theorem 2.5.2, p. 10: the source says s is determined by the twists at ω₁, ω₂, 2ω₁; it should add ω₁+ω₂ for N > 2 as in the proof of Proposition 2.3.1 (N = 3, ℓ = 5: v = 1, 13 agree on the three); affects nothing.
- **Error** in CGY at Theorem 2.1.2, p. 5: the source says q, with q² of order ℓ+N, is unique up to inversion; it should allow q ↦ −q as well, with the change of class its own Corollary 2.1.3(ii) gives; affects a stated result.

## For the human reviewers

- Scope: §§1.2, 2.1, 2.2 rest on [CGY], arXiv:2611.41450, an unrefereed preprint first posted 30 November 2026; Layers 1 and 3 also on [FMR], arXiv:2202.00121, and Kazhdan–Wenzl (1993).
- Not tested: the 1993 Kazhdan–Wenzl paper was read by neither the author (README, References) nor this review; §1.1 relies on two later restatements, which differ in the range of q.
- Licence: README line 429 and the `Suggested.lean` docstring state that the text was prepared with two AI tools; no formalisation the Lean file could be adapted from was found.
