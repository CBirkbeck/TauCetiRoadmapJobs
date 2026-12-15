<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34715#issuecomment-7722699800 -->
Red team round 2 pass a (claude) of 32f0e22

Verdict: needs_changes

**Source independence:** 26 passages compared with 9 sources, none shared beyond formulas and standard names; largest share GGKW17, 36 of 164 citations; contents compared with GGKW17: independent (its §2.1, §2.2, §2.3, §2.5 feed 3.3, 3.1, 3.2 and 4.2–4.3 in another order, its §2.4 and §§3–7 have no counterpart, and Layers 1–2 and 5–9 have none there).

**Research link:** Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019) and KLP17 state their characterisations of Anosov representations; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). Rests on the sources read at the locators above.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sentence of 9.1 that identifies `M^α_L(H, V)` with the moduli sets of BCGGO24 and GGM09 is false for GGM09's set and unsupported for disconnected `H`

   A reader who formalises a paper on `G^ℝ`-Higgs bundles is told (9.1, lines 1433–1436) that, over
   `ℂ` and for `α = 0`, the set of isomorphism classes of α-polystable pairs "is the moduli set of
   BCGGO24, §6.1, p. 40 … and of GGM09, §3.2, p. 25, isomorphism classes of polystable objects of a
   fixed topological class". Two things fail.

   First, GGM09's set is `M_d(G)`: after "Henceforth, we shall assume that G is connected" it fixes
   `d ∈ π₁(G)` and takes the polystable `G`-Higgs bundles (twisted by the canonical bundle) with
   `c(E) = d` (GGM09 lines 1115–1119, printed p. 25). `M^0_L(H, 𝔭^ℂ)` of 9.1 has no class fixed. For
   `G^ℝ = SL₂(ℝ)` the pairs `(M, 0)` with `deg M = 0` and the uniformising pairs with
   `deg M = g − 1` both lie in it, in different classes `d`. So it is the disjoint union of the
   `M_d(G)`, for connected `G^ℝ` and `L = ω_X`, not one of them. The existence item of 9.2 (line
   1493) states these hypotheses; 9.1 dropped them.

   Second, that polystability here is polystability there is the dictionary item of 8.1, which is
   stated "for connected `H`" only (line 1361). BCGGO24, §6.1 does not assume its group connected
   (BCGGO24 line 1943; the moduli set is at lines 2000–2004), and its real forms include groups whose maximal compact subgroup is
   disconnected, so for those `G^ℝ` the roadmap has no statement that the two polystability
   conditions agree, and the sentence of 9.1 uses one.

   Smallest repair, tested on `SL₂(ℝ)`: "Over `ℂ`, for `α = 0` and `H` connected (8.1, dictionary),
   this is BCGGO24's set of gauge orbits of polystable `L`-twisted `G^ℝ`-Higgs bundles (§6.1, p. 40);
   for connected `G^ℝ` and `L = ω_X` it is the disjoint union, over the topological classes `d`, of
   the sets `M_d(G)` of GGM09, §3.2, p. 25." Alternatively extend the dictionary of 8.1 to BCGGO24's
   Definition 6.1 without connectedness (the real-cocharacter item already treats disconnected `H`)
   and keep only the correction about `d`.

2. **F02** (P2) The second cited consequence of DGK24, Corollary 4.10(3), in 5.4 lacks "nonempty", and the roadmap's own parabolic Check refutes it as written

   In 5.4 (lines 1028–1029): "if `Γ` acts cocompactly on a closed convex subset of `Ω` containing
   `C^cor_Ω(Γ)`, the action is convex cocompact". Take the parabolic cyclic subgroup of `PO(2, 1)`
   of the third Check of the same section (lines 1045–1047): `Λ^orb = {p}`, `C^cor = B ∩ {p} = ∅`.
   The empty set is a closed convex subset of `B` (it lies in a chart and its image is convex, for
   `dim V ≥ 1`), it contains `C^cor = ∅`, and `Γ` acts cocompactly on it (`Γ·∅ = ∅`; a Check of
   CoarseGeometryOfGroupsDictionary §2.2 records that the action on the empty space is cocompact,
   with `K = ∅`). The
   item then concludes that the action is convex cocompact, and the Check says it is not, "although
   the empty set has compact quotient". The source has the same omission (DGK24 lines 1467–1469,
   Corollary 4.10: "some closed convex subset C of Ω", where a nonempty `C` is meant: its proof takes
   `y ∈ C`), and it was carried over. The neighbouring item from DGK24, Remark 1.2 (line 1033) does
   say "nonempty".

   Smallest repair: "if `Γ` acts cocompactly on a nonempty closed convex subset of `Ω` containing
   `C^cor_Ω(Γ)`". With `C ≠ ∅` the parabolic example no longer applies, and the
   conclusion `C^cor ≠ ∅` holds: `C` is not compact, because `Γ` is infinite and acts properly
   discontinuously (2.4); translates of a ray of `C` by elements of `Γ` then converge to a line of
   `C` with both ends in the ideal boundary of `C`, which is `Λ^orb` by the source's part (3); and
   the open segment between two such ends lies in `Ω`. A parabolic cyclic group has one limit point,
   so it acts cocompactly on no nonempty closed convex subset of `B`.

Two findings (both P2), two small corrections. Every finding of round 1 is repaired, and no repair
introduced an error. Every line of `packages/HigherTeichmullerTheoryDictionary/README.md` (1791
lines), of `Suggested.lean` (238 lines) and of the supplier addition
`additions/associated-coefficient-change-of-group.md` was read again.

## Round 1, finding by finding

| round-1 remark | state at this head | witness (README line) |
| --- | --- | --- |
| pass a, F01 (P2): conjugation invariance of the Anosov locus asserted for every `G` | repaired | 4.4, lines 845–846: "invariant under precomposition with automorphisms of `Γ`, and, for `G` in the class of GGKW17 (3.2), under conjugation by `G` (4.1)". 4.1 (lines 684–686) supplies exactly this; the automorphism half uses only word lengths |
| pass a, F02 (P2): closed-hemisphere Check false for `dim V = 1` | repaired | 1.2, lines 264–267: "For `dim V ≥ 2`, the closed hemisphere … For `dim V = 1`, `ker f = 0` and it is the single ray on which `f > 0`, which is properly convex." Recomputed: `V = ℝ`, `f = id`: `{[1]₊}`, closed, no antipodal pair; `V = ℝ²`, `f = e₁*`: contains `[±e₂]₊` |
| pass a, C01: page of LWW26 | repaired | line 1536: "LWW26, §1, p. 5" |
| pass a, C02: "`Θ = Π`" said of three papers | repaired | lines 1536–1538: only LWW26 keeps "with `Θ = Π`" |
| pass a, N01 and pass b, N01: generated instance names | repaired | lines 184–186, 212, 1669–1672: the instances are named by their statements and file; the two unnamed instances are in `TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean` (`instance : IsTopologicalGroup PGL(n, R)`, `instance [T2Space R] : T3Space PGL(n, R)`) |
| pass b, C01: the action of `PGL_d` is in Mathlib | repaired | lines 180–194. Opened at the pin: `instance : MulAction PGL(ι, K) (ℙ K (ι → K)) := mulActionOfGL …` and `PGL.mk_smul_mk` in `Mathlib/LinearAlgebra/Projectivization/Action.lean`; no `ContinuousSMul` for `PGL` in either library, so "what remains is the joint continuity" is true |
| pass b, C02: junk `k` | repaired | lines 668–671 and the two docstrings. Recomputed: `k = 0`: `log(σ_1/σ_1) = 0`; `k = d`: `log(σ_d/0) = log 0 = 0`; `k > d`: `log(0/0) = 0`; so the condition is `c·|γ|_S ≤ C`, bounded word length |
| pass b, N02: `B(1, 1) = 1` in the `O(2)` Check | repaired | line 1286 |
| pass b, N03: non-archimedean conjugation Check | repaired, and correct | lines 719–724. Recomputed: `hg = [[ϖ, ϖ⁻²], [0, ϖ⁻¹]]`, `hgh⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]`, entry valuations `1, −2, −1`, determinant `1`, exponents `(−2, 2)`, `ν_1 = 4`; `a_0` moves by at most `|a_0(h)| + |a_0(h⁻¹)| = 2` |

## C01 — 2.2 and 2.3 cite BV25, Definitions 3.5–3.9, for subsets of `ℙ(V)`, and BV25 states them in the sphere of rays

BV25, §3.1 works throughout in `S^d` ("convex subsets of S^d, the sphere of rays", BV25 line
826–827), and its Definition 3.5 is for a convex set with nonempty interior, not a properly convex
one. 1.2 and 2.4 say so for Definitions 3.1 and 3.10; 2.2 (line 332) and 2.3 (lines 366–370) do
not, and a reader comparing with the source finds a different ambient space. One clause would do:
"BV25 states these for subsets of `S(V)`; for a properly convex `K ⊆ ℙ(V)` they are transported
by either of the two lifts of 1.2". The transported notions agree (a hyperplane of `S(V)` is the
preimage of one of `ℙ(V)`, and `π` is a homeomorphism from each lift onto `K̄`).

## C02 — The locator of Yu23 in the consumers list is the first page of its §3, not the place where Higgs bundles occur

Line 1543 gives "Yu23, §3, p. 13" for a paper that "use[s] §§7.1, 8.1 and 9.2". Page 13 opens §3
with notation for Levi subgroups (Yu23 lines 608–630). The stack of Higgs bundles, the stability
condition by slopes of invariant subbundles and the coarse moduli scheme are in §3.2.3, printed
p. 16 (Yu23 lines 771–783; the footer of that page prints 16). Write "Yu23, §3.2.3, p. 16".
S16, §6, p. 22 is right (S16 lines 1731, 1750–1760: stable Higgs sheaves by slopes, the stack
`Higgs^st_{r,d}`).

## The pass, statement by statement

`Suggested.lean`: 20 declarations, no `variable` block; each elaborated type compared with its
README statement, no difference.

| declaration | section | instances tried, values on each side | result |
| --- | --- | --- | --- |
| `IsProjConvex`, `IsProperlyConvex`, `coneProjectivization` | 1.2 | `Ω = ∅`, `V ≠ 0`: a nonzero `f` exists, image `∅` convex: true; `V = 0`: no `f ≠ 0`: false; `normalizedRep f x = (f x.rep)⁻¹ • x.rep` is `0` off the chart, and the definition asks `Ω ⊆ linearProjectionDomain f` | as README |
| `isProperlyConvex_iff_exists_convexCone` | 1.2 | `Ω = ∅`: both sides true (`C = ⊥`); `dim V = 1`, `Ω` the point: `C = (0, ∞)`, closure `[0, ∞)` salient (`Salient` exempts `0`); `C = {x₀ > 0, x₁ > 0} ⊂ ℝ³`: closure contains `±e₂`, `ℙ(C)` has closure a closed half-plane with its line at infinity, not in a chart: both false; `C = {0}`: `ℙ(C) = ∅` | true |
| `IsSupportingHyperplane`, `face`, `IsExtremalPoint`, `IsStrictlyConvex` | 2.2, 2.3 | stadium at `(1, 1)`: tangent of the right circle is `y = 1`, one supporting line, face the top side; `Δ` at `[e₀]`: `a x₁ + b x₂`, `a, b ≥ 0`, face `{[e₀]}`; closed segment in `ℙ(ℝ³)` (empty interior): every `φ` through `ξ` supports, face `{ξ}`, so the predicates need `hint` in the theorems, which have it | as README |
| `isLeast_normalizedRep_image_face` | 2.3 | Mathlib's `IsExposed ℝ A ∅` holds, but `ξ̃ ∈ B` excludes it; `l` constant on the image gives `B` the whole image `⊇` face; `l` not constant: `l − l(ξ̃)·f ≤ 0` on the cone, nonzero, zero at `ξ̃`, cannot vanish at an interior point; `dim V = 2`: `K` an arc, face of an endpoint is the endpoint | true |
| `isExtremalPoint_iff_mem_exposedPoints` | 2.3 | stadium junction: extreme, face a segment, not exposed: both sides false; ball: both true | true |
| `isStrictlyConvex_iff_eq_of_segment_subset` | 2.3 | `dim V = 1`: frontier empty, left vacuous, right vacuous (`segment a b ∋ a`); `Δ`: edge refutes both | true |
| `singularValueGap` | 3.2 | `diag(3, 1/3)`, `k = 1`: values at `0, 1` are `3, 1/3`, gap `log 9`; `k = 0, 2, 3`: `0`; `d = 0`: `0` | as README |
| `IsCartanExponents`, `exponentGap` | 3.2 | `diag(ϖ, ϖ⁻¹)`: `(−1, 1)`, `exponentGap a 1 = a_1 − a_0 = 2`; `k = 0`, `k = d`: `0`; the membership clause is that of `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow` (opened: same double coset, same `diagGL fun i ↦ π ^ a i`) | as README |
| `IsKAnosov`, `IsIntegralKAnosov` | 4.1 | `ℤ`, `diag(2, 1/2)`: `2|n| log 2`; `u_n`: `σ_1² + σ_2² = n² + 2`, `σ_1σ_2 = 1`, gap `2 log|n| + o(1)`: fails; `Group.Generators.wordLength` is the least length of a word in letters and inverses (opened), so `|γ⁻¹| = |γ|` | as README |
| `isKAnosov_iff_of_generators`, `isIntegralKAnosov_iff_of_generators` | 4.1 | `S = {1}`, `S′ = {2, 3}` on `ℤ`: `m = |1|_{S′} = 2` one way and `max(|2|, |3|) = 3` the other, constants `(c/2, C)` and `(c/3, C)`; `ι` empty: `Γ` trivial; without `Finite`: family of all elements gives length `≤ 1` and the statement would fail, the hypothesis is present | true |
| `isKAnosov_conj_iff`, `isIntegralKAnosov_conj_iff` | 4.1 | real: `h = diag(2, 1/2)`, `u_n ↦ u_{4n}`, gap moves by `→ 4 log 2 ≤ 2 log(‖h‖‖h⁻¹‖) = 4 log 2`; integral: the Check above, `2 ≤ 4`; `ϖ` not a uniformiser would make exponents exist only on a set conjugation moves, and `hϖ₀`, `hϖ` are present | true |

README (all 24 targets; instances beyond those of the table above and of the round-1 table).

| statement | instances tried, values | result |
| --- | --- | --- |
| 1.2 chart independence | `Ω` convex in `A_f`, disjoint from the hyperplane of `g`: a convex set missing an affine hyperplane lies on one side, and the change of chart is projective there | true |
| 2.1 hulls | `A = ∅`: `conv = ∅ = ℙ(∅)`; two vertices of `Δ`: `Δ ∩ edge = ∅` | true |
| 2.4 `Aut(K)` | `n = 3`, cone symmetric under `x₁ ↦ −x₁`: the `K`-preserving lift `diag(1, −1, 1)` has determinant `−1`, index two occurs; scalar in `SL(V)` preserving `K`: `c > 0`, `cⁿ = 1`, `c = 1` | true |
| 2.4 route | `‖g_n⁻¹‖ ≥ 1/‖g_n‖ = 1` so `c ∈ [0, 1]`; `t = lim` of bounded `t_n > 0`; `h ỹ = c x̃/t = 0` | true |
| 3.1 against the supplier | `Q_{α₂}` is of type `{α₂}`, "stabilizer of a line" in the supplier's §4.4 Check; `L = Q ∩ Θ(Q)` (§4.3); big cell open dense (§3.3), translated by `w₀` it is the `P⁻`-orbit of the base point | agree |
| 3.2 against the supplier | `d_𝔞(g·o, h·o)` is the `𝔞̄⁺`-part of `g⁻¹h`, so `μ(g) = d_𝔞(o, g·o)`; `μ(g⁻¹) = d_𝔞(g·o, o) = −w₀ μ(g)` | agree |
| 3.3 Check | `φ_{−t}(s, −) = (s + t, −) = ι̂φ_t(s, +)`; `m = (s, −)`, `t_n → +∞`: `γ_n ≈ −t_n → −∞ = τ⁺(s, −)` | true |
| 4.2 Check | base points `ℝe₁ ∈ F_Π`, `ℝe₂ ∈ F_Π⁻`; `ρ(1)` attracts to `ℝe₁` on both copies of `ℙ¹` | true |
| 4.3 | `‖e/4‖_{(s+1,+)} = ‖e‖_{(s,+)}` forces `4^s`; backward flow `4^{s−t}`; GW12 Definition 2.10 has `E⁺` dilated by the forward flow | true |
| 5.1 bounded perturbation | `(x|y)_p ≥ d(p, x) − d(x, y)` from the definition of the supplier's Conventions | true |
| 5.2 | `g·i ↦ g gᵀ`: `Im = 1/(c² + d²)`, `Re = (ac + bd)/(c² + d²)`, `|z|² = (a² + b²)/(c² + d²)`; closure of the hull: `Γ·(C ∩ closure) = Γ·C ∩ closure` | true |
| 5.3 Checks | point of `B`: `x₀ ± x₁ ≠ 0`; `Γ_2`-orbit of `[1 : 1 : 1]`: edge limits have ratio `2^k`, `0` or `∞` | true |
| 5.4 | the three cited items against DGK24, Corollary 4.10 with `C = ∅` | S02 |
| 6.1 centre | central `z = z_s + z_k`, commuting; `z` real-diagonalisable makes `z_k` skew with real eigenvalues, `0`; the anisotropic central torus is compact, central, hence in `K` | true |
| 6.1 Check | `g·diag(1, −1)·g⁻¹ = [[1, −2], [0, −1]]` | true |
| 7.1 against the suppliers | SchemeAndStackFoundations §1.16 diagonal quotient with left actions is `(e·h, m) ∼ (e, h·m)` for `e·h = h⁻¹e`, which is AutomorphicBundles §0.4's `(t, v) ∼ (tg, ρ(g)⁻¹v)`; `picEquiv.symm [L] = Isom(O, L)` with `g·φ = φ∘g⁻¹`, i.e. `η·g = η∘g`, the frame torsor of §0.4's Check, so the weight-one bundle is `L` | agree |
| 7.2 | `2B(λ, β^∨) = ⟨β, λ⟩B(β^∨, β^∨)`; `GL_n`: `diag(z·1_r, 1)` and `diag(1_r, z⁻¹)` give `deg F ≤ μr` and `deg(W/F) ≥ μ(n − r)`, the same condition given `deg W = μn` | true |
| 8.1 vortices, `GL_n`, `O(2)` | `n·deg M ≤ nα`, `n ≥ 0` only when `φ ≠ 0`; Abel summation term by term; rescaled form: centre forces `deg W = μn`, then `a·Σ(a_i − ā)·deg gr_i ≤ 0` | true |
| 8.1 real cocharacters | `Z_V` is the kernel of the weight map on `X_*(Z)`, saturated, so `(Z_V ⊗ ℝ) ∩ X_*(T) = Z_V`; a larger stabiliser fixing all of `S` would fix the points of `U` | true |
| 8.1 dictionary against GGM09, Definition 2.9 | GGM09 tests polystability only for `χ` strictly antidominant and outside `ker(ρ|𝔷)`; here every test pair is to `P(λ)` itself (strict), and for `λ ∈ Z_V` the demand is empty (`P = L = H`, `V(λ)⁰ = V`) | agree for connected `H` |
| 9.1 identification with the sources | `SL₂(ℝ)`: classes `deg M = 0` and `deg M = g − 1` | S01 |
| 9.1, 9.2 Checks | line sub-bundles of a non-split extension of `O` by `O` have degree `≤ 0`; `n = 1`: `φ(t) ∈ H⁰(L) ⊗ k[t]` of weight `0`, constant | true |
| addition, §0.11 | `[tg, ρ′(f(g))⁻¹v] ↦ [[t, 1]·f(g), ρ′(f(g))⁻¹v] = [[t, 1], v]`; `χ = det`: `c·det(g)⁻¹·det(g)·η(e₁) ∧ ⋯`; the non-example gives `4g′⁻¹v ≠ g′⁻¹v` | true |

Headline theorems (README lines 21–35): the cone description (stated); the three face statements
(stated); independence of the generating family and conjugation invariance over `ℝ`, `ℂ` and a
discretely valued field (stated, four theorems); the comparison with the Cartan-projection
condition for `GL_d(ℝ)` and the stability statements of 8.1 (not statable, each named in the
module docstring with the missing carrier). No statable headline is absent. One-step probe: no
declaration restates a definition, follows from one library lemma or mirrors a Check.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 3.3, 4.2 | CoarseGeometryOfGroupsDictionary Conventions, §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3 | yes, in the board package (latest board commit dbc961b, later than the one round 1 read) | yes | hyperbolic group = finite `S` with `d_S` Gromov hyperbolic; `∂_S G = ∂(G, d_S)`; bordification topology; `∂ℤ` two points |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | `|g|_Q ≤ M·|g|_P`, `M = max_i |P.val i|_Q`, `P` finite |
| 2.4, 5.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes | yes | cocompact (`G·K = X`) and quotient-cocompact are distinct there |
| 5.1, 5.2 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 3.1, 3.2, 3.3 | yes | yes | extended product keeps `δ`; isometries act on `X̄` by homeomorphisms; `log(1 + √2)` cited from DK18; §3.3 needs geodesic and `δ ≥ 0` |
| Scope | CoarseGeometryOfGroupsDictionary §5.1 | yes | yes | accumulation points of orbits in `Y` |
| Conventions, 3.1 | RealSemisimpleLieGroups Conventions, §§3.3, 4.2, 4.3, 4.4 | yes | yes | read in full this round |
| 3.2 | RealSemisimpleLieGroups §5.5 | yes | yes | read in full; no triangle inequality, as 3.2 and 4.4 now allow for |
| 6.1, Scope | RealSemisimpleLieGroups §§5.3, 5.4 | yes | yes | §5.4: conjugacy of maximal compact subgroups; statement not reread line by line this round |
| Conventions, 3.1, 3.2 | LieGroups Layer 9 (§§9.2, 9.4, 9.5), the roadmap `RepresentationTheory/LieGroups` | yes | yes | `CartanInvolution`, `IwasawaData`, `kakDecomposition`, singular values |
| 6.1 | LieGroups §§7.6, 7.7 | yes | yes | faithful unitary representation, Zariski closure |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes | "Slices, quotients and homogeneous spaces" |
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier`, finite-dimensional inner product space |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | `IsGeodesicallyConvexSet`, range of a geodesic line; convex subsets; `riemDist` on the positive definite cone |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | connected `𝐆`, open `G^ℝ`; `O(N)`, `Sym`, `K exp(𝔭)` |
| Conventions, 7.1, 7.2 | SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, Layer 3, §3.3 | yes | yes | §§1.15, 1.16 and the Layer 3 conventions read in full; `qcoh_fpqc_descent`, `picEquiv`, `pushforwardTorsor`, `vectorBundleDegree` present |
| 9.1, 9.2 | SchemeAndStackFoundations §§1.18, 1.23, 3.7 | yes | yes | §1.23 read in full: coarse = categorical and bijective on points over algebraically closed fields; `IsUniform` |
| Conventions, 7.1, 7.2, 8.1 | AutomorphicBundles §0.4 | yes | yes | read in full; flat affine `G`, fpqc torsor, finite locally free `V`; six `associatedCoefficient_*` items |
| 7.1, 7.2, 8.1 | AutomorphicBundles §0.11 | the package's addition | yes | Layer 0 ends with `### 0.10`; the two "§0.11" of that README follow ShimuraCompactifications by name |
| 0.11 (addition) | AutomorphicBundles §0.4; SchemeAndStackFoundations §§1.1, 1.1a, 1.16 | yes | yes | `contractedProduct_trivial`, `pushforwardTorsor` in §1.16 |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | headings and subject; used for `H⁰` |
| Scope | ProbabilisticAndMetricNumberTheoryPartII §3.3 | yes | yes | `log(β/α)` |

The addition: it belongs to AutomorphicBundles Layer 0 and takes the next free id; it is stated for
flat affine group schemes and fpqc torsors as §0.4 is; it has a `*Needs:*` line, no record line
and no source line, and its three statements follow by descent along `π` from
`associatedCoefficient_pullback`, visibly in its route. No remark.

Dependency check, as run:

    depcheck: 27 roadmaps, 118 edges, 0 problem(s)

## Verified sound

- Declarations read: 20 of 20 (12 definitions with real bodies, 8 theorems). No `set_option`, no
  `lemma`, no sorry'd data, own namespace.
- Targets read: 24 of 24, with the Conventions, scope and contracts.
- Locators opened this round: about 40, chosen to cover what round 1 left open: BV25 Definitions
  3.1–3.6, 3.8–3.10, 3.12; GGM09 Definitions 2.7–2.9, 3.1, (3.23), Remark 3.2, §3.2, Theorem 3.4,
  Remark 3.5; BCGGO24 Definitions 5.1, 5.2, 6.1, Example 5.3, (6.1), p. 39 degree, p. 40 moduli
  set, Remark 6.6; DGK24 Corollary 4.10 and pp. 7–8; GGKW17 §2.2, Definition 2.10; KLP17 Theorem
  1.1, Remark 1.2 and its standing hypothesis (connected, finite centre: KLP17 line 591); BPS19
  §8.5 and Theorem 8.4; S16 §6; Yu23 §3. One locator imprecise (C02).
- Checks recomputed: every Check bullet with a computed value; one cited item refuted by a Check
  of its own section (S02).
- Supplier citations: 22 rows, all found and stating what is used.
- Pinned declarations opened: all Tau Ceti names of "From Tau Ceti" (present under the cited
  namespaces; `TauCeti.instIsCATZeroSpace` is the instance for real inner product spaces), and
  Mathlib's `Group.Generators.wordLength`, `ConvexCone.Salient`, `ConvexCone.closure`,
  `Matrix.ProjGenLinGroup.mulActionOfGL`, `Projectivization.PGL.mk_smul_mk`.
- Policy: the change touches the package folder only; no process words, pull-request numbers,
  machine paths, extraction line numbers or gap wording in the README, the Lean file, the manifest
  or the addition.
- Ownership: nothing in the 29 open roadmaps given or on main states properly convex projective
  sets, Anosov representations, projective convex cocompactness or α-stability of twisted pairs.

## Not verifiable

- CoarseGeometryOfGroupsDictionary is a board package, not on main and not an open roadmap pull
  request; its cited sections were read at its latest board commit, and its own review is not
  closed, so ids and statements may still move.
- No Lean was run in this pass. The file has no `variable` or `include` line, so every binder of
  a declaration is in its own signature, and the comparison with the README was made on the
  signatures as written.
- GLW26, KLM24, LR24, GWZ20, SS26, Lab06, Tso26, LWW26, Lan14, GW12 and Kha26 were not reopened
  this round (round 1 verified them); Kha26 only at its definition of convex cocompactness.

## Source issues

- **Gap** in DGK24 at Corollary 4.10, pp. 27–28: the source says the conclusions hold when the group acts cocompactly on some closed convex subset; it should require that subset nonempty, since for a parabolic cyclic group the empty set qualifies; affects a stated result.
- **Misprint** in BCGGO24 at Definition 6.1, p. 39: the source says a pair is stable when the strict inequality holds for every element of the reduced subalgebra, zero included; it should exclude zero, where both sides vanish; affects a stated result.

## For the human reviewers

- Scope: the roadmap is a dictionary and proves no research theorem (README lines 3–6); its sources are 20 research papers, GGM09 cited as an arXiv preprint only.
- Scope: ten sections of CoarseGeometryOfGroupsDictionary are cited, and that roadmap exists only as a board package still under review.
- Licence: all 20 sources are recorded as open-repository copies in `packages/HigherTeichmullerTheoryDictionary/sources.toml`; nothing unsettled.

Source independence: 26 passages compared with 9 sources, none shared beyond formulas and standard names; largest share GGKW17, 36 of 164 citations; contents compared with GGKW17: independent (its §2.1, §2.2, §2.3, §2.5 feed 3.3, 3.1, 3.2 and 4.2–4.3 in another order, its §2.4 and §§3–7 have no counterpart, and Layers 1–2 and 5–9 have none there).

Research link: Layers 3–4 are the definitions in which GGKW17 (2017), BPS19 (2019) and KLP17 state their characterisations of Anosov representations; Layers 1–2 and 5 those of DGK24 and BV25 (2025); Layers 6–9 those of GGM09 and BCGGO24 (2024). Rests on the sources read at the locators above.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "32f0e22e3c29dfd9ca19ab7e00774c5eeb4ad568", "job": "RT-HigherTeichmullerTheoryDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
