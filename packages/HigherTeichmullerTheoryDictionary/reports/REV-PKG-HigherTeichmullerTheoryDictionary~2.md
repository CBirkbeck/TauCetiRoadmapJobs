<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34715#issuecomment-7721118252 -->
Review (claude) of 3bae067

Verdict: accepted

**Source independence:** 26 passages compared with 12 sources, none shared; largest share GGKW17, 27 of about 138 locators; contents compared with GGKW17 (and BV25 §3.1 for Layer 2): independent.

**Research link:** Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), KLP17 and Tso26 (2026) state their theorems; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). This rests on the README's Downstream consumers and on the texts read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of the first round (the vector bundle
`E ×^H V` had no provider) is repaired: the bundle is now cited to AutomorphicBundles §0.4, and the
change of structure group and exactness it needs are added to that roadmap as a new §0.11, which I
checked against §0.4's convention and against the sections it cites. `Suggested.lean` elaborates
with `sorry` as its only warning, none of its eight theorems closes under the one-tactic probe, all
cited library names exist at the pins, and the fifteen sampled targets hold against their sources.
There is one small correction and one format note, neither blocking.

## C01 — A Check of the new AutomorphicBundles §0.11 cites `contractedProduct_trivial` for a statement that declaration does not make

In the unit `additions/associated-coefficient-change-of-group.md`, the first Check (the degenerate
case `f = id`) says that `ι` identifies `P` with `P ×^G G` "(SchemeAndStackFoundations §1.16,
`contractedProduct_trivial`)". A reader who opens §1.16 finds `contractedProduct_trivial` stated as
`G ×^G X ≅ X`: the trivial torsor contracted with an arbitrary `G`-space. The Check needs the other
degenerate case, an arbitrary torsor `P` contracted with `G` acting on itself by left translation,
`P ×^G G ≅ P` by `[t, g] ↦ t·g`. That fact is true (the map is well defined, since
`[tg, g′] ↦ tgg′` and `[t, gg′] ↦ tgg′`, and its inverse is `t ↦ [t, 1] = ι(t)`), but it is not the
cited declaration.

The smallest change: drop the name and give the map, for example "`ι` identifies `P` with
`P ×^G G`, with inverse `[t, g] ↦ t·g`".

## N01 — The Summary counts four neighbours, names five roadmaps, and omits the one that now supplies the associated bundle

The paragraph "Four neighbours place it" names RealSemisimpleLieGroups, LieGroups,
CoarseGeometryOfGroupsDictionary, SurfaceGroupCharacterVarieties and SchemeAndStackFoundations, and
gives the last one "torsors, contracted products, stacks, degrees on curves and moduli-space
predicates". Since the repair, the vector bundle `E ×^H V` in which the field of a pair lives comes
from AutomorphicBundles (§§0.4, 0.11), which the paragraph does not mention. A clause for it, and
"Five" or no count, would match the supplier contracts.

## Questions for the author

- CoarseGeometryOfGroupsDictionary stands directly before this roadmap in the merge order and its
  package text is still under repair. The sections cited here (§§1.2, 1.4, 2.1, 2.2, 3.1–3.3, 4.1,
  4.3, 5.1) exist with these numbers and subjects in its accepted design
  (`packages/CoarseGeometryOfGroupsDictionary/design/README.md`). Will the numbering survive its
  repair? If not, the citations here follow.
- The earlier question about `Z_V` for disconnected `H` (the `O(2)` Check of 8.1 makes `M ⊕ M⁻¹`
  with `deg M = 0` α-stable) stands as the author left it, with the Check saying so in the text. It
  is listed for the human reviewers below.

## Verified sound

**The first round, item by item.**

- F01 (P2), repaired. Conventions now read: "`E ×^P V` is the vector bundle of AutomorphicBundles
  §0.4 (`associatedCoefficient`): the finite locally free sheaf of rank `dim V` obtained by
  descending `O_E ⊗ V` along `E` to the base, whose total space is the contracted product"; 7.1
  reads "the vector bundle of rank `dim V` associated with `E` and `V` (Conventions;
  AutomorphicBundles §0.4, `associatedCoefficient`, which applies because `E` is affine over
  `X_T`)". I opened AutomorphicBundles §0.4 on main: it constructs exactly this sheaf, for a right
  fpqc torsor under a flat affine group and a representation on a finite locally free module, with
  the rank statement, maps, tensor products and duals, base change, and the comparison of total
  spaces. Its relation is `(t, v) ∼ (tg, ρ(g)⁻¹v)`, the same as the README's
  `(e·p, m) ∼ (e, p·m)`. What §0.4 lacks (change of group, exactness) is the new §0.11, reviewed
  below. The same pattern was looked for in 7.2, 8.1 and 9.1: each now cites §0.4 or §0.11.
- C01, repaired: 4.3 reads "`ρ` is `P_Θ`-Anosov when, for some flow space `Γ̂` of `Γ`, …", with a
  cited item on independence of the flow space. The source statement it rests on is at GGKW17
  line 579–580 (the uniqueness of the flow space is recorded and not used) and Theorem 1.3, p. 4.
- C02, repaired: the class of the source is named in 3.2 ("for `G` in the class of GGKW17, a finite
  union of connected components of the real points of an algebraic group whose adjoint action is by
  inner automorphisms"), 4.1, 4.3 and 4.4. GGKW17 line 640–644 (§2.2, p. 14) gives that class;
  GW12 line 475 (§2.1, p. 11) has "semisimple".
- C03, repaired: 4.1 says "KLP17 states its results for subgroups `Γ < G`. They apply to `ρ` because
  the inequality makes the kernel of `ρ` finite and makes `ρ(Γ)` a discrete subgroup that is
  uniformly regular and undistorted …", and 4.3 applies KLP17 to `ρ(Γ)` with GW12, Theorem 5.3
  (GW12 line 1177–1179, printed p. 26: finite kernel, discrete image).
- C04, repaired: "They are outside this roadmap, and so is the uniqueness of polystable
  representatives …, which … no roadmap owns", with the Hilbert metric tied to
  ProbabilisticAndMetricNumberTheoryPartII §3.3 (checked below).
- N01–N04, repaired: "No such statement is made here for other reductive targets"; `ϖ` for the image
  of the uniformiser and `ψ` for the moduli morphism; the `StrictConvex` Check in 2.3; "GW12, §5.3,
  Theorem 5.13, p. 28" (GW12 line 1291–1296).

**Elaboration.** `lake env lean` on `packages/HigherTeichmullerTheoryDictionary/Suggested.lean`
from the content repository: exit 0; the only output is eight "declaration uses `sorry`" warnings
(lines 92, 127, 137, 147, 202, 209, 215, 225). No `set_option`, no sorry'd data, no `lemma`, one
module docstring, a docstring on each of the 20 declarations, imports of individual Mathlib and
Tau Ceti modules only.

**One-tactic probe.** On a copy, each of the eight sorried theorems was tried with
`first | rfl | exact Iff.rfl | simp | simp [all twelve definitions] | infer_instance | aesop | tauto`:
all eight fail. Nothing is padding.

**Signatures.** `#check @name` for all 20 declarations in one file: every declaration carries its
binders in its own signature (there is no `variable` line), `FiniteDimensional` and `Nontrivial` on
the cone description, `FiniteDimensional` on the three statements of 2.3, `Finite ι` and `Finite κ`
on the two generator statements and on neither conjugation statement, as the README says ("the
conjugation invariance below holds for every `S`"). Generality of README and Lean agree.

**Library names.** 71 Mathlib and Tau Ceti names cited in the README were checked with `#check`
against the pinned libraries in one file, with no error, including the two generated instance names
of `Matrix.ProjGenLinGroup`, `TauCeti.instIsCATZeroSpace` (inner product spaces, which is how 5.2
uses it for `ℝ`), `BialgHom.parabolic_powCocharacter` (stated for `0 < n`, as 6.2 uses it) and
`Subgroup.limitSet_eq_idealBoundary_orbit`; `ProperSpace UpperHalfPlane` is found by instance
search. `Projectivization.normalizedRep f x = (f x.rep)⁻¹ • x.rep`
(`TauCeti/LinearAlgebra/Projectivization/Basic.lean`) is the chart map the Lean definitions assume.

**Headline theorems.** From the Summary: (1) the cone description, stated; (2) faces, extremal
points, strict convexity, stated as three theorems; (3) independence of generators and conjugation
invariance of `k`-Anosov, stated as four theorems, with the comparison with the Cartan-projection
form named in the module docstring as not statable (no Cartan projection of a Lie group at the
pins); (4) integral against real cocharacters and slope semistability, named as not statable (the
associated sheaf is a roadmap target of AutomorphicBundles §0.4, whose own text says it has no Lean
yet, and the pins have no rational characters of `P(λ)`). No statable headline is absent, none is a
stand-in. All backticked names the README presents as its own are declared.

**Downstream use.**

- Downstream use: `ρ : Γ → GL_d(𝕜)` is `k`-Anosov (Tso26, Definition 2.3; Downstream consumers),
  4 clauses: generating family → Mathlib `Group.Generators`; word length →
  `Group.Generators.wordLength`; singular values → `LinearMap.singularValues` of
  `Matrix.toEuclideanLin`; the inequality → 4.1 `IsKAnosov`. Stated in `Suggested.lean`.
- Downstream use: `ρ : Γ → G` is `P_Θ`-Anosov (GW12, Definition 2.10), 7 clauses: hyperbolic `Γ` and
  `∂Γ` → CoarseGeometryOfGroupsDictionary §§4.1, 4.3; `G`, `Θ`, `P_Θ` → Conventions with
  RealSemisimpleLieGroups §4.2; flag manifolds → SmoothBundlesConnections B1.4; transversality →
  3.1; flow space → 3.3; norm families and contraction → 4.3, now "for some flow space".
- Downstream use: an `L`-twisted `G^ℝ`-Higgs bundle is α-polystable (BCGGO24, Definitions 5.2, 6.1),
  8 clauses: curve → SchemeAndStackFoundations Layer 3; torsor → §1.15 there; isotropy datum → 6.1;
  `E ×^H V` → AutomorphicBundles §0.4; the subbundles `E_σ ×^{P(λ)} V(λ)` and
  `E_{σ_L} ×^{L(λ)} V(λ)⁰` → AutomorphicBundles §0.11 (the addition); `P(λ)`, `L(λ)` → Tau Ceti
  `TauCeti.Cocharacter.parabolic`, `.levi`; `χ_λ`, `deg(σ, λ)` → 7.2 with §1.15 `picEquiv` and
  `LineBundleClass.eulerDegree`; `α` and the pairing → Conventions.
- Downstream use: `Γ` acts convex cocompactly on `Ω` (DGK24, Definition 1.11), 5 clauses: properly
  convex domain → 1.2; hull in `Ω` → 2.1; full orbital limit set and core → 5.3; quotient-cocompact
  → CoarseGeometryOfGroupsDictionary §2.1; proper discontinuity → 2.4.

**Adversarial table** (the passages the repair changed, the addition, the headline statements and
the sampled targets; values computed this round).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, right action and the relation | `e·p := p⁻¹·e`; §1.16's diagonal quotient | `(e·p)·q = q⁻¹p⁻¹e = e·(pq)`; diagonal `g·(e, m) = (e·g⁻¹, gm)`, so with `e′ = e·g⁻¹`: `(e′, gm) ∼ (e′·g, m)` | same relation as §0.4's `(t, v) ∼ (tg, ρ(g)⁻¹v)` | none |
| Conventions witness `E_σ ×^P k = det F` | `(ηp, c)` and `(η, det(p_W)c)` | both go to `c·det(p_W)·η(e₁) ∧ ⋯ ∧ η(e_r)` | well defined | none |
| §0.11 `c_f` and its inverse | `[[tg, g′], v]` against `[[t, f(g)g′], v]`; `[[t, g′h′], v]` against `[[t, g′], ρ′(h′)v]` | `[tg, ρ′(g′)v] = [t, ρ′(f(g))ρ′(g′)v]`; `[t, ρ′(g′h′)v]` on both | well defined | none |
| §0.11 non-example | `𝔾_m`, weight 1, `(t, g′)` and `(t·2, g′/2)` | same point since `(t·2, g′/2) ∼ (t, 2·g′/2)`; wrong formula gives `[t, g′⁻¹v]` and `[t·2, 2g′⁻¹v] = [t, 4g′⁻¹v]` | the Check is true and separates | none |
| §0.11 `ι` equivariant | `ι(tg) = [tg, 1]` | `= [t, f(g)] = ι(t)·f(g)` | holds | none |
| §0.11 degenerate Check | `f = id` | `P ×^G G → P`, `[t, g] ↦ tg`, inverse `ι`; the cited name states `G ×^G X ≅ X` | true; wrong name | C01 |
| §0.11 `P′` affine over `S` | fpqc torsor under flat affine `G` | `π` is affine, flat and surjective, so quasi-compact; §1.1a covers "surjective, flat, and quasi-compact or locally of finite presentation" | citation covers the use | none |
| 7.1 `𝔾_m`, weight 1 | frame torsor, `η·g = η∘g` | §1.15: left action `g·φ = φ∘g⁻¹`, i.e. the same right action; `[η, v] ↦ η(v)` gives `M` | class `picEquiv [E]` | none |
| 7.2 `GL_n` degrees | `λ = diag(z·1_r, 1)`; `diag(1_r, z⁻¹·1)` | entries scale by `z^{a_i − a_j}`: lower-left block must vanish, stabiliser of `span(e₁..e_r)` for both; `B(λ, μ) = Σ_{i≤r} μ_i` and `−Σ_{i>r} μ_i` | `deg F` and `−deg(W/F)` | none |
| 7.2 `χ_λ` exists | reflection `s_β`, `⟨β, λ⟩ = 0` | `B(λ − ⟨β,λ⟩β^∨, −β^∨) = B(λ, β^∨)` gives `2B(λ, β^∨) = ⟨β, λ⟩B(β^∨, β^∨) = 0` | holds | none |
| 7.2 central cocharacters | `λ ∈ X_*(Z)`, `h ∈ H` | `λ(z)hλ(z)⁻¹ = λ(z)·(hλh⁻¹)(z)⁻¹·h`; a cocharacter of a torus has a limit at `0` only if trivial | `P(λ) = L(λ) = Z_H(λ)` | none |
| 8.1 direction against GGM09 | `−dλ(1) = c·s`, `c > 0` | GGM09: `deg(E)(σ, χ) − ⟨α, χ⟩ ≥ 0`; `deg(σ, λ) = −c·deg(E)(σ, χ_s)`, `⟨α, λ⟩ = −c⟨α, s⟩`; so `deg(σ, λ) ≤ ⟨α, λ⟩` | holds | none |
| 8.1 vortices | `φ ≠ 0`, `n > 0`, `n < 0`; `deg M = α`; `φ = 0` | `V(nλ) = k` for `n > 0` gives `n deg M ≤ nα`; `V(−λ) = 0 ∌ φ`; at equality `V(λ)⁰ = 0 ∌ φ`: not polystable; `φ = 0`: both signs, `deg M = α` | Check true | none |
| 8.1 `GL_n` | `λ = diag(z·1_r, 1)`, `α = μ·1` | `deg F ≤ μr`, with `φ ∈ V(λ)` meaning `φ(F) ⊆ F ⊗ L` | slope semistability | none |
| 8.1 real cocharacters | linear `ℓ ≤ 0` on `U` open in `S`, `ℓ(u) = 0` | a linear function with an interior maximum on an open set vanishes on `S`; `Z_V` is saturated, so a rational point outside `Z_V ⊗ ℚ` has an integral multiple outside `Z_V` | holds | none |
| 6.2 dictionary | `−dλ(1) = c·s` | `λ(e^u) = exp(−ucs)`; `u = −t/c` gives `e^{ts}`, and `t → +∞` is `z → 0` | holds | none |
| 3.2 gaps and junk values | `k = 0`, `d ≥ 1`; `d = 0`; `k ≥ d`; `u_n`; realification | `log(σ(0)/σ(0)) = 0`; `log(0/0) = log 0 = 0`; division by `0` then `log 0 = 0`; `(σ₁ − σ₂)² = n²`, `σ₁σ₂ = 1`, gap `2 log σ₁ ~ 2 log |n|`; real singular values `s₁, s₁, s₂, s₂, …`, real `gap_{2k} = log(s_k/s_{k+1})`, odd gaps `0` | holds | none |
| 4.1 generators | `|γ|_{S′} ≤ m|γ|_S`; empty family; junk `k` | `c|γ|_S − C ≥ (c/max(m, 1))|γ|_{S′} − C`; trivial group, length `0`; gap `0` on both sides | holds, finite families needed | none |
| 4.1 conjugation | `ℝ`, `ℂ`; fraction field of a discrete valuation ring | `σ_i(hgh⁻¹) ∈ [σ_i(g)/κ, κσ_i(g)]`, gap moves by `≤ 2 log κ`; least valuations of minors superadditive, in both directions through `g = h⁻¹(hgh⁻¹)h` | holds for every family | none |
| 4.2, 4.3 Checks | `ℤ`, `diag(2, ½)`, both sheets | chart `[1 : y]`: `y ↦ y/4`; norm `4^s|e|`: `4^{s+1}·¼ = 4^s`; `φ_{−t}(s, +) = (s − t, +)` gives `4^{−t}`; sheet `−`: derivative `4`, norm `4^{−s}`, `φ_{−t}(s, −) = (s + t, −)` gives `4^{−t}` | `a = 2 log 2`, `A = 1` | none |
| 4.4 Checks and the `GL_d` sentence | `SL₂(ℝ)`, `|tr| > 2`; `|tr| ≤ 2`; `GL_d(ℝ)`, `d` even | `σ₁ ≥ |λ|^{|n|}`, `σ₂ = 1/σ₁`, gap `≥ 2|n| log|λ|`; bounded or linear norm growth, gap `O(log|n|)`; `Ad(diag(−1, 1, …))` is not in the identity component of `Aut(𝔤𝔩_d(ℝ))`, so the passage through `PGL_d(ℝ)` is needed | holds | none |
| 5.1 | `z ↦ 2z`; `z ↦ z + 1`; bounded perturbation | `(2ⁿi|2ᵐi)_i = ½(n + m − |n − m|) log 2 = min(n, m) log 2`; `(2ⁿi|2⁻ᵐi)_i = 0`; `cosh d(i, i + n) = 1 + n²/2`; `(x|y)_p ≥ d(p, x) − d(x, y)` | two points; one point | none |
| 5.2 | `g·i ↦ ggᵀ`; hull cocompactness | `g·i = (ac + bd + i)/(c² + d²)`, matrix `[[a² + b², ac + bd], [ac + bd, c² + d²]]`; `d(1, diag(eˢ, e⁻ˢ)) = √2·s`; `Y ⊆ Γ·C` and `Y` invariant give `Y = Γ·(C ∩ Y)` | holds | none |
| 5.3, 5.4 Checks | `Γ₂` on `Δ`; parabolic in `PO(2, 1)`; strongly convex cocompact | `diag(2ⁿ, 2ⁿ, 2⁻²ⁿ)` has exponent sum `0`, `[p : q : 1] → [p : q : 0]`; orbit of `[1:1:1]` has coordinate ratios in `2^ℤ ∌ 3`; hull of `{p}` in `B` is `B ∩ {p} = ∅` | hold | none |
| 2.3 headline, faces | `dim V = 1`; `dim V = 2`; `l` constant on the image; `l` not constant | frontier empty; endpoint of an arc, face `{ξ}`; `B` is the whole image; `l − l(ξ̃)f ≤ 0`, zero at `ξ̃`, cannot vanish at an interior point (else `l` constant on a set spanning `V`) | holds, also against Mathlib's `IsExposed`, which admits `l = 0` | none |
| 2.3 headline, segments | `dim V = 1`; arc in `ℙ(ℝ²)` | image of the empty frontier contains no segment; a segment inside a two-point set has `a = b` | both sides true | none |
| 2.3 `StrictConvex` Check | disc in `x₀ = 1`; triangle; `dim V = 1` | hyperplane `{f = 1}` has empty interior in `V` once `dim V ≥ 2`; midpoint of an edge of the triangle lies on the edge | Check true | none |
| 1.2 headline | `Ω = ∅`; one point, `dim V ≥ 2`; `V = 0` | `∅` convex for any `f ≠ 0` and `∅ = ℙ(⊥)`; open ray, closed ray salient; no `f ≠ 0`, hence `Nontrivial` | holds | none |
| 2.4 route | `c > 0`; `c = 0` with `t = 0`, `t > 0` | `‖g_n⁻¹‖ ≥ 1` so `c ∈ [0, 1]`; `g x̃ = 0` or `h ỹ = c x̃/t = 0` with the point in the open cone forces the map to be `0`, against norm `1` | holds | none |
| 2.4 Checks | `Γ_λ`; `⟨diag(λ, 1, 1)⟩` | translation by `log λ·(2n₁ + n₂, n₁ + 2n₂)`, `det [[2, 1], [1, 2]] = 3`; `log(x₂/x₁)` invariant and unbounded | hold | none |
| Scope, Hilbert metric | `C = (0, ∞)²`, `(1, s)`, `(1, t)`, `s < t` | §3.3: `α = 1`, `β = t/s`, `d_C = log(t/s)`; DGK24 (2.1): `½ log(t/s)` | factor `½` | none |

**Sources: the seeded sample** (15 targets; each locator opened at its place).

- 1.1, 2.2, 2.4 against BV25: §3.1 opening, Definitions 3.1–3.6 on printed p. 21 and 3.8–3.12 on
  p. 22 (BV25 line 826–896). All hold; Definition 3.12 asks for a free action, as 2.4 says.
- 2.2, 2.4, 5.2, 5.4 against DGK24: §1.1 pp. 3–4 with the C¹ boundary on p. 4, Definition 1.1,
  Remark 1.2 and Example 1.3 on p. 4 (DGK24 line 129–160); Definitions 1.9–1.11 on p. 7, Examples
  1.12–1.13 on p. 8 (line 279–320); §2.1 with (2.1) on p. 16 (line 655–667); Corollary 4.10 on
  pp. 27–28, with the sentence after it giving `Λ^orb = ∂Ω` for a dividing group (line 1467–1480).
  All hold.
- 3.1, 3.2, 4.1, 4.4 against GGKW17: Theorem 1.3 and Remarks 1.6(a), p. 4 (line 151–186); §2.2 with
  its class of groups and Definition 2.10 and the rank-one remark, p. 14 (line 639–656); Example
  2.13, p. 15; (2.6), p. 16 (line 754); §2.3.1, pp. 16–17; (2.9), Example 2.17 and Fact 2.18, p. 17
  (line 760–811); §2.5.2 and the paragraph before Fact 2.34, pp. 22–23; §2.5.3 property (1), p. 23
  (line 1096–1099). All hold.
- 3.1, 4.4 and the repaired passages against GW12: §2.1 with footnote 1, p. 11 (line 471–481, 510);
  Definition 2.6, p. 12; Theorem 5.3, p. 26 (line 1177–1179); §5.3, Theorem 5.13, p. 28 (line
  1291–1296). All hold.
- 3.2, 4.1 against BPS19 and Tso26: BPS19 §3.1, (3.2), p. 7, Theorem 3.2, pp. 7–8, Remarks 3.4 and
  3.5, p. 8 (line 299–351), §8.5, p. 46 (line 2249–2262); Tso26 §1, p. 2, §2.1, pp. 3–4, and
  Definition 2.3, p. 4 (line 51, 148–171). All hold.
- 4.1 against KLP17: Theorem 1.1 on printed p. 8, Remark 1.2 on pp. 8–9 (line 297–316), and the
  standing class "connected semisimple with finite center" (line 591). Hold.
- 5.1, 5.2 against Kha26: §2.1, p. 7 (line 325–333). Holds; the nonemptiness clause is the
  README's own and is said to be.
- 6.2, 7.1, 7.2, 8.1, 9.1 against GGM09: Lemma 2.5, p. 7 (line 274–286); §2.5 with `B⁻_χ`, `B⁰_χ`,
  p. 8 (line 330–339); Definition 2.7 with its intrinsic form and the Chern–Weil form, p. 9 (line
  363–396); §2.7 (connected group) and Definition 2.8, p. 9; Definition 2.9, p. 10 (line 410–428);
  (3.23) and Definition 3.1, p. 24; Remark 3.2, §3.2, Theorem 3.4, Remark 3.5, p. 25 (line
  1079–1130). All hold.
- 6.2, 7.1, 7.2, 8.1, 9.1 against BCGGO24: Definitions 5.1, 5.2 and Example 5.3, p. 33 (line
  1667–1699); (6.1), p. 38; the Chern–Weil degree and Definition 6.1, p. 39 (line 1946–1978); the
  moduli set and Remark 6.6, p. 40 (line 2001–2016). All hold.
- 7.1 against SS26, Definition 2.26 (line 795–796), and 9.1 against Lan14, Jordan–Hölder
  filtrations and Theorem 1.1, printed p. 4 (line 116–147). Hold.

The author flagged no locator as unverified.

**Supplier citations of the changed sections** (each opened on the content repository's main
branch, except CoarseGeometryOfGroupsDictionary; see Not verifiable).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SchemeAndStackFoundations §1.15 | yes | yes | `IsTorsor` with a left action; frame torsor with `g·φ = φ∘g⁻¹`, the README's right action |
| Conventions, 7.1 | SchemeAndStackFoundations §1.16 | yes | yes | `contractedProduct` as the diagonal quotient; `pushforwardTorsor` |
| Conventions, 7.1 | SchemeAndStackFoundations §1.1a | yes | yes | affine morphisms descend effectively along a surjective flat morphism that is quasi-compact or locally of finite presentation, with a model affine over the base |
| Conventions, 7.1, 7.2 | AutomorphicBundles §0.4 | yes | yes | flat affine group, right fpqc torsor, finite locally free representation; rank, `_map`, `_tensor` with duals, `_baseChange`, total-space comparison, frame-torsor Check |
| 7.1, 7.2, 8.1, Layers 7–8 | AutomorphicBundles §0.11 | the addition of this package | yes | `c_f`, its naturality and base change; exactness and the subbundle statement |
| 7.1 | SchemeAndStackFoundations §1.1 | yes | yes | `qcoh_fpqc_descent` |
| 7.1 | SchemeAndStackFoundations §1.18 | yes | yes | stacks in groupoids (heading and subject; read in the first round) |
| 7.2 | SchemeAndStackFoundations §§1.15–1.16 | yes | yes | `picEquiv : torsorClasses (Gm S) ≃ LineBundleClass S`, forward map `P ↦ P ×^{𝔾_m} 𝔸¹`; `pushforwardTorsor` |
| §0.11 (addition) | AutomorphicBundles §0.4 | yes | yes | `associatedCoefficient_pullback`, `_map`, `_baseChange` |
| §0.11 (addition) | SchemeAndStackFoundations §§1.1, 1.1a, 1.16 | yes | yes, except the name in one Check | descent of morphisms and of exactness; `P′` affine over `S`; `pushforwardTorsor`; C01 for `contractedProduct_trivial` |
| Scope | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes | yes | `d_C = log(β/α)` on a closed cone with `C ∩ −C = {0}` in a real Banach space |
| 4.1, 4.3 (text changed; citations unchanged) | CoarseGeometryOfGroupsDictionary §§1.4, 3.2, 4.3 | in its accepted design | yes | `|g|_Q ≤ M·|g|_P`; bordification; boundary of a hyperbolic group |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier`: in a finite-dimensional inner product space every frontier point of a convex set has a supporting `y ≠ 0`, with no interior hypothesis; 2.2 applies it in an affine chart |
| 2.4 | CoarseGeometryOfGroupsDictionary §2.1 | in its accepted design | yes | quotient-cocompact, cocompact (`G·K = X`, `K` compact) and cobounded actions; divisibility uses the cocompact one |
| 3.1 | RealSemisimpleLieGroups §§3.3, 4.2–4.4 | yes | yes | §3.3: Tits system, Bruhat decomposition, the cell of `w₀` open and dense in `G/P`, under `M` meeting every component (the Conventions' hypothesis); §4.2: `Q_{Π'}`; §4.3: `L_{Π'} = Q ∩ Θ(Q)`; §4.4: type, `G/Q` compact, `dynamicalParabolic` |
| 3.1 | LieGroups Layer 9 | yes | yes | `CartanInvolution` (§9.2) and `IwasawaData` (§9.4), the data the Conventions put on `G` |
| 3.1 | SmoothBundlesConnections B1.4 | yes | yes | `G/H` for a closed Lie subgroup `H` as a smooth manifold, `G → G/H` a principal `H`-bundle |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | the vector-valued distance `d_𝔞(g·o, h·o) ∈ 𝔞̄⁺`, well defined, `G`-invariant, `d_𝔞(y, x) = −w₀·d_𝔞(x, y)`, norm equal to `d(x, y)`; `μ(g) = d_𝔞(o, g·o)` |
| 3.2 | LieGroups §9.5 | yes | yes | `kakDecomposition`, with uniqueness of the middle factor modulo the restricted Weyl group |
| 3.3 | CoarseGeometryOfGroupsDictionary §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3 | in its accepted design | yes | quasi-isometric embeddings; cocompact and metrically proper actions; Gromov hyperbolic spaces; the boundary and bordification; hyperbolic groups and `∂_S G` with its action |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | in its accepted design | yes | word length as Mathlib's `Group.Generators.wordLength`, and the comparison `|g|_Q ≤ M·|g|_P` of two finite generating families |
| 4.2 | CoarseGeometryOfGroupsDictionary §§3.2, 4.3 | in its accepted design | yes | the sequential boundary and the action of isometries on the bordification; the boundary of a hyperbolic group with the action by homeomorphisms |
| 4.3 | SmoothBundlesConnections B1.4 | yes | yes | the tangent quotient description of `G → G/H`, which gives the tangent bundles of `G/P_Θ` and `G/P_Θ⁻` |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` on `Γ →* G` for any group `G` with a topology, induced from the product topology on `Γ → G` |
| 5.1 | CoarseGeometryOfGroupsDictionary §§2.1, 3.1, 3.2 | in its accepted design | yes | cobounded and cocompact actions; `δ`-hyperbolicity by Gromov products; the sequential boundary and bordification, on which the limit set is taken |
| 5.2 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 3.1, 3.2, 3.3 | in its accepted design | yes | as for 5.1, with metric properness (§2.2), the hyperbolic plane (§3.1) and Rips-to-Gromov hyperbolicity for geodesic spaces (§3.3) |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | `IsGeodesicallyConvexSet`, and the range of a geodesic line is geodesically convex; a geodesically convex subset of a CAT(0) space is CAT(0); the metric on positive definite matrices and its invariance under congruence |
| 5.4 | CoarseGeometryOfGroupsDictionary §2.1 | in its accepted design | yes | cocompact action on the convex core |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | real reductive data `(𝐆, G^ℝ)` and their morphisms; the transpose-stable embedding with `G^ℝ = K·exp(𝔭)`, unique |
| 6.1 | LieGroups §§7.6–7.7 | yes | yes | the complexification of a compact group with `η(G)` maximal compact; for compact connected `K` a connected reductive `𝐊` over `ℂ` with `𝐊(ℂ) ≃ K_ℂ`. 6.1 uses it for `K⁰`, which is compact connected |
| 6.1 | RealSemisimpleLieGroups §5.4 | yes | yes | the maximal compact subgroups are the conjugates of `K`; the Check on `ℂˣ` with two Cartan involutions that no inner automorphism relates |
| 6.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | reductive groups over a field; parabolic subgroup schemes and Levi decompositions |
| 7.1 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18 and Layer 3 | yes | yes | the rows above for §§1.1–1.18; Layer 3 is "curves, divisors and Picard objects", the base curve of a pair |
| 7.1 | AutomorphicBundles §§0.4, 0.11 | §0.4 yes; §0.11 the addition of this package | yes | `associatedCoefficient` for `E(V)`; `c_f` for the change of group |
| 7.2 | SchemeAndStackFoundations §§1.15, 1.16, 3.3 | yes | yes | `picEquiv`, `pushforwardTorsor`; §3.3: `vectorBundleDegree`, equal to `InvertibleSheaf.eulerDegree` in rank one |
| 7.2 | AutomorphicBundles §§0.4, 0.11 | §0.4 yes; §0.11 the addition of this package | yes | the line bundle of a character of the parabolic; exactness and the subbundle statement |
| 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | as for 6.2 |
| 8.1 | AutomorphicBundles §0.11 | the addition of this package | yes | `(E_σ ×^{P(λ)} V(λ)) ⊗ L` as a subbundle of `(E ×^H V) ⊗ L`: the isomorphism `c_f` for `P(λ) ⊆ H` and exactness on `V(λ) ⊆ V` |
| 9.1 | SchemeAndStackFoundations §1.18 | yes | yes | stacks in groupoids, for families of pairs over a base |
| 9.2 | SchemeAndStackFoundations §§1.18, 1.23, 3.7 | yes | yes | `IsCategoricalModuliSpace`, `IsCoarseModuliSpace`, `IsUniform` in §1.23; `picardStack` with `degreeComponent` in §3.7, the degree-`α` Picard stack of the `𝔾_m` Check |

**The supplier addition.** AutomorphicBundles §0.11 belongs to that roadmap and layer: Layer 0 is
"coefficients, associated bundles and descent", whose opening says associated bundles are built
once in 0.4. Its last unit on main is `### 0.10`, so `### 0.11` is the next id; the two places where
that README writes "§0.11" both follow the name ShimuraCompactifications. It is stated in §0.4's
generality (flat affine groups over `S₀`, fpqc torsors, finite locally free representations), not
shaped by this consumer. No roadmap on main or at an open head states it: a search for the
construction finds RelativeFarguesFontaine's torsor dictionary and its §7.4, which are over `O_E`
or `E`, and statements on v-stacks. It has no source line and derives its statements visibly from
§0.4 and the cited descent sections (the identity of `O_P ⊗ V′` carries one descent datum to the
other because `ι(tg) = ι(t)·f(g)`; exactness because a short exact sequence of finite locally free
modules is locally split and exactness descends along the faithfully flat `π`). It carries no
record line and states no gap. It adds no list line to the supplier.

**Supplier order.** The dependency check prints `depcheck: 27 roadmaps, 118 edges, 0 problem(s)`:
no UPWARD or CYCLE line. Every supplier is on main except CoarseGeometryOfGroupsDictionary, which
stands directly before this roadmap in the merge order.

**Duplication audit.** Searched by object on main and at the open heads: "properly convex",
"Anosov representation", "convex cocompact", α-semistability, the Lean names `IsKAnosov`,
`IsProperlyConvex`, `singularValueGap`: no match anywhere. "S-equivalence" occurs on main in other
senses and in the Higgs-moduli roadmaps the scope section already compares with. The narrower
objects on main are named in the scope section with the clause in which the notion here differs.
No open pull request changes this roadmap, drops an id it cites, or adds a §0.11 to
AutomorphicBundles. Ownership against the open roadmap pull requests was checked through the
search of their heads.

Overlap check: read RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces, SurfaceGroupCharacterVarieties; nothing shared (`P_s = dynamicalParabolic (−s)` is owned by RealSemisimpleLieGroups §4.4 and cited; real reductive data by SurfaceGroupCharacterVarieties §5.1 and cited; geodesically convex sets and the positive definite cone by CATZeroSpaces §§3.1, 6.3 and cited).

**Copyright and arrangement.** Wording was compared at every locator of the sample: the
definitions of 5.3–5.4 beside DGK24, Definitions 1.1 and 1.9–1.11; 2.2–2.4 beside BV25,
Definitions 3.5–3.12; 8.1 beside GGM09, Definition 2.9, and BCGGO24, Definition 6.1; 6.2 beside
GGM09, §2.5; 7.2 beside GGM09, Definition 2.7; 4.1 beside Tso26, Definition 2.3, and BPS19, (3.2);
3.2 beside GGKW17, §2.3.1 and Fact 2.18; 5.1–5.2 beside Kha26, §2.1; 9.1 beside Lan14, §1; the
repaired sentences of 4.1 and 4.3 beside KLP17, Theorem 1.1 and Remark 1.2, and GW12, Theorem 5.3.
The sentences are the README's own; what coincides is formulas and definitional phrases of under a
dozen words. The stability definitions are restated in cocharacter language with the opposite
sign, which no source uses. GGKW17, the source cited most, orders its reminders flow space,
parabolic subgroups, Cartan projection, definitions, boundary maps; the README orders flags, Cartan
projection, flow spaces, Cartan-projection form, boundary maps, flow form. Layer 2's order 2.1 →
2.2 → 2.3 is forced by its *Needs:* lines. No table, figure or list of a source is reused, and I
know of no public formalisation the Lean declarations resemble.

Source independence: 26 passages compared with 12 sources, none shared; largest share GGKW17, 27 of about 138 locators; contents compared with GGKW17 (and BV25 §3.1 for Layer 2): independent.

Research link: Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019), KLP17 and Tso26 (2026) state their theorems; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). This rests on the README's Downstream consumers and on the texts read.

## Not verifiable

- The package text of CoarseGeometryOfGroupsDictionary is on its own branch and was not readable
  here. Its citations were resolved against its accepted design in this checkout
  (`packages/CoarseGeometryOfGroupsDictionary/design/README.md`), where §§1.2, 1.4, 2.1, 2.2,
  3.1–3.3, 4.1, 4.3 and 5.1 exist with the cited subjects; the first round resolved them against the
  package text itself.
- The locators in the Downstream consumers section (GLW26, LWW26, KLM24, LR24, S16, GWZ20, Yu23)
  were outside the sample and were not opened this round.
- The comparison sections named in the scope section (EndoscopicTransferAndUnitaryTraceComparison
  §§3.6, 3.7, 3.18a, AutomorphicSpectralTheory §6.22b, CountingBundlesAndHallAlgebrasOfCurves §7.3,
  TopologicalMirrorSymmetryForHitchinSystems §3.1, FuchsianOrbifoldsPartII §§0.1, 0.2) were not
  touched by the repair and were not reopened; they are comparisons, not suppliers.

Automatic checks set aside as false positives: the report that CoarseGeometryOfGroupsDictionary §4.3 is found nowhere (the roadmap is a board package directly before this one in the merge order, and §4.3 of its design is "The boundary of a hyperbolic group"); the report that two instance names of `Matrix.ProjGenLinGroup` occur nowhere (they are generated names of anonymous instances and resolve with `#check` at the pin).

## Source issues

- **Misprint** in BCGGO24 at Definition 6.1, printed p. 39 (arXiv v2): the source says a pair is α-stable when the strict inequality holds for every `s` in the reduced compact subalgebra, which includes `s = 0`, where it reads `0 > 0`; it should be every nonzero such `s` (GGM09, Definition 2.9, excludes the kernel instead); affects a stated result.

## For the human reviewers

- Scope: three main sources are cited as arXiv preprints only (GGM09, DGK24, KLP17; README References); GGM09, the source of Layers 6–8, has no journal reference in the README.
- Scope: for disconnected `H` the stability notions of 8.1 are the roadmap's own extension (GGM09, §2.7, assumes a connected group); the `O(2)` Check of 8.1 shows that `M ⊕ M⁻¹` with `deg M = 0` is then α-stable.
- Scope: the package adds a section (§0.11) to AutomorphicBundles, a roadmap on main; the unit is `additions/associated-coefficient-change-of-group.md`.
- Not tested: locators of the consumer papers GLW26, LWW26, KLM24, LR24, S16, GWZ20, Yu23 were not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3bae067806825ef29475280add7339352aeb27aa", "job": "REV-PKG-HigherTeichmullerTheoryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
