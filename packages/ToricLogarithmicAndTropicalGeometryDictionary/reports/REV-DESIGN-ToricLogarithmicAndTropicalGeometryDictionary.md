<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44392#issuecomment-8021127165 -->
Review (claude) of 14a9be3

Verdict: needs_changes

**Source independence:** 27 passages compared with 12 sources, none shared (longest common run four words, in 5.4 against acgs-punctured-log-maps line 779–793, see N01); largest share mihatsch-delta-forms-lubin-tate, 31 of about 165 locators; contents compared with mihatsch-delta-forms-lubin-tate (§§2–4): independent, Layers 7–8 follow the dependency chain 7.1 → 7.2 → 7.3 → 7.4 → 7.5 → 8.1 → 8.2 and 8.3–8.4 come from other sources.

**Research link:** The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Abramovich–Chen–Gross–Siebert (2020), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README "Downstream consumers" and the texts of the first five, which I read.

**Scope:** mainstream mathematics — toric, logarithmic and non-archimedean geometry; definitions carried by Forum Math. Pi 12–14 (2024–2026), J. Amer. Math. Soc. 18 (2005) and 39 (2026), Duke Math. J. 173 (2024), Trans. Amer. Math. Soc. (2015), Algebra Number Theory 11 (2017); venues read from the DOIs in the manifest and the filed text, publisher pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The convexity convention, as stated, makes `min(0, x)` convex, and 3.4 identifies Gross–Siebert convexity with a supplier notion that also makes it convex

   An implementer who takes the Conventions entry (line 62) literally defines "convex" as `ConvexOn` on every cone. On the fan of `ℙ¹` every piecewise linear function is linear on each of the two rays, so `min(0, x)` passes, although the same entry and the second Check of 3.4 (line 540) say it is not convex. The API bullet of 3.4 (line 530) then says that convexity of `φ_v` "is convexity over the fan `Σ_v` in the sense of ConeComplexesAndSubdivisions §4.1". That section defines convexity over a complex as `ConvexOn` on each cell, and its own Check says that on the complete fan of `ℝ` both `|x|` and `−|x|` are convex over the complex of the fan, "each cell being one ray"; the notion that excludes `−|x|` is what that roadmap's Conventions call absolute convexity (convex on the whole space). So the bullet is false: `min(0, x)` is convex over `Σ_v` in the supplier's sense and not convex in the sense of 3.4. The same slip reaches 4.4 (lines 778–783), which takes the additive form of strict convexity from ConeComplexesAndSubdivisions §4.1: that statement is for a function on a subdivision of a cone complex, whose cells are salient cones, and `|Σ_v| = Λ_(v,ℝ)` at an interior vertex is not one.

   The smallest change: in the Conventions say that a piecewise linear function on a fan with convex support is convex when it is `ConvexOn` the support `|Σ|` (equivalently, the maximum of its linear pieces), which is absolute convexity in ConeComplexesAndSubdivisions' Conventions; in 3.4 replace the bullet by that comparison, and add as an API fact of 3.4 the additive form on a convex support (`φ_v(m + m′) = φ_v(m) + φ_v(m′)` exactly when m and m′ lie in a common cone, for strictly convex `φ_v`), proved by the route of ConeComplexesAndSubdivisions §4.1; 4.4 then cites 3.4. Tested on the witness: `min(0, x)` is not `ConvexOn ℝ` (value 0 at 0, −1 at ±1), `max(0, x)` is, and `max(0, 1) + max(0, −1) = 1 ≠ 0 = max(0, 0)` with 1 and −1 in no common cone.

2. **F02** (P2) The two facts of 3.6 about faces and normal fans are stated for every integral tropical manifold, but hold only in the positive case

   Section 3.6 (lines 579–581) says, with no hypothesis beyond "an integral tropical manifold", that `Δ_ρ(τ)` is a face of `Δ(ρ)` and that the normal fan of ρ refines that of `Δ(ρ)`. The source derives the refinement from the positive case: gross-siebert-log-degeneration-data-i, Remark 1.59 (1) says the polytopes matter in the positive case, where they are Newton polytopes, and (2) begins "from these remarks" (lines 1608–1629).

   Both fail without positivity. Take for ρ the lattice hexagon with vertices `(0,0), (1,0), (2,1), (2,2), (1,2), (0,1)` and for B the two prisms `ρ × [0, 1]` and `ρ × [−1, 0]`, with the fan structure at the i-th vertex of ρ sheared across ρ by `a_i ∈ Λ_ρ`, where `a = 0, (1,0), (0,−1), 0, (−1,0), (0,1)`. Consecutive differences are `κ_i d_i` with edge directions `d = (1,0), (1,1), (0,1), (−1,0), (−1,−1), (0,−1)` and `κ = (1, −1, 1, 1, −1, 1)`, so the fan structures induced along each edge agree; for one of the two orientations `−a_i` lies in the corner cone of ρ at each vertex, so each `|Σ_v|` is convex. Then `Δ(ρ) = conv{0, (1,0), (0,−1), (−1,0), (0,1)}` is a diamond with edge directions `(1, ±1)`, none parallel to an edge of ρ: the cone spanned by `(1,0)` and `(0,1)` of the normal fan of ρ contains the ray `(1,1)` of the normal fan of the diamond in its interior, so there is no refinement. And for τ the edge from `(2,1)` to `(2,2)`, `Δ_ρ(τ)` is a translate of the segment from `(0,−1)` to `(0,0)`, which runs from a vertex of the diamond to its centre and is not a face.

   The smallest change: add "if `(B, P)` is positive" to these two bullets. The definition and the translation statement, which are what the filed text asks for, need no hypothesis, and 4.3, the one place that uses the refinement, already assumes positivity. The hexagon would make a good negative-control Check.

3. **F03** (P2) The type of a tropical map and the basic monoid are defined for every generalized cone complex, but the definitions determine their objects only when `Σ(X)` is simple

   Section 5.5 (lines 961–963) defines the type `(G, g, σ, u)` for a family of tropical maps to any generalized cone complex, and 6.4 (lines 1088–1097) defines `Q_τ` and basicness from it for every target. The source makes both definitions under the assumption that each cone of `Σ(X)` injects into `|Σ(X)|` (acgs-punctured-log-maps line 912–914, restated at line 1192 before Definition 2.31), and says what is missing otherwise: the arrows `σ(η) → σ(x)` of `Σ(X)` are then part of the data, there may be several, and basicness is defined by a framed type that records them (lines 2034–2043 and 2200–2206).

   The README's own example shows the two readings: for the plane with a nodal cubic (5.4, Checks) there are two arrows from the ray onto the two boundary rays of the quadrant, so a graph with a vertex on the cubic and an edge through the node has a type in the sense of 5.5 that does not say along which arrow `V_η` enters the equation `V_η − V_(η′) = ℓ_q u_q`. The "cone of tropical maps of type τ" is then not one cone.

   The smallest change: either add to 5.5 and 6.4 the hypothesis that Σ is simple, with its definition and that locator, or add the chosen arrows to the type as the source's §2.6 does. The first is enough for the filed statements.

4. **F04** (P2) 6.6 defines the stack of maps to "the Artin fan of X relative to B", an object no section defines, and 5.2 defines the Artin fan only where the main case does not live

   The sentence at line 1151 replaces X by "its Artin fan relative to B". Section 5.2 (lines 859–862) defines `𝒜_X = π₀(X/Log)` only for X log smooth over a field with the trivial log structure, as abramovich-wise-birational-invariance, Definition 2.3.2 (2) does, and that paper warns that the description fails beyond the log smooth case (Remark 2.3.5, lines 382–386). The case the consumers work in is a base B that is a log point (acgs-punctured-log-maps line 394–395): neither B nor an X log smooth over it is log smooth over the trivial log point, so 5.2 gives no `𝒜_B` and no `𝒜_X`. The source's object is `𝒳 = B ×_(𝒜_B) 𝒜_X` for a chosen strict `X → 𝒜_X` over `B → 𝒜_B` (line 2271–2285). So the clause "prestable basic maps to the Artin fan of X", which the filed text asks for, has no provider.

   The smallest change: in 5.2 add a paragraph that defines the Artin fan of B and the relative Artin fan `𝒳 = B ×_(𝒜_B) 𝒜_X` under the hypotheses of the source's §3 (a strict morphism from X to an Artin fan over `B → 𝒜_B`), and cite it in 6.6. This states an object, not a theorem.

5. **F05** (P2) Layer 6 asserts four results of its sources for every morphism of fs log schemes or stacks, without the hypotheses under which they are proved

   The Conventions say Layers 5–6 "work over arbitrary fs log schemes", and 6.2 allows fs log algebraic stacks as targets. Four statements are then made at that generality.

   - In 6.6 (lines 1152–1154), that the two stacks are Deligne–Mumford, respectively algebraic, and locally of finite type over B, cited to Theorem 3.10 of acgs-punctured-log-maps. That theorem assumes the hypotheses at the head of its §3: `X → B` locally of finite type between separated, locally Noetherian fs log schemes over an algebraically closed field of characteristic 0, X connected, with the Artin fan diagram of R04 (lines 2271–2285 and 2576–2582), and B a log point or log smooth over the field (line 394).
   - In 6.4 (lines 1099–1101), openness of basicness and the pull-back from a basic map, Propositions 2.34 and 2.35, proved under the same conventions and with X simple (line 1192).
   - In 6.5 (line 1130), that every stable log map is the pull-back of a basic one, Proposition 1.24 of gross-siebert-log-gw, whose standing hypothesis is that the log structure of X is defined on the Zariski site (line 287–288).

   A reader would take these as available for any target, for example a log stack or a base in positive characteristic, where the sources prove nothing. The smallest change: state with each of the four the hypotheses of its source (one sentence each, or a standing paragraph at the head of Layer 6), and say in the Conventions that the definitions of Layers 5–6 are general while the cited facts carry their sources' hypotheses.

6. **F06** (P2) The sentence of 8.4 on dlt-models is not the theorem of Nicaise–Xu it cites

   Lines 1492–1496 say that for a good minimal dlt-model the essential skeleton "is the subcomplex of the dual complex spanned by the components of minimal weight (Nicaise–Xu, Theorem 3.3.3)". The theorem says something else: if `K_X` is semi-ample and 𝒳 is a good minimal dlt-model, then `Sk(X_K) = Sk(𝒳)`, the whole skeleton of the model, and it is the union of the `Sk(X_K, ω_i)` for generators `ω_i` of `m(K_𝒳 + (𝒳_s)_red)` (nicaise-xu-essential-skeleton lines 467–475, and lines 83–85 of the introduction). "Components of minimal weight" names a subcomplex only once a form is fixed, and the essential skeleton is a union over all forms; when `ω_X` is trivial every component has minimal weight for a volume form, and the two descriptions agree. The theorem is also proved for X defined over an algebraic k-curve with models over the curve (lines 76–79), not for every variety over `k((t))`.

   The filed text carries the same sentence, so this is a finding on the filed statement as well; the row for "Essential skeleton" becomes `corrected: R06`. The smallest change: "it is the skeleton `Sk(𝒳)` of the model, the dual complex of `𝒳_(k,red)` (Nicaise–Xu, Theorem 3.3.3, for X defined over a curve and `K_X` semi-ample); when `ω_(X_K)` is trivial this is the locus where `wt_Ω` is minimal". Tested on the third Check of 8.4: the cycle of n rational curves is the whole dual graph, and `wt_Ω` is constant on it.

7. **F07** (P2) The filed statement that a toric Deligne–Mumford stack has `X_Σ` as coarse moduli space is carried only over ℂ, although the section defines the stack over every ring

   The filed text (the entry "Toric Deligne–Mumford stack", board issue 41468) lists the coarse space among the properties of the stack. Section 1.3 defines `𝒳(Σ)` over every ring R and proves finiteness of stabilizers there, but states the coarse space only over ℂ, as a cited statement (lines 225–227); the design's report says so itself. This is the filed statement weakened, and the general statement is within reach of what 1.3 already cites: over the cone σ the chart is the quotient of `𝔸^d` by a finite diagonalizable group, and WeightedBlowUps §0.3 gives its coarse space as the spectrum of the degree-zero part, compatibly with every base change. The root-stack Check of 1.3 (line 237) uses exactly this over R.

   The smallest change: add the API bullet "for every ring R, `𝒳(Σ) → X(Σ, R)` is a coarse moduli space, compatibly with base change in R", with the route through the charts of Proposition 4.3 and WeightedBlowUps §0.3, and keep the sentence on ℂ as the comparison with Borisov–Chen–Smith. Tested on `[𝔸¹/μ_m]`: the degree-zero part of `R[x]` is `R[x^m]`, the chart of the ray.

8. **F08** (P2) The filed description of the basic monoid includes "the puncture conditions"; 6.4 says they do not enter, which is right, but the change is recorded nowhere

   The filed text (the entry "Basic punctured map", board issue 41468) describes `Q_τ` as dual to the cone of tropical maps cut out by vertex positions, edge lengths "and the puncture conditions". Section 6.4 (line 1093–1094) says the puncture conditions do not enter. The README is right: the source's cone (2.16) has only the vertex positions and the node lengths, and the paragraph after Definition 2.33 says punctures play no role (acgs-punctured-log-maps lines 1213 and 1255–1257); the lengths of punctured legs are determined by pre-stability. So the filed clause is false, and the design departs from it, while the design's report marks the row "same" and lists no doubt.

   No change to the statement of 6.4 is needed. The repair is the record: the row for "Basic punctured map" reads `corrected: R08`, with the filed wording beside the README's.

**Summary.** The design is careful and almost all of it checks out against the sources and the suppliers, but it needs changes: eight findings, one P1 and seven P2. The P1 is the convexity convention, which as written admits `min(0, x)` and is then compared with a supplier notion that also admits it. The P2 findings are hypotheses of the sources that were dropped (positivity in 3.6, simplicity of `Σ(X)` in 5.5 and 6.4, the standing hypotheses of the punctured-map theorems in Layer 6), an object that 6.6 uses and nothing defines (the relative Artin fan), a misstated theorem of Nicaise–Xu in 8.4, and two departures from the filed text. There are seven small corrections and three format notes, none blocking.

Source independence: 27 passages compared with 12 sources, none shared (longest common run four words, in 5.4 against acgs-punctured-log-maps line 779–793, see N01); largest share mihatsch-delta-forms-lubin-tate, 31 of about 165 locators; contents compared with mihatsch-delta-forms-lubin-tate (§§2–4): independent, Layers 7–8 follow the dependency chain 7.1 → 7.2 → 7.3 → 7.4 → 7.5 → 8.1 → 8.2 and 8.3–8.4 come from other sources.

Research link: The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Abramovich–Chen–Gross–Siebert (2020), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README "Downstream consumers" and the texts of the first five, which I read.

Scope: mainstream mathematics — toric, logarithmic and non-archimedean geometry; definitions carried by Forum Math. Pi 12–14 (2024–2026), J. Amer. Math. Soc. 18 (2005) and 39 (2026), Duke Math. J. 173 (2024), Trans. Amer. Math. Soc. (2015), Algebra Number Theory 11 (2017); venues read from the DOIs in the manifest and the filed text, publisher pages not opened.

## C01 — In 4.1 the compatibility of the homomorphisms `μ_σ` is on the lattice of the common cell, not on `Λ_σ ∩ Λ_(σ′)`

Line 664 writes `μ_σ = μ_(σ′)` on `Λ_σ ∩ Λ_(σ′)`. For maximal cells both lattices are all of `Λ_v` after parallel transport, so read literally this makes all the `μ_σ` equal. For a vertex of `B = ℝ` it would give `PM(v) = k^×`, while the toric automorphisms of two lines meeting in a point are `(k^×)²`. Both sources write `Λ_(σ∩σ′)` (gross-siebert-real-affine-complex line 782–784). Write `Λ_(σ∩σ′)`.

## C02 — The second reason in the third Check of 2.2 uses "S is a domain", which needs R to be one

Line 353. R is any Noetherian ring in 2.2. What the argument needs is that `x₀` is a nonzerodivisor on S and `R ≠ 0`; say that.

## C03 — The planned section on stacky fans calls a stacky fan "non-strict" when it is not strict, while 1.3 uses the word in Geraschenko–Satriano's sense, and its last item needs N to be a lattice

In the supplier contract (line 1642) "non-strict otherwise" makes the two classes disjoint; in the source a non-strict stacky fan is any pair `(Σ, β)` (Definition 2.15), and 1.3 (line 206) calls `(Σ̂, β)` non-strict although it is strict when N is free. Use one sense. The last item (line 1651) speaks of the fan `β_ℝ(Σ)` "on N" for β injective with finite cokernel, which allows `ℤ → ℤ ⊕ ℤ/2`; add "N a lattice". The entry is otherwise sound as a planned addition: it is general, ConeComplexesAndSubdivisions is on main and has "Layer 2: Subdivisions and lattice alterations" ending at §2.4, §2.5 is free, no roadmap, Mathlib or Tau Ceti states stacky fans, and the README lists it under its supplier as a section the package adds.

## C04 — In the last Check of 8.2 the line `1 + x + y = 0` has the reflected tropical line as skeleton under the supplier's convention

TropicalAndBerkovichArithmetic §4.1 sets `⟨trop(x), u⟩ = −log|χ^u(x)|`. With it the tropicalization of `1 + x + y = 0` has rays `e₁`, `e₂`, `−e₁ − e₂`, the reflection of the line L of 7.4 (rays `−e₁`, `−e₂`, `e₁ + e₂`). The value of the Check is unchanged (one point of weight 1 either way); name the reflected line or the curve `1 + x⁻¹ + y⁻¹ = 0`.

## C05 — In 4.4 the cone `C_v` is written over all of `Λ_(v,ℝ)`, but `φ_v` is defined on `|Σ_v|`

Line 763. For a vertex on `∂B`, which 3.2 allows, `|Σ_v|` is a proper convex cone. Write `C_v = {(m, h) : m ∈ |Σ_v|, h ≥ φ_v(m)}`.

## C06 — 2.1 defines "B-saturated" for ideals only, while the statement the section is written for is about B-saturated modules

The consumer's theorem (hanlon-hicks-lazarev-resolutions line 132–134, and berkesch-erman-smith-virtual-resolutions line 55) is about finitely generated B-saturated graded modules. Section 2.1 (lines 299–301) defines the B-torsion submodule, the saturation of a submodule and B-saturated ideals. Add the definition of a B-saturated module with its locator, so that the statement can be written from 2.1 alone.

## C07 — The second Check of 5.3 calls the curve "the node `xy = t` over the standard log point", where t is 0

Line 906. Over `Spec(ℕ → k)` the parameter maps to 0, so the curve is `xy = 0` with chart `ℕ²`, `(a, b) ↦ x^a y^b`, over `ℕ → k`, `1 ↦ 0`, and `ρ_q = 1`. Say so; the smoothing `xy = t` lives over `Spec(ℕ → k[t])`.

## N01 — The first paragraph of 5.4 follows its source sentence by sentence

Strata, chosen points, cones with faces, arrows, the remark on monodromy and the finiteness of automorphisms come in the order of acgs-punctured-log-maps lines 779–793. No run of shared words exceeds four and the content is forced, but the paragraph would read more as the roadmap's own if it started from the presentation of ConeComplexesAndSubdivisions §6.1.

## N02 — The locator for Cox's sheafification is the construction before Proposition 3.1

Line 298 cites Proposition 3.1 for the sheaf; that proposition is the exactness of the functor (cox-homogeneous-coordinate-ring line 410), and the construction is the paragraph before it in §3.

## N03 — LogCalabiYauPairs §2.2 is named in 8.3 but not in the list of roadmaps cited

Line 1458 compares the weight with its discrepancies. Add it to the list under "Stated by other roadmaps and cited above" as a comparison, or drop the clause.

## Questions for the author

- In the second Check of 3.3, `κ = 1` for the focus-focus base rests on reading Gross–Siebert's composite of chart changes as tangent transport along the loop `v₊ → σ₊ → v₋ → σ₋ → v₊`; the inverse reading gives `κ = −1`. The loop is the clockwise one for which ScatteringDiagrams §6.3 gives transport T, and positivity agrees with the slab function `1 + w` being regular, but I did not derive the direction from §1.5 of gross-siebert-log-degeneration-data-i. Which sentence there fixes it?
- 8.3 defines the weight at a divisorial point from a regular model, citing Mustaţă–Nicaise 4.2.3 and Proposition 4.2.4. Is regularity of the model, with no normal crossings condition, what that proposition assumes? I did not open those two locators.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, convexity; 3.4 bullet | `min(0,x)`, `max(0,x)` on the fan of `ℙ¹` | each linear on both rays, so both `ConvexOn` every cone; on ℝ: `min(0,0) = 0 > −1 = ½(min(0,1) + min(0,−1))`, not convex; `max(0,0) = 0 ≤ ½ = ½(max(0,1) + max(0,−1))` | stated criterion admits `min(0,x)` | R01 |
| 1.1 strict, Checks | `β = id`; orthant mod `(1,…,1)`, also `n = 0`; ray to 0; `β(a,b) = a + b` | G trivial; `coker β^* = ℤ` by `Σa_i`, `ℙⁿ`, and for `n = 0` `[𝔾_m/𝔾_m]` a point; `Θ`; `coker = ℤ` by `a − b`, `G = {(t, t⁻¹)}` | true | none |
| 1.1 non-strict Check | `ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1,1)` | dual `(x,y) ↦ (x + y, 2y)`, determinant 2, `H⁰ = 0`, `H¹ = ℤ/2`, class of `(1,0)` is 0, so `𝔸¹ × Bμ₂` | true | none |
| 1.2 | `ℓ = 0`; `[𝔸¹/μ_m]`; `𝔽₄` | constant map to 1; `ζ^m = 1`; `a ↦ a` against `a ↦ a + 1` | true | none |
| 1.3 `ℙ(1,2)`; `(6,4)` | `b = (2, −1)`; `N = ℤ ⊕ ℤ/2`, `b = (2,1), (−3,0)` | weights `(1,2)`, stabilizer `t² = 1` at `[0:1]`; `N/⟨(2,1)⟩` of order 4 and `N/⟨(−3,0)⟩` of order 6, matching the stabilizers `μ₄`, `μ₆` of weights `(6,4)` | true | none |
| 1.3 coarse space | `[𝔸¹/μ_m]` over R | invariants `R[x^m]` | true over every R | R07 |
| 2.1 | `𝔾_m`; `ℙ¹ × ℙ¹`; smooth Σ with torus factor | `S = R[t^±]`, `A = 0`, `B = S`; `B = (x_i y_j)` kills `S/(x₀,x₁)`, `y₀` injective on it; `A = ℤ^(Σ(1))/N′^*`, `G ↪ 𝔾_m^(rest)` on each chart | true | C06 |
| 2.2 Check 3 | `R = ℤ/6` | S not a domain, `x₀` still a nonzerodivisor | reason too strong | C02 |
| 3.1 | two rays; quadrants; `ℙ²`; lineality | `R[x,y]/(xy)`; `R[x,y,u,v]/(xu, yv)`; `xyw = 0` since `(1,1)`, `(−1,−1)` share no cone; meeting cones share their lineality space | true | none |
| 3.2 | L-shape; cubes | three quadrants not convex; fan of `(ℙ¹)ⁿ` | true | none |
| 3.3 focus-focus | `d_ω = (0,−1)`, `ď_ρ = du` | `m + κ u (0,−1) = (u, v − κu)`, equal to `T` for `κ = 1` | true given the direction | question |
| 3.6 face and refinement | hexagon, `κ = (1,−1,1,1,−1,1)` | `Δ(ρ)` the diamond `conv{±e₁, ±e₂}`; segment `(0,−1)`–`(0,0)` not a face; ray `(1,1)` inside the cone of `(1,0)`, `(0,1)` | false without positivity | R02 |
| 3.7 | `κ = 1, 2` in dimension two | lattice length κ; `[0,2]` contains 1 | true | none |
| 4.1 `PM(v)` | vertex of `B = ℝ` | `(k^×)²` with `Λ_(σ∩σ′) = 0`; `k^×` with `Λ_σ ∩ Λ_(σ′) = ℤ` | notation | C01 |
| 4.2 | standard reflexive simplex, `v = e₁` | images `e₂, …, e_n, −(e₂ + ⋯ + e_n)`, `V(v) = V(x₁⋯x_n)` | true | none |
| 4.4 | `φ_v = max(0, m)` | rays `(−1,0)`, `(1,1)`, determinant −1, `q = xy`; `(0,1)` interior | true | C05 |
| 5.2 | `(𝔸¹, 0)`; B the standard log point | `𝒜_ℕ`; not log smooth over the trivial log point, so no `𝒜_B` | undefined | R04 |
| 5.3 | node over trivial log point | needs `ρ_q ≠ 0` in `Q = 0` | true | C07 |
| 5.5, 6.4 type | nodal cubic | two arrows ray → quadrant | type ambiguous | R03 |
| 6.1 | `⟨ℕ², (1,−1)⟩ ⊆ ℕ ⊕ ℤ` | contained in `{m ≥ 0 if n = 0}` | true | none |
| 6.4 | one node, trivial target | `Q_τ = ℕ`; `ℕ²` not basic | true | none |
| 6.4 puncture conditions | cone (2.16) | only `V_η`, `ℓ_q` | README right, filed clause false | R08 |
| 6.5 | `z ↦ z^d` | `f^♭(1) = d` | true | none |
| 7.3 sign | `[α]`; half-line | `(d′[α])(η) = (−1)^(2(deg α + 1)) ∫ d′α ∧ η`; `−∫₀^∞ g′ = g(0)` | true | none |
| 7.2, 7.1 | `f(x) = 2x` | image weight `2µ_std`; `∫ 4φ(2x) = 2∫φ` on both sides | true | none |
| 7.5 | `(1,0)`, `(1,2)`; self-intersection | determinant 2; `|det((−1,0),(0,−1))| = 1` | true | none |
| 8.2 last Check | `H ∩` tropical line, both conventions of trop | one point, `|det((1,0),(0,−1))| = 1` or `|det((1,0),(1,1))| = 1` | value true, line reflected | C04 |
| 8.3 normalisation | E reduced; general `N_E` | `μ_E = ν_E + m(1 − N_E)`, `wt = (ν_E + m)/N_E − m = wt^MN − m`; `t^a ω` adds `aN_E` to `μ_E`; `ω^⊗r` multiplies by r in both normalisations | true | none |
| 8.4 dlt sentence | `ω_X` trivial; `K_X` semi-ample | all components minimal for Ω; theorem gives all of `Sk(𝒳)` | misstated | R06 |

## Verified sound

- Dependency check: `candidate: ToricLogarithmicAndTropicalGeometryDictionary is not in the merge order yet; checked as if placed after NormalizedLinksAndModelFunctions (the intake inserts it when its design is accepted)`; `depcheck: 109 roadmaps, 504 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary …; NormalizedLinksAndModelFunctions …`; `sections: 0 finding(s)`.
- Supplier sections opened, all present under the cited ids: ConeComplexesAndSubdivisions §§1.1, 1.4, 2.4, 4.1, 6.1, 7.1, 7.3, 9.1 and Layer 2; WeilConjectures §6.2; AnalyticToricGeometryPartII §1.3 (with the `q = 0` Check); GroupSchemesOverABase §§1.1, 1.4; SchemeAndStackFoundations §§1.18, 1.19, 1.21 (quotient stacks, the unramified-stabilizer criterion, root stacks), 1.22, 1.23; WeightedBlowUps §§0.2, 0.3, 7.1; GroebnerGeometry §4.10; ScatteringDiagrams §§1.1, 1.5, 1.6, 4.4, 6.3; CrystallineCohomology CR.5:log-algebra.1–4; ToroidalEmbeddings §§0.1, 1.1, 3.2, 3.4, 8.1 (with the nodal cubic Check); TropicalAndBerkovichArithmetic §§0.22, 3.1, 4.1, 4.4; and, at the heads of their open pull requests, MinimalModelProgramDictionary §§0.4, 3.2, 5.1 and NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1, 5.4.
- Library declarations opened at the pins: `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom` (`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`); `TauCeti.Toric.Fan.nsmulHom`, `nsmulHom_one`, `nsmulHom_mul` (`…/Fan/Power.lean`); `TauCeti.AlgebraicGeometry.PointedPrestableFamily` (`TauCeti/AlgebraicGeometry/Curves/PointedPrestable/Basic.lean`); `TauCeti.AlgebraicGeometry.PrestableMap`, `.IsStableMap`, `.pullbackFunctor` (`…/Curves/StableMaps/`); Mathlib `TestFunction`, `Distribution` (`Mathlib/Analysis/Distribution/`), `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable` (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`).
- Sampled targets, every locator opened unless listed below as not verifiable: 1.1, 1.3, 2.1, 3.2, 3.4, 3.6, 3.7, 4.2, 4.4, 5.3, 6.1, 6.4, 6.5, 7.3, 7.5. Locators found as cited: 61. Remarks arising: R01 (3.4), R02 (3.6), R03 and R08 (6.4), R05 (6.4, 6.5), R07 (1.3), C01, C02, C05, C06, C07, N02.
- Manifest: 26 works cited, 26 entries; no machine path in the README, the plan or the manifest; no pull-request number, date or `set_option` in the README.
- Principles: no route-specific shortcut found; no supplier later in the order; no algorithm; one planned addition, reviewed in C03.
- Duplication by object: superforms, supercurrents, δ-forms, stacky fans, toric stacks, Artin fans, virtual resolutions, integral tropical manifolds, open gluing data, monodromy polytopes, stable log maps, punctured log maps, essential skeleta are stated by no roadmap on main and by no open roadmap pull request; "slab function" occurs in ScatteringDiagrams §§4.4 and 6.3, which 4.3 cites; "punctured map" in SymplecticFieldTheory is the homonym the Scope names; "log curve" in AnabelianGeometryAndNonabelianChabauty is the stable log curve pulled back from moduli, and LogCalabiYauPairs excludes log curves; Cox rings of normal varieties are MinimalModelProgramDictionary §5.1, cited.
- Overlap check: read ToroidalEmbeddings, ToroidalSemistableReduction, ConeComplexesAndSubdivisions (main), NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, AlgebraicGromovWittenTheory (open); nothing shared. NormalizedLinksAndModelFunctions names weight functions and the Kontsevich–Soibelman skeleton as work for its consumers, which 8.3 is; the stable-map stack of AlgebraicGromovWittenTheory §3.1 is the comparison of 6.6, made against the pinned Tau Ceti declarations.
- Downstream use: virtual resolutions of length at most `dim X` for finitely generated B-saturated graded modules on a smooth projective toric variety (Hanlon–Hicks–Lazarev, Corollary C), 6 clauses: toric variety → WeilConjectures §6.2; Cox ring, grading, irrelevant ideal → 2.1; finitely generated graded module → 2.1; B-saturated module → not defined (C06); virtual resolution → 2.2; length → 2.2.
- Downstream use: the stacks `M(X/B, β)` and `𝔐(𝒳/B, β)` (Abramovich–Chen–Gross–Siebert, Definition 3.8), 7 clauses: fs log target → CrystallineCohomology CR.5:log-algebra.1–2 and 5.1; punctured curve → 6.1; punctured map, pre-stable, stable → 6.2 and Tau Ceti `PrestableMap.IsStableMap`; global contact orders → 6.3; type → 5.5 (R03); basic → 6.4 (R03); relative Artin fan → no provider (R04).
- Downstream use: `∫_X ω` for a compactly supported δ-form of bidegree `(n, n)` on a good boundaryless analytic space (Mihatsch, Definition 4.10), 5 clauses: analytic space and tropicalization → TropicalAndBerkovichArithmetic §§0.22, 4.1; skeleton with weights → 8.1; δ-form → 7.4, 8.1; polyhedral current and its integral → 7.2, 8.2; independence of choices → cited in 8.2.
- Filed text: 27 sections compared (the scope paragraph, 26 definitions; the rules as one); departures: R07, R08; filed statements found false: R06, R08. The filed citation of AlgebraicGromovWittenTheory §3.1 is carried as the citation of the pinned Tau Ceti declarations, since that roadmap is not on main and not in the merge order; the filed citations of GeometricCurrents and DifferentialGeometry are not carried, supercurrents being built on Mathlib's `Distribution`, and the design's report says so.

## Not verifiable

- olsson-log-geometry-stacks (5.1, 5.2): recorded as uncertified; its locators were not opened.
- Not opened, outside the sample: the locators of gubler-forms-currents and chambert-loir-ducros-formes in 7.1 and 8.1; mustata-nicaise-weight-functions in 8.3–8.4 (the normalisation was recomputed instead); gubler-kunnemann-tropical-arakelov beyond the headings of Definitions 2.3, 2.9, 3.2, 5.8 and Remark 2.4; kim-log-stable-maps beyond the headings of §§4.1–4.5 and 5.2.
- The existence of the hexagon model of R02 as a manifold without boundary was not checked; it is an integral tropical manifold with boundary in the sense of 3.2, which is the generality 3.6 claims.
- Elaboration: not available in this lane; a design has no Lean file.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Licence.** mustata-nicaise-weight-functions is recorded in the manifest with licence class `operator-local`: the text was read from a copy an operator holds, not from an open repository.
- The filed supplier AlgebraicGromovWittenTheory §3.1 is an open pull request outside the merge order; the design cites the pinned Tau Ceti stable maps (`TauCeti.AlgebraicGeometry.PrestableMap`) in its place, in 6.2, 6.5 and 6.6.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "14a9be3f2814329a5b1299fe74b36a4c2e556851", "job": "REV-DESIGN-ToricLogarithmicAndTropicalGeometryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
