<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27973#issuecomment-7527599908 -->
Red team round 1 pass b (claude) of 2aa9cc9

Verdict: accepted

**Source independence:** 12 passages compared with 8 sources (saito2004, karu2000, abramovich-karu2000, illusie-temkin2014-x, casalaina-martin2013, adk2013, kawamata1981, knx2018), none shared beyond statements the mathematics forces; largest share abramovich-karu2000, about 32 of 111 locators; contents compared with abramovich-karu2000 (§§1–8): independent (Layer 8.1 ↔ §2, 2.1 and 4.2 ↔ §4, 7.1–7.2 ↔ §5, 7.3 ↔ §7, 1.1 and 2.2 ↔ §8, in another order and scope; its §§3, 6 and Layers 0, 3, 5, 6 have no counterpart).

**Research link:** The headlines are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) and Adiprasito–Liu–Temkin (2019) build on them. Rests on the README's sources and the texts read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and two format notes, none blocking. Every line of
`packages/ToroidalSemistableReduction/README.md` (1531 lines) and of
`packages/ToroidalSemistableReduction/Suggested.lean` (138 lines) was read. No Lean was run in this pass: the
elaborated types compared below are the ones the worker recorded for the file as it stands.

## C01 — The contract asked of CrystallineCohomology for saturated morphisms lists three items that no target of this roadmap uses

A supplier that reads the contract will plan stability of saturated morphisms under composition and under fine
saturated base change, and their chart description, on this roadmap's account, while nothing here consumes them.
The contract in "From TauCetiRoadmap.CrystallineCohomology" (lines 1467–1472) names five items; the only consumer is
the first bullet of 4.3 (line 659), whose route uses the definition, "saturated implies integral" and the
equivalence with reduced fibres for integral log smooth morphisms. Remark 3.6.2 (ii) and (iii) of Illusie–Temkin
are cited nowhere else in the README: base change is proved in 4.1 by the roadmap's own route through 0.1 and 0.3,
and step (6) of 8.2 uses that statement of 4.1, not stability of saturatedness. Would the authors either say in the
contract that composition, base change and the chart description are asked for completeness and are not consumed,
or keep the sentence to the three items 4.3 uses? The slug and the supplier stay as they are.

## C02 — The Check of 8.4 concludes less than the Check of 8.5 cites it for

In the Check of 8.4 (lines 1289–1290) a weakly semistable f′ of relative dimension 0 is said to be "log étale and
an isomorphism over `U_{B′}`"; the second Check of 8.5 (lines 1331–1334) proves that such an f′ is an isomorphism
and closes with "(8.4, Checks)". A reader who follows the pointer finds the weaker sentence. The stronger one is
what the 8.4 argument gives: every cell maps isomorphically with its lattice, so the characteristic maps are
isomorphisms, f′ is strict and log smooth, hence étale of relative dimension 0, and a proper birational étale
morphism onto the normal B′ is an isomorphism. Replace "an isomorphism over `U_{B′}`" in 8.4 by "an isomorphism",
with that one line of reason.

## C03 — "Fibres over a curve" in 4.4 speaks of the fibre as a divisor, which presupposes that b is a closed point

The statement (lines 696–703) takes "a point b of B whose local ring is a discrete valuation ring". When b is not
closed (the generic point of a curve on a surface B), `f⁻¹(b)` is not a closed subscheme of X, so "a reduced divisor
with strict normal crossings support" has no literal meaning in X. The equivalence and its route are correct as
written for the divisor `V(f^♯ t)` of `X ×_B Spec O_{B,b}`; both uses (6.4 and the docstring of
`semistableReduction_curve`) have b closed. Either add "closed" to "a point b of B", or say that the fibre is taken
in `X ×_B Spec O_{B,b}`.

## N01 — The locator "Chapter III, Theorem 4.1, p. 161" of Kempf–Knudsen–Mumford–Saint-Donat is attributed to Karu, who gives none

In 1.2 (lines 270–271) the theorem is cited "as recorded by Karu §1.1, printed p. 113". Karu's paragraph there
attributes the one-dimensional case to the book without chapter or theorem number (karu2000 lines 115–116); the
number "Chapter III Theorem 4.1" is given by T. Saito in the sentence before his Lemma 2.5 (saito2004 line 547).
Write "as cited by T. Saito before Lemma 2.5; the attribution of the one-dimensional case is Karu §1.1".

## N02 — Two route citations point at sections that do not carry the step

In the route of 6.3 (line 982) the subdivisions over the points of T are "summed (ConeComplexesAndSubdivisions
§4.3)"; §4.3 there has no statement about functions on subcomplexes meeting in zero cells, and none is needed (a
conewise linear function is a family indexed by the cells, and every nonzero cell lies over one ray). In the
base-change bullet of 4.1 (lines 605–606) "an integral base change keeps the underlying scheme fibre product" is
cited to *Integral morphisms* and *Log fiber products*, which state it only through "integral chart maps preserve
integrality of pushouts"; a half sentence saying that the chart of the ordinary log fibre product is then already
integral would close the step.

## The adversarial pass: values computed

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 (i)⇔(ii)⇔(iii) | `ℕ→ℕ²`, `1↦(1,1)`; blow-up chart `e₁↦(1,0)`, `e₂↦(1,1)`; log diagonal `ℕ²→ℕ`; `ℕ²→ℤ`, `e_i↦1` (no rays); `ℕ→P`, `1↦0` | (ii) empty for r = 1 and Kato's criterion holds with `a₃ = a₂`, `a₄ = a₁`; ray `(1,0)^*` positive on both `t_i`, `k[x,v]→` not flat; `(1,−1)↦0` so not exact; for the group target (ii) vacuous and Kato's criterion solved by `a₃ = e₂`, `a₄ = e₁`, `b = −θ(a₃)`; (i)⇒(ii) contradiction `u(f) ≥ αβ > 0` rechecked | holds | none |
| 0.1 injectivity and flatness | P sharp, `t_i ≠ 0` | a ray `v_i` positive on `t_i` alone gives `v_i(θ(a)) = a_i v_i(t_i)`, so θ injective | holds | none |
| 0.2 (i)⇔(ii) | `t = x²y`; A₁ monoid with `t = v` and with `t = u`; `P = ℕ ⊕ ℤ/p` | `v(t) = 2`, fibre `x²y = 0` not reduced; `v₁(v) = v₂(v) = 1`, fibre `uw = 0` reduced; `v₁(u) = 2`, fibre `k[v,w]/(v²)`; `K[u]/(u^p − 1)` not reduced in characteristic p; cokernel of `ℤ^r → P^gp` torsion free under (ii) by the splitting `(v_i)` | holds | none |
| 0.3 saturation of pushouts | `t = x²` along `s²`; `t = xy` along `s²`; `ℕ→ℤ`, `1↦2` against `1↦1` and `1↦2` | `x − s` has double in the pushout and is not in it; `x + y = 2s` saturated; pushouts `ℤ` and `ℤ ⊕ ℤ/2`, groups; route: `n m_i − a_i = min v(p) ≥ 0` resp. `n⌈a_i/n⌉ − a_i ≥ 0` | holds | none |
| 1.1 lattice condition ⇔ multiplicity 1 | quadrant `ℓ = a + b` in `ℤ²` and in `N^(2)`; `ℓ = a + 2b`; `ℤ⁴ + ℤ·½(1,1,1,1)` | `[N^(2) : ⟨(2,0),(0,2)⟩] = 4/2 = 2`; `e₂ ↦ 2`; `½(1,1,1,1) ↦ (1,1)`, multiplicity 2 | holds | none |
| 1.2 | quadrant `ℓ = a + 2b`, m = 1, 2; `ℓ = 2a`; `ℓ = 0` | `N^(2) = 2ℤ × ℤ`; `N^(4)` of index 4, `(4,0),(0,2)` of determinant 8, star at `(2,1)` gives determinants 4 and 4; `N^(2) = ℤ²` for `ℓ = 2a`; `ℓ = 0` reduces to a regular subdivision | holds | none |
| 1.3 | running witness, m = 2 | `(2,0) = (1,1) + (1,−1)`, determinant −1 in the basis `(1,1),(1,−1)` | holds | none |
| 2.1 route, "convex union of faces is a face" | general D | x in the relative interior of the union, `x = (x − εy) + εy` forces y into the face of x | holds | none |
| 2.1 Check | `(x,y)↦(xy,y)` | cone map `(a,b)↦(a+b,b)`, image `⟨(1,0),(1,1)⟩`; fibre over 0 is `y = 0` | holds | none |
| 2.2 | ray of multiplicity m over ρ; `ℓ = a + 2b` | `f(j v_σ) ∈ m_ρ ℤ v_ρ ⇔ (m_ρ/m) ∣ j`; `w = s/y`, `w² = x` | holds | none |
| 2.3 Checks | relative dimension 2 cone; Karu's Example 5.1 | facet `c = 0` of `{a+b ≥ c+d}` has rays `e₁,e₂,e₁+e₄,e₂+e₄`; `det(w,e₁,e₂,e₂+e₄) = ±½`; 6 + 6 = 12 cones; `w ↦ ½(4u₁ + 2u₂) = 2u₁ + u₂`, relative dimension 3 + 1 = 4 | holds | none |
| 3.2 local count | running witness; `t = x^a` along `t^d`; `x³ = s³` over ℚ; `s³ = 2x³` over `ℚ(ζ₃)`; `t = x²y` along `s²` | `(1,1,−2)` primitive, T = 0; `|T| = gcd(a,d) = gcd(a)`; `(s−x)(s²+sx+x²)`, 2 points against `|T| = 3`; `k(∛2)`, 1 point; fibre `k[w]/(w²)`, T = 0; T-monomials survive modulo `M⁺` because M is sharp | holds | none |
| 3.3 Checks | `s^p = x(1+x)`, p ≥ 3; `s₂² = y² + x` on `y ≠ 0` | `x(1+x) + ¼ = (x+½)²`, so `(s−a)^p − (x+½)²`; `s₂ = ±y` on `x = 0` | holds | none |
| 4.1 base change | `x^p u = t` in characteristic p; chart `1↦(1,p)` in `ℕ ⊕ ℤ` over the log point | first violates 0.2 (ii) and has non-reduced fibre; second has fibre `k[u^±]`, reduced | holds | none |
| 4.4 `HasSemistableCoordinatesAt` | generic point of an integral B; identity of a curve; `x²`; blow-up chart; nodal cubic; non-dominant component | m = 0, l = 0, only regularity; l = 1; `u x²` has no factorization with independent classes; two associates of x; `y² − x²(x+1)` prime and in `𝔪²`; `f^♯(t) = 0` is no product in a domain | holds | none |
| 4.4 fibres over a curve | branches versus global components | components through x ↔ minimal primes of `O_{F,x}`, so the l primes `(x_j)` are l distinct global components | holds | C03 |
| 5.1 characterization | `x² − π`; `X = U = Spec R`; `y(x^p − t) − π` over `κ = 𝔽_p(t)` | regular, generic fibre smooth, `X_s` not reduced; U meets `X_s`; regular (`π ∉ 𝔪²` term), `X_K = D(x^p − t) ⊆ A¹_K`, component `x^p = t` not smooth | holds | none |
| 5.1 Zariski charts exclude self-crossing | an irreducible `X_s` with a node | `V(T₀) = V(T₁) = X_s ∩ V` would give `π = T₀T₁` of order ≥ 2 along it | holds | none |
| 5.4 | `x²y = π`; `x^p = p` | cokernel `ℤ²/ℤ(2,1) ≅ ℤ`; cokernel `ℤ/p` | holds | none |
| 6.1 | arbitrary extension R → R′, `e(R′/R) = cm`; `x²y = π`, e = 2 | characteristic map `ℕ→ℕ`, `1↦cm`, Kummer; lattice `N^(cm)`; `ℤ × 2ℤ`, generators at height 2, `xw = ϖ` | holds | none |
| 6.2 | `y² = π` | `c₀ = 2`; base change `y² = s²`, two copies of `Spec R′` | holds | none |
| 6.4 and `semistableReduction_curve` | π = id; `y² = t` with `s^{e′} = t` and with `s² = t(t−1)`; `t = x²y`; `xy = t²`; `I = ⊥`; I with support the whole space | `I = ⊤`, l = 1; e′ odd leaves `u² = 0`, e′ even splits, `k(y)(y√(y²−1))` is a field; multiplicity 2 persists; chart `t = x t₁`, fibre `x t₁ = 0`; empty blow-up is not integral; support condition fails | holds | none |
| 7.3 Checks | `P(1,1,2)`; `P(1,1,2) × P²`; `P(1,1,2) × P¹` | `det((−1,−2),(1,0)) = 2`; `e(1,0) = 2`, `e(−1,−2) = 0`, `e′ = (0,−1)` gives 0 and 2; `N′ = {b ≡ c ≡ d mod 2}` of index 4, determinant −8, multiplicity 2; four covers: index 8, multiplicity 1; `ℤ × 2ℤ × 2ℤ` | holds | none |
| 8.2 step (6) | `S′ → S₁` over an affine of step (4) | closure of a finite cover in `P_{V}` is the cover itself, so S′ maps to V′; `s_i^{m_i} = t_i` invertible off W′ | holds | none |
| 8.5 and `semistableReduction_relDim_le_three` | B a point; relative dimension 0 and 1; W inside a vertical component | B′ = `Spec k`, m = 0, resolution in dimension ≤ 3; blocks singletons, étale, isomorphism; at most one block of size 2; `g(X′)` closed irreducible onto B′ forces `g(X′) = P` | holds | C02 |

Context and generality of the three Lean declarations: no `variable` block exists; each hypothesis of the README
statements of 4.4, 6.4 and 8.5 is a binder of its declaration in the recorded elaborated types (k algebraically
closed of characteristic 0; B integral, regular, separated, of finite type, of dimension one; o closed; X integral;
π surjective, separated, of finite type, smooth off o; for 8.5 projectivity over k, integrality, the geometrically
integral generic fibre and the dimension bound). The disjoint nonempty index sets of the Lean definition are the
consecutive blocks of the README after renumbering. No declaration is padding (one definition that the two
theorems need, two headline theorems). The headlines the module docstring declares not statable were checked: the
pins have no log structures, no cone complexes and no class of projective morphisms to a non-affine base (only
`AlgebraicGeometry.Scheme.IsProjectiveOver`), so 6.1, 6.2, 6.3, 8.3, 8.4, 2.2 and 2.3 are rightly absent.

## Dependency check

    depcheck: 49 roadmaps, 193 edges, 0 problem(s)

No UPWARD or CYCLE line. NormalizedLinksAndModelFunctions (later in the merge order) and
WeakFactorizationOfBirationalMaps (a package on the board) are named only as consumers or as outside the scope,
never as suppliers.

## Verified sound

- Declarations read: 3 of 3. Targets read: 32 of 32 (0.1–8.5). Checks read: 70; recomputed with values: about 60
  (table above); none false, none vacuous.
- Locators verified in the texts: about 86. T. Saito (Definition 1.6, Lemma 1.7, Theorems 1.8 and 2.9, Definition
  2.2, Lemmas 2.3, 2.5, 2.7, 2.8, the proof of 2.3 (2)–(3), the attribution to Yoshioka); Karu (Theorems 1.1, 1.6,
  Conjectures 1.3, 1.5, Definition 1.4, §1.1, the sublattice of §2, Lemmas 2.1, 2.2, Definitions 3.1–3.2,
  Proposition 3.4, Corollary 3.5, Proposition 4.1, §5, Example 5.1, printed pp. 111–114); Abramovich–Karu
  (Definitions 0.1, 0.4, Conjecture 0.2, Theorem 0.3, §§0.3, 0.4, 0.10, Theorem 2.1, §2.3, Lemmas 4.1, 4.3, Remark
  4.2, Proposition 4.4, Proposition 5.1, Lemmas 5.2, 5.3, 5.6–5.8, Proposition 5.9, Proposition 7.1, Lemmas 7.2,
  7.3, Definitions 8.1–8.3, Conjecture 8.4, §8.2); Illusie–Temkin (Theorem 2.4 (ii), §§3.3.3, 3.6.1, Remarks
  3.3.4 (i), 3.6.2, 3.6.6, 3.7.1, 3.10.1, Propositions 3.6.4, 3.6.5, Theorems 3.7, 3.9, 3.10); Casalaina-Martin
  (Theorems 3.1, 9.1, Examples 3.2–3.4, Remark 3.5, (9.1)); Kawamata (Theorem 17, printed p. 262);
  Kollár–Nicaise–Xu (paragraph 16); Abramovich–Denef–Karu (Theorem 1.1); Abramovich ICM (§5.3, Theorems 5.2.2,
  5.3.2); Adiprasito–Liu–Temkin (Definition 2.2, Theorems 2.7, 4.5, 4.7); Abramovich–Rojas (Theorem 0.6); Stacks,
  Tag 00R4.
- Sibling citations checked at the cited heads or on main: ConeComplexesAndSubdivisions (all 23 sections cited
  exist; §§1.1, 1.3, 2.3, 2.4, 4.1, 4.3, 4.4, 8.1, 8.2, 9.1, 9.2, 10.1, 11.1, 11.2 read against their uses, including
  "for every m" in §11.1 and the intersection-property standing hypothesis of Layer 10 that the declared gap
  concerns); ToroidalEmbeddings (all 22 sections cited exist; §§0.1, 2.1–2.3, 3.1–3.5, 4.1, 5.2–5.4, 6.1, 7.1–7.3,
  8.1–8.3 read, with the four Checks the README points to); SchemeAndStackFoundations (§§0.21, 4.12, 4.13, 4.17,
  4.20 and the six `Formal.` names, which are that roadmap's declarations, not pinned ones); CrystallineCohomology
  (CR.5:log-algebra.1–4 and the ten named targets); AdicCoefficientsAndComparisonsPartII (§§0.2, 0.3, 0.5, 0.8, 0.9,
  4.1, 4.2, 4.5, 4.8, 6.1, 6.2, Layer PA.5); ResolutionOfSingularitiesCharacteristicZero (§§5.1, 5.5, 5.6, 7.7);
  AbhyankarLemma §0.2 with its Check; LocalUniformization §3.2; StableReduction §§2.5, 4.1, Layers 7–8;
  NeronModelsAndSemistableAbelianVarieties §§3.1, 3.10; TropicalAndBerkovichArithmetic §2.10.
- Pinned declarations opened: every Mathlib and Tau Ceti name of the supplier contracts exists at the pins with
  the stated meaning (among them `IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain`,
  `IsDedekindDomain.exists_forall_sub_mem_ideal`, `AlgebraicGeometry.Scheme.Hom.normalization`,
  `AlgebraicGeometry.GeometricallyIntegral`, `AlgebraicGeometry.Scheme.Hom.fiberToSpecResidueField`,
  `TauCeti.AlgebraicGeometry.IsRegular`, `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
  `…isPullback_blowupMap_of_flat`, `…isIso_blowupToBase_restrict_of_disjoint_support`,
  `AlgebraicGeometry.Scheme.IsProjectiveOver`).
- Declared gaps: both slugs stand in the plan and in the README with a named supplier and section; the first is
  precise and not provided by the supplier's present Layer 10; for the second see C01.
- Ownership: no roadmap on main or open pull request states Kawamata covers, weakly semistable morphisms, the
  theorem of Kempf–Knudsen–Mumford–Saint-Donat or any of the three Lean names; the two closest roadmaps
  (ToroidalEmbeddings, ConeComplexesAndSubdivisions) are cited as owners of everything they state.
- Policy: the pull request changes only the package folder; no pull-request number, process narrative, `lemma`,
  `set_option`, machine path or extraction line number in the README or the Lean file.

## Not verifiable

- Kempf–Knudsen–Mumford–Saint-Donat, Tsuji and Yoshioka: recorded as uncertified, cited by locator only; their
  locators were checked only through the texts that quote them (T. Saito, Casalaina-Martin, Karu,
  Kollár–Nicaise–Xu).
- The printed page numbers 78 and 106 of Casalaina-Martin: the extraction shows the theorem numbers, not a
  readable running head at those places.
- Adiprasito–Liu–Temkin §4.2.1 and §3 (cited in 4.4 and through the suppliers): only the definitions and theorem
  numbers were opened.
- Elaboration: not run in this pass (no Lean command is given to it); the comparison of binders uses the recorded
  elaborated types.

Source independence: 12 passages compared with 8 sources (saito2004, karu2000, abramovich-karu2000, illusie-temkin2014-x, casalaina-martin2013, adk2013, kawamata1981, knx2018), none shared beyond statements the mathematics forces; largest share abramovich-karu2000, about 32 of 111 locators; contents compared with abramovich-karu2000 (§§1–8): independent (Layer 8.1 ↔ §2, 2.1 and 4.2 ↔ §4, 7.1–7.2 ↔ §5, 7.3 ↔ §7, 1.1 and 2.2 ↔ §8, in another order and scope; its §§3, 6 and Layers 0, 3, 5, 6 have no counterpart).

Research link: The headlines are the semistable reduction theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973), weak semistable reduction of Abramovich–Karu (2000) and Illusie–Temkin (2014), and Karu's theorem (2000); Kollár–Nicaise–Xu (2018) and Adiprasito–Liu–Temkin (2019) build on them. Rests on the README's sources and the texts read.

## Source issues

- **Error** in saito2004 at the characterization after Definition 1.6: the source says that over a perfect residue field semistability is regularity, flatness, a normal crossings complement and a smooth generic fibre with relative normal crossings; it should also require a reduced special fibre (`x² = π` satisfies the list); affects a stated result.
- **Gap** in saito2004 at Theorem 2.9 (1) and its proof: the source says the conclusion holds for ramification index e and derives it from Lemma 2.3 (2) alone, while Theorem 1.8 claims every index divisible by e; it should also invoke Lemma 2.3 (3) for the multiples; affects the proof.
- **Gap** in abramovich-karu2000 at Theorem 2.1: the source says only that B is integral and the generic fibre geometrically integral; it should assume X irreducible, as its notion of modification does (a curve with an extra isolated point over a closed point is a counterexample); affects a stated result.
- **Misprint** in abramovich-karu2000 at the proof of Lemma 5.6: the source says the union over j of the auxiliary divisors misses the boundary component; it should be their intersection over j that misses it; affects nothing.
- **Misprint** in illusie-temkin2014-x at Theorem 3.7: the source says the new boundary is the preimage of W under a map g, and its proof makes the preimage of Z snc; it should be the preimage of W under the alteration h in both places; affects nothing.

## For the human reviewers

- Scope: the three headline sources are refereed (Invent. Math. 2000, Discrete Comput. Geom. 2000, Astérisque 2014); two cited preprints (alt2019, abramovich-rojas1998) are named only, not targets (README lines 1409–1413).
- Licence: `sources.toml` gives karu2000 the class `author-page`, stacks `open-repository`, and the ten other certified texts `operator-local` (held by the operator); no passage of any is reproduced in the package.
- Not tested: kkms1973, tsuji2019 and yoshioka1995 are uncertified; wording could not be compared with them (about 6, 6 and 2 mentions in the README).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2aa9cc94342845cbed86a2eab2c17fecc40b0bd6", "job": "RT-ToroidalSemistableReduction~1b", "model": "fable", "worker": "chris-x29"} -->
