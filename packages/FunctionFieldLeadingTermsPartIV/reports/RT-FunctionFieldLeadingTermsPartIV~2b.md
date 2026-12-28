<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48558#issuecomment-8160824103 -->
Red team round 2 pass b (claude) of 6be0509

Verdict: accepted

**Source independence:** 7 passages compared with 3 sources (MilneADT, OAI26TCD, one file of OAI26lib), none shared beyond standard names and statements of a dozen words; largest share OAI26lib, 24 of 33 locator mentions; contents compared with OAI26lib through the file names the README cites (a code library with no table of contents; one of its files is held, its folder listing was not read): independent as far as it could be tested, the sections do not map one to one onto its files (Layer 2: three sections from five files; Layer 3: four sections from eight), and the order is the one the needs lines force (2.3 and 2.5 need 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs 2.3–2.5, 4.16 and 4.17; 5.12 needs 4.10).

**Research link:** The headline targets are the route, in the formal library OAI26lib, of the theorem of Kato and Trihan (2003) that one finite primary part of Ш gives the Birch–Swinnerton-Dyer formula over global function fields, stated by OpenAI (2026, Theorem 1.2) for all abelian varieties; README Summary, 1.2 and OAI26TCD §§1, 13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), which carries every headline. Field: arithmetic geometry. Refereed context: Kato–Trihan, Invent. Math. 153 (2003), venue not verified from the text; Milne, Arithmetic Duality Theorems, BookSurge 2006, read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Every remark of the two round-1 passes is repaired at this head, or settled by a
reason that I checked and that holds; no repair introduced an error. The full pass was run again on
the README (1614 lines), on `Suggested.lean` (19 declarations, 7 of them new in the repair) and on the
two supplier units. No stated result, Check, route or docstring was found false; every supplier
section cited on a needs line exists and states what is used. Accepted; one small correction and five
format notes, none blocking.

Source independence: 7 passages compared with 3 sources (MilneADT, OAI26TCD, one file of OAI26lib), none shared beyond standard names and statements of a dozen words; largest share OAI26lib, 24 of 33 locator mentions; contents compared with OAI26lib through the file names the README cites (a code library with no table of contents; one of its files is held, its folder listing was not read): independent as far as it could be tested, the sections do not map one to one onto its files (Layer 2: three sections from five files; Layer 3: four sections from eight), and the order is the one the needs lines force (2.3 and 2.5 need 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs 2.3–2.5, 4.16 and 4.17; 5.12 needs 4.10).

Research link: The headline targets are the route, in the formal library OAI26lib, of the theorem of Kato and Trihan (2003) that one finite primary part of Ш gives the Birch–Swinnerton-Dyer formula over global function fields, stated by OpenAI (2026, Theorem 1.2) for all abelian varieties; README Summary, 1.2 and OAI26TCD §§1, 13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), which carries every headline. Field: arithmetic geometry. Refereed context: Kato–Trihan, Invent. Math. 153 (2003), venue not verified from the text; Milne, Arithmetic Duality Theorems, BookSurge 2006, read.

## The remarks of round 1, one by one

**Pass a, F01, and pass b, F02 (supplier sections on needs lines in a parenthesised form): repaired
for the three roadmaps, and the remainder is forced.** The needs lines now read, for example,
"NeronModelsAndHeightsPartII §§1.1 and 1.6; FunctionFieldLeadingTerms §§1.1 and 1.26;
AbelianDualityAndLifting §1.1" (2.3, lines 434–436) and "AbelianDualityAndLifting §1.1 (clauses (a1),
(a2) and (b))" (1.1, line 288); the Conventions bullet "Citations" is gone. I counted 17 needs lines
and found no parenthesised form of these three roadmaps on any of them. The section check now reads
all three at their open heads (output below) and reports nothing. What remains in the old form is the
pair of sections this package itself adds: "DeligneWeightsAndPurity Layer DWP.4 (its section §4.8, …)"
(3.8, line 758) and "SchemeAndStackFoundations Layer 2 (… its section §2.27, …)" (5.12, lines
1217–1219). The repair's reason is that the section check, run against a tree in which the units are
not yet applied, reports the signed form as unresolved; that is what the check does with any id the
supplier on main lacks, and both ids are absent from main (the last units there are §4.7 and §2.26),
so the reason holds. The edge to each supplier is kept through the layer, and the Dependencies
paragraphs (lines 851 and 1367) carry the signed ids. See N01.

**Pass b, F01 (the sign over the torus and the incomplete Euler product are statable): repaired.**
`Suggested.lean` now states `incomplete_euler_product` (lines 181–199) and `sign_on_torus` (lines
270–279), with `pointOver`, `IsFittedToCounts`, `IsHProjective`, `ResolutionByProjectiveModifications`
and `torus`; the docstring's list of what is not statable no longer names the Frobenius polynomial
(lines 48–61). I compared the four restated bodies with their owners: `IsFittedToCounts` and `pointOver`
with the Lean file of NeronModelsAndHeightsPartII at its open head (same bodies; `[CommRing k]` where
the owner has `[Field k]`, which the docstring says), `IsHProjective` and
`ResolutionByProjectiveModifications` with the Lean file of ResolutionInPositiveCharacteristic on main
(same bodies, token for token). Both new theorems were instantiated (table below) and are true as
typed and at the README's generality. No new error: the hypotheses on the fitted polynomials can be
met (NeronModelsAndHeightsPartII §1.6) and determine the polynomial, so neither statement is vacuous
nor wider than 2.3 (d) and 3.9 (c). I checked the uniqueness that this rests on independently of §1.6:
for a monic `P` with roots of absolute value below `1`, the numbers `∏(1 − αⁿ)`, `n ≥ 1`, are the power
sums of the signed measure `Σ_S (−1)^|S| δ_(α_S)` over the subsets `S` of the roots; on the circle of
largest radius below `1` only the singletons contribute, with one sign, so the roots of largest
absolute value are determined, and one divides them out and repeats.

**Pass a, C01 (5.15 labelled T1): repaired.** "Route (T1 given 5.12; T2 through its clauses (c), (d)
and (h))" (line 1320).

**Pass a, C02 (the `k`-action in 1.1 (d)): repaired.** "Mathlib's `Sheaf.H` of the underlying abelian
sheaf, a `k`-vector space with `k` acting through the endomorphisms of `M` by functoriality" (lines
218–219). The pinned declaration is an `abbrev` into `Type u` with no module instance, as the sentence
now allows.

**Pass a, C03 (countability): repaired.** 2.5 (d) reads "`V` a set with a degree" (line 536), the
Analysis bullet "over an index set" (line 122), and neither Lean theorem carries `[Countable V]`. The
route of 2.5 (b), (c) uses only that a `HasProd` in `ℂ` has one limit; instance `V` uncountable with
every `P_v = 1`: the germ is `(1, 1)`, the contraction is `(1, 1)`, every factor is `1 ≠ 0`.

**Pass a, C04, and pass b, C04 ("Addition 8"): repaired.** 5.12 (h) cites "AbelianDualityAndLifting
§1.1, clause (g)" (line 1168) and the label occurs nowhere in the README.

**Pass a, C05, and pass b, C03 (Part III and TransferToTheTorus): settled.** The text now says
"which TransferToTheTorus plans" (line 1281) and "TransferToTheTorus plans the reduction" (line 1385).
The section number and the count are kept; the repair's reason is that Part III's design has them. I
opened that design on the board: it has a heading "3.10 The input over the torus" and the sentence
"Assume the following twelve classes", so the reason holds. See C01 for what that design says of the
home of `KT(f)`.

**Pass b, C01 (Néron models and abelian schemes said to be missing): repaired.** The Acceptance-test
bullet names only "the local polynomials of an abelian variety at the places of a base" (lines
182–184), and the docstring names `TauCeti.AlgebraicGeometry.AbelianScheme` and
`TauCeti.AlgebraicGeometry.Neron.NeronModel` as present (both exist at the pin).

**Pass b, C02 (the weight sentence in the Status of 3.8): repaired.** "the weight statement that
TwistedBundlesAndHermitianPencils §5.1 uses (DeligneWeightsAndPurity §§0.12 and 1.7, purity of `H¹` of
a curve; DeligneWeightsAndPurity §4.3 is the statement for every smooth projective variety)" (lines
753–756); §5.1 on main cites those two sections.

**Pass b, C05 (two sections cited in words): settled.** 5.12 (d) names "the section of
HeightsRationalPointsAndObstructions Layer 1 on the Néron–Tate pairing over a global function field by
Néron models" (lines 1133–1135), with no adding roadmap; the Godement section is named by its title.
At the open head of RankGapsOnThickCrosses that title is the heading of SchemeAndStackFoundations
§2.28, and the id is contested (N05), so a citation by title is the one that survives the merge.

**Pass a, N02; pass a, N03; pass b, N03: repaired.** No "adds to" wording is left; the only README
line over 130 characters is the title; the header imports the six modules the file uses.

**Pass a, N01, and pass b, N01 (the id 2.27): unchanged, as it must be.** See N05.

**Pass b, N02 (the needs line of the unit for DeligneWeightsAndPurity in plain text): disputed by the
repair, not raised again.** It is form, and the unit's content is right.

## C01 — The entry on Part III in the Downstream consumers names 4.16 and 4.17 as the home of `KT(f)` and of the torus class, and Part III's design names TransferToTheTorus

A reader who follows the entry "FunctionFieldLeadingTermsPartIII derives the torus class of 4.17 (a),
with `KT(f)` of 4.16 (b), from twelve classes (its §3.10)" (lines 1384–1385) to Part III's design on
the board finds the same two objects taken from "TransferToTheTorus §1.4" and "TransferToTheTorus
§1.5", a roadmap that has a filed target and no text. The statements agree (I compared the design's
3.10 with 4.16 (b) and 4.17 (a): same hypotheses, same conclusion), so nothing here is false; but the
object has two named homes. This roadmap is in the merge order and neither of the other two is, so
4.16 and 4.17 are the earliest statement and the later texts should cite them. Nothing need change in
this README; would add half a sentence to the entry saying that 4.16 and 4.17 are where the family
states the two notions, so that the later parts are pointed at them.

## N01 — On the needs lines of 3.8 and 5.12 the two added sections are still cited through their layer

Lines 758 and 1217–1219. Once the units are in their suppliers, write
`DeligneWeightsAndPurity §§4.3 and 4.8` and `SchemeAndStackFoundations §2.27` (or the ids the units
then carry), as the Dependencies paragraphs already do.

## N02 — Twenty-five lines of `Suggested.lean` are longer than 100 characters

Lines 19, 20, 37, 39, 41, 44, 54–56, 76, 99, 101, 127, 128, 152, 172, 175, 227, 247, 248, 259,
266–269 (up to 107 characters); all but line 259 are docstring lines. The owner's file that two of
the definitions restate keeps to 99.

## N03 — A line of the module docstring begins with the word `theorem`

Line 58, "theorem unstated for the same reason).": a reader of the file by lines (and any tool that
lists declarations) takes it for a declaration named `unstated`, and counts 20 declarations where
there are 19. Re-wrap the sentence so that the line begins with another word.

## N04 — The needs line of 5.14 holds a remark

"*Needs:* nothing beyond the libraries; this section states no result." (line 1310). Would write
"*Needs:* none." and keep the remark in the sentence before it, which already says it.

## N05 — The id 2.27 of SchemeAndStackFoundations is added by several open pull requests and board packages

Three open heads (those of RankGapsOnThickCrosses, DivisorClassesOnSurfacesOverFiniteFieldsPartIII and
one more) each define a §2.27 there, with other subjects: the second to merge renumbers its addition
and its citations.

## Declarations of `Suggested.lean`

The file has no `variable` and no `include`; one `universe u`; one `section Projectivity` with a local
instance attribute, as in the owner's file. Every binder below is in the declaration's own signature
(I compared each elaborated type with the source text).

| declaration | README | binders and instances | instance computed | result |
|---|---|---|---|---|
| `ghost` | Conventions (FunctionFieldLeadingTerms §1.1 (a)) | `{K} [Field K] (num den : K[X]) (n : ℕ) : K` | `(1, 1 − aX)`: `S = Σ a^j X^j`, `X·S′/S = Σ_(n≥1) a^n X^n`, so `a^n`, and `0` at `n = 0`; `(1 − aX, 1)`: `−a^n` | sign as the owner's Check |
| `IsLead` | Conventions (its §1.3 (a)) | `{K} [Field K] (num den) (r : ℤ) (a : K)` | `(1 − X², 1)`: `m = 1`, `P = 1 + X`, lead `(1, 2)`; `(1 − 2X, 1)`: `(0, −1)`; `(m, n)` unique since `P(1) ≠ 0` | the owner's definition |
| `pointOver` | Acceptance test (NeronModelsAndHeightsPartII §1.1 (a)) | `{k R : Type u} [CommRing k] [CommRing R] (i : k →+* R)` | `Over.mk (Spec.map i)`; morphisms from it to `G` are the `k`-points of `G` over `i` | owner's body |
| `IsFittedToCounts` | Acceptance test | `(k : Type u) [CommRing k] (G) (d : ℕ) (P : ℚ[X])` | `E/𝔽₂`, `a = 1`: `P = X² − X/2 + 1/2`, `abs(α)² = 1/2`, `P(1) = 1 = 2/2`, `n = 2`: `1 + 3/4 + 1/4 = 2 = 8/4`; arithmetic `X² − X + 2` excluded (`abs² = 2`); `d = 0`: `P = 1` | owner's body; unique when it exists (argument above) |
| `IsHProjective` | Conventions, Groups | `{X Y : Scheme.{u}} (f : X ⟶ Y)` | `n = 0`: `ℙ⁰_Y ≅ Y`, identity passes; `𝔸¹ → Spec k` not proper, fails | owner's body |
| `ResolutionByProjectiveModifications` | 3.9 | `(k : Type u) [Field k]` | `X = ℙ¹`, `U = 𝔸¹`: `Y = X`, `f = id` | owner's body |
| `torus` | Conventions | `(p : ℕ) : Scheme.{0}` | `p = 2`: `Hom(𝔽₂[T, T⁻¹], 𝔽₄) = 𝔽₄^×`, 3 points; over `𝔽₂`, 1 | `#𝕋_p(𝔽_(p^n)) = p^n − 1` |
| `shiftValue` | 1.1 (a) | `(q : ℝ) (P : ℚ[X]) (s : ℂ)` | `q = p^e`: `exp((1 − s)·e·log p) = z(s)^e` | agrees |
| `lValue` | 1.1 (a) | `(q) (num den) (s)` | zero denominator gives `0` (Lean division) | agrees |
| `Continuation` | 1.1 (b) | `{V} (q : ℝ) (qv : V → ℝ) (P) (num den)` | every `P_v = 1`: `(1, 1)` passes; `(0, 1)` fails `L(s) ≠ 0` | agrees with DivisorClassesOnSurfacesOverFiniteFields §10.4 |
| `Leading` | 1.1 (c) | `(L : ℂ → ℂ) (r : ℕ) (a : ℂ)` | `L = s − 1`: `(1, 1)` holds, `(0, a)` fails (`limit 0`, `a ≠ 0`) | agrees |
| `Germ` | 2.5 | `{V} (deg : V → ℕ) (P) (num den)` | `V = ∅`: product `1`, forces `num(z) = den(z)` near `0` | agrees |
| `incomplete_euler_product` | 2.3 (d) | `{k : Type} [Field k] [Finite k] (p) [Fact p.Prime] [CharP k p]`, `π` with `[SmoothOfRelativeDimension 1 π] [IsProjective π] [GeometricallyConnected π]`, `j` with `[IsOpenImmersion j] [Nonempty U]`, `A`, `hA`, `d`, `[SmoothOfRelativeDimension d A.toOver.hom]`, `P`, `hP`, `Q`, `hQ`, `num`, `den`, `hL` | `A = U`, `d = 0`: all `P = 1`, `gh_n = 0`, product `1 = L`. `E × 𝕋_p`: factor at a place of degree `e` is `((1 − (z/α)^e)(1 − (z/β)^e))⁻¹`, product `Z(𝕋_p, z/α)·Z(𝕋_p, z/β) = (1 − (a/p)z + z²/p)/(1 − az + pz²)`, and `gh_n` of that pair is `(p^n − 1)a_n/p^n`, the trace sum. `k = 𝔽₄`: `Nat.log 2 4 = 2 = deg v`; no point over `𝔽_(2^n)`, `n` odd, so `gh_n = 0`. `U = X` allowed | true as typed; the reverse is needed (`P_v(0) = p^(−e) ≠ 1`) |
| `lead_pos_of_bounded_ghost_add` | 2.4 (e) | all explicit; `{r : ℤ} {a : ℚ}` | `F = (1 − 2X, 1)`, `G = (1, 1 − 2X)`: sum `0`, `G(1) = −1`, lead `−1` (hypothesis fails); `F = (1 − X, 1)`, `G = 1`: sum `−1`, lead `(1, 1)` | true; `G(1) > 0` needed |
| `continuation_of_germ` | 2.5 (d), (b) | `{V} (p e) (hp : 1 < p) (he : 0 < e) (deg) (hdeg) (P) (num den) (hnum) (hden) (hgerm)` | `e = 2`, `F = (1, 1 − X²)`: contraction `(1, 1 − X)`, `1/(1 − z²) = F(z)`; uncontracted gives `1/(1 − z⁴)` | true; `1 < p` gives `abs z(s) → 0` |
| `leading_of_germ` | 2.5 (d), (c) | as above, `(N' D') (hcont) (r : ℕ) (a : ℚ) (hlead)` | `e = 2`, `F = (1 − X², 1)`, lead `(1, 2)`: `L′ = 1 − q^(1−s)`, `L′/(s − 1) → log q = 2·log p` | true; `log p`, not `log q` |
| `pointCount` | 3.8 (c) | `{k : Type u} [Field k] {X} (π) (K : Type u) [Field K] [Algebra k K]` | `ℙ¹`, `K = k_n`: `q^n + 1` | `k`-morphisms |
| `two_main_terms` | 3.8 (c) | `{k : Type u} [Field k] [Finite k] {X} (π) (d) [IsProjective π] [SmoothOfRelativeDimension (d + 1) π] [GeometricallyConnected π] (x) (hx)` | `ℙ¹ × ℙ¹`: `(q^n + 1)²/q^n − q^n = 2 + q^(−n) ≤ 3`; a curve: difference `1`; `ℙ¹ ⊔ ℙ¹` (excluded): `q^n + 2`, unbounded | true; connectedness needed |
| `sign_on_torus` | 3.9 (c) | `(p) [Fact p.Prime] (hR) (A) (hA) (d) [SmoothOfRelativeDimension d A.toOver.hom] (Q) (hQ) (num den) (hnum) (hden) (hL) {r : ℤ} {a : ℚ} (hlead)` | `E × 𝕋_p`: `L(1) = ((p + 1 − t)/p)/(p + 1 − t) = 1/p`; `p = 2`, `t = 1`: `1/2`; `A = 𝕋_p`: `num = den`, lead `(0, 1)` | true as typed |

## The adversarial pass: values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 (c), bullets | `r′ > r` | `L/(s − 1)^(r′) = (L/(s − 1)^r)/(s − 1)^(r′−r)`, numerator `→ a ≠ 0`, denominator `→ 0` | no finite limit; uniqueness holds | none |
| 1.1 (g), Check "non-example" | `Ш` infinite; a torsion order `0` | `Nat.card = 0`, formula `0`; division by `0` is `0` | `Leading` with `a ≠ 0` excludes both | none |
| 1.1 Check, constant curve | `p = 2`, `a = 1` | `P_v(q_v^(1−s)) = (1 − α^e p^(−es))(1 − β^e p^(−es))` (from `α^(−e)p^e = β^e`); `den(1) = (1 − 1 + 2)(1 − 1/2 + 1/2) = 2`; `L(1) = 1/2 = p/N₀²` with `N₀ = 2` | holds | none |
| 1.1 (f), Check | `deg B = 2`, `h(x, y) = 2` | `2 log p`; with `log q`: `4 log p` | `log p` pinned | none |
| 1.2 Check `ℓ = p` | DivisorClassesOnSurfacesOverFiniteFields §4.2 | its last bullet: for `A` smooth the Galois `H¹` is étale and fppf `H¹`, "so the `p`-primary part is included" | supported | none |
| 2.3 (a) | `𝔸¹`; `𝔾_m ⊂ 𝔸¹`; a field of another characteristic | `p^n ≤ 1·p^n`; `p^n − (p^n − 1) = 1 ≤ (#k)^0`; no point, `0 ≤ C` | holds | none |
| 2.3 (b) | `T² + T + 1` over `𝔽₂` | `2` maps `𝔽₄ → 𝔽₄`, none to `𝔽₂`, `𝔽₈` | holds | none |
| 2.3 (c), step (iv) | `y² + y = x³` over `𝔽₂`, place of degree `2`, `z = 1/2` | `α² = −2`, `ρ = −1/2` twice: `(1 + 1/8)^(−2) = 64/81`; without the multiplicity `8/9` | multiplicity `deg v` needed | none |
| 2.3 (c), for 3.9 (c) over `k ≠ 𝔽_p` | complement `Z` of `U` in `Y` | `k`-morphisms `≤` all morphisms `≤ C·(#k_n)^d` by the first clause | the crude bound serves both counts | none |
| 2.4 (a)–(d) | `(1, 1 − X)`; `(1 − 2X, 1)`; `(1 + X, 1)`; `(1 − X, 1)` | `gh_n = 1`, `(1 − z)·(1 − z)⁻¹ = 1`; `gh_n = −2^n`, `F(0.9) = −0.8`; `gh_n = (−1)^(n−1)`, lead `(0, 2)`; `gh_n = −1`, lead `(1, 1)` | holds; boundedness needed | none |
| 2.5 (a) | `d = 2`, `Q = 1 + X + X²`; a domain | `Q(z) + Q(−z) = 2(1 + z²)`; `(ζⁿ − 1)·Σ ζ^(in) = ζ^(nd) − 1 = 0` | holds | none |
| 3.6 (a), induction | `n = 0`; `{1/2, 1/2}`; an elliptic curve | `0 ≤ ρ²`; `1/4 ≤ 9/4`; `(q + 1 − a)/q − (1 − a/q) = 1/q ≤ 9/q` | holds | none |
| 3.6 (b) | `E × 𝕋_p` | `(p^n − 1)[(p^n + 1 − a_n)/p^n − 1 + a_n/p^n] = (p^n − 1)/p^n ≤ 9` | holds | none |
| 3.7 (a) | an elliptic curve over `𝔽_p` | arithmetic polynomial `X² − aX + p`, value `p + 1 − a` at `1`; `f^*` on `H¹`: `1/α, 1/β`; `p^n(α^(−n) + β^(−n)) = α^n + β^n`; `gh_n(L) = −(α^n + β^n)` | holds; geometric Frobenius would give size `p^(3n/2)` | none |
| 3.7, surjectivity on `V_ℓ` | a compatible system `(y_n)` | `m·y_n = g(x_n)`, `g` injective gives `ℓ·x_(n+1) = x_n` | lifts level by level | none |
| 3.8 (a) semi | base change of the identity; `X = Spec Ω` | `σ = Frob^(−n)`: fixed points are `X₀(𝔽_(p^n))`, `f^*` the geometric action, alternating trace the count; one point, trace `1` | consistent with arith (opposite `σ`) | none |
| 3.8 (a) arith; DeligneWeightsAndPurity §4.8 | `ℙ¹`; `E₀`; `Spec 𝔽₄` over `𝔽₂`; `ℙ¹ ⊔ ℙ¹` | `1 + 1/q`; `1 − a/p + 1/p`; `0 = #X₀(𝔽₂)`; `2 + 2/q` | holds without connectedness | none |
| 3.8 (b), identity | — | `N/q^(d+1) = 1 − t_1 + Σ_(i≥2) s_i`, times `q`: `N/q^d = q + gh_n(L) + q·Σ_(i≥2) s_i`; `q·abs(t_i) ≤ dim Hⁱ·q^(1−i/2) ≤ dim Hⁱ` | holds, `C` independent of `n` | none |
| 3.9 (b) | `E × 𝕋_p ⊂ E × ℙ¹` | `(q + gh_n F) − (q − 1 − gh_n L) = 1 + gh_n F + gh_n L`; here `−a_n/p^n`, bounded by `2` | bound `C + 3^(2d) + 1` right | none |
| 3.9 (c), per prime | route of (b) | compactification uses (R₀) over `𝔽_p` only; 3.6 (c) and 3.8 (c) take no class | holds for each `p` | none |
| 4.16 (a), (b) | `E × 𝕋_p`; a base over `𝔽_q`, `q = p^f` | `volume = p·(N₀/p)² = N₀²/p`, `lead(f, 1) = 1/p`; `L(z) = L_q(z^f)` has lead `a·f^r`, and the regulator in `log_p`-heights is `f^r` times the one over `k` | the normalisations agree | none |
| 4.10 (e), (f) | `E × 𝕋_p` | `P_v(1) = N₀/p`, `u = (N₀/p)²`, `a/u = p/N₀²`, the formula | holds; forgetting `u` gives `1/p` | none |
| 5.12 (f) | `L′ = 1 − p^(1−s)` | `L′/(s − 1) → log p`; meromorphic order `1` | holds | none |
| 5.12 Check, degrees | `O(1)` on `ℙ¹` over `𝔽₄` | absolute degree `2`, statement-file degree `2 log 2 = log 4` | `log p` pinned | none |
| 5.15 Check | nonsplit `I₅` | `x ↦ −x` on `ℤ/5`: fixed `{0}`, so `c_v = 1`; orbits `{0}, {1, 4}, {2, 3}`: `3` | holds | none |
| Conventions, Frobenius | `𝔾_m` over `𝔽₂` | `f^*` fixes the Kummer class in `H¹(ℚ₃(1))`, so acts by `1/2` on `H¹(ℚ₃)`; `1/4 ≠ 2^(−1)` | the weight sentence needs properness | none |
| SchemeAndStackFoundations §2.27 | one-point space, `0 → ℤ → ℤ → ℤ/2 → 0`; identity; an open immersion | the injection is multiplication by `2`, no retraction (`2m = 1`), extension into `ℚ` is `m ↦ m/2`; projection is the identity; projection is restriction to `U` | the route's non-split step is needed and right | none |

## Supplier citations of the sections

Roadmaps not on main were read at the open head of the pull request that adds each.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (a) places, `deg B` divides `deg v`; (b) completions |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | the sheaf of points, `Ш`, (e) the comparison |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | Check: `Ш = 0` for a constant elliptic curve |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | `Continuation` with the same four clauses; the formula |
| 1.1 | AbelianDualityAndLifting §1.1 | yes | yes | (a1), (a2), (b) |
| 1.1 | NeronModelsAndHeights §2.2 | yes | yes | Néron models, `c_v` with `Nat.card` |
| 1.1 | NeronModelsAndHeights §3.4 | yes | yes | `Lie G`, `χ(G)`, `volume(G, E)` |
| 1.1 | NeronModelsAndHeightsPartII §2.2 | yes | yes | (b) local polynomials |
| 1.1 | NeronModelsAndHeightsPartII §3.3 | yes | yes | heights, witnesses, regulators |
| 1.1 | JacobianChallenge §E.2 | yes, main | yes | projectivity |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | `Ш(A)` |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | the `p`-primary part is included |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (a) `K` infinite, points of the curve; (c) windows |
| 2.3 | NeronModelsAndHeightsPartII §1.1 | yes | yes | (a) fitted polynomials, trace; (b) (i), (v); (d) extension of the field |
| 2.3 | NeronModelsAndHeightsPartII §1.6 | yes | yes | the hypothesis holds |
| 2.3 | FunctionFieldLeadingTerms §1.1 | yes | yes | fractions, ghost components, (c) |
| 2.3 | FunctionFieldLeadingTerms §1.26 | yes | yes | trace sums over `GaloisField p n`, `IsL` |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | abelian schemes |
| 2.3 | WeilConjectures §0.2 | yes, main | yes | an orbit of length `m` gives `m` points when `m` divides `r` |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes, main | yes | point counts of abelian varieties |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes, main | yes | its "Uniform algebraic point counts", the bound `C·q^e` for all varieties of the class |
| 2.4 | FunctionFieldLeadingTerms §1.1 | yes | yes | (b) additivity, ring maps |
| 2.4 | FunctionFieldLeadingTerms §1.3 | yes | yes | (a) products of leads, `a ≠ 0` |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | continuations; the Check on `(0, 1)` |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | divisibility of degrees |
| 2.5 | FunctionFieldLeadingTerms §1.1 | yes | yes | values |
| 2.5 | FunctionFieldLeadingTerms §1.3 | yes | yes | leads |
| 3.6 | NeronModelsAndHeightsPartII §1.1 | yes | yes | (b) count as `∏(1 − α)`, bound on roots |
| 3.6 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 3.6 | NeronModelsAndHeights §1.1 | yes | yes | (b) the torus |
| 3.6 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | (b): injective, equivariant, `n·L` in the image for torsion `L`; a rational point is assumed there and here |
| 3.7 | NeronModelsAndHeightsPartII §1.1 | yes | yes | (d): for `σ(x) = x^q` the arithmetic polynomial is the characteristic polynomial, value `#G(k)` at `1` |
| 3.7 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 3.7 | FunctionFieldLeadingTerms §1.1 | yes | yes | |
| 3.7 | FunctionFieldLeadingTerms §1.2 | yes | yes | `gh_n(Det(A)) = −tr(A^n)` |
| 3.7 | SchemeAndStackFoundations §2.1 | yes, main | yes | pullback on `Sheaf.H` |
| 3.7 | SchemeAndStackFoundations §2.11 | yes, main | yes | Kummer sequences |
| 3.7 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness |
| 3.7 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes | finite-dimensional rational cohomology |
| 3.8 | DeligneWeightsAndPurity §4.3 | yes, main | yes | weights of geometric Frobenius, componentwise |
| 3.8 | DeligneWeightsAndPurity Layer DWP.4 (§4.8) | the unit this package adds; §4.7 is the layer's last unit on main | yes | arith for `X₀` of pure dimension `d`; route recomputed |
| 3.8 | EtaleCohomologyFoundations §F.3.0 | yes, main | yes | vanishing above `2 dim X` for torsion sheaves |
| 3.8 | EtaleCohomologyFoundations §F.3 | yes, main | yes | |
| 3.8 | EtaleCohomologyFoundations §F.4.2 | yes, main | yes | `RΓ(X, K_(ℤ_ℓ)) ≅ Rlim RΓ(X, K_n)` |
| 3.8 | EtaleCohomologyFoundations §F.4.5 | yes, main | yes | |
| 3.8 | EtaleCohomologyFoundations §F.10.2 | yes, main | yes | the `q`-power pullback is inverse to the arithmetic one |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §R17.6.3a | yes, main | yes | stated for all separated schemes of finite type, not only curves |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §R17.6.3b | yes, main | yes | contraction: `g^*I_Z ⊂ I_Z^(p^n) ⊂ I_Z²`, so `n = 1`; stalk trace at an isolated fixed point |
| 3.8 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 3.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | |
| 3.8 | FunctionFieldLeadingTerms §1.1 | yes | yes | |
| 3.9 | ResolutionInPositiveCharacteristic §8.1 | yes, main | yes | (R₀)_k with its Lean name |
| 3.9 | ResolutionInPositiveCharacteristic §9.4 | yes, main | yes | (c): H-quasi-projective input, dense open immersion into a smooth projective `Y` |
| 3.9 | FunctionFieldLeadingTerms §1.5 | yes | yes | (b), and "proved in FunctionFieldLeadingTermsPartIV" |
| 3.9 | FunctionFieldLeadingTerms §1.26 | yes | yes | |
| 3.9 | NeronModelsAndHeightsPartII §1.1 | yes | yes | |
| 3.9 | NeronModelsAndHeights §1.1 | yes | yes | |
| 3.9 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2 | yes | yes | windows, ends, `Ш` |
| 4.16 | NeronModelsAndHeights §§2.2, 3.4 | yes | yes | |
| 4.16 | NeronModelsAndHeightsPartII §§3.3, 3.4 | yes | yes | `IsHeight`, `IsRegulator`; (b) the package |
| 4.16 | FunctionFieldLeadingTerms §§1.3, 1.26, 1.27 | yes | yes | leads, `IsL`, families |
| 4.17 | FunctionFieldLeadingTerms §1.27 | yes | yes | (a), the window of the line |
| 4.17 | NeronModelsAndHeights §§1.1, 2.2 | yes | yes | |
| 4.17 | AbelianDualityAndLifting §1.1 | yes | yes | (b) |
| 4.17 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3, 3.4 | yes | yes | 2.2 (c) has the five conclusions used in (f); 3.4 (b) the package |
| 4.10 | NeronModelsAndHeights §§2.2, 3.4 | yes | yes | 2.2 (b) (1) existence, with no hypothesis beyond `B` and `A` |
| 4.10 | AbelianDualityAndLifting §2.4 | yes | yes | existence of the dual |
| 4.10 | FunctionFieldLeadingTerms §§1.3, 1.26, 1.27 | yes | yes | |
| 4.10 | SchemeAndStackFoundations §§2.5, 2.6 | yes, main | yes | vanishing on a Noetherian space; finiteness for proper over a Noetherian ring |
| 4.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 | yes | yes | one prime `ℓ ≠ p`, existence only |
| 4.11 | AbelianDualityAndLifting §1.1 | yes | yes | (a2) |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7, 10.8 | yes | yes | 10.7 has the clauses (1)–(9) as 5.12 names them; 10.8 the conclusion |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2 | yes | yes | |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (d) the comparison with the statement file |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 2.8, 3.3, 3.4, 3.5 | yes | yes | (g) the local setup; (model), (extend), (bound) |
| 5.12 | NeronModelsAndHeights §2.2 | yes | yes | (d) |
| 5.12 | AbelianDualityAndLifting §1.1 | yes | yes | (g) tangent modules |
| 5.12 | SchemeAndStackFoundations Layer 2, the section on Godement cochains on the small étale site | at the open head of RankGapsOnThickCrosses, as §2.28; not on main | yes | the isomorphism of `δ`-functors, identity in degree `0`; the point systems; the projection maps |
| 5.12 | SchemeAndStackFoundations Layer 2 (§2.27) | the unit this package adds; §2.26 is the layer's last unit on main | yes | naturality and connecting maps (Zariski), pullback (both sites) |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | yes | yes | |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3, 10.7 | yes | yes | 10.7 (c) is proved there, without (R) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3, 5.2 | yes | yes | 5.2 (c) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | (a), for infinite fields |
| 5.15 | NeronModelsAndHeightsPartII §§2.2, 3.4, 3.5 | yes | yes | |
| 5.15 | NeronModelsAndHeights §2.2 | yes | yes | |
| DeligneWeightsAndPurity 4.8 | EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2, F.10.2b | yes, main | yes | F.2.2: invariance under extension of separably closed fields, with cup and twist maps; F.5 and F.6: duality and smooth purity, with base change of the trace, adic through its §F.4; F.10.2 and F.10.2b: the `q`-power pullback is inverse to the arithmetic action, finite and adic |
| DeligneWeightsAndPurity 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main | yes | the rational trace formula for separated finite type `X` over a finite field, with compact supports, which for projective `X₀` is the count `#X₀(k)` |

## The dependency check and the section check

```text
depcheck: 166 roadmaps, 1130 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); AbelianDualityAndLifting (#9810 at f3fbafb); NeronModelsAndHeights (#9780 at 5ba7b08); NeronModelsAndHeightsPartII (#9835 at ec8eeec); FunctionFieldLeadingTerms (#9842 at 6edec2e); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 504ac13b2983 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- **Headline theorems.** Seven in the README: the incomplete Euler product (2.3), the continuation
  and the leading term (2.5), positivity after removal of a factor (2.4 (e)), the two main terms
  (3.8), the sign over the torus (3.9), the formula from one primary part (4.10, 4.11, 5.15) and the
  comparison (5.12). The first five are stated in `Suggested.lean` (six theorems); the last two are
  named in the docstring with the carrier that is missing (local polynomials: inertia invariants of
  `ℓ`-adic cohomology with a Galois action). I read `AlgebraicGeometry.Scheme.EllAdicCohomology` at
  the pin: a type with an additive group structure and nothing else, as the docstring says.
- **Padding.** None: the file has no `example`, no boundary-case theorem, and each of its thirteen
  definitions is used by a stated theorem or is the predicate a theorem concludes.
- **Counts.** Declarations read: 19, each against its elaborated type. Sections read: 17, with 67
  lettered clauses and route steps. Checks tested: 46 bullets under 15 Checks labels in the README and
  8 in the two units, each recomputed or reasoned through; none false, none vacuous. Locators verified: 9 (MilneADT
  III 9.6 and 9.7 with the hypotheses before them, printed pp. 297–298, MilneADT lines 10659–10685;
  OAI26TCD Theorem 1.2 and the reference to Kato and Trihan, p. 2, lines 50 and 78; §13.2, p. 63,
  lines 3134–3154; §13.4, p. 70, lines 3467–3468; §13.5, pp. 73–74, lines 3652–3667; OAI26lib,
  LFunctions/BirchSwinnertonDyer.lean, lines 42–243: the thirteen names 4.10 lists, the six classes
  of its statement and the two of 4.11). Sibling citations checked: 89 rows above, and the 37
  section ids of the provenance list of 5.14 resolved to headings at the open heads or in the designs
  on the board (their clause letters were not opened). Library declarations searched at the pins: 34,
  all found under the names the README gives; the basic Mathlib names that the Lean file itself uses
  (`Polynomial.contract`, `finsum`, `GaloisField` and the like) were not searched separately.
- **The supplier units.** DeligneWeightsAndPurity §4.8: the id is the next free one of its layer, the
  heading has the layer's form, nothing on main or at an open head states the arithmetic
  normalisation, and the route is right (`g∘Φ` is the absolute Frobenius; the trace carries `g^*` on
  `H^(2d)` to multiplication by `q^(−d)`; transposition gives `tr(g^* | Hⁱ) = q^(−d)·tr(Φ^* | H^(2d−i))`).
  SchemeAndStackFoundations §2.27: next free id, the form of §2.26, generality that of the supplier;
  §2.5 on main has the comparison isomorphism without naturality, connecting maps or pullback, and
  no roadmap states them; the route's correction of the middle map by two homotopies is right, and
  the pullback statement follows from universality of `Sheaf.H` as a `δ`-functor with the pinned
  `CategoryTheory.Sheaf.H.pullback_δ`.
- **Ownership.** `ghost`, `IsLead`, `pointOver`, `IsFittedToCounts`, `IsHProjective` and
  `ResolutionByProjectiveModifications` restate definitions of FunctionFieldLeadingTerms,
  NeronModelsAndHeightsPartII and ResolutionInPositiveCharacteristic under this roadmap's namespace
  (no fully qualified name is shared), and the README cites each owner. FunctionFieldLeadingTerms
  §4.23 has the formal Euler product over closed points in `ℚ_ℓ⟦T⟧` with its ghost components; 2.3 (c)
  is the convergence in `ℂ`, a different statement, and no second owner. `KT(f)` and the two classes
  of 4.17 are stated here because the roadmap the filed text takes them from is in no list of the
  merge order (C01).
- **Policy.** No `set_option`, no `lemma`, no sorry'd data, no process wording, no machine path; the
  pull request changes only the package folder.
- Filed text: 14 sections compared; departures: none. The aside of the filed §8 (board issue 45413)
  that EtaleCohomologyFoundations §F.10.1 has rational points as fixed points of Frobenius is not
  repeated; 3.8 (d) proves the correspondence it would be cited for (naturality of the absolute
  Frobenius), so the statement is carried. The general forms and 4.16, 4.17, 5.15 are additions beside
  the filed statements, each true and sourced as above. No report under the package's `reports/` has
  a row `corrected:`.

## Not verifiable

- KT03 (the main theorem of Chapter I, p. 541): paywalled, recorded as uncertified. The locator agrees
  with OAI26TCD's own citation of it (OAI26TCD line 50, "p. 541"), which is all that was read.
- The files of OAI26lib other than the one held: the declarations named after each section, the
  closed terms of 5.14, and the status "proved in the collection's Lean development". The statuses
  are carried as filed.
- TransferToTheTorus has no text; what the README says it plans was compared with the filed text
  only.
- No Lean was run in this pass. That the file elaborates is taken from the elaborated types supplied
  with the brief, which list all 19 declarations with full signatures.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Licence: the names `Germ`, `Continuation`, `Leading`, `lValue` and the statement of `leading_of_germ` in `Suggested.lean` agree with OAI26lib (github.com/openai/math, `LFunctions/Continue.lean` and `FunctionFieldBSD/BirchSwinnertonDyer.lean`); the manifest records Apache-2.0.
- Not tested: OAI26lib has the largest share of the locators; one of its files was held and its folder listing was not read, so the arrangement was compared against the file names the README cites.
- Licence: KT03 is cited by locator alone (uncertified); its venue was not verified from the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6be05097148960e5fbca07b8ca257e4b8339ea3f", "job": "RT-FunctionFieldLeadingTermsPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
