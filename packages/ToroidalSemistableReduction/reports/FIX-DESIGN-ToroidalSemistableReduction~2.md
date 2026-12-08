# FIX-DESIGN-ToroidalSemistableReduction~2

Repair of the findings of `REV-DESIGN-ToroidalSemistableReduction` (five findings F01–F05, four small
corrections C01–C04, three format notes N01–N03). Files edited: `packages/ToroidalSemistableReduction/design/README.md`,
`packages/ToroidalSemistableReduction/design/plan.json`, `packages/ToroidalSemistableReduction/sources.toml`.
The review's adversarial table labels its rows R01–R05; these are F01–F05.

## F01 (P2) — applied differently

3.2's global cell count ("at least one, at most |T|, exactly |T| with roots of unity") → three bullets: the lattice
statement; a stalkwise form (below, F04); a local count: for z ∈ `X ×_B B′` over x, b′ in the closure of the interior,
the points of X′ over z are those of Spec of a |T|-dimensional twisted group algebra; exactly |T| when κ(z) is
separably closed and |T| invertible.

Why differently: the reviewer's wording ("the fibre over z is the spectrum of a κ(z)-algebra of dimension |T|") is
itself false. For `t = x²y` along `t = s²`, T = 0 (`(2, 1, −2)` primitive) but X′ = A²(x, w), `y = w²`, `s = xw`, has
fibre `κ[w]/(w²)` (dimension 2) over the origin. The same happens for the non-integral blow-up chart
`(x, v) ↦ (x, xv)` along `s_i² = t_i`. The point count is right. So the statement counts points and says the fibre
need not be reduced. I also added "z in the closure of `U_X ×_{U_B} U_{B′}`": points outside it have no
preimage (3.1), which settles the reviewer's case (a).
Checks added: the reviewer's (b) and (c) cases, and the non-reduced fibre. The ℚ Check now reads
`Spec ℚ[x] ⊔ Spec ℚ(ζ₃)[x]` (two points over the origin) instead of "×". The KKMS Check now says each of the
`gcd(a)` components passes through one of the |T| points over the origin. Route: the old last sentence ("spectrum
counts the points of the fan") is replaced by the argument. The integral pushout is sharp, so `R^× = T`. Every
element of `R ∖ T` has a multiple in `P⁺ + Q′⁺`. The charts turn each relation `nτ = 0` into a unit of κ(z).
Plan 3.2: statement, locator ("own route" for the count), prerequisite CR.5:log-algebra.2, and two new tests.

## F02 (P2) — applied

2.3, first Check: "star subdivision at that point give a semistable map" is replaced by: after the star
subdivision at w, the facets with four rays (for instance `c = 0` of `{a + b ≥ c + d}`) give five-ray cones. A
triangulation without new rays (diagonals) then gives a semistable map, as in Abramovich–Karu §8.2
(abramovich-karu2000 lines 997–999). The cones `⟨w, e₁, e₂, e₂ + e₄⟩` and
`⟨w, e₁, e₁ + e₄, e₂ + e₄⟩` serve as witnesses.
Computed: all 12 resulting cones (6 over each half) have determinant ±½. That is the covolume of
`ℤ⁴ + ℤw`. Each cone has generators mapping to `(1,0)` or `(0,1)` and to `(1,1)`. Random points of ℝ⁴≥0
(3000) are all covered. Either diagonal works: the triangles in each coordinate facet have determinant ±1 in ℤ³,
and w lies at height ½ above that facet. Plan test `relDim2` updated.

## F03 (P2) — applied

1.2, second Check: "with `t = x²`, c = 2 and the lattice `2ℤ × ℤ`" → "`ℓ(a, b) = 2a`, c = 2 and the lattice is
ℤ² (already `N^(2)`): `e₁ ↦ 2`, `e₂ ↦ 0`". I added the geometry (2 invertible): the normalization of `x² = s²` is two
planes with coordinates `(s, y)`. Same-pattern search: 1.2 first Check (`a + 2b`: `N^(2) = 2ℤ × ℤ`), 2.2 Check
(`2ℤ × ℤ`), 6.1 Check (`x²y = π`: `ℤ × 2ℤ`) were recomputed and are correct. Plan test `horizontal_ray`
updated.

## F04 (P2) — applied

Three statements were widened so that the route of 8.2 cites statements that cover the inseparable local
Kummer cover.

- 3.2 gains the stalkwise form, valid for any fs B′ with Kummer characteristic maps. The characteristic monoid
  is `R/R^×` with `R = (M̄_x ⊕_{M̄_b} M̄_{b′})^sat`, and its cone and lattice are as before.
- 3.3 states the characteristic map `ℕ^I → ℕ^I`, `e_i ↦ m_i e_i`, in every characteristic. It speaks of cells
  only when the `m_i` are invertible.
- 4.1's base-change bullet now takes any log smooth f of fs log schemes over a base with free characteristic
  monoids whose characteristic maps satisfy 0.1 (ii) and 0.2 (ii). Its conclusions: f is integral with
  geometrically reduced fibres, and fs base change is the scheme product with the same properties. The old
  claim, for log regular pairs over a regular base, is kept as a consequence.

8.2 steps (4) and (6) now cite these. Its *Needs* gains 1.1 and CR.5:log-algebra.3–4, and the Layer 8
Dependencies list gains the same. The route of the 4.1 bullet uses AdicCoefficientsAndComparisonsPartII §4.5 with
G = 1. That section is stated for log smooth maps of fine log schemes (`TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/README.md`
on main, §4.5), so no log regularity is assumed.

## F05 (P2) — applied

4.2 route: "a point of X lies over U_B and outside U_X exactly when its cone has a nonzero vector mapped to 0" →
"…exactly when its cone is nonzero and is mapped to 0 (a point over the boundary has a nonzero image cone, the
characteristic maps being local)". Same-pattern search: the definition of vertical in 1.1 and the Conventions
("cells mapped to zero cells are exactly the zero cells") already use the correct form. No other occurrence.

## Small corrections and format notes (all applied)

- C01: 3.3 now says "each cell of V′ maps isomorphically, as a cone, onto a cell of V carrying the
  `(m_i)`-sublattice; distinct cells of V′ may lie over the same cell of V". The reviewer's example
  (`V(x)`, `V(y² + x)` on `y ≠ 0`, m = (1, 2): `s_2 = ±y`) is now a Check. It is merged with F04's edit of the same
  sentence.
- C02: in 4.3 and in the contract of gap `saturated-log-morphisms`, integrality of saturated morphisms is now cited
  as part of Tsuji's definition, with which §3.6.1 agrees by Remark 3.6.2 (i) (illusie-temkin2014-x lines
  1488–1493). Plan 4.3 locator updated. The citation in 0.3 ("Remark 3.6.2, after Tsuji", for the agreement
  of fine and fs products) is correct: it is (ii)(b), lines 1494–1501.
- C03: locators added at the claims.
  - 5.2: T. Saito Definition 1.6 for the chart condition (saito2004 lines 241–249); the comparison is the
    roadmap's own route.
  - 5.4: own route through Kato's criterion. The converse is AdicCoefficientsAndComparisonsPartII §4.8 (ii),
    after Illusie–Temkin X Theorem 2.4 (ii) and §2.6 Step 3 (illusie-temkin2014-x lines 820–835, 943–962).
    Plan locator and the manifest locator were updated. The plan had cited "§3.5.3". Lemma 3.5.3 (lines
    1427–1431, OCR "5.5.5") concerns intermediate boundaries and uses the chart only inside its proof, so it
    was replaced by the statement that gives the local form.
  - 6.3: Casalaina-Martin Theorem 3.1, printed p. 78, and its sketch, pp. 78–80 (casalaina-martin2013 lines
    3678–3706); the global form is the roadmap's own route.
- C04: 5.1's Characterization now says that Saito's list omits the reducedness of `X_s` (saito2004 lines 252–258)
  and that it is added here. Same pattern: the *Consequences* bullet now says what Saito states (U ⊆ X_K,
  regularity, the boundary) and that the rest is read off the chart. Plan 5.1 locator updated.
- N01: the name Illusie–Kato–Nakayama is dropped from 8.2. The pointer to Remarks 3.7.1 and 3.10.1 (ii) is kept,
  and no new source is needed.
- N02: the route of 0.2 now takes `J = {i}` ("enough, since (i) concerns every fibre").
- N03: the half-line is cited as toroidal by ToroidalEmbeddings §2.3, examples (a) and (c), with its Kato fan from
  §3.2. Checked in the accepted ToroidalEmbeddings design.

## Questions for the author (from the review; answered here, one clarifying sentence in 2.3)

- 2.3, collecting subdivisions before lattice alterations. A subdivision Σ″ made on `(Σ, N′)` has the same
  cones as a subdivision of `(Σ, N)`. Doing it first and then altering gives `(Σ″, N′|Σ″)`, literally the
  same complex. The composite alteration of the base, `N″ ⊆ N′ ⊆ N`, induces `N_σ ∩ f⁻¹(N″)` on Σ_X, so
  the final map is unchanged. Projectivity passes: a convex function integral on N′ becomes integral on N after
  scaling by the index. Only the regularity of the moved subdivisions in the old lattice can be lost, and the
  collected form does not claim it. One sentence saying this was added after the statement of 2.3.
- 7.3 (Abramovich–Karu, Lemma 7.2): not changed. The P(1,1,2) Check was recomputed (determinants 1, 1, 2;
  lattice `ℤ(1,0) + ℤ(−1,−2) = ℤ × 2ℤ`, index 2).

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 local count | open immersion `A¹∖0 → A¹` with B′ the origin | `X ×_B B′ = ∅`: no z, no claim | holds | closure hypothesis |
| 3.2 local count | connected étale double cover X = B′ | T = 0; each z has 1 preimage in `X ⊔ X`; 2 zero cells over the pair | holds (points), cells differ | Check |
| 3.2 local count | `t = 2x³`, `s³ = t` over ℚ(ζ₃) | T = ℤ/3; algebra `k[τ]/(τ³−2)` a field: 1 point | holds; old "exactly" false | Check |
| 3.2 local count | `t = x³`, `s³ = t` over ℚ | algebra `ℚ[τ]/(τ³−1) = ℚ × ℚ(ζ₃)`: 2 points, |T| = 3 | holds | Check reworded |
| 3.2 local count | `t₁ = x²`, `t₂ = y²` along `s_i² = t_i` | T = (ℤ/2)²; 4 planes `x = ±s₁, y = ±s₂`; 4 points over 0 | holds | none |
| 3.2 fibre dimension | `t = x²y`, `s² = t` | T = 0 (`(2,1,−2)` primitive); fibre `κ[w]/(w²)`, dim 2 ≠ 1 | reviewer's wording false | Check |
| 3.2 fibre dimension | blow-up chart `(x,v) ↦ (x,xv)`, `s_i² = t_i` | R = ⟨s₁, w⟩ ≅ ℕ², T = 0; fibre `κ[w]/(w²)` | 1 point, dim 2 | none |
| 3.2 KKMS | `t = x^a`, d multiple of lcm | T = ℤ/gcd(a,d) = ℤ/gcd(a); one point per toric component over 0 | holds | reworded |
| 3.2 running witness | `xy = π`, `ϖ² = π` | (1,1,−2) primitive, T = 0, one point; lattice `N^(2)` | holds | none |
| 3.2 stalkwise | `θ : Q → P`, Kummer ψ | dual cone `{(u,w) : u∘θ = w∘ψ}` ≅ σ_P; units at x′ = T (non-units: multiples in `P⁺ + Q′⁺`) | holds for any fs B′ | new bullet |
| 3.3 characteristic map | `V[s]/(s^p − x(1+x))`, char p | at x = 0: `ℕ → ℕ`, 1 ↦ p; interior: 0; singular at x = −½ | free monoids, not log regular | Check |
| 3.3 cells | `V(x)`, `V(y²+x)` on y ≠ 0, m = (1,2) | `s₁ = 0` ⇒ `s₂ = ±y`, 2 disjoint rays over 1 | not injective | Check (C01) |
| 4.1 base change (general) | id of the singular cover V′ | maps `ℕ^I → ℕ^I` identity: values 1; fibres points | holds | none |
| 4.1 base change (general) | `uv = s` over V′ (char p) | chart `1 ↦ (1,1)`: values 1, 1; fibres `uv = c` reduced; flat | holds | none |
| 4.1 base change (general) | `t = x²` over A¹ | value 2 violates 0.2 (ii); fibre `x² = 0` non-reduced | hypothesis excludes it | none |
| 4.1 base change (general) | `xy = t` along `s² = t` | product `xy = s²` normal = fs product; fibres reduced | holds | none |
| 8.2 step (4) | ray of multiplicity μ over ray i, m_i = lcm | new generator `(m_i/gcd(m_i,μ))v`, value on `s_i` = `μ/gcd(m_i,μ)` = 1 | 0.2 (ii) holds | route |
| 4.2 route sentence | `A² → A¹`, `t = x`, boundary xy | origin: cone ℝ²≥0, image ≠ 0 (lies over t = 0); x-axis minus origin: cone `ℝ≥0 e₂ ↦ 0`, over U_B, outside U_X | corrected form holds | F05 |
| 2.3 Check | AK §8.2 cone | 12 cones, det ±½ = covolume; images (1,0)/(0,1), (1,1) | semistable | F02 |
| 2.3 collected form | Σ″ on `(Σ, N′)` moved before N′ | same cones; `N_σ ∩ f⁻¹N′ ∩ f⁻¹N″ = N_σ ∩ f⁻¹N″` for N″ ⊆ N′ | holds | sentence |
| 1.2 Check | `ℓ = 2a` | `N^(2) = {2 ∣ 2a} = ℤ²`; `e₁ ↦ 2`, `e₂ ↦ 0`; `2ℤ × ℤ` would send `(2,0) ↦ 4` | fixed | F03 |
| 0.2 route (N02) | J = {i}, `v(t_i) ≥ 2` | `v(p − t_i) = 1 − v(t_i) < 0`; `n p − t_i ∈ P″` for n ≫ 0 | holds | clause |
| 5.1 characterization | `x² = π` | regular, flat, X_K smooth (char K ≠ 2), `V(x)` snc, `X_s` non-reduced | Saito's list insufficient | C04 note |

## Checks run

- Dependency check (command of the brief), output:

      candidate: ToroidalSemistableReduction is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
      depcheck: 46 roadmaps, 168 edges, 0 problem(s)

  No UPWARD or CYCLE line. The counts match the review's run.
- Plan validator of the worker: `validate_plan` returns no problems. Summary: `9 layers, 32 targets, 58 tests,
  2 gaps (2 for suppliers)` (55 → 58 tests: three new Checks are recorded as plan tests, in 3.2 (two) and 3.3 (one)).
- Full gate on a scratch copy of the README (placeholder `Suggested.lean`, copied metadata): every check 0 except
  `depcheck=1` (NOT IN ORDER, expected at the design stage) and `git=1` (the scratch copy is no repository).
- `roadmaps resolve` on the README: one lead, `ToroidalEmbeddings §2.2` "no roadmap on main or in an open pull
  request". That is the known status of ToroidalEmbeddings: an accepted board design, not yet a roadmap. All
  `Formal.…` names now resolve.
- No Lean file exists at the design stage; nothing was elaborated.

## For the maintainer

- No section, layer or target id changed; no name another roadmap cites changed. Ownership is unchanged: the
  repairs widen statements this roadmap already owns (3.2, 3.3, 4.1) and introduce no new carrier. Nothing
  was searched for in the open pull requests, because no new object was added; the overlaps file lists no
  pull request that changes this roadmap.
- ToroidalEmbeddings (cited in 22 sections) is now the accepted design on the board's main branch. This branch
  predates it; its section headings there are identical to the ones cited.
- No source was requested: `needs-references.toml` is not written. Tsuji (uncertified) is cited only for the
  attribution of the definition, through Illusie–Temkin's Remark 3.6.2 (i).
