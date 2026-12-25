# FIX-DESIGN-ToricLogarithmicAndTropicalGeometryDictionary~2: repair report

Review settled: `REV-DESIGN-ToricLogarithmicAndTropicalGeometryDictionary` (eight findings F01–F08, seven
small corrections C01–C07, three format notes N01–N03). Its adversarial table names the findings R01–R08;
they are F01–F08 here. Files changed: `packages/ToricLogarithmicAndTropicalGeometryDictionary/design/README.md`,
`packages/ToricLogarithmicAndTropicalGeometryDictionary/design/plan.json` (the targets and the `gaps` entry
whose statements changed) and `packages/ToricLogarithmicAndTropicalGeometryDictionary/sources.toml`
(locators and `cited_for` of six existing keys; no new work cited, no key added).

## F01 (P1) — applied

Old → new: Conventions "convex = `ConvexOn` on every cone, the convention of ConeComplexesAndSubdivisions"
→ "convex = `ConvexOn` the whole convex support `|Σ|` (maximum of the linear pieces); on a complete fan
ConeComplexesAndSubdivisions' absolute convexity, not its convexity over the complex". 3.4: the false
comparison bullet → the correct comparison plus an *Additive form* bullet with route; 4.4 cites 3.4.

Evidence. ConeComplexesAndSubdivisions §4.1 on main defines "convex over Σ" as `ConvexOn ℝ σ_a` on every
cell, and its own Check says `|x|` and `−|x|` are both convex over the complex of the complete fan of ℝ;
its Conventions name convexity on the whole space "absolute". So `min(0, x)` passed the old wording:
it is linear on each ray. It is not `ConvexOn ℝ`: `min(0, 0) = 0 > −½ = ½(min(0, 1) + min(0, −1))`.
Gross–Siebert's `φ_v ≥ l_σ` (GS I, Definition 1.47) is equivalent to `ConvexOn` the convex support. On a
convex domain, a piecewise linear function that dominates its pieces is their maximum. Conversely, a convex
function dominates the linear function it agrees with on a full-dimensional cone.

The additive form is now proved in 3.4 on the convex support, by the route of ConeComplexesAndSubdivisions
§4.1. Suppose `m + m′` lies in a maximal cone σ. Then `φ_v(m + m′) = l_σ(m) + l_σ(m′) ≤ φ_v(m) + φ_v(m′)`.
Equality forces `φ_v = l_σ` at m and m′, which strict convexity allows only on σ. 4.4 used that roadmap's
§4.1 additive form, which is stated for cells of a subdivision of a cone complex. `|Σ_v| = Λ_(v,ℝ)` at an
interior vertex is no such cell. 4.4 now cites 3.4, and ConeComplexesAndSubdivisions §4.1 leaves 4.4's
*Needs* line, its Dependencies sentence and its plan prerequisites. The toric-monoid bullet of 4.4 is
re-derived from the additive form.

Pattern: every use of convexity was searched (`ConvexOn`, "convex", §4.1). The Conventions, the 3.4
bullet and the two bullets of 4.4 were the occurrences; 3.4's Checks and the §7.3 comparison (stated for
`−ψ` convex on all of V) were already in the absolute sense. `ConvexOn` is now listed under
`### From Mathlib` and on 3.4's *Needs* line. C05, which concerns the same object, is applied here (`C_v`
over `|Σ_v|`).

## F02 (P2) — applied

Old → new: 3.6 "`Δ_ρ(τ)` is a face of `Δ(ρ)`…" and "the normal fan of ρ refines that of `Δ(ρ)`" → both
prefixed "If `(B, P)` is positive (3.5)", with GS I Remark 1.59 cited for the positive case. The
reviewer's hexagon is added as a negative-control Check. 3.6's *Needs* gains 3.5, and 3.2 for that Check.

Evidence. GS I Remark 1.59 (1) restricts the interest of these polytopes to the positive case, and (2)
derives the refinement "from these remarks" (gross-siebert-log-degeneration-data-i line 1608–1629).
Definition 1.58 asserts the face property in passing (line 1605–1607), but the hexagon refutes it without
positivity. I recomputed the example. The vertices are `(0,0), (1,0), (2,1), (2,2), (1,2), (0,1)` and
`a = 0, (1,0), (0,−1), 0, (−1,0), (0,1)`. Consecutive differences are `κ d` with
`κ = (1, −1, 1, 1, −1, 1)` along the edge directions `(1,0), (1,1), (0,1), (−1,0), (−1,−1), (0,−1)`.
`−a_i` lies in the corner cone at each vertex, so each `|Σ_(v_i)|` is convex: the union of
`cone(K_i, e₃)` and `cone(K_i, (−a_i, −1))` is convex exactly then. Along the vertical edges and faces of
the lower prism, the sheared and the unsheared fan structures induce the same quotient map `(y, t) ↦ y`
modulo the cell. So it is an integral tropical manifold with boundary in 3.2's form. Then
`Δ(ρ) = conv{±e₁, ±e₂}`. The cone of ρ's normal fan spanned by `(1,0)`, `(0,1)` contains the diamond's
normal ray `(1,1)`. The segment `(0,−1)`–`0` runs from a vertex of the diamond to its centre.

Pattern: the only consumer of the refinement is 4.3, which already assumes positivity and simplicity.
3.7 uses faces of elementary simplices, not this fact. The plan's 3.6 target gains both API entries with
the hypothesis and the hexagon test.

## F03 (P2) — applied

Old → new: 5.5 "the type `(G, g, σ, u)`" for any generalized cone complex → *simple* Σ defined (cones
injective into `|Σ|`); for simple Σ the type is `(G, g, σ, u)`, in general a *framed type* with arrows
`ι_xv : σ(v) → σ(x)`, up to cone automorphisms. 6.4 gives `Q_τ` by (2.16) and (2.31).

Evidence. ACGS assume `Σ(X)` simple for Definitions 2.24 and 2.31–2.33 (acgs-punctured-log-maps line
912–914 and 1190–1192). §2.6 drops the assumption with framed types (Definition 2.61, Proposition 2.59,
line 2110–2135). The basic monoid of a framed type is (2.31) in Proposition 2.64 (line 2200–2232), and it
depends on the framed type (line 2239–2242). Of the reviewer's two repairs I took the second, the general
one, because the principles ask for the general library and 5.4 already admits targets that are not
simple. With simplicity, the filed statement is the special case: there is at most one arrow between two
cones and no cone has a nontrivial automorphism, since arrows commute with the injective maps to `|Σ|`.
The nodal cubic is now a Check of 5.5. The quadrant's stratum is the node, a point, so no automorphism
exchanges the two boundary rays, and the two arrows give two distinct types with the same
`(G, g, σ, u)`.

Pattern: 6.4's bullets now say which of ACGS's facts hold without simplicity. Openness holds: §2.6.4
says the proof of Proposition 2.34 generalizes (line 2233–2235). The pull-back from a basic map, Proposition
2.35, is stated for simple `Σ(X)` only. 6.3 and 6.6 use global contact orders and global types, on which
the automorphism group acts trivially (line 2130–2134); they need no change. 6.4's *Needs* gains 5.4
(it names `Σ(X)`).

## F04 (P2) — applied

Old → new: 6.6 "its Artin fan relative to B", defined nowhere → 5.2 gains *Relative Artin fans*:
`𝒳 = B ×_(𝒜_B) 𝒜_X` for a square of strict morphisms `X → 𝒜_X` over `B → 𝒜_B`; for a log point,
`B → 𝒜_Q` from the identity of Q is strict. 6.6 cites 5.2. New Check: the node.

Evidence. ACGS §3 opens with exactly this square and the fibre product (acgs-punctured-log-maps line
2271–2285). 5.2's Artin fan `π₀(X/Log)` is Abramovich–Wise's Definition 2.3.2 (2), for log smooth schemes;
their Remark 2.3.5 warns that it does not extend (abramovich-wise-birational-invariance line 371–386).
The definition therefore takes the square as given, as ACGS do. I do not claim, unread, that the
Abramovich–Chen–Marcus–Wise Artin fan of a log point is `𝒜_Q`; the README only says that `B → 𝒜_Q` is
strict. That holds because B maps to the closed point of `𝒜_Q`, whose characteristic monoid is Q. The
node Check computes `𝒳 = [V(xy)/𝔾_m]` with weights `(1, −1)`. The fibre of `(x, y) ↦ xy` over the origin
with the trivial torsor reduces the `𝔾_m²`-torsor to the kernel of `(s, t) ↦ st`.

Pattern: "Artin fan of X" also occurs in 6.2's *Needs* (5.2, the Artin cones) and in the Scope list;
both stay. The plan's 5.2 and 6.6 statements now name the relative Artin fan.

## F05 (P2) — applied

Old → new: Conventions "Layers 5–6 work over arbitrary fs log schemes" → "the definitions are made over
arbitrary fs log schemes; the cited facts of Layer 6 carry their sources' hypotheses, stated with each".
6.4, 6.5 and 6.6 now state them: ACGS §1.7 for Propositions 2.34–2.35, GS13 §1 for Proposition 1.24, and
ACGS §3 for Theorem 3.10.

Evidence. ACGS §1.7 works over an algebraically closed field of characteristic 0, with B a log point or
log smooth over it (acgs-punctured-log-maps line 383–395). Footnote 7 says the hypothesis on B is used
only for Theorem 3.25 (line 412–414). I state it with Propositions 2.34–2.35 as part of the standing
conventions, which is weaker than claiming more. Theorem 3.10 assumes the head of §3: X → B locally of
finite type between separated, locally Noetherian fs log schemes, X connected, with the Artin-fan square
(line 2271–2285, 2576–2582). GS13 assumes Zariski log structures and X quasi-projective over S
(gross-siebert-log-gw line 140–143).

Pattern: I also checked the other cited facts of Layer 6. 6.2's Proposition 2.5 is stated for a fine log
scheme X (line 481–495); 6.2 allows log stacks. A clause now says that the construction uses only
`f^♭ : f^*M_X → M_(C°)`, which a log morphism to a log stack provides. 6.1 and 6.3 cite definitions only.

## F06 (P2) — applied

Old → new: 8.4 "for a good minimal dlt-model … the subcomplex … spanned by the components of minimal
weight (Nicaise–Xu, Theorem 3.3.3)" → "for `X_K` from a smooth proper family over a punctured k-curve
with `K_X` semi-ample, `Sk(X_K)` is the whole skeleton `Sk(𝒳)` of a good minimal dlt-model, the union
of the `Sk(X_K, ω_i)`".

Evidence. Nicaise–Xu, Theorem 3.3.3 (nicaise-xu-essential-skeleton line 467–475) gives `Sk(X_K) = Sk(𝒳)`
and (3.3.4). Their setting is (2.2.1)–(2.2.2): X smooth proper over `C ∖ {s}` with geometrically connected
fibres (line 150–162). Their models are over C because the MMP results need finite type (line 76–79). A
good minimal model is defined in (2.3.2) (line 204–205); `Sk(𝒳)` is that of the snc locus (3.1.2) (line
272–274), whose complex is the dual complex of `𝒳_(s,red)` (2.3.4) (line 213–221). Distinguishing
instance: take a genus-2 curve whose stable reduction is two elliptic curves `E₁`, `E₂` meeting in one
node, and `ω = (ω₁, 0)`. Its components of minimal weight are `{E₁}` (weight 1 on `E₁`, at least 2 on
`E₂`, Mustaţă–Nicaise normalisation). Theorem 3.3.3 gives the whole segment.

Pattern: the filed text carries the same sentence; its row is `corrected: F06`. The Tate-curve Check
agrees with both readings (constant weight) and is unchanged. 8.4's other sentences cite
Mustaţă–Nicaise correctly; the `sources.toml` locator of `nicaise-xu-essential-skeleton` now lists the
paragraphs used.

## F07 (P2) — applied differently

Old → new: 1.3 "Over ℂ … coarse space `X(Σ)` (Borisov–Chen–Smith, Proposition 3.7), cited" → "Prove
that for every ring R, `𝒳(Σ) → X(Σ, R)` is a coarse moduli space compatible with base change", with a
route through charts over every cone; over ℂ it is BCS Proposition 3.7. New Check: the zero cone of
`ℙ(1, 2)`.

Why differently: the suggested route through the charts of BCS Proposition 4.3 covers only cones of
dimension `d = rank N`. BCS Remark 4.4 needs every cone to lie in a d-dimensional one for those charts to
cover (borisov-chen-smith-toric-dm line 460–467, 542–543), and Σ need not be complete. For a cone σ, choose
rays J with the `b̄_i`, `ρ_i ⊆ σ` or `i ∈ J`, a basis of `N_ℚ`. The dual map from the remaining coordinates
`ℤ^(n−d) → DG(β)` is injective (an element of `N^*` vanishing on a basis of `N_ℚ` is 0), and its cokernel
is finite (ranks agree). So `G_Σ → 𝔾_m^(n−d)` is faithfully flat (GroupSchemesOverABase §1.4), with
finite diagonalizable kernel `K_σ`. The chart is `[(𝔸^(dim σ) × 𝔾_m^J)/K_σ]`. WeightedBlowUps §0.3 gives
the coarse space, compatibly with every base change. Its invariant monomials are `x^a` with
`a_i = f(b_i)`, `f ∈ σ^∨ ∩ N^*` (since `ker β^∨ = N^*`), so the coarse space is `Spec R[σ^∨ ∩ N^*]`.
These glue along faces. For d-dimensional σ, `K_σ` is BCS's `G_σ` (line 484–491). 1.3's *Needs* gains
GroupSchemesOverABase §1.4 and WeilConjectures §6.2.

Pattern: the Scope list "cited, not stated" now keeps only Deligne–Mumford over ℂ. The sentence "This
roadmap states no theorem of its sources" now reads "Beyond the basic facts stated with its definitions,
…", since it would otherwise contradict 1.3. The root-stack Check (`R[x^m]`) agrees with the route
(σ the ray, `J = ∅`, `K = μ_m`).

## F08 (P2) — applied

Old → new: 6.4's statement unchanged; the sentence "The puncture conditions do not enter" now gives the
reason: "the lengths of the punctured legs are determined by the vertex positions and the contact orders
through pre-stability (ACGS, the proof of Proposition 2.32 and the remark after Definition 2.33)". The
record is the `## Filed text` row `corrected: F08`.

Evidence. (2.16) involves only `V_η` and `ℓ_q` (acgs-punctured-log-maps line 1212–1219). The proof fixes
the punctured legs by pre-stability (line 1238–1241), and the remark after Definition 2.33 says punctures
play no role (line 1255–1257). The filed clause "and the puncture conditions" is therefore false, and the
README departs from it; the row below records this.

## Small corrections and format notes

All applied:

- C01: 4.1 `Λ_σ ∩ Λ_(σ′)` → `Λ_(σ∩σ′)` (GS-F (1.4), gross-siebert-real-affine-complex line 782–784).
- C02: the third Check of 2.2 now argues from `x₀` a nonzerodivisor and `R ≠ 0`.
- C03: the planned stacky-fan section uses Geraschenko–Satriano's sense (non-strict = any pair, strict
  among them; Definitions 2.4 and 2.15, line 207–208 and 301–302); its last item adds "N a lattice".
  The 1.1 Check now says "a stacky fan that is not strict"; the plan's `gaps` detail is changed to match.
- C04: 8.2's last Check names `1 + x⁻¹ + y⁻¹ = 0` and says that `1 + x + y = 0` has the reflected
  skeleton under TropicalAndBerkovichArithmetic §4.1's convention, which 8.2's *Needs* now lists.
- C05: 4.4 `C_v = {(m, h) : m ∈ |Σ_v|, h ≥ φ_v(m)}`.
- C06: 2.1 defines B-saturated modules (`H⁰_B(M) = 0`). Neither source defines the word; I took the sense
  their texts use (Berkesch–Erman–Smith, proof of Theorem 2.9: "B-saturated so `H⁰_B(M) = 0`", line 486;
  the ideal case, line 721), which agrees with the ideal case.
- C07: the 5.3 Check is the node `xy = 0` over `Spec(ℕ → k)`; the smoothing lives over `Spec(ℕ → k[t])`.
  The same correction was made in the Layer 5 Examples.
- N01: the first paragraph of 5.4 now opens from the diagram presentation of ConeComplexesAndSubdivisions
  §6.1. The content is the same.
- N02: Cox's sheafification cited as "§3, the construction before Proposition 3.1".
- N03: LogCalabiYauPairs §2.2 added to "Stated by other roadmaps and cited above".

## Checks run

Dependency check (`gate --candidate … --only ToricLogarithmicAndTropicalGeometryDictionary`):

```
candidate: ToricLogarithmicAndTropicalGeometryDictionary is not in the merge order yet; checked as if placed after NormalizedLinksAndModelFunctions (the intake inserts it when its design is accepted)
depcheck: 109 roadmaps, 504 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validator (`lanes.design.validate_plan`): no problems. `design_summary`: "8 layers, 36 targets, 120 tests,
1 gap (1 for suppliers)". The four new tests are the hexagon, the `ℙ(1, 2)` zero cone, the relative Artin
fan of the node and the nodal-cubic framed types. No line of the README has an odd number of backticks
(no code span is split across lines). A design has no `Suggested.lean`, so no elaboration was run.

## Adversarial pass (every statement added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, convexity | `min(0,x)`, `max(0,x)` on the fan of ℙ¹; `abs(x)`, `−abs(x)` | min: `0 > −½`; max: `0 ≤ ½`; `−abs`: `0 > −1` | new wording rejects `min`, `−abs`; old admitted both | F01 |
| 3.4, convexity at a vertex | interior vertex of ℝ; boundary vertex of `ℝ_(≥0)` | `min(0,x)`: `l = x` on `ℝ_(≤0)`, `0 < 1 = l(1)`, fails both readings; one cone: every `φ_v` convex in both | GS form agrees with `ConvexOn` on supp `Σ_v` | F01 |
| 3.4, additive form | `max(0,m)`; `max(0,a) + max(0,b)` on the fan of `ℙ¹ × ℙ¹` | `1 + 0 ≠ 0`; `(1,0)`, `(0,1)`: `1 + 1 = 2 = φ(1,1)`; `(1,0)`, `(−1,1)`: `1 + 1 ≠ 1 = φ(0,1)` | true | new |
| 4.4, `C_v` over supp `Σ_v` | boundary vertex, supp `Σ_v = ℝ_(≥0)`, `φ_v = 0` | new: `P_v = ℕ²`, `k[P_v]/(q) = k[x]` = fan ring of the ray; old: `P_v = ℤ × ℕ`, quotient `k[x^(±1)]` | old wrong at the boundary | C05 |
| 4.4, toric monoid | `φ_v = max(0, m)` | `φ(1) + φ(−1) = 1 > 0` | true | re-derived |
| 3.6, face and refinement | focus-focus segment (κ = 1); no monodromy (κ = 0); hexagon | segment `[0, d_ω]`, faces `{0}`, `{d_ω}`, normal fans equal; point; diamond, ray `(1,1)` inside cone((1,0),(0,1)), segment to centre | true for positive, false for the hexagon | F02 |
| 3.6, hexagon Check | corner cones at `v₁`, `v₂`, `v₄`, `v₅`; edge differences | `(−1,0)` in cone((−1,0),(1,1)); `(0,1)` in cone((−1,−1),(0,1)); `(1,0)` in cone((1,0),(−1,−1)); `(0,−1)` in cone((1,1),(0,−1)); κ = (1,−1,1,1,−1,1) | valid | new |
| 1.3, coarse space over R | root stack; `ℙ(1,2)` zero cone; `N = ℤ ⊕ ℤ/3`, `b = (1,0), (−1,0)`; R = 𝔽₂ | `R[x^m]`; `R[x₂^(±1)]` vs `R[x₁^(±2)]`; ray chart `[𝔸¹/μ₃]`, μ₃ trivial on `x₁`, invariants `R[x₁]`, coarse ℙ¹; μ₂ nonreduced, §0.3 base change | true; agrees with `ℙ¹ × Bμ₃` | F07 |
| 1.3, ℙ(1,2) zero-cone Check | J = {2}, J = {1} | `K_0 = 1`, chart `𝔾_m`; `K_0 = μ₂` free on `x₁`, invariants `x₁^(±2)` | true | new |
| 2.1, B-saturated module | S on ℙⁿ; `S/B^k`; `I = x₀B` on ℙ¹; 𝔾_m (B = S) | `H⁰_B(S) = 0`; `H⁰_B = S/B^k`; `(I : B^∞)/I = (x₀)/(x₀B) ≠ 0`; every module saturated | consistent with the ideal case | C06 |
| 2.2, third Check | R = ℤ/6; R = 0 | `x₀^(j+k) ≠ 0` (x₀ a nonzerodivisor though S is not a domain); S = 0 | needs `R ≠ 0` | C02 |
| 4.1, `PM(τ)` compatibility | vertex of B = ℝ | `Λ_(σ∩σ′) = 0`: `(k^×)²` = automorphisms of `k[x,y]/(xy)`; old reading gave `k^×` | true | C01 |
| 5.2, relative Artin fan | trivial base `Spec k`, X log smooth; node over the standard log point | `𝒜_B = Spec k`, `𝒳 = 𝒜_X`; `𝒳 = [V(xy)/𝔾_m]`, weights `(1,−1)` | true | F04 |
| 5.3, node Check | `ℕ → k`, `1 ↦ 0`; `ℕ → k[t]`, `1 ↦ t` | `t = image of ρ_q = 0`: `xy = 0`; `xy = t` | true | C07 |
| 5.5, simple and framed types | quadrant of `(𝔸², xy = 0)`; plane with nodal cubic | quadrant simple, framed type = type; two arrows ray → quadrant, trivial automorphism group, two types | true | F03 |
| 6.4, basic monoid in general | simple target; one-node domain, trivial target | (2.31) with unique ι is (2.16); `Q_τ = ℕ` | true | F03 |
| 6.4, 6.5, 6.6 hypotheses | ℙ¹ with log structure of {0} (Zariski, projective); plane with nodal cubic (étale only, not simple) | Proposition 1.24 applies to the `z^d` Check; neither 1.24 nor 2.35 is claimed for the cubic | consistent | F05 |
| 6.2, Proposition 2.5 clause | trivial-log target | `f^*M_X = O^×`, generated puncturing `M_C` | true | F05 pattern |
| 8.2, last Check | `1 + x + y = 0`; `1 + x⁻¹ + y⁻¹ = 0` | rays `e₁, e₂, −e₁−e₂`, `abs(det((1,0),(0,1))) = abs(det((1,0),(−1,−1))) = 1`; rays of L, value 1 | value unchanged, curve corrected | C04 |
| 8.4, Nicaise–Xu | Tate curve `I_n`; genus-2 split stable reduction, `ω = (ω₁, 0)` | whole cycle, weight constant 0; theorem: segment, old wording: vertex `E₁` (weights 1 and at least 2) | old wording false | F06 |
| Planned stacky fans, C03 | ray on ℤ with β = 0; `ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1,1)` | coker infinite: not strict; injective, finite cokernel, N not a lattice: excluded from the last item | true | C03 |

## Ownership

Searched by object on main and in the open roadmap pull requests (`roadmaps grep --fixed -i`): "relative
Artin fan", "Artin fan" and "B-saturated" match nothing; "framed type" matches only framed Galois
deformation functors (GlobalGaloisDeformations, LocalGaloisDeformationRings, PadicLocalLanglandsForGL2Qp),
a different notion. The new material is the relative Artin fan (5.2), framed types (5.5), the general
basic monoid (6.4), B-saturated modules (2.1) and the coarse space over every ring (1.3). These are
completions of this roadmap's own definitions. No supplier states them, and no Lean name is introduced.

## Notes for the maintainer

- The review's table uses R01–R08 for its findings F01–F08; the `## Filed text` rows below use the F ids.
- Questions for the author (not findings). (1) The direction in 3.3's focus-focus Check: GS-F, the
  paragraph before (1.1), defines `T_ωρ` as the composite of chart changes in the order
  `v₊ → σ₊ → v₋ → σ₋ → v₊` (gross-siebert-real-affine-complex line 444–453). The README reads that as
  transport of tangent vectors along the loop. GS-F does not say more, and I made no change. (2)
  Mustaţă–Nicaise (4.2.2)–(4.2.3) and Proposition 4.2.4 assume a regular R-model with no normal-crossings
  condition (mustata-nicaise-weight-functions line 858–868). 8.3 is consistent.
- The planned stacky-fan section keeps the expected id ConeComplexesAndSubdivisions §2.5. Its text changed
  only by C03.
- No name that other roadmaps cite changed. No section number changed.

## Beyond the filed text

Added in this round: the relative Artin fan and its node Check (5.2); simple cone complexes, framed types
and the nodal-cubic Check (5.5); the basic monoid of a framed type (6.4); B-saturated modules (2.1); the
coarse space over every ring with its route and the `ℙ(1, 2)` zero-cone Check (1.3); the additive form of
strict convexity (3.4); the hexagon Check (3.6); the hypotheses of the cited facts of Layer 6; Mathlib
`ConvexOn` in the supplier contracts. All are sourced above.

## Doubts about the filed text

None new. The two filed statements found false (the Nicaise–Xu sentence and the "puncture conditions"
clause) are corrected below on the review's findings.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Toric Deligne–Mumford stack | 1.3 | reworded: the filed property "has the simplicial toric variety X_Σ as coarse moduli space" is now a target over every ring R, compatible with base change (F07); before, it was cited over ℂ only |
| Toric stack | 1.1 | same; one Check reworded "a stacky fan that is not strict" (C03) |
| Virtual resolution | 2.1–2.2 | same; B-saturated modules defined (C06); Check 3's second reason corrected (C02) |
| Multivalued piecewise linear function | 3.4 | same; the comparison with ConeComplexesAndSubdivisions corrected and the additive form added (F01); filed Checks 1–3 same |
| Monodromy polytope | 3.6 | same; the face and refinement facts (not filed) now assume positivity (F02); filed Checks same |
| Open gluing data | 4.1 | same; `Λ_(σ∩σ′)` (C01) |
| Local model of a toric degeneration | 4.4 | same; `C_v` over the support of `Σ_v` (C05); additive form from 3.4 (F01) |
| Tropical map | 5.5 | reworded: the filed type is the type for simple Σ (the filed "cone complex"); framed types for generalized cone complexes (F03) |
| Basic punctured map | 6.4 | corrected: F08. Filed: "dual to the cone of tropical maps of type τ (vertex positions in the prescribed cones, edge lengths … with h(v′) − h(v) = ℓ_e u_e, and the puncture conditions)". Now: the cone of vertex positions and node lengths, "the puncture conditions do not enter", with the reason; for non-simple `Σ(X)` the framed-type cone (F03) |
| Punctured map | 6.2 | same; Proposition 2.5's hypothesis stated (F05) |
| Logarithmic stable map | 6.5 | same; GS13's hypotheses stated with Proposition 1.24 (F05) |
| Moduli stack of punctured maps | 6.6 | same; "the Artin fan of X" read as ACGS's relative Artin fan, now defined in 5.2 (F04); Theorem 3.10 with its hypotheses (F05) |
| Integral of a δ-form | 8.2 | same as the previous design (corrected per the filed checker's note); the curve in the last Check corrected (C04) |
| Essential skeleton | 8.3–8.4 | corrected: F06. Filed: "For a dlt minimal model it is the subcomplex of the dual complex spanned by the components of minimal weight (Nicaise–Xu)". Now: for `X_K` from a smooth proper family over a punctured k-curve with `K_X` semi-ample, `Sk(X_K)` is the whole skeleton `Sk(𝒳)` of a good minimal dlt-model, the union of the `Sk(X_K, ω_i)` (Nicaise–Xu, Theorem 3.3.3) |
| Builds on: LogCalabiYauPairs §2.2 | Scope and ownership | reworded: now also listed among the roadmaps cited (N03) |
| Statement: scope (Layers 5–6 setting) | Conventions | reworded: the definitions are general and the cited facts carry their sources' hypotheses (F05) |
