<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45200#issuecomment-8069494826 -->
Red team round 1 pass b (claude) of d45e9b4

Verdict: needs_changes

**Source independence:** 11 passages compared with 9 sources, none shared beyond what a definition forces; largest share `mihatsch-delta-forms-lubin-tate`, 37 of about 215 locators (then `acgs-punctured-log-maps` 35, `chan-leung-ma-fukaya-conjecture` 26); contents compared with `mihatsch-delta-forms-lubin-tate` (§§2–4) and with `chan-leung-ma-fukaya-conjecture` §§2.1–2.4: independent.

**Research link:** Layers 1–2 carry the vocabulary of Hanlon–Hicks–Lazarev (2024), Layers 3–4 that of Chan–Leung–Ma (2025) after Gross–Siebert (2006, 2011), Layers 5–6 that of Gross–Siebert, *Intrinsic mirror symmetry* (2026) and Abramovich–Chen–Gross–Siebert, Layers 7–8 that of Mihatsch (2024) and Yang Li (2025); rests on the README's Downstream consumers and on the texts read.

**Scope:** mainstream mathematics — Geraschenko–Satriano (Trans. AMS 367, 2015), Borisov–Chen–Smith (J. AMS 18, 2005), Gross–Siebert (J. Differential Geom. 72, 2006; Ann. of Math. 174, 2011; J. AMS 26, 2013), Chan–Leung–Ma (Forum Math. Pi 13, 2025), Mihatsch (Duke 173, 2024), Mustaţă–Nicaise (Algebraic Geometry 2, 2015); venues read from the README's DOIs and reference lines and the arXiv texts, not from publishers' pages.

1. **F01** (P2) The log structure that slab functions determine is defined in neither 4.3 nor 4.4, each section referring to the other for it.

   An implementer of 4.3 or of 4.4 cannot write down the central fibre `X₀†`: the object both sections
   use has no definition in the roadmap, and the two sections cite each other for it. Section 4.3 says
   that a normalized section satisfying the multiplicative condition "determines a log structure on
   `X₀ ∖ Z`" and that "it is described through the local models of 4.4" (lines 880–882); it never says
   how the functions `f_vρ` enter. Section 4.4 opens with "central fibre `X₀†`, the space of 4.2 with the
   log structure of 4.3" (lines 902–903) and then gives the monoids `P_v` and the chart log structure
   of `Spec k[P_v]`, but not the map by which a neighbourhood in `V(v) ∖ Z` receives that log structure
   when `f ≠ 1`. The first Check of 4.3 (lines 888–890) speaks of local models "with no twist", and no
   twist is defined anywhere. The `*Needs:*` lines record one direction only (4.4 needs 4.3, line 946;
   4.3 does not list 4.4, line 898), so the prose of 4.3 uses a section that needs it. The rule is in
   the source cited there: Chan–Leung–Ma, §2.4, (2.11)–(2.13) (`chan-leung-ma-fukaya-conjecture` lines
   826–846): near a point of `V(v) ∖ Z` the inclusion into `V(v) ⊆ Spec k[P_v]` is twisted by
   `z^m ↦ h_m z^m` with invertible functions `h_m` satisfying `h_m h_m′ = h_(m+m′)`, the log structure
   is the pull-back of the toric one of `Spec k[P_v]` along the twisted inclusion, and the `h_m` are
   tied to the slab function by `f_vρ = h_(m₀)² / (h_(m₀−m₊) h_(m₀+m₊))` for `m₊` generating the normal
   direction of ρ and `m₀` on ρ with `m₀ ± m₊` in the two adjacent maximal cones. This uses `P_v`,
   hence a polarization, so it belongs in 4.4.

   The smallest repair: state that rule in 4.4, in the roadmap's own words with the locator
   (2.11)–(2.13), as the definition of the log structure of `X₀†` near a point of `X₀ ∖ Z`; and in 4.3
   replace "It is described through the local models of 4.4" by a sentence saying that 4.3 defines
   slab functions as the normalized sections satisfying (2.10), and that the log structure they give
   on `X₀ ∖ Z` is constructed in 4.4 for a polarized `(B, P, φ)`. Then 4.4 may open with "the space of
   4.2 with slab functions as in 4.3 and the log structure defined below", and the Check of 4.3 reads
   "`f = 1`, for which all `h_m` may be taken equal to 1". Tested on the instance that shows the hole:
   for the node smoothing of 4.4's first Check, `f = 1` gives `h = 1` and the chart log structure
   `ℕ² → k[x, y]/(xy)`; for the focus-focus model of 4.3's second Check, `f = 1 + w` imposes
   `h_(m₀)² = (1 + w) h_(m₀−m₊) h_(m₀+m₊)`, so `h = 1` is not allowed there, and the present text
   gives a reader no way to see that the log structure differs from the untwisted one.

**Summary.** One finding (P2), three small corrections and three format notes. The two Lean
statements are true as typed and agree with the README; every supplier citation resolves and states
what is used; the locators I opened hold. The finding is a definition that two sections hand to each
other: the log structure that slab functions determine is stated in neither 4.3 nor 4.4.

Source independence: 11 passages compared with 9 sources, none shared beyond what a definition forces; largest share `mihatsch-delta-forms-lubin-tate`, 37 of about 215 locators (then `acgs-punctured-log-maps` 35, `chan-leung-ma-fukaya-conjecture` 26); contents compared with `mihatsch-delta-forms-lubin-tate` (§§2–4) and with `chan-leung-ma-fukaya-conjecture` §§2.1–2.4: independent.

Research link: Layers 1–2 carry the vocabulary of Hanlon–Hicks–Lazarev (2024), Layers 3–4 that of Chan–Leung–Ma (2025) after Gross–Siebert (2006, 2011), Layers 5–6 that of Gross–Siebert, *Intrinsic mirror symmetry* (2026) and Abramovich–Chen–Gross–Siebert, Layers 7–8 that of Mihatsch (2024) and Yang Li (2025); rests on the README's Downstream consumers and on the texts read.

Scope: mainstream mathematics — Geraschenko–Satriano (Trans. AMS 367, 2015), Borisov–Chen–Smith (J. AMS 18, 2005), Gross–Siebert (J. Differential Geom. 72, 2006; Ann. of Math. 174, 2011; J. AMS 26, 2013), Chan–Leung–Ma (Forum Math. Pi 13, 2025), Mihatsch (Duke 173, 2024), Mustaţă–Nicaise (Algebraic Geometry 2, 2015); venues read from the README's DOIs and reference lines and the arXiv texts, not from publishers' pages.

## C01 — The loci `Z_(τ,1), …, Z_(τ,r)` and the number r of 4.4 are used without being defined.

In the model at a point of Z (lines 910–915) the functions `ψ_(x,i)` are chosen according to whether
x lies in `Z_(τ,i)`, but the README never says what `Z_(τ,i)` is, so the monoid `P_(τ,x)` is not
determined by the text. In the source it is the common value of `Z_ρ ∩ X_τ` over `ρ ∈ R_i`, with
`Z_ρ` the zero locus of the component `f_ρ` of the slab section, the indices being reordered so that
x lies in the first r of the p loci and in no other (Chan–Leung–Ma, the paragraph before (2.16),
`chan-leung-ma-fukaya-conjecture` lines 871–880). One sentence with that definition, in 4.4 before
the formula for `ψ_(x,i)`, closes it; it uses the sets `R_i` of 3.7, which 4.4 already needs.

## C02 — Section 6.2 reads as if contact orders were part of the datum of a punctured map, while 6.3 defines them from the map and needs 6.2.

The sentence "Its signed contact orders (6.3) and its puncture evaluation … are recorded with it"
(lines 1248–1249) stands in the definition of 6.2, whose `*Needs:*` line (1276) does not list 6.3,
and could not: 6.3 needs 6.2. A reader cannot tell whether a punctured map carries contact orders
as data. They are derived: 6.3 computes `u_x` from `f̄^♭`. Saying so ("its contact orders, defined
in 6.3 from `f̄^♭`, and its puncture evaluation are invariants of it") removes the apparent cycle.

## C03 — The `*Needs:*` lines of 1.1–1.3 name the stacky-fan section by its layer and a description, while the text and the supplier contracts cite it as ConeComplexesAndSubdivisions §2.5.

The package writes the unit with the id 2.5 (the next free id of Layer 2 of that roadmap on main,
whose last unit is 2.4), and 1.1 (line 112), the Scope list (line 1848) and the supplier contracts
(line 1929) cite §2.5. The three `*Needs:*` lines (168, 204, 287) and the Dependencies paragraph of
Layer 1 (lines 301–304) still read "ConeComplexesAndSubdivisions Layer 2 (its section on stacky
fans)", the form of a plan. One citation for one section: `ConeComplexesAndSubdivisions §2.5` in all
four places.

## N01 — In the local models of 5.3 (line 1071) the chart of the base is written `σ(q)` but the chart `Q → A` was introduced without a name; name it where it is introduced.

## N02 — The comparisons with LogCalabiYauPairs §2.2 (8.3, line 1717) and AnabelianGeometryAndNonabelianChabauty §3.2 (5.3, line 1080) appear in the Scope list but in no `*Needs:*` line and under no heading of the supplier contracts; the other comparisons are listed and marked "(a Check)". Both sections exist on main and say what the README says of them.

## N03 — `exists_localModel_centralFibre` is stated over a field, as 4.4 is, while its route (and `fanRing`, `exists_fanRing_projections`) works over any commutative ring; the authors may wish to state 4.4's first bullet over a ring R, as 3.1 does.

## Verified sound

Counts: 5 Lean declarations read (137 lines, whole file); 36 numbered sections and the Conventions
read (README lines 1–2064, whole); 1 supplier addition read; about 150 locators found at their place
in 19 cached sources, 31 of them read for content; 58 Checks recomputed; 67 supplier citations
checked (table below); 22 pinned declarations opened.

Dependency check, as printed: `depcheck: 133 roadmaps, 638 edges, 0 problem(s)`.

Section check, as printed: `sections: citations of roadmaps not on main read against the head of the
open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b);
NormalizedLinksAndModelFunctions (#4796 at 2a6a106)` and `sections: 0 finding(s) against
b27f1dddc705`.

Elaborated signatures: I compared the five elaborated types supplied by the worker with the README
statements; no binder is lost, and nothing changed.

**Lean declarations.**

| declaration | context | instances tried, values | result |
|---|---|---|---|
| `fanRing` | `R` comm. ring, `i : N →+ V`, `C : Set (PointedCone ℝ V)`; real body | `C = ∅`: `X 0` is both 1 and 0, ring 0. Two rays of ℝ: `R[x, y]/(xy)`. One cone: `R[σ ∩ M]` | agrees with 3.1 |
| `exists_fanRing_projections` | `C` finite, `(σ ⊓ τ).IsFaceOf σ` for all pairs | each relation dies under `π σ`: `X 0 − 1 ↦ 0`; `p, q ∈ τ`, `p + q ∈ σ` forces `p, q ∈ σ ⊓ τ` by `IsFaceOf.mem_of_smul_add_mem` (used for τ, by symmetry of the hypothesis); no common cone forces one of `p, q ∉ σ`. Injectivity: monomials reduce to 0 or one `X p`, each `p` of the support lies in a maximal cone (C finite). `C = ∅` and `R = 0`: both sides 0 | true as typed |
| `IsStrictlyConvexOnFan` | real body | fan of ℙ¹, `max(0, m)`: `l = id` on `≥ 0`, `0 < 1` at `−1`; `l = 0` on `≤ 0`, `0 < 1` at 1: holds. `min(0, m)`: `l = id` on `≤ 0` gives `1 < 0` at 1: fails. Maximal cone not spanning: unsatisfiable (README lines 659–665) | agrees with 3.4 |
| `localModelAlgebra` | real body | ℙ¹ fan, `φ = max(0, m)`: generated by `z^(−1,0)`, `z^(1,1)`, `z^(0,1)` | agrees with 4.4 |
| `exists_localModel_centralFibre` | `k` field, convex support, `q` given | subadditivity `φ(m + m′) = l_σ(m) + l_σ(m′) ≤ φ(m) + φ(m′)` makes the generators a monoid basis; equality iff common cone; `xy = q ↦ 0` matches `X 1 · X (−1) = 0`. `C = ∅`: algebra is `k`, no `q`, vacuous. `i = 0`, `C = {⊥}`: `k[N][q]/(q) = k[N]` | true as typed |

Padding: neither theorem follows by one tactic or one library lemma. Headlines: the four of the
Summary; the two statable ones are stated, the others are named in the docstring, and I confirmed at
the pins that Tau Ceti and Mathlib have no algebraic or Deligne–Mumford stacks, coarse moduli
spaces, log structures on schemes, Berkovich analytification or superforms (searched by object).

**README targets** (instances and values; "ok" only where a value was computed).

| section | instances and values | result |
|---|---|---|
| Conventions | `h_[−1,0](x) = min(0, −x) = −max(0, x)`; `min(0,0) = 0 > −½`; `r = 2` sign `(−1)^(r(r−1)/2) = −1`; weights 0 against m for `N_E = 1`, `μ_div = 0` | ok |
| 1.1 | ℙⁿ: `coker β^* = ℤ`; Θ: `β^* : 0 → ℤ`, `G = 𝔾_m`; doubled line: `G = {(t, t⁻¹)}`; `ℤ → ℤ ⊕ ℤ/2`: `H⁰ = 0`, `H¹ = Ext¹ = ℤ/2`, image of `L^*` zero; empty fan: no torus | ok |
| 1.2 | degree `ℓⁿ`; `ζ^m = 1` on `μ_m`; `a² = a + 1` in `𝔽₄` | ok |
| 1.3 | ℙ(1,2): kernel of `(a,b) ↦ a + 2b` is `ℤ(2,−1)`; zero-cone charts `J = {2}`: trivial `K`, `J = {1}`: `K = μ₂`, invariants `R[x₁^(±2)]`; weights `(6,4)`: minors 3, 4, −6 of the dual matrix have gcd 1, so `DG ≅ ℤ`; rank count `n − d` for `K_σ` finite | ok |
| 2.1–2.2 | `𝔾_m`: `B = S` (empty product); ℙ¹×ℙ¹: `S/(x₀,x₁)` killed by `x_i y_j`, `y₀` injective; Koszul `H₀ = S/B`; `A = ℤ^(Σ(1))/N′^*`, Laurent degree 0 | ok |
| 3.1 | quadrants `R[x,y,u,v]/(xu, yv)`; ℙ²: `xyw`; cone `(1,0),(1,2)`: `w² = x₁x₂` | ok |
| 3.2 | L-shape: three quadrants not convex; `F₁` rays from `(x,y) ↦ (x, y − x)` on `x ≤ 0` | ok |
| 3.3, 3.5 | focus-focus: `m + u·(0,−1) = (u, v − u)`, `κ = 1`; reversed loop: `T⁻¹` and `−ď`, `κ` unchanged | ok |
| 3.4 | `max(0,1) + max(0,−1) = 1 ≠ 0` | ok |
| 3.6 | hexagon: differences `a_(i+1) − a_i` are `1, −1, 1, 1, −1, 1` times the edge directions; `−a_i` in the corner cones at `v₁, v₂, v₄, v₅`; normal cone `(1,0),(0,1)` at `v₀` contains `(1,1)`; edge `v₂v₃`: segment `0` to `(0,1)` | ok |
| 3.7 | `[0, κ d_ω] × e₁` elementary iff `κ = 1` | ok |
| 4.1 | `μ = 2^a`: quotients `1/1`, `2/2`; products 1, 4; exchange of σ, σ′ leaves D | ok |
| 4.2 | simplex: `n` rays at each vertex, `x₁⋯x_n`; circle needs `l ≥ 2` | ok |
| 4.3 | change of vertex: `(1 + w) w⁻¹ = 1 + w⁻¹`, normalized at the other vertex | ok; R01 |
| 4.4 | `(0,1) = (−1,0) + (1,1)`; `φ(m) + φ(−m) > 0` | ok; R01, C01 |
| 5.1–5.3 | `𝒜_P`: `G_β = T_L`; node square: kernel of `(s,t) ↦ st`, weights `(1,−1)`; `Spec ℂ/ℝ`: `P = P^gp`; ℙ¹ marked at 0: no function with one simple zero | ok |
| 5.4–5.5 | nodal cubic: two arrows ray → quadrant; `h_s(v₂) = 2s` | ok |
| 6.1–6.6 | `(1,−1)`: `α = 0`; one node: `Q_τ = ℕ`; `z^k`: contact order k | ok; C02 |
| 7.1–7.5 | `∫ F^*α = 4·½ ∫φ = 2∫φ`; `d′[α] = [d′α]` from `(−1)^(2(deg α + 1))`; half-line `−∫₀^∞ g′ = g(0)`; `|det((1,0),(1,2))| = 2`; `L·L = 1` | ok |
| 8.1–8.2 | tripod: `−log r`, `−log r`, `−2 log r`; `L ∩ (H + v)`: `(0,c)` or `(c,c)`, weight 1 each | ok |
| 8.3–8.4 | `μ_E = μ_div + m(1 − N_E)`, so `wt = (μ_div + m)/N_E − m = wt^MN − m`; `t^a`: `+a`; `ω^⊗r`: `r·wt` in both normalisations | ok |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, as the addition §2.5 of this package | yes | C03; id 2.5 is free on main (last unit 2.4) |
| 1.1 | WeilConjectures §6.2 | yes | yes | any ring, empty fan, torus action |
| 1.1 | GroupSchemesOverABase §1.1 | yes | yes | |
| 1.1 | GroupSchemesOverABase §1.4 | yes | yes | kernel and faithful flatness |
| 1.1 | SchemeAndStackFoundations §1.21 | yes | yes | torsor description |
| 1.2 | AnalyticToricGeometryPartII §1.3 | yes | yes | `q = 0` Check is there |
| 1.2 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, addition | yes | |
| 1.3 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, addition | yes | |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | yes | yes | `φ_ab⁻¹(N′_b) = N′_a` |
| 1.3 | SchemeAndStackFoundations §1.21 | yes | yes | unramified stabilizers, root stack chart |
| 1.3 | SchemeAndStackFoundations §1.23 | yes | yes | |
| 1.3 | WeightedBlowUps §0.3 | yes | yes | finite M: coarse space, any base change |
| 1.3 | GroupSchemesOverABase §1.4 | yes | yes | |
| 1.3 | WeilConjectures §6.2 | yes | yes | |
| 2.1 | WeightedBlowUps §0.2 | yes | yes | |
| 2.1 | WeightedBlowUps §0.3 | yes | yes | graded modules |
| 2.1 | SchemeAndStackFoundations §1.22 | yes | yes | |
| 2.1 | GroebnerGeometry §4.10 | yes | yes | a Check |
| 2.1 | MinimalModelProgramDictionary §5.1 | yes (open head) | yes | a Check |
| 3.1 | ScatteringDiagrams §1.1 | yes | yes | lineality allowed, *IsConical* |
| 3.1 | ToroidalEmbeddings §1.1 | yes | yes | |
| 3.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 3.2 | ScatteringDiagrams §1.5 | yes | yes | single common face, Hausdorff |
| 3.2 | ScatteringDiagrams §1.6 | yes | yes | |
| 3.2 | ConeComplexesAndSubdivisions §7.1 | yes | yes | minimum convention |
| 3.2 | ConeComplexesAndSubdivisions §9.1 | yes | yes | |
| 3.3 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.3 | ScatteringDiagrams §6.3 | yes | yes | `T(u,v) = (u, v − u)` above |
| 3.4 | ConeComplexesAndSubdivisions §4.1 | yes | yes | additive form, `|x|` Check |
| 3.4 | ConeComplexesAndSubdivisions §7.3 | yes | yes | `h_(P_ψ) = ψ` |
| 3.4 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.7 | ScatteringDiagrams §1.5 | yes | yes | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 4.3 | ScatteringDiagrams §4.4 | yes | yes | `XY − q`, Check with `t(1 + w)` |
| 4.4 | ToroidalEmbeddings §1.1 | yes | yes | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | strict morphisms, fs fibre products |
| 5.1 | SchemeAndStackFoundations §1.18 | yes | yes | |
| 5.1 | SchemeAndStackFoundations §1.19 | yes | yes | |
| 5.2 | ToroidalEmbeddings §1.1 | yes | yes | |
| 5.2 | ToroidalEmbeddings §3.4 | yes | yes | quadrant Check |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | yes | yes | |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | yes | yes | |
| 5.4 | ToroidalEmbeddings §3.4 | yes | yes | |
| 5.4 | ToroidalEmbeddings §8.1 | yes | yes | nodal cubic Check |
| 5.5 | ConeComplexesAndSubdivisions §1.1 | yes | yes | |
| 5.5 | ConeComplexesAndSubdivisions §6.1 | yes | yes | |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | yes | yes | vertex genus |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | yes | yes | |
| 6.6 | SchemeAndStackFoundations §1.18 | yes | yes | |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | nonprimitive-normal Check |
| 7.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | `−log` convention |
| 8.1 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | a Check |
| 8.3 | NormalizedLinksAndModelFunctions §2.4 | yes (open head) | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §3.1 | yes (open head) | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §5.1 | yes (open head) | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §5.4 | yes (open head) | yes | sncd-models, `ρ_𝒳` |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.4 | MinimalModelProgramDictionary §0.4 | yes (open head) | yes | |
| 8.4 | MinimalModelProgramDictionary §3.2 | yes (open head) | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §5.1 | yes (open head) | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §5.4 | yes (open head) | yes | |

Merge order: every supplier is on main or earlier in the order (this roadmap is at line 507;
NormalizedLinksAndModelFunctions 505, WeightedBlowUps 506, MinimalModelProgramDictionary 408); no
supplier is on the list of roadmaps never to be cited.

The addition (ConeComplexesAndSubdivisions §2.5, Stacky fans): the supplier is on main; the unit is in
the form of 2.4 (definition, `*Needs:*`, "Prove:", Checks) and at the supplier's generality; its
needs 1.4 and 2.4 exist and `TauCeti.Toric.IsIntegralLattice.extend` is at the pin; its four source
locators (Geraschenko–Satriano, Definitions 2.4, 2.15, 3.2 and Remark 2.3) are those this README
gives and hold in the text (`geraschenko-satriano-toric-stacks-i` lines 201, 207, 301, 352); the
alteration bullet follows from 2.4's condition (`β(L) ∩ span τ ∩ span τ′ = β(L) ∩ span τ′`); the
Checks compute (`(a, b) ↦ b − a mod 2` kills `(1, 1)`). No other roadmap, on main or open, states
stacky fans. No record line, no gap.

Ownership: searched main and the open heads, by object, for stacky fans, toric stacks, Artin fans,
punctured maps and curves, stable log maps, superforms, δ-forms, integral tropical manifolds, open
gluing data, slab functions, monodromy polytopes, virtual resolutions, weight functions and the
essential skeleton. No second owner: NormalizedLinksAndModelFunctions names weight functions and the
Kontsevich–Soibelman skeleton as outside its scope, and AnabelianGeometryAndNonabelianChabauty §3.2
has the special log curves that 5.3 names.

Pinned declarations opened: `TauCeti.Toric.Fan` (admits the empty fan; cones are toric, so strongly
convex), `Fan.bot_mem` (needs a cone), `FanHom`, `Fan.nsmulHom`, `nsmulHom_one`, `nsmulHom_mul`,
`integralAffineGroupoid`, `tangentLatticeChange`, `IsNonface`, `stanleyReisnerIdeal`,
`PointedPrestableFamily`, `PrestableMap`, `PrestableMap.IsStableMap`, `PrestableMap.pullbackFunctor`,
`IsIntegralLattice.extend`; Mathlib `PointedCone.IsFaceOf` (the README's description of it is
exact), `TestFunction`, `Distribution`,
`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`, and the four imported modules.

Policy: the pull request changes only the package folder; no `lemma`, no `set_option`, no sorry'd
data, no pull-request number or process narrative in the README, the Lean file or the addition;
every section has a `*Needs:*` line and locators.

Filed text: 26 definitions, the scope paragraph, the list of suppliers and the four rules compared; departures: none. The six rows `corrected:` of the earlier reports were checked: toric stack (empty fan, F01), integral tropical manifold (a vertex, F01), the second Check of 4.2 (F02), basic monoid (Abramovich–Chen–Gross–Siebert (2.16) has vertex positions and node lengths only, F08) and essential skeleton (Nicaise–Xu, Theorem 3.3.3, F06) hold at the sources or by the instance; tropical map (C01) I did not read at Proposition 2.57. The filed citation of AlgebraicGromovWittenTheory §3.1 is carried as Tau Ceti's stable maps: no roadmap of that name is on main or open (GromovWittenTheory on main is the symplectic theory), and the pin has the declarations.

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks* (Definition 5.1, Corollary 5.8, Proposition
  5.17, §5): recorded as uncertified; cited by locator only.
- Chambert-Loir–Ducros §1, Kim §§4.1–4.5 and 5.2, Abramovich–Chen §2.3 and §4, Gross–Siebert,
  *Intrinsic mirror symmetry* §2.2.4: the places exist in the cached texts; I did not read them for
  content.
- Abramovich–Chen–Gross–Siebert, Proposition 2.57 and the remark after it, Proposition 2.59,
  Definition 2.61, Proposition 2.64 and §2.6.4 (framed types, 5.5 and 6.4): found, not read for
  content.
- Gross–Siebert, *Mirror symmetry via logarithmic degeneration data I*, Definition 1.58 and Remark
  1.59 (the face and refinement facts of 3.6 in the positive case), Proposition 2.32, Theorem 5.2:
  found, not read for content. The negative control of 3.6 (the hexagon) I computed.
- Whether the two Lean statements elaborate: I ran no Lean; the worker's elaborated signatures are
  what I compared.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d45e9b400c9d49a19c8794de933edcdc0b99cacf", "job": "RT-ToricLogarithmicAndTropicalGeometryDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
