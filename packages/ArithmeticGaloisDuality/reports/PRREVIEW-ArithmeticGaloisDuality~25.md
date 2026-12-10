# Review of ArithmeticGaloisDuality (pull request #4811 at 2af33df)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 70 changed lines since `5255483`. The change is a supplier addition: the new §R02.4.8 (every central division algebra of degree `n` over a number field has a cyclic maximal subfield of degree `n` and a cyclic presentation `(E/F, σ, a)`) plus four list lines. The statement, its route, both Checks, its supplier citations, its consumer and the added list lines are all correct, so there are no findings. There are two small corrections, both about untouched text and not blocking, and three format notes. Nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, line 150, uses the deprecated alias `continuous_subtype_val`

At the pins, `Suggested.lean` elaborates with one warning besides the `sorry` warnings: the continuity proof inside the real-place restriction statement (line 150) uses `continuous_subtype_val`. Mathlib now declares this name as a deprecated alias of `continuous_subtypeVal` (`Mathlib/Topology/Constructions.lean`). The file will stop building once the alias is removed. No statement changes if you write `continuous_subtypeVal`, which is what this pull request already does in the AlgebraicTopologyPartII and StableHomotopyKTheory files. This belongs in a separate pull request.

## C02 — Untouched text: two Tau Ceti names in Layers R02.3–R02.4 and the Tau Ceti contracts are not declared at the pin

`TauCeti.ClassFieldTheory.muNRepH2Equiv` (README lines 1781, 2738, 2769 and 7757) and `TauCeti.semilocalEquiv` (lines 1910 and 1931) do not occur at the pinned Tau Ceti. An implementer who searches for them finds nothing. The pin has related declarations: `TauCeti.ClassFieldTheory.h2MuEquivZMod` (`ClassFieldTheory/Brauer/RootsOfUnity.lean`), `unitsRepH2Equiv` (`ClassFieldTheory/Brauer/Basic.lean`), and `adicCompletionSemilocalEquiv` (`RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`). Name the declarations the route actually uses, or describe the maps in prose. This belongs in a separate pull request.

## N01 — The added Dependencies bullet of Layer R02.4 (lines 4508–4509) reads as if SemisimpleAlgebras supplied the Brauer–cohomology comparison

In "…§§6.1–6.2, and Tau Ceti's Brauer–cohomology comparison and crossed-product declarations named in its *Needs:* line, for §R02.4.8", the word "its" grammatically refers to SemisimpleAlgebras, which names neither `TauCeti.brauerCohomologyEquiv` nor the crossed-product declarations. "named in the *Needs:* line of §R02.4.8" would remove the ambiguity, or those names could go in the layer's existing "Libraries" bullet.

## N02 — Three steps of the §R02.4.8 route are named only in prose, though the pinned libraries have them

Three steps of the route are in the pinned libraries but named only in words:

- "so the two cocycles are cohomologous" is `TauCeti.TwoCocycle.cohomologyClass_eq_iff`;
- "by Wedderburn's theorem" is Mathlib `IsSimpleRing.exists_algEquiv_matrix_divisionRing_finite`;
- `u_σⁿ = a` in the cyclic crossed product is `TauCeti.CrossedProduct.basis_pow_eq_algebraMap`, with `basis_pow_of_lt` for the basis `u_σ^k`.

Listing them in the *Needs:* line would point an implementer to them.

## N03 — In §R02.4.8, the letter `a` stands for two different things

The statement writes `uⁿ = a` with `a ∈ Fˣ`, and the route invokes §R02.4.7 "with `a = n`", where `a` is that section's degree. Writing "§R02.4.7 with its degree equal to `n`" would avoid the clash.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| R02.4.8 statement | n = 1; n = 2 with `(−1,−1)_ℚ`; n = 3 over ℚ | n = 1: E = F, u = a ∈ Fˣ. n = 2: `j i j⁻¹ = −i`, `j² = −1`. n = 3: `ℚ(ζ₉)⁺` has local degree 3 at 2 and at 3. Agrees with MilneCFT VIII Thm 2.6 (p. 233) and the paragraph after it | true | none |
| "for a generator σ" (some generator or every generator) | every generator σ of Gal(E/F) | Skolem–Noether gives u with `uxu⁻¹ = σ(x)`; `uⁿ` centralises E, so lies in E, and commutes with u, so lies in `E^σ = F` | both readings true | none |
| Route (1): `n·inv_v(D) = 0` | `(−1,−1)_ℚ` with E₀ = ℚ(i), then ℚ(√2) | ℚ(i): `Σ_w [E₀,w : F_v] = 2`, `2·½ = 0` at 2 and ∞. ℚ(√2) has two real w of degree 1, which would force `inv_∞ = 0`, so it does not split ℍ: consistent | true | none |
| Route (2): R empty for odd n; L splits D | n odd with `inv_v = ½`; F = ℚ, n = 3, S = {2,3} | `n·½ = ½ ≠ 0` for odd n, so R = ∅. Local invariants of D⊗L: `3·(±1/3) = 0` on S, 0 at complex places | true | none |
| Route (3): a CSA of dimension n² in the class of D is ≅ D | A = M_r(D′) with D′ ≅ D | `r²n² = n²` gives r = 1. Control: M₂(ℚ) has dimension 4 but lies in the trivial class, whose division representative has degree 1 | true | none |
| Check 1 (Hamilton quaternions) | `(−1,−1)_ℚ`, ℚ(i) | invariants ½ at 2 and ∞; ℚ(i) is ramified at 2 (local degree 2) and complex at ∞; `−1` is not a norm from ℚ(i) | true | none |
| Check 2 (degree 3, `ℚ(ζ₉)⁺` versus `ℚ(∛2)`) | `(ℤ/9)ˣ/{±1}`; `x³ − 2` | 2 has order 6 in `(ℤ/9)ˣ` and order 3 modulo ±1, since `2³ = 8 ≡ −1`. `x³−2` is Eisenstein at 2; `(y−1)³−2 = y³−3y²+3y−3` is Eisenstein at 3. `ℚ(∛2)` is not Galois | true; rules out "every maximal subfield is cyclic" | none |
| R02.4.7, the section the route cites (untouched) | Milne CFT VIII Cor 2.5 | local degrees `n_v = a` on S and 2 on R, with `lcm = a` for S ≠ ∅; Cor 2.5 is on printed p. 232 | supports the use with a = n | none |
| Dependencies line 4508–4509 | SemisimpleAlgebras on main | §6.1 at its line 591, §6.2 at its line 618 | true; wording N01 | N01 |
| Downstream line 7426–7427 | FaltingsPartII at this head | §3.4 (line 543), *Needs:* at line 549 and contract at line 1196 cite §R02.4.8 for the number-field centre and every index | true | none |
| Tau Ceti list 7769–7776 | the 9 names at the pin | all declared under these exact names (files below); `brauerCohomologyEquiv_baseChange` requires L finite and embedded in Kˢ, which E₀ and L satisfy | true | none |
| Roadmap list 7804–7806 | SemisimpleAlgebras §§6.1–6.2 | division representative: existence and uniqueness (§6.1); splitting subfield of degree `deg D` and the kernel criterion (§6.2) | true | none |
| Suggested.lean line 150 (C01) | elaboration at the pins | exit 0; 13 `sorry` warnings and 1 deprecation warning; `continuous_subtypeVal` at `Topology/Constructions.lean` | builds; deprecated alias | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.4.8 | ArithmeticGaloisDuality §R02.4.7 | yes, README line 4352 | yes: cyclic L/F of degree a, local degree a over finite S, places of R complex, R = ∅ for odd a | used with a = n |
| R02.4.8 | ClassFieldTheory Layer 5 | yes, main line 658 | yes: the local invariant and `invMap_brRes` (`inv(res x) = [L:K]·inv x`) | the route handles real places itself |
| R02.4.8 | ClassFieldTheory Layer 10 | yes, main line 1263 | yes: `finiteInvAt` and `infiniteInvAt`, `brLocalization_injective` | Tau Ceti `Global/Brauer/SumFormula.lean` |
| R02.4.8 | SemisimpleAlgebras §6.1 (under RepresentationTheory) | yes, main line 591 | yes: the division representative and its uniqueness up to isomorphism | |
| R02.4.8 | SemisimpleAlgebras §6.2 (under RepresentationTheory) | yes, main line 618 | yes: a separable splitting subfield of degree `deg D`; splitting is equivalent to lying in the kernel of base change | |
| FaltingsFinitenessAndIsogenyTheoremsPartII §3.4 (consumer) | ArithmeticGaloisDuality §R02.4.8 | yes | yes: D is central over a number field, any index | merge order: ArithmeticGaloisDuality 68, consumer 403 |

- Downstream use: FaltingsPartII §3.4, the cyclic presentation of a division ℚ-algebra over its centre, has 4 clauses: number-field centre F → R02.4.8 hypothesis; cyclic maximal subfield of degree = index → R02.4.8; `u` with `uxu⁻¹ = σ(x)`, `D = ⊕uⁱE` → R02.4.8; `uⁿ = a ∈ Fˣ` → R02.4.8.
- Source locators checked against the text: 2 (MilneCFT VIII Cor 2.5, p. 232, MilneCFT line 10549; VIII Thm 2.6, p. 233, with the paragraph after it, MilneCFT lines 10579–10590).
- Library declarations opened at the pin:
  - Tau Ceti: `CrossedProduct/Comparison.lean` (`brauerCohomologyEquiv`), `CrossedProduct/BaseChange/Naturality.lean`, `BrauerGroup/BaseChange.lean`, `CentralSimple/MaximalSubfield/Separable.lean`, `CrossedProduct/Splitting/Class.lean`, `CrossedProduct/BrauerClass.lean`, `CrossedProduct/Cyclic.lean`, `GaloisCohomology/Cyclic.lean`, `CrossedProduct/Cohomology.lean`, `ClassFieldTheory/Brauer/Invariant.lean`, `Global/Brauer/SumFormula.lean`.
  - Mathlib: `SimpleModule/WedderburnArtin.lean`.
  - The namespaces match the README's names.
- Cross-roadmap citations resolved: 6 (the table above). No other roadmap on main or at an open head states the theorem (searched for cyclic maximal subfields and cyclic division algebras over number fields); the only earlier mention is FaltingsPartII's former gap on main.
- Record: merge base against head is 70 insertions, 0 deletions; no layer removed, retitled or added; R02.4.8 is unused on main and in other open pull requests.
- Dependency check: `depcheck: 33 roadmaps, 160 edges, 0 problem(s)`.
- Elaboration (`lake env lean` on `Suggested.lean`): exit 0, `sorry` warnings plus one deprecation warning (C01). `Suggested.lean` is unchanged.
- Seeded sample: none of the 15 targets lies in the changed or affected passages, so none was rechecked in this review of the change.
- Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, ProfiniteCohomologyPartII; nothing shared (none states cyclic maximal subfields or cyclic presentations of division algebras).

Source independence: changed passages only; 6 passages (the statement, route steps 1–3, two Checks) compared with 1 source (MilneCFT VIII Cor 2.5–Thm 2.6), none shared beyond a forced phrase ("contains … as a maximal subfield", 4 words); the route follows a cohomological path of its own. Largest share of the README's locators: Milne, *Arithmetic Duality Theorems* (about 50 citing lines, against about 34 for Neukirch–Schmidt–Wingberg). Contents not compared, since the change adds, removes or reorders no layer.

Research link: Poitou–Tate duality and Tate's global Euler characteristic feed the Greenberg–Wiles Selmer formula and the auxiliary-prime counts of Wiles and Taylor–Wiles (Layers R02.5–R02.6). The new §R02.4.8 is the Albert–Brauer–Hasse–Noether cyclicity theorem that Masser–Wüstholz use for isogeny bounds (FaltingsPartII §3.4). Rests on the README and MilneCFT VIII §2.

## Not verifiable

- none

Automatic checks set aside as false positives: the report that the roadmap's Lean files do not build. `Suggested.lean` elaborates at the pins with exit status 0, and nothing in the repository imports it. Its only warning besides `sorry` is a deprecated alias, `continuous_subtype_val` at line 150, which still resolves at the pin. That line is untouched text: this pull request changes neither `Suggested.lean` nor the library pins. The warning is raised as C01, for a separate pull request.

## Source issues

- none

## For the human reviewers

- none
