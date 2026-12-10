# Review of ArithmeticGaloisDuality (pull request #4811 at eda7449)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 70 changed lines since `5255483`. The change is a supplier addition, the new §R02.4.8 (a central division algebra of degree `n` over a number field has a cyclic maximal subfield of degree `n` and is the cyclic algebra `(E/F, σ, a)`) with four added list lines; the folder is identical to the head the previous review read, which had no findings to repair. The statement, the three steps of its route, both Checks, its supplier citations, the nine Tau Ceti declarations it names and the added list lines were recomputed and resolved again and are correct: no findings. Two small corrections, both on untouched text, and three format notes remain, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, line 150, uses the deprecated alias `continuous_subtype_val`

The file elaborates at the pins, but with one warning besides the `sorry` warnings: the continuity proof inside the real-place restriction statement uses `continuous_subtype_val`, which the pinned Mathlib keeps only as a deprecated alias of `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`). The file stops building when the alias is removed. Writing `continuous_subtypeVal` changes no statement. This pull request does not touch the file; the repair belongs in a separate pull request.

## C02 — Untouched text: two Tau Ceti names in Layers R02.3–R02.4 and the Tau Ceti contracts are not declared at the pin

`TauCeti.ClassFieldTheory.muNRepH2Equiv` (README lines 1781, 2738, 2769, 7757) and `TauCeti.semilocalEquiv` (lines 1910, 1931) are declared nowhere in the pinned Tau Ceti, so an implementer who searches for them finds nothing. The pin has `TauCeti.ClassFieldTheory.h2MuEquivZMod` (`ClassFieldTheory/Brauer/RootsOfUnity.lean`), `unitsRepH2Equiv` (`ClassFieldTheory/Brauer/Basic.lean`) and `adicCompletionSemilocalEquiv` (`RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`). Name the declarations the routes use, or describe the maps in words. For a separate pull request.

## N01 — The added Dependencies bullet of Layer R02.4 (lines 4508–4509) reads as if SemisimpleAlgebras named the Brauer–cohomology comparison

In "§§6.1–6.2, and Tau Ceti's Brauer–cohomology comparison and crossed-product declarations named in its *Needs:* line, for §R02.4.8", "its" reads as SemisimpleAlgebras', which names neither `TauCeti.brauerCohomologyEquiv` nor the crossed-product declarations. "named in the *Needs:* line of §R02.4.8" would be unambiguous.

## N02 — Three steps of the §R02.4.8 route are in the pinned libraries but named only in words

"The two cocycles are cohomologous" is `TauCeti.TwoCocycle.cohomologyClass_eq_iff`; "by Wedderburn's theorem" is Mathlib `IsSimpleRing.exists_algEquiv_matrix_divisionRing_finite`; `uⁿ = a` in the cyclic crossed product is `TauCeti.CrossedProduct.basis_pow_eq_algebraMap`. Adding them to the *Needs:* line would point an implementer to them.

## N03 — In §R02.4.8 the letter `a` stands for two things

The statement has `uⁿ = a` with `a ∈ Fˣ`, and step (2) invokes §R02.4.7 "with `a = n`", where `a` is that section's degree. "§R02.4.7 with its degree equal to `n`" would avoid the clash.

## Verified sound

Previous review: accepted with no findings, so there is nothing to mark repaired; its two small corrections and three format notes concern text this head leaves as it was, and stand above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| R02.4.8 statement | n = 1; n = 2, `(−1,−1)_ℚ`; n = 3 over ℚ | n = 1: E = F, u = a. n = 2: `j i j⁻¹ = −i`, `j² = −1`. n = 3: `ℚ(ζ₉)⁺` local degree 3 at 2, 3. Matches MilneCFT VIII Thm 2.6 | true | none |
| "for a generator σ" (some / every) | any generator σ | Skolem–Noether gives u; `uⁿ` centralises E so lies in E, commutes with u so lies in `E^σ = F` | true for every generator | none |
| Route (1): `n·inv_v(D) = 0` | `(−1,−1)_ℚ`, E₀ = ℚ(i); control ℚ(√2) | ℚ(i): degrees sum to 2, `2·½ = 0`. ℚ(√2): two real w of degree 1 would force `inv_∞ = 0`; it does not split ℍ | true | none |
| Route (2): R = ∅ for odd n; L splits D | odd n with `inv_v = ½`; F = ℚ, n = 3, S = {2, 3}; S = ∅ | `n·½ = ½ ≠ 0`, so R = ∅. `3·(±1/3) = 0`. S = ∅: §R02.4.7 route enlarges S, still degree n | true | none |
| Route (3): CSA of dimension n² in the class of D is ≅ D | `M_r(D)` | `r²n² = n²` gives r = 1; control `M₂(ℚ)`: dimension 4, trivial class, representative of degree 1 | true | none |
| Check 1 (Hamilton) | `(−1,−1)_ℚ`, ℚ(i) | invariants ½ at 2, ∞; 2 ramified in ℚ(i), ∞ complex; `j² = −1` | true | none |
| Check 2 (degree 3) | `(ℤ/9)ˣ/{±1}`; `x³ − 2` | `2³ = 8 ≡ −1 mod 9`: order 3 modulo ±1. `x³−2` Eisenstein at 2; `y³−3y²+3y−3` Eisenstein at 3; ℚ(∛2) not normal | true; excludes "every maximal subfield is cyclic" | none |
| §R02.4.7 (cited, untouched) | a = n, R nonempty with n even | local degree n on S, 2 on R; Cor 2.5 on printed p. 232, its proof on p. 233 | covers the use | none |
| Dependencies line 4508–4509 | SemisimpleAlgebras on main | §6.1 and §6.2 exist (its lines 591, 618) | true; wording N01 | N01 |
| Downstream line 7426–7427 | FaltingsPartII at this head | §3.4 route (line 547), *Needs:* (549), contract (1196) cite §R02.4.8 | true | none |
| Tau Ceti list 7769–7776 | 9 names at the pin | all declared under the namespaces written; `brauerCohomologyEquiv_baseChange` wants L finite with an embedding in `Kˢ`: E₀ and L qualify | true | none |
| Roadmap list 7804–7806 | SemisimpleAlgebras §§6.1–6.2 | division representative, uniqueness (§6.1); separable splitting subfield of degree deg D, kernel criterion (§6.2) | true | none |
| `Suggested.lean` line 150 | elaboration at the pins | exit 0; `sorry` warnings and one deprecation warning | builds | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.4.8 | ArithmeticGaloisDuality §R02.4.7 | yes, README line 4352 | yes: cyclic L/F of degree a, local degree a on finite S, R complex, R = ∅ for odd a | used with a = n |
| R02.4.8 | ClassFieldTheory Layer 5 | yes (main and this head) | yes: local invariant, `invMap_brRes` (`inv(res x) = [L:K]·inv x`), nonarchimedean | real places treated in the route itself |
| R02.4.8 | ClassFieldTheory Layer 10 | yes (main and this head) | yes: `finiteInvAt`, `infiniteInvAt`, `brLocalization_injective` | |
| R02.4.8 | SemisimpleAlgebras §6.1 (the roadmap `RepresentationTheory/SemisimpleAlgebras`) | yes, main | yes: division representative, unique up to isomorphism | |
| R02.4.8 | SemisimpleAlgebras §6.2 (the roadmap `RepresentationTheory/SemisimpleAlgebras`) | yes, main | yes: separable splitting subfield of degree deg D; split ⇔ kernel of base change | |
| FaltingsFinitenessAndIsogenyTheoremsPartII §3.4 (consumer) | ArithmeticGaloisDuality §R02.4.8 | yes | yes: number-field centre, every index | merge order 68 before 403 |

- Downstream use: FaltingsPartII §3.4, cyclic presentation of a division algebra over its number-field centre, 4 clauses: centre F a number field → R02.4.8 hypothesis; cyclic maximal subfield of degree the index → R02.4.8; `u` with `uxu⁻¹ = σ(x)` and `D = ⊕uⁱE` → R02.4.8; `uⁿ = a ∈ Fˣ` → R02.4.8.
- Source locators checked against the text: 2 (MilneCFT VIII Cor 2.5, MilneCFT line 10549, printed p. 232; Thm 2.6 and the paragraph on cyclic algebras, MilneCFT lines 10579–10590, printed p. 233). §R02.4.8 itself has no source line and derives from its *Needs:* items, as the route shows.
- Library declarations opened at the pin: Tau Ceti `Algebra/CrossedProduct/Comparison.lean`, `CrossedProduct/BaseChange/Naturality.lean`, `BrauerGroup/BaseChange.lean`, `CentralSimple/MaximalSubfield/Separable.lean`, `CrossedProduct/Splitting/Class.lean`, `CrossedProduct/BrauerClass.lean`, `CrossedProduct/Cyclic.lean`, `CrossedProduct/Cohomology.lean`, `FieldTheory/GaloisCohomology/Cyclic.lean`, `ClassFieldTheory/Brauer/Invariant.lean`, `ClassFieldTheory/Global/Brauer/SumFormula.lean`; Mathlib `RingTheory/SimpleModule/WedderburnArtin.lean`, `Topology/Constructions.lean`.
- Cross-roadmap citations resolved: 6 (table above). Duplication: no roadmap on main or at an open head states the cyclicity theorem; on main only FaltingsPartII mentions it, as the contract this section now answers. The section sits in this roadmap because it rests on §R02.4.7.
- Record: 70 insertions, 0 deletions against the merge base; no layer or item removed, retitled or renumbered; §R02.4.8 follows §R02.4.7 at the end of Layer R02.4, before its Examples; no other pull request adds that id here. Added lines carry no hidden text, links or comments.
- Pull request text: the description states §R02.4.8, that it is built on §R02.4.7, the new supplier SemisimpleAlgebras §§6.1–6.2 and the consumer FaltingsPartII; nothing contradicts the head.
- Dependency check: `depcheck: 30 roadmaps, 151 edges, 0 problem(s)`. Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, `sorry` warnings and the deprecation warning of C01.
- Seeded sample: none of the 15 targets lies in the changed or affected passages; none was rechecked.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, ProfiniteCohomologyPartII; nothing shared

Source independence: changed passages only; 6 passages (statement, route steps 1–3, two Checks) compared with 1 source (MilneCFT VIII §2), none shared beyond a forced four-word phrase; the route is cohomological and its own. Largest share of the README's locators: Milne, *Arithmetic Duality Theorems*; contents not compared, as the change adds, removes or reorders no layer.

Research link: Poitou–Tate duality and Tate's Euler characteristic feed the Greenberg–Wiles formula and Taylor–Wiles primes (Layers R02.5–R02.6); §R02.4.8 is the Albert–Brauer–Hasse–Noether cyclicity theorem, used for the Masser–Wüstholz isogeny estimates in FaltingsFinitenessAndIsogenyTheoremsPartII §3.4. Rests on the README and MilneCFT VIII §2.

## Not verifiable

- none

Automatic checks set aside as false positives: the report that the roadmap's Lean file does not build. It elaborates with exit status 0; the one warning besides `sorry` is a deprecated alias that still resolves at the pin, in a file this pull request does not change (C01).

## Source issues

- none

## For the human reviewers

- none
