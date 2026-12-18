# Review of AlgebraicCobordismAndDegreeFormulas (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** Needs changes, for four findings, all P2.

- Oriented cohomology theories, their formal group laws, the Chow and `K₀` examples and the construction of `Ω_*` are already owned by MotivicHomotopyAndCobordismDictionary, which comes earlier in the merge order.
- §4.1 relies on reading the Chern numbers of a stably complex manifold off its class in `MU_*`. It cites TangentialBordism §6.2 for this, but that section is about Stiefel–Whitney numbers, and no roadmap states the fact.
- A Check in §1.1 says the naive cobordism quotient does not map onto `Ω_*(X)`. That is false.
- The overview's fixed-point-equivalence headline leaves out that the actions are holomorphic.

There are six small corrections and one format note. One point is left for a human: Levine–Morel, the most-cited source, could not be read legally.

## R01 (P2) — Oriented cohomology theories, their formal group laws, the Chow and `K₀` examples and the construction of `Ω_*` already have an owner, MotivicHomotopyAndCobordismDictionary, which is earlier in the merge order

As things stand, two roadmaps would build the same carriers, and neither implementers nor consumers can tell which one is canonical.

The open pull request #6633 (head 40a30eb) adds MotivicHomotopyAndCobordismDictionary. In `TauCetiRoadmap/MotivicHomotopyAndCobordismDictionary/README.md` it:
- defines oriented cohomology theories on `Sm_k` over any field, with the axioms (D1), (D2), (A1), (A2), (PB) and (EH) (§0.1, line 134);
- proves the formal group law, `[ℙ¹]_A = −a₁₁` and the classifying map through `TauCeti.LazardRing.lift` (§0.2, line 181);
- makes `CH^*` and `K₀[β, β⁻¹]` oriented theories with laws `u + v` and `u + v − βuv` (§0.3, line 236);
- constructs `Ω_*` in the same four steps `Z_* → Z̲_* → Ω̲_* → Ω_*` (§1.1, line 354);
- claims all of this in its "Owned here" list (lines 1872–1875).

This README states the same objects with the same axioms: the first definition of §0.1, the formal group law, classifying homomorphism and two examples of §0.2, and the construction in §1.1. Its "Scope and ownership" (lines 1096–1099) claims them as well. The dictionary sits at position 103 of the merge order and this roadmap at 509, and the dictionary adds a new folder, so it is a legal supplier.

The smallest change:
- Cite MotivicHomotopyAndCobordismDictionary §§0.1–0.3 and §1.1 for these definitions, in the `*Needs:*` lines of §§0.2, 1.1 and 2.3 and in "Exact supplier contracts".
- Keep here what the dictionary does not state: oriented Borel–Moore functors with products, geometric type, universality by construction (Levine–Morel Theorem 2.4.13), the higher Chern classes with the splitting principle, generators, degree zero, and everything from §1.2 on.
- Narrow "Scope and ownership" to match. Layer 2 stays this roadmap's own: the dictionary cites the localisation, universality and Lazard theorems without proving them (its §1.1, last paragraph).

## R02 (P2) — The fact that the Chern numbers of a stably complex manifold are read off its class in `MU_*` is cited to TangentialBordism §6.2, which does not state it, and no roadmap does

This leaves three statements without a provider:
- the last item of §4.1: for a closed stably complex manifold `M` of real dimension `2d`, `s_d([M])` equals `⟨s_d(TM), [M]⟩`;
- the manifold form of the Corollary in §4.3: `ℓ²` divides `s_d(X)` if and only if it divides `s_d(Y)`, for compact complex manifolds;
- the §4.3 Checks that compute `s₁` of `ℂℙ¹` and of a torus.

The contract (line 1224) says TangentialBordism §6.2 gives two things: that Chern numbers detect stably complex bordism, and that the Hurewicz image of `[M]` is the generating polynomial of the Chern numbers of the stable normal bundle. On main, the three relevant sections say otherwise:
- TangentialBordism §6.2 (its README line 1637) is Stiefel–Whitney-number detection for unoriented bordism `ΩO`.
- TangentialBordism §5.4 builds `Ω^U ≅ MU` and then says that MU's coefficient calculation, characteristic-number detection and generators "remain BordismFormalGroups'" (line 1461).
- BordismFormalGroups §2.3 (line 831) proves only that the homotopy Hurewicz map `π_*MU → H_*(MU)` is injective, with its values on generators. It never identifies the image of the class of a manifold with its normal Chern numbers.

A search of the roadmaps on main finds the statement nowhere.

The smallest change is to state it in §4.1 as this roadmap's own target, with a locator in Milnor–Stasheff §16 or in Stong. Under the isomorphism `Ω^U_* ≅ MU_*` of TangentialBordism §5.4, the Hurewicz image of `[M]` is `Σ_α ⟨c_α(ν_M), [M]⟩ b^α`, and therefore `s_d([M]) = ⟨s_d(TM), [M]⟩`. Alternatively, add it as a new section at the end of TangentialBordism Layer 6, after §6.6. Either way, replace "TangentialBordism §6.2" in the `*Needs:*` line of §4.1 (line 850), in the Dependencies of Layer 4 (line 1079) and in the contract.

## R03 (P2) — A Check in §1.1 says the naive cobordism quotient does not map onto `Ω_*(X)`; it does, and what fails is injectivity

The Check (lines 294–298) misstates how naive cobordism relates to `Ω_*`, and it contradicts the Generators item of the same section.

Take `g : Y → X × ℙ¹` projective, with `Y` smooth and smooth fibres over `0` and `∞`. Both fibres are zero schemes of transverse sections of `π^*O(1)`, so `[Y₀ → X] = [Y_∞ → X]` already holds in `Ω_*(X)`. The naive quotient therefore maps to `Ω_*(X)`, and the map is onto by the Generators item of §1.1 (Levine–Morel Lemma 2.5.11).

Levine and Pandharipande make the same point from the other side:
- Their §0.5 shows the naive relation is the double point relation with `B` empty, so the naive quotient surjects onto `ω_*(X) ≅ Ω_*(X)` by their Theorem 1.
- Their §0.1 notes that the naive theory "bears no resemblance" to complex cobordism: it has too few relations.

The smallest change is "maps onto `Ω_*(X)` but is not isomorphic to it in general". Please also check that Levine–Morel's Remark 2.4.8 says this, together with the clause about line bundles without transverse sections. I could not read the remark.

## R04 (P2) — The overview's fixed-point-equivalence headline omits that the actions are holomorphic, and without that it is false

As written (lines 49–53), the headline covers any smooth action on a compact complex manifold: two such manifolds with `(ℤ/ℓ)^n`-actions, the same finite fixed-point sets and isomorphic tangent representations have the same `t_{d,r}`.

A counterexample: take `ℓ = 2`, `n = 1`, the antipodal involution `z ↦ −1/z̄` of `ℂℙ¹`, and the empty manifold. Neither has a fixed point, yet `t_{1,1}(ℂℙ¹) = 1` (Check of §3.3) while `t_{1,1}(∅) = 0`. The theorem of §4.3 (line 1021) assumes holomorphic `G`-actions.

The smallest change is "compact complex manifolds with holomorphic `(ℤ/ℓ)^n`-actions".

## C01 — `prime_dvd_sNumber` and `exists_sNumber_eq_prime` follow in a few lines from Tau Ceti, so as targets they ask an implementer for nothing

In a scratch copy, each closed in five lines:
- `prime_dvd_sNumber` from `TauCeti.LazardRing.lazardGcd_dvd_coeff_single_hurewicz`;
- `exists_sNumber_eq_prime` from `TauCeti.LazardRing.coeff_single_hurewicz_generator` at `−x_d`;
- both together with `TauCeti.lazardGcd_eq_minFac_of_isPrimePow`, which gives `lazardGcd(ℓ^ν) = ℓ`.

README §3.2 already names these library lemmas as the facts. If the two theorems are kept to pin the sign and normalisation of `sNumber` against the library, say so in their docstrings.

## C02 — In §3.3, `v` stands both for the variable of `𝔽_ℓ[v]` and for the second variable of a formal group law

Because of the clash, the law over `𝔽_ℓ[v]` is written as `Σ a_{ij} v^{(i+j−1)/d} uⁱ vʲ` (line 752) and as `u + v + v u v` (in the first Check of §3.3, line 799). Neither can be read as intended. Writing the law's second variable as `w` fixes both.

## C03 — Step 5 of §4.2 identifies Landweber exactness at `ℓ` with `FormalGroup.IsLandweberRegular`, which asks it at every prime

Line 942 identifies the two. At the pin, `FormalGroup.IsLandweberRegular` (`TauCeti/RingTheory/FormalGroup/Height/Regular.lean`) quantifies over all primes. Haution's Definition 2.3.15, which step 5 and his Proposition 6.1.10 use, fixes one prime. The step only shows that `T⁻¹A` is Landweber exact at `ℓ`. Say "at ℓ", or note that Tau Ceti's predicate is the conjunction over all primes.

## C04 — The contract attributes homotopy invariance for torsors to SchemeAndStackFoundations §5.13, which states it only for total spaces of vector bundles

§5.13 (its README line 10019) covers the total space `E → X`. The torsor case is what (EH) for `CH^*` in §0.2 needs. It follows from §§5.2 and 5.4: a torsor under `E` is the complement of `ℙ(E)` in `ℙ(F)` for an extension `F`. Amend line 1189, or derive it in a sentence in §0.2.

## C05 — The module docstring of `Suggested.lean` blames every non-statable headline on the missing `Ω_*`; for some, the missing carrier is something else

- Rost's degree formula and the divisibility of `s_d(X)` are statements about varieties and never mention `Ω_*`. What they lack at the pin is Chern classes of vector bundles in Chow groups; Tau Ceti has only topological first Chern classes.
- The manifold theorems of §§4.2–4.3 lack a complex bordism ring of stably complex manifolds, which neither library has.

Naming these carriers would make the docstring accurate.

## C06 — The pull request's description says the six roadmaps have "layers following Haesemeyer and Weibel", which does not describe this folder

Here, Layers 0–2 rest on Levine–Morel and Levine–Pandharipande. Only Layers 3–4 draw on Haesemeyer and Weibel, Chapter 8. The sentence also describes the roadmaps by a source's arrangement, which the planning principles exclude. Suggested text: "Six roadmaps are added toward the proof of the norm residue theorem given in Haesemeyer and Weibel, *The Norm Residue Theorem in Motivic Cohomology*:".

## N01 — The README names none of the twelve declarations of `Suggested.lean`

The Lean docstrings point back to README §§3.2–3.3, but no link runs the other way. Naming `sNumber`, `HeightHom` and `HeightHom.tNumber` where §§3.2 and 3.3 define `s_d`, height-`n` homomorphisms and `t_{d,r}` would let a reader match each prose statement to its formal one.

## Questions for the author

- Before their Theorem 8.12, Haesemeyer and Weibel cite Levine–Morel "Thm. 4.4.23" for the higher degree formula. §3.3 cites Theorem 4.4.24, and the References say the preprint's numbering agrees with every number Haesemeyer and Weibel quote. Which number does the preprint give? (I could not read Levine–Morel.)
- The Conventions say Levine and Morel define `s_d` through `−T_X`, so their number differs from the present one by a sign. Haesemeyer and Weibel's Remark 8.9.1 identifies Levine–Morel's `S_d` with their `s_d` and mentions no sign. Which convention does Levine–Morel's Lemma 4.4.19 use? (Same obstacle.)

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 K₀ law and Checks | ℙ¹; O(1), O(2) | `(1−L^∨M^∨)β⁻¹ = u+v−βuv`; `c₁(O(2)) = 2c₁(O(1))` as `[O_pt]² = 0`; `π_*(1) = χ·β = β` | holds | none |
| 0.1/0.2/1.1 ownership | dictionary §§0.1–0.3, 1.1 | same axioms D1–EH, same four-step construction, same laws | two owners | R01 |
| 1.1 Ω_* and Checks | genus-g curve; naive quotient | `[C] = (1−g)[ℙ¹]` from `s₁ = 2−2g`; naive relation holds in Ω_*, onto by generators | one Check sentence false | R03 |
| 1.2 divisor and blow-up formulas | conic in ℙ²; Bl_pt ℙ² | `[C] = 2[ℙ¹]−[ℙ¹]`; general formula gives `[F₁] = a₁₁² = [ℙ¹×ℙ¹]`, Chern numbers (8,4); multiplicative case `b²` both | holds | none |
| 1.3 double point relations | conic pencil; `C_g → C_{g−1} ∪ ℙ¹` | `[conic] = [ℙ¹]`; `(2−g)+1−2 = 1−g` times `[ℙ¹]`; LP §§0.3–0.4, Thm 1 match | holds | none |
| 2.1 localization (headline) | ℙ¹ ⊃ pt, 𝔸¹ | `Ω_*(k) ↪ Ω_*(k)⊕Ω_{*−1}(k) ↠ Ω_{*−1}(k)`; point class `ξq^*(1)` | holds | none |
| 2.2 homotopy, PBF (headline) | X×ℙ¹; ℙ^n; 𝔸^N | `q_*(ξ q^*a) = a`; `c̃₁` kills `i_{∞*}`; `Ω_m(𝔸^N) = 0` for `m < N` | holds | none |
| 2.3 universality (headline) | `A = K₀[β,β⁻¹]`, X = Spec k | `ϑ[Y] = χ(O_Y)β^{dim Y}`, `[ℙ^n] ↦ β^n` | holds | none |
| 2.4 Ω_*(k) = 𝕃 (headline) | Ω₂, Ω₁ | (c₁², c₂): ℙ² (9,3), ℙ¹×ℙ¹ (8,4), det 12 ≠ 0; `[ℙ¹] = −a₁₁ ↦ −2b₁` | holds | none |
| 2.5 Chow, K₀ (headline) | degree 0; ℙ^n | `𝕃_{>0}Ω_*` vanishes in degree 0 as `Ω_{<0} = 0`; `[ℙ^n] ↦ β^n`, `↦ 0` in CH | holds | none |
| 3.1 general degree formula (headline) | X = pt; pointless conic; ℙ¹ | `I(pt) = 0`; `I(conic) = 2𝕃` (closed points even); `I(ℙ¹) = 𝕃`; HW 8.6–8.8 match | holds | none |
| 3.2 s_d, Rost (headline) | ℙ^d; degree-e hypersurface; ℓ=2 conic | `s_d(ℙ^d) = d+1`; `e(d+2−e^d)`; `e = ℓ` gives `s/ℓ ≡ 1`; `2−2g ≡ 2deg f mod 4` | holds | none |
| `sNumber` sign | `[ℙ¹] = −a₁₁` | `F = X+Y+2b₁XY+…` so `a₁₁ ↦ 2b₁`, `sNumber₁[ℙ¹] = 2 = s₁(ℙ¹)`; `c_(d)(−T) = −s_d` | holds | none |
| `prime_dvd_sNumber`, `exists_sNumber_eq_prime` | scratch proofs | 5 lines each from `lazardGcd_dvd_coeff_single_hurewicz`, `coeff_single_hurewicz_generator`, `lazardGcd(ℓ^ν) = ℓ` | true, padding | C01 |
| `HeightHom` | ℓ=2, n=1; n=0 | `u+w+vuw`: `[2] = vu²`, `a₁₁ ↦ v`; n=0 empty (ℓ-series order ≥ 2 in char ℓ) | holds | none |
| 3.3 t_{d,r} properties | ℙ¹, products, ℓ=2 | `t_{1,1}(ℙ¹) = 1 = s₁/2`; `ψ(x) = a v^i` on `𝕃_{id}` gives multiplicativity | holds | none |
| 3.3 higher degree formula (headline) | X×X vs X₁×X₂ towers | X×X→X has a rational generic point (fails); `deg η` divides `deg h` | holds | none |
| 4.1 realization | ℂℙ^n; genus-g curve | `ρ[ℙ^n] = [ℂℙ^n]`, `s_n = n+1`; `(1−g)[ℂℙ¹]` | holds; s_d on manifolds unsupplied | R02 |
| 4.2 tom Dieck (headline) | n=1 free G; Heisenberg on ℂℙ^{ℓ−1} | `ℓ ∈ (ℓ)`; `ker(H₁→H₁[x⁻¹]) = ([ℓ](x)/x)`, ε = ℓ; Chern numbers `∏C(ℓ,i) ≡ 0` | holds | none |
| 4.3 theorem and Checks | ℂℙ¹ vs torus involutions | 2 and 4 fixed points, sign character; `s₁ = 4, 0`, both ≡ 0 mod 4; Riemann–Hurwitz `m ≡ 2g−2 mod 4` | holds | none |
| overview fixed-point headline | antipodal ℂℙ¹ vs ∅ | both fixed-point-free; `t_{1,1} = 1` vs `0` | false without "holomorphic" | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §5.4 | yes | yes | projective bundles |
| 0.2 | SchemeAndStackFoundations §§5.2, 5.3, 5.4, 5.6, 5.7, 5.13 | yes | yes, torsors partly | torsor case derivable from §§5.2, 5.4 (C04) |
| 1.2 | SchemeAndStackFoundations §§4.17, 5.5 | yes | yes | SNC divisors, deformation to normal cone |
| 1.3 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | strong non-embedded resolution |
| 2.1 | ResolutionOfSingularitiesCharacteristicZero §§5.2, 6.2, 7.5 | yes | yes | embedded resolution, SNC compactification |
| 2.2 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| 2.3 | SchemeAndStackFoundations §5.5; ResolutionOfSingularitiesCharacteristicZero §§5.2, 7.5 | yes | yes | |
| 2.4 | SchemeAndStackFoundations §§5.4, 5.6, 5.8; WeakFactorizationOfBirationalMaps §8.5 | yes | yes | weak factorization of proper birational maps |
| 2.4 | ResolutionOfSingularitiesCharacteristicZero §§5.2, 7.5 | yes | yes | §5.2 (centres over the singular locus, smooth strict transform SNC with the exceptional boundary) gives the SNC total transform of the hypersurface in `ℙ^{n+1}` |
| 2.5 | SchemeAndStackFoundations §§5.1–5.3, 5.6–5.8 | yes | yes | |
| 2.5 | ResolutionOfSingularitiesCharacteristicZero §§5.2, 7.5 | yes | yes | §7.5: projective birational `Z̃ → Z`, regular hence smooth over a field of characteristic zero; §5.2: SNC support for `div(g)` |
| 3.1 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | projective resolutions of each integral `Z`, of graph closures and of components of `Z ×_X X'`; covers reduced finite type over a characteristic-zero field |
| 3.2 | SchemeAndStackFoundations §§4.13, 5.4, 5.6–5.8 | yes | yes | Bertini over an infinite field |
| 3.3 | BordismFormalGroups §§3.1, 3.2, 5.3 | yes | yes | p-typical laws, Honda law, height ideals |
| 4.1 | BordismFormalGroups §§2.1, 2.3 | yes | yes | orientations, Quillen's theorem |
| 4.1 | TangentialBordism §5.4 | yes | yes | complex instance `Ω^U ≅ MU` |
| 4.1 | TangentialBordism §6.2 | yes | no | Stiefel–Whitney detection for ΩO (R02) |
| 4.1 | CharacteristicClasses §3.2 | yes | yes | |
| 4.2 | BordismFormalGroups §§2.1, 2.3, 5.3 | yes | yes | |
| 4.2 | TangentialBordism §§2.2, 5.4 | yes | yes | stable structures; complex instance |
| 4.2 | CharacteristicClasses §3.0 | yes | yes | |
| 4.3 | TangentialBordism §§2.2, 3.1, 5.4 | yes | yes | reversal gives the negative |

- Downstream use: Rost's degree formula (NormVarietiesAndRostVarieties "Transfer along maps"; HW Theorem 8.9), 6 clauses: characteristic zero → Layer 3 standing hypothesis; W, X smooth projective of dimension `ℓ^ν−1` → Conventions, §3.2; `deg(f)` → Conventions; `s_d` → §3.2 with SchemeAndStackFoundations §§5.4, 5.6; zero-cycle hypothesis → Conventions; congruence → §3.2 via §3.1, §2.4, `TauCeti.LazardRing.lazardGcd_dvd_coeff_single_hurewicz`. Not statable in Lean at the pin (no Chow Chern classes).
- Downstream use: higher degree formula (NormVarietiesAndRostVarieties DN argument; HW Theorem 8.12), 6 clauses: tower → §3.3; generic-fibre zero cycles → Conventions; ψ → §3.3, `HeightHom`; `t_{d,r}` → `HeightHom.tNumber`; `I(X)` and the general degree formula → §3.1; `ψ(I(X)) = 0` → §3.3 route.
- Downstream use: equality of `t_{d,r}` for `G`-fixed point equivalent smooth projective `G`-varieties over a field of characteristic zero (NormVarietiesAndRostVarieties "Equivariant transfer"), 5 clauses: `G = μ_ℓ^n` constant → §4.3 varieties item; fixed point equivalence → §4.3 definition, which agrees with HW's for `μ_ℓ^n` via Haution 3.1.3; realization → §§4.1, 4.3; `[X]−[Y] ∈ I_n` → §4.3 theorem ← §4.2; the `s_d` corollary → §3.3 property 3. Its manifold form needs the clause of R02.
- Overlap check: read MotivicHomotopyAndCobordismDictionary, BordismFormalGroups, StringOrientation, VirtualFundamentalClassPartII. Shared: oriented cohomology theories, their formal group laws, the CH and K₀ examples and the construction of Ω_*, owned by MotivicHomotopyAndCobordismDictionary (R01); the Lazard ring and height ideals, owned by Tau Ceti and BordismFormalGroups and cited here. Nothing else is shared.
- Source locators checked against the text: Haesemeyer–Weibel 22 (§§8.1–8.4, (8.1) to Corollary 8.17); Levine–Pandharipande 8 (§§0.1, 0.3–0.5, Theorems 1–2, Corollary 3, Lemma 9); Haution 16 (2.3.1–2.3.8, 2.3.15, 3.1.3, 5.1.1, 5.1.3–5.1.5, 6.1.4, 6.1.5, 6.1.10, 6.2.4, 6.2.6, 7.1.3); Merkurjev 9 (6.2, 7.2, 7.5–7.9, (7.10), 7.11, 8.2).
- Library declarations opened at the pin: Tau Ceti `LazardRing/Hurewicz.lean`, `LazardRing/Basic.lean` (`grading`, `lift`), `Height/Ideal.lean`, `Height/Regular.lean`, `Honda.lean`, `Chow/Degree.lean`, `Chow/Localization.lean`, `SymmetricCocycle/Basic.lean`; Mathlib `RepresentationTheory/Character.lean`, `Maschke.lean`, `RingTheory/FormalGroup/Basic.lean`. All 33 cited names resolved by `#check` or by reading the source.
- Cross-roadmap citations resolved: 24 supplier citations to 6 roadmaps on main (table above), plus the consumer citations from NormVarietiesAndRostVarieties and MotivicSteenrodOperations (§§3.1–3.3, 4.3).
- Automatic checks: every check passed, with only the bare `import Mathlib` note. Dependency check output: `depcheck: 43 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the nine `sorry` warnings. `#check @name` on all 12 declarations matches the README's generality; `sNumber_mul_eq_zero` and `prime_dvd_sNumber` are harmless generalisations (no `i + j = d`; all `x ∈ 𝕃`). One-tactic probe: `simp` does not close `tNumber_mul` or `heightIdeal_le_ker`.

Source independence: 14 passages compared with 4 sources (Haesemeyer–Weibel Definitions 8.6, 8.11, 8.15, Theorems 8.7, 8.9, 8.12, 8.16; Levine–Pandharipande §§0.3, 0.4, Lemma 9; Haution 2.3.2, 6.2.6; Merkurjev 7.7, 7.11). No wording is shared beyond definitional phrases of at most 12 words. Largest share: Levine–Morel, about 75 of about 140 locators. Contents compared with Haesemeyer–Weibel (table of contents read): Layers 3–4 draw on its §§8.2–8.4 in the order the Needs lines force (§3.1 → §3.2 → §3.3 → §4.3), and Layers 0–2 have no counterpart there. Levine–Morel's contents were not read; by its own locators, Layer 2 merges its Chapters III, IV, VI and VII. Independent as far as checked.

Research link: Layers 3–4 are the degree formulas and the fixed-point theorem that Haesemeyer–Weibel (2019, Chapter 8) use in Theorem 10.12, Proposition 10.14 and the DN Theorem 8.18 to show that norm varieties are ν_{n−1}-varieties, in the proof of the norm residue theorem of Rost and Voevodsky. This rests on the introduction to their Chapter 8 and on the README.

Scope: mainstream mathematics — headline targets in Levine–Morel (Springer Monographs in Mathematics, 2007), Haesemeyer–Weibel (Annals of Mathematics Studies 200, Princeton, 2019), Levine–Pandharipande (Invent. Math. 176, 2009, Springer record), Merkurjev (Contemp. Math. 300, AMS, 2002), tom Dieck (Topology 9, 1970); listings checked by search; no cited author is the pull request's author.

## Not verifiable

- Levine–Morel, *Algebraic Cobordism* (Springer, 2007). Springer's copy is paywalled; arXiv math/0304206 is Levine's ICM survey, not the book; the K-theory archive preprint 0547 timed out, and it is an early version anyway. About 75 locators are unchecked, including the sample's 0.2, 1.1, 2.2 and 2.3 and the Levine–Morel locators in 1.2, 2.1, 2.4, 2.5 and 3.3. The numbers 2.3.4, 2.4.10, 2.5.11, 3.2.7, 4.3.1, 4.3.7, 4.4.2, 4.4.4, 4.4.15, 4.4.19, 4.4.22(3), 4.4.23 and 4.5.1 were cross-checked against Haesemeyer–Weibel's citations of them.
- tom Dieck's two papers (Topology 9, 1970) and Floyd (Topology 10, 1971) are paywalled (Elsevier). The theorem of §4.2 was checked only through Haesemeyer–Weibel Lemma 8.14 and Haution Theorem 7.1.3.
- Quillen 1971, Milnor–Stasheff, Ravenel and Landweber 1970 were not fetched: they are background citations outside the sample.

Automatic checks set aside as false positives: the signature listing and the library-match search read the word "about" in line 19 of the module docstring of `Suggested.lean` as a theorem named `about`. There is no such declaration.

## Source issues

- **Error** in HaesemeyerWeibel at the proof of Theorem 8.12, p. 108 (authors' version of 27 June 2018): the source says the degree of the closed point η equals deg(f_i); it should be that deg(η) divides deg(f_i), since Z may map onto its image with degree greater than one; affects nothing.
- **Gap** in HaesemeyerWeibel at the proof of Lemma 8.14, p. 109: the source takes I(n) generated by ℓ and any manifolds M_i of dimension ℓ^i − 1 generating MU_* modulo decomposables; the M_i must also have all Chern numbers divisible by ℓ (Haution, Lemma 2.3.7) to give the invariant ideal; affects nothing.

## For the human reviewers

- Not tested: Levine–Morel, *Algebraic Cobordism* (about 75 of about 140 locators, the largest share), could not be read legally. Wording and arrangement were not checked against its text or its table of contents; arrangement was compared only through the chapter numbers in the README's own locators.
