# Review of EllipticCurves (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 309 changed lines since `05dde72`. Checked: the 26 new sections of Layers 3, 4.5a, 4.5b and 8 with their *Needs:* paragraphs, the three *In Tau Ceti:* lines and the removal of the three statements they realise from `Suggested.lean`, the new citations of ModularCurvesPartII and EllipticCurvePeriodsAndModularParametrizations, and the description. The Tate uniformisation, the classical Nagell–Lutz bound and the equality of `L`-functions of isogenous curves are proved at the pin under the names the README now gives, and Cassels' theorem, the one statement left in `Suggested.lean`, is not. No finding and no small correction; three format notes on untouched text are carried over, none blocking. The questions for the human reviewers are carried over.

## N01 — Untouched text: `README.md`, the heading of §1.3 (line 381)

The heading still ends "and the degree form", while the quadratic form is §1.12. "The standard isogenies, the hom-group, and the degree" would read more truly. An offer; the id stays.

## N02 — Untouched text: `README.md`, §1.12 (line 695)

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q` (its Examples say so). Writing `a_3` would remove the clash.

## N03 — Untouched text: `README.md`, Exact supplier contracts

§7.1's *Needs:* line cites ProfiniteCohomology Layers 2, 3, 4 and 10, but the contracts have `### From` subsections only for Mathlib, Tau Ceti and AlgebraicCurves. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list.

## Previous findings

The previous review read `279a23c` and had no finding (no R item). Its other remarks:

- C01 (complex uniformisation has an owner on `main`): repaired. Scope and ownership now reads "and ModularCurvesPartII §1.2 states it"; §7.2 names ModularCurvesPartII §1.2 and EllipticCurvePeriodsAndModularParametrizations §§2.5 and 3.6; the Mathlib contract names ModularCurvesPartII §§1.1 and 1.2. All four sections are on `main` and state what is said of them.
- C02 (the mass identity of §3.6 (iii) has a second owner): not repaired: deferred (D01).
- C03 (the pin proves three of the four statements called open): repaired. §4.6, Layer 6 and §7.2 name the declarations on *In Tau Ceti:* lines, "Already in Tau Ceti" lists them, the summary, Scope and ownership and From Tau Ceti say "The one headline theorem the pinned Tau Ceti does not prove is Cassels' theorem", and `Suggested.lean` keeps only `bsdQuotient_eq_of_isogeny`. Every item keeps its statement.
- N01, N02, N03: not repaired, untouched. N01, N02, N03 again.

## Deferred findings

- D01 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.6 Tate uniformisation, *In Tau Ceti:* `tateUniformization_bijective`, `tateUniformization_mul` | binders at the pin against the README's "complete, non-archimedean, `q` a unit, `|q| < 1`" | pin: `[NormedField K] [CompleteSpace K] [IsUltrametricDist K]`, `q : Kˣ`, `‖q‖ < 1`; `q = 0` excluded by the unit type; no discreteness, no characteristic hypothesis | realises the item | none |
| Layer 6 classical Nagell–Lutz, *In Tau Ceti:* `lutz_nagell_sharp` | `y² = x³ + 1`, `(2, 3)`; `y² = x³ + 4`, `(0, 2)`; singular `A = B = 0` | `4A³ + 27B² = 27`, `9 ∣ 27`; `= 432`, `4 ∣ 432`; `= 0`, divisibility automatic; pin conclusion `y₀ = 0 ∨ y₀² ∣ 4A³ + 27B²` | realises the item | none |
| §7.2 equal `L`-functions, *In Tau Ceti:* `Isogeny.localEulerFactor_eq_of_localField`, `Isogeny.LFunction_eq` | hypotheses at the pin; 11.a2 and 11.a3 at `p = 2` and `p = 11` | local form: any nonarchimedean local field, no reduction hypothesis ("every reduction type" holds); both curves: 5 points mod 2, `a₂ = −2`; split multiplicative at 11 | realises the item | none |
| `bsdQuotient_eq_of_isogeny` (§7.2, `Suggested.lean` line 38) | 11.a2, 11.a3; pin searched for a proof | `5/25 · 1.2692093 = 0.25384`; `1/25 · 6.3460465 = 0.25384`; pin has only `bsdQuotient_eq_of_degree_eq_one` and a form conditional on a Selmer ratio and equal image orders | true on the instance; open at the pin | none |
| §3.2 Checks (moved text) | `y² + y = x³ + x + 1` and `y² + y = x³ + x` over `𝔽₂` | `x = 0, 1`: `y² + y = 1`, no root, 1 point, trace 2; `y² + y = 0`, two roots each, 5 points, trace −2 | hold | none |
| §3.6 (iii) and its changed *Needs:* line | `p = 5, 7, 13, 47` | `12·0 + 4 = 4`; `12·0 + 6 = 6`; `12·1 = 12`; `12·3 + 4 + 6 = 46`; dichotomy and trace criterion are in §3.3, Frobenius identities and trace sequence in §3.5 | holds; the line names the right sections | none |
| §3.5 Check, trace sequence | `y² = x³ − x` over `𝔽₃`, `n = 2` | `t₂ = 0·0 − 3·2 = −6`; `9 + 1 + 6 = 16` | holds | none |
| §4.5a.5 sharp predicate (moved after §4.5a.4) | `[0, 0, 8, −16, 0]` = 37.a1 scaled by `aᵢ ↦ 2ⁱaᵢ` | `Δ = 37·2¹²`, `v₂(Δ) − v₂(Δ_min) = 12`, exponent 1; the exponent is defined in §4.5a.4, now before it | holds; order is now dependency order | none |
| §8.2 Checks | `(−16, 16)`, `(−1, 1/4)`, `(−1, 0)` | `max(4·4096, 27·256) = 16384`; `max(4, 27/16) = 4 = 16384/2¹²`; `−16·(−4) = 64` | hold | none |
| Summary, "Tau Ceti already proves the first three theorems" | the four theorems in order | Hasse (`frobeniusTrace_sq_le_four_mul_card`), Mordell–Weil with Selmer finiteness (`fg_point_of_numberField`, `finite_selmerGroup`), Tate (above): at the pin; Cassels: not | agrees | none |
| Description, "EllipticCurves: 3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7" and its paragraph on `Suggested.lean` | headings and declarations at the head | 6, 7, 6, 7 `####` sections; 3 declarations removed, 1 kept; the three *In Tau Ceti:* places are §4.6, Layer 6, §7.2 | agrees | none |
| The record | layers and items of the README at `05dde72` against the head | 12 layer ids kept, 0 headings removed, 26 added; removed lines are moved blocks, re-pointed citations and the three rewritten passages; no item lost | kept | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2 | ModularCurvesPartII §1.2 | yes, on `main` | yes: a pointed holomorphic group isomorphism `ℂ/Λ → E^an` | scope citation, not a *Needs:* item |
| §7.2 | EllipticCurvePeriodsAndModularParametrizations §2.5 | yes, on `main` | yes: the global period over a number field, with `2 covol Λ_v` at complex places | scope citation |
| §7.2 | EllipticCurvePeriodsAndModularParametrizations §3.6 | yes, on `main` | yes: the BSD factor over `K` | scope citation |
| Scope and ownership | ModularCurvesPartII §1.2 | yes | yes | |
| From Mathlib | ModularCurvesPartII §§1.1, 1.2 | yes | yes: §1.1 is the lattice Weierstrass model through `℘`, §1.2 the uniformisation | |
| §1.8 | AlgebraicCurves §10.3 | yes, on `main` | yes: `ω = dx/(2y + a₁x + a₃)` in the function-field Kähler module, `Ω[𝒪_P⁄k]` injecting with image generated by `ω` at every place, the affine and infinity charts, exact constants, all characteristics | the *Needs:* line is unchanged from the merge base |
| §1.8 | AlgebraicCurves Layer 0 | yes, on `main` | yes: the places and `k̃ = ⋂_P 𝒪_P` (§§0.3 and 0.5 there), used to conclude `a ∈ K` | unchanged from the merge base |

The *Needs:* paragraphs of the 26 new sections cite only sections of this README and Mathlib (§1.8's, which also cites AlgebraicCurves, is the merge base's and is in the table); every cited id (§§1.1–1.12, 3.1–3.5, 4.1, 4.4, 4.5a.1–4.5a.7, 4.5b.1–4.5b.3, 8.1, 8.4, Layers 0, 0.5, 2) is a heading at the head.

Downstream use: Cassels' theorem over `ℚ`, 5 clauses: elliptic curves over `ℚ` → Mathlib `WeierstrassCurve`, `IsElliptic`; an isogeny over `ℚ` → `TauCeti.Isogeny` (§1.1); `Ш` finite on both sides → `WeierstrassCurve.sha` (§7.1); the quotient with the minimal real period → `WeierstrassCurve.bsdQuotient` (§7.2); equality → the statement in `Suggested.lean`.

- Source locators: the change adds none; it removes none.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `tateUniformization_bijective` (`TateCurve/Surjectivity.lean`), `tateUniformization_mul` (`TateCurve/Homomorphism.lean`), `lutz_nagell_sharp` (`DivisionPolynomial/ShortNagellLutz.lean`), `Isogeny.localEulerFactor_eq_of_localField` and `Isogeny.LFunction_eq` (`LFunction/Isogeny.lean`), `bsdQuotient_eq_of_degree_eq_one` and `bsdQuotient_eq_of_card_selmerGroup_and_card_range_shaMap` (`BirchSwinnertonDyer/Isogeny.lean`); the 83 declaration names of "Already in Tau Ceti" each found declared, and each file it names present; 18 Mathlib names of the new *Needs:* paragraphs found, among them `Rat.classNumber_eq`, `Rat.ringOfIntegersEquiv`, `Ideal.primeCompl_le_nonZeroDivisors`, `WeierstrassCurve.c_relation`.
- Cross-roadmap citations resolved on `main` (`b987d23`): ModularCurvesPartII §§1.1, 1.2; EllipticCurvePeriodsAndModularParametrizations §§2.5, 3.6; AlgebraicCurves §10.3 and Layer 0. None of the three folders differs between this head and `main`.
- Dependency check: `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`: one `sorry` warning (line 38), no error. The elaborated type of `bsdQuotient_eq_of_isogeny` carries both `IsElliptic` and both `Finite sha` instances and agrees with §7.2.
- One-tactic probe on a copy: `simp` makes no progress, `rfl` and `exact?` fail; the statement is not padding.
- Automatic checks: all passed at this head.
- Ownership against open pull requests: #5417 also changes this folder and the two merge cleanly; no open pull request drops an id this README cites, and this pull request drops none.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods, TameSzpiro and EllipticCurveModularity; nothing shared with the changed passages. Complex uniformisation is ModularCurvesPartII §1.2's and the general-`K` period and BSD factor are EllipticCurvePeriodsAndModularParametrizations §§2.5 and 3.6's, as the head now says; §3.6 (iii)'s mass identity is the deferred D01.

Source independence: changed passages only. The changed passages are *Needs:* paragraphs, *In Tau Ceti:* lines, re-pointed section citations and three scope sentences; none adds a sentence beside a source locator, so 0 passages were there to compare with 0 sources and none is shared. The largest share of the README's locators is AEC's, about 50 of about 85, and its text could not be read. No layer is added, removed or reordered, so contents were not compared.

Research link: Layer 3 is Hasse's bound (Hasse 1936) through the degree form; Layer 7 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3); Layer 8 states Szpiro and abc with the Frey-curve implications. SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems consume Layer 7. Rests on the README's overview and references.

## Not verifiable

- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance): the external repositories and revisions it names were not opened. The passage is untouched apart from two section citations.
- "No schemes": the Mathlib pull requests it links to were not opened. The passage is untouched.
- The description's tree-wide counts for the sectioning script were not recomputed for this folder's review.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (about 50 of about 85) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 carry AEC chapter numbers, for example "(AEC V.1)" on Layer 3. None of the 26 headings this pull request adds names a source.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
