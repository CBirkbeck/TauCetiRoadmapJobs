<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27973#issuecomment-7527556706 -->
Red team round 1 pass a (claude) of 2aa9cc9

Verdict: accepted

**Source independence:** 12 passages compared with 7 sources (4.4 and 6.4 with `karu2000`; 1.1, 2.2, 7.1 with `abramovich-karu2000`; 5.1, 6.1 with `saito2004`; 8.2, 8.3 with `illusie-temkin2014-x`; 7.1 with `kawamata1981`; 8.1 with `adk2013`; 6.4 with `casalaina-martin2013`), none shared beyond formulas and forced lists of hypotheses; largest share `abramovich-karu2000`, about 32 of 130 locators; contents compared with `abramovich-karu2000` (its §§1–8: toroidal morphisms, toroidalization, equidimensionality, Kawamata's trick, mild morphisms, Cartier covering, combinatorial conjecture): independent, the roadmap's layers run monoids, complexes, combinatorics, base change, morphisms, discrete valuation rings, dimension one, covers, general bases, and toroidalization is last here and second there. `kkms1973`, `tsuji2019`, `yoshioka1995` could not be read.

**Research link:** The headline targets are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito's log smooth case (2004), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) use the one-dimensional case; README Summary and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; four small corrections and three format notes, none blocking. The README (1531 lines) and
`Suggested.lean` (138 lines) were read in full. No statement, Check or route was found false on the
instances computed below; no supplier citation was found missing at the suppliers' current texts; the
dependency check is clean.

## Findings

None.

## C01 — The theorem of 8.5 is attributed to Karu in a form Karu does not print, and the module docstring calls it "Karu's own form"

A reader who opens Karu at the locator finds a weaker statement than the one cited for it, and cannot
tell which part is the source's and which the roadmap's. Karu's Conjecture 1.3 and Theorem 1.6 ask for
a proper surjective generically finite `B′ → B` and a proper birational `X′ → X ×_B B′`
(`karu2000` lines 49–59 and 120–121); the README states a *projective* alteration and a *projective*
modification, and `semistableReduction_relDim_le_three` asks for `IsProjectiveOver k` of `B′` and `X′`.
Section 8.5 (line 1299) names two departures from Karu (the fibre product need not be integral, formal
coordinates at closed points) but not this one, and the module docstring of `Suggested.lean` (line 32)
says "in Karu's own form". The projective form is what the route proves (8.4, toroidal blow-ups,
Kawamata covers) and is the form of Abramovich–Karu, Conjecture 0.2 (`abramovich-karu2000` lines
61–63). Smallest change: in 8.5 add "Karu prints proper morphisms; projectivity is the form of
Abramovich–Karu, Conjecture 0.2, and is what the route gives", as the first Check of 6.4 already does
for the curve case; in the module docstring replace "in Karu's own form, with semistable coordinates at
every point" by "with projective `B′`, `X′` and semistable coordinates in the local rings at every
point".

## C02 — The Kawamata cover of 7.1 is not stated to be connected, but 8.5 needs an integral `B′`

An implementer who proves 7.1 as written obtains a regular projective `B′` that may be disconnected, and
then cannot conclude "B′ a nonsingular projective variety" in 8.5 (nor `IsIntegral B'` in
`semistableReduction_relDim_le_three`) from the route, which realises operation (b) by the cover of 7.1
(line 1320) and says nothing about components. The source states the cover as a variety
(`abramovich-karu2000` line 615, Lemma 5.6). The repair is one clause, and either form is true: in 7.1
add "and `B′` can be taken connected (a connected component of the cover has the same local form)", as
8.4 does for its alteration ("B′ can be taken to be a component dominating B", line 1281); the fine
saturated base change of the integral `X_1` is then integral because the generic fibre is geometrically
integral and the base change is flat over `B′`.

## C03 — "The only projectivity at the pins" understates what the pinned Tau Ceti has, and the reason given for leaving out 6.2 and 6.3 applies equally to 6.4, which is stated

A reader of the module docstring (lines 42–46) and of the supplier contract (README line 1443) concludes
that no projective morphism to a non-affine scheme can be written at the pins. That is true of a
predicate, not of the constructions: the pinned Tau Ceti has the relative `Proj` of a quasi-coherent
graded algebra over an arbitrary scheme with its properness
(`CategoryTheory.CommMon.relativeProjToBase`, `CategoryTheory.CommMon.isProper_relativeProjToBase`, file
`TauCeti/AlgebraicGeometry/RelativeProj/Proper.lean`) and blow-ups of ideal sheaves on arbitrary
schemes (`AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `isProper_blowupToBase`), which is how 6.4
is stated although its base `X ×_B B′` is not affine either. Smallest change: say "the only
*predicate* of projectivity at the pins" in both places, and in the docstring say that 6.2 and 6.3 are
stated in the README with an arbitrary projective morphism, not a blow-up, which is why the device used
for 6.4 does not apply. If the author wishes to test the residue-characteristic-zero theorem in Lean
as well, the blow-up form of 6.2 would first have to become a README statement with its own route
(LocalUniformization §3.2 composes blow-ups of integral schemes only, and `X ×_R R′` need not be
integral, 6.2 Checks); this is an offer, not a request.

## C04 — The gap `saturated-log-morphisms` asks for more than its only consumer uses

The contract (README lines 1467–1472) asks CrystallineCohomology for stability of saturated morphisms
under composition and base change and for the chart description, but 4.3, which the README says is the
only user, uses two items: saturated morphisms are integral, and for integral log smooth morphisms
saturated is equivalent to reduced fibres (line 661–663). The supplier is thus asked for three
statements nobody here consumes. Would the author either mark them "for completeness of the notion; not
used by 4.3" or drop them from the `needs` sentence.

## N01 — `*Needs:*` of 6.4 omits sections its route uses

The route of 6.4 uses 5.1 by name ("by 6.1 and 5.1", line 1038), 5.4 (the resolved pair is log smooth)
and 3.1 (the fine saturated base change is the normalization); the `*Needs:*` line (1009) lists 4.4,
5.2, 6.1, 6.3. Likewise the Dependencies line of Layer 6 (1065) says "Layers 3–5" while 6.1 needs 1.2
and 1.3. Add them; no cycle arises.

## N02 — "Fibres over a curve" in 4.4 speaks of a divisor for a point `b` that need not be closed

For a non-closed `b` with discrete valuation local ring the fibre is a divisor of
`X ×_B Spec O_{B,b}`, not of `X`. One word ("of `X ×_B Spec O_{B,b}`") settles it; 6.4 uses only a closed
point.

## N03 — A suggested extra Check for 7.1

The cover is connected when some `m_i ≥ 2`: each `φ_{ij}` has a simple zero along `H_{ij}`, where the
other functions are units, so the Kummer extensions are independent. This would pin C02 by an instance
(`P¹`, one point, `m = 2`: one conic).

## Verified sound

Counts: 3 declarations of `Suggested.lean` read and compared, binder by binder, with their elaborated
types and with README 4.4, 6.4, 8.5 (no binder lost; generality equal on both sides); 31 bold or
numbered targets read (0.1–0.3, 1.1–1.3, 2.1–2.3, 3.1–3.3, 4.1–4.4, 5.1–5.4, 6.1–6.4, 7.1–7.3,
8.1–8.5); 84 source locators opened in 12 texts; 59 Checks recomputed; 66 sibling section citations
resolved (48 read at the statement, 18 by heading), 23 library names found by search at the pins (the remaining names of the supplier contracts occur in the elaborated `Suggested.lean`).

Dependency check (output): `depcheck: 49 roadmaps, 193 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Headline theorems (README Summary): (1) log smooth families over a discrete valuation ring, 6.1, not
statable (log structures); (2) residue characteristic zero, 6.2 and its global form 6.3, not stated
(C03); the Kempf–Knudsen–Mumford–Saint-Donat theorem 6.4, stated; (3) weak semistable reduction 8.3 and
Abramovich–Karu 8.4, not statable (log and toroidal structures); Karu 8.5, stated; combinatorial 2.2,
2.3, not statable (cone complexes). Each absent one is named in the module docstring. No padding: one
definition with a real body on native carriers, two theorems, no `example`, no `set_option`, `theorem`
only, imports by module.

Policy: the pull request changes only the package folder; no process words, numbers of pull requests or
machine paths in README, `Suggested.lean` or the manifest; every target has a locator or is marked as
the roadmap's own route.

Declared gaps: both slugs stand in the plan and in the README with the same supplier and section
(ConeComplexesAndSubdivisions §10.1, whose Layer 10 does carry the intersection property as a standing
hypothesis; CrystallineCohomology CR.5:log-algebra.2, which has strict, exact, integral and Kummer
morphisms and no saturated ones; PrismaticCohomologyPartIV uses the word without defining it). Neither
asks for something already provided (C04 concerns surplus, not duplication).

Ownership: searched the roadmaps on main and the open heads for Kawamata covers, weakly semistable
morphisms, saturated morphisms and the two theorem names; no second owner. Equidimensionality and
reduced fibres over an arbitrary toroidal base stay with ToroidalEmbeddings §§7.2–7.3 and are compared,
not restated (4.3); the trait case of 5.2 is left to SchemeAndStackFoundations §4.20 by name.
WeakFactorizationOfBirationalMaps and NormalizedLinksAndModelFunctions are named as outside the scope
only, never as suppliers.

### The adversarial pass

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `HasSemistableCoordinatesAt` | identity at a closed point; generic point (`m = 0`); `(x,y) ↦ x²`; blow-up chart `(x, xv)`; nodal cubic `y² − x²(x+1)` | `t ↦ t`, block `{0}`: holds; `m = l = 0`: reduces to regularity; `u·x²` factors as one element of `𝔪²` or two associates of `x`: fails; two blocks each need an associate of `x`: fails; `f` prime in the local ring, single factor in `𝔪²`: fails | determines the object; excludes non-reduced, non-flat and non-Zariski cases |
| `semistableReduction_curve` | `π = id`; `y² = t`; `t = x²y`; `xy = t²`; zero ideal as a cheat | `B′ = B`, unit ideal, support `∅`; cover `s² = t(t−1)`, `w = s/y`, `w² = y² − 1`, `s = yw` reduced; `v_L(t) = 2` survives every blow-up (ideal principal at the generic point of `L`), cover `s² = t` gives `xw = s`; chart `y = x t₁²`, `t = x t₁` reduced; support of `0` is everything, not in the fibre | true on instances; `IsIntegral` of the blow-up forces `X ×_B B′` irreducible off the fibre; no vacuous witness |
| `semistableReduction_relDim_le_three` | `B` a point; relative dimension 0 and 1; `W` in a wrong component | `m = 0`: resolution in dimension ≤ 3; `l = m`, singletons, étale, isomorphism; `m` blocks of total size ≤ `m+1`; `g⁻¹(W) ≅ W ≠ ∅` puts `W` in `g(X′) ⊆ P` | true on instances; the open `W` cannot be chosen off the proper transform |
| 0.1 (i)⇔(ii)⇔(iii) | `1 ↦ (1,1)`; `(1,0),(1,1)`; `ℕ² → ℕ` sum; `t_2 = 0`; `P = ℤ` | no ray positive on two `t_i`: integral; ray `(1,0)^*` positive on both: not; one ray positive on both: not; `ℕ → 0` integral, (ii) holds; no rays, localization integral | both directions hold; route (i)⇒(ii) gives `u(f) ≥ αβ > 0` against `u(f) = 0` |
| 0.2 | `(2,1)`; `x₁x₂, x₃x₄`; `ℕ ⊕ ℤ/p` | value 2, `x²y = 0` non-reduced; values 0, 1, four planes reduced; (ii) holds, `K[u]/(u^p − 1)` non-reduced in characteristic `p` | sharpness needed, as stated |
| 0.3 | `x² , s²`; `xy, s²`; unit `t_i` | `2(x − s) = 0` in the pushout, `x − s` outside; saturated; `m_i = ⌈a_i/n⌉`, `nm_i − a_i ≥ 0` | route correct in each case |
| 1.1 | witness with `N^(2)`; `a + 2b`; `ℝ⁴` with half-vector | generators `(2,0),(0,2)`, `ℓ = 2`, index 2; multiplicity 2 on `e₂`; `e_i` primitive, image lattice `ℤ²`, index 2 | weakly semistable / not / weakly semistable not semistable |
| 1.2 | `a + 2b`, `m = 1, 2`; `ℓ = 2a` | `N^(2) = 2ℤ×ℤ` basis at height 2; `N^(4)` index 4, generators `(4,0),(0,2)` index 8, star at `(2,1)`: determinants 4 and 4; `N^(2) = ℤ²` | as stated |
| 1.3 | witness, `m = 2` | determinant −1 in the basis `(1,1),(1,−1)` | unimodular |
| 2.1 | `(x,y) ↦ (xy,y)` | `(a,b) ↦ (a+b,b)`, image `⟨(1,0),(1,1)⟩`; ray `e₂^*` positive on both generators | as stated |
| 2.2 | `a + 2b` | `m = 2`, `(2,0),(0,1) ↦ 2` | semistable |
| 2.3 | half-vector cone after star at `w`; Karu's Example 5.1 | facet `c = 0` has rays `e₁,e₂,e₁+e₄,e₂+e₄`; both determinants ½; 1+1+2+2 cones per half, 12; `w ↦ 2u₁ + u₂` | as stated |
| 3.1, 3.2 | `x² , s²`; `xy , s^p`; `x³ , s³` over ℚ; `2x³` over ℚ(ζ₃); `x²y , s²`; étale double cover | two lines; normal; `ℚ[τ]/(τ³ − 1)`, 2 points, `|T| = 3`; field, 1 point; `T = 0`, fibre `κ[w]/(w²)`; `T = 0`, two zero cells | bounds `1 ≤ # ≤ |T|` respected; count is of points |
| 3.3 | `t = x(1+x)`, `s^p`; `V(x)`, `V(y²+x)`, `m = (1,2)` | `(s−a)^p − (x+½)²` singular, monoid 0; `s₂ = ±y`, two cells | as stated |
| 4.4 route | units, strata | `u_i` absorbed in one `x_j`; `dim σ + k = dim τ + l` with strata smooth in characteristic 0 gives independence of the pulled-back parameters | holds; characteristic 0 used where stated |
| 5.1 | `xy − π²`; `x² − π`; `X = U = Spec R`; `y(x^p − t) − π` | embedding dimension 3; non-reduced fibre; `π` not invertible on `U`; regular, component `κ(t^{1/p})[y]` not smooth | each hypothesis needed |
| 5.4 | `x²y = π`; `x^p = p` | cokernel ℤ; cokernel ℤ/p | as stated |
| 6.1, 6.2 | `x²y = π`, `e = 2`; `y² = π`, `π = uϖ²` with `u` a non-square | `ℤ × 2ℤ`, both generators at height 2; `z² = u` étale over `R′` | as stated; consistent with the twisted group algebra of 3.2 |
| 7.3 | `P(1,1,2)`; `P(1,1,2) × P²`; `× P¹` | determinants 1, 1, 2; lattice `b ≡ c ≡ d`, index 4, determinant −8, multiplicity 2; with four covers index 8, multiplicity 1; `ℤ×2ℤ×2ℤ`, determinant −4, index 4 | as stated |
| 8.1 | `P¹ ⊔ {x₀}` | interior point would be smooth of relative dimension −1 | integrality needed |
| 8.4, 8.5 Checks | relative dimension 0 | dimension formula gives `dim O_{X′,x} ≤ m`; cone map bijective with lattices | consistent with each other |

## Not verifiable

- Every locator into `kkms1973` (the theorem on p. 53; Chapter II, Lemmas 1–2, pp. 102–103; Chapter III,
  Example 2.3 and Theorem 4.1, p. 161; Chapter IV §3), into `tsuji2019` and into `yoshioka1995`: the
  manifest records them as uncertified; they are cited through Karu, T. Saito, Casalaina-Martin,
  Kollár–Nicaise–Xu and Illusie–Temkin, whose citing lines were read.
- Whether SchemeAndStackFoundations' `Formal.DeJong.SemistableConditions` is declared for every discrete
  valuation ring or only for traits: the names stand in its README (§4.20, the line *Lean:*) and nowhere
  in the pinned libraries, and the prose defines the predicate inside a paragraph on traits without
  fixing this. 5.2 and its first Check assume the former.
- Adiprasito–Liu–Temkin, Definition 2.2, was not opened at the definition (its §4.2.1 and the headings
  of Theorems 2.7, 4.5, 4.7 were).
- ToroidalEmbeddings §§9.1–9.3, ConeComplexesAndSubdivisions §§0.1, 0.2, 2.1, 3.1, 3.3, 4.1, 4.2, 4.4,
  AdicCoefficientsAndComparisonsPartII §§0.2, 0.3, StableReduction §§2.5, 4.1 and
  CrystallineCohomology CR.5:log-algebra.1, .3, .4 were resolved by heading and paragraph title only.
- No Lean was run in this pass.

## Questions for the author

- In 2.3 the morphism is not assumed surjective, while Karu's Definition 1.4 and Conjecture 1.5 are for
  surjective morphisms (`karu2000` lines 87, 99). The route looks indifferent to it (cells of the base
  outside the image are only subdivided); is that intended, and should a line say so?

Source independence: 12 passages compared with 7 sources (4.4 and 6.4 with `karu2000`; 1.1, 2.2, 7.1
with `abramovich-karu2000`; 5.1, 6.1 with `saito2004`; 8.2, 8.3 with `illusie-temkin2014-x`; 7.1 with
`kawamata1981`; 8.1 with `adk2013`; 6.4 with `casalaina-martin2013`), none shared beyond formulas and
forced lists of hypotheses; largest share `abramovich-karu2000`, about 32 of 130 locators; contents
compared with `abramovich-karu2000` (its §§1–8: toroidal morphisms, toroidalization, equidimensionality,
Kawamata's trick, mild morphisms, Cartier covering, combinatorial conjecture): independent, the
roadmap's layers run monoids, complexes, combinatorics, base change, morphisms, discrete valuation
rings, dimension one, covers, general bases, and toroidalization is last here and second there.
`kkms1973`, `tsuji2019`, `yoshioka1995` could not be read.

Research link: The headline targets are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito's log smooth case (2004), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) use the one-dimensional case; README Summary and the sources read.

## Source issues

- **Error** in saito2004 at the characterization after Definition 1.6 (preprint numbering): the source says that over a perfect residue field semi-stability is regularity, flatness, a normal crossings complement and a smooth generic fibre with relative normal crossings; it should also require a reduced special fibre and the open set inside the generic fibre (`x² = π` and `X = U = Spec O_K` satisfy the list); affects a stated result.
- **Misprint** in illusie-temkin2014-x at Theorem 3.7: the source says the boundary of the alteration is the preimage of W under a map g and, in the proof, that the preimage of Z under h becomes snc; it should be the preimage of W under h in both places; affects nothing.
- **Misprint** in karu2000 at Conjecture 1.3, printed p. 112: the source says the coordinates are at b and the morphism f is given by the formula; it should be at b′ and the morphism f′; affects nothing.
- **Misprint** in karu2000 at §2.2, printed p. 115: the source says the sublattice is taken at u_1, …, u_n; it should be at u_1, …, u_m; affects nothing.

## For the human reviewers

- Scope: the semistable reduction conjecture in every relative dimension is named only and not planned (README, Scope and ownership, last bullet); its proof is the 2019 preprint `alt2019`. Whether to plan it from a preprint is yours.
- Licence: `kkms1973`, `tsuji2019`, `yoshioka1995` are uncertified; every KKMS page number in the README comes through secondary sources. `yoshioka1995` is an unpublished master's thesis, cited by attribution only (6.1).
- Licence: T. Saito is cited in the numbering of the preprint UTMS 2001-27 (`saito2004`), not of the published article; the README says so in its References.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2aa9cc94342845cbed86a2eab2c17fecc40b0bd6", "job": "RT-ToroidalSemistableReduction~1a", "model": "fable", "worker": "chris-x26"} -->
