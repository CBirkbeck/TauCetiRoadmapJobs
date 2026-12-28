<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48181#issuecomment-8138199291 -->
Review (claude) of 77877f6

Verdict: accepted

**Source independence:** 13 passages compared with 4 sources, none shared; largest share OAI26lib, 59 of 84 locators; contents compared with OAI26lib (its folders, no table of contents): independent.

**Research link:** The README and OpenAI (2026), OAI26TCD §13.2.1 and §13.2.2, connect height-one groups and biextension duality to the function-field BSD leading coefficient. OAI26lib's assembly uses Cartier, PulseTheory and RestrictedV in that formal route. SGA3-VIIA 6.1 and 4.3 supply the classical group-scheme foundation.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's unrefereed pulse and Cartier targets. The field is algebraic geometry; SGA3-VIIA supplies the classical restricted-Lie and Verschiebung background. The assembly connects the formal targets to function-field BSD. Native derivations, schemes and invariant derivations are already present at the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: all five findings of the first round are repaired, the repaired and added passages survive recomputation, and no new finding was found. The three family suppliers, which the first round could not read, are now accepted designs on the board, and every section and clause this design cites from them exists there with the subject used. There are two small corrections and one format note, none blocking; the package stage applies them.

## The findings of the first round

1. **F01 (the cycle among integration, transport and restricted power): repaired.** The plan now has `2.3.a` with prerequisites `1.1.c`, `1.1.e` only, `2.3.b` needing `2.3.a`, `2.3.c` needing `2.3.b`, and a new target `2.3.a_local` needing `2.3.a` and `2.3.c`; `3.5.d` needs `2.3.a_local`. A depth-first search over the `target:` prerequisites of the 33 targets finds no cycle and no missing id. The README says so in 2.3(a): "Its last identity, `dlog_(D^p) x = (v^[p])_A`, is the characterisation of `v^[p]` in (c) applied to `B = A`, `F = D` and `y = x`, so it is proved after (c); the transport (b), and with it (c), uses only the first statement."
2. **F02 (the note construction invoked a statement for smooth `Y`): repaired.** Addition 2 has a clause (d), "for every commutative group scheme `Y` over `S`, smooth or not, whose Lie algebra is a finite locally free `O_S`-module with `Lie(Y_T) = Lie(Y) ⊗ O_T` for every `T → S`", with its route; 3.5(a)(i) cites "Addition 2(d), whose hypothesis the tangent basis gives … `Y` need not be smooth"; the plan's entry for this addition states (d); a Check records `Y = α_p`.
3. **F03 (the comparison with Milne lacked the twisted action): repaired.** The Nearest text of 2.4 now writes `𝔫 ⊗_(O_X) Ω¹_(X′/S),closed → 𝔫 ⊗_(O_X) Ω¹_(X/S)` and says "its closed forms are those of `X`, with `f ∈ O_X` acting on them as multiplication by `f^p` (p. 270)". I read this in MilneADT at lines 9663–9665 (Theorem 5.6, printed p. 268) and 9713–9721 (after Lemma 5.8, printed p. 270).
4. **F04 (unsigned family citations): repaired.** Every `*Needs:*` line and Dependencies paragraph writes the roadmap's name and a section sign before each id (`CrystalsAndSyntomicWindows §2.3(g)`); the Conventions bullet prescribes this form; all 15 targets of the plan with family prerequisites carry signed ids. A search of the README for a roadmap name followed by a bare decimal id finds none.
5. **F05 (the characteristic-two branch of the 1.6 Check): repaired.** The Check now reads "for `p = 2` the exponent `2` is not allowed, and `T² = T^2·t_1^0 t_2^0 = 1^2·t_1^0 t_2^1` are two expansions".

The repaired patterns were looked for in the rest of the design: no other clause of one section is used by an earlier clause of the same section in the plan (1.1(d) uses (f), and the plan has that edge); every other route that cites a supplier statement was compared with the supplier's hypotheses (table below); no other tensor product over `O_X` carries a semilinear operator; no other Check uses an exponent outside `0 ≤ e < p`.

## C01 — The biextensions on which Addition 2 rests are placed "after §A2.3", where the supplier's design puts them at the end of Layer A2

A reader who looks for the section after A2.3 of AbelianSchemesAndArithmeticModuli will not find it there. The text says three times (Scope and ownership, the item on AbelianDualityAndLifting; the contract "From TauCetiRoadmap.AbelianDualityAndLifting"; the opening of "From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli") that AbelianDualityAndLifting adds its biextensions "after §A2.3". The accepted design of AbelianDualityAndLifting lists "Addition 7: AbelianSchemesAndArithmeticModuli §A2.12, biextensions by `𝔾_m`", at the end of Layer A2, whose last section on main is A2.10 (its Addition 2 takes A2.11). The wording is that of the filed text, board issue 45402, Addition 2; the citation follows the text to where it now is. Write "at the end of Layer A2 (expected §A2.12)" in the three places.

## C02 — Section 2.8 states a consequence in the terms of 2.4 and 2.7, which its line of needs does not list

The statement of 2.8 ends "Hence (Cross) of 2.4 holds for every smooth commutative `A` … 2.4(3), (4) and 2.7 apply with `J = dV`", and its fourth Check and the Examples of the layer use the same; its `*Needs:*` line and the plan's target `2.8` list 2.3 and the suppliers only. An implementer who schedules 2.8 from its needs meets the class (Cross) before 2.4 defines it. Neither 2.4 nor 2.7 needs 2.8, so adding `§2.4` to the line (and `target:2.4.cross` to the plan) creates no cycle; or the sentence may move to 2.4 or to 3.5(e), which already need 2.8 or are needed by nothing earlier.

## N01 — Two entries of the lists of sources are slightly off

The manifest's entry MilneADT lists 2.7 under `cited_for`, and 2.7 does not cite it; the References give Lemma 5.8 at p. 269 where the text (correctly) gives pp. 269–270.

## Questions for the author

- Addition 1 is stated for one unit `t` that is a `p`-basis, where 1.6 of this design treats finite families and a text on the Cartier operator would take a ring with a finite `p`-basis, with closed forms in the middle term. The filed text (board issue 45402, Addition 1) has the one-element form, and nothing here needs more; is the general sequence for a finite `p`-basis meant to be left to a later roadmap? I could not decide from the files whether GaussManinAndKatzPCurvature would want that form as its own section.

## Verified sound

Read: the README (1269 lines), the plan (3 layers, 33 targets, 36 tests, 3 planned additions), the manifest (4 works), the filed text, the first review and its repair report. Elaboration: not available (this lane does not elaborate); a design has no `Suggested.lean`, so there is nothing to probe for padding. No route-specific restriction, no re-planned roadmap, no algorithm, no `sorry`, no `set_option`, no machine path and no pull-request number in the README. Maintainers' notes: none were left.

Filed text: 5 sections and 3 additions compared; departures: none (two rows `corrected: F02` and `corrected: F03` in the repair's report were checked against those findings and hold; the citations of Part I, AbelianDualityAndLifting and its Part II follow the filed ids to the ids those designs now carry: filed §1, §3, §4 of Part I are 1.1, 2.3, 3.4; filed §1, §4, §5, §6 of AbelianDualityAndLifting are 1.1, 2.4, 3.5, 3.6; filed §1, §2 of its Part II are 1.1, 1.2). The end goal of the filed "Why it matters" is the first sentence of the Summary.

### Adversarial pass: the repaired and added passages, the headline theorems and the sampled targets

`δ = T·d/dT`; `π` takes the `p`-th root of the coefficient of `t^0`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3(a), last identity, as an instance of (c) | `𝔾_m`, `R` local, `v = r`: `A = R[z]/(z^p − 1)`, `Dz = rz`; `𝔾_a`: `A = R[z]/(z^p)`, `Dz = r` | `𝔾_m`: `dlog_D z = r`, `D^p z = r^p z`, so `dlog_(D^p) z = r^p = v^[p]`, `z^p = 1`; `𝔾_a`: `D^p z = D^(p−1) r = 0 = v^[p]`, `z^p = 0` | (c) at `(A, D, z)` gives it | none |
| plan, 2.3 | search for cycles over 33 targets | none; before the repair `2.3.a → 2.3.c → 2.3.b → 2.3.a` | acyclic | none |
| Addition 2(d) | `Y = α_p`, `X = 0`, trivial `B` over `𝔽_p`; `Y = μ_p` over `ℤ` | row `𝔾_m × α_p`, tangent sequence `0 → O → O² → O → 0`, splittings `Hom(O, O) = O`, `G_B = 𝔾_a`; `Lie(μ_p)(R) = {b : pb = 0}` is `0` over `ℤ` and `𝔽_p` over `𝔽_p`, so base change fails and the hypothesis excludes it | holds; hypothesis needed | none |
| 3.5(a)(i) at `α_p` | `E = 0`, `n = 0`, `I` one element | additivity gives `N(0)(v) = tick(l(0, 0, v)) + 2N(0)(v)`, so `N = 0` is the only note; `Q` is `0 × 1`; both sides of the vector law are `0` | Check true | none |
| 2.4, Nearest text, twisted action | `X = Spec 𝔽_p[T, T⁻¹]`, `μ_p`, `e^(p) = e`, `ω = dT/T`, `Cω = ω` | `(Te) ⊗ ω ↦ (T − T^p)e ⊗ ω`; `e ⊗ T^p ω ↦ e ⊗ Tω − e ⊗ T^p ω`, equal | balanced | none |
| the same with the plain action | `(T^p e) ⊗ ω` against `e ⊗ T^p ω` | `(T^p − T^(p²))e ⊗ ω` against `(T − T^p)e ⊗ ω`; at `p = 2`: `T² + T⁴` against `T + T²` | differ, as the Check says | none |
| 1.6, Check on `(T, T²)` | `p = 2`; `p = 3` | `p = 2`: `c_(0,0) = T` gives `T²·1`, `c_(0,1) = 1` gives `1·T²`; `p = 3`: `t_1² t_2⁰ = T² = t_1⁰ t_2¹` | two admissible expansions each | none |
| 1.6, `r = 0` | empty family | basis `{1}`: `x = c^p` uniquely, `Frob` bijective, the empty intersection of kernels is `R = R^p` | consistent | none |
| 1.1(b)(ii) | `p = 2, 3`, `u = T`, `D = δ`; `D = d/dT` | `u⁻¹D^p u = 1`, `(u⁻¹Du)^p + D^(p−1)(u⁻¹Du) = 1 + 0`; with `d/dT`: `0 = T^(−p) + (−1)^(p−1)(p−1)!·T^(−p) = T^(−p) − T^(−p)` | holds, also at `p = 2` | none |
| 1.2(b), `δ^(p−1)x = x − (πx)^p` | `x = 1 + T`, `p = 2, 3` | `δ^(p−1)(1 + T) = T`; `(π(1 + T))^p = 1` | holds | none |
| 1.2, Lifting | `R = ℤ[T, T⁻¹]`, `S = ℤ_p`, `f(T) = 1`, `u = 1 + p` | `g(T) = 1 + p` is forced and defines a ring map (a unit of `ℤ_p`); with a second variable `X` the lift of `X` is free | unique in the one-element case only | none |
| 2.3(d), `𝔾_m` | `v = u⁻¹Du` | `Θ_D(v) = v^p + D^(p−1)v`, which is 1.1(b)(ii) | agrees with 1.1 | none |
| 2.3(f) against 2.4 | `𝔾_a`; `𝔾_m` | `Θ_δ v = δ^(p−1)v = v − (πv)^p`, fixed iff `πv = 0`; `Θ_δ v = v^p + v − (πv)^p`, fixed iff `πv = v` | the kernels of `C = π` and `C_1 = π − 1` | none |
| 2.4(3), route | general `(A, J)` with (Cross) | `coord(Θ_δ v) = (coord J v)^(p) + coord v − (π coord v)^(p)`, equal to `coord v` iff `π coord v = coord J v` (`Frob` injective) | `C ∘ dlog = 0` | none |
| 2.4(5) | `y ∈ R^I`, `x` with `x − L(x^(p)) = y` | `C(x^(p)) = π(x^(p)) − L(x^(p)) = x − L(x^(p)) = y` | onto, given Addition 3 | none |
| 2.4(2), "`y` lies over `s`" | `y` over `s″` with `Frob ∘ s″ = Frob ∘ s` | `s″ = s` by 1.2(f) for the scheme `Spec k` | holds | none |
| 2.7 | `𝔾_m` over `𝔽_p[T, T⁻¹]`, `R′ = R[x]/(x^p − x + 1)` | on `R`: `(πb − b)_0 = 0`, so `1` is missed; on `R′`: `π(x^p) − x^p = x − x^p = 1` | exact as sheaves, not on sections | none |
| 2.7, the hypothesis on `J` | natural `J`, tangent basis | `J_(R′)` has the matrix of `J_R`; both sides of (Cross) are `p`-semilinear, so (Cross) at `R` gives it at every `R′` and at `R^sh` | hypothesis consistent (and implied by its case `R′ = R`) | none |
| 2.8, the computation | `H = R[z, z⁻¹]`, `d(z) = r`; `H = R[z]`, `d(z) = r` | `d^(⊗p)(Δ^p z) = d(z)^p = r^p`, and `ε ∘ (δ_w)^p (z) = r^p`; additive: `Δ^p z = Σ 1 ⊗ … ⊗ z ⊗ … ⊗ 1`, `d(1) = 0`, both sides `0` | `w^[p] = dV(Frob_* w)` with `V = id`, `V = 0` | none |
| 2.8, `d^(⊗p) ∘ N` | any `d`, `p = 2, 3` | `d^(⊗p) ∘ σ = d^(⊗p)` for each of the `p!` permutations, sum `p!·d^(⊗p) = 0` | vanishes on symmetrised tensors | none |
| 2.8, twist | `𝔾_m` over `𝔽_p[T]`, `v = T` | `v^[p] = T^p`, `dV v = T`, `Frob_*(dV v) = T^p` | untwisted form false, twisted true | none |
| 3.5(c), (vectors) from (b) | `e = i(w)` | `E(Frob) i(w) = i(w^(p))`, `q = 0`, `r(0, y, ·) = 0`, `N(i(w^(p)))(v) = w^(p)·coord_t v` | the law as stated | none |
| 3.5(c), (Cartier) at rank `0` | `X = Y = 0`, `P = u⁻¹Du`, `D^p = D` | `P − D^(p−1)P − P^p = 0` by 1.1(b)(ii); right side an empty dot product | holds | none |
| 3.5(e), both sides semilinear | `v ↦ a·v` | `a^p·v^[p]`; `Frob_*(dV(a·v)) = a^p·Frob_*(dV v)` | consistent | none |
| Addition 1(ii), route | `πb = b` | `(δ − b)^p = δ − b^p − (b − (πb)^p) = δ − b`; `M_0^p ≅ R` over `R^p` gives rank one | holds | none |
| Addition 1, the local case | `D = t⁻¹δ`, `a = −t⁻¹b`, `b = c^p t^i` | `D^(p−1)(t^(i−1)) = (i−1)⋯(i−p+1)·t^(i−p)`: `−t^(−p)` at `i = 0`, `0` for `0 < i < p`; so `t^p(a^p + D^(p−1)a) = (πb)^p − b^p`, also at `p = 2` | as stated | none |
| Addition 3 | `𝔾_m`, `f(x) = x^p` over `R` with `p = 0`; the same over `W(𝔽̄_p)`; `f` trivial | `Φ(x) = x^(1−p)`, étale, onto since `X^(p−1) − c` is separable; `df = p ≠ 0`, excluded; `Φ = id` | holds; `df = 0` needed | none |

### Sources: the sampled targets

All four works were read in the texts the manifest records.

| target | read | result |
|---|---|---|
| 1.1, 1.2 | OAI26lib `SyntomicCohomology/PB.lean` (structure `PB` at line 29: `unit`, `char`, `basis`; `coeff`), `PBFixed.lean` (`fro_map_injective`, `fixed_desc`, `fixed_of_fro`, for an arbitrary scheme), `EulerBasis.lean` (`euler_basis`: `p = 0`, `t` a unit, `Dt = t`, `D^p = D`), `PBPad.lean` (`lift_step`, `lift_adic`, under `IsRegular (p : R)`, a reduction `r` and `PB p (r t)`) | hypotheses as stated in 1.2(d), (f) and *Lifting* |
| 1.6 | OAI26lib `RingTheory/Frobenius/PBasis.lean` (`IsPBasis` at line 121, exponents in `Fin p`); Tau Ceti `TauCeti.sum_pow_mul_pMonomial_bijective`, `RingTheory/Frobenius/PMonomial.lean` (dual derivations, generation of the fraction field over the Frobenius image) | the notion is the library's; the instance meets the pinned theorem's hypotheses |
| 2.3 | OAI26lib `LocalIntegrator.lean`, `local_integrate` (line 20: local `A`, injective `i`, `D ∘ i = 0`, `G(Frob)x = 0`, both `dlog` identities); `PBIntegrate.lean`, `integrate` (line 119: `Smooth`, `δ`-fixed `s`, `pAction … v = v`) | as stated in 2.3(a), (f) |
| 2.4 | OAI26lib `CartierSpec.lean`, lines 41–96: `Cross`, and the class with ten fields; `surjective` has no hypothesis relating `s`, `s′`, no `cross`, no smoothness; `exact_C` asks `StrictHenselian` and `Smooth`. MilneADT III, Theorem 5.6 (line 9663, p. 268), Lemma 5.8 (line 9703, pp. 269–270), Example 5.9 (line 9722, p. 270) | clause for clause as in 2.4 |
| 2.7 | Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` (`AlgebraicGeometry/Sites/EtalePoint.lean`: any family of separably closed points whose images cover); Tau Ceti `TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra_of_residueField` (`RingTheory/StrictHenselization/AffineResidueField.lean`: separable closures of residue fields) | the family of the route is conservative and its stalks are strictly henselian |
| 2.8 | SGA3-VIIA 4.2.1 (line 1251, p. 470), 4.3 (line 1280, p. 471), 4.3.3 (line 1344, pp. 472–473: the map from symmetric tensors vanishing on symmetrised sections), 6.1 (line 1873, p. 482); ShimuraCompactifications §6.18 on main | locators and the description of the algebra map hold; the identity itself is the design's own argument, as it says |
| 3.5 | OAI26lib `Biextensions/PulseSpec.lean`, lines 63–136 (basis, `pulse`, and the laws `move`, `left`, `right`, `ink`, `zero_fro`, `vec`, `zero_vtil`, `cartier`, `pc_vec`, `rpower`; `PulseTheory` over a principal ideal domain with `p = 0`), `PulseProof.lean` line 67 (given `DualTheory`, `RigidTheory`, `FVAdjunction`, `Crystal.AS`), `RestrictedSpec.lean` lines 22–30, `RestrictedProof.lean` line 25 (given `DualTheory`, `RigidTheory`, `UVExists`, `PulseTheory`), `Note.lean` lines 30–47, `NoteMatrix.lean` line 97 (`exists_note`: locally Noetherian, a tangent basis, no smoothness), `Assembly/BirchSwinnertonDyer.lean` lines 217–267 (closed terms and what each takes); OAI26TCD §13.2.1 (line 3170, p. 64) and the proof of Lemma 13.7 (line 3241, p. 65) | ten laws, class arguments and statuses as stated |

Nothing was flagged as unverified by the author.

### Suppliers

The 43 backticked library names of the README were each found at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`). The sections cited on main exist under the ids cited: PCurvature §§0.2, 0.3, 1.4, 2.0, 2.1, 2.3; GaussManinAndKatzPCurvature §2.3 and Layer 2 (last section 2.4); ReductiveGroupsPartII §RG2.3.7 and Layer RG2.3 (last section RG2.3.10); AbelianSchemesAndArithmeticModuli §A4.2 and Layer A4 (last section A4.14); DerivedDeRhamCohomology §0.23; SchemeAndStackFoundations §§0.29, 1.15; ShimuraCompactifications §6.18 (flat, finite presentation; smooth case with `ker F` finite locally free and `V` unique; `V = id` on `𝔾_m`, `0` on `𝔾_a`, as the contract says); FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1. DivisorClassesOnSurfacesOverFiniteFields §§10.6 and 10.7 exist at the head of its open pull request and are named outside the lines of needs.

The family suppliers, read as accepted designs on the board:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3 | AbelianDualityAndLifting §1.1(a), §1.1(g) | yes | yes | (g): kernel of reduction, module through `ε ↦ aε`, semilinear maps, equality tested at localisations |
| 1.2 | CrystalsAndSyntomicWindows §1.1(a), §1.1(c), §1.1(h) | yes | yes | `k[T, T⁻¹]`, `ℓ`, `ι_0`, `ι_∞`; `δ` on `GW`, `G_c`, `L_f` with `ε_0 = 1`, `ε_∞ = −1` |
| 1.2 | AbelianDualityAndLiftingPartII §1.1(b) | yes | yes | reductions: onto, kernel `pR` |
| 2.3, 2.4 | CrystalsAndSyntomicWindows §2.3(g) | yes | yes | tangent bases natural in `R` |
| 2.8 | AbelianDualityAndLifting §3.5(a); CrystalsAndSyntomicWindows §2.3(a), §2.3(b) | yes | yes | Verschiebung of a smooth group, unique with `V ∘ F = [p]`; tangent maps; `Fr`, `V` on fibres |
| 3.5 | CrystalsAndSyntomicWindows §2.3(d)–(i), §3.4 | yes | yes | lifting problem, lifts, dimensions, `pc(i v) = v^(p) − Mv` with totality, `ṽ` with `pc ∘ ṽ = 0`; the class with four fields |
| 3.5 | AbelianDualityAndLifting §1.1(b), §1.1(f), §2.4, §3.5(b), §3.6(a), §3.6(c) | yes | yes | dual pairs; faithfulness over a field; the dual; adjunction; frames `(L, l, r)` written additively; classes and bends |
| 3.5 | AbelianDualityAndLiftingPartII §1.2(b), §1.2(c), §1.2(e) | yes | yes | vector extensions with coordinates; universality; (UV) over principal ideal domains |

The three planned additions: each has a `gaps` entry and matching `gap:` prerequisites (3 used, 3 declared); each supplier is on main and has the named layer; each is listed under its supplier in the contracts as a section the package adds; a search of the roadmaps on main found no statement of Lang's theorem over strictly henselian rings, of the vector extension of tangent splittings of a biextension, or of the logarithmic sequence over a ring with a unit `p`-basis; the pinned Tau Ceti has the finite-field forms only, as the contracts say.

Dependency check:

```text
candidate: CrystalsAndSyntomicWindowsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1070 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check: 22 lines, all of the form

```text
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md:213: AbelianDualityAndLifting §1.1: no roadmap has that name
```

at lines 213, 214, 340–342, 514, 596, 702, 703 and 894–900, for the names CrystalsAndSyntomicWindows, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII only (`sections: 22 finding(s)`); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, PCurvature, GaussManinAndKatzPCurvature, DivisorClassesOnSurfacesOverFiniteFieldsPartII, PolynomialsInWittCoordinatesPartII, ModularCurves; the `p`-th power of a derivation, restricted Lie algebras and rank-one `p`-curvature are PCurvature's and are cited; logarithmic forms on smooth morphisms are GaussManinAndKatzPCurvature's and are cited (Addition 1 is planned there); nothing else shared. GroupSchemesOverABase excludes the restricted Lie algebra of a group over a base in its scope, and ShimuraCompactifications §6.18 states `V^*` on invariant differentials but not the identity of 2.8.

Downstream use: the Cartier sequence (2.4, 2.7), 7 clauses: ring with a unit `p`-basis → 1.2(a); `δ`, `π` → 1.2(b) with Addition 1; tangent basis → CrystalsAndSyntomicWindows §2.3(g); restricted `p`-power and (Cross) → 2.3(c), 2.4; exactness at the first two places → 1.2(f); exactness at the third for strictly henselian `R` and smooth `A` → 2.3(f); surjectivity → Addition 3; the étale form → 2.7 with Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`.

Downstream use: `v^[p] = Frob_*(dV v)` (2.8), 5 clauses: smooth commutative group over a base with `p = 0` → AbelianDualityAndLifting §1.1(a); `V` → AbelianDualityAndLifting §3.5(a), ShimuraCompactifications §6.18; `dV` on fibres → CrystalsAndSyntomicWindows §2.3(a), (b); `v^[p]` and invariant derivations → 2.3(c), Tau Ceti `TauCeti.Bialgebra.leftInvariantDerivation`; symmetric tensors → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1.

Downstream use: existence of a pulse (3.5(d)), 6 clauses: dual pair over a principal ideal domain → AbelianDualityAndLifting §1.1(b); biextension in frames → AbelianDualityAndLifting §3.6(a), (c); universal vector extension → AbelianDualityAndLiftingPartII §1.2(b), (c); note → 3.5(a) with Addition 2; the ten laws → 3.5(c), with `pc`, `ṽ` of CrystalsAndSyntomicWindows §2.3(h), (i); the four classes → AbelianDualityAndLifting §2.4, §3.5(b), its rigidity class, CrystalsAndSyntomicWindows §3.4.

Wording: the eight sampled targets and five further passages (the Summary's sentence on the Cartier sequence against the docstring of `CartierSpec.lean`; the description of a pulse against that of `PulseSpec.lean`; the Nearest text against MilneADT pp. 268–270; the sentence on OAI26TCD §13.2.1; the comparison of 2.3(c) against SGA3-VIIA 6.1) were set beside their sources. The longest shared runs are four or five words of mathematics ("strictly henselian and A smooth", "in a generic basis"). The source cited most is a formal library with no table of contents; its two folders (syntomic cohomology, biextensions) meet Layers 1–2 and Layer 3, an order the needs force (3.5 needs 2.3, 2.4 and 2.8; Layer 2 needs 1.1 and 1.2), and 1.6, 2.7, 2.8 are in neither folder.

Source independence: 13 passages compared with 4 sources, none shared; largest share OAI26lib, 59 of 84 locators; contents compared with OAI26lib (its folders, no table of contents): independent.

Research link: The README and OpenAI (2026), OAI26TCD §13.2.1 and §13.2.2, connect height-one groups and biextension duality to the function-field BSD leading coefficient. OAI26lib's assembly uses Cartier, PulseTheory and RestrictedV in that formal route. SGA3-VIIA 6.1 and 4.3 supply the classical group-scheme foundation.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's unrefereed pulse and Cartier targets. The field is algebraic geometry; SGA3-VIIA supplies the classical restricted-Lie and Verschiebung background. The assembly connects the formal targets to function-field BSD. Native derivations, schemes and invariant derivations are already present at the pins.

## Beyond the filed text

Sections 1.6, 2.7 and 2.8, the comparison of 2.3(c) with invariant derivations, clause (d) of Addition 2, and the Checks added by the design and its repair; each was reviewed above and holds.

## Not verifiable

- Elaboration and the one-tactic probe: a design has no Lean file, and this lane does not elaborate.
- Ownership against the designs of the later parts of this family (Parts III to VII, AbelianDualityOnToriPartII, FunctionFieldLeadingTermsPartIV) was checked only through the accepted designs on the board, where only Part I names this roadmap; designs still under review on the board were not read.
- The formal library was read as text; nothing of it was built.
- Automatic checks set aside as false positives: the 22 UNRESOLVED lines of the section check. Each names one of the three family suppliers, which are accepted designs on the board and not yet roadmaps of the content repository; every cited id was resolved by hand in those designs (table above), and the repair's report shows the check printing no line once the three READMEs stand beside this one.

## Source issues

- **Misprint** in MilneADT at III, the paragraph after Lemma 5.8, printed p. 270: the source says clause (ii) gives the semilinearity of the Cartier operator; it should be clause (i); affects nothing.
- **Error** in MilneADT at III, proof of Theorem 5.6, printed p. 269: the source says connected schemes étale over `X` are integral; it should say reduced, which is what the vanishing uses (a perfect base may be reducible and connected); affects the proof.

## For the human reviewers

- The merge order has none of CrystalsAndSyntomicWindows, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII; the dependency check therefore placed this roadmap after InterpolationAtRetainedPlacesPartV. It must be inserted after those three.
- Scope rests on the maintainers' decision 1: the headline targets (the Cartier class, the pulse, the restricted-power class) are carried by the OpenAI formal library, which is not refereed; 1.6, 2.7 and 2.8 are the design's own arguments.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "77877f61a506cc11cd79e70c7b4857efa28822d3", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
