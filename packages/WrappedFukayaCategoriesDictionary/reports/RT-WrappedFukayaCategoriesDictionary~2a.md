<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35349#issuecomment-7751510402 -->
Red team round 2 pass a (claude) of cae774a

Verdict: needs_changes

**Source independence:** 14 passages compared with 10 sources (GPS20, GPS24a, GPS24b, NS20, CKNS, AS10, HTT, HS26, Sei01, GiP17), none shared beyond formulas, standard names and hypothesis lists of at most five words; largest share GPS24a, 81 of 326 mentions of a source key; contents compared with GPS24a (§§1–12): independent, no run of layers maps onto a run of its sections.

**Research link:** The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; it rests on the README's Summary and on those texts as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The definition of a contact form supported by an open book in §2.3 omits the orientation conditions, so the open book with the reversed fibration is supported too

   A reader who formalises §2.3 as written gets a predicate that does not tell an open book from its
   mirror, which is not the notion of the literature (positive and negative stabilisations differ
   exactly by this). The sentence (lines 395–396) says that `α` is supported "when `α|_B` is contact
   and `dα` is symplectic on each page (HS26 §2.4)". HS26 §2.4 asks more: for `M` oriented by `α`,
   the pages oriented through `θ` and the binding as their boundary, `dα` is symplectic on each page
   *inducing its orientation* and `α` is contact on the binding *inducing its orientation* (HS26 lines
   514–518, with the orientation convention at lines 508–511).

   The witness is the README's own Check. On `S³ ⊂ ℂ²` with the standard form, take the binding
   `{z₂ = 0}` and the two fibrations `θ = arg z₂` and `θ′ = −arg z₂`; they have the same binding, the
   same pages, and each is the angular coordinate of a trivialisation of the normal bundle (`z₂` or
   its conjugate). At the point `(0, 1)`: `α = ½ dy₂`, `dα = dx₁ ∧ dy₁` on `T S³`, so
   `α ∧ dα = ½ dx₁ ∧ dy₁ ∧ dy₂` and `(∂_(x₁), ∂_(y₁), ∂_(y₂))` is a positive frame; `dθ = dy₂`, so the
   page of `θ` is oriented by `(∂_(x₁), ∂_(y₁))` and `dα > 0` on it, while the page of `θ′` is
   oriented by `(∂_(y₁), ∂_(x₁))` and `dα < 0` on it. The condition of the README holds for both
   `(B, θ)` and `(B, θ′)`; that of HS26 holds for the first only. Reversing `θ` reverses the
   orientations of the pages and of the binding together, so the same happens in every dimension.

   Smallest repair, in that sentence: "A contact form `α` is supported by it when, for `M` oriented by
   `α ∧ (dα)^(n−1)`, the pages oriented so that their orientation followed by `dθ` is that of `M`, and
   `B` oriented as the boundary of a page, `dα` is symplectic on each page and `α|_B` is contact on
   `B`, each inducing the given orientation (HS26 §2.4)." Tested on the witness: it accepts
   `arg z₂` and refuses `−arg z₂`. The first Check of §2.3 would then record the sign (`dα = dx₁ ∧ dy₁`
   is positive for the page orientation given by `arg z₂`) and the mirror as a negative control.

One finding (S01, P2), two small corrections and three format notes. Every finding of the first
round is repaired at this head and no repair introduced an error. The new finding is in a
definition of §2.3 that the first round did not compare with its source: the condition for a
contact form to be supported by an open book has lost the orientation requirement, so it also
accepts the mirror open book. No statement of `Suggested.lean` is affected.

## Repairs of the first round, finding by finding

**Round 1, pass a, F01 and pass b, F02 (P2): the unit E2.10 asserted hypercompleteness on
manifolds, used presentability of `Cat∞` that no cited section stated, and gave no argument for the
unit on stalks. Repaired.** The unit `additions/cat-valued-sheafification.md` no longer mentions
hypercompleteness or a stalkwise criterion; it now reads "The ∞-category `Cat∞` (§E0.5) is
presentable in the sense of §E0.8, and so is the functor ∞-category `Fun(Cᵒᵖ, Cat∞)` … (HTT
Proposition A.3.7.6, printed p. 911; Proposition 5.5.3.6, printed p. 467)" and ends its route with
"`Map(F^sh_x, D) ≃ Map(F^sh, x_*D) ≃ Map(F, x_*D) ≃ Map(F_x, D)` … so the unit is an equivalence on
stalks". The README contract says "No target here uses a criterion by which stalks detect
equivalences of `Cat∞`-valued sheaves" (line 1932), and the last Check of §10.1 now attributes to
NS20 only what Remark 6.1 says (line 1482). I checked each step of the new route:
- HTT A.3.7.6 is the equivalence "presentable ⇔ `N(A°)` for a combinatorial simplicial model
  category" (HTT line 42342, printed p. 911) and 5.5.3.6 is `Fun(K, C)` presentable (HTT line 21995,
  printed p. 467).
- GeneralizedCohomology §2.11 on main defines `Cat∞` as the coherent nerve of small quasicategories
  with core functor spaces (README lines 1434–1437), builds the marked categorical model with
  Kan-enriched tensors, "local presentability and accessible model recognition" (lines 1457–1470)
  and its comparison with the core-functor presentation (lines 1549–1552). So the input of A.3.7.6
  is stated there.
- *accessibleLocalization* and *localization_mapEquiv* are in EnhancedDerivedSheaves §E3.2 (line
  1149) for a presentable ∞-category and a small set of maps, which is the use made.
- Layer E3 precedes Layer E2 in the supplier's build order (headings at lines 1087 and 2116), and
  the Dependencies of Layer E2 list Layer E3, so the citation of §§E3.1–E3.2 from E2.10 is not a
  forward reference.
- The mathematics: a presheaf is local for `S ⊗ D → h_U ⊗ D`, `D ∈ {Δ[0], Δ[1]}`, exactly when
  `core Fun(D, F(U)) → core Fun(D, lim_S F)` is an equivalence for both `D`, which is the sheaf
  condition by the detection criterion; the comma category for the right Kan extension at `U ∋ x`
  has the initial object `U`, and is empty for `U ∌ x`, giving `D` and `Δ[0]`; the opens of a
  covering sieve of `U ∋ x` that contain `x` are nonempty and closed under intersection.

**Round 1, pass b, F01 (P2): "up to the sign of `I₁`" in §3.3 was false for a disconnected
boundary. Repaired.** Lines 524–528: "the condition is that of §3.1 up to a locally constant sign:
… `dI₁(C)` has constant sign on each connected component of `∂X` … and `εI₁|_(∂X)` is an
`α`-defining function, where `ε = ±1` records that sign on each component." Recomputed on
`T*[0, 1]`, `ω = dp ∧ dq`, `I₁ = p`: at `q = 0`, `(dp ∧ dq)(∂_q, −∂_p) = 1`, `C = −∂_p`,
`dI₁(C) = −1`; at `q = 1`, `(dp ∧ dq)(−∂_q, ∂_p) = 1`, `C = ∂_p`, `dI₁(C) = +1`; `εp` has
`Z(εp) = εp` and `d(εp)(C) = 1` on both components. The second Check of §3.1 (lines 469–470) and
the new Check of §3.3 (lines 531–536) say the same.

**Round 1, pass b, F03 (P2): two passages followed their source clause by clause. Repaired.**
§3.1 (lines 440–446) now opens with what open sectors are for, then the data, then the condition
with named `A` and `K`; against GPS20 Remark 2.8 (GPS20 lines 475–481) the longest shared run is
four words. §6.6 (lines 1002–1007) now leads with the characterisation of `D_p` and ends with
"Neither `ℓ` nor the choice of handle matters"; against GPS24a §5.3 (GPS24a lines 2570–2579) no run
of prose words longer than the handle indices is shared. The mathematics of both is unchanged.

**Small corrections and notes of round 1.**
- Pass a, C01 (library name): repaired; `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall`
  at lines 127, 141 and 1781.
- Pass a, C02 (consumers that do not exist): repaired; "research roadmaps that would consume it; no
  roadmap of the repository states them" (lines 1647–1648), "would own them" (line 1734).
- Pass a, C03 (unit on stalks): repaired by the route quoted above.
- Pass b, C01 (reason for "not statable"): repaired; the module docstring (lines 38–46 of
  `Suggested.lean`) now says the predicate would be "a long ad hoc encoding". Its claim about the
  pins holds: the only submanifold notions there are embeddings of a separate manifold
  (`Manifold.IsSmoothEmbedding`, Tau Ceti's `SmoothEmbedding`) and subset predicates
  (`IsAnalyticSubmanifold`, `IsMAnalyticSubmanifold`).
- Pass b, C02 ("the first statement"): repaired; "The first three statements below hold for every
  metric; the last two use …" (line 291).
- Pass b, N01 (CKNS locator) and N02 (forward references): repaired at lines 804–805, 193 and 542.
- Pass a, N01 (order of `*Needs:*` and Checks in the additions): disputed by the repair, and the
  dispute is right. The last units of both layers, DGAInfinity §2.4 and EnhancedDerivedSheaves
  E2.9, put `*Needs:*` before the Checks, and the additions follow them.

## C01 — The step from the two closedness statements of §2.1 to "the skeleton is mostly Lagrangian" needs that the stable sets of index `n` form an embedded submanifold, which an injective immersion does not give

In the fifth "Prove" bullet of §2.1 (line 314) the conclusion is drawn "with the previous item",
which supplies injective immersions of `ℝ^k` with isotropic tangent images. The definition of §1.5
asks for a Lagrangian *submanifold* of the complement of the lower-dimensional part, and an
injectively immersed Lagrangian need not be one (a dense line in a torus is the usual example), so
an implementer has one more thing to prove than the route says. It is true here, by the argument
the bullet already uses. If points `x_j` of the stable set of `p` converge to a point `x` of it but
not in its own topology, then after flowing into a small neighbourhood `U` of `p` the `x_j` leave
`U` near the unstable set of `p`, where `φ > φ(p)`, while `φ ≤ φ(p)` on the stable set; so each
stable set is embedded. For `p` of index `n`, a limit point outside the stable set of `p` lies in
the stable set of a zero `q ≠ p` joined to `p` by a chain of flow lines, and properness of the
cocores forces `q` to have index `< n`; so the union of the stable sets of index `n` is a closed
embedded Lagrangian submanifold of the complement of the subcritical part. A sentence to this
effect after "the skeleton is then mostly Lagrangian" closes the route. The fourth bullet and
`IsWeinstein.exists_isotropic_immersion` would also be true with "embedding" (not proper) in place
of "injective immersion"; whether to strengthen them is the author's choice.

## C02 — The route of E2.10 forms `h_U ⊗ D` by a left Kan extension that §E3.1 does not cover on a general site

In the proof route of `additions/cat-valued-sheafification.md`, "the presheaf left Kan extended
from the value D at U (§E3.1)" extends along the inclusion of one object of `Cᵒᵖ`. The statement
of EnhancedDerivedSheaves §E3.1 is for the inclusion of a *full* subcategory (README line 1093),
and an object of a small site may have endomorphisms; on the open sets of a space, the case §10.1
uses, the inclusion is full and nothing is missing. For a general site the functor `D ↦ h_U ⊗ D`
is the left adjoint of evaluation at `U`, which exists by *adjointFunctorTheorem* of §E3.2 since
evaluation preserves limits and filtered colimits between presentable ∞-categories; or it is the
absolute Kan extension that the opening of Layer E3 takes from BordismFormalGroups F6.5. Citing
one of these in place of §E3.1 makes the route hold for every small site, as the statement claims.

## N01 — Locator of the Abouzaid–Seidel direct limit in §6.4

The direct limit over slopes is display (3.39), the statement of AS10 Lemma 3.12; (3.40) is the
intermediate limit over the filtration `C_w` (AS10 lines 1223–1229). Cite "Lemma 3.12, (3.39)".

## N02 — Locator of the abstract wrapped category in §6.5

GPS24a Definition 2.15 is the notion of a wrapping sequence; the category `W_S` that Definition
2.31 specialises is Definition 2.20 (GPS24a lines 1533, 1733). Add it to the citation at line 973.

## N03 — The scope paragraph on subanalytic sets could name the nearest existing notion

"No roadmap states subanalytic subsets of a real-analytic manifold" (line 1732) is true, but
LogicAndDefinabilityInNumberTheory §6.3 states the globally subanalytic subsets of `ℝⁿ` as the
`ℝ_an`-definable sets. A planned consumer would want to know; one clause suffices.

## The adversarial pass

`Suggested.lean` (9 declarations).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `liouvilleSkeleton` | `ℂ` radial; `T*S¹` of §2.1; `M = ∅` | `{0}`; zero section (`ṗ = p(1 − ε cos θ)`, `|p|` grows at rate `≥ 1 − ε`); `∅` | real body, agrees with §1.1 | none |
| `IsWeinstein` | norm used in `gradientLike`; `ℂⁿ`, `φ = |z|²`; `dim = 0` | the only `NormedAddCommGroup` on `TangentSpace I x` in scope is the `Bundle`-scoped instance from `RiemannianBundle` (the file opens `Bundle`), so `‖Z x‖` and the operator norm of `mvfderiv` are the metric's; `δ · (17/4)|z|² ≤ |z|²` iff `δ ≤ 4/17`; a finite set with `Z = 0`, every point critical of index `0` | agrees with §2.1 field by field | none |
| `IsWeinstein.skeleton_eq` | `ℂⁿ`; `T*S¹`; `dim = 0`; `M = ∅`; a discontinuous metric | `{0} = W^s(0)`; zero section `= {(0,0)} ∪ (zero section ∖ (0,0))`; `M = M`; `∅ = ∅`; on the ω-limit set `dφ(Z) = 0 ≥ δ‖Z‖²` for any pointwise inner product | true as typed; completeness of `Z` comes from `IsLiouvilleCompletion` with `interior_eq` and nondegeneracy | none |
| `IsWeinstein.exists_isotropic_immersion` | `Z = 2x∂_x − y∂_y`, `φ = x² − y²`; `T*S¹` at `(π, 0)`; `n = 0` | stable set the `y`-axis, dimension `1` = index; stable set the open arc, `1 = n`; `k = 0`, a point | true; `H A + AᵀH > 0` makes `A` hyperbolic with as many stable directions as `H` has negative ones | none (see C01) |
| `IsWeinstein.isClosed_subcritical` | `T*S¹`; `n = 0`; an index-`n` zero `q` with a flow line to a zero `r` | `{(0, 0)}` closed, cocore `{θ = π}` proper; empty union; `r` would lie in the closed range of the cocore, whose points flow back to `q`, but `r` is fixed | true | none |
| `inertiaForm`, `inertiaIndex` | `(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x ∓ ∂_ξ))`, `σ(∂_ξ, ∂_x) = 1` | `q = ab + bc − ca`, eigenvector `(1, −1, 1)` for `−1`, others `½, ½`, `τ = +1`; `q = ab − bc − ca`, eigenvector `(1, 1, −1)` for `1`, others `−½, −½`, `τ = −1` | the three `compl₁₂` terms are `σ(x₁, y₂) + σ(x₂, y₃) + σ(x₃, y₁)` | none |
| `inertiaIndex_eq_signature_lerayForm` | `(ℝe₀, ℝe₁, ℝ(e₀ + e₁))`; general transverse `λ₁, λ₃` | `τ = −1`; `e₁ = −e₀ + (e₀ + e₁)`, `σ(a, c) = −b²`, Leray value `−b²/2`. In general `q = σ(x₃′, x₁′) + σ(a, c)` after `x₁′ = x₁ − a`, `x₃′ = x₃ − c`, and `σ(y, Ty) = σ(a + c, −a) = σ(a, c)` | true; the pinned `lerayGraphMap` is minus the projection to `L₀` along `L₂` and `lerayForm` takes (Lagrangian, isotropic, Lagrangian), as the arguments `h₁`, `h₂.ge`, `h₃` supply | none |
| `inertiaIndex_modEq` | pairwise transverse lines; `λ₁ = λ₃`; `n = 0` | `±1 ≡ 1`; `q = σ(x₁ − x₃, x₂)`, `τ = 0 ≡ n + n + 2 dim(λ ∩ λ₂)`; `0 ≡ 0`. Radical: `(a, b, c) ↦ (b + c, a + c, a + b)` with inverse `½(x₂ + x₃ − x₁, …)`, so rank `= 3n − Σ dim ≡ n + Σ dim` | true | none |

README targets and Checks (values recomputed in this pass).

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| Conventions 1–3 | `ℂ`; `T*ℝ` in both models | `ι_Z(dx ∧ dy) = ½(x dy − y dx)`; `ι_(p∂_p)(dp ∧ dq) = p dq` and `ι_(p∂_p)(dq ∧ dp) = −p dq`, same field | ok | none |
| §1.1 symplectization Check | `ℝ × Y`, compact `X₀ = {f ≤ c}` | at a point of least `s`, `f = c` and `df(∂_s) > 0`, so `X₀` continues to smaller `s` | ok, agrees with the pinned `IsLiouvilleDomain` | none |
| §1.5 stratified ⇒ mostly Lagrangian | top strata `T_i`; `n = 1` contact | `T_j = (⋃T) ∖ ⋃_(i≠j) cl(T_i)` open in `⋃T`; lower part closed; a `0`-dimensional Legendrian is closed discrete | ok | none |
| §2.1 Checks | `T*S¹` field; `|z|⁴`; discontinuous metric | `ι_Z(dp ∧ dθ) = p(1 − ε cos θ)dθ − ε sin θ dp = p dθ − ε d(p sin θ)`; `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ`; `2|z|⁴` against `δ|z|²/4`; `8|z|² · |z|²/4 = (8|z|²)⁻¹ · 16|z|⁶ = 2|z|⁴` | ok | none |
| §2.2 | `Z = 2x∂_x − y∂_y`; `Z_k` | `λ = 2x dy + y dx`, `dλ = dx ∧ dy`, `dφ(Z) = 4x² + 2y²`; `−½ + 3/2 = 1` | ok | none |
| §2.3 supported open book | `S³`, binding `{z₂ = 0}`, `θ = ±arg z₂`, at `(0, 1)` | `α ∧ dα = ½ dx₁ ∧ dy₁ ∧ dy₂`; `dα = dx₁ ∧ dy₁` on both pages; page orientation `(∂_(x₁), ∂_(y₁))` for `arg z₂`, reversed for `−arg z₂` | the README's condition accepts both, HS26's one | S01 |
| §3.1, §3.3 | half-plane; `T*[0, 1]` at both ends; `λ + dg` | `C = ∂_y`, `Z y = ½ y`; signs `−1`, `+1` as above; `ι_(∂_x)(dx ∧ dy) = dy`, field `Z + ∂_x` near `0` | ok | none |
| §3.4 first Check | `I = y + g` | `Z(I ∘ pr₁) − ½ I ∘ pr₁ = (Z_X g − ½ g)(x₀)` | ok | none |
| §3.5 | `α = ½` against `α = 1` | GPS20 glues with `α = ½` (GPS20 lines 855–862); the `1`-completion of `T*Bⁿ` is `T*ℝⁿ`, an open sector (lines 875–877) | ok | none |
| §4.1–4.3 | identity inclusion; `𝔤 = ∅`, `Y = ℂ`; both stops | inclusion iff `𝔣′ ⊆ 𝔣`; `𝔣 × {0}`; `∂∞((𝔠_X ∪ ℝ𝔣) × (𝔠_Y ∪ ℝ𝔤)) = (𝔣 × 𝔠_Y) ∪ (𝔣 × 𝔤 × ℝ) ∪ (𝔠_X × 𝔤)` | ok | none |
| §5.2 torsor | `L = S¹` | `H⁰(S¹; ℤ) ⊕ H¹(S¹; ℤ/2) = ℤ ⊕ ℤ/2` | ok | none |
| §5.4 | cofibre of `c`; connectivity; torus; `Sp` | `π₁ = 0`, `0 → ℤ → π₂ → ℤ/2 → 0` with `π₂ = ℤ`, so `TS² ↦ 4`; five lemma: iso for `i < m`, onto for `i = m`; `w_(m+1) = a₁ ⋯ a_(m+1) ≠ 0`; `π₂ Sp(r) = 0` | ok | none |
| §6.3–6.5, §6.8 directions | `a ∈ HF(L₀, K)`, `c ∈ HF(L₁, L₀)`; concatenation; `O_P` | `a ∘ c ∈ HF(L₁, K)`; `c(L_t) ∘ c(L′_t) ∈ HF(L′₁, L₀)`; `C_P ⊆ HF⁰(L_(p′), L_p) = H⁰O_P(p′, p)` for `p′ > p`, as GPS20 §3.8 | ok | none |
| §7.1 route and fifth Check | `f_L(1 − φ_K) + f_K(1 − φ_L)` on `L × K`; `T*S¹ × T*S¹` | compactly supported; `λ|_L = −sin q dq = d(cos q)`, tangent `⟨∂_(q₁), ∂_(p₂)⟩`, `Z = −∂_(p₁) + s∂_(p₂)`, limit `((π/2, 0), (0, 1))` | ok; the support statement is in GPS24a §8.3 (line 3517) | none |
| §8.1–8.2 | `z²`; `z³ − 3z` | `{±1}`, thimble `[−1, 1]`; `(z − 1)²(z + 2)`, `(z + 1)²(z − 2)`, cycles `{0, √3}`, `{−√3, 0}` | ok | none |
| §9.1–9.2 | `k_ℝ`, `k_([0,∞))`, `k_((0,∞))` at `0` | `fib(k → k²) = k[−1]`; `φ = x`: `k`, `φ = −x`: `fib(k → k) = 0`; `fib(0 → k) = k[−1]` | ok | none |
| §9.5 | zero section; `k_([0,∞))`; `k_N`; two test functions | `½(−n + n − 0) = 0`; `½(0 + 1 − 1) = 0`; `τ = c − n`, `d_p = c`, shift `0`; `k[−1][½(1 + 1)] = k` matches `τ_(φ₀) − τ_(φ₁) = 2` | ok | none |
| §10.2 | `Pic` of `D(ℤ)`; gradings | `H³(K(ℤ, 1); ℤ/2) = 0`, `H⁴(K(ℤ, 2); ℤ/2) = ℤ/2`; `Sq²` null on degree `1`, null-homotopies a torsor under `H²(V; ℤ/2)`; agrees with CKNS Lemma A.2 and Proposition A.3 | ok | none |
| §10.3–10.4 | `k₀` on `ℂ`; line in `ℂ²`; `Re(y dx)` | `k[1][−1] = k`; `k[1][1][−2] = k`; `y₁dx₁ − y₂dx₂` | ok | none |
| addition 2.5, `k = l = 1` | DG functor out of `A ⊗ B` | `G((id ⊗ g)(f ⊗ id)) − (−1)^{|f||g|} G((f ⊗ id)(id ⊗ g)) = 0` | ok | none |
| addition E2.10 Checks | one-point space; discrete `{a, b}`; `{0, 1} → Δ[1]` | value on `∅` becomes `Δ[0]`; `F^sh({a, b}) = A × B`, stalks at `a` both `A`; cores two points, arrows `2` against `3` | ok | none |

Headline theorems (Summary): the skeleton of a Weinstein manifold (three theorems stated; the
predicate "mostly Lagrangian" named in the module docstring as not statable, with the reason), the
parity of the inertia index and its Leray form (two theorems stated), integrality of the microstalk
shift and the zero-section microstalk (named as not statable, the missing carrier being `RΓ_Z` on
unbounded complexes of sheaves). No statable headline is absent, none goes through a stand-in, and
no declaration follows from a definition or one library lemma. I compared the elaborated signature
of each declaration with its README statement; I ran no Lean.

## Supplier citations

Every section below exists on main at the heading cited (checked again in this pass); "read" means
I read the statement used in this pass, "round 1" that the statement was read by the first-round
passes and only its heading was confirmed now.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §§1.1, 1.3, 3.1, 3.5, 8.1 | DGFloer §§6.0, 6.2, 6.3 | yes | yes | round 1 |
| Conventions | ContactGeometry §6.4 | yes | yes | read: sign adapter `λ_D = −λ` |
| §§1.2–1.4, 2.2–2.3 | ContactGeometry Layer 2, §§2.2, 4.1, 4.3, 5.3, 5.4 | yes | yes | round 1 |
| §1.3 | ContactGeometry §2.2 | yes | yes | read: flows of contact Hamiltonian fields `X_H`, `φₜ^*α = gₜ α`, and the converse that a field whose flow preserves `ξ` is `X_(α(X))`; this is the notion of contact vector field on `∂∞X` that the bijection of §1.3 uses |
| §8.1 | ContactGeometry §5.3 | yes | yes | read: Legendrian immersions and embeddings, `ι^*α = 0`, and the contact lift in `J¹Q`; the handle model uses the definition, the lift of an exact sphere `V_j` with `λ|V_j = df` being the one-line check `d f − λ|V_j = 0` |
| §4.1 | ContactGeometry §5.6 | yes | yes | read: unit cosphere bundles and unit conormals |
| §§5.3, 6.6, 10.2–10.3 | ContactGeometry §§1.2, 3.2, 5.1, Layers 4–5 | yes | yes | round 1 |
| Conventions, §§1.5, 5.1, 6.1, 8.1, 9.5 | CotangentLagrangian §§1.2, 2.2, 2.3 | yes | yes | round 1 |
| §2.1 | HeegaardFloer §1.0a | yes | yes | read: stable manifolds at hyperbolic zeros of `C^k` fields, with injectively immersed ball parametrizations |
| §§6.1–6.3 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes | round 1 |
| §6.2 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes | read: §4.1 compatible and tame `J` and `J`-holomorphic maps; §5.1 cylindrical compatible `J` with `dρ∘J = −λ` on the end of a finite-type Liouville completion, compact exact Lagrangians; §5.2 the strip equation and the signed strip complex, which the two Checks of §6.2 compare with |
| §2.1 | MorseTheory §§1.2, 3.2; CerfTheory §3.1 | yes | yes | round 1 |
| §§2.2, 3.5 | GeometricTopology §1.3; CerfTheory §3.2 | yes | yes | round 1 |
| §§5.1, 5.2, 5.4 | CharacteristicClasses §3.2; AlgebraicTopology §8.8c | yes | yes | round 1 |
| §§5.2, 6.2, 6.3, 6.5, 8.2 | FukayaTheory Conventions, FK1.1, FK2.1, FK2.1a, Layer 9 | yes | yes | round 1 |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | yes | round 1 |
| §5.4 | CalibratedGeometry §5.2 | yes | yes | read: "State the unoriented quotient `U(n)/O(n)` separately" |
| §5.4 | TopologicalKTheory T1.6a | yes | yes | round 1 |
| §5.4 | GeneralizedCohomology §§2.4, 2.8, 4.5 | yes | yes | round 1 |
| §5.4 | GeneralizedCohomology §4.0 | yes | yes | read: first-column fibration, `Sp(r)` connected and simply connected |
| §5.4 | GeneralizedCohomology §5.4 | yes | yes | read: connective `ku`, `ko` from bipermutative categories |
| §§6.5, 6.7, 6.8, 7.1, 8.2 | DGAInfinity §§2.3, 2.4, 5.2, 7.3 | yes | yes | §2.4 read; others round 1 |
| §7.1 | DGAInfinity §2.5 | addition of this package | yes | `2.5` is free after §2.4 on main; the only "2.5" in the supplier is a section of a source (line 1319) |
| Conventions, §9.1 | EnhancedDerivedSheaves E1.3, E1.4; TopologicalSheafCohomology §0.1; Hyperfunctions §0.1 | yes | yes | round 1 |
| §10.1 | EnhancedDerivedSheaves E0.5, Layer E2 | yes | yes | read |
| §10.1 | EnhancedDerivedSheaves E2.10 | addition of this package | yes | `E2.10` is free after E2.9; sheafification, stalks and the unit on stalks are what §§10.1 and 10.3 use |
| §§10.1, 10.2 | GeneralizedCohomology §2.11 | yes | yes | read: stable quotient `C/D` with universal property and mapping formula (lines 1691–1694, 1901); cores, straightening |
| §10.2 | GeneralizedCohomology §2.8 | yes | yes | round 1 |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | round 1 |
| Downstream consumers | DGAInfinity §5.5; EnhancedDerivedSheaves E0.8 | yes | yes | read (E0.8: `κ`-compact objects) |
| addition 2.5 | DGAInfinity Conventions 5, 8, §§0.2, 2.3; Tau Ceti `TauCeti.tensorEnrichedCategory` | yes | yes | the declaration is in `TauCeti/CategoryTheory/Enriched/TensorProduct.lean` |
| addition E2.10 | EnhancedDerivedSheaves §§E0.2–E0.5, E0.8, E2.7, E3.2 | yes | yes | read; E0.8 for the definitions only, presentability of `Cat∞` from HTT |
| addition E2.10 | EnhancedDerivedSheaves §E3.1 | yes | yes on a poset of open sets; see C02 for a general site | read |
| addition E2.10 | GeneralizedCohomology §G2.11 | yes | yes | read; "G2.11" is the supplier's own label of §2.11 |

Dependency check, run on the package README with the merge order:
`depcheck: 33 roadmaps, 132 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

## Verified sound

- Declarations read: 9 of 9, each against its elaborated type and its README statement; pinned
  definitions opened: `IsLiouvilleDomain`, `IsLiouvilleCompletion`, `flowOf`, the `Bundle`-scoped
  norm instance of `RiemannianBundle`, `SymplecticForm.orthogonal`, `IsLagrangian`, `lerayForm`,
  `lerayGraphMap`, `lerayGraphForm`, `lerayForm_mk_eq_lerayGraphForm`.
- Targets read: every line of the README (40 sections in Layers 1–10, Conventions, consumers,
  scope, contracts, references), both addition units and `additions.json` (layer headings and ids
  agree with the suppliers on main).
- Checks tested by computation: about 55; the tables give the values. None false, none vacuous.
- Definitions compared with their sources hypothesis by hypothesis in this pass: Liouville and
  Weinstein manifolds (HS26 §2.3), Weinstein domains and Lefschetz data (GiP17 Definitions 1.4, 1.8,
  1.9), Liouville sectors and inclusions (GPS20 Definition 2.4), sutured domains and stops (GPS20
  Definitions 2.14, 2.33), exact Morse fibrations (Sei01 §(2a)–(2b)), decorated posets (GPS20
  §3.8), thimble-like Lagrangians (GPS24a Definition 8.19), grading/orientation data (GPS24b §5.3;
  CKNS Definition 3.5). All agree except the one of S01.
- Locators verified in the texts in this pass: 58, chosen among those the first round left
  unopened or read by one pass only. AS10 Lemma 3.12, (3.40), Remark 3.13; Syl19 Definitions 2.3,
  2.5; GPS20 Example 2.7, Remark 2.8, Lemmas 2.5, 2.11, (2.10), Definitions 2.14, 2.33, 2.42,
  Proposition 2.28, §2.7 with (2.16)–(2.17), Remarks 2.29–2.30, Lemmas 2.31–2.32, 2.43–2.44, §3.8,
  Lemma 3.42; GPS24a §1.3 (cocores), Definitions 2.9, 2.11, 2.15, 2.20, 2.25, 2.31, §5.3 (handle
  description), Lemma 7.2, (7.7)–(7.9), §8.3, Definition 8.19, footnotes 4 and 5; HS26 §2.3; GiP17 Definitions 1.4, 1.8, 1.9; Sei01 §(2a),
  §(2b); GPS20 Definition 2.4; GPS24b Theorem
  1.1, Lemma 4.9, Proposition 4.10, §5.3, Remark 5.2; CKNS Definition 3.5, Remark 3.6, Lemma 3.7,
  Definition 3.8, Theorem 4.26, Lemmas A.1, A.2, Proposition A.3; NS20 Remark 6.1; HS26 §2.4; HTT
  Propositions 5.5.3.6, A.3.7.6 with their printed pages. The question the first round left open
  is settled: the support of the cylindrizing isotopy near `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)` is stated
  at the start of GPS24a §8.3.
- Sibling citations checked: 61 section headings on main, 16 statements read (table above).
- Ownership: sectors, stops, microsupport, `U/O` and sheaves of ∞-categories were searched for by
  object on main and at the open heads; no owner on main. One open pull request that adds new
  ∞-category roadmaps has, in PresentableInfinityCategories §5.4.2, the presentability of
  `Cat∞(𝒦)`, whose case `𝒦 = ∅` is `Cat∞`; it is not on main and not in the merge order, so E2.10,
  added to a roadmap on main, is the earlier owner and nothing changes here.
- Scope claims about siblings: SchemeAndStackFoundations §1.18 is on stacks in groupoids;
  RealAnalyticGeometry says subanalytic sets are outside it (its lines 8 and 1994).
- Policy: no pull-request number, process narrative, machine path, `lemma`, `set_option`, sorry'd
  data, gap token or "must provide" line in the README, the Lean file or the units.

## Not verifiable

- KS90 (uncertified): its five locators were not read; the parity formula and the Leray comparison
  it is cited for were proved independently above.
- GS26 §1 and §8.3: not opened; they support one line of Downstream consumers.
- Gui23, Sei00, Eli18 and Lyu15, and the locators of Sei01 and GiP17 other than those listed above:
  not reopened in this pass; the first-round passes read them, and the head changed none of the
  sentences that cite them.
- The statements behind the rows marked "round 1" in the table were not reread.
- No Lean was elaborated in this pass (read-only); the typed statements were read against the
  elaborated signatures supplied with the head.
- The open pull request with PresentableInfinityCategories is not among the heads given for this
  pass in full; only its §5.4 was read.

## Source issues

- **Error** in GPS24b at Remark 5.2, printed pp. 37–38: the source says the shift of ℤ and the sign automorphism identify the Picard space of ℤ with a product, as infinite loop spaces; it should be as spaces only, the symmetry of the shifted unit being −1; affects a stated result.
- **Misprint** in NS20 at Remark 6.1, printed p. 27: the source says the morphism induced by pullback along the discrete space goes from sheaves on the discrete space to sheaves on the manifold; it should go the other way; affects nothing.
- **Misprint** in CKNS at Remark 3.6, printed p. 8: the source says the fibre sequence that splits as spaces only involves the 1-truncation of U/O; it should be the 1-truncation of its loop space, with homotopy groups ℤ and ℤ/2; affects nothing.

Source independence: 14 passages compared with 10 sources (GPS20, GPS24a, GPS24b, NS20, CKNS, AS10, HTT, HS26, Sei01, GiP17), none shared beyond formulas, standard names and hypothesis lists of at most five words; largest share GPS24a, 81 of 326 mentions of a source key; contents compared with GPS24a (§§1–12): independent, no run of layers maps onto a run of its sections.

Research link: The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; it rests on the README's Summary and on those texts as read.

## For the human reviewers

- **Scope.** The README states no research theorem as a target (Summary, lines 8–10); the five consuming roadmaps of Downstream consumers (lines 1647–1664) exist neither on main nor at an open head.
- **Licence.** Gui23 and NS20 are cited as arXiv preprints only (References, lines 1967–1970); HTT is cited from the author's PDF of 2017 with printed pages; KS90 is uncertified, cited by locator at five places.
- **Not tested.** GS26 was not opened in either round; the wording comparison did not cover it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cae774a1acfd07c37517be43f86244d80e880440", "job": "RT-WrappedFukayaCategoriesDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
