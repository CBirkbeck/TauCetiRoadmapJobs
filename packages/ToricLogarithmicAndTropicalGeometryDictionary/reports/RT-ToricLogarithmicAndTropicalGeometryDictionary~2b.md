<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45200#issuecomment-8071630513 -->
Red team round 2 pass b (claude) of 199ffcb

Verdict: needs_changes

**Source independence:** 7 passages compared with 5 sources in this round (4.4 with Chan–Leung–Ma §2.4 twice and with Gross–Siebert I, 5.4 with Abramovich–Chen–Gross–Siebert Appendix C, 6.1 with their Definition 2.1, 1.1 with Geraschenko–Satriano §2.2, 7.3 with Mihatsch Definition 2.29), none shared beyond formulas and one clause of five words; largest share `mihatsch-delta-forms-lubin-tate`, 40 of about 225 mentions; contents compared with `mihatsch-delta-forms-lubin-tate` §§2–4: independent (7.1 puts smooth forms first, supercurrents and the wedge product have sections of their own, flatness is absent, and the order 7.1 → 7.5 → 8.1 → 8.2 is forced by the Needs lines).

**Research link:** The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README, Downstream consumers, and the texts of the first and third, which I read in part.

**Scope:** mainstream mathematics — definitions from refereed papers: Geraschenko–Satriano (Trans. Amer. Math. Soc. 367, 2015), Borisov–Chen–Smith (J. Amer. Math. Soc. 18, 2005), Gross–Siebert (J. Amer. Math. Soc. 39, 2026), Chan–Leung–Ma (Forum Math. Pi 13, 2025), Mihatsch (Duke Math. J. 173, 2024); venues from the DOIs of the manifest and the README's reference lines, not opened at the publishers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The nodal-cubic Checks of 5.4 and 5.5 hold only for a split node, and are stated for every nodal cubic

   A reader who takes the Checks at the generality of the layer (the Conventions put Layers 5–6
   "over arbitrary fs log schemes", and 5.2 and 5.3 give their own examples over ℝ) will compute the
   wrong complex and the wrong number of types for a cubic whose node has conjugate tangent
   directions. The second Check of 5.4 (lines 1193–1196) says that for "the plane with the divisorial
   log structure of a nodal cubic" the two arrows from the ray "make `|Σ(X)|` a cone over a circle",
   and the fourth Check of 5.5 (lines 1251–1256) says "the quadrant has no automorphism in Σ that
   exchanges them, its log stratum being the node, a point", and concludes that there are two types.
   A point stratum can have monodromy: the arrows of the diagram come from specialization arrows
   between geometric points (`acgs-punctured-log-maps` lines 5464–5470), and those from a geometric
   point of the node to itself are the Galois group of its residue field, acting on the étale stalk
   `M̄ = ℕ²` through its action on the two branches. For `y² = x²(x − 1)` over ℝ the tangent cone at
   the node is `x² + y² = 0`, complex conjugation exchanges the branches, and so exchanges the two
   boundary rays of the quadrant. Then `|Σ(X)|` is the quadrant modulo that exchange, a cone over a
   segment and not over a circle; the two framed types of the 5.5 Check differ by an automorphism of
   `σ(E)`, hence are one type; and the reason given ("its log stratum being the node, a point") is
   false as a general statement. This agrees with 5.4's own bullet "Monodromy can produce arrows
   `σ → σ`" and with ToroidalEmbeddings §8.1 on main, which takes the support modulo "the
   automorphisms of `M̄_s̄` induced by étale paths in S" and whose cubic, `y² = x²(x + 1)` with
   `char k ≠ 2` (its 2.1, Checks), is split.

   The smallest repair: in the 5.4 Check write "a nodal cubic whose node is split (two rational
   tangent directions, for instance `y² = x²(x + 1)` with `char k ≠ 2`, or any nodal cubic over an
   algebraically closed field)", and in the 5.5 Check replace "its log stratum being the node, a
   point" by "the node being split, so that the Galois group of its residue field fixes the two
   branches". The instance above then serves as the negative control: for `y² = x²(x − 1)` over ℝ the
   quadrant has the exchange as an automorphism in Σ, the support is a cone over a segment, and the
   two framed types are one type. Tested on that instance: with the hypothesis added it is excluded
   from both Checks, and for `y² = x²(x + 1)` the branches `y = ±x√(x + 1)` are defined over k, the
   action is trivial, and both Checks hold as written.

**Summary.** One finding (P2), one small correction and one format note. The three findings of
round 1 are repaired and the repairs agree with the sources at their locators. The new finding is
in two Checks that the earlier passes accepted: the nodal cubic of 5.4 and 5.5 has the stated
tropicalization only when its node is split, and Layer 5 is stated over arbitrary bases. The two
Lean headline statements are true as typed and agree with the README; every supplier citation
resolves at the current main or at the open head it names.

## Round 1 findings at this head

- **Pass a, F01 (existence and uniqueness of the normalized section over any field): repaired.**
  4.3 (README lines 889–891) now reads "That such a section exists and is unique for k
  algebraically closed and compact, positive and simple `(B, P)` is a cited statement
  (Chan–Leung–Ma, Theorem 2.20, over ℂ, from GS I, Theorem 5.2, over an algebraically closed
  field)", and 4.1 (lines 813–815) says of Proposition 4.25 "where k is algebraically closed".
  Checked: `gross-siebert-log-degeneration-data-i` lines 5051–5052 (Theorem 5.2, "over an
  algebraically closed field k"), `chan-leung-ma-fukaya-conjecture` lines 812–815. The Scope list
  (lines 1945–1946) carries the same qualifier. No new error.
- **Pass a, F02 (tropicalization as a finite diagram): repaired.** 5.4 (lines 1173–1177): "The
  diagram need not be finite … So the diagram is finite, and `Σ(X)` is a generalized cone complex
  of ConeComplexesAndSubdivisions §6.1, exactly when X has finitely many log strata"; 5.5 (lines
  1203–1205) and the contract (lines 1997–1999) say the same. Checked: `acgs-punctured-log-maps`
  lines 5459–5461 (no finiteness condition in Appendix C), ConeComplexesAndSubdivisions §6.1 on
  main ("a finite diagram D of cones"). The finiteness argument is right: `Hom(M̄, ℝ_(≥0))` for a
  sharp fine M̄ is strongly convex and spanned by its rays, so a lattice isomorphism onto a face is
  fixed by the images of the primitive ray generators. The repair did not touch the two Checks of
  S01 below; the defect there is older.
- **Pass b, F01 (the log structure of `X₀†` defined in neither 4.3 nor 4.4): repaired.** 4.4
  (lines 923–948) now defines the domains `V(v)_m`, the functions `h_m`, the relation
  `f_vρ = h_(m₀)² / (h_(m₀−m₊) · h_(m₀+m₊))`, the twisted inclusion and the pull-back, and 4.3 (line
  888) says the log structure "is constructed in 4.4". Checked against
  `chan-leung-ma-fukaya-conjecture` lines 826–852: the relation, the choice of `m₊` and `m₀`, and
  the pull-back are as in (2.11)–(2.13). The three cited facts (existence of the `h_m`, uniqueness
  up to `Hom(Λ_v, O^×)`, gluing) are where the README puts them:
  `gross-siebert-log-degeneration-data-i` lines 3690–3708 (Theorem 3.22 and the first lines of its
  proof, where the kernel is the group of homomorphisms to the units), 4102–4116 (Theorem 3.27).
  I recomputed the consistency of the new text (table below). One locator in it is slightly off
  (C01).
- **Small corrections and notes of round 1.** Applied and checked at the head: the Needs lines of
  1.3, 2.1 and 4.3 (lines 289, 367, 911) and the §9.1 sentence of 3.2 (lines 495–498, checked
  against ConeComplexesAndSubdivisions §9.1 on main, whose Checks have the two-segment circle); the
  Hanlon–Hicks–Lazarev attribution (lines 377–379); the vertex point `w = 0` (lines 902–906); the
  definition of `Z_(τ,i)` (lines 953–957, as in `chan-leung-ma-fukaya-conjecture` lines 866–879);
  the sentence on contact orders in 6.2 (lines 1315–1317); the named chart σ in 5.3 (lines
  1126–1130); the clause on convex support in 3.1 (line 424). The repair kept the Needs lines of
  1.1–1.3 in the form "Layer 2 (its section on stacky fans)" and gave its reason; the reason holds
  (the supplier on main ends Layer 2 at 2.4, and the unit of this package is the only section on
  stacky fans there), so this is settled. The two comparisons the repair declined to list as needs
  (LogCalabiYauPairs §2.2, AnabelianGeometryAndNonabelianChabauty §3.2) are indeed not
  prerequisites; settled.

## C01 — The domains `V(v)_m` are attributed to GS I, Definition 4.23, which is the definition of a normalized section

In 4.4 (line 941) the closure of the locus where `z^m` does not vanish is cited as "GS I,
Definition 4.23, for the domains `V(v)_m`". Definition 4.23 defines normalized sections
(`gross-siebert-log-degeneration-data-i` lines 4693–4701); the domain appears in the paragraph
after it, where a chart `p ↦ h_p z^p` is taken with `h_p` invertible on the closure of
`{z^p ≠ 0}` (lines 4703–4706), and in the description that Proposition 3.14 gives. Write "GS I,
the paragraph after Definition 4.23".

## N01 — The route of the dense torus in 1.1 (line 136) cites `TauCeti.Toric.Fan.bot_mem` for the zero cone; the pinned Tau Ceti also has the open immersion of the torus into the scheme of a nonempty fan, `TauCeti.Toric.Fan.isOpenImmersion_denseTorusι` (file `TauCeti/Geometry/Toric/Algebraic/Fan/DenseTorus.lean`), which the sentence "whose chart `T_L` is open" could name. Density is not in the library at the pin, so the route stays.

## The adversarial pass

### Suggested.lean (5 declarations; no `variable` or `include`; all binders explicit)

I ran no Lean. I compared the five elaborated types recorded for this head with the file and with
the README; no binder is lost and the file is unchanged since round 1. The four imports exist at
the pin (including `Mathlib/Basic/Real/Basic.lean`).

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `fanRing` (abbrev, real body) | `R` comm. ring, `i : N →+ V`, `C : Set (PointedCone ℝ V)` | `C = ∅`: every p gives `X p`, so `X 0 = 0` and `X 0 = 1`: ring 0. Two rays of ℝ, `i = id` on ℤ: `X 1 · X (−1) = 0`, `X a · X b = X (a + b)` on each ray: `R[x, y]/(xy)`. `C = {⊥}`, `i = 0`: `R[N]` | equals 3.1 |
| `exists_fanRing_projections` | `hC : C.Finite`, `hface` for all ordered pairs | `π σ` on each relation: `X 0 − 1 ↦ single 0 1 − 1 = 0`; p outside every cone: `0`; p, q in a common τ: if `i (p + q) ∈ σ` then it is in `σ ⊓ τ`, a face of τ (`hface τ σ` and commutativity of ⊓), and `IsFaceOf.mem_of_smul_add_mem` at `a = 1` puts `i p`, `i q` in σ, so both sides are `single (p + q) 1`; if `i (p + q) ∉ σ` then not both are in σ and both sides are 0; no common cone: not both in σ. Injectivity: every monomial reduces to 0 or one `X p`; for `x = Σ c_p X p` with distinct p, a maximal σ containing `i p` (C finite) gives `c_p = 0`, also when i is not injective. `C = ∅`: ring 0 | true as typed; 3.1 |
| `IsStrictlyConvexOnFan` (def, real body) | explicit | fan of ℙ¹, `φ = max(0, n)`: on `ℝ_(≥0)`, `l = n`, at `−1`: `−1 < 0`; on `ℝ_(≤0)`, `l = 0`, at 1: `0 < 1`. `φ = min(0, n)`: on `ℝ_(≤0)`, `l = n`, at 1: `1 < 0` fails | the notion of 3.4 on lattice points |
| `localModelAlgebra` (def, real body) | explicit | `max(0, n)` on the two rays: generators `(m, h)`, `h ≥ max(0, m)`; `(0, 1) = (−1, 0) + (1, 1)` | equals `k[P_v]` of 4.4 |
| `exists_localModel_centralFibre` | `hC`, `hface`, `hconv`, `hφ`, `q`, `hq` | The support is a convex union of cones, so closed under sums; for σ maximal containing `i (m + m′)` and l agreeing with φ on σ, `φ(m + m′) = l m + l m′ ≤ φ m + φ m′`, with equality exactly when both lie in σ; so the monomials of the subalgebra are the `(m, h)` with `i m` in the support and `h ≥ φ m`, the map is multiplicative, onto, and its kernel is spanned by the `(m, h)`, `h > φ m`, each `q · (m, h − 1)`. Without `hconv` (two opposite quadrants): `m + m′` may leave the support, where φ is free and the last clause can fail, so the hypothesis is needed. `C = ∅`: the algebra is k and no q satisfies `hq`. `φ = |n|` on the two rays: `k[x, y, q]/(xy − q²)`, modulo q `k[x, y]/(xy)` | true as typed; 4.4 |

Headlines and padding: the Summary lists four groups of facts. The fan-ring embedding and the
central fibre are stated; the dense torus and the coarse space (no stacks at the pins), the
sheafification criterion, the pull-back from basic punctured maps, `d′[α] = [d′α]` and the weight
identities are named in the module docstring with the missing carrier. Neither theorem follows by
one tactic or one library lemma, and no declaration mirrors a Check.

### README statements (values computed in this round)

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 1.1 general case | `ℤ → 0`; `0 → ℤ`; `ℤ → ℤ ⊕ ℤ/2` | dual complexes `[0 → ℤ]`: `H¹ = ℤ`, `G = 𝔾_m`, Θ; `[ℤ → 0]`: `H⁰ = ℤ`, `B𝔾_m`; `H⁰ = 0`, `H¹ = ℤ/2` | agrees with Geraschenko–Satriano, Definitions 2.14–2.16 | none |
| 1.1 density route | chart with a nonzerodivisor monomial; zero ring | `D(χ^m)` dense exactly when `χ^m` is in no minimal prime; all empty | holds | N01 |
| 1.3 coarse-space route | ℙ(1, 2), zero cone, `J = {2}`, `J = {1}` | `|I′| = n − d = 1`; `K = 1`, `R[x₂^(±1)]`; `K = μ₂`, `R[x₁^(±2)]` | holds | none |
| 1.3 lattice alteration | simplicial σ, face τ | `N_σ ∩ span τ = N_τ`, the condition `φ_ab⁻¹(N′_b) = N′_a` of ConeComplexesAndSubdivisions §2.4 | holds | none |
| 2.1 torsion criterion | `S/(x₀, x₁)` on ℙ¹ × ℙ¹; 𝔾_m | killed by `(x_i y_j)`, `y₀` injective; `B = S` | holds | none |
| 2.1 class group | `N = N′ ⊕ N″` | `ℤ^(Σ(1))/N′^*`, the image of `N″^*` being 0 | holds | none |
| 3.1 associativity, splitting | p, q in σ, `p + q`, r in σ′; common lineality | `p + q` in the face `σ ∩ σ′`, so p, q in σ′; lineality spaces of two cones of a fan agree | holds | none |
| 3.4 uniqueness on lattice points | rational σ maximal; the two non-rational families of the Check | `l(m) = l(m + k m₀) − l(k m₀)`; ray of `e₁` maximal, spans a line; cone of `±e₁ + e₂` holds only the lattice point 0 | holds | none |
| 3.5 orientation | reversed loop | `T⁻¹(m) = m + κ⟨m, −ď⟩ d` | κ unchanged | none |
| 3.7 Check 3 | edge `τ = ω = ρ`, `κ = 1, 2` | segment of lattice length κ | elementary only for 1 | none |
| 4.1 D | squares, `μ = 2^a`, `m = (0, −1), (1, −1)`; exchange of σ, σ′ | `1/1`, `2/2`; products 1, 4; `μ_(σ′)(−m′)/μ_σ(−m)` equal to D | holds | none |
| 4.4 domains | m, m′ in a cone τ, `m + m′` in σ | `m + m′` in the face `K_σ ∩ K_τ` of `K_τ`, so `V(v)_(m+m′) ⊆ V(v)_m ∩ V(v)_(m′)` | holds | none |
| 4.4 twisted inclusion is a ring map | m, m′ in no common cone; in a common cone | `z^m z^(m′) = 0` on both sides; `h_m h_(m′) z^(m+m′)` on `V(v)_(m+m′)`, 0 off it | holds | none |
| 4.4 uniqueness clause | two solutions `h`, `h′`, `g = h′/h` | `g_σ` homomorphisms on `Λ_v`; equal on `Λ_ρ`; the relation gives `g_(σ₊)(m₊) = g_(σ₋)(m₊)` on `V_ρ(v)`, so they agree on `V_ρ(v)` | a homomorphism `Λ_v → O^×`, as GS I, Theorem 3.22 | none |
| 4.4 twist Check | `f = 1`; `f = 1 + w` | `h = 1` works; `1 = 1 + w` on no open subset of the line | holds | none |
| 4.4 bullets | `max(0, m)`; interior vertex | basis `(−1, 0)`, `(1, 1)`, `xy = q`; `φ(m) + φ(−m) > 0` | holds | none |
| 5.2 node Check | `[𝔸²/𝔾_m²] → [𝔸¹/𝔾_m]`, fibre over the closed point | `[V(xy)/𝔾_m]`, weights `(1, −1)` | holds | none |
| 5.2 `Spec ℂ` over ℝ | strict map from `𝒜_P ⊗ ℝ` | `P = P^gp`, `Spec ℝ`, no ℝ-map to `Spec ℂ` | holds | none |
| 5.4 finiteness | countably many points; `(𝔸², xy = 0)` | infinitely many zero cones; three strata | holds | none |
| 5.4, 5.5 nodal cubic | `y² = x²(x + 1)`; `y² = x²(x − 1)` over ℝ | trivial Galois action, cone over a circle, two types; branches exchanged, cone over a segment, one type | fails for the non-split node | S01 |
| 5.5 simple Σ | two arrows f, g with `π′ f = π′ g`, `π′` injective | `f = g` | holds | none |
| 6.2 (−1)-curve | ghost `(1, b)` at p on ℙ¹, `O_X(−D)|_D = O(1)` | `O(−b p) ≅ O(1)` forces `b = −1` | contact order −1 | none |
| 6.4 Checks | smooth domain; one node; base `ℕ²` | `Q_τ = 0`; ℕ; `ℕ → ℕ²` not an isomorphism | holds | none |
| 7.3 signs | `[α]`; `α ∧ [β]`; half-line | `(−1)^(2(deg α + 1)) = 1`; `(−1)^(deg α · deg β)` on both sides; `−∫₀^∞ g′ = g(0)` | holds | none |
| 7.4 half-line | `d′` of the half-line | bidegree `(1, 0)` at a point, against at least `(1, 1)` | not a δ-form | none |
| 7.5 | lines `(1, 0)`, `(1, 2)`; `L · L` | `|det| = 2`; 1 | holds | none |
| 8.1 tripod | `ζ_(0,r)`, `ζ_(1,r)`, `r < 1`; `ζ_(0,r)`, `r > 1` | `−log r`, `−log r`; `−2 log r` | two to one over `(0, ∞)` | none |
| 8.2 vertex current | `L ∩ (H + (0, c))`, `c > 0`, `c < 0`; `1 + x⁻¹ + y⁻¹ = 0` | `(c, c)` on `e₁ + e₂`, `(0, c)` on `−e₂`, `|det| = 1` each; rays `−e₁`, `−e₂`, `e₁ + e₂` under `−log` | holds | none |
| 8.3 normalisations | `μ_E = μ_div + m(1 − N_E)`; `t^a ω`; `ω^⊗r` | `wt = (μ_div + m)/N_E − m`; `+a`; `r ·` in both normalisations | holds | none |
| addition 2.5 | `coker β` finite; `1 ↦ (1, 1)`; multiplication by 0 | `Hom(coker β, ℤ) = 0`; cokernel `ℤ/2` through `b − a`; every cone to the zero cone, which a nonempty fan contains | holds | none |

### Supplier citations

Every row was resolved again at the current main, or at the open head named, by its heading; the
section check below found no unresolved citation. In this round I read for content
ConeComplexesAndSubdivisions §§2.4, 6.1 and 9.1 and its Layer 2 (for the addition),
ToroidalEmbeddings §§2.1 and 8.1 and WeightedBlowUps §7.1; for the other rows the answer in the
fourth column is that of the two independent readings of round 1, whose sections are unchanged
in number and title.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans) | yes, the unit 2.5 this package adds; Layer 2 on main ends at 2.4 | yes | |
| 1.1 | WeilConjectures §6.2 | yes | yes | |
| 1.1 | GroupSchemesOverABase §§1.1 and 1.4 | yes | yes | |
| 1.1 | SchemeAndStackFoundations §1.21 | yes | yes | |
| 1.2 | AnalyticToricGeometryPartII §1.3 | yes | yes | |
| 1.2 | ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans) | yes, unit 2.5 | yes: the bullet on multiplication by ℓ | |
| 1.3 | ConeComplexesAndSubdivisions Layer 2 (its section on stacky fans) | yes, unit 2.5 | yes | |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | yes | yes: `φ_ab⁻¹(N′_b) = N′_a` | read |
| 1.3 | SchemeAndStackFoundations §§1.21 and 1.23 | yes | yes | |
| 1.3 | WeightedBlowUps §0.3 | yes | yes | |
| 1.3 | WeightedBlowUps §7.1 | yes | yes: `[(𝔸^(Σ_𝔞(1)) ∖ V(J_Σ))/D(ℤ^(E(𝔞)))]` | read; a Check |
| 1.3 | GroupSchemesOverABase §1.4 | yes | yes | |
| 1.3 | WeilConjectures §6.2 | yes | yes | |
| 2.1 | WeightedBlowUps §§0.2 and 0.3 | yes | yes | |
| 2.1 | WeightedBlowUps §7.1 | yes | yes: `J_Σ` | read; a comparison |
| 2.1 | SchemeAndStackFoundations §1.22 | yes | yes | |
| 2.1 | GroebnerGeometry §4.10 | yes | yes | |
| 2.1 | MinimalModelProgramDictionary §5.1 | yes, open head | yes | |
| 3.1 | ScatteringDiagrams §1.1 | yes | yes | |
| 3.1 | ToroidalEmbeddings §1.1 | yes | yes | |
| 3.2 | ScatteringDiagrams §§1.1, 1.5 and 1.6 | yes | yes | |
| 3.2 | ConeComplexesAndSubdivisions §§7.1 and 9.1 | yes | yes: §9.1 has the finite posets with each face the image of exactly one cell, and the two-segment circle | §9.1 read |
| 3.3 | ScatteringDiagrams §§1.5 and 6.3 | yes | yes | |
| 3.4 | ConeComplexesAndSubdivisions §§4.1 and 7.3 | yes | yes | |
| 3.4 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.7 | ScatteringDiagrams §1.5 | yes | yes | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 4.3 | ScatteringDiagrams §4.4 | yes | yes | |
| 4.3 | ScatteringDiagrams §6.3 | yes | yes | a Check |
| 4.4 | ToroidalEmbeddings §1.1 | yes | yes | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes: inverse image log structures | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes: log smoothness | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | |
| 5.1 | SchemeAndStackFoundations §§1.18 and 1.19 | yes | yes | |
| 5.2 | ToroidalEmbeddings §§1.1 and 3.4 | yes | yes | |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | yes | yes | |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | yes | yes, for finite diagrams, as 5.4 now says | read |
| 5.4 | ToroidalEmbeddings §§3.4 and 8.1 | yes | yes, for the split cubic of its 2.1 | read; S01 |
| 5.5 | ConeComplexesAndSubdivisions §§1.1 and 6.1 | yes | yes | |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | yes | yes | |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | yes | yes | |
| 6.6 | SchemeAndStackFoundations §1.18 | yes | yes | |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 7.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4 | yes | yes | |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | a Check |
| 8.3 | NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4 | yes, open head | yes | |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.4 | MinimalModelProgramDictionary §§0.4 and 3.2 | yes, open head | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §§5.1 and 5.4 | yes, open head | yes | |

### The dependency and section checks

    depcheck: 134 roadmaps, 644 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
    sections: 0 finding(s) against 946c4981b0ea (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. No supplier is on the list of roadmaps never to cite.

## Verified sound

- Declarations read: 5 of 5 (the whole file, 137 lines), each against its recorded elaborated type
  and its README statement. No `set_option`, no `lemma`, no sorry'd data, no placeholder.
- Targets read: the 36 numbered sections, the Conventions, the lists at the end, and the added
  unit (README lines 1–2137, whole).
- Locators verified in this round: 33, in 6 sources (Chan–Leung–Ma 8, Gross–Siebert I 6,
  Abramovich–Chen–Gross–Siebert 4, Geraschenko–Satriano 7, Mihatsch 2, Mustaţă–Nicaise 6); one is
  slightly off (C01). The others stand on the 181 and about 150 of the two passes of round 1.
- Checks tested: all read; about 45 recomputed (table above); two false without a hypothesis
  (S01), none vacuous.
- Sibling citations checked: 55 rows, all present at the current main or the open head; pinned
  declarations: the 16 Tau Ceti names of the contracts and
  `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`, `TestFunction`, `Distribution`,
  `PointedCone.IsFaceOf` found at the pins (the README's description of `IsFaceOf` is exact).
- The addition (ConeComplexesAndSubdivisions §2.5): the supplier is on main, Layer 2 ends at 2.4,
  the unit has the form of 2.4, its four facts follow from 1.4, 2.4 and the cited declarations,
  its Checks compute, it carries no record line and no gap. The pull request changes only the
  package folder.
- Ownership: no second plan and no shared id among the open pull requests. I searched main and
  the open heads for stacky fans, toric stacks, punctured maps and curves, superforms, Artin fans,
  virtual resolutions, slab functions, the essential skeleton and integral tropical manifolds: no
  other roadmap states any of them. The only hits are a reference title in ToroidalEmbeddings, a
  remark on a slab function in a worked example of ScatteringDiagrams §6.3, and two unrelated uses
  of the words "punctured map". No fully qualified name of `Suggested.lean` is declared elsewhere.
- The roadmap as a record: the roadmap is new to main; nothing to compare.
- Filed text: 27 sections compared (the scope paragraph and the 26 definitions of board issue 41468); departures: none. The row `corrected:` for the local model of 4.4 (pass b, F01 of round 1) was checked against that finding and the source, and the earlier corrected rows are unchanged at this head.

Source independence: 7 passages compared with 5 sources in this round (4.4 with Chan–Leung–Ma §2.4 twice and with Gross–Siebert I, 5.4 with Abramovich–Chen–Gross–Siebert Appendix C, 6.1 with their Definition 2.1, 1.1 with Geraschenko–Satriano §2.2, 7.3 with Mihatsch Definition 2.29), none shared beyond formulas and one clause of five words; largest share `mihatsch-delta-forms-lubin-tate`, 40 of about 225 mentions; contents compared with `mihatsch-delta-forms-lubin-tate` §§2–4: independent (7.1 puts smooth forms first, supercurrents and the wedge product have sections of their own, flatness is absent, and the order 7.1 → 7.5 → 8.1 → 8.2 is forced by the Needs lines).

Research link: The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README, Downstream consumers, and the texts of the first and third, which I read in part.

Scope: mainstream mathematics — definitions from refereed papers: Geraschenko–Satriano (Trans. Amer. Math. Soc. 367, 2015), Borisov–Chen–Smith (J. Amer. Math. Soc. 18, 2005), Gross–Siebert (J. Amer. Math. Soc. 39, 2026), Chan–Leung–Ma (Forum Math. Pi 13, 2025), Mihatsch (Duke Math. J. 173, 2024); venues from the DOIs of the manifest and the README's reference lines, not opened at the publishers.

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks*: recorded as uncertified; its four locators
  are unread.
- Whether `Suggested.lean` elaborates: I ran no Lean; the recorded elaborated types are what I
  compared.
- The repair's statement that the section check refuses `ConeComplexesAndSubdivisions §2.5` on a
  Needs line: I did not rerun it on a changed copy; it is consistent with the supplier on main
  having no 2.5.
- The content of the supplier sections not marked "read" in the table: confirmed present, content
  as read in round 1.
- Gross–Siebert I, Theorem 3.22, at the generality 4.4 uses it (a vertex chart with several
  maximal cones): I read the statement and the opening of the proof, and checked the uniqueness
  clause by the computation in the table, not the existence clause.

## Source issues

- **Misprint** in chan-leung-ma-fukaya-conjecture at §2.4, between (2.11) and (2.12), printed page 18: the source says each twisting function lives on the locus where its monomial is a unit; it should be the closure of the locus where the monomial is nonzero, as in Gross–Siebert I after Definition 4.23, since (2.13) restricts to a stratum where two of the monomials vanish; affects nothing.

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs in `sources.toml` and the README's reference lines; no publisher page was opened in this round.
- Locators follow the arXiv versions the References list; the published numbering of Chan–Leung–Ma and of Mihatsch was not compared with them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "199ffcb4955211867d5e870a42eaf122a2415364", "job": "RT-ToricLogarithmicAndTropicalGeometryDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
