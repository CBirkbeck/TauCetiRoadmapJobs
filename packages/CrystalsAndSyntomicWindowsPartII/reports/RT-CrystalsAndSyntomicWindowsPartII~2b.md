<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48315#issuecomment-8150093959 -->
Red team round 2 pass b (claude) of e82bdb0

Verdict: accepted

**Source independence:** the README, the Lean file and the three units compared by runs of seven words with 59 source files (56 of OAI26lib, OAI26TCD, MilneADT, SGA3-VIIA), and 6 passages by hand (docstrings of BX/PulseSpec.lean, BX/Note.lean, BX/Tau.lean, SY/CartierSpec.lean; SGA3-VIIA 4.3 and 6.1): none shared beyond Lean binder lists, formulas and titles (longest run of prose 9 words, "a basis over the subring of `p`-th powers"); largest share OAI26lib, 59 of 85 locators; contents compared with OAI26lib: its folder SyntomicCohomology holds some 70 files, of which the five filed sections gather 27 with files of four other folders, so no one-to-one mapping; the order 1.1 → 3.5 is forced by the needs lines (2.3 needs 1.1 and 1.2; 2.4 needs 2.3; 3.5 needs 2.3, 2.4, 2.8).

**Research link:** Section 2.4 is the analogue, for points of a commutative group over a ring with a unit `p`-basis, of the height-one sequence of Milne, Arithmetic Duality Theorems (2006), III Theorem 5.6; the headlines are steps of the formal route to finiteness of Ш and the Birch–Swinnerton-Dyer formula over function fields of the OpenAI collection (2026). Rests on the README's Summary and MilneADT III §5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics and of importance for the Cartier sequence, the pulse and (RV), carried by the OpenAI collection's Lean files, not refereed. Field: arithmetic geometry, mathematics. No cited author is the pull request's author. Nearest book: Milne, BookSurge 2006 (title page read).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and three format notes, none blocking. The two findings
of the first round are repaired at this head and no repair introduced an error. This round had what
the first lacked: all 56 files of the formal library that the Provenance section names are now
readable, and so are the packages of the three family suppliers. Every statement of 1.1–3.5 was
compared with the library's declarations, hypotheses included, and every cited clause of the family
with its supplier; all agree. No stated result, Check or route sentence was found false.

## Earlier findings at this head

- **First round, pass a, F01 (P2): the unit §A4.15 rested on "the biextensions of Layer A2".**
  Repaired. The unit now opens "let `B` be a biextension of `(X, Y)` by `𝔾_m` (A2.12) … by A2.12 (2),
  the Baer sum of the rows at `x` and `x′` is the row at `x + x′`, through the first partial law", and
  its needs line reads "A4.2, A2.12; SchemeAndStackFoundations §1.15". The README says "§A2.12, the
  section that AbelianDualityAndLifting adds at the end of that roadmap's Layer A2" (Conventions,
  Scope, contract) and the needs line and Dependencies of 3.5 list it. Witness: the package of
  AbelianDualityAndLifting, now on the board's main branch, has the unit "A2.12 Biextensions by the
  multiplicative group"; its clause (2) states the three facts used (rows under a morphism of
  biextensions, the Baer sum of the rows at `x` and `x′`, the split row at `0`).
- **First round, pass b, F01 (P2): the `p`-basis of a ring and its coefficient maps stated as this
  roadmap's own.** Repaired. 1.2(a) reads "This is the `p`-basis of a ring of DerivedDeRhamCohomology
  §0.27 (*p-bases of local rings and regularity over a perfect field* …) for the one-element family
  `{t}`, and is cited from there", the laws of `coeff` are "the laws of the Cartier coefficients stated
  in DerivedDeRhamCohomology §0.27, cited from there", and 1.6 opens the same way. Witness: at the head
  of the open pull request that adds ResolutionInPositiveCharacteristicPartV, that section defines the
  `p`-basis by bijectivity of `(c_e) ↦ Σ c_e^p·x^e` and gives Cartier coefficients "additive" with
  `c_e(a^p·r) = a·c_e(r)`; at the head of the one that adds ResolutionInPositiveCharacteristicPartII,
  *p-bases of rings* has (a) reducedness and localisation and (b) derivations prescribed freely, as the
  README says. One clause of that second section was not picked up (C02 below).
- **Pass a, C01 (2.8, the base with `p = 0`).** Repaired: "apply the identity to `A ⊗ k/p` over
  `Spec k/p`, through which every `s` factors since `p = 0` in `R`". Recomputed for `𝔾_m` over `ℤ`:
  `J = dV = id`, the `J` of 2.4 (6)–(10).
- **Pass a, C02 (module docstring).** Repaired: "These clauses also follow from the two sections the
  roadmap adds to its suppliers: (5) from the case `𝔾_aⁿ` … and (6)–(10) from clauses (1), (3), (4) and
  (5) of the logarithmic sequence of units".
- **Pass b, C01.** Same as pass a, F01: repaired.
- **Pass b, C02 (ids on the needs lines).** Repaired in the form that passes today: "
  GaussManinAndKatzPCurvature Layer 2 (its section 2.5 on …, which this roadmap adds at the end of that
  layer)". See N01.
- **Pass b, C03 (2.8 over a general base).** Repaired: "both are taken for the base change `Y_R` of `Y`
  along `s`, a smooth commutative group over `Spec R`, with `k = R`". I read §2.3(a), (b) of the
  package of CrystalsAndSyntomicWindows: they are stated over `Spec k` with `p = 0` in `R`, so the
  reading applies.
- **Pass b, C04 ("equivalently").** Repaired: "and also `w^[p] = dV(Frob_* w)`", first bullet "*The
  first form from the second.*".
- **Pass b, N01 (bare family ids).** Repaired: "(its §2.3(a))", "Its §1.1(a), (b), (f), (g)".

No repair introduced a new error: the sentences added by the repairs were each checked against the
section they cite (table of citations below).

## C01 — The definition of a commutative group over a base is cited as AbelianDualityAndLifting §1.1(a), where that roadmap proves three statements about abelian schemes; the definition stands in its Conventions

A reader who opens the cited clause to learn what `G(s)` and a Cartesian arrow are finds "(a) *Groups
over a base.* Prove (a1) and (a3); (a2) is cited", three comparisons of good projective groups with
abelian varieties and abelian schemes, and no definition. In the package of AbelianDualityAndLifting
the definition is the bullet "Groups over a base" of its Conventions: a commutative group object of
`Over S` whose structure morphism is separated and of finite type, with sections over an `S`-scheme and
Cartesian arrows; abelian schemes are the next bullet. The first round could only ask this as a
question, that package not being readable then. Three places say §1.1(a): the Conventions here
("A commutative group over a scheme `S` is one of AbelianDualityAndLifting §1.1(a)", line 57), the
Scope bullet ("commutative groups over a base, abelian schemes and Cartesian arrows (§1.1(a))") and the
contract ("Its §1.1(a) … (groups over a base …)"). The two descriptions agree (a group law on the
points over every ring point, natural in ring maps, is a group object of `Over S`), so nothing stated
is false.

Write "the Conventions of AbelianDualityAndLifting (groups over a base, Cartesian arrows, abelian
schemes), with its §1.1(a) for the comparison with abelian varieties" in those three places.

## C02 — The step of the route of *Lifting* (1.2) that produces the ring section of `C/p → k` is clause (d) of the section *p-bases of rings* of DerivedDeRhamCohomology, which the README cites for its clauses (a) and (b) only

The repair of the first round cites that section for reducedness, localisation and derivations, and
argues the lifting step in place: "`C/p → k` is onto and the `p`-th power of every element of its
kernel is `0`, so by the `p`-basis of `k` it has exactly one ring section with a prescribed value at
`r(t)`: `Σ c_i^p·r(t)^i` goes to `Σ x_i^p·u^i`" (lines 338–340). At the head of the open pull request
that adds ResolutionInPositiveCharacteristicPartII, clause (d) (*Lifting*) of that section states: for
a surjection `σ : S → T` with `p = 0` in `S` whose kernel `I` has `a^p = 0` for every `a ∈ I`, a ring
map `f : R → T` from a ring with a `p`-basis `x` and lifts `y_i` of the `f(x_i)`, there is exactly one
ring map `g : R → S` with `σ∘g = f` and `g(x_i) = y_i`. With `R = T = k`, `S = C/p`, `f = id` and the
family `{r(t)}` this is the step, word for word. The statement of *Lifting* itself (a ring in which `p`
is regular, a `p`-adically complete target) is not in that section, which asks `p = 0` in `S`; it stays
this roadmap's.

Add "(clause (d) of the section *p-bases of rings* of DerivedDeRhamCohomology Layer 0, for `σ : C/p → k`
and the family `{r(t)}`)" after "a prescribed value at `r(t)`", and "(d)" to the clauses that the
Dependencies of Layer 1, the Scope bullet and the contract name for that section.

## C03 — The route of 2.3(f) uses two facts in words that the pinned libraries have by name

"smoothness descending along the faithfully flat `R^p → R`" and "`ker E` has a point over its residue
field, so there is a retraction `ker E → R^p`" (lines 532–534) are named nowhere, and the needs line
of 2.3 lists only `TauCeti.IsStrictlyHenselianLocalRing` for this clause; an implementer has to find
them. Both are at the pins: Mathlib's `Algebra.Smooth.of_smooth_tensorProduct_of_faithfullyFlat`
(`Mathlib/RingTheory/Etale/Descent.lean`: `S` is smooth over `R` if `T ⊗ S` is smooth over a faithfully
flat `T`), and Tau Ceti's `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`
(`TauCeti/RingTheory/Henselian/SmoothSection.lean`: over a henselian local ring every algebra map from
a smooth algebra to the residue field lifts). Name them in the route and add them to the needs line of
2.3 and to the lists "From Mathlib" and "From Tau Ceti".

## N01 — For the port: the needs lines that carry ids inside the layer form

The lines "GaussManinAndKatzPCurvature Layer 2 (its section 2.5 …)", "ReductiveGroupsPartII Layer RG2.3
(its section RG2.3.11 …)", "AbelianSchemesAndArithmeticModuli Layer A4 (its section A4.15 …)", "Layer A2
(its section A2.12 …)" and "DerivedDeRhamCohomology Layer 0 (its section 0.27 …)" can take the signed
form (`GaussManinAndKatzPCurvature §2.5`) once the sections are on main. Four open pull requests each
add a different section numbered 0.27 to DerivedDeRhamCohomology Layer 0 (the two cited here, one on
intersections of `p`-independent families and one on `p`-bases of fields); the second to merge
renumbers, and the README's citations, which carry the titles, follow the titles.

## N02 — A locator for the computation of 2.8

The bullet *The computation* of 2.8 describes the `p`-th power as `d^(⊗p) ∘ Δ^p` and cites SGA 3,
Exposé VII_A, 6.1 for the induction. The same exposé, 6.2–6.3 (pp. 483–485), describes the symbolic
`p`-th power of a tangent vector through the symmetric product of `p` copies of the dual-number
scheme, the construction that 4.3 uses for Verschiebung; it would be the nearest locator for this
step. I found no statement of the identity `v^[p] = Frob_*(dV v)` itself in that exposé (4.3 and
6.2–6.3 give its two halves), so the route stays the support.

## N03 — The needs line of 3.5 lists §1.2, which 3.5 does not use

3.5 uses no unit `p`-basis, `π` or `δ` (its law (Cartier) asks only `D^p = D`), and none of the
library's files for 3.5 uses the structure of 1.2. The extra edge creates no cycle; it can be dropped
from the needs line and the Dependencies of Layer 3.

## Tables of the pass

### Declarations of `Suggested.lean` (7, each against its elaborated type)

| declaration | context (own binders) | README | instances computed | result |
|---|---|---|---|---|
| `HasUnitPBasis p t` | `p : ℕ`, `R` commutative ring, `t : R` | 1.2(a), (PB) | `𝔽_p[T, T⁻¹]`, `t = T`: bijective; zero ring: both sides one point, holds; `𝔽_p`, `t = 1`: `(1, 0, …)` and `(0, 1, 0, …)` both give `1`, fails | as README; the library's `PB` has the same three fields (unit, char, basis of the one-element family) |
| `HasUnitPBasis.coeff` | `h` explicit | inverse of the bijection | `coeff(T^p·T) = (0, T, 0, …) = T·coeff(T)` | definition with a body |
| `HasUnitPBasis.pi` | `[Fact p.Prime]` for the index `0` | `π x = c_0` | `π(T^p) = T`, `π(T) = 0` (`p ≥ 2`), `π(1) = 1` | definition |
| `HasUnitPBasis.euler` | `h` explicit | `Σ i·c_i^p t^i` | `δ(T^j) = j·T^j`, `δ(T^p) = 0` | a function, as the docstring says |
| `cartier_surjective` | `[Fact p.Prime]`, `[IsStrictlyHenselianLocalRing R]`, `h`, `[Fintype I]`, `L` linear | 2.4(5) in coordinates | `I` empty: one point; `L = 0`: `π(y^p) = y`; general `L`: the system `x − L(x^(p)) = y` has Jacobian `1`, a solution over the separably closed residue field (the map is an étale endomorphism of the connected `𝔾_aⁿ`), which lifts; then `π(x^(p)) − L(x^(p)) = y` | holds; the library's `Syn.Cartier.surjective` has the same hypotheses |
| `cartier_units_complex` | `[Fact p.Prime]`, `h`; no local hypothesis | 2.4(6)–(8) | `𝔽_2[T, T⁻¹]`: `a = T^n`, `a⁻¹δa = n mod 2`, zero exactly for squares, `π(n) = n`; zero ring: trivial | holds |
| `cartier_units_exact` | `[Fact p.Prime]`, `[IsStrictlyHenselianLocalRing R]`, `h` | 2.4(9), (10) | `x^p − x = −c` has a root, `b = x^p`, `πb − b = c`; control `𝔽_p[T, T⁻¹]` (not local): `(πb − b)_0 = 0` | holds |

No binder is lost. Headlines: the Cartier sequence of a group (2.4(1)–(4), 2.7), the identity of 2.8
with (RV), and the pulse (3.5(d)) are named in the module docstring as not statable, each with its
missing carrier; at the pins I found no Verschiebung of a group scheme (only Witt vectors, elliptic
curves, formal groups, display frames, Dieudonné complexes) and no biextension. Padding: none of the
three theorems follows from one library lemma.

### Statements against the formal library (new in this round)

| statement | library declaration read | hypotheses on each side | result |
|---|---|---|---|
| 1.1(a) | `iterate_prime_mul`, `frobIter_map`, `frobIter_smul` (SY/DerPower.lean) | `p = 0` in `R`; `E∘φ = φ∘D`; `Dc = 0` | same |
| 1.1(b) | `iterate_prime_chain`, `iterate_prime_scale`, `iterate_prime_unit` (SY/DerScale.lean) | library: `x : ℕ → R` with `D x_i = a x_(i+1)` for all `i`; README: `i < p`, by its own route | as the README says |
| 1.1(d), (e) | `Fixed.pt`, `Fixed.map`, `Fixed.smul`, `fixed_sp`, `fixed_iff_eval`, `Fixed.frobIter`; `dlogD`, `dlogD_eq_zero_iff`, `dlogD_map`, `dlogD_smul`, `dlogD_add` | `dlogD_add` asks `D`, `E`, `D + E` fixed, as the README does | same |
| 1.1(f) | `DetectsLinearTerms`, `detectsLinearTerms_localization_iff`, `detectsLinearTerms_atPrime_iff` | any ideal `Q` of the localisation; `Q = S`: both sides false (no `s ∉ P`) | same |
| 1.2(a), (b) | `PB`, `coeff`, `coeff_pow_mul`, `coeff_map`, `π_pow_mul`, `π_pow`, `exists_δ`, `eq_δ`, `commute`, `δ_iterate_p`, `δ_eq_zero_iff`, `π_δ`, `δ_iterate` | `commute` asks (PB) of the source only | same |
| 1.2(c)–(f) | `pushout_iff`, `faithfullyFlat`, `fpqc_fro`, `euler_basis`, `localization`, `etale`, `tower`, `stalk`, `fro_map_injective`, `fixed_desc`, `fixed_of_fro` | `euler_basis`: unit `t`, `Dt = t`, `D^[p] = D` | same |
| 1.2 named paragraphs | `pbLaurent`, `pbSeries`, `coeff_π_series`, `lift_step`, `lift_adic`, `cast_dvd`, `adicComplete`, `Reduction.dual` | `lift_step`: kernel elementwise `b² = 0` and `pb = 0`; `p` regular on `R` | same |
| 2.3(a)–(f) | `integrate_nil`, `local_integrate`, `pAction`, `pAction_dlogD`, `pAction_scaling`, `rpower`, `rpower_smul`, `pAction_formula`, `dlogD_formula`, `gmTan_dlogD`, `gmTan_rpower`, `integrate` (SY/PBIntegrate.lean) | `integrate`: strictly henselian, (PB), `G` smooth, `Θ_δ v = v` | same |
| 2.4 | the class `Cartier` with its ten fields, `Cross`, `dlog`, `C`, `dlog₁`, `C₁`, `lang` | (4): strictly henselian and smooth; (5): no relation between `s`, `s′`, no (Cross) | same |
| 3.5(a) | `InkNote` (`move`, `add`), `LieNote` (`vec`), `exists_note`, `exists_lieNote` | locally Noetherian `Spec k`; (ii) takes (Dual) | same; the library's universal vector extension asks `X` to be an abelian scheme, as AbelianDualityAndLiftingPartII §1.2(c) defines it |
| 3.5(b), (c) | `tau`, the structure `Pulse` with its basis and ten laws | law by law: move, left, right, ink, zero_fro, vec, zero_vtil, cartier (local rings), pc_vec, rpower (all rings) | same |
| 3.5(d), (e) | `PulseTheory`, `pulseTheory`, `RestrictedV` and its instance | principal ideal domain, dual pair, `p = 0` in `k`; classes (Dual), (Rig), (FV), (AS); (Dual), (Rig), (UV), (Pulse) | same |

### Statements recomputed (adversarial pass)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b), `p = 2`, `3` | general | `D²x_0 = Da·x_1 + a²x_2`; `D³x_0 = D²a·x_1 + 3a·Da·x_2 + a³x_3` | holds | none |
| 1.1(f), both directions | `Q` proper, `Q = S` | `D_i a = D_i(y)·b + y·D_i(b)`; `m·a ∉ Q ∩ R` since `m` is a unit of `S` | holds | none |
| 1.2(b) | `𝔽_p[T, T⁻¹]` | `Σ i·c_i^p t^i = Σ (i·c_i)^p t^i`, so `δx = 0` iff `c_i = 0` for `i ≠ 0` | holds | none |
| 1.2 *Lifting*, one step | `C → R` with kernel `I` | `I ∩ pC = 0` (`p` regular on `R`, `pI = 0`); `(x + n)^p = x^p` in `C/p`; the section is multiplicative: `(xyu)^p u^(i+j−p)` | holds | C02 |
| 1.6 | `r = 0`; `(T, T²)`, `p = 2` | `R` perfect; `T² = T^2·1 = 1^2·t_2` | holds | none |
| 2.3(b) scaling | `𝔾_a` | `(aD)^(p−1)(av) = a^p D^(p−1)v + (aD)^(p−1)(a)·v`, Hochschild at `y` with `Dy = v` | holds | none |
| 2.3(d) | a non-unit `a` of a local ring | `a = (a − 1) + 1`, both sides additive in `a` | holds | none |
| 2.4(2), (3), (5) | general | `s″ = s` from `Frob∘s″ = Frob∘s`; `Θ_δ v = v ⟺ (coord_s Jv)^(p) = (π coord v)^(p)`; `C(x^(p)) = x − L(x^(p))` | holds | none |
| 2.4 Checks | `𝔾_a`, `J = 0`; `𝔾_m`, `J = 0` | `ker π = δR` by `Σ_(i≠0) i⁻¹c_i^p t^i`; `C(dlog_1 T) = π(1) = 1` | hold | none |
| 2.7 | `R′ = R[x]/(x^p − x + 1)` | derivative `−1`; `π(x^p) − x^p = x − x^p = 1` | holds | none |
| 2.8 | `𝔾_m`, `v = T`; `𝔾_a`; indices | `T^p = Frob_*(T)`; `0 = 0`; `v ∈ Tan_t`, `dV v ∈ Tan_s`, `Frob_* : Tan_s → Tan_t`; `d^(⊗p)∘N = p!·d^(⊗p) = 0`; `ε_H ∘ δ_w^p = d^(*p)` | holds | N02 |
| 3.5(c), Checks | `X = Y = 0`; `Y = α_p` | `P − D^(p−1)P − P^p = 0` is 1.1(b)(ii) with `D^p = D`; `Tan α_p ≅ R`, `G_B = V(ω_Y) = 𝔾_a` | hold | none |
| §2.5 (added) (2), (4), (5) | `p = 2` and odd | `d(δ^(p−2)b) = (b − (πb)^p)·dt/t`; `C⁻¹((πb)·dt/t) = (πb)^p·dt/t`; `πb − b = x − x^p` | hold | none |
| §RG2.3.11 (added) | square-zero thickening; `ℤ/2`; `𝔾_m`, `f = x^p` | `x̃ = y·f(x′)` reduces to `ȳ·f(x) = x` and `Φ(x̃) = y`, unique; `Φ = 1` misses a point; `X^(p−1) − u` separable | holds | none |
| §A4.15 (added) (b), (d) | `g = V_d`; `α_p`; `μ_p` over `ℤ` | splitting `(σ∘dg, id)` of the pulled-back row, vector part `φ ↦ φ∘dg`; `Lie = O`; `Lie(μ_p)(R) = {b : pb = 0}` | holds | none |

### Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §§0.3 and 1.4 | main | yes | |
| 1.1 | AbelianDualityAndLifting §1.1 (a), (g) | its package, on the board's main | (g) yes: `Tan(G, s)`, module structure, locality; the definition of a group over a base is in its Conventions | C01 |
| 1.2 | DerivedDeRhamCohomology §0.23 | main | yes: `p`-bases of fields | |
| 1.2 | DerivedDeRhamCohomology Layer 0, section 0.27 (*p-bases of local rings and regularity over a perfect field*) | head of the open pull request that adds ResolutionInPositiveCharacteristicPartV | yes: definition, Cartier coefficients and their two laws | N01 |
| 1.2 | DerivedDeRhamCohomology Layer 0, section *p-bases of rings* | head of the open pull request that adds ResolutionInPositiveCharacteristicPartII | yes: (a), (b); its (d) is also used and not named | C02 |
| 1.2 | PCurvature §§2.0 and 2.1 | main | yes (comparison) | |
| 1.2 | SchemeAndStackFoundations §0.29 | main | yes | |
| 1.2 | GaussManinAndKatzPCurvature Layer 2, section 2.5 | unit of this package | yes: clause (1) | N01 |
| 1.2 | CrystalsAndSyntomicWindows §1.1 (a), (c), (h) | head of its package | yes: the geometric rings, `GW`, the completed ring and its ends | |
| 1.2 | AbelianDualityAndLiftingPartII §1.1 (b) | head of its package | yes: reductions at `p` | |
| 1.6 | SchemeAndStackFoundations §0.29; DerivedDeRhamCohomology Layer 0 (both sections) | as above | yes | |
| 2.3 | PCurvature §§0.2 and 0.3 | main | yes | |
| 2.3 | CrystalsAndSyntomicWindows §2.3 (g); AbelianDualityAndLifting §1.1 (g) | as above | yes: tangent bases natural in `R` | |
| 2.4 | PCurvature §2.3 | main | yes | |
| 2.4 | GaussManinAndKatzPCurvature Layer 2, section 2.5 | unit of this package | yes: (3), (4), (5) | N01 |
| 2.4 | ReductiveGroupsPartII Layer RG2.3, section RG2.3.11 | unit of this package | yes: the case `𝔾_aⁿ`, `q = p` | N01 |
| 2.4 | CrystalsAndSyntomicWindows §2.3 (g) | head of its package | yes | |
| 2.8 | ShimuraCompactifications §6.18 | main | yes: flat, finitely presented; for smooth `G`, `ker F` finite locally free and `V` unique; `𝔾_m`, `𝔾_a`; ordinary and supersingular Checks | |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | |
| 2.8 | AbelianDualityAndLifting §3.5 (a); CrystalsAndSyntomicWindows §2.3 (a), (b) | as above | yes: `V_c` unique with `V∘F = [p]` for smooth `G`; `V` on fibres with these components | |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A2, section A2.12 | unit of the package of AbelianDualityAndLifting | yes: biextensions, rows, clause (2) | N01 |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A4, section A4.15 | unit of this package | yes: (a)–(d) | N01 |
| 3.5 | CrystalsAndSyntomicWindows §2.3 (a), (b), (d)–(i); §3.4 | head of its package | yes: `pc(i v) = v^(p) − Mv`, totality, `pc∘ṽ = 0`, the class with its four clauses | |
| 3.5 | AbelianDualityAndLifting §1.1 (b), (f); §2.4; §3.5 (a), (b); §3.6 (a), (c) | its package | yes: dual pairs; faithfulness of a representing class; (Dual); adjunction; frames; classes and bends given (Rig) | |
| 3.5 | AbelianDualityAndLiftingPartII §1.2 (b), (c), (e) and its Comparison | head of its package | yes: a universal vector extension is of an abelian scheme, of rank its relative dimension, with `E` smooth | |
| §2.5 (added) | §2.2; PCurvature §§0.3, 1.4 and 2.3 | main | yes | |
| §RG2.3.11 (added) | RG2.3.7 | main | yes: *lang-theorem*; the locator [Milne AG], Prop. 27.54, v2.00 p. 487 is the supplier's own | |
| §A4.15 (added) | A4.2; A2.12; SchemeAndStackFoundations §1.15 | main; the unit of AbelianDualityAndLifting; main | yes | applied after A2.12 |

Dependency check:

```text
depcheck: 157 roadmaps, 1033 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 7 of 7, against their elaborated types; one import, which exists at the pin; no
  `set_option`, no sorry'd data, `theorem` throughout.
- Targets read: 8 sections (1.1, 1.2, 1.6, 2.3, 2.4, 2.7, 2.8, 3.5) with all clauses, and the three
  added sections; 12 rows against the library and 15 rows of recomputed instances above.
- Checks tested: 39 (Conventions 4, 1.1 5, 1.2 5, 1.6 2, 2.3 4, 2.4 5, 2.7 2, 2.8 4, 3.5 4, added
  sections 8); none false, none vacuous.
- Library declarations: the 48 library names in code font found at the pins with their namespaces; opened and
  compared: `TauCeti.sum_pow_mul_pMonomial_bijective` (integrally closed domain, dual derivations, the
  coordinates generating the fraction field over its `p`-th powers),
  `TauCeti.StrictHenselization.isStrictlyHenselianLocalRing_algebra_of_residueField`,
  `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
  `CommRingCat.preservesFilteredColimits_coyoneda`,
  `AlgebraicGeometry.isRegularEpi_of_flat_of_surjective_of_isAffine`, the four declarations on
  left-invariant derivations.
- Locators verified: the 56 files of OAI26lib named in the Provenance section exist at the commit, and
  each of the 34 declaration and class names it gives is in the file named (SY/DerPower.lean through
  BX/RestrictedProof.lean and the three closed terms of FF/Assembly/BirchSwinnertonDyer.lean,
  `Syn.Cartier.functionBSD` taking no class argument); no `sorry` in those files. SGA3-VIIA
  4.3 (p. 471), 4.3.3 (pp. 472–473), 6.1 (p. 482) reread; the locators of MilneADT and OAI26TCD were
  verified in the first round and are unchanged.
- Sibling citations checked: 29 rows above. Ownership: searched the 159 open heads and main by object
  (restricted `p`-power, `p`-Lie algebra of a group scheme, differential of Verschiebung, unit
  `p`-basis, Euler derivation, Cartier sequence, Lang over henselian rings, vector extension of a
  biextension); no second owner. FiniteFlatGroupsAndIntegralPadicHodgeTheory names the Hasse–Witt map
  as the differential of Verschiebung without the `p`-power; PolynomialsInWittCoordinatesPartII treats
  `p`-th powers of invariant derivations of Witt groups only.
- The three added sections: ids A4.15, RG2.3.11 and 2.5 are the next free ids of their layers on main
  (A4.14, RG2.3.10 and 2.4 are the last units); no record line, no gap wording; no file outside the
  package folder changes.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or extraction line
  number in the README, the Lean file or the units.
- Filed text: 5 sections and 3 additions compared (board issue 45402); departures: none. Rows
  `corrected` by earlier repairs (the range of the induction in §1(b); "`q = p^r` with `r ≥ 1`" in
  Addition 3) are carried as corrected.

Source independence: the README, the Lean file and the three units compared by runs of seven words with 59 source files (56 of OAI26lib, OAI26TCD, MilneADT, SGA3-VIIA), and 6 passages by hand (docstrings of BX/PulseSpec.lean, BX/Note.lean, BX/Tau.lean, SY/CartierSpec.lean; SGA3-VIIA 4.3 and 6.1): none shared beyond Lean binder lists, formulas and titles (longest run of prose 9 words, "a basis over the subring of `p`-th powers"); largest share OAI26lib, 59 of 85 locators; contents compared with OAI26lib: its folder SyntomicCohomology holds some 70 files, of which the five filed sections gather 27 with files of four other folders, so no one-to-one mapping; the order 1.1 → 3.5 is forced by the needs lines (2.3 needs 1.1 and 1.2; 2.4 needs 2.3; 3.5 needs 2.3, 2.4, 2.8).

Research link: Section 2.4 is the analogue, for points of a commutative group over a ring with a unit `p`-basis, of the height-one sequence of Milne, Arithmetic Duality Theorems (2006), III Theorem 5.6; the headlines are steps of the formal route to finiteness of Ш and the Birch–Swinnerton-Dyer formula over function fields of the OpenAI collection (2026). Rests on the README's Summary and MilneADT III §5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics and of importance for the Cartier sequence, the pulse and (RV), carried by the OpenAI collection's Lean files, not refereed. Field: arithmetic geometry, mathematics. No cited author is the pull request's author. Nearest book: Milne, BookSurge 2006 (title page read).

## Not verifiable

- No Lean was run in this pass; the elaborated types are those recorded for this head.
- The proofs inside the library's files were not followed step by step: the statements, their
  hypotheses and the instance arguments were read, and the routes of 2.3(a), (f) and of 3.5(a), (d)
  (steps 5–8) were compared with the lemma statements of the files named (`tau_vc`, `test_power`,
  `lift_division`, `cartier`, `power`), not with their proof terms.
- The two sections of DerivedDeRhamCohomology and §A2.12 of AbelianSchemesAndArithmeticModuli exist
  only at open heads and in a board package; their ids may move before they reach main (N01).

## Questions for the author

- None.

## Source issues

- none

## For the human reviewers

- **Licence.** `HasUnitPBasis` and the three theorems of `Suggested.lean` state what the structure `PB` and the fields `surjective`, `injective₁` … `surjective₁` of the class `Cartier` state in github.com/openai/math, lean/OAI/…/SyntomicCohomology (Apache-2.0); names, binders and form differ.
- **Licence.** `sources.toml` records MilneADT with `licence_class = "open-repository"` though it was fetched from the author's own page; the README cites it by locator and reuses nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e82bdb09e8fce82b4e7e7bf3b3922dcb3aa7bc25", "job": "RT-CrystalsAndSyntomicWindowsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
