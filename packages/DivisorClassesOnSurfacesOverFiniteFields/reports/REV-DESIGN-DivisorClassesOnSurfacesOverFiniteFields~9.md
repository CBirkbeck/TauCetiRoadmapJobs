<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7949754961 -->
Review (claude) of 6f6dd7c

Verdict: accepted

**Source independence:** 34 passages compared with 11 sources, none shared beyond what the mathematics forces (longest shared run about nine words, inside a theorem's list of hypotheses); largest share OAI26TCD, 26 of 112 source-key occurrences before the References; contents compared with OAI26TCD (its fourteen section titles read): independent, the order of §§7.3, 8.4, 8.5, 9.1 being forced by their needs lines.

**Research link:** Layers 1–5 rest on Tate (1966), Milne (1975, 1986, 1988), Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020) for divisor Tate, Artin–Tate and function-field BSD; Layers 6–10 state the inputs and headlines of OAI26TCD (Theorems 1.1, 1.2, Corollary 14.1) and its statement files. Rests on the sources read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication and personal-mathematics tests. The read comparator files carry both headlines. The field is arithmetic geometry; Milne, Morrow and Geisser–Suzuki supply the research context. Native schemes, sheaf cohomology, abelian varieties and linear algebra provide the lowest interfaces. No scope exception beyond that decision is claimed.

**Summary.** The design is accepted: both findings of the previous round are repaired, the repaired routes of §3.2 and §3.3 (b) were checked against Kahn's and Colliot-Thélène–Szamuely's texts and against the supplier sections they now cite, and no statement was found false, unsupported or at variance with the filed text. There are four small corrections (a section number three other additions also take, one omitted clause in the route of §3.2 over imperfect fields, one sentence tying §10.3 to the filed hypotheses, two suppliers missing from the needs of §4.2) and two format notes; none blocks.

Source independence: 34 passages compared with 11 sources, none shared beyond what the mathematics forces (longest shared run about nine words, inside a theorem's list of hypotheses); largest share OAI26TCD, 26 of 112 source-key occurrences before the References; contents compared with OAI26TCD (its fourteen section titles read): independent, the order of §§7.3, 8.4, 8.5, 9.1 being forced by their needs lines.

Research link: Layers 1–5 rest on Tate (1966), Milne (1975, 1986, 1988), Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020) for divisor Tate, Artin–Tate and function-field BSD; Layers 6–10 state the inputs and headlines of OAI26TCD (Theorems 1.1, 1.2, Corollary 14.1) and its statement files. Rests on the sources read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication and personal-mathematics tests. The read comparator files carry both headlines. The field is arithmetic geometry; Milne, Morrow and Geisser–Suzuki supply the research context. Native schemes, sheaf cohomology, abelian varieties and linear algebra provide the lowest interfaces. No scope exception beyond that decision is claimed.

There are no findings.

## C01 — The number 2.26 proposed for the universe-comparison section of SchemeAndStackFoundations is taken by three other open additions.

A reader who follows "SchemeAndStackFoundations §2.26" (§10.2 (b), the Layer 10 Dependencies, Scope and ownership, and the supplier contract) at the head of another open pull request finds a different section. I opened the three: pull request 7673 adds a §2.26 on the transition maps and the limit of the Kummer tower, pull request 7685 a §2.26 "Étale direct images along integral morphisms", pull request 7710 a §2.26 "The two-lattice sequence". None is the universe comparison, and on main Layer 2 still ends at §2.25, so 2.26 is the next free id there. The second to merge renumbers its addition and its citations. Nothing else follows; the title beside the id in §10.2 already identifies the section meant.

## C02 — The route of §3.2 applies smooth purity to the boundary of an open subscheme without saying why its codimension-one components are generically smooth over an imperfect field.

An implementer over `K = 𝔽_p(t)` meets a boundary that has no smooth stratum to which the cited purity applies. In the route of §3.2 (the sentence "The two steps between an open subscheme and the whole use semi-purity … applied to a stratification by smooth pieces", lines 512–516), the supplier EtaleCohomologyFoundations §F.6 gives the Gysin isomorphism for a smooth pair. On the smooth curve `𝔸¹_K` the closed point `x^p = t` is reduced, of codimension one, with residue field `K(t^(1/p))` inseparable over `K`, so it is not smooth over `K`; after the extension `K(t^(1/p))` its reduction is a rational point, which is. KAH23 says exactly this at the end of the proof of Proposition 2 (printed p. 6; KAH23 lines 214–218): pass to a suitable finite purely inseparable extension, which changes neither `H²`, nor `Pic ⊗ ℚ_ℓ`, nor the Galois group. The route already makes one such extension for the alteration and already states that it changes neither side; the smallest change is one clause: "after a further finite purely inseparable extension of the field, which again changes neither side, the codimension-one components of the complement are generically smooth". The statement of §3.2 is not affected.

## C03 — §10.3 does not say that its headline holds under the hypotheses with which the headline was filed.

The filed text (board issue 40539, §11) states the divisor headline "given (P) and §§6–8 for every prime `p`", that is, given a geometric price over `𝔽̄_p` for every `p` and the three joints. §10.3 states the same conclusion, word for word in its quantifiers, given SurfaceTate(p) for every `p`. The filed form follows in two steps the design has as targets (§6.2: a geometric price over `𝔽̄_p` gives `(P′)_p`; §9.1: `(P′)_p` and J6–J8 give SurfaceTate(p)), and the Summary names the chain, but a reader of §10.3 alone, or of the filed §11 (b) with its extra hypothesis from MotivesAndAlgebraicCycles §7.2, is not told. One sentence after the route would do: "By §§6.2 and 9.1 the hypothesis holds given a geometric price over `𝔽̄_p` for every `p` and J6–J8 at every `p`; for (b) the route also uses the target of MotivesAndAlgebraicCycles §7.2 through §1.2 (c)." I checked the chain on the degenerate cases the file allows: the empty scheme (both sides `0`), a point (`HZ = 0`), `ℙ¹` (`ℤ_ℓ = ℤ_ℓ`), none of which uses a hypothesis.

## C04 — The needs line of §4.2 omits the two supplier sections its last bullet uses.

The fourth bullet of §4.2 (lines 790–793) identifies the Galois cohomology `H¹(G_K, A(K^s))` with étale and with fppf `H¹`, "so the `p`-primary part is included", and §5.3 (a) relies on this to match Kato and Trihan's fppf `Ш`. The needs line (line 795) lists only §4.1 and Mathlib's `ContinuousCohomology.tateShafarevich`, so the scheduler does not place §4.2 behind the comparisons it uses. They exist on main: SchemeAndStackFoundations §2.15 proves the comparison of étale cohomology of `Spec K` with continuous cohomology of `G_K` (`etale_galois_comparison`), and SchemeAndStackFoundations §2.10 the equality of étale and fppf cohomology of a smooth commutative group scheme (`smoothGroup_fppf_etale_comparison`); the design already cites §2.10 in §2.4. Add "SchemeAndStackFoundations §§2.10 and 2.15" to the needs line of §4.2 and to the Layer 4 Dependencies.

## N01 — The Tau Ceti contract gives one folder for four names of which one is declared elsewhere.

"`TauCeti.IsFunctionField`, `TauCeti.Place`, `TauCeti.Place.Completion`, `TauCeti.Place.degree` (FieldTheory/FunctionField)": at the pin `TauCeti.Place` is declared in `TauCeti/FieldTheory/Place/Basic.lean`; the other three are under `TauCeti/FieldTheory/FunctionField`.

## N02 — The References entry for KAH23 lags the body.

§3.2 cites KAH23 Proposition 2 and Lemme 3; the References entry lists Théorèmes 1 and 2, Proposition 3 and Remarque 1 only. The manifest entry has them.

## Questions for the author

- §4.2, fourth bullet: which section is meant to supply that the henselization and the completion of `K` at `v` give the same kernel in `H¹(K, A)`? The locator is the proof of OAI26TCD Proposition 13.2 (p. 63), which itself only cites Grothendieck's third Brauer exposé. I found no supplier section that states it (I searched SchemeAndStackFoundations and NeronModelsAndSemistableAbelianVarieties for the comparison and found only the G-ring statement SchemeAndStackFoundations §0.31); if it is to be proved here by approximation, SchemeAndStackFoundations §§0.14–0.15 would belong on the needs line. I could not verify which, so this is a question, not a correction.

## Verified sound

**The previous round's findings.**

| Previous finding | Repaired passage | Disposition |
| --- | --- | --- |
| The reduction of §3.2 asked for a smooth compactification | §3.2 route: "`X` is a dense open subscheme of a proper integral variety `X₀`, which need not be smooth or projective … there is an alteration `π : X̃ → X₀` with `X̃` smooth and projective … let `U ⊆ X` be a dense open subscheme over which `π` is finite and flat, of degree `d`" | Repaired. KAH23, proof of Théorème 1, printed p. 7 (lines 228–235) runs Proposition 2 b), Lemme 3, Proposition 2 a) in this order from a proper `X₀`. The route goes through the perfect closure because SchemeAndStackFoundations §4.19 gives a regular, not a smooth, source over an imperfect field; that step is sound (§4.13 over a perfect field, §0.9 to descend). C02 is a remaining clause of the same proof, not a regression. |
| The integral divisor assertion for smooth proper varieties was not carried | §3.3 (b): "for every smooth proper `X` over `k`, not necessarily projective, and every `ℓ ≠ p`, the `ℤ_ℓ`-span of the image of the Kummer class … is the Frob-fixed submodule of `H²(X_k̄, ℤ_ℓ(1))`"; Summary: "over a finite field `Pic(X) ⊗ ℤ_ℓ` maps onto the invariants with `ℤ_ℓ` coefficients" | Repaired. The route was recomputed step by step (table below); the plan's target 3.3 and the manifest entry of CTS09 agree with it. |
| Small correction on the number 2.26 | unchanged | Still holds; restated as C01 with the three sections opened again. |

The repaired pattern was looked for elsewhere. "Smooth compactification" occurs nowhere else in the design or the plan. "Projective" where the filed text has "proper" was checked in every statement of Layers 1–3: §§1.1–1.4, 2.1–2.4, 3.1, 3.3 (c), 3.4 and 3.5 use projectivity (ample classes, hard Lefschetz, the predicate of MotivesAndAlgebraicCycles §7.2), and the filed text asks for no more there.

**Source sample.** Every sampled section was opened at its locators; printed pages were read from the running heads.

| Sampled section | Text opened and what it holds |
| --- | --- |
| 1.2 | CTS09 §2, Remarques 2.2, 3, printed p. 5 (lines 189–208): the exact sequence with finite `H¹(k, H^(2i−1))` and the Kummer argument giving rational ⇒ integral for `i = 1`. MotivesAndAlgebraicCycles §7.2: predicate on smooth projective varieties, "Over a finite field, prove rational divisor Tate implies integral divisor Tate". |
| 1.3 | MotivesAndAlgebraicCycles §7.2: "finite-extension restriction/norm" in its API. KAH23 Proposition 3, step 1 (line 243–246) has the induced-module statement used in (b). |
| 1.4 | No external locator. EtaleCohomologyFoundations §0.11 and MotivesAndAlgebraicCycles §2.7 exist; FunctionFieldArithmetic §0.2 is "Divisors of degree one". |
| 2.2 | MIL86 Lemma 9.1, printed p. 349 (line 1556): `r ≤ 1`, `T¹` at one `ℓ`, `H^(r+1)(X, K_r)` finite, which for `r = 1` is `H²(X, 𝔾_m)`. MIL88 §8, p. 100 (line 1107). OAI26TCD Lemma 13.1, p. 62 (line 3084). TAT66 Theorem 5.2, p. 436 (line 478; the file's page 2 is printed 415). MIL75 Theorem 4.1, p. 525 (line 285). MIL86 Proposition 6.3 is on p. 333. GAB83 waived, not opened. |
| 2.4 | MIL86 Corollary 1.12, p. 309 (line 385): `k` finite, nondegenerate pairings of finite groups into `ℤ/pⁿ`; the notation after it (lines 389–396); Theorem 1.14 (a), p. 310; Proposition 1.15, p. 310 (line 421), `k` algebraically closed; Theorem 1.11 by induction from 1.4 (line 383). MIL88 §8, p. 100 (line 1115): the step dropped at p. 310. MOR19 Proposition 4.1 (line 997): (i)–(iv) for geometrically connected `X`. |
| 4.3 | OAI26TCD §1.2, p. 2 (lines 52–61): `P_v` on inertia invariants of `H¹`, geometric Frobenius, all places. GS20 §2 (lines 133–160): `H¹ = V_ℓ(A)^∨`, `Re s > 3/2`. |
| 4.4 | HeightsRationalPointsAndObstructions §0.10 (curve weights `[k(D):k]`), §0.21 (`b(P,P) = 2ĥ`, Poincaré comparison), §1.10 (`A(K)` modulo trace points finitely generated, `K/k` regular), §1.11 (positive definite on the trace quotient). |
| 6.1 | OAI26TCD Definition 2.18 and Theorem 2.20, p. 15 (lines 779–798): at least two points; scale `δ(S) = H(Δ_S(2))`. |
| 7.2 | OAI26TCD Definitions 2.5, 2.6, p. 9 (lines 408–425): workspace and indices independent of the array; charged means `ξ̄ ≠ 0` in `(ℤ/n)/H_t`. |
| 8.4 | OAI26TCD Lemma 3.1, p. 18 (line 928); Theorem 3.11, p. 21 (lines 1105–1130): `P ≍ t¹²d³`, charge `a/P`, memory `P²·rk T_a`; §3.5.1, p. 22 (line 1133). |
| 8.5 | OAI26TCD Theorem 5.1, p. 25 (lines 1315–1324), with `h = q + 1`, `ε₀ = 1`, `ε_i = −1` at the head of its §5 (lines 1306–1312). |
| 10.2 | OAI26CC, TateDivisorsSurface.lean: `Picard` (`surj`, `iso`, `sub`, `pull_cl`), `Adic.limit` (exactly one element), `Kummer.transition` (`lower ≫ incl n = ℓ • incl (n+1)`), `Extension.diff`, `c1_proj`. The file has no comparison of two packages, as the design says. |
| 10.3 | OAI26CC, `Comparator.tate_divisors_surface` and `…_integral` (lines 331–351): `∃ P, ∀ ℓ, ∃ T, ∀ k X f, Projective f → krullDim X ≤ 2 → ∀ Ω (h : (ℓ : k) ≠ 0)`, range equal to the fixed set. The quantifier order of §10.3 agrees. |
| 10.4 | OAI26CC, FunctionFieldBSD.lean: `Curve`, `Good`, `orderAt` (order of `a · germ(g v η)`), `Degrees`, `AV`, `AlgTrivial`, `Family0`, `Dual`, `Model`, `NT`, `Regulator`, `AdicOne`, `ResidueAction`, `Setup`, `LocalPolynomial` (`t/q_v`), `Continuation`, `Neron`, `LieBundle`, `VolumeData`, `Restrictions`, `formula`. Each clause of §10.4 was set beside its field. |
| 10.8 | OAI26CC, `Comparator.birch_swinnerton_dyer`; OAI26lib, LFunctions/KatoTrihan.lean (`KatoTrihan`: some prime, the characteristic allowed), TateShafarevich/Spec.lean (`MinSha`: `ℓ ≠ B.p`), LFunctions/BirchSwinnertonDyer.lean (fetched this round from the publisher's repository; it imports both classes), StatementComparison/BirchSwinnertonDyer.lean (`LocalSetup`, `ProperHeights`, `TheoremA`), SpectralPrices/Spec.lean (`Prices.Existence`). |

**Adversarial pass.** Rows for the repaired passages, the sampled targets, the headlines and the targets a correction touches; each gives the values computed.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| 3.3 (b), exact sequence and first term | `X = E` an elliptic curve over `𝔽_q`, trace `a`, `N = q + 1 − a` | Frob on `H¹(E_k̄, ℚ_ℓ(1))` has eigenvalues `1/α`, `1/ᾱ`; `det(1 − Frob) = (α − 1)(ᾱ − 1)/q = N/q`, so the first term has order the `ℓ`-part of `N`. `HZ^Γ = ℤ_ℓ`. `Pic(E) ⊗ ℤ_ℓ = ℤ_ℓ ⊕ E(𝔽_q)[ℓ^∞]`, of the same shape as `E_adic` | `P = E_adic`, `M = HZ^Γ`; no change |
| 3.3 (b), closedness and torsion-freeness | kernels `K_m` of `E_adic → H²(X, μ_(ℓ^m))` | finite index, decreasing, intersection `0` in a finitely generated `ℤ_ℓ`-module, so each `ℓⁿE` contains some `K_m`; an element of `P + K_m` for all `m` lies in the closed `P` | the step "lies in `P + ℓⁿE` for every `n`" holds; no change |
| 3.3 (b), properness Check | `𝔾_m` over `𝔽_q` | `H¹(1) = ℤ_ℓ`, Frob `= 1`; coinvariants `ℤ_ℓ`; `HZ = 0`; `E_adic = ℤ_ℓ`; `P = 0`; `T_ℓ Br = ℤ_ℓ` | Check true: `E/P = ℤ_ℓ ≠ 0`, while both sides of (b) are `0` |
| 3.3 (b), degenerate | `∅`, `Spec k`, `ℙ¹`, Enriques at `ℓ = 2` | `0 = 0`; `0 = 0`; `ℤ_ℓ = ℤ_ℓ`; torsion `ℤ/2·cl(ω)` lies in `P` because `E/P` is torsion-free | no change |
| 3.3 (c) | quadric with swapped rulings | `F = [[0,1],[1,0]]`, `F² = 1`, eigenvectors `(1,1)`, `(1,−1)`; `T² − 1 = (T − 1)(T + 1)` separable | semisimple on `W`; the `−1` class needs `𝔽_(q²)` |
| 3.2, trace step | `[x:y] ↦ [x²:y²]` on `ℙ¹`, `q` odd, `ℓ = 2` | `π^*O(1) = O(2)`; `Norm(π^*O(1)) = O(1)^(⊗2)`; composite `= 2`; `1/2 ∈ ℚ_2 ∖ ℤ_2` | Check true |
| 3.2, purity step | closed point `x^p = t` of `𝔸¹` over `𝔽_p(t)` | residue field `K(t^(1/p))`, inseparable of degree `p`: not smooth over `K`; over `K(t^(1/p))` the reduction is the rational point `x = t^(1/p)` | route needs one more purely inseparable extension: C02 |
| 3.2, compactification | cone over a plane cubic minus its vertex | `X₀` the projective cone, singular at the vertex; blow-up there is an alteration of degree `1`, an isomorphism over `X` | singular `X₀` is enough |
| Summary, first headline | `ℙ² ⊔ ℙ¹`, `e = 2` | one-cycles give `ℚ_ℓ ⊕ 0` in `H² = ℚ_ℓ²` | pure dimension is in the statement; agrees with §3.4 |
| 1.2 (c), first half | `y = x/ℓ^m` fixed | `Frob x − x` torsion, killed by `ℓ^N`; `ℓ^N x` fixed | no division used integrally |
| 1.3 | `ℙ¹_(𝔽_(q²))` over `𝔽_q`; norm from a degree-`2` extension | `F(x, y) = (y, x)`, fixed `(a, a)`; `cl O(1) = (1, 1)` projects to `1`; `Σ_σ σ^*y = 2y` | `(C_ℤ)` over both fields; (c) rational only |
| 1.4 | closed points of degrees `2` and `3` | `3 − 2 = 1`; if all degrees were even the image at `ℓ = 2` would be `2ℤ_2` | uses FunctionFieldArithmetic §0.2 |
| 2.1 | `E × E` ordinary; `ℙ²/𝔽_(q²)` over `𝔽_q` | `H²` eigenvalues `q, q, q, q, α², ᾱ²`, `α² ≠ q`: multiplicity `4 = 2 + rank End E`. `1 − q^(2−2s) = (1 − q^(1−s))(1 + q^(1−s))`: simple pole, `ρ = 1` | no change |
| 2.2 | `E × E′`, traces `a ≠ b` | `#Br = (a − b)²` from §2.3 | finite; `p`-part included by MIL86 Lemma 9.1 |
| 2.3 | `ℙ²`; `E × E′` | `1 = 1`. `∏(1 − α_iβ_j/q) = q^(−4)·q²·Res`, `Res = ∏ g(α_i) = (a − b)²α₁α₂ = q(a − b)²`; left side `(a − b)²/q`; `α = 0 − 1 + 2 = 1`, determinant `−1` | exponent in the denominator |
| 2.4 | `Spec k ⊔ Spec k`, `d = 0`, `n = 1`; `ℙ¹` | `H¹(Y, ℤ/p) = (ℤ/p)²`, pairing `a₁b₁ + a₂b₂` perfect; `F(h) = p·h`, multiplicity `1 = ρ(ℙ¹)` | trace must sum components |
| 4.2 | `A = 0`; a class split by degree `m` | `Ш = 0`; killed by `m` | no change; needs line: C04 |
| 4.3 | constant `E₀` over `𝔽_q(t)`; split multiplicative place | `L = Z(ℙ¹, αT)Z(ℙ¹, ᾱT)`; `(1 − α/q)(1 − ᾱ/q) = N₀/q`; `L(A, 1) = q/N₀²`; `q = 2`, `a = 1`: `1/2`. `P_v = 1 − T`, and `q_v·P_v(1/q_v) = q_v − 1 = #𝔾_m(κ(v))` | geometric Frobenius on `H¹` invariants; (b) `Σ q_v^(1/2 − Re s)` converges for `Re s > 3/2` |
| 4.4 | elliptic curve; rank `0` | `⟨P, φ(P)⟩ = (log q)·2ĥ(P)`; if `⟨P, Q⟩ = 0` for all `Q` then `ĥ(P) = 0`, `P` torsion; empty determinant `1` | `(s − 1)^r` against `(1 − q^(1−s))^r` differs by `(log q)^r` |
| 4.5, 5.3 | constant `E₀`, `U = ℙ¹`, `𝔸¹`, `𝔾_m`; `tω₀` | `χ = 1`; `vol = q`; `vol = (N₀/q)/q^(−1) = N₀ = 1·q·(N₀/q)`; `tω₀` on `𝔸¹`: `qN₀` (for `q = 2`: `4` against `2`); `𝔾_m`: `N₀²/q` both ways | the generating condition on `ω` is needed and stated |
| 5.2 | `g = 1`; kernel of `i_*` | `Γ = A^∨`, `J = A`; invariants of `J(K^s)/A(K^s)` sit between a finite group and a subgroup of `B′(K)` | finitely generated and torsion, hence finite |
| 6.1 | two points; three points, flattening at `x` | `a = ‖x − y‖`; wire values `2, 2, 1`, so `a, a, 0`; `log₂F ≤ 1` gives `a ≥ diam S` | `(P′)_p` is a condition on `F` |
| 6.3 | `m = 0`; `a = b`; `π = 0` | one packet `(1, z)`, `1 ≤ 2^(εn)`; `π(1) = 2π(1) = 0`; `0 ≠ ‖a − b‖` | wire law carries the content |
| 7.1, 7.2 | `diag(π₅, π₆)` to `I₂ ⊗ π₈`; `n = 27`, `H = {0, 9, 18}` | rank `3 + 2 = 5` in dimension `32`; `27 − 3 = 24` charged values, `ξ = 9` neither | no change |
| 8.4 | `n = 25`, `β` of order `5`; `n = 5`, `P = 4` | kernel of order `5 = 1/c` for `c = 1/5`; `P⁻¹ = 4`, pushforward charge `4a`, pullback `4·4a = a` | `a/P` and "pullback multiplies by `P`" agree |
| 8.5, 9.1 | `q = 4`, `A = C = 1`, `t = 16` | `R = 2⁵²`, `qAR = 2⁵⁴ ≤ t¹⁴ = 2⁵⁶`; `s = 2⁸`, `Cs/R = 2^(−44) ≤ 2^(−40)`; workspace `O(R¹⁰)`, `log = O(log t)` | thresholds as stated |
| 10.1 | `O(1)` on `ℙ¹`; `ℓ⁰` | `g_(∞η) = x₀/x₁`, order `1` at `∞`, degree `log q`; reversed reading gives `−log q`. `F₀ = 0` | direction of `g_ij` as in the file ("frame j divided by frame i") |
| 10.2 | zero transition maps; identity pullback | limit `0`, excluded by `transition`; `pullZ(id) = id` by the limit law | packages pinned |
| 10.3 | `∅`, a point, `ℙ¹`, `ℓ = p` | `0 = 0`; `0 = 0`; `ℤ_ℓ = ℤ_ℓ`; `ℓ ≠ 0` in `k` excludes `ℓ = p` | filed hypotheses: C03 |
| 10.4, 10.5, 10.8 | `A = Spec K`; `(num, den) = (0, 1)`; infinite `Ш` | `1/(1·1)·q⁰·1 = 1`, order `0`; `L = 0` against Euler product `1`; `Nat.card = 0` gives `c = 0`, excluded | junk values excluded |
| 10.7 | quantifiers of (a), (b) | (a): some prime, the characteristic allowed; (b): a prime `≠ char K`; (b) then (a) leaves `P`, `T`, completions and `R` as chosen in (a) | agrees with the two classes read |
| Additions | `g = 1`; `E₁ × E₂`; degree `0`; separably closed field | biduality; `h⁰ = Γ²/2 ≥ 5`, so `Γ² ≥ 10`, genus `1 + Γ²/2 ≥ 6`; global sections; vanishing in positive degrees | both units are stated in their suppliers' generality |

**Supplier citations of the changed sections, and of the sampled sections that cite suppliers.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | EtaleCohomologyFoundations §G.2 | yes, main | yes | separated finite type over a qcqs base; dense replacement |
| 3.2 | EtaleCohomologyFoundations §0.8 | yes, main | yes | "Algebraic finite traces": composite with the unit is the rank; norm description on Kummer classes for `n` invertible |
| 3.2 | EtaleCohomologyFoundations §F.6 | yes, main | yes, for smooth pairs | see C02 |
| 3.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | topological invariance |
| 3.2 | SchemeAndStackFoundations §0.9 | yes, main | yes | limits and spreading out |
| 3.2 | SchemeAndStackFoundations §3.5 | yes, main | yes | `lineBundleNorm_pullback`: `Norm(π^*N) = N^(⊗d)` |
| 3.2 | SchemeAndStackFoundations §4.12 | yes, main | yes | `generic_flatness`, integral base |
| 3.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | `regularLocus_eq_smoothLocus` over a perfect field |
| 3.2 | SchemeAndStackFoundations §4.16 | yes, main | yes | finite over a nonempty open |
| 3.2 | SchemeAndStackFoundations §4.19 | yes, main | yes | regular projective source; for proper `X₀` the source is itself proper |
| 3.2 | DeligneWeightsAndPurity §§7.12, 8.3, 9.6 | yes, main | yes | §7.12 (ii): smooth, weights `≥ n + i` |
| 3.2 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | projective predicate |
| 3.3 | EtaleCohomologyFoundations §§0.9, F.4.2, F.4.4, F.4.6 | yes, main | yes | Kummer class, adic limit, finiteness, continuity |
| 3.3 | SchemeAndStackFoundations §2.11 | yes, main | yes | `0 → Pic/n → H²(μ_n) → Br′[n] → 0` |
| 3.3 | SchemeAndStackFoundations §2.15 | yes, main | yes | `hochschildSerre_galois_covering`, `etale_galois_comparison` |
| 3.3 | DeligneWeightsAndPurity §7.15 | yes, main | yes | (ii): proper and smooth, Weil numbers of weight `i` |
| 1.2, 1.3 | MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2 | yes, main | yes | |
| 1.4 | FunctionFieldArithmetic §0.2; EtaleCohomologyFoundations §0.11 | yes, main | yes | a divisor, not a point, of degree one |
| 4.4 | HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10, 1.11 | yes, main | yes | |
| 5.2 | JacobianChallenge §E.8 | the design's own addition; Layer E on main ends at §E.7 | yes, as written in the contract | cited by layer and title on the needs line |
| 10.2 | SchemeAndStackFoundations §2.26 | the design's own addition; Layer 2 on main ends at §2.25 | yes, as written in the contract | C01 |
| 6.3 | ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.1–1.3 | open pull requests that add these roadmaps, both earlier in the merge order | resolved by the section check | not re-read line by line this round |

**Pinned declarations opened** (file relative to the library root): `ContinuousCohomology.tateShafarevich` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`); `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` (`Mathlib/LinearAlgebra/Dual/Lemmas.lean`); `AlgebraicGeometry.Scheme.ord` (`Mathlib/AlgebraicGeometry/OrderOfVanishing/Basic.lean`); `AlgebraicGeometry.Scheme.smallEtaleTopology` (`Mathlib/AlgebraicGeometry/Sites/Etale.lean`); `CategoryTheory.Sheaf.H` (`Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`); `meromorphicOrderAt` (`Mathlib/Analysis/Meromorphic/Order.lean`); `CategoryTheory.sheafCompose` (`Mathlib/CategoryTheory/Sites/Whiskering.lean`); `CategoryTheory.IsGrothendieckAbelian` (`Mathlib/CategoryTheory/Abelian/GrothendieckCategory/Basic.lean`); the additive form of `CommGrpCat.uliftFunctor` (`Mathlib/Algebra/Category/Grp/Basic.lean`); `TauCeti.AlgebraicGeometry.LineBundleClass` (`TauCeti/AlgebraicGeometry/LineBundle/Class.lean`); `TauCeti.AlgebraicGeometry.AbelianVariety` (`TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`); `TauCeti.IsFunctionField` (`TauCeti/FieldTheory/FunctionField/Basic.lean`); `TauCeti.Place` (`TauCeti/FieldTheory/Place/Basic.lean`); `TauCeti.Place.Completion` (`TauCeti/FieldTheory/FunctionField/Place/Completion/Basic.lean`); `TauCeti.CoordTensor` and `TauCeti.CoordTensor.restrictLE` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`); `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`); `TauCeti.subsingleton_brauerGroup_of_finite` (`TauCeti/Algebra/BrauerGroup/Trivial.lean`); `AlgebraicGeometry.Scheme.IdealSheafData.blowup` and `blowupToBase` (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`). All exist at the pins.

**Principles.** No route-specific shortcut was found: statements are in every dimension and every characteristic where the sources allow (§2.2, §2.3 in characteristic two through MIL88). No roadmap is re-planned: MotivesAndAlgebraicCycles §7.2 keeps its predicate and its targets, and the Scope section says which arrows this design proves in other forms. Supply is one-directional (checks below). No algorithm, no `Suggested.lean` at this stage, hence no sorried data and no `set_option`. The design has no gap token and no "must provide" line; its two supplier statements are written out in the contracts as additions at the ends of Layer 2 of SchemeAndStackFoundations and Layer E of JacobianChallenge, with needs lines inside their suppliers and no record line.

**Duplication.** Searched by object in the pinned libraries and across the roadmaps on main and the open heads: Mathlib has the Tate–Shafarevich kernel for a family of fields and it is cited, not restated; Tau Ceti's Brauer group of a finite field is cited in a Check; the BSD predicate over a global function field for all abelian varieties has no other owner (HeightsRationalPointsAndObstructions §1.3 and SelmerIwasawaCohomology are over number fields; the open roadmap on finiteness of Tate–Shafarevich groups is over number fields). No second copy of this roadmap is on main. No id this design cites is dropped by an open pull request, and no other open pull request changes this roadmap.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, TwistedBundlesAndHermitianPencilsPartII, ArithmeticTensorPricesPartII, RankGapsOnThickCrosses and TateShafarevichFiniteness (open), ArithmeticTensorPrices, LefschetzPencilsAndVanishingCycles and MordellLawrenceVenkateshPartII (main); the predicate `(C_ℚ)` and SurfaceTate(p): this roadmap, cited as such by TwistedBundlesAndHermitianPencils; the Tate predicate: MotivesAndAlgebraicCycles §7.2; geometric prices: ArithmeticTensorPrices; dual-test prices: ArithmeticTensorPricesPartII; a proof of `(P′)_p`: PlanarPricesInPositiveCharacteristic, not asserted here; the adic Kummer tower: the addition of TwistedBundlesAndHermitianPencils to SchemeAndStackFoundations, used here only inside routes; nothing owned twice.

**Supplier order.** The dependency check:

```text
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 312 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. Every section has a needs line; I read each, and apart from C04 found no route input missing from it. None of the roadmaps that may never be cited as suppliers is cited.

**Completeness and form.** Every theorem has its hypotheses and a locator or a route from cited sections; every layer ends with its dependencies; the Checks recomputed above are true and each separates the stated object from a named wrong variant. The layers are the roadmap's own: classical consequences first, named inputs after, package comparisons last. No process words, pull-request numbers, dates of work, line locators or machine paths in the README, the plan or the manifest; mathematics is in Unicode with code spans. The manifest records all fifteen cited works, KT03 as uncertified and GAB83 as waived; it was not changed this round (the one file fetched belongs to the existing entry OAI26lib).

**Headline theorems.** From the Summary: divisors and one-cycles given SurfaceTate(p) (§§3.3, 3.4); one surface (§§2.1–2.3); Birch and Swinnerton-Dyer given SurfaceTate(p) (§5.4); SurfaceTate(p) given `(P′)_p` and J6–J8 (§9.1); and the two statement-file forms with the formal route (§§10.3, 10.5, 10.8). There is no `Suggested.lean` at the design stage, so no headline is judged for statability, and no padding probe was run. Elaboration: not available (this lane does not elaborate).

Downstream use: the divisor headline in statement-file form (§10.3; the filed headline (A)), 6 clauses: finite field, smooth projective, Krull dimension at most two → Conventions, §10.1 (projectivity); Picard and Kummer packages exist → §10.2 (b) with the universe comparison; `cycleQ`, `cycleZ` are the Kummer classes of §1.1 → §10.2 (b); Frobenius-fixed part → §1.1, Conventions; rational equality → §1.4 (dimension ≤ 1), SurfaceTate(p) (dimension 2; from §§6.2, 9.1 under the filed hypotheses), §1.3 (a); integral equality → §1.2 (c) with MotivesAndAlgebraicCycles §7.2.

Downstream use: function-field BSD (§5.4, and §§10.5, 10.8; the filed headline (B)), 9 clauses: base curve, all places → Conventions, §10.4; abelian variety and dual → §4.1, JacobianChallenge §§E.3–E.4; `Ш` finite → §§4.2, 5.1, 5.2 with the addition JacobianChallenge §E.8; finite generation and torsion → §4.4 (a); pairing and regulator → §4.4 (b)–(d); Néron model, `c_v`, `Lie` → NeronModelsAndSemistableAbelianVarieties §§1.9, 1.11, 2.2, §4.5; local polynomials and continuation → §4.3; order and leading coefficient → §§5.3, 5.4; on the formal route the same given `(P_L)`, (R) and §10.7 (a), (b) → §10.8.

Downstream use: the one-surface consequence (§§2.1–2.3), 5 clauses: smooth projective over `𝔽_q`, divisor statement at one `ℓ` → §1.2; Picard number and pole → §2.1 with WeilConjectures §§1.4, 3.2; `H²(Y, 𝔾_m)` finite → §2.2 with §2.4; discriminant, torsion → §2.3 with SchemeAndStackFoundations §5.10 and AlgebraicModuliForArithmeticGeometryPartII §2.12; exponent `α(Y)` → §2.3 with MIL88 Remark 6.5.

**Filed text** (board issue 40539).

| Filed section | Where in the design | Disposition |
| --- | --- | --- |
| 1 | §10.1 | reworded; (a)–(f) and the Check carried; transition direction as in the file |
| 2 | §10.2 | reworded; (a) existence, (b) pinning carried as a target |
| 3 | §10.4 | reworded; (a)–(f), the remark and the Check carried |
| 4 | §§6.1–6.3 | reworded; (a)–(c) in §§6.1–6.2 with ArithmeticTensorPrices cited, (d) in §6.3 ("supplies" reads "covers"); statuses of `(P′)_p`, `(P_L)` as named inputs kept |
| 5 | §10.6 | reworded; (R) a named input, (R) ⇒ (R₀) with its outline; the side remark on another roadmap's hypothesis is not repeated |
| 6 | §§7.1–7.3 | reworded; J6 given `(P′)_p`, a named input |
| 7 | §§8.1–8.4 | reworded; J7 a named input, with the threefold resolution its manuscript proof cites |
| 8 | §8.5 | reworded; J8 a named input |
| 9 | §§1.3, 1.4, 9.1; (★) in §10.2 (b) | reworded and moved; (★) cited: SchemeAndStackFoundations §2.26, the design's addition |
| 10 | §1.2 | reworded; cited: MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2, stated in every dimension, of which the filed dimension ≤ 2 is a case |
| 11 | §10.3, with §§6.2, 9.1 | reworded; stated given SurfaceTate(p), from which the filed form follows by §§6.2 and 9.1 (C03 asks for the sentence) |
| 12 | §10.7 (a), (b) | same; both as transcriptions, given (R) and given `(P_L)` and (R); (c) is beyond the filed text |
| 13 | §10.8 | same hypotheses and conclusion |
| 14 | (a) §§3.2 (b), 3.3 (a), (b); (b) §§2.1, 9.1; (c) §§3.4, 3.3 (c), 2.2, 2.3; (d) §§2.2, 5.1–5.4 | reworded; (a) is now carried at its filed generality, smooth proper, rationally and integrally |

Filed text: 14 sections compared; departures: none

## Beyond the filed text

The classical proofs behind §14 of the filed text (Layers 2, 3 and 5 with their routes and Checks, §3.5 with its two repairs of the published proof, §2.4), the native function-field objects of Layer 4, the comparison §10.4 with Layer 4, the headline §10.5 given SurfaceTate(p), §10.7 (c), and the two supplier additions. Each was reviewed as mathematics above.

## Not verifiable

- KT03 is recorded as uncertified and GAB83 as waived; neither text was opened, and §5.3 (a) and the Gabber clause of §2.2 rest on their locators and on GS20's account (GS20 Conjecture 2.2 was read).
- MIL88 Proposition 6.4: the displayed formula is not in the text extraction; its hypotheses and Remarks 6.5, 6.7 were not re-read this round. The exponent and sign of §2.3 were checked on `ℙ²` and `E × E′` instead.
- MOR19, pp. 8–9 (the proof of Corollary 1.5) was not re-opened this round; §3.5 was not changed by the last repair, and its Checks (the four-point pencil of conics, the theta divisor) were recomputed in the earlier rounds.
- The formal library was read as text; nothing was built. The files named in the locators of §§6.3 and 10.6 other than SpectralPrices/Spec.lean were not re-read this round.
- No Lean signature exists at the design stage. Elaboration: not available (this lane does not elaborate).

Automatic checks set aside as false positives: the three names `Comparator.tate_divisors_surface`, `Comparator.tate_divisors_surface_integral` and `Comparator.birch_swinnerton_dyer` reported as found nowhere are locators into OAI26CC, which the References say; JacobianChallenge §E.8 reported as absent on main is the design's own addition, written out in the contract.

## Source issues

- **Gap** in KAH23 at Théorème 1, proof, printed p. 7: the source takes an alteration with smooth projective source over any finitely generated field; it should pass to a finite purely inseparable extension first, de Jong's theorem giving only a regular source otherwise; affects the proof.
- **Gap** in MIL86 at Proposition 1.15, proof, printed p. 310: the source deduces the short exact sequences from degeneration alone; it should also treat the other graded pieces, where `1 − p^(j)F` is bijective; affects the proof; corrected in print at MIL88 §8, printed p. 100.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6f6dd7cbdf87e880de2b3def908c9ebac3442142", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~9", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
