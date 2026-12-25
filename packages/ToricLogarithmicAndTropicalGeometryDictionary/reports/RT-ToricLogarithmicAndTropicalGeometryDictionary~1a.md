<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45200#issuecomment-8069608901 -->
Red team round 1 pass a (claude) of d45e9b4

Verdict: needs_changes

**Source independence:** 16 passages compared with 11 sources, none shared beyond formulas and lists of hypotheses; largest share `mihatsch-delta-forms-lubin-tate`, 38 of about 270 source mentions; contents compared with `mihatsch-delta-forms-lubin-tate` and `acgs-punctured-log-maps`: independent (Layer 7 puts balancing with weights before supercurrents and Layer 5 puts tropical maps before punctured curves, neither in the source's order).

**Research link:** The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README, Downstream consumers, and the texts of the first, third and fourth, which I read.

**Scope:** mainstream mathematics — definitions from refereed papers: Borisov–Chen–Smith (J. Amer. Math. Soc. 2005), Geraschenko–Satriano (Trans. Amer. Math. Soc. 2015), Gross–Siebert (J. Amer. Math. Soc. 2013 and 2026), Mihatsch (Duke Math. J. 2024), Chan–Leung–Ma (Forum Math. Pi 2025); venues read from the DOIs the manifest records, not opened at the publishers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The existence and uniqueness of the normalized section in 4.3 is cited for an arbitrary field, but both sources prove it over an algebraically closed field

   Layer 4 opens with "Throughout this layer k is a field", and 4.3 (the sentence ending the
   definition, README line 883) says that a normalized section satisfying the multiplicative condition
   "exists and is unique for compact, positive and simple `(B, P)`", citing Chan–Leung–Ma,
   Theorem 2.20, from Gross–Siebert I, Theorem 5.2. A reader takes this as a statement over every
   field. Gross–Siebert I, Theorem 5.2, takes the open gluing data "over an algebraically closed
   field k" (`gross-siebert-log-degeneration-data-i` line 5051), its Sections 4 and 5 work over
   `S = Spec k` with k algebraically closed throughout (lines 3640 and 5036), and the proof uses the
   hypothesis (line 5177). Chan–Leung–Ma, Theorem 2.20, is over ℂ (`chan-leung-ma-fukaya-conjecture`
   line 812). The same holds for the criterion the lifting condition of 4.1 is taken from
   (Gross–Siebert I, Proposition 4.25, in the same Section 4). Sections 6.4, 6.5 and 6.6 already carry
   their sources' standing hypotheses with each cited fact; 4.3 does not. The smallest change: in that
   sentence write "for k algebraically closed and compact, positive and simple `(B, P)`", and the same
   qualifier where 4.1 attributes the lifting condition to Proposition 4.25. Nothing else in Layer 4
   needs it: the colimit of 4.2 is cited from Gross–Siebert I, §2.2 and Proposition 2.32, which are
   stated over a base scheme (line 2793), and the Lean statement `exists_localModel_centralFibre` is
   proved by the README's own route over any field.

2. **F02** (P2) The tropicalization of 5.4 is defined for every fine log algebraic stack as a generalized cone complex of ConeComplexesAndSubdivisions §6.1, whose diagrams are finite

   In 5.4 (README line 1107) `Σ(X)` is "the generalized cone complex given, as in
   ConeComplexesAndSubdivisions §6.1, by a diagram of cones indexed by the log strata of X", for any
   fine log algebraic stack X, and `X ↦ Σ(X)` is called a functor. ConeComplexesAndSubdivisions §6.1
   defines a generalized cone complex as "a finite diagram D of cones with integral structure". A
   stack with infinitely many log strata has no such object. The README's own first Check gives the
   instance: "a scheme with the trivial log structure has one zero cone for each connected component",
   so the disjoint union of countably many copies of `Spec k` has a diagram of infinitely many zero
   cones, which §6.1 does not admit. The case is not marginal for this roadmap: 5.5 takes `Σ` "in
   practice `Σ(X)`", and the stacks of 6.6 and the Artin fans of 5.2 are only locally of finite type.
   Two repairs, either sufficient: (a) add the hypothesis "with finitely many log strata" in the first
   sentence of 5.4 and in the functoriality sentence, and say in 5.5 that the target is assumed so; or
   (b) keep the generality and say that the diagram may be infinite, that it is a generalized cone
   complex of §6.1 exactly when the log strata are finitely many, and that 5.5 uses only the cones and
   arrows of the diagram. Tested on the instance: under (a) the infinite disjoint union is excluded,
   under (b) it is an infinite diagram of zero cones and no claim about §6.1 is made for it.

**Summary.** Two findings (both P2, each a missing hypothesis that one added clause repairs), four
small corrections and two format notes. The two Lean headline statements are true as typed, every
cited supplier section exists, and the filed text is carried with no departure.

## C01 — The Needs lines of 1.1, 1.2 and 1.3 cite the stacky-fan unit as "Layer 2 (its section on stacky fans)" while the text and the supplier contracts cite it as §2.5

The package writes the unit with the id 2.5 (the addition for ConeComplexesAndSubdivisions,
Layer 2, after 2.4, the next free id there: I checked that the supplier on main ends that layer at
2.4 and writes "§2.5" only after a source's name). The opening of 1.1, the Scope section and the
contract entry cite §2.5; the three Needs lines (README lines 168, 204, 287) and the Dependencies
paragraph of Layer 1 (line 301) cite the layer and a description, the form of a design. A consumer
who follows a Needs line finds no section number. Write `ConeComplexesAndSubdivisions §2.5` in
those four places.

## C02 — Three Needs lines omit a section their text uses, and one lists a section its text does not use

1.3 (its last Check) and 2.1 (the sentence on `J_Σ`) use WeightedBlowUps §7.1, but their Needs lines
list only §0.3, respectively §§0.2 and 0.3. The second Check of 4.3 uses ScatteringDiagrams §6.3,
and its Needs line lists only §4.4. Conversely the Needs line of 3.2 lists
ConeComplexesAndSubdivisions §9.1, which the text of 3.2 never invokes (the Checks use §7.1 only).
Add the three sections, marked as used by a Check where that is so, and either say in 3.2 what §9.1
supplies (the lattice polytopal complexes that the bounded case of an integral polyhedral complex
is) or drop it from that line. No edge between roadmaps changes.

## C03 — 2.2 attributes to Hanlon–Hicks–Lazarev's Corollary C a statement "for smooth toric varieties and stacks"; the corollary is for smooth projective toric varieties

The parenthesis after the definition (README line 379) cites "Hanlon–Hicks–Lazarev, §1,
Corollary C and the paragraph before it, for smooth toric varieties and stacks". Corollary C reads
"Let X be a smooth projective toric variety with Cox ring R and irrelevant ideal B"
(`hanlon-hicks-lazarev-resolutions` line 132), and the paragraph before it speaks of the Cox ring of
a smooth toric variety. Write "for smooth projective toric varieties", or cite the statement of
that paper that covers toric stacks.

## C04 — The second Check of 4.3 evaluates the slab function at "the vertex point w = 0" of an algebra in which w is invertible

The Check (README line 891) presents the local model as ScatteringDiagrams §4.4's slab algebra
`S[w^(±1)][X, Y]/(XY − q)` and then says `1 + w` is "normalized because it is 1 at the vertex point
`w = 0`". In that algebra w is a unit, so `w = 0` is not a point of its spectrum; the point lies
in the chart `V(v)`, where the slab stratum is an affine line with coordinate w. Say so ("on the
chart `V(v)`, where w extends to a coordinate of the stratum of ρ, the vertex point is `w = 0`").

## N01 — The added unit gives a full bibliographic entry in its text

ConeComplexesAndSubdivisions cites sources by authors and locator and lists them under References;
the unit `### 2.5 Stacky fans` writes journal, volume and year inline. At the port, move the entry
to the supplier's References and keep "Geraschenko–Satriano, Definition 2.15" in the unit.

## N02 — 3.1 attributes the monoid ring of a fan to a paragraph that assumes convex support

Gross–Siebert define `k[Σ]` for a fan of convex cones "with `|Σ|` convex"
(`gross-siebert-real-affine-complex` lines 741–748). 3.1 drops that hypothesis, correctly, since
its associativity argument does not use it; a clause "there for convex support" would tell the
reader that the generality is the roadmap's.

## Questions for the author

- Olsson's locators (Definition 5.1, Corollary 5.8, §5, Proposition 5.17, in 5.1 and its Checks) are
  recorded as uncertified and I could not open the text. Are they the numbers of the published
  version?

## The adversarial pass

### Suggested.lean (5 declarations, no section variables, no `variable` or `include` block)

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `fanRing` (abbrev, real body) | binders explicit: `R`, `i : N →+ V`, `C : Set (PointedCone ℝ V)` | `C = ∅`: relations give `X 0 = 1` and `X 0 = 0`, ring 0, README "zero ring" ✓. `C = {⊥}`, `i = 0`, `N = ℤ`: every p has `i p ∈ ⊥`, relations `X p X q = X (p+q)`, ring `R[ℤ]`. Two rays of ℝ: `X 1 · X (−1) = 0`, `R[x, y]/(xy)` ✓ | sound |
| `exists_fanRing_projections` | `hC : C.Finite`, `hface : (σ ⊓ τ).IsFaceOf σ` for all pairs | Well-definedness of `π σ` on each relation: `X 0 − 1 ↦ single 0 1 − 1 = 0` (0 ∈ σ); p, q in a common τ with `i (p+q) ∈ σ`: `p + q ∈ σ ⊓ τ`, a face of τ (`hface τ σ`, commutativity of ⊓), and `IsFaceOf.mem_of_smul_add_mem` at `a = 1` gives `i p, i q ∈ σ`; no common cone: not both in σ. Injectivity: classes of `X p`, `i p` in the support, span; a p in the support lies in a maximal cone (finiteness); distinct p give distinct `single p 1`, also when i is not injective (`i = 0`: `π ⊥` is the identity of `R[N]`). `C = ∅`: no σ, ring 0, conclusion `x = 0` holds | true as typed; equals README 3.1 |
| `IsStrictlyConvexOnFan` (def, real body) | explicit binders | fan of ℙ¹, `φ = max(0, n)`: σ = ℝ≥0, `l = n`, at `m = −1`: `−1 < 0` ✓; `φ = min(0, n)`: σ = ℝ≤0, `l = n`, at `m = 1`: `1 < 0` false, so not strictly convex ✓. Family with a maximal cone holding only the lattice point 0 (README 3.4, last Check): every `l = c·n` agrees there, `c < φ 1` for all c fails, so no φ qualifies | the intended notion on lattice points |
| `localModelAlgebra` (def, real body) | explicit binders | `φ = max(0, n)` on the two rays: generators `(m, h)`, `h ≥ max(0, m)`, the monoid of `(−1, 0)`, `(1, 1)` ✓ | sound |
| `exists_localModel_centralFibre` | `hC`, `hface`, `hconv`, `hφ`, `q` with `hq` | Monomials of the subalgebra: sums of generators; `l_σ ≤ φ` on the support (σ maximal containing `i (m+m′)`), so `φ (m+m′) ≤ φ m + φ m′`, equality iff both in σ; hence exactly the `(m, h)` with `h ≥ φ m`, and the last clause is consistent. `φ = \|n\|` on the two rays of ℝ: `k[x, y, q]/(xy − q²)`, mod q `k[x, y]/(xy)` ✓. `i = 0`, `C = {⊥}`: φ additive, `k[N × ℕ]/(q) = k[N]` ✓. `C = ∅`: algebra is k, no q satisfies `hq` (field nontrivial), vacuous. Kernel: a monomial with `h > φ m` is `q · (m, h − 1)` | true as typed; equals README 4.4 |

No declaration follows from one tactic or one library lemma; none mirrors a Check. I ran no Lean;
the elaborated types I compared are the five recorded for this head.

### README targets (26 numbered sections, the addition, the Conventions)

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| Conventions, convexity | `max(0, x)`, `P = [−1, 0]`; `min(0, x)` at 0 | `−h_P(x) = max(0, x)`; `0 > −½` | ✓ | none |
| Conventions, superforms | r = 2 | reordering sign `(−1)^(r(r−1)/2) = −1` | ✓ | none |
| Conventions, weights | reduced fibre, no zeros | `μ = ord + m(1 − N)`; `0` here, `m` in the other normalisation | ✓ | none |
| 1.1 general case | `ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1, 1)` | dual `(x, y) ↦ (x + y, 2y)`, det 2, `H⁰ = 0`, `H¹ = ℤ/2`, image of `L^*` is `(1, 0) =` image of `(1, 0)`: zero | ✓ `𝔸¹ × Bμ₂` | none |
| 1.1 Checks | ℙⁿ; `N = 0`; doubled origin; empty fan; `β = p` over 𝔽_p | coker ℤ via `Σ a_i`; `G = 𝔾_m`; weights `(1, −1)`; ∅ vs `T_N ≠ ∅`; `[𝔾_m/μ_p] = 𝔾_m` needs fppf torsors, which SchemeAndStackFoundations §1.21 uses | ✓ | none |
| 1.1 density route | zero ring; monomial on a chart | all empty; multiplication by `χ^m` injective on a free module | ✓ | none |
| 1.2 | `F_ℓ` on 𝔾_m, ℙⁿ, root stack, 𝔽₄, ℓ = 0 | degree ℓ, `ℓⁿ`; `ζ^m = 1`; `a ↦ a` vs `a + 1`; `t ↦ 1` | ✓ | none |
| 1.3 coarse-space route | ℙ(1, 2), zero cone, `J = {2}` and `J = {1}` | `\|I′\| = n − d`; `K = 1`, `R[x₂^(±1)]`; `K = μ₂`, `R[x₁^(±2)]` | ✓ | none |
| 1.3 Checks | weights `(6, 4)`: `ℤ³/⟨(2, −3, 0), (1, 0, 2)⟩` | minors 3, 4, −6, gcd 1, quotient ℤ by `(6, 4, −3)` | ✓ | none |
| 1.3 lattice alteration | simplicial σ, face τ | `N_σ ∩ span τ = N_τ` by independence of the `b_i` | ✓ | none |
| 2.1 | 𝔾_m; ℙ¹ × ℙ¹ | `B = S`; `B = (x_i y_j)`, `S/(x₀, x₁)` killed by B, `y₀` injective on it | ✓ | none |
| 2.2 | Koszul on ℙⁿ; `S/B^k`; 𝔾_m | `H₀ = S/B`, B-torsion; zero complex; free resolutions only | ✓ | C03 |
| 3.1 | two rays; four quadrants; ℙ²; cone `(1, 0), (1, 2)` | `xy`; `(xu, yv)`, four planes; `xyw`; `w² = x₁x₂` | ✓ | N02 |
| 3.2 | two-segment circle; L-shape; `F₁` shear | two vertices shared; three quadrants not convex; `−e₁ ↦ −e₁ + e₂` | ✓ | C02 |
| 3.3, 3.5 | focus-focus | `m + u·(0, −1) = (u, v − u)`, κ = 1; reversed loop κ = 1 | ✓ | none |
| 3.4 additive form | `max(0, ±1)`; non-rational families | `1 ≠ 0`; ray of `e₁` maximal of dimension 1 | ✓ | none |
| 3.6 hexagon | differences of the `a_i`; corner cones; diamond | κ = `(1, −1, 1, 1, −1, 1)`; each `−a_i` in its corner cone; ray `(1, 1)` interior to `cone((1, 0), (0, 1))`; `Δ_ρ(τ)` from a vertex to the centre | ✓ | none |
| 3.7 | κ = 1, 2 | unit segment elementary; `[0, 2]` contains 1 | ✓ | none |
| 4.1 | squares, `μ = 2^a`, `m = (0, −1), (1, −1)` | quotient 1, 1; product 1, 4 | ✓ | none |
| 4.2 | reflexive simplex; circle of l segments | `x₁ ⋯ x_n = 0`; cycle of l lines, `l ≥ 2` | ✓ | none |
| 4.3 | field not algebraically closed | sources assume it | hypothesis missing | R01, C04 |
| 4.4 | `max(0, m)`; interior vertex | basis `(−1, 0), (1, 1)`, `xy = q`; `φ(m) + φ(−m) > 0` | ✓ | none |
| 5.1, 5.2 | `𝔸¹` divisorial to trivial; node over the log point; `Spec ℂ` over ℝ | not strict; `[V(xy)/𝔾_m]`, weights `(1, −1)`; no Artin cone maps to it | ✓ | none |
| 5.3 | ℙ¹ marked at 0; nodal curve over the trivial log point | no function with one simple zero; `ρ_q ≠ 0` impossible in `Q = 0` | ✓ | none |
| 5.4 | countably many points | infinitely many zero cones | not a finite diagram | R02 |
| 5.5 | one edge, slope 2; slope −1 leg | `h_s(v₂) = 2s`; length at most `a(s)` | ✓ | none |
| 6.1–6.6 | standard log point; trivial target; one node | `(1, −1)` has α = 0; `Q_τ = 0`; `Q_τ = ℕ` | ✓ | none |
| 7.1–7.3 | `F = 2x`; `[α]`; half-line | `4φ(2x)`, integral `2∫φ`; `d′[α] = [d′α]` with `(−1)^(deg + 1)` twice; `g(0)` | ✓ | none |
| 7.4, 7.5 | tropical line; lines `(1, 0), (1, 2)` | rays sum to 0; weight 2; self-intersection 1 | ✓ | none |
| 8.1 | `x(x − 1)` on `𝔸¹ ∖ {0, 1}` | `−log r`, `−log r`, `−2 log r`: two to one over `(0, ∞)` | ✓ | none |
| 8.2 | `t ↦ t²`; H through the vertex of L | `2∫φ`; one point of weight `\|det\| = 1` on either side | ✓ | none |
| 8.3, 8.4 | `t^a ω`, `ω^⊗r`; type `I_n` | `μ + aN`, `rμ`; weight 0 here, 1 in the other normalisation | ✓ | none |
| addition 2.5 | `β = m` on ℤ; `1 ↦ (1, 1)` into `ℤ ⊕ ℤ/2`; identity of `ℤ²` | coker `ℤ/m`; coker `ℤ/2` via `b − a`; quadrant in no cone of the two-ray fan | ✓ | N01 |

### Supplier citations of the Needs lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, as the added unit 2.5 | yes | C01 |
| 1.1 | WeilConjectures §6.2 | yes | yes: any ring, empty fan, equivariant maps | |
| 1.1 | GroupSchemesOverABase §§1.1 and 1.4 | yes | yes: kernel `D(M/φ.range)`, faithfully flat for injective φ | |
| 1.1 | SchemeAndStackFoundations §1.21 | yes | yes: fppf quotient stacks, torsor description | |
| 1.2 | AnalyticToricGeometryPartII §1.3 | yes | yes: `φ_q`, identity and composition, the `q = 0` Check | |
| 1.2 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, unit 2.5 | yes: multiplication by ℓ | C01 |
| 1.3 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, unit 2.5 | yes | C01 |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | yes | yes: lattice alterations | |
| 1.3 | SchemeAndStackFoundations §§1.21 and 1.23 | yes | yes: unramified-stabilizer criterion, root stacks, coarse spaces | |
| 1.3 | WeightedBlowUps §0.3 | yes | yes: coarse space for finite M, every base change | §7.1 used, not listed (C02) |
| 1.3 | GroupSchemesOverABase §1.4 | yes | yes | |
| 1.3 | WeilConjectures §6.2 | yes | yes | |
| 2.1 | WeightedBlowUps §§0.2 and 0.3 | yes | yes: graded modules as quasi-coherent sheaves | §7.1 used, not listed (C02) |
| 2.1 | SchemeAndStackFoundations §1.22 | yes | yes | |
| 2.1 | GroebnerGeometry §4.10 | yes | yes: graded sheafification on ℙⁿ, any ring | |
| 2.1 | MinimalModelProgramDictionary §5.1 | yes, at the open head | yes: Cox rings, finitely generated class group | |
| 3.1 | ScatteringDiagrams §1.1 | yes | yes: lineality, *IsConical* | |
| 3.1 | ToroidalEmbeddings §1.1 | yes | yes: `R[P]` as `AddMonoidAlgebra` | |
| 3.2 | ScatteringDiagrams §§1.1, 1.5 and 1.6 | yes | yes: *PolyhedralGluing* with the single-common-face condition, facet maps | |
| 3.2 | ConeComplexesAndSubdivisions §§7.1 and 9.1 | yes | §7.1 yes (minimizing-cone convention); §9.1 not used in the text | C02 |
| 3.3 | ScatteringDiagrams §§1.5 and 6.3 | yes | yes: `T(u, v) = (u, v − u)` above the origin | |
| 3.4 | ConeComplexesAndSubdivisions §§4.1 and 7.3 | yes | yes: convexity over a complex against absolute convexity, additive form, `h_{P_ψ} = ψ` | |
| 3.4 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.7 | ScatteringDiagrams §1.5 | yes | yes | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 4.3 | ScatteringDiagrams §4.4 | yes | yes: `N_b = S[Λ_b][X, Y]/(XY − q)` | §6.3 used, not listed (C02) |
| 4.4 | ToroidalEmbeddings §1.1 | yes | yes | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1; §CR.5:log-algebra.4 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1; §CR.5:log-algebra.2 | yes | yes: étale log structures, strict morphisms, fs fibre products | |
| 5.1 | SchemeAndStackFoundations §§1.18 and 1.19 | yes | yes | |
| 5.2 | ToroidalEmbeddings §§1.1 and 3.4 | yes | yes: the quadrant Check | |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | yes | yes | |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | yes | only for finitely many strata | R02 |
| 5.4 | ToroidalEmbeddings §§3.4 and 8.1 | yes | yes: the nodal cubic Check | |
| 5.5 | ConeComplexesAndSubdivisions §§1.1 and 6.1 | yes | yes | R02 for `Σ(X)` |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | yes | yes: metric graphs with vertex genus | |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | yes | yes | |
| 6.6 | SchemeAndStackFoundations §1.18 | yes | yes | |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | yes | yes: the nonprimitive-normal Check | |
| 7.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4 | yes | yes: `⟨trop(x), u⟩ = −log\|χ^u(x)\|` | |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4 | yes, at the open head | yes: models, divisorial points of models, `Sk(𝒳)`, `ρ_𝒳` | |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.4 | MinimalModelProgramDictionary §§0.4 and 3.2 | yes, at the open head | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §§5.1 and 5.4 | yes, at the open head | yes | |

### The dependency and section checks

    depcheck: 133 roadmaps, 638 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
    sections: 0 finding(s) against b27f1dddc705 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order; none is on the
list of roadmaps never to cite.

## Verified sound

- Declarations read: 5 of 5, each compared with its elaborated type and its README statement
  (3.1, 3.4, 4.4). Imports: four Mathlib modules, all present at the pin. No `set_option`, no
  `lemma`, no sorry'd data, no placeholder.
- Headline theorems: the Summary names four groups of facts. The fan-ring embedding and the central
  fibre of the local model are stated; the dense torus of a toric stack, the sheafification
  criterion, the monodromy data, the pull-back from basic punctured maps, `d′[α] = [d′α]` and the
  weight identities are each named in the module docstring with the missing carrier. I found no
  further headline statable at the pins and no padding.
- Targets read: 26 numbered sections, the Conventions, the added unit.
- Locators verified against the texts: 181, in 18 sources, with the section headings only of 4 more (Geraschenko–Satriano 17,
  Borisov–Chen–Smith 7, Gross–Siebert real-affine 13, Gross–Siebert I 14, Chan–Leung–Ma 16,
  Abramovich–Chen–Gross–Siebert 23, Gross–Siebert log GW 9, Abramovich–Wise 10, Mihatsch 33,
  Mustaţă–Nicaise 14, Nicaise–Xu 4, Berkesch–Erman–Smith 3, Hanlon–Hicks–Lazarev 2, Cox 3,
  Gubler–Künnemann 9, Lagerberg 1, Gubler 1, Jensen–Yu 2; headings only: Kim, Abramovich–Chen,
  Yang Li and Gross–Siebert intrinsic). One does not support its claim as stated
  (R01) and one is described too widely (C03).
- Checks tested: all 137 read (133 in the README, 4 in the added unit); those of the table above
  recomputed, about a third of them; none false, none vacuous, one imprecise (C04).
- Sibling citations checked: 49 rows above, all sections present; pinned declarations: the 16 Tau Ceti
  names and the Mathlib names of the contracts, all found at the pins in the namespaces written.
- Ownership: searched every roadmap on main and at the open heads for stacky fans, toric stacks,
  fantastacks, Artin fans, punctured log maps, stable log maps, superforms, δ-forms, virtual
  resolutions, tropical manifolds, open gluing data, slab functions, weight functions and the
  essential skeleton. No second owner. The Kontsevich–Soibelman skeleton appears in
  NormalizedLinksAndModelFunctions only as out of its scope. No fully qualified name of
  `Suggested.lean` is declared by another roadmap.
- The addition: Layer 2 of ConeComplexesAndSubdivisions on main ends at 2.4; 2.5 is free; the unit
  has the form of 2.4 (heading, inline Needs, "Prove", Checks); its four facts follow from 1.4, 2.4
  and the cited declarations; its sources are cited with locators the README gives; the
  supplier's `Suggested.lean` carries no signature for the units of that layer's kind, so none is
  owed. The change touches only the package folder.
- Filed text: 27 sections compared (the scope paragraph and the 26 definitions of board issue 41468, with the rules as one); departures: none. The rows `corrected:` of the earlier reports were checked on the mathematics: the basic monoid without puncture conditions (`acgs-punctured-log-maps` lines 1255–1257), the essential skeleton of a good minimal dlt-model (`nicaise-xu-essential-skeleton` line 467), the empty fan in 1.1 (computed), the vertex required of a cell (`gross-siebert-real-affine-complex` line 290), the plural strata in 4.2 (the two-segment circle), and the restriction of tropical families to faces (`acgs-punctured-log-maps` lines 1899–1911). The filed suppliers AlgebraicGromovWittenTheory, PolyhedralAndCubicalComplexes, DifferentialGeometry and GeometricCurrents are named without statements; the first is on no branch I can read (GromovWittenTheory on main is the symplectic theory, another text), and the package cites the pinned Tau Ceti stable maps and Mathlib carriers instead, as the accepted design recorded.

Source independence: 16 passages compared with 11 sources, none shared beyond formulas and lists of hypotheses; largest share `mihatsch-delta-forms-lubin-tate`, 38 of about 270 source mentions; contents compared with `mihatsch-delta-forms-lubin-tate` and `acgs-punctured-log-maps`: independent (Layer 7 puts balancing with weights before supercurrents and Layer 5 puts tropical maps before punctured curves, neither in the source's order).

Research link: The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; README, Downstream consumers, and the texts of the first, third and fourth, which I read.

Scope: mainstream mathematics — definitions from refereed papers: Borisov–Chen–Smith (J. Amer. Math. Soc. 2005), Geraschenko–Satriano (Trans. Amer. Math. Soc. 2015), Gross–Siebert (J. Amer. Math. Soc. 2013 and 2026), Mihatsch (Duke Math. J. 2024), Chan–Leung–Ma (Forum Math. Pi 2025); venues read from the DOIs the manifest records, not opened at the publishers.

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks*: recorded as uncertified; four locators
  unread.
- Chambert-Loir–Ducros, §1, and Gubler, 2.1–2.2 and §§4–5, 7: cited for standard definitions; I
  opened only Gubler 2.4.
- Kim §§4.1–4.5 and 5.2, Abramovich–Chen §2.3, Definition 3.15 and §4, Yang Li §2.3,
  Gross–Siebert intrinsic, Basic Setup 1.3 and §2.2.4: I confirmed that the items exist with the
  subject named, not their content line by line.
- The elaboration of `Suggested.lean`: I ran no Lean, as instructed; I relied on the recorded
  elaborated types.
- The finiteness of `Z_Σ × G_Σ → Z_Σ × Z_Σ` over every ring (1.3) is a target with a route, not a
  cited fact; I checked the route's algebra on ℙ(1, 2) only.

## Source issues

- none

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs in `sources.toml` and from the filed text of
  board issue 41468; I did not open the publishers' pages.
- Six cited texts are read from arXiv preprints whose numbering the README says it follows; the
  published numbering of Chan–Leung–Ma and of Mihatsch was not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d45e9b400c9d49a19c8794de933edcdc0b99cacf", "job": "RT-ToricLogarithmicAndTropicalGeometryDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
