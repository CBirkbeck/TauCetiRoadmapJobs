# Review of HigherLocalFieldRamification (pull request #9705 at d85e53f)
**Verdict:** needs changes

**Summary.** Changes are needed. Theorem 1 of 1.3, as stated, fails in characteristic `p` for `N ≥ 3`: there is a pair `(K, E) ∈ LC(3)` for which no finite separable `E'/E` makes `(KE', E')` standard, and Prop. 3.1 of 2.2 fails on the same field. Two smaller findings: the case `N = 2` is derived from a form of Epp's theorem that does not give a separable extension, and one Check of 0.2 states a span that is too small for `M ≥ 2`. All twelve findings and three corrections of the previous review are repaired. There are one small correction and two format notes; the published text of the main source could not be read, which is left to the human reviewers together with the counterexample.

## R01 (P1) — Theorem 1 fails for `N ≥ 3` in characteristic `p` when `K` is not separable over `E`

Everything in Layer 2 rests on Theorem 1 through Prop. 3.1, so an implementer who starts on 1.3 or 2.2 as stated is asked to prove something false. Take `E = 𝔽_p((s))((t))`, `K_0 = 𝔽_p((u))((s))((t))` (first uniformizer `t`, so `(K_0, E)` is standard) and `K = K_0(θ)` with `θ^p = t + s·u^p`.

- `(K, E) ∈ LC(3)`: if `x ∈ K` is algebraic over `E`, then `x^p ∈ K_0` is algebraic over `E`, so `x^p = c ∈ E`, and `c ∈ K^p = K_0^p(t + su^p)`. Hence `dc` is a multiple of `dt + u^p ds` in the differentials of `K_0` over `K_0^p`; as `∂c/∂t, ∂c/∂s ∈ E` and `u^p ∉ E`, both vanish, `c ∈ E^p` and `x ∈ E`.
- No finite separable `E'/E` works. If `(KE', E')` is standard with parameters `t_1', t_2', t_3'`, these are `p`-independent in `KE'`, so `[KE'·E'^{1/p} : KE'] = p²`. But `E'^{1/p} = E'(s^{1/p}, t^{1/p})` since `E'/E` is separable, and `t^{1/p} = θ − s^{1/p}u`, so `KE'·E'^{1/p} = KE'(s^{1/p})` has degree at most `p`.

The inseparable `E' = E^{1/p}` does make `KE' = 𝔽_p((u))((s^{1/p}))((t^{1/p}))` standard. The same `K`, with `K(2) = E` and `K(1) = 𝔽_p((t))`, is an object of `LF_p(3)`, so 2.2's "for every `E ∈ LF(N)` there is a finite separable `E'/E(N − 1)`" fails as well. The step that breaks is in the case (c) that 1.4 carries as "the analogous invariants and Lemma 2.11": there the terms of `ξ` with `p ∤ a_N` are claimed to exist because otherwise `θ` would be algebraic over `E` (Abrashkin2007 line 438 in the preprint); here `ξ = t + su^p` has none and `θ` is not algebraic over `E`.

The smallest change that excludes the example: in characteristic `p`, require `K` to be separable over `E` (the local parameters of `E` stay `p`-independent in `K`) in Theorem 1, and the corresponding condition on each step `K(r)/K(r − 1)` in Prop. 3.1 and where 2.3 invokes it. The condition is automatic in characteristic `0` and for `N ≤ 2`, and under it the claim of case (c) does hold: if every term has `p | a_N`, then `θ ∈ K_0E^{1/p}` and `[KE^{1/p} : K] = p^{N−2} < p^{N−1}`. Add the example as a negative-control Check of 1.3. (The alternative, dropping "separable" from `E'`, changes what 2.2–2.3 may assume and would need its own check.)

## R02 (P2) — For `N = 2`, Epp's theorem as supplied gives a finite extension, not a separable one

In 1.3, "For `N = 2` it is Epp's theorem (EtaleDualityAndPerverseSheavesPartII §1.3)", and 1.4 starts its induction there ("the case `N = 2` is 1.3"). That section gives "a finite extension of traits `S′ → S`", with no separability; Theorem 1 asserts a separable `E'`. In characteristic `0` this is automatic; in characteristic `p` it is not. For `K = 𝔽_p((t_2))((t_1))(θ)`, `θ^p = t_1t_2`, `E = 𝔽_p((t_1))`, the evident extension is the inseparable `E(t_1^{1/p})`. A separable one exists, `E' = E(s)` with `s^p + t_1s − t_1 = 0`: then `t_1 = s^p/(1 − s)` and `(θ/s)^p = t_2/(1 − s)`, so `KE'` has parameters `s, θ/s`. But finding it is exactly the ratio argument of §§2.6–2.8, which the README reserves for `N ≥ 3`.

Smallest change: start the induction of 1.4 at `N = 1`, as the source does (its §§2.3–2.10 treat every `N ≥ 2`), and in 1.3 say that Epp's theorem gives the case `N = 2` in characteristic `0`, and in characteristic `p` only up to separability of `E'`.

## R03 (P2) — The span named in the Check of 0.2 is too small for `M ≥ 2`

The Check says that, modulo `(σ − id)`, the image of `W_M(t^a𝒪_K)` "is spanned by the classes of the constants and of the `[c]t^{−b}`, `p ∤ b ≤ −a`". For `M = 1` this is right. For `p = 3`, `M = 2`, `a = −1`, `K = 𝔽_3((t))`: `(t^{−1} + 1, 0) = [t^{−1}] + [1] + (0, t^{−2} + t^{−1})`, because `[x] + [y] = (x + y, −(x²y + xy²))` in `W_2`. The class of `(0, t^{−2})` is nonzero and independent of the classes `(0, c·t^{−1})` and the constants (`K/℘K → W_2(K)/℘W_2(K)` is injective and `3 ∤ 2`), while every element of the named span with first component in `℘K` has second component in `𝔽_3·t^{−3} + 𝔽_3`, which is `≡ 𝔽_3·t^{−1} + 𝔽_3`. So the vector is outside the span.

The conclusion of the Check (finite image, so the P-topology is the Krull topology) is unaffected: the sum polynomials are homogeneous of degree `p^n` in the `n`-th component, so the image lies in the span of the classes `[ct^{−b}]` with `b ≤ −p^{M−1}a`. Replace the bound `b ≤ −a` by `b ≤ −p^{M−1}a`, or state the span for `M = 1` and the finiteness for general `M`.

## C01 — The description attributes the Artin–Hasse input to the wrong statement

The description says "PadicDifferentialEquationsAndRigidCohomology §RD.1.63 for the integrality of the Artin–Hasse exponential (Lemma 2.3 of HLFR's proof of Theorem 1)". In the README the Artin–Hasse exponential enters in Prop. 2.12 (§2.9, in 1.4), and Lemma 2.3 is the estimate `B < 0`. The sentence should read "(Prop. 2.12 in HLFR 1.4)". If R02 is repaired as proposed, "EtaleDualityAndPerverseSheavesPartII §1.3 (Epp) for the case `N = 2` of Theorem 1" needs "in characteristic `0`" as well.

## N01 — Reading notes in the README

"Hyodo's paper was not read here … unverified", "Ax was not read either" (2.1), "which was not read here" (2.4) and "not read here" twice in the References describe the writing of the roadmap, not the mathematics, and will be stale once someone reads the papers. The description already carries this under "Not read"; in the README, "cited from [Abrashkin 2007, §3.1, p. 688], which gives no locator" says what a reader needs. The two Lean names (`RamificationIndexSet`, `herbrandElementary`) appear nowhere in the README; one clause in the Conventions and in the example of 2.3 would tie them to it.

## N02 — Two `*Needs:*` lines

2.1 cites "Layer 1" where it uses 1.1 (to make `(K, K(N − 1))` an object of `LC(N)`); naming the section lets 2.1 be scheduled before 1.4. 1.3 states Theorem 1 for every `N` but its `*Needs:*` covers only `N ≤ 2`; a clause saying that 1.3 delivers the statement and the low-dimensional cases, and 1.4 the rest, would match the lines to the targets.

## Questions for the author

- In 2.2 the vector ramification index is `e_r = [M(r) : L(r)M(r − 1)]`. The preprint (§3.2 a), printed p. 13) has `[M(r) : L(r)]/[M(r − 1) : L(r − 1)]`. On the field of R01 with `M = L(s^{1/p})` the first gives `(p, p, 1)` and the second `(p, p, 1/p)`. Which does the published text have? If the quotient, the README's form is a fourth correction and belongs with the three listed in 2.3. I could not read the published article.
- In 2.3 the product of the multiplicities is `[E : KE(0)]`, and in 2.5 Cor. 3.4–3.5 are stated for `v_L(δ(F))` and `v_K(δ(F))`. The preprint has `[E : K]` (p. 14) and `v_K(D(F))` (pp. 15–16); the README's forms are the correct ones (an unramified `E/K` of degree `n` has all multiplicities `1`; `v_K(D(F)) = (d, …, d, 1)·v_L(δ(F))`). Does the published text agree with the preprint here? If so, these are differences from the source that the paragraph "Three points differ" should list.

## Verified sound

Earlier findings (previous review at a5d5675), each checked at this head:

| earlier | passage at this head | status |
|---|---|---|
| R01 Condition C | "`v^1(t_{in}^p/t̃_{in} − 1) ≥ c`", interleaved tower | repaired |
| R02 embeddings of constants | "let `I_{E/K, j}` be the preimage of `I_{E(r)/K(r), j}` under restriction"; integral counts `I_{E(r)/K(r), j'}` | repaired |
| R03 normalization | "`v_{E(r)}` is the canonical valuation of `E(r)` (2.2) extended to `Ẽ(r)`" | repaired |
| R04 separability | "For finite separable `E/K`" (2.3); "finite separable" (2.5) | repaired |
| R05 Kummer kernel | "`Ū = U/(U ∩ K^{×p^M})`… perfect"; Check with `9 = 3²` | repaired |
| R06 empty family | "`∑_{a ≥ a_0} t_1^a h(C_a)`" | repaired (family for `𝔽_q((t))` is `{t^{a_0}𝒪}`) |
| R07 two rings | Conventions "Valuation rings"; 1.3 "the first valuation ring of `K`, not the rank-two ring" | repaired |
| R08 zero conventions | "`A = 0` when `ξ'_E = 0` and `B^{(s)} = 0` when `ξ''_{E,s} = 0`" | repaired |
| R09 `LC(1)` | "(a) for `N ≥ 2` … for `N = 1`, `(K, E)` is itself standard by (d)" | repaired |
| R10 multiplicity | "`1` iff `j` is not an edge point; `mult(0̄_r)` is prime to `p`, … power of `p` for `j > 0̄_r`" | repaired |
| R11 Artin–Hasse owner | `*Needs:*` of 1.4 and contracts cite §RD.1.63 | repaired |
| R12 opening | "for `N = 1` it gives the classical upper filtration" | repaired |
| C01–C03 | docstring "sanity checks rather than acceptance tests"; `X_pow_sub_C_splits_of_isPrimitiveRoot`; Summary opens with LocalAnabelianGeometryPartIII | repaired |

Adversarial table.

| statement | instances tried | values on each side | result |
|---|---|---|---|
| Conventions, numbering | `𝔽_p((t_2))((t_1))`; supplier `𝐯` lex from last coordinate, `t_n` uniformizer | Abrashkin `t_1` ↔ supplier `t_N`; `t_2^{−1}`: `v^1 = 0`, `v = (0, −1)` | agrees |
| 0.1 `C_b`, Prop. 1.1 | `N = 1`; `N = 2`, `t_2^{−n}` | `N = 1`: `{t^{a_0}𝒪}`; `t_2^{−n} ∈ C` iff `−n ≥ b_0` | Checks hold; members compact metrizable, so "closed" is right |
| 0.2 topology | Krull vs P; `M = 1`, `D = t^{−1}𝒪`, `p = 3` | image spanned by `1, t^{−1}`: size 9, finite | holds |
| 0.2 Check, span | `p = 3`, `M = 2`, `a = −1`, `(t^{−1} + 1, 0)` | needs class of `(0, t^{−2})`; span gives only `(0, c t^{−1} + c')` | false for `M ≥ 2`: R03 |
| 0.3 Kummer | `ℚ_2`, `M = 1`, `9 = 3²`; `1 + pD` | `9 ∈ U ∩ K^{×2}`; `x ↦ 1 + px` homeomorphism onto `1 + pD ⊂ V_F` | holds with `Ū` |
| 0.4 morphisms | `f(t) = t²` on `𝔽_2((t))`; Frobenius on `𝔽_4` | parameter of `f(K)`, not of `L`; coefficient restriction needed | holds as worded |
| 1.1 `LC(N)` | `θ² = t_1t_2`, `p` odd; `K = 𝔽_p((u²))((t)) ⊂ 𝔽_p((u))((t))` | `v^1(θ) = 1/2`; after `E(√t_1)` parameters `√t_1, √t_2`; `N(u) = −u²` | Check and (b) hold |
| 1.2 Prop. 2.1, Eisenstein | `T^n − u` over `𝔽_p((u))((t))` | `v(θ) = (0, 1/n)`; `E` stays algebraically closed | holds |
| 1.3 Theorem 1 | `θ^p = t + su^p` over `𝔽_p((u))((s))((t))` | `E` algebraically closed in `K`; `[KE'E'^{1/p} : KE'] ≤ p`, standard needs `p²` | false: R01 |
| 1.3, `N = 2` | `θ^p = t_1t_2`; `s^p + t_1s − t_1 = 0` | supplier: finite; separable `E'` found only by the ratio argument | R02 |
| 1.4 Condition C, Prop. 2.12 | `t_{1n} = t̃_{1n} = t_1`; `E(X)^p/E(X^p + pX)` | ratio form: `v^1(t_1^{p−1} − 1) = 0`, excluded; quotient `= exp(δ)`, `δ ∈ pX^pℤ_p[[X]]` | holds |
| 2.1 fixed fields | `a = t_1^{1/p}` in characteristic `p` | fixed by every automorphism, `a ∈ R(K) ∖ K` | radical closure needed; statement as in source |
| 2.2 `ē`, `v_L` | `M = L(t_2^{1/p})`; `N = 1`; field of R01 | `(1, p)` vs classical `e = 1`; `e(M/L)`; `(p, p, 1)` with `[M : L] = p` | Checks hold; see first question |
| 2.3 lower/upper numbering | `K = 𝔽_3((u))((t))`, `E = K(√u)`; `ℚ_3(ζ_3){{u}}`, `v³ = u`; `θ^p − θ = t_2t_1^{−p}` | 2 vs 1 embeddings; `(1, 0)` vs `(2, 0)`; jump at `(1, −1)`, `mult(0̄_2) = 1` | both examples correct; filtration consistent |
| 2.3 multiplicities | unramified degree `n`; AS break 1 | product `1 = [E : KE(0)]`; `mult(1) = p` | holds |
| 2.4 restriction, constants | `N = 1` against `G_L(w) = G_K(φ(w)) ∩ G_L`; `θ^p − θ = t_1^{−1}` over `𝔽_p((t_2))((t_1))` | same direction; `E = K·E(1)`, jump `1 ∈ J_1` | holds |
| 2.5 Krasner | `θ^p − θ = t^{−1}`, `π = θ^{−1}` | `F = T^p + tT^{p−1} − t`; `v_L(F'(π)) = 2(p − 1) = p·1 − 1 + (p − 1)`; `1 ≤ 4(p − 1)/p` | Cor. 3.4–3.5 hold in the README's form |
| Lean `herbrandElementary_strictMono` | `p = 2`, `α = 1`; `p = 0` | `f(1) = 1 < f(3) = 2`; `p = 0` collapses | hypothesis `1 < p` suffices |
| Lean `herbrandElementary_bijOn` | `α = −1`, `p = 2` | `f(0) = −1/2 ∉ J_1` | `0 ≤ α` needed; not closed by `rfl`, `simp`, `exact?` |
| Lean `RamificationIndexSet` | `N = 0, 1, 2` | empty; `ℚ_{≥0}`; `J_1` below `J_2` | matches Conventions |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | HigherLocalClassFieldTheoryFoundations §0.1 | yes, main | yes | `IsHigherLocalField` |
| Conventions | HigherLocalClassFieldTheoryFesenko §1.1 | yes, main | yes | higher topology |
| Conventions | FilteredLocalGaloisGroups §§1.1–1.2 | yes, main | yes, as a pattern | index `ℝ` there |
| 0.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | basic neighbourhoods |
| 0.1 | HigherLocalClassFieldTheoryFoundations §§0.3–0.4 | yes | yes | parameters, canonical lifting |
| 0.2 | FunctionFieldArithmetic §3.1 | yes | yes | perfect pairing for every field of characteristic `p` |
| 0.3 | HigherLocalClassFieldTheoryFoundations §0.5 | yes | yes | finite extensions |
| 0.3 | HigherLocalClassFieldTheoryFesenko §1.2 | yes | yes | topology on `Fˣ`, induced on `V_F` |
| 0.4 | HigherLocalClassFieldTheoryFesenko §§1.1–1.2 | yes | yes | sequential continuity of multiplication |
| 1.1 | HigherLocalClassFieldTheoryFoundations §§0.2–0.5 | yes | yes | `K{{t}}` for complete discretely valued `K` |
| 1.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | |
| 1.3 | EtaleDualityAndPerverseSheavesPartII §1.3 | yes | no: finite, not separable | R02 |
| 1.4 | HigherLocalClassFieldTheoryFoundations §0.5 | yes | yes | |
| 1.4 | FunctionFieldArithmetic §3.1 | yes | yes | Artin–Schreier |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes | yes | `E_p` and its multiplicative inverse in `ℤ_p[[X]]` |
| 2.1 | HigherLocalClassFieldTheoryFoundations §0.5 | yes | yes | |
| 2.1 | PadicPeriodRings §2.1 | yes | yes, case `N = 1` only | |
| 2.3 | RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2 | yes, main | yes, case `N = 1` | |
| 2.4 Check | FilteredLocalGaloisGroups §2.2 | yes | yes | `G_L(w) = G_K(φ_{L/K}(w)) ∩ G_L` |

- Source locators: 13 sampled sections read against the arXiv preprint of Abrashkin 2007 (§§1.1–1.2, 2.1–2.10, 3.1–3.4, 8.1–8.2, 9.1–9.2) and Abrashkin 2004 §§2.1–2.3 (printed pp. 303–306); the published numbering of 2007 was not readable.
- Library declarations opened at the pin: `X_pow_sub_C_splits_of_isPrimitiveRoot` and `autEquivRootsOfUnity` (`Mathlib/FieldTheory/KummerExtension.lean`), `Mathlib/FieldTheory/Galois/Infinite.lean`; no higher-local-field carrier in the pinned Tau Ceti.
- Cross-roadmap citations: 19 resolved (table above); all eight suppliers are on main.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1039 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 539f589b7ccd`. No change outside the three folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings only; `#check @` of the declarations shows no lost binder; the one-tactic probes do not close either theorem.
- Headlines (co-Epp theorem; the filtration with composition, restriction, constants and residue field; Krasner's lemma): none statable at the pins, each named in the module docstring.
- Downstream use: co-Epp standardization for LocalAnabelianGeometryPartIII §5.5, 4 clauses: higher field → Foundations §0.1; `(K, E) ∈ LC(N)` → 1.1; standard → 1.1; finite separable `E'` → 1.3–1.4, blocked by R01 for `N ≥ 3`, characteristic `p`. Downstream use: `J(N)`-filtered `Γ_K` for LocalAnabelianGeometryPartIII Layer 9, 5 clauses: F-structure → 2.1; `v_L` → 2.2 (Prop. 3.1 under R01); filtration → 2.3; restriction, constants, residue field → 2.4; index set → Conventions. Downstream use: P-topology on `Γ^ab(p)/p^M`, 4 clauses: compact sets → 0.1; characteristic `p` → 0.2 with FunctionFieldArithmetic §3.1; characteristic `0` → 0.3 with Fesenko §1.2; functoriality → 0.4. No trial Lean statement was written: the carriers do not exist at the pins.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII (main and this pull request), FieldOfNorms, HigherLocalClassFieldTheoryFesenko, HigherLocalClassFieldTheoryKato; the higher topology is Fesenko's §1.1 and is cited; Fesenko and Kato leave ramification theory of higher local fields out; nothing else shared.

Source independence: 17 passages compared with 2 sources (the arXiv preprint of Abrashkin 2007, Abrashkin 2004), longest shared run about six words (the case list of 1.4), none copied; largest share Abrashkin 2007, 26 of 50 locators; contents compared with the preprint's: Layer 0 gathers §1.2, §§8.1–8.2 and §9.2, and Layers 1–2 are in the order the `*Needs:*` lines force (2.2 needs 1.3–1.4, 2.3 needs 2.2, 2.5 needs 2.3): independent. The published text was not read.

Research link: the co-Epp theorem, the `J(N)`-filtration and the P-topology are the inputs of Abrashkin's higher field-of-norms functor and analogue of the Grothendieck conjecture (Abrashkin 2007, §§4–9, read in the preprint; Abrashkin 2004, §2); the README's Summary names LocalAnabelianGeometryPartIII as the consumer.

Scope: mainstream mathematics — number theory. Abrashkin, J. Algebraic Geom. 16 (2007), DOI resolves to the AMS (text not readable); Abrashkin, J. Théor. Nombres Bordeaux 16 (2004), read on Numdam. Cited authors do not match the contributor. Lowest rung: higher local fields of HigherLocalClassFieldTheoryFoundations.

## Filed text

Filed text: none found.

## Not verifiable

- The published text of Abrashkin 2007: the publisher's page refuses access; only arXiv:math/0503200v1 was read, whose numbering differs (its Prop. 2.3, Cor. 2.7, Cor. 2.9, Lemma 2.10, Prop. 2.11 against the README's Prop. 2.2, Lemma 2.7, Lemma 2.10, Lemma 2.11, Prop. 2.12). The README's page numbers, Lemma 2.3, Lemma 2.8 and Cor. 2.9 (the invariant `h(ξ)`), §2.10.2 as described, the multiplicity bullets of p. 691 and the misprint claimed for the edge-point definition are not in the preprint and could not be checked.
- Abrashkin 2003 (§1.2, proofs of Props. 5.2 and 5.5) and Abrashkin 2002 (Prop. 10): no legal copy found; the first-residue-field statement of 2.4 is checked only against Abrashkin 2004 §2.2, which states it without proof.
- Hyodo 1986, Ax 1970, Zhukov 2003, Zhukov–Koroteev 1999, Epp 1973, Serre: not read; Epp only through the supplier's statement.
- Whether Theorem 1 holds under the separability hypothesis proposed in R01: only the failing step of case (c) was rechecked under it.

## Source issues

All in the arXiv preprint of Abrashkin 2007 (source id Abrashkin2007); whether they persist in the published text is not known.

- **Error** in Abrashkin2007 at Theorem 1 (§2.2, printed p. 6) and §2.8 (printed p. 10): the source says every pair has a finite separable standardizing extension, the terms with `p ∤ a_N` always existing; it should require `K` separable over `E` in characteristic `p`; affects a stated result.
- **Error** in Abrashkin2007 at §3.2 a), printed p. 13: the source says `e_r` is the quotient of the degrees at levels `r` and `r − 1`; it should be `[M(r) : L(r)M(r − 1)]`, the quotient being `1/p` on the field of R01; affects a stated result.
- **Error** in Abrashkin2007 at §1.2, printed pp. 4–5: the source says coefficient sets lie in the family of the same field and equal `{0}` far to the left; it should take them in the residue field's family, summing from some `a_0`; affects a stated result.
- **Error** in Abrashkin2007 at §2.1 a), printed p. 6: the source says `E{{t}}` exists inside every pair; it should exclude `N = 1`; affects a stated result.
- **Gap** in Abrashkin2007 at §2.1 b), printed p. 6: the source says the smaller pair is standard without assuming the larger one is; it should assume it; affects a stated result.
- **Error** in Abrashkin2007 at §3.3, printed pp. 13–14: the source says embeddings of `E` fixing `E(r − 1)` are those of the level-`r` constants; it should restrict to `E(r)` and count there; affects a stated result.
- **Misprint** in Abrashkin2007 at §3.3, printed p. 14: the source says the upper group at `j` is the lower group at `φ(j)`; it should be the lower group at `j'` with `φ(j') = j`; affects nothing.
- **Error** in Abrashkin2007 at §3.3, printed p. 14: the source says the multiplicities multiply to `[E : K]`; it should be `[E : KE(0)]`; affects a stated result.
- **Error** in Abrashkin2007 at Cor. 3.4, printed pp. 15–16: the source says `v_K` of the discriminant equals `v_L` of the different; it should state the formula for `v_L(δ(F))`, since `v_K(D(F)) = (d, …, d, 1)·v_L(δ(F))`; affects a stated result.

## For the human reviewers

- R01 contradicts Theorem 1 of Abrashkin, J. Algebraic Geom. 16 (2007), as the README and the preprint state it. The counterexample is the two bullets of R01; a specialist's confirmation, and a decision on the corrected hypothesis, would be prudent.
- The published text of Abrashkin 2007, the source of 26 of 50 locators, was not readable; wording, contents and locators were compared with arXiv:math/0503200v1 only, whose numbering differs.
- The description's point 2 says the route for group invariance (README 2.4) is the contributor's own; the first-residue-field statement is stated without proof in Abrashkin 2004 §2.2 and rests on the unread Abrashkin 2002.
