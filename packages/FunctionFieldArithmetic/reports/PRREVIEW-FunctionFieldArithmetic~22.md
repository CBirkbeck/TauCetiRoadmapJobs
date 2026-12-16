# Review of FunctionFieldArithmetic (pull request #6714 at abaf36a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 522 changed lines since `4600424`. I checked the five new sections (§§1.3, 4.11, 5.7a, 6.10, 6.11) by recomputing their Checks and further instances, and their added locators against the texts. I also checked every supplier section and pinned declaration they cite, and the changed *Needs*, dependency, scope and contract text. There is no finding, only two small corrections (the *Downstream consumers* list and the description) and two format notes, none blocking.

## C01 — *Downstream consumers* does not list §4.11 for FunctionFieldArithmeticPartII

README line 3690: the FunctionFieldArithmeticPartII entry names §§0.1, 2.1, 4.1–4.2, 4.5 and 4.5–4.10. This pull request makes that roadmap's §10.14 take its quadratic character from §4.11 (`TauCetiRoadmap/FunctionFieldArithmeticPartII/README.md` lines 9102 and 9120, and its Layer 10 Dependencies). As a result the consumers list here no longer covers that use. To fix it, append "and the quadratic character `η` of §4.11" to the entry.

## C02 — The description does not mention the new supplier ReductiveGroups or the new pinned declarations

The description sums up everything outside the new sections as "dependency, scope and supplier-contract text for the new sections". But the head also does the following:

- It adds a `### From TauCetiRoadmap.ReductiveGroups` contract (README line 4243). §§6.10–6.11 make ReductiveGroups (§§3.3 and 7.3) a supplier that this roadmap did not cite at `4600424`.
- It names six Tau Ceti declarations new to this README (§§4.11 and 6.10 and *From Tau Ceti*).
- It applies the §5.1 rename on three further lines (§5.1's *Needs*, §5.7's *Needs*, *From Tau Ceti*).

Nothing in the description is false. However, a merger checking new supplier edges would not find the ReductiveGroups edge in it. To fix it, add one sentence: "§§6.10 and 6.11 make ReductiveGroups (§§3.3 and 7.3) a new supplier of FunctionFieldArithmetic, with a new contract; §§4.11 and 6.10 pin six Tau Ceti declarations." No change to the folder is needed.

## N01 — `J_F` names two different objects in the new sections

In §1.3 (lines 395–466) `J_L = Hom_{k(x)}(L, Ω)` is a set of embeddings, and line 411 adds a reading of `J_F` as embeddings into `ℂ_∞`. In §4.11 (line 1654) and §5.7a (line 2124), `J_F` is the idele group. Suggested fix: rename the §1.3 object, for instance `Emb(L)`.

## N02 — Two *Needs* lines omit sections that only their Checks use

- §5.7a's third Check uses §5.5's identity (line 2150), but its *Needs* (line 2136) does not list §5.5.
- §6.10's Checks use §0.2 (lines 2839, 2847) and AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 (line 2833), but its *Needs* (line 2822) lists neither.

Layer 6's Dependencies do cover both of §6.10's omissions, so no layer-level edge is missing. Suggested fix: list them in the *Needs* lines, marked "for the Checks".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| `cmType_basic` (1.3): orbits, totally real, CM | `y^(q−1) = x` at `q = 3`; `y² = 1 + 1/x`, `q` odd; `F = k(x)` | `∞` totally ramified: one orbit of `e f = (q−1)·1 = [F : k(x)]` elements, `F⁺ = k(x)`; weight-two types = nonnegative `(q−1)`-tuples of sum 2 = `q(q−1)/2`, at `q = 3`: `(2,0), (1,1), (0,2)`. `1 + 1/x ≡ 1` mod `1/x` is a square (Hensel): two places, both embeddings land in `k((1/x))`, fibres singletons, so the only type is `Φ ≡ 1` | holds | new |
| 1.3 the two actions | `y³ = x`, `q = 5` | `(Φ^ρ)^{ρ′}(σ) = Φ(σ∘ρ′⁻¹∘ρ⁻¹) = Φ^{ρρ′}(σ)`: a right action, commuting with the left action by composition. `Y³ − x` is irreducible over `k(x)`, so `Aut(Ω/k(x))` is transitive on the three embeddings; `ζ ∉ 𝔽_5` (`3 ∤ 4`), so `Aut(k(y)/k(x)) = 1` | holds | new |
| `heckeCharacter_structure` (4.11) | `z^deg`, `z = 2`; `R` discrete; `R ⊇ ℚ_ℓ`, `ℓ ≠ p` | `ker(2^deg) = ker deg` open, infinite order. Discrete `R`: image of compact `C_F⁰` finite. `ℓ`-adic: `U_v^1` pro-`p` has finite image, so `c_v` exists; a continuous map from an open subgroup of `C_F⁰` to `1 + ℓ^m O_R` is trivial (the pro-`p` part and the dense torsion of `∏ μ_{q_v−1}` die), so `χ|C_F⁰` has finite order and `χ = χ₀ · χ(a)^deg` with `deg a = 1` | holds for all three `R` | new |
| `quadraticCharacter_reciprocity` (4.11) | `E = F ⊗ 𝔽_{q²}`; `E = F(√t)`, `q = 3, 5` | constant: `E_v` a field iff `deg v` odd, `η = (−1)^deg`, `1` on `Fˣ`. `F(√t)` at the idele `t`: `−t = N(√t)` at `0`, `−1/t = N(1/√t)` at `∞`, so each component is `η_v(−1) = (−1)^((q−1)/2)`: `−1, −1` at `q = 3`, `1, 1` at `q = 5`; product `1`. `t − c`: `c = 1` split (`+1`), `c = 2` inert (`−1`) at `q = 3` | holds | new |
| `heckeLSeries_basic` (5.7a) | trivial `χ`, `g = 1`; `q = 3`, `g = t`, quadratic `χ`; constant `η` | `1/(1 − qT) = zeta(T)(1 − T)` with `zeta = 1/((1−T)(1−qT))`. `t+1, t+2`: `χ(1) + χ(2) = 1 − 1 = 0`, so `L_S = 1`, degree `0 ≤ deg g − 1`. Odd `d`: `(1−T^d)⁻¹(1+T^d)⁻¹ = (1−T^{2d})⁻¹`; even `d`: two places of degree `d/2` in `T²`. `χ̃(ϖ_P)`: `ϖ_P = P · w`, `w ∈ W`, `χ_∞(P) = 1` for monic `P`, so `χ̃(ϖ_P) = χ(P)`; on `Fˣ ∩ W = 𝔽_qˣ`, `χ(c)χ(c)⁻¹ = 1` | holds | new |
| 5.7a `L_n(s)` against fyz §2.6 | `n = 1, 2` | `L_∅(η, q^{−1−2s}) = L(1+2s, η)`; times `L_∅(1, q^{−2−2s}) = ζ_F(2+2s)`; fyz: `∏ L(i+2s, η^i)` | agrees | new |
| `automorphicQuotient_basic` (6.10) | `𝔾_m`; `GL_n`, `a · 1_n`; `GL₂`, `B`, `z = diag(a, 1)`, `deg a = 1` | `[𝔾_m]^1 = ker(deg)/Kˣ` compact, `[𝔾_m]` maps onto `ℤ`. `deg det(a·1_n) = n`, so fibre `n`, not `1`. `z` scales `U_B(𝔸) = 𝔸` by `a`: `δ_B(z) = |a| = q^{−1}`. `∫F(zx)dx`: `h ↦ z⁻¹hz` gives `F(zx) = δ(z)·(f(z·))^H(x)`, then unimodularity of `G(𝔸)` gives `δ(z)∫F`. `z ∈ Z_P(K)`: `|a/b| = 1` (product formula). Mass `c` gives factor `c⁻¹` | holds | new |
| 6.10 unimodularity chain | `GL₂`, `γ = diag(a, b) ∈ B(K)` | `K∖𝔸` compact ⇒ fundamental domain `D`, `0 < μ(D) < ∞`; `μ(γDγ⁻¹) = |a/b| μ(D) = μ(D)`; `U_B(𝔸)` open normal in `B(K)U_B(𝔸)` with discrete quotient `T(K)`; `G(K)Z(𝔸)` is the preimage of a subgroup of discrete `(G/Z)(K)`, so it is closed with `Z(𝔸)` open | holds | new |
| `relativeParabolic_basic` (6.11) against morris1 §3.7 | `GL₃`, `P = (2,1)`, `Q = B` | `U_P = {(1 0 *; 0 1 *; 0 0 1)} ⊂ U_B`; image of `B` in `GL₂ × GL₁` is `B₂ × GL₁`, radical `U₂`; `dim U_B = 3 = 1 + 2 = dim U₂ + dim U_P` | agrees | new |
| `relativeConstantTerm_basic` (6.11) | `GL₃`, `B ⊂ P ⊂ G`; `SL₂`, constant `1` | `C_{G,P}` integrates over `U_P(K)∖U_P(𝔸)` (mass 1), `C_{P,B}` over `U₂(K)∖U₂(𝔸)` (mass 1); in stages (`U_P ⊆ U_B`) these give `U_B(K)∖U_B(𝔸)` with mass `1 · 1`, so `C_{P,B} ∘ C_{G,P} = C_{G,B}`. `C_{G,B}1 = 1 ≠ 0`. §6.3's `C_cusp` uses all proper `K`-parabolics, so last bullet matches | holds | new |
| 6.4 cites §6.10; 7.1 and Layer 7 cite §4.11 | `F′ = F × F`; constant cover | §6.10 does not use §6.4 (no cycle); §4.11 gives `η` trivial for `F × F`, unramified for an étale double cover, `(−1)^deg` for the constant cover: the `η` §7.1 states | consistent | changed |
| §5.1 Tau Ceti name | — | `TauCeti.Divisor.finite_setOf_nonneg_degree_le` at `TauCeti/FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean:82`; the old name is absent; `Suggested.lean` line 269 uses the new one | correct | changed |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AlgebraicCurves §§5.7, 6.1, 6.3 | yes, on main | yes | completions; places above a place; `Σ e_w f_w = [L : K]` |
| 4.11 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | ideles, degree, compact degree-zero classes, `C_F ≅ ker × ℤ`, idele-class norms, reciprocity compatible with local, norm groups open of finite index |
| 4.11 | ClassFieldTheory §7.2 | yes, added by this pull request | yes | norm character of a quadratic étale local algebra, its kernel, its reading as local Artin symbol, unramified values |
| 4.11 | AlgebraicCurves §§5.7, 6.1, 7.1–7.2 | yes, on main | yes | finitely many ramified places |
| 5.1 | AlgebraicCurves Layers 5, 8, 12 | yes, on main | yes | §5.6 finitely many places of each degree; §§8.1–8.3 constant extensions unramified with explicit residue fields; Layer 12 closed points ↔ places, matching degrees |
| 5.7a | AlgebraicCurves Layers 1, 5 | yes, on main | yes | places of `𝔽_q(t)`; finitely many places of each degree |
| 6.10 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | product formula for the degree |
| 6.10 | ReductiveGroups §3.3 | yes, on main | yes | quotient by a normal closed subgroup scheme with that kernel; new supplier |
| 6.10, 6.11 | ReductiveGroups §7.3 | yes, on main | yes | parabolics, unipotent radicals, Levi decompositions, conjugacy of Levis under `U(k)` |
| 6.10 | ReductiveGroupsPartII §RG2.4.4 | yes, on main | yes | unimodularity of `G(E)` over a local field |
| 6.10 | AdelicAlgebraicGroups §1.5 | yes, on main | yes | modular character trivial on compact subgroups |
| 6.10 | AdelicAlgebraicGroups §2.3 | yes, on main | yes | *finite-covolume-unimodular* is stated for a second countable locally compact group with discrete cocompact `Λ`, not only over number fields |
| 6.10 | AnalyticNumberTheoryPartII §5.3k | yes, on main | yes | quotient measures by closed unimodular subgroups, in stages |
| 6.11 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes, on main | yes | compact `K∖𝔸`, integration in stages |
| 6.4 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | degree-zero idele classes compact; `C_F ≅ ker(deg) × ℤ` |
| 6.4 | ReductiveGroupsPartII RG2.3–RG2.4 (both *Needs* lines) | yes, on main | in part | local Iwasawa `G(K_v) = K·P(K_v)` is RG2.4.4; relative roots and parabolics over `K` are ReductiveGroups Layer 7 (RG2.1 says so); line unchanged since main, unaffected |
| 6.4 | §6.10 | yes | yes | quotient volume modulo `Z(𝔸)` |
| 7.1 | ArithmeticGaloisDuality §R02.3.2 | yes, on main | yes | ideles as restricted product, `C_F`, degree; reciprocity compatible with local maps |
| 7.1 | SchemeAndStackFoundations §§2.11, 3.6 | yes, on main | yes | `hilbert90`: `Pic(X) ≅ H¹(X_ét, 𝔾_m)`; §3.6 `Pic_{X/k}(k) = Pic(X_{k^s})^{G_k}` with `Pic(X)` injecting |
| 7.1 | §4.11 | yes | yes | `η` of an étale double cover, trivial for `F × F` |

- Source locators checked against the text: 8 (bcpw lines 802–804, 805–807, 905–922, 941–956, 2625–2645; fyz lines 344–382, 628–633; morris1 lines 413–418). All say what the README attributes to them, including the geometric-field restriction of Definition 3.3.2. Morris I's Lemma is stated without proof, which is not an error.
- Library declarations opened at the pin: 9. These are `adicCompletionSemilocalEquiv`, `characterConductorExp` (`sInf {n | unitFiltration K n ≤ χ.ker}`, with level 0 the units, matching `c_v`), `instIsNonarchimedeanLocalFieldCompletion` (finite residue field, given by the Conventions), `centerDefiningIdeal`, `isNormal_centerDefiningIdeal`, `HopfIdeal.IsNormal.finiteType_coinvariants` (finite type and geometrically reduced, so `G` smooth suffices), `finite_setOf_nonneg_degree_le`, and Mathlib's `spectralNorm_unique_field_norm_ext` and `ContinuousMonoidHom`.
- Cross-roadmap citations resolved: the 18 cross-roadmap rows above (the other 2 rows are internal). All suppliers are on main and unchanged there since `4600424`, except ClassFieldTheory §7.2, which this pull request adds.
- Seeded sample: the 15 sampled targets (0.2, 0.3, 1.2, 3.2, 3.3, 4.1, 4.2, 4.7, 4.9, 5.2, 5.6, 5.8, 6.5, 6.6, 6.7) all lie in untouched, unaffected text and were not reopened.
- Record kept: compared with the merge base, no heading or layer is removed or retitled and six headings are added. No Lean declaration changes, and `Suggested.lean` is unchanged.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 12 roadmaps, 44 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FunctionFieldArithmetic/Suggested.lean` exits 0 with 16 `declaration uses sorry` warnings and nothing else.
- Title and description: the README is byte-identical to its version in #6292, as claimed. The listed sections and citing sections match the diff; C02 covers what the description leaves out.

Downstream use: FunctionFieldArithmeticPartII §10.14 takes `η` from §4.11 for the function field of a double cover, which is the field case §4.11 treats (C01 for the consumers list).

Overlap check: I read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors and GlobalFields, and nothing is shared. GlobalFields excludes Hecke characters, `L`-functions and adelic groups. §§AL.3.10.2–AL.3.10.4 treat only finite-order idele-class characters. AutomorphicSpectralTheory §1.10a is the `GL_n` case of §6.10, which §6.10 says. #6292 and #5417 also change this folder and merge cleanly with this head.

Source independence: changed passages only; 9 passages compared with 4 sources (§1.3 against bcpw Definitions 3.1.1, 3.3.2 and A.2.1, Remark 3.1.2 (1) and the right action on p. 22; §§4.11 and 5.7a against fyz §§2.1 and 2.6; `relativeParabolic_basic` against morris1 §3.7; §6.10's measure normalisation against yu §2.2.4). None shares wording beyond forced formulas. bcpw carries the largest share of the changed passages' locators (four of eight). Arrangement was not compared, since no layer is added, removed or reordered.

Research link: §1.3 sets up the CM types of Brownawell–Chang–Papanikolas–Wei's function-field analogue of Shimura's conjecture on period symbols. §§4.11 and 5.7a supply the quadratic character and `L_n(s)` of the Feng–Yun–Zhang coefficient formula targeted in Layer 7 (fyz §2.6). §§6.10–6.11 give the quotients on which the cusp forms of Harder's finiteness theorem live. This rests on the README overview and References.

## Not verifiable

- none

Automatic checks set aside as false positives: my own run of the full check flagged changes outside this folder. All of them are in the four other roadmap folders this pull request changes, which it owns and which have reviews of their own.

## Source issues

- none

## For the human reviewers

- none
