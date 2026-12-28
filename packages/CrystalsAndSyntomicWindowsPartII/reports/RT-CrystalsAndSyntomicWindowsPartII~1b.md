<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48315#issuecomment-8147638421 -->
Red team round 1 pass b (claude) of e5b8db3

Verdict: needs_changes

**Source independence:** 9 passages compared with 4 sources (MilneADT III 5.6, 5.8 with its remark, 5.9; SGA3-VIIA 4.2.1, 4.3.3, 6.1; OAI26TCD §13.2.1; the module docstring of SY/CartierSpec.lean against the Summary and against 2.4), none shared beyond what the mathematics forces (longest common run 4 words); largest share OAI26lib, 59 of 85 locators; contents compared with OAI26lib: only one of its files is held, its folder listing was not read, and the README's sections each gather many files of two folders, so no one-to-one mapping was found; the order 1.1 → 3.5 is forced by the needs lines (2.3 needs 1.1 and 1.2; 2.4 needs 2.3; 3.5 needs 2.3, 2.4, 2.8).

**Research link:** Section 2.4 is the analogue, for points of a commutative group over a ring with a unit `p`-basis, of the height-one sequence of Milne, Arithmetic Duality Theorems (2006), III Theorem 5.6; the headlines are steps of the formal route to finiteness of Ш and the Birch–Swinnerton-Dyer formula over function fields of the OpenAI collection (2026). Rests on the README's Summary and MilneADT III §5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics and of importance for the Cartier sequence, the pulse and (RV), carried by the OpenAI collection's Lean files, not refereed. Field: arithmetic geometry, mathematics. No cited author is the pull request's author. Nearest book: Milne, BookSurge 2006 (title page read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The `p`-basis of a ring and its coefficient maps (1.2(a), 1.6) are stated as this roadmap's own, although DerivedDeRhamCohomology §0.27, at the head of an open roadmap earlier in the merge order, already states them

   Two roadmaps would define the same object, and an implementer would build it twice: once as
   `DerivedDeRham.IsPBasisFamily` with its Cartier coefficients, once as the hypothesis of 1.2 and 1.6.
   The open pull request that adds ResolutionInPositiveCharacteristicPartV (line 504 of
   `merge-order/ORDER.txt`; this roadmap is line 557) adds to DerivedDeRhamCohomology, at the end of its
   Layer 0, the section "0.27 p-bases of local rings and regularity over a perfect field". I read it at
   that head (`TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, lines 408–470): for a ring `R` with
   `p = 0` and a family `x`, the family is a *p-basis* (`DerivedDeRham.IsPBasisFamily`) when
   `(c_e) ↦ Σ_e c_e^p·x^e` is bijective on finitely supported families; the inverse gives the *Cartier
   coefficients* `c_e`, "additive" with `c_e(a^p·r) = a·c_e(r)`; and its clause (a) lifts ring maps
   through square-zero extensions by `r ↦ Σ_e ĉ_e(r)^p·y^e`. For the one-element family `{t}` this is
   the bijection of 1.2(a) (lines 232–240), its `coeff` with the two laws "additive
   bijection with `coeff(x^p·y) = x·coeff(y)`" (line 244), and the map `Σ c_i^p·r(t)^i ↦ Σ x_i^p·u^i`
   of the paragraph *Lifting* (lines 325–326); for a finite family it is the hypothesis of 1.6 (lines
   364–366), which the README attributes only to "the formal library's notion". The README cites
   DerivedDeRhamCohomology only for §0.23, `p`-bases of fields (lines 236, 353, 1155–1157), and the
   Scope section (line 1020) lists "rings with a unit `p`-basis, the coefficient map" as owned here; no
   report of the package says why this roadmap should be the owner. DerivedDeRhamCohomology on main ends
   its `p`-basis material at §0.23 and has no §0.27, so the section exists only at that open head.

   Smallest repair: keep (PB), `π`, the Euler derivation, stability, descent and everything else of 1.2
   and 1.6 (none of it is in §0.27), and cite the owner for the shared part. In 1.2(a) say that a
   `p`-basis of a ring and its coefficient maps are those of DerivedDeRhamCohomology §0.27
   (`DerivedDeRham.IsPBasisFamily`, the Cartier coefficients), that (PB) is the case of a one-element
   family whose member is a unit, and that the laws "`coeff` is additive" and
   "`coeff(x^p·y) = x·coeff(y)`" are cited from there; open 1.6 the same way (a finite family of units
   that is a `p`-basis in that sense); add `DerivedDeRhamCohomology §§0.23 and 0.27` to the needs lines
   of 1.2 and 1.6, to the Dependencies of Layer 1 and to the contract "From
   TauCetiRoadmap.DerivedDeRhamCohomology"; and take "the coefficient map" out of the list of what this
   roadmap owns. Tested on the instance: for `R = 𝔽_p[T, T⁻¹]` and the family `{T}`, §0.27's map on
   `(c_0, …, c_(p−1))` is `Σ c_i^p T^i`, the map of `HasUnitPBasis.bijective`, and its `c_0` is `π`
   (`π(T^p) = T`). `HasUnitPBasis` stays in `Suggested.lean` (the supplier's name is not a library
   declaration, and the two fully qualified names differ). If the author holds that this roadmap is the
   owner instead, the README must say so and why, and the other roadmap's section must cite it; with the
   present merge order that is the wrong direction.

**Summary.** One finding (P2), on ownership: the notion of a `p`-basis of a ring with its coefficient
maps, which 1.2(a) and 1.6 state as this roadmap's own, is already stated as a section of
DerivedDeRhamCohomology by an open roadmap that is earlier in the merge order. No stated result was
found false: every theorem, Check and worked example was recomputed on the instances listed below, the
three `sorry` theorems of `Suggested.lean` hold on every instance tried, the 44 cited library
declarations exist at the pins, and all 14 source locators that can be opened hold. Four small
corrections and one format note, none blocking.

## C01 — The section added to AbelianSchemesAndArithmeticModuli as §A4.15 rests on "the biextensions of Layer A2", which that layer does not contain on main

`additions/biextension-tangent-vector-extension.md` takes "a biextension of `(X, Y)` by `𝔾_m` (the
biextensions of Layer A2), with its row extensions … and their Baer sums", and its needs line reads
"A4.2, Layer A2; SchemeAndStackFoundations §1.15". On main, Layer A2 of
AbelianSchemesAndArithmeticModuli runs from A2.1 to A2.10; the only biextension content is A2.3, the
Mumford map and the Poincaré bundle of an abelian scheme, with no biextension of two commutative
group schemes, no row extension and no Baer sum. The README names the missing section as
"AbelianSchemesAndArithmeticModuli §A2.12, at the end of its Layer A2" (Conventions, lines 98–100;
Scope, line 1053; contracts, lines 1138–1140, 1198–1199): that id exists on main and in no open pull
request; it is the section that AbelianDualityAndLifting's package plans to add (its plan lists a
section "§A2.12 (new, at the end of Layer A2)" for biextensions by `𝔾_m`). So §A4.15 can be applied
only after that roadmap's section is on main, and its needs line names a whole layer where one
section is used. Once §A2.12 is there, write `A4.2, A2.12` on the unit's needs line and "(the
biextensions of A2.12)" in its first sentence; if the id that section receives differs, the README's
four mentions and the unit must follow it.

## C02 — The needs lines cite the three added sections by layer and description, and the three roadmaps of the family without ids

The needs lines of 1.2, 2.4 and 3.5 write "GaussManinAndKatzPCurvature Layer 2 (its section on …)",
"ReductiveGroupsPartII Layer RG2.3 (its section on …)" and "AbelianSchemesAndArithmeticModuli Layer A4
(its section on …)", although the units carry the ids 2.5, RG2.3.11 and A4.15 and the text beside
them cites `§2.5`, `§RG2.3.11` and `§A4.15`; and every needs line ends "the sections of
CrystalsAndSyntomicWindows … that the Dependencies of this layer list for this section". A reader of
a needs line sees a dependency on a layer, or none at all, where one section and its clauses are
used. Write the ids on those lines, as the Dependencies paragraphs already do
(`GaussManinAndKatzPCurvature §2.5`; `CrystalsAndSyntomicWindows §2.3`;
`AbelianDualityAndLifting §§1.1 and 3.5`), when the cited sections can be resolved.

## C03 — Section 2.8 is stated over an arbitrary base `S`, but takes `V` on fibres and its tangent map from sections of CrystalsAndSyntomicWindows that treat groups over `Spec k`

2.8 (lines 673–676) lets `S` be any scheme with `p = 0` and `s ∈ S(R)`, and reads `V` "as the
homomorphism of fibres `V : (Y, t) → (Y, s)` of CrystalsAndSyntomicWindows §2.3(b), with tangent map
`dV` (CrystalsAndSyntomicWindows §2.3(a))". That section opens "Throughout, `A` is a commutative
group over `Spec k`" (read at the head of that package), so for a base that is not affine the two
objects are not defined as cited. Nothing is false: the points of `Y` over `s` and over
`t = Frob∘s` are the points of `Y_R = Y ×_S Spec R` over `id_R` and over `Frob : R → R`, so §2.3(a),
(b) apply to `Y_R` over `Spec R`. One clause says it: "applied to the base change `Y_R` of `Y` along
`s`, a smooth commutative group over `Spec R`, with `k = R`".

## C04 — In 2.8 the two forms of the identity are called equivalent, but the route derives only the first from the second

Line 681 writes "and equivalently `w^[p] = dV(Frob_* w)` for every `w ∈ Tan_s Y`". The first bullet
of the route (lines 688–691) shows that the first form at `s` follows from the second at `t`, and the
rest of the route proves the second form; the converse is not shown, and does not follow formally,
since a point `s` need not be `Frob∘s₀`. Both forms are proved, so "and also" in place of "and
equivalently" is exact.

## N01 — The Scope section and the supplier contracts cite the family by bare ids

The Conventions (lines 101–103) say a section of another roadmap is cited by name, section sign and
id, but the Scope bullets and the contracts write "its 2.3(a)", "(3.4)", "Its 1.1(a), (b), (f), (g)
…, 2.4 ((Dual)), 3.5(a), (b)", ids which are also section numbers of this roadmap (1.1, 2.3, 2.4,
3.5). Write them with the sign (`§2.3(a)`), as lines 57–70 do.

## Tables of the pass

### Declarations of `Suggested.lean` (7 read, with the elaborated types)

| declaration | context (own binders) | README statement | instances computed | result |
|---|---|---|---|---|
| `HasUnitPBasis p t` | `p : ℕ`, `R` commutative ring, `t : R`; no primality | 1.2(a), (PB) | `𝔽_p[T,T⁻¹]`, `t = T`: `Σ c_i^p T^i` bijective; zero ring: holds; `𝔽_p`, `t = 1`: `1 = 1^p·1 = 1^p·t` two tuples, fails; `p = 0`: `Fin 0 → R` a point, holds only for `R = 0` | as README; primality enters with the theorems |
| `HasUnitPBasis.coeff` | `h` explicit | inverse of the bijection | real body (`Equiv.ofBijective … .symm`) | definition |
| `HasUnitPBasis.pi` | `[Fact p.Prime]` for the index `0` | `π x = c_0` | `π(T^p) = T`; `π(T) = 0`; `π(1 + T) = 1` | definition |
| `HasUnitPBasis.euler` | `h` explicit | `Σ i·c_i^p t^i` | `δ(T^j) = j T^j`; `δ(T^p) = 0` | definition, a function (not a `Derivation`) as the docstring says |
| `cartier_surjective` | `[Fact p.Prime]`, `[IsStrictlyHenselianLocalRing R]`, `h`, `I` finite, `L` linear | 2.4(5) in coordinates | `I = ∅`: both sides a point; `K = 𝔽_p(T)^sep`, `I` a point, `L = λ`: `λX^p − X + y` has derivative `−1`, a root `x`, and `π(x^p) − λx^p = y`; `L = 0`: `π(y^p) = y` | holds; same generality |
| `cartier_units_complex` | `[Fact p.Prime]`, `h`; no local hypothesis | 2.4(6)–(8) | `𝔽_2[T,T⁻¹]`: units `T^n`, `a⁻¹δa = n mod 2`, zero iff `T^n` a square, `π(n) = n`; `k((T))`, `a = 1 + T`: `a⁻¹δa = Σ_{j≥1} (−1)^(j+1) T^j`, `π` of it has coefficient `(−1)^(pj+1) = (−1)^(j+1)` | holds |
| `cartier_units_exact` | `[Fact p.Prime]`, `[IsStrictlyHenselianLocalRing R]`, `h` | 2.4(9), (10) | `K = 𝔽_p(T)^sep`: `x^p − x = −c` has a root, `b = x^p`, `πb − b = c`; negative control `𝔽_p[T,T⁻¹]` (not local): `(πb − b)_0 = 0`, `1` missed | holds; hypothesis needed |

No declaration lost a binder (the elaborated types carry `Fact p.Prime`, the strictly henselian class
and `Fintype I`). One-tactic probe: none of the three theorems is a library lemma or a restatement of
a definition (`HasUnitPBasis` has no API at the pins). Headlines: the Cartier sequence of a group
(2.4(1)–(4), 2.7), the identity of 2.8 with (RV), and the pulse (3.5(d)) are named in the module
docstring as not statable, each with the missing carrier; I confirmed that the pins have no
Verschiebung of a group scheme over a base (only Witt vectors, elliptic curves, formal groups,
display frames, Dieudonné complexes) and no biextensions.

### Statements of the README and of the three added sections (adversarial pass)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) chain formula | `p = 2`; `p = 3` | `D²x_0 = Da·x_1 + a²x_2`; `D³x_0 = a³x_3 + 3a·Da·x_2 + D²a·x_1` | holds | none |
| 1.1(b)(ii) against `Derivation.pow_add_iterate_eq_of_unit` | `a = −u⁻¹Du`, `b = −u⁻¹D^p u`, `p = 2` and odd | `(−u⁻¹Du)^p + D^(p−1)(−u⁻¹Du) = −u⁻¹D^p u` | same identity | none |
| 1.1 Checks | `𝔽_p[x]`, `ℚ[x]`, `𝔽_p[T]` | `(x d/dx)^p = 0 + x·d/dx`; `(d/dx)²(x²) = 2`; `d/dT` kills `T^p` | hold | none |
| 1.1(f) detection | `k[x]`, `P = (x)`, `f = xg`, also `f = x^p` | `f′ = g + xg′ ∈ P ⟹ g ∈ P`; `x^p ∈ P²` | holds; `{0}` fails at `f = x` | none |
| 1.2(b) | `𝔽_p[T,T⁻¹]` | `δ^(p−1)(1+T) = T = (1+T) − 1^p`; `D(Σ c_i^p t^i) = Σ i c_i^p t^(i−1) Dt` | holds; `E∘f = f∘D` needs (PB) on the source only | none |
| 1.2(d) | `E = t⁻¹D` | `E^p = t^(−p)D^p + E^(p−1)(t⁻¹)D = t^(−p)(D − D)`, with `E^(p−1)(t⁻¹) = (−1)^(p−1)(p−1)!·t^(−p) = −t^(−p)` (also `p = 2`) | holds | none |
| 1.2 *Lifting*, one step | kernel with `b² = 0` elementwise, `p = 2`, `B′ = 𝔽_2[T,T⁻¹][x,y]/(x²,y²)` (`xy ≠ 0`) | `(x+b)^p = x^p` in `C/p`; `I ∩ pC = 0` as `p` is regular on `R` | the elementwise hypothesis suffices | none |
| 1.2 Check, two-element basis | `ℤ[T,T⁻¹,X]` | `g(X)` any lift | uniqueness fails, as said | none |
| 1.6 | `r = 0`; `k[T_1^±,T_2^±]`; `t = (T, T²)`, `p = 2` and `p > 2` | `r = 0`: `R` perfect, empty intersection is `R`; `ker δ_1 ∩ ker δ_2 = k[T_1^(±p),T_2^(±p)]`; two expansions of `T²` | holds | none |
| 2.3(a) for `D ≠ 0` | structure `ρ = i[ε]∘edge_D` on `A[ε]` | `s∘Spec(ι∘i) = s∘Spec(ρ)` because `D` fixes `s`, so `x + w` is a point of `Y` for `ρ` and gives `E` with `E∘i = i∘D` | holds | none |
| 2.3(b) scaling | `𝔾_a`, `𝔽_p[T]`, `D = d/dT`, `a = T`, `v = 1` and `v = T`, `p = 2` and odd | `v = 1`: `T = 0 + T`; `v = T`, `p ≥ 3`: `T² = 0 + T²`; `p = 2`: `0 = T² + T²` | holds | none |
| 2.3(d), (e) | `𝔾_a`; `𝔾_m` | `Θ_D v = D^(p−1)v`; `Θ_D v = v^p + D^(p−1)v`, which is 1.1(b)(ii) | hold | none |
| 2.3(f) | `𝔾_a`; `𝔾_m` | `Θ_δ v = v ⟺ πv = 0 ⟺ v ∈ δR`; `⟺ πv = v` | agree with 1.2(b) and 2.4(9) | none |
| 2.4(3) | general | `coord Θ_δ v = (coord_s Jv)^(p) + coord v − (π coord v)^(p)` | `Θ_δ v = v ⟺ C(coord v) = 0` | none |
| 2.4 Check, twisted action | `𝔽_p[T,T⁻¹]`, `μ_p`, `ω = dT/T` | both sides `(T − T^p)e⊗ω`; plain action `(T^p − T^(p²))` against `(T − T^p)` | as said | none |
| 2.7 Check | `R′ = R[x]/(x^p − x + 1)` | étale (derivative `−1`); `π(x^p) − x^p = x − x^p = 1` | holds | none |
| 2.8 computation | `d^(⊗p)∘N`; `𝔾_m`, `v = T` over `𝔽_p[T]`; `𝔾_a` | `p!·d^(⊗p) = 0`; `T^p = Frob_*(T)`; `0 = 0` | holds | C03, C04 |
| 3.5(c) laws against each other | `e = i(w)`, `D^p = D` | (vectors) + 2.3(d) + (restricted power) give `P − D^(p−1)P − P^p = (w^(p)·c − w·coord_s(dV v))^p`, which is `(pc(i w)·c)^p` by (pc on vectors) | the ten laws are consistent | none |
| 3.5 Checks | `X = Y = 0`; `Y = α_p` | `P − D^(p−1)P − P^p = 0` is 1.1(b)(ii); `Tan α_p ≅ R`, `G_B = 𝔾_a` | hold | none |
| GaussManinAndKatzPCurvature §2.5(2) | `p = 2` and odd | `d(δ^(p−2)b) = (b − (πb)^p)dt/t`; `C⁻¹((πb)·t⁻¹dt) = (πb)^p dt/t` | holds; §2.2(1) there is for any `𝔽_p`-scheme | none |
| §2.5(4), local case | `p = 2` | `a² + D a = t⁻²(b² + (πb)²)` for `a = t⁻¹b` | `t^p(a^p + D^(p−1)a) = (πb)^p − b^p` | none |
| §2.5 Check | `𝔽_2[ε]/(ε²)`, `t = 1 + ε` | squares `𝔽_2`; `(0,0)`, `(ε,0)` both give `0` | as said | none |
| ReductiveGroupsPartII §RG2.3.11 | `ℤ/2`, `f = id`; `𝔾_a`, `f = id`; `𝔾_m`, `f = x^p`; `𝔾_aⁿ`, `f = L(x^(p))` | `Φ = 1` misses a point; `Φ = 0`; `X^(p−1) − u` separable; one open orbit on the connected fibre | holds; both hypotheses needed | none |
| AbelianSchemesAndArithmeticModuli §A4.15(b), (d) | bend over `(F_c, V_d)`; `α_p`; `μ_p` over `ℤ` | vector part `φ ↦ φ∘dg`; `Lie = O`; `Lie(μ_p)(R) = {b : pb = 0}` | holds | C01 |

### Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §§0.3 and 1.4 | main | yes: `pPow`, `pPow_smul`; rank-one formula | |
| 1.1 | AbelianDualityAndLifting §1.1 (a), (g) | its design text only | (g) yes; the definition of a commutative group over a base stands in its Conventions | see Questions |
| 1.2 | DerivedDeRhamCohomology §0.23 | main | yes, fields | R01 for rings |
| 1.2 | PCurvature §§2.0 and 2.1 | main | yes (comparison) | |
| 1.2 | SchemeAndStackFoundations §0.29 | main | yes: `isIso_relativeFrobenius` for étale maps | |
| 1.2 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | the package's unit | yes | C02 |
| 1.2 | CrystalsAndSyntomicWindows §1.1 (a), (c), (h) | head of its package | yes: the rings; `δ` on `GW` and at the ends with `ε_∞ = −1` | |
| 1.2 | AbelianDualityAndLiftingPartII §1.1 (b) | its design text only | yes: reductions at `p` | |
| 1.6 | SchemeAndStackFoundations §0.29 | main | yes | |
| 2.3 | PCurvature §§0.2 and 0.3 | main | yes | |
| 2.3 | CrystalsAndSyntomicWindows §2.3 (g); AbelianDualityAndLifting §1.1 (g) | as above | yes: tangent bases; locality of `Tan` | |
| 2.4 | PCurvature §2.3 | main | yes: `exists_unit_horizontal_iff`, local ring, `D^p = 0`, `Dx = 1` | |
| 2.4 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | the package's unit | yes: (3), (4), (5) | C02 |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (§RG2.3.11) | the package's unit | yes: the case `𝔾_aⁿ`, `q = p` | C02 |
| 2.4 | CrystalsAndSyntomicWindows §2.3 (g) | head of its package | yes | |
| 2.8 | ShimuraCompactifications §6.18 | main | yes: flat, finitely presented; `ker F` finite locally free; `V` unique; `𝔾_m`, `𝔾_a` | |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes: over any ring of characteristic `p`, flat affine | |
| 2.8 | AbelianDualityAndLifting §3.5 (a); CrystalsAndSyntomicWindows §2.3 (a), (b) | as above | (a) yes; §2.3 over `Spec k` only | C03 |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes: `E(A)` by `V(ω_{A^∨})`, universal among vector extensions | |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15) | the package's unit | yes | C01, C02 |
| 3.5 | CrystalsAndSyntomicWindows §§2.3, 3.4 | head of its package | yes: clauses (a), (b), (d)–(i); (AS) with totality | |
| 3.5 | AbelianDualityAndLifting §§1.1, 2.4, 3.5, 3.6; AbelianDualityAndLiftingPartII §1.2 | design texts only | headings and clauses (b), (f), (a)–(c), (b), (c), (e), Comparison present | |
| §2.5 (added) | GaussManinAndKatzPCurvature §2.2; PCurvature §§0.3, 1.4 and 2.3 | main | yes | |
| §RG2.3.11 (added) | ReductiveGroupsPartII RG2.3.7 | main | yes: *lang-theorem* (a), with the locator [Milne AG], Prop. 27.54 | |
| §A4.15 (added) | A4.2; Layer A2; SchemeAndStackFoundations §1.15 | main | A4.2 and §1.15 yes; Layer A2 has no biextensions with rows | C01 |

Dependency check:

```text
depcheck: 161 roadmaps, 1042 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 61b28a456ec6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 7 of 7, each against its elaborated type; no binder lost, no `set_option`, no
  sorry'd data, `theorem` throughout, one import, which exists at the pin.
- Targets read: 8 sections (1.1, 1.2, 1.6, 2.3, 2.4, 2.7, 2.8, 3.5) with all their clauses, and the
  three added sections; 31 rows of computed instances above (7 declarations, 24 statements).
- Checks tested: 39 (Conventions 4, 1.1 5, 1.2 5, 1.6 2, 2.3 4, 2.4 5, 2.7 2, 2.8 4, 3.5 4, added
  sections 8); none false, none vacuous.
- Library declarations: 44 cited names found at the pins (Mathlib and Tau Ceti); opened and compared
  with the use made of them: `Derivation.pow_add_iterate_eq_of_unit`,
  `TauCeti.sum_pow_mul_pMonomial_bijective`, `TauCeti.IsStrictlyHenselianLocalRing`,
  `Derivation.exists_unit_horizontal_iff` (through PCurvature §2.3).
- Locators verified: 14 of 14 that can be opened (the other 58 files of OAI26lib are not held). MilneADT: III Theorem 5.6 (p. 268), Lemma 5.8
  (pp. 269–270) with the remark on the action of `O_X` (p. 270), Example 5.9 (p. 270), Proposition
  B.4 (pp. 314–315), Corollary B.5 (p. 315) (MilneADT lines 9663, 9703, 9722, 11279, 11317).
  SGA3-VIIA: 4.2.1 (p. 470), 4.3 (p. 471), 4.3.3 (pp. 472–473), 6.1 (p. 482) (lines 1251, 1280,
  1344, 1873). OAI26TCD: §13.2.1 (p. 64), §13.2.2 (p. 64), Lemma 13.7 (p. 65) (lines 3170, 3197,
  3226). OAI26lib: the class of 2.4 with its ten fields and (Cross) in SY/CartierSpec.lean, clause by
  clause, hypotheses included.
- Sibling citations checked: 25 rows above. Section ids on main: PCurvature §§0.2, 0.3, 1.4, 2.0,
  2.1, 2.3; GaussManinAndKatzPCurvature §§2.2, 2.3 (Layer 2 ends at 2.4, so 2.5 is free; its one
  mention of `§2.5` stands under "From SchemeAndStackFoundations"); DerivedDeRhamCohomology §0.23;
  SchemeAndStackFoundations §§0.29, 1.15; ShimuraCompactifications §6.18;
  FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1; AbelianSchemesAndArithmeticModuli §A4.2
  (Layer A4 ends at A4.14); ReductiveGroupsPartII RG2.3.7 (the layer ends at RG2.3.10);
  KTheoryFiniteLocalFields §3.0 (`dlog : K_n^M(F)/p ≃ ν_F(n)`, the kernel of `1 − C⁻¹`);
  CrystallineCohomology §CR.4.8 (the sequence with `1 − F`, whose level `r = 1` is the one the Scope
  section quotes); ReductiveGroups §7a.2 and Layer 9E;
  AbelianSchemesAndArithmeticModuliPartII §P1.1; GroupSchemesOverABase (its scope excludes the
  restricted Lie algebra of a group scheme, as the README says);
  DivisorClassesOnSurfacesOverFiniteFields §§10.6, 10.7 (board package).
- The three added sections: placed at the end of their layers with the next free ids, in the form of
  the last unit there, with needs lines, no record line, no gap wording; each stated in more
  generality than this roadmap uses. No file outside the package folder changes.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or extraction
  line number in the README, the Lean file or the units.
- Filed text: 5 sections and 3 additions compared (board issue 45402); departures: none. Carried as
  corrected by earlier repairs and checked against their findings: the range of the induction in the
  route of §1(b) (F01 of the third round: at `n = 0` the empty sum is `0` and `D⁰x_0 = x_0`), and
  "`q` a power of `p`" in Addition 3 (F01 of the second round: `q = 1`, `f = id` on `𝔾_a` gives
  `Φ = 0`). Citations followed to present names: Part I §§1, 3, 4 to CrystalsAndSyntomicWindows
  §§1.1, 2.3, 3.4; the resolution statement to DivisorClassesOnSurfacesOverFiniteFields §10.6; the
  biextension addition of AbelianDualityAndLifting to AbelianSchemesAndArithmeticModuli §A2.12 (C01).
  Beyond the filed text and reviewed above: 1.6, 2.7, 2.8, clauses (1), (2) of §2.5, clause (d) of
  §A4.15, and the Checks.

Source independence: 9 passages compared with 4 sources (MilneADT III 5.6, 5.8 with its remark, 5.9; SGA3-VIIA 4.2.1, 4.3.3, 6.1; OAI26TCD §13.2.1; the module docstring of SY/CartierSpec.lean against the Summary and against 2.4), none shared beyond what the mathematics forces (longest common run 4 words); largest share OAI26lib, 59 of 85 locators; contents compared with OAI26lib: only one of its files is held, its folder listing was not read, and the README's sections each gather many files of two folders, so no one-to-one mapping was found; the order 1.1 → 3.5 is forced by the needs lines (2.3 needs 1.1 and 1.2; 2.4 needs 2.3; 3.5 needs 2.3, 2.4, 2.8).

Research link: Section 2.4 is the analogue, for points of a commutative group over a ring with a unit `p`-basis, of the height-one sequence of Milne, Arithmetic Duality Theorems (2006), III Theorem 5.6; the headlines are steps of the formal route to finiteness of Ш and the Birch–Swinnerton-Dyer formula over function fields of the OpenAI collection (2026). Rests on the README's Summary and MilneADT III §5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics and of importance for the Cartier sequence, the pulse and (RV), carried by the OpenAI collection's Lean files, not refereed. Field: arithmetic geometry, mathematics. No cited author is the pull request's author. Nearest book: Milne, BookSurge 2006 (title page read).

## Not verifiable

- AbelianDualityAndLifting and AbelianDualityAndLiftingPartII: only their design texts are in this
  checkout, not their packages; the clause letters this roadmap cites were checked against those.
- AbelianSchemesAndArithmeticModuli §A2.12: on main and in no open roadmap pull request; known only
  from the plan of AbelianDualityAndLifting (C01).
- OAI26lib: 58 of the 59 files named in the Provenance section are not held; their names and the
  statuses "proved in the formal library" stand as filed.
- No Lean was run in this pass; the elaborated types are those recorded for the head.

## Questions for the author

- The Conventions (line 57) give "AbelianDualityAndLifting §1.1(a)" for the definition of a
  commutative group over a base (separated, of finite type, group law on points). In the design text
  of that roadmap, the only one I could read, the definition stands in its Conventions and §1.1(a)
  treats good projective groups and abelian schemes. Does its package keep the definition in §1.1(a)?
- The needs line and Dependencies of 3.5 list 1.2; I found no use of (PB), `π` or `δ` in 3.5 (the
  Cartier law asks only `D^p = D`). Is 1.2 used there?

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries 59 of 85 locators; only SY/CartierSpec.lean is held as text, so
  wording and arrangement were compared with that file alone, not with the other 58 files or the
  folder listing.
- **Licence.** `sources.toml` records MilneADT with `licence_class = "open-repository"` though it was
  fetched from the author's own page; the filed text gives its electronic version as CC BY-NC-ND 2.5.
  The README cites it by locator and reuses nothing.
- **Licence.** OAI26lib and OAI26TCD are Apache-2.0 by the repository's licence file (as filed);
  machine-written, not refereed. The three `Suggested.lean` theorems share no name or statement with
  the class `Cartier` of SY/CartierSpec.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e5b8db33549d60fcf8f3350975d579036bbbf721", "job": "RT-CrystalsAndSyntomicWindowsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
