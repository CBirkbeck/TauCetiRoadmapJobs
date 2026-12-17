# Review of FunctionFieldArithmetic (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 522 changed lines since `4600424`. I recomputed the statements and Checks of the five new sections (§§1.3, 4.11, 5.7a, 6.10, 6.11), read their source locators in the texts, opened every supplier section and pinned declaration they cite, and read the changed *Needs*, dependency, scope and contract lines. The previous review had no finding to repair; this head is the one it read. There is no finding: two small corrections (the *Downstream consumers* entry and the description) and two format notes remain, none blocking, and nothing is left for a human to decide.

## C01 — *Downstream consumers* does not list §4.11 for FunctionFieldArithmeticPartII

The FunctionFieldArithmeticPartII entry of *Downstream consumers* (README line 3690) names §§0.1, 2.1, 4.1–4.2, 4.5 and 4.5–4.10. This pull request makes that roadmap's §10.14 take its quadratic character from §4.11 (`TauCetiRoadmap/FunctionFieldArithmeticPartII/README.md`, the statement and the *Needs* line of §10.14), so the list no longer covers what that consumer uses. Appending "and the quadratic character `η` of §4.11" to the entry repairs it.

## C02 — The description does not say that ReductiveGroups becomes a supplier

The description covers everything outside the new sections with "dependency, scope and supplier-contract text for the new sections". The head also adds a contract `### From TauCetiRoadmap.ReductiveGroups` (README line 4243): §§6.10–6.11 use ReductiveGroups §§3.3 and 7.3, and the README at `4600424` cites ReductiveGroups nowhere (only ReductiveGroupsPartII). A reader checking new supplier edges does not find this one in the description. One sentence would do: "§§6.10 and 6.11 make ReductiveGroups (§§3.3 and 7.3) a new supplier of FunctionFieldArithmetic, with its own contract." No change to the folder is needed.

## N01 — `J_F` names two different objects

In §1.3 `J_L = Hom_{k(x)}(L, Ω)` is a set of embeddings, and `J_F` is used for `L = F`; in §§4.11 and 5.7a `J_F` is the idele group. A different letter for the embeddings of §1.3 would avoid the clash.

## N02 — Two *Needs* lines omit sections used only by their Checks

The third Check of §5.7a uses §5.5's identity, which its *Needs* line does not list; the Checks of §6.10 use §0.2 (a degree-one idele) and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (compactness of `K∖𝔸`), which its *Needs* line does not list. Listing them, marked "for the Checks", would complete the lines; Layer 6's Dependencies already name both for §6.10.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| cmType_basic (1.3): ramified example | `y^(q−1) = x`, `q = 3` | one orbit of `e·f = (q−1)·1 = [F:k(x)]` elements; weight-two types `C(q,2) = q(q−1)/2`, equal to `3` at `q = 3` | holds | new |
| cmType_basic (1.3): totally real example | `y² = 1 + 1/x`, `q` odd | `1 + 1/x` is a square in `k((1/x))` by Hensel, not in `k(x)`: `∞` splits, fibres are singletons, type `≡ 1` | holds | new |
| 1.3 action through the source | `ρ, ρ′ ∈ Aut(F/k(x))` | `(Φ^ρ)^{ρ′}(σ) = Φ(σρ′⁻¹ρ⁻¹) = Φ^{ρρ′}(σ)`; `ρ(F⁺) ⊆ F⁺` of equal degree, so equal | holds | new |
| 1.3 action through the target; the two differ | `y³ = x`, `q ≡ 2 mod 3` | `Σ_{σ∣ν}(τΦ)(σ) = Σ_{σ∣τ⁻¹ν}Φ = d`; `3 ∤ q−1` gives `Aut(k(y)/k(x)) = 1`, target action transitive on 3 embeddings | holds | new |
| heckeCharacter_structure (4.11): `χ = χ₀·z^deg` | `z^deg`, `z = 2`; general `χ` | `2^deg`: open kernel, infinite order. `χ₀ := χ·χ(a)^(−deg)`, `deg a = 1`: `χ₀(a) = 1`, factors through compact `C_F/⟨a⟩`, finite image | holds | new |
| heckeCharacter_structure (4.11): `c_v` exists | `R` discrete; `R/ℚ_ℓ`, `ℓ ≠ p` | discrete: kernel open. `ℓ`-adic: pro-`p` `U_v^1` meets the open pro-`ℓ` subgroup of `Rˣ` trivially, so its image is finite | holds | new |
| finite-order bullet (4.11) against §4.5 | `χ` of finite order | image finite in `Rˣ`, so cyclic `μ_N(R)`; `χ(a^r) = 1` for `r = ord χ(a)`; `C_m/⟨a^r⟩` finite as `C_m⁰` is | consistent | new |
| quadraticCharacter_reciprocity (4.11): constant and split | `E = F⊗𝔽_{q²}`; `E = F×F` | inert iff `deg v` odd, so `η = (−1)^deg`, value `1` on `Fˣ`; `F×F`: norm onto, `η = 1` | holds | new |
| quadraticCharacter_reciprocity (4.11): ramified | `E = F(√t)`, `q = 3, 5` | idele `t`: `t = −N(√t)` at `0`, `t = −N(1/√t)⁻¹` at `∞`; components `(−1)^((q−1)/2)`: product `(−1)(−1) = 1`, resp. `1·1` | holds | new |
| heckeLSeries_basic (5.7a): Dirichlet case | trivial `χ`, `g = 1`; `q = 3`, `g = t` | `Σ q^n T^n = 1/(1−qT) = zeta·(1−T)`; `χ(1)+χ(2) = 1−1 = 0`, so `L_S = 1`, degree `0 ≤ deg g − 1` | holds | new |
| heckeLSeries_basic (5.7a): `χ̃` and twist | monic `P ∤ g`; `c ∈ 𝔽_qˣ`; `z ∈ Rˣ` | `ϖ_P = P·w`: `χ_∞(P⁻¹) = 1`, `χ(P⁻¹)⁻¹ = χ(P)`; `χ(c)χ(c)⁻¹ = 1`; `χ(ϖ_v)z^{d_v}T^{d_v} = χ(ϖ_v)(zT)^{d_v}` | holds | new |
| 5.7a constant quadratic Check | odd and even `d` | `(1−(−1)^d T^d)⁻¹ = (1−(−T)^d)⁻¹`, so `L_∅(η,T) = zeta(−T)`; odd `d`: `(1−T^d)⁻¹(1+T^d)⁻¹ = (1−T^{2d})⁻¹` | holds | new |
| 5.7a `L_n(s)` against fyz §2.6 | `i = 1, 2` | `L_∅(η^i, q^(−i−2s))` is `L(i+2s, η^i)` at `T = q^(−(i+2s))`; fyz lines 630–633: `∏_{i=1}^n L(i+2s, η^i)` | agrees | new |
| automorphicQuotient_basic (6.10): `G(𝔸)^1` | `𝔾_m`; `GL_n`, `a·1_n` | `[𝔾_m]^1 = ker(deg)/Kˣ` compact, `[𝔾_m]` maps onto `ℤ`; `deg det(a·1_n) = n`, so fibre `n`, not `1` | holds | new |
| 6.10 left modulus on `X_P` | `GL₂`, `B`, `z = diag(a,1)`, `deg a = 1` | `F(zx) = δ(z)(L_z f)^H(x)` by `h ↦ z⁻¹hz`; `dg` left invariant: factor `δ_B(z) = |a| = q^(−1)`; `z ∈ Z_P(K)`: `|a/b| = 1` | holds | new |
| 6.10 unimodularity of `P(K)U_P(𝔸)`, `G(K)Z(𝔸)` | `GL₂`, `γ = diag(a,b) ∈ B(K)` | `μ(γDγ⁻¹) = |a/b|μ(D) = μ(D)`; `μ_H(Eh) = μ_H(h⁻¹Eh)` for `E ⊆ U_P(𝔸)`, so `Δ_H = 1`; `Z(𝔸)` open central: `Δ = 1` | holds | new |
| 6.10 normalisation Check against AnalyticNumberTheoryPartII §5.3k | `du′ = c·du` | `dh′ = c·dh`, `dx′ = c⁻¹dx` (§5.3k: `dh → c·dh` gives `dġ → c⁻¹dġ`); right side times `c⁻¹` | agrees | new |
| relativeParabolic_basic (6.11) against morris1 §3.7 | `GL₃`, `P = (2,1)`, `Q = B` | `U_P` = last column `⊂ U_B`; image of `B` in `GL₂×GL₁` is `B₂×GL₁`, radical `U₂`; `dim U_B = 3 = 1 + 2` | agrees | new |
| relativeConstantTerm_basic (6.11) | `GL₃`, `B ⊂ P ⊂ G`; `SL₂`, constant `1` | masses `1·1 = 1`, so `C_{P,B}∘C_{G,P} = C_{G,B}`; `C_{G,B}1 = 1 ≠ 0`; proper parabolics inside `P = (2,1)` are Borels | holds | new |
| 6.4, 7.1 and Layer 7 cite the new sections | `F′ = F×F`; étale cover | §6.10 does not use §6.4 (no cycle); §4.11 gives `η = 1` for `F×F`, everywhere unramified `η` for an étale cover | consistent | changed |
| §5.1 Tau Ceti name | — | `TauCeti.Divisor.finite_setOf_nonneg_degree_le` in `TauCeti/FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`; the former name occurs nowhere at the pin | correct | changed |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AlgebraicCurves §§5.7, 6.1, 6.3 | yes, on main | yes | completions; places above a place, `e`, `f`; `Σ e f = [F′:F]` |
| 1.3 | ShimuraVarieties §5.1 | yes, on main | yes | comparison only: CM types of CM algebras, reflex fields |
| 1.3 | ComplexMultiplicationAndExplicitReciprocity §1.2 | yes, on main | yes | comparison only: lifted CM types |
| 1.3 | PELModuli §M0.25 | yes, on main | yes | comparison only: generalized CM types |
| 1.3 | DrinfeldModulesAndTModulesPartII §0.0 | yes, on main | yes | comparison only: the field `ℂ_∞` |
| 4.11 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | ideles, degree, compact degree-zero classes, `C_F ≅ ker(deg) × ℤ`; class formation, reciprocity compatible with local maps; norm groups open of finite index |
| 4.11 | ClassFieldTheory §7.2 | yes, added by this pull request | yes | norm character in either characteristic, kernel the norm group, Artin-symbol reading, conductor, unramified values |
| 4.11 | AlgebraicCurves §§5.7, 6.1, 7.1–7.2 | yes, on main | yes | different divisor of finite support; unramified iff `d = 0` |
| 4.11 | GlobalNumberFields Layer 9 | yes, on main (completed) | yes | comparison only: finite order ⇔ open kernel over number fields |
| 4.11 | FunctionFieldArithmeticPartII §10.14 | yes, changed by this pull request | yes | comparison only; it cites §4.11 back as its supplier, no cycle (prose here, not a need) |
| 5.1 | AlgebraicCurves Layers 5, 8, 12 | yes, on main | yes | line changed only in the Tau Ceti name |
| 5.7a | AlgebraicCurves Layers 1, 5 | yes, on main | yes | places of `𝔽_q(t)`; finitely many places of each degree |
| 5.7a | LFunctions §6.5; AnalyticNumberTheoryPartI §2.3a | yes, on main | yes | comparison only: number-field Hecke `L`-functions |
| 6.4 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | compact degree-zero idele classes |
| 6.4 | ReductiveGroupsPartII RG2.3–RG2.4 | yes, on main | yes | line unchanged since main apart from the added §6.10 |
| 6.10 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | the degree vanishes on `Fˣ` |
| 6.10 | ReductiveGroups §3.3 | yes, on main | yes | quotient by a normal closed subgroup, with that scheme kernel; new supplier |
| 6.10, 6.11 | ReductiveGroups §7.3 | yes, on main | yes | parabolics, `k`-unipotent radical, `P = L ⋉ U`, Levis conjugate under `U(k)` |
| 6.10 | ReductiveGroupsPartII §RG2.4.4 | yes, on main | yes | *iwasawa-integration-and-unimodularity*: `G(E)` unimodular |
| 6.10 | AdelicAlgebraicGroups §§1.5, 2.3 | yes, on main | yes | modular character trivial on compact subgroups; *finite-covolume-unimodular* for any second countable locally compact group |
| 6.10 | AnalyticNumberTheoryPartII §5.3k | yes, on main | yes | quotient measure for closed subgroups with matching modular characters, scaling, stages |
| 6.10 | AutomorphicSpectralTheory §1.10a; AutomorphicSpectralTheoryPartII §2.1 | yes, on main | yes | comparison only: `GL_n` case with `deg(a) = −Σ deg(v)v(a_v)`; number-field `[G]_P` |
| 6.11 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes, on main | yes | compact rational unipotent quotients |
| 6.11 | AutomorphicSpectralTheoryPartII §2.16; AutomorphicFormsOnReductiveGroups §§4.1–4.2; ArithmeticLocallySymmetricSpaces §ALS.F.6; AutomorphicBundles §11.2 | yes, on main | yes | comparison only; §2.16 has continuity of `CT_P^Q` on `T₀`, `T_N`, no composition law; §4.1 has `IsCuspidalFor(CT,v)` |
| 7.1 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | idele classes and reciprocity |
| 7.1 | SchemeAndStackFoundations §§2.11, 3.6 | yes, on main | yes | line unchanged apart from the added §4.11 |

- Source locators checked against the text: 7. fyz §2.1 (line 344, printed p. 8; `η` and `χ|_{𝔸_Fˣ} = η^n` at lines 371–372; odd characteristic at line 308), fyz §2.6 (lines 628–633, p. 13), bcpw Definition 3.1.1 and Remark 3.1.2 (1) (lines 802–807, p. 19; §3.1 opens at line 795, p. 18), Definition 3.3.2 (lines 905–922, p. 21, geometric CM fields), Definition A.2.1 (line 2625, pp. 55–56), morris1 §3.7 Lemma (i) (lines 413–418, p. 101).
- Seeded sample: §§4.11 and 5.7a lie in the change and are checked above. The other 13 sampled targets (0.1, 1.1, 2.3, 4.2, 4.4, 4.7, 5.2, 5.8, 6.3, 6.7, 7.3, 7.4, 7.7) are untouched text that the change does not alter, and were not reopened; the README flags no locator as unverified.
- Library declarations opened at the pin: 8. `finite_setOf_nonneg_degree_le`, `adicCompletionSemilocalEquiv` (`TauCeti/RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`), `characterConductorExp` (`sInf {n | unitFiltration K n ≤ χ.ker}`, on `Kˣ →ₜ* ℂˣ`), `instIsNonarchimedeanLocalFieldCompletion` (needs a finite residue field), `centerDefiningIdeal`, `isNormal_centerDefiningIdeal`, `HopfIdeal.IsNormal.finiteType_coinvariants` (geometrically reduced, finite type), Mathlib `spectralNorm_unique_field_norm_ext`.
- Cross-roadmap citations resolved: the rows above, every one at this head; all suppliers are on main except ClassFieldTheory §7.2, which this pull request adds.
- Record kept: no heading, layer or Lean declaration is removed or retitled; six headings are added; `Suggested.lean` is unchanged, so the one-tactic probe and the binder comparison have nothing new to test (the elaborated signatures show no lost binder).
- Dependency check: `depcheck: 39 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed at this head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FunctionFieldArithmetic/Suggested.lean` exits 0 with 16 `declaration uses sorry` warnings and nothing else.
- Title and description: the folder at this head equals `main`'s, as the description says; the new sections, the citing sections (§§6.4, 7.1, Layer 7) and the §5.1 name match the diff; C02 is what it leaves out. Nothing changes outside the five folders the pull request names.

Downstream use: FunctionFieldArithmeticPartII §10.14 (the quadratic character of a double cover), 3 clauses: idele class character → §4.11 with ArithmeticGaloisDuality §R02.3.2; local values at split, inert and ramified places → ClassFieldTheory §7.2 through §4.11; triviality on `Fˣ` → quadraticCharacter_reciprocity.

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors, GlobalFields; nothing shared. AutomorphicLFunctionsAndLocalFactors §AL.3.10.4 treats finite rank-one ray characters, which §4.5 already consumes and §4.11 cites through §4.5; AutomorphicSpectralTheory §1.10a is the `GL_n` case of §6.10, and §6.10 says so. The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 8 passages compared with 3 sources (§1.3's definitions of totally real, CM field and generalized CM type against bcpw §3.1, Definitions 3.1.1, 3.3.2 and A.2.1; §4.11's opening and §5.7a's `L_n(s)` against fyz §§2.1 and 2.6; relativeParabolic_basic and its route against morris1 §3.7), none shared beyond forced formulas; largest share bcpw, 4 of 7 locators of the changed passages; contents not compared, since the change adds, removes and reorders no layer.

Research link: §1.3 gives the CM fields and generalized CM types of Brownawell–Chang–Papanikolas–Wei (2022) on period symbols; §§4.11 and 5.7a give the quadratic character and `L_n(s)` of the Feng–Yun–Zhang (2021) coefficient formula of Layer 7; §§6.10–6.11 carry the cusp forms of Harder's finiteness theorem and Morris's Eisenstein series. Rests on the README's overview and References.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
