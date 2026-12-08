<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27973#issuecomment-7529691509 -->
Red team round 2 pass b (claude) of d691af0

Verdict: accepted

**Source independence:** 18 passages compared with 9 sources (4.4, 6.4 and the route of 2.3 with `karu2000`; 1.1, 2.2, 7.2, 8.1 and the route of 7.1 with `abramovich-karu2000`; 5.1, 5.3, 6.1 with `saito2004`; 4.3, 8.2, 8.3 with `illusie-temkin2014-x`; 6.4, 8.4 with `casalaina-martin2013`; 7.1 with `kawamata1981`; 8.1 with `adk2013`; 6.2 with `knx2018`; 1.1 with `alt2019`), none shared beyond formulas and lists of hypotheses the mathematics forces; largest share `abramovich-karu2000`, 33 of about 118 locators; contents compared with `abramovich-karu2000` (§1 toroidal morphisms, §2 toroidal reduction, §3 horizontal divisors, §4 equidimensionality, §5 reduced fibres and Kawamata's trick, §6 mild morphisms, §7 Cartier covering, §8 the combinatorial conjecture): independent (its §2 is the last layer here, §§4–5 are split between Layers 2, 4 and 7, §§3 and 6 have no counterpart, and Layers 0, 3, 5 and 6 have none there). `kkms1973`, `tsuji2019` and `yoshioka1995` could not be read.

**Research link:** The headlines are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito's log smooth case (2004), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) use the one-dimensional case and Adiprasito–Liu–Temkin (2019) build on them. Rests on the README's sources and the texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one small correction and one format note, none blocking. Every line of
`packages/ToroidalSemistableReduction/README.md` (1545 lines) and of
`packages/ToroidalSemistableReduction/Suggested.lean` (144 lines) was read. No Lean was run in this pass
(the brief forbids it); the elaborated types compared below are those recorded for the file as it stands.

## Round 1 findings at this head

Round 1 raised no finding (P1 or P2); its small corrections and format notes are all applied at this
head. Each was checked against the text and, where a source or supplier is involved, against that text.

| Round 1 item | Status | Witness at this head |
|---|---|---|
| 1a/C01, "Karu's own form" in 8.5 and the docstrings | repaired | 8.5, line 1310: "Karu writes `X′ → X ×_B B′` … and asks for proper morphisms; projectivity is the form of Abramovich–Karu, Conjecture 0.2, and is what the route gives"; module docstring lines 32–35 and the theorem docstring lines 126–127 say the same. Sources: `karu2000` lines 51–52 (proper), `abramovich-karu2000` lines 61–63 (projective). |
| 1a/C02, the Kawamata cover not stated connected | repaired | 7.1, line 1083: "B′ regular, projective and connected, hence integral (a connected component of a cover with the other properties again has them, p being open and closed)"; 8.5 route (b), line 1331, takes it connected and derives integrality of the base change. |
| 1a/C03, "the only projectivity at the pins" | repaired | Supplier contract, line 1455: "It is the only predicate of projectivity at the pins; the constructions are more general …"; module docstring lines 44–51. The two names added are at the pin: `CategoryTheory.CommMon.relativeProjToBase` (file `TauCeti/AlgebraicGeometry/RelativeProj/Basic.lean`) and `CategoryTheory.CommMon.isProper_relativeProjToBase` (file `TauCeti/AlgebraicGeometry/RelativeProj/Proper.lean`), the second with the two hypotheses the README names (finite type, finite degree-zero part). |
| 1a/C04 and 1b/C01, surplus in the gap `saturated-log-morphisms` | repaired | Contract, lines 1482–1486: definition, "saturated morphisms being integral", and the equivalence with reduced fibres; the plan's `needs` carries the same three items under the same slug, supplier and section. |
| 1a/N01, `*Needs:*` of 6.4 and Dependencies of Layer 6 | repaired | Line 1015: "3.1, 4.4, 5.1, 5.2, 5.4, 6.1, 6.3"; line 1071: "Layers 1 and 3–5". |
| 1a/N02 and 1b/C03, the fibre over a non-closed point in 4.4 | repaired | Lines 700–702: "a reduced divisor of `X ×_B Spec O_{B,b}` with strict normal crossings support …; for b closed the fibre is closed in X and this is a condition on X along it". |
| 1a/N03, a Check of connectedness in 7.1 | repaired | Lines 1102–1105; recomputed below (genus 0, simple zero of `φ_{11}` along `H_{11}`). |
| 1b/C02, the Check of 8.4 weaker than its use in 8.5 | repaired | Lines 1298–1300: "its characteristic maps are isomorphisms, f′ is strict and log smooth, hence étale, and a proper birational étale morphism onto the integral B′ is an isomorphism". |
| 1b/N01, the page of Chapter III, Theorem 4.1 attributed to Karu | repaired | Lines 270–272: "as cited by T. Saito before Lemma 2.5 and by Abramovich–Rojas §1; Karu §1.1 … attributes the case of a one-dimensional base to it". Sources: `saito2004` line 547, `abramovich-rojas1998` line 209 (which prints the page 161), `karu2000` lines 115–116. |
| 1b/N02, two route citations | repaired | 6.3, lines 986–988 (one subdivision, projective with the family of the convex functions, ConeComplexesAndSubdivisions §§4.1–4.2); 4.1, lines 606–608 (the pushout defining the ordinary log fibre product is already integral and, by 0.3, saturated). |

No repair introduced an error. The new sentences were tested: a connected component of a finite flat
cover of a connected base is again surjective (image open and closed); the new clause of 8.5 (b) needs
exactly the geometric integrality of the generic fibre (for `z² = t` over `P¹` along `s² = t` the
normalized base change splits); the 6.3 sentence "every nonzero cell lies over one ray" holds because
the boundary of the resolved total space is the preimage of T, so the complex has no horizontal cell.
The repair also narrowed the `needs` sentence of an existing gap in the plan; slug, supplier and
section are unchanged, and README and plan agree.

## C01 — The multiplicity statement of 7.1 is stronger than Kawamata's Theorem 17, which is cited first for it

A reader who opens Kawamata at the locator finds less than 7.1 states. Section 7.1 (line 1085) asserts
`p^* D_i = m_i·D′_i` with `D′_i` reduced and cites "Kawamata, Theorem 17, printed p. 262, over ℂ" before
Abramovich–Karu. Kawamata's condition (3) writes `p^* D_i` as a sum of components with multiplicities
`m_{ij}` and asserts only that `m_i` divides each `m_{ij}` (`kawamata1981` lines 368–377, under the
page head 262). The equality is what the construction of the route gives (locally `z_{i1}^{m_i} = x_i`,
so the pull-back of `D_i` is `m_i` times the reduced divisor `z_{i1} = 0`), and it is the form of
Abramovich–Karu, Lemma 5.6 ("ramified with index `m_i`", `abramovich-karu2000` lines 615–616). Smallest
change: "(Kawamata, Theorem 17, printed p. 262, over ℂ, where `m_i` is only said to divide the
multiplicities; the equality is Abramovich–Karu, Lemma 5.6 and Proposition 5.9 (ii) …)". Nothing
downstream changes: 7.2 and 8.5 use the cellwise isomorphism onto the `(m_i)`-sublattice, which needs
the equality and has it from the route.

## N01 — "Trait" is used in two places for rings the Conventions exclude

The Conventions (lines 98–99) reserve "trait" for a complete discrete valuation ring. The ownership
bullet for AdicCoefficientsAndComparisonsPartII (line 1403, "local forms over traits (§4.8)") follows
that section's title, whose statement is over any regular one-dimensional scheme, and the Examples of
Layer 3 (line 570) speak of root covers "of a trait" where 3.3 and 6.2 need no completeness. "Discrete
valuation ring", or "regular one-dimensional base" for §4.8, would agree with the Conventions.

## Verified sound

Counts: 3 declarations of `Suggested.lean` read and compared binder by binder with their elaborated
types and with 4.4, 6.4 and 8.5; 32 numbered targets read (0.1–0.3, 1.1–1.3, 2.1–2.3, 3.1–3.3, 4.1–4.4,
5.1–5.4, 6.1–6.4, 7.1–7.3, 8.1–8.5); 83 source locators opened in 11 texts; 41 Checks recomputed; 74
sibling section citations resolved (47 read at the statement, 27 by heading); 24 library names found at
the pins.

**Dependency check** (output): `depcheck: 49 roadmaps, 193 edges, 0 problem(s)`. No UPWARD, CYCLE or
`moved:` line. The suppliers that are open pull requests (ConeComplexesAndSubdivisions,
ToroidalEmbeddings, LocalUniformization) stand before this roadmap in the merge order; the others are
on main. NormalizedLinksAndModelFunctions (later in the order) and WeakFactorizationOfBirationalMaps
are named only as consumer and as out of scope, never as suppliers.

**`Suggested.lean` against the README.** The elaborated types lose no binder: `HasSemistableCoordinatesAt`
takes `{X Y} (f) (x)` only and its body states regularity of both stalks, a regular system of
parameters of the base (span equal to the maximal ideal, cardinality the Krull dimension), linear
independence in the cotangent space, nonempty pairwise disjoint blocks and the product formula, which
is 4.4 after renumbering. `semistableReduction_curve` has the hypotheses of 6.4 (integral, regular,
separated, of finite type and quasi-compact over k, dimension one; o closed; X integral; π surjective,
separated, of finite type, smooth over the complement of o) and its conclusion clause for clause.
`semistableReduction_relDim_le_three` has those of the second form of 8.5, and 8.5 proves that the two
forms agree. One definition with a real body on native carriers, two theorems, no `example`, no
`set_option`, no `lemma`, imports by module, one module docstring naming the headlines that are not
statable (6.1 and 8.3: log structures; 6.2 and 6.3: no predicate of projective morphisms to a
non-affine scheme; 8.4: toroidal embeddings; 2.2 and 2.3: cone complexes). The library near-matches
were read: none states either theorem or the definition.

**Headline theorems** (Summary): 6.1 (not statable), 6.2 with 6.3 (not statable, reason given), 6.4
(stated), 8.3 and 8.4 (not statable), 8.5 (stated), 2.2 and 2.3 (not statable). No padding: the file
has no boundary case, control or mirror of a Check.

**Suppliers, read at the statement.** SchemeAndStackFoundations §4.20: `Formal.DeJong.SemistableConditions`,
`IsStrictlySemistable` and `IsStrictSemistablePair` are declared in its `Suggested.lean` for every
discrete valuation ring (binders `[IsDomain R] [IsDiscreteValuationRing R]`, no `IsTrait`), so 5.2 and
its first Check use them at their declared generality; this settles the item round 1 left open. Its
`TraitHom.ramificationIndex` is defined without completeness, as the Conventions say; its last Check has
the divisors `V(z)` and `V(x − y)` that 5.2 quotes. §4.17 (`Formal.SNCData`, transversality), §4.13
(*regularLocus_eq_smoothLocus*, `bertini_smoothness` over an infinite field), §0.21 (`excellent_examples`
includes Dedekind domains of characteristic zero, which is what 6.2 and 6.3 use). AbhyankarLemma §0.2
(`A[X]/(X^n − π)` for a uniformizer π, used in 6.2 with π and in 6.3 with g of valuation 1).
ResolutionOfSingularitiesCharacteristicZero §5.1 (blow-ups, isomorphism off `V(J)`), §§5.5–5.6
(resolution glued from blow-up towers, centres in the singular locus), §7.7 (regular source, strict
normal crossings support, preservation of `Reg(X) ∖ V(J)`, which is `X_K` in 6.2). LocalUniformization
§3.2 (composites of blow-ups of integral Noetherian schemes along nonzero ideals, zero locus the union
of the images). ToroidalEmbeddings §§2.2, 2.3, 5.2 (base change of a toroidal blow-up is the fine
saturated fibre product and the modification of the induced subdivision), 5.3, 5.4, 6.1, 7.1–7.3 with
their Checks, 8.1–8.3. ConeComplexesAndSubdivisions §§1.1, 1.3, 2.3, 2.4, 4.3, 4.4, 8.1, 8.2, 9.1, 9.2,
10.1, 11.1 (for every `m ≥ 1`, as 1.2 uses), 11.2. CrystallineCohomology CR.5:log-algebra.2 (*Exact*,
*Integral*, *Kummer morphisms*, *Log fiber products*), .3 (*Kato chart criterion* with the flatness
corollary, *Base change*), .4 (*Log smoothness over log regular schemes*).
AdicCoefficientsAndComparisonsPartII §§0.9, 4.5 (fs refinement with `P^×` torsion free), 4.8, 6.1
(`char(S) ⊆ P`, so `P = ∅` needs a ℚ-scheme, which 8.1 and 8.3 have), 6.2.

**Declared gaps.** `canonical-refinement-without-intersection`: Layer 10 of ConeComplexesAndSubdivisions
does carry the intersection property as a standing hypothesis ("T has the intersection property (9.1)"),
and 10.1 states the three items asked for; the gap is precise and asks for nothing already there.
`saturated-log-morphisms`: CR.5:log-algebra.2 has strict, exact, integral and Kummer morphisms and no
saturated ones; the three items are those 4.3 uses. Both slugs stand in the plan and in the README with
the same supplier and section.

**Ownership.** The roadmaps on main and the open heads were searched for Kawamata covers, weakly
semistable morphisms, semistable coordinates and the two theorem names: no second owner, and no
fully qualified name of `Suggested.lean` is declared elsewhere. Equidimensionality and reduced fibres
over an arbitrary toroidal base stay with ToroidalEmbeddings §§7.2–7.3 and are compared in 4.3; the
half-line theorem stays with ConeComplexesAndSubdivisions §11.2 and is extended in 1.2.

**Policy.** The pull request changes only the package folder. No process words, pull-request numbers or
machine paths in the README, `Suggested.lean` or the manifest; every target has a locator or is marked
as the roadmap's own route; no computational algorithm.

### The adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `HasSemistableCoordinatesAt` | generic point of an integral base; identity at a closed point of a curve; `(x, y) ↦ x²`; blow-up chart `(x, xv)`; nodal cubic | `m = l = 0`, both sides "the stalk is regular"; `t ↦ t`, one block; `u·x²` is one element of `𝔪²` (class 0) or two associates of x (dependent classes); two blocks each need an associate of x; `y² − x²(x+1)` prime in the local ring, a single factor in `𝔪²` | determines the object; excludes non-reduced, non-flat and non-Zariski cases | none |
| 4.4, fibres over a curve | a self-crossing component; `f^♯(t) = 0` | the irreducible components of `Spec O_{X,x}/(t)` are the `V(x_j)`, each regular, so distinct `x_j` are distinct global components: strict; excluded by "reduced divisor" and by `x_j ≠ 0` | equivalence holds in both directions | none |
| `semistableReduction_curve` | `π = id`; `y² = t`; `t = x²y`; `xy = t²`; the zero ideal; X not quasi-projective | unit ideal, support `∅`; with `s² = t(t − 1)`, `w = s/y`, `w² = y² − 1`, fibre `y = 0`, `w² = −1`, two reduced points, `s = y·w` with w a unit; for `s^{e′} = t`, e′ odd, the normalization is `k[w]`, `s = w²`, fibre `w² = 0`; `v(t) = 2` along `x = 0` survives every blow-up over 0, and `s² = t` gives `xw = s`; chart `y = x t₁²`, `t = x t₁`, fibre `x t₁ = 0`; the support of 0 is the whole scheme; composites of blow-ups are blow-ups on any Noetherian integral scheme, and the normalization is the blow-up of `I^N·ν_*O` (Rees algebra `ν_*O[s^N T]`) | true on the instances; no vacuous witness; the single blow-up needs no ample sheaf | none |
| `semistableReduction_relDim_le_three` | B a point; relative dimension 0 and 1; W off the proper transform; a Kawamata cover with several cells over one | `m = 0`, X′ regular; blocks singletons, `l = m`, étale, isomorphism; total block size at most `m + 1`; `g⁻¹(W) ≅ W ≠ ∅` forces `W ⊆ g(X′) ⊆ P`; each round of 2.3 (subdivisions, one `(m_ρ)`-sublattice, subdivisions) is applied afresh to the complexes of the cover, whose multiplicity is that of the altered complex | true on the instances; the induction on multiplicity runs on the actual complexes | none |
| 0.1 | `1 ↦ (1,1)`; `(1,0),(1,1)`; sum `ℕ² → ℕ`; `1 ↦ 0`; the route (i) ⇒ (ii) | no ray positive on two generators; ray `(1,0)^*` positive on both; the one ray positive on both; quotient by `q ∼ q + a` is cancellative, so integral, and (ii) holds; `u(b₂) = βα − αβ + 0`, `u(f) ≥ αβ > 0` against `u(f) = 0` | both directions hold | none |
| 0.2 | `(2,1)`; `x₁x₂, x₃x₄`; `ℕ ⊕ ℤ/p`; `ℕ → ℕ ⊕ ℤ`, `1 ↦ (0,2)`, characteristic 2; `1 ↦ (1,2)` | value 2, `x²y = 0`; values 0 and 1, four planes; `K[u]/(u^p − 1)`; no ray sees t, fibre `u² = 1` not reduced, so a unit `t_i` must be excluded, which sharpness does; `x = y u^{−2}`, fibre `K[u^{±1}]` reduced, the ray splitting `ℤ^r → P^gp` | as stated; the local form used in 4.1 holds because characteristic maps are local | none |
| 0.3 | `x², s²`; `xy, s²`; a unit `t_i` | `2(x − s)` in the pushout, `x − s` not; saturated; `n m_i − a_i = min v(p) ≥ 0` resp. `n⌈a_i/n⌉ − a_i ≥ 0`, and `v(x − θ(m)) = v(p)/n ≥ 0` on horizontal rays | route correct | none |
| 1.1 | witness with `N^(2)`; `a + 2b`; half-vector lattice | generators `(2,0)`, `(0,2)` at height 2, index 2; `e₂ ↦ 2`; `½(1,1,1,1) ↦ (1,1)`, multiplicity 2 | weakly semistable; not; weakly semistable and not semistable | none |
| 1.2 | `a + 2b`, `m = 1, 2`; `ℓ = 2a`; the lattice induced along the projection | `N^(2) = 2ℤ × ℤ`; `N^(4)` of index 4, `(4,0),(0,2)` of determinant 8, star at `(2,1)`: determinants 4 and 4; `N^(2) = ℤ²`; `{n : cm ∣ ℓ(p(n))} = N^(cm)` because `ℓ = ℓ ∘ p` | as stated | none |
| 2.1 | `(x, y) ↦ (xy, y)`; a convex union of faces | image `⟨(1,0),(1,1)⟩`; for x in the relative interior, `x = (x − εy) + εy` puts y in the minimal face of x | as stated | none |
| 2.2 | a ray of multiplicity m over ρ | `j v_σ ↦ jm v_ρ ∈ m_ρ ℤ v_ρ` exactly when `(m_ρ/m) ∣ j`; the generator `(m_ρ/m)v_σ ↦ m_ρ v_ρ` | weakly semistable | none |
| 2.3 against Karu §§2–5 | the three operations; the modified barycentric subdivision | it maps into the barycentric subdivision of the base, so it refines the induced subdivision and is projective over it: (a) then (c); the sublattices are `(M_i)`-sublattices: (b) | the operation list covers the proof | none |
| 3.1, 3.2 | `x², s²`; `x³, s³` over ℚ; `2x³` over `ℚ(ζ₃)`; `x²y, s²`; étale double cover; the monomial family with `d = n·lcm(a_i)` | two lines; `ℚ × ℚ(ζ₃)`, 2 points, `\|T\| = 3`; a field, 1 point; `T = 0`, fibre `k[x, w]/(x, w², xw) = k[w]/(w²)`; two zero cells; `\|T\| = gcd(a, d) = gcd(a)`; T-monomials are part of a basis modulo `M⁺` because the pushout is sharp | bounds `1 ≤ # ≤ \|T\|` respected | none |
| 3.3 | `t = x(1+x)`, `s^p`; `V(x)`, `V(y² + x)`, `m = (1,2)` | `s^p − x − x² = (s − a)^p − (x + ½)²` with `a^p = −¼`, singular at an interior point; `s₂ = ±y` on `x = 0`, two cells | as stated | none |
| 4.1, base change | witness along `1 ↦ 2`; `t = x²` along `s²` | pushout `x + y = 2s` integral and saturated, product `xy = ϖ²` normal; `2x = 2s` not saturated, and 0.2 (ii) fails there | the bullet needs both conditions and has them | none |
| 5.1 | `xy − π²`; `x² − π`; `X = U = Spec R`; `y(x^p − t) − π`; the chart lemma | embedding dimension 3; non-reduced fibre; π not invertible on U; regular at `(π, y, x^p − t)` since `yz − π ∉ 𝔪²`, component `κ(t^{1/p})[y]` not smooth; fibre of the chart map at x is `κ(x)`, equal dimensions `(m+1) + dim` of the stratum | each hypothesis needed; chart lemma sound | none |
| 5.2 | horizontal stratum of a pair; empty special fibre; `V(x − y)` | `R[T]/(T_0 ⋯ T_r − π)` modulo the `T_j`, again a model; empty family has divisor the unit ideal; `x, y, x − y` dependent in the cotangent space | matches the supplier's predicates | none |
| 5.4 | `x²y = π`; `x^p = p`; `π = u·∏ x_i^{a_i}` | cokernel ℤ; cokernel `ℤ/p`; `π − ∏ x_i^{a_i} ∉ 𝔪²`, torsion `ℤ/d` invertible | as stated | none |
| 6.1–6.3 | `x²y = π`, `e(R′/R) = 2`; `y² = π` with `π = uϖ^{2k}`; R → R′ not finite; g with other zeros | `N^(2) = ℤ × 2ℤ`, both generators at height 2; `z² = u` étale over R′; a log smooth X is of finite presentation, so `X ×_R R′` is Noetherian; the base change there is the ordinary one of a smooth family | as stated | none |
| 7.1 | `P¹`, `D = {0}`, `m = 2` | `2M − D` of degree 1, very ample; `2g′ − 2 = 2(−2) + 2`, `g′ = 0`; `φ` has a simple zero, no square | regular, connected, `p^*D = 2D′` | C01 (citation only) |
| 8.1 | `P¹ ⊔ {x₀}` | the isolated point lies in the dense interior and would be smooth of relative dimension −1 over a curve | integrality needed | none |
| 8.3 | projectivity of `X′ → X ×_S S′` | `X_1 ×_{S_1} S′ → X_1 ×_S S′` is a closed immersion (base change of a diagonal), then a base change of the projective b, preceded by the finite map of 3.1 | projective, as the statement says beyond the source | none |
| 8.4, 8.5 Checks | relative dimension 0; B a point | cone maps bijective with lattices, strict, étale, isomorphism; `B′ = Spec k`, `m = 0`, resolution in dimension at most 3 | consistent with each other | none |

## Not verifiable

- Every locator into `kkms1973`, `tsuji2019` and `yoshioka1995`: the manifest records them as
  uncertified. Each is cited through a text that was read (Karu, T. Saito, Casalaina-Martin,
  Abramovich–Rojas, Kollár–Nicaise–Xu, Illusie–Temkin), and the citing lines were opened.
- Stacks, Tag 00R4; Karu, Example 5.1; Illusie–Temkin, Theorem 2.4 (ii) and §2.6, Step 3; T. Saito §2.2
  (the identification used in 3.2); the texts of Adiprasito–Liu–Temkin, Theorems 4.5 and 4.7, and of
  Abramovich–Rojas, Theorem 0.6 (named only in the README): not opened at the statement in this pass.
- ToroidalEmbeddings §§0.1, 2.1, 3.1–3.5, 4.1, 9.1–9.3; ConeComplexesAndSubdivisions §§0.1, 0.2, 2.1,
  3.1, 3.3, 4.1, 4.2, 5.1, 9.3; AdicCoefficientsAndComparisonsPartII §§0.2, 0.3, 0.5, 0.8, 4.1;
  SchemeAndStackFoundations §4.12; StableReduction §§2.5, 4.1: resolved by heading only.
- No Lean was run.

## Questions for the author

- The route of 2.3 says that every step of Karu's proof is cellwise and so needs no intersection
  property. I checked that the operation list covers the proof, and that a cell is a face of another in
  at most one way (ConeComplexesAndSubdivisions §1.1); I did not run the induction of Karu's
  Proposition 3.4 on a complex in which two cells share two faces, because the supplier's star
  subdivision (§3.3) was read by heading only. Would a Check on two simplicial cones glued along two
  faces be worth adding?

Source independence: 18 passages compared with 9 sources (4.4, 6.4 and the route of 2.3 with `karu2000`; 1.1, 2.2, 7.2, 8.1 and the route of 7.1 with `abramovich-karu2000`; 5.1, 5.3, 6.1 with `saito2004`; 4.3, 8.2, 8.3 with `illusie-temkin2014-x`; 6.4, 8.4 with `casalaina-martin2013`; 7.1 with `kawamata1981`; 8.1 with `adk2013`; 6.2 with `knx2018`; 1.1 with `alt2019`), none shared beyond formulas and lists of hypotheses the mathematics forces; largest share `abramovich-karu2000`, 33 of about 118 locators; contents compared with `abramovich-karu2000` (§1 toroidal morphisms, §2 toroidal reduction, §3 horizontal divisors, §4 equidimensionality, §5 reduced fibres and Kawamata's trick, §6 mild morphisms, §7 Cartier covering, §8 the combinatorial conjecture): independent (its §2 is the last layer here, §§4–5 are split between Layers 2, 4 and 7, §§3 and 6 have no counterpart, and Layers 0, 3, 5 and 6 have none there). `kkms1973`, `tsuji2019` and `yoshioka1995` could not be read.

Research link: The headlines are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito's log smooth case (2004), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) use the one-dimensional case and Adiprasito–Liu–Temkin (2019) build on them. Rests on the README's sources and the texts read.

## Source issues

- **Gap** in saito2004 at Theorem 2.9 (1) and its proof (preprint numbering): the source says one extension of ramification index e and deduces it from Lemma 2.3 (2) alone; it should cover every index divisible by e, as Theorem 1.8 states, using Lemma 2.3 (3) as well; affects the proof.
- **Error** in saito2004 at the characterization after Definition 1.6: the source says that over a perfect residue field semi-stability is regularity, flatness, a normal crossings complement and a smooth generic fibre with relative normal crossings; it should also require a reduced special fibre and the open set inside the generic fibre; affects a stated result.
- **Gap** in abramovich-karu2000 at Theorem 2.1: the source says only that B is integral, while its conclusion (modifications, a toroidal morphism) needs X irreducible; it should assume X integral, as its terminology section does for modifications; affects a stated result.
- **Misprint** in illusie-temkin2014-x at Theorem 3.7: the source says the boundary of the alteration is the preimage of W under a map g and, in the proof, that the preimage of Z under h becomes snc; it should be the preimage of W under h in both places; affects nothing.
- **Misprint** in karu2000 at Conjecture 1.3, printed p. 112: the source says the coordinates are at b and the morphism f is given by the formula; it should be at b′ and the morphism f′; affects nothing.
- **Misprint** in karu2000 at §2.2, printed p. 115: the source says the sublattice is taken at u_1, …, u_n; it should be at u_1, …, u_m; affects nothing.

## For the human reviewers

- Scope: the semistable reduction conjecture in every relative dimension is named only, not planned (README, Scope and ownership, last bullet); its proof is the 2019 preprint `alt2019`. Whether to plan it from a preprint is yours.
- Licence: `kkms1973`, `tsuji2019` and `yoshioka1995` are uncertified; every page of `kkms1973` in the README comes through secondary sources. `yoshioka1995` is an unpublished master's thesis, cited by attribution only (6.1).
- Licence: T. Saito is cited in the numbering of the preprint UTMS 2001-27 (`saito2004`), and Abramovich–Karu in that of the arXiv version; the README's References say so.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d691af0ddad991a0702840ad302e35f4f9f0ca21", "job": "RT-ToroidalSemistableReduction~2b", "model": "fable", "worker": "chris-x29"} -->
