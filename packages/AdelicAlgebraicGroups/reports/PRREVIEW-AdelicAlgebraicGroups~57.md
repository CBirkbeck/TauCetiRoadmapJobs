# Review of AdelicAlgebraicGroups (pull request #4856 at 1dbdbda)

**Verdict:** accepted

**Summary.** An incremental re-review of the 51 lines changed since `edc08cd`, all in unit §2.9 (Artin–Tate convergence factors and Gross's measures) and the lists that record its suppliers. The one finding of the previous review is repaired: the motive `M_H` is now built from the primitive invariants `I₊/I₊²` of the quasi-split inner form, and the local factors, the formula for `U(V)` and the Checks agree with it on every instance computed. The four small corrections and two format notes are repaired as well, and the repairs introduce no new problem. There are no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "`M_H = ⊕_{d≥1} V_d(1 − d)` … `V_d` is the degree-`d` part of `I₊/I₊²` (the primitive invariants of degree `d`, not all invariant polynomials of that degree) with the Galois action induced from `X*(T)`" (§2.9).
- C01 — repaired: "[BPCZ], §§2.3.2–2.3.3" now closes statement (2); the formula for `U(V)` carries its derivation (`W(T) = S_n`, the nontrivial element of `Gal(E/F)` acts by `(−1)^i` in degree `i`).
- C02 — repaired: "(3) for every such `H`, unitary groups and `GL_n` included, `dh` is the Tamagawa measure of §2.4", with the factor `|d_F|^{−dim H/2}` explained; the Check for `G_m` covers `X*_F ≠ 0`.
- C03 — repaired: the route of (4) is the chain of normal `F`-subgroups with quotients `G_a`, multiplicativity by §§2.2–2.3 and volume one of `𝔸_F/F` (AnalyticNumberTheoryPartII §5.3h).
- C04 — repaired: the description's table row reads "AdelicAlgebraicGroups | §2.8, §2.9, §3.9, §4.15" and the conflict bullet "inserts §§2.8–2.9".
- N01 — repaired: `PontryaginDual` (§4.15) is in the Dependencies of Layer 4 and in the contract *From Mathlib*.
- N02 — repaired: the Dependencies of Layer 2 open with "§2.9 uses the reductive models and hyperspecial subgroups of ReductiveGroupsPartII RG2.3 and the self-dual measures of AnalyticNumberTheoryPartII §§5.3g–5.3h".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.9, definition of `M_H` by `I₊/I₊²` | `G_m`; `GL₂`; `U(2)`; trivial group | `V₁ = ℚx`, `V_d = 0` for `d ≥ 2`; `V₁, V₂` lines (`e₁`, `e₂`; `e₁² ∈ I₊²`); `η(0) ⊕ η²(−1)`; `M = 0` | the intended object | none |
| §2.9, degree-one part is the character module | `G_m`, `GL_n`, semisimple `H`, non-quasi-split `H` | `(X*(T) ⊗ ℚ)^W = X*(H) ⊗ ℚ`: rank 1, 1, 0; inner twisting acts trivially on `X*(H)` | true | none |
| §2.9 (1) with the repaired motive | `G_m`, `GL₂`, `U(1)`, `U(2)` at `q_v = 2` | `1/2 = ζ_v(1)^{−1}`; `6/16 = (1/2)(3/4)`; `3/2`; `18/16 = (3/2)(3/4)` | true | none |
| §2.9 (3), every connected reductive `H` | `G_m`; `U(1)`; standard `ψ` and `ψ(a·)` | self-dual over §2.4 measures: `1` (real), `1` (complex, both `2 dx dy`), `N(𝔇_v)^{−1/2}`; product `|d_F|^{−1/2}`; `∏_v |a|_v^{1/2} = 1`; `G_m`: `Δ^* = Res_{s=1} ζ_F = ρ` | true | none |
| §2.9 (3), higher degrees | `GL₂`, degree 2 | `∏_v ζ_v(2)` converges absolutely and equals `ζ_F(2)`, its share of `Δ^*`; local factors at `s = 0` finite for `d ≥ 1` | true | none |
| §2.9 (4) and its route | `G_a/ℚ`; Heisenberg group | `vol(ℚ\𝔸) = 1`; chain `1 ⊂ Z ⊂ Z·G_a ⊂ N`, `1 · 1 · 1 = 1`; `H¹(F, G_a) = 0` gives surjectivity on rational points | true; §5.3h states volume one for `V = F` | none |
| §2.9, `M_{U(V)} = ⊕ η^i(1 − i)` | `n = 0, 1, 2`; Galois action `x_i ↦ −x_{n+1−i}` | `e_i ↦ (−1)^i e_i`; `Δ_v`: `1`; `(1 + q^{−1})^{−1}`; `(1 + q^{−1})^{−1}(1 − q^{−2})^{−1}` | true | none |
| §2.9 Check for `G_m` (new sentences) | `q_v = 2` | `ζ_v(1)ζ_v(2) = 2 · 4/3 = 8/3 ≠ 2`; `Δ^* = Res ζ_F`, the `ρ` of the `G_m` Check in §2.4 | true and discriminating | none |
| §2.9 Check for `U(2)` (new) | inert `v`, `q_v = 2` | `#U₂(𝔽₂) = 2 · 3 · 3 = 18`; `18/16 = 9/8 = (3/2)(3/4)`; with `e₁²` counted: `27/32` | true and discriminating | none |
| Contract *From AnalyticNumberTheoryPartII* (new paragraph) | §5.3g, §5.3h on `main` | §5.3g: `dx`, `2dxdy`, `N(𝔇_v)^(−1/2)dx_v` for `B(x,y) = xy`; §5.3h: `V_𝔸/V` has volume one, unchanged under `ψ(a·)` | true | none |
| Description against the head | table of new units; conflict bullet; paragraph on GanGrossPrasadUnitaryGroups | row has §2.9; bullet says §§2.8–2.9; paragraph names §2.9 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `edc08cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.9 | ReductiveGroupsPartII RG2.3 | yes, on `main` and at this head (RG2.3.1, *reductive-model*) | yes: reductive models over a discrete valuation ring and hyperspecial integral points | supplier text unchanged since `edc08cd` |
| 2.9 | AnalyticNumberTheoryPartII §5.3g | yes, on `main` | yes: the self-dual measure for `ψ_v`, `dx`, `2dxdy`, `N(𝔇_v)^(−1/2)dx_v`; scaling under `ψ_v(a·)` | read this round |
| 2.9 | AnalyticNumberTheoryPartII §5.3h | yes, on `main` | yes: `V` discrete and cocompact in `V_𝔸`, `V_𝔸/V` of volume one for the product of the self-dual measures; `V = F` gives `𝔸_F/F` | read this round |

- Source locators checked against the text, 1: [BPCZ] §§2.3.2–2.3.3 (bpcz lines 800–827: the measure, the volume identity for almost all `v`, independence by the product formula, the decomposition along `S`), which supports statement (2), where the locator now stands. Of the seeded sample only 2.9 falls in the changed passages; 2.4, which the change cites, was read for the normalisations (`dx`, `2 dx dy`, `vol(𝒪_v) = 1`, `ρ`, `λ_v`).
- Library declarations opened at the pin, 1: `PontryaginDual` (Mathlib, `Mathlib/Topology/Algebra/PontryaginDual.lean`).
- Cross-roadmap citations resolved, 3 (table above); the consumer line for GanGrossPrasadUnitaryGroups is unchanged.
- Record: the change removes no layer, unit or heading; against `main` the folder has 4 headings added and none removed.
- Automatic checks at this head: every check passed. Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error; the file is `main`'s and the change does not touch it.
- No file outside the pull request's roadmap folders is changed.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared. #3027 conflicts with this head in this README at the end of Layer 2, which the description states with the order of the rebase; #5417 merges cleanly.

Source independence: 2 passages compared with 1 source (changed passages only: the definition of the motive and statement (2), against [BPCZ] §§2.3.2–2.3.3), none shared; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

## Not verifiable

- Gross, *On the motive of a reductive group* (1997), which [BPCZ] §2.3.2 cites for the motive and the volume identity, is not among the roadmap's sources and was not read; the definition and the volume identity were checked by the computations in the table instead.
- The sentences of the description about the other roadmap folders of the pull request were not checked here: each folder has a review of its own.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
