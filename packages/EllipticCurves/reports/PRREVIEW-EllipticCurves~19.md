# Review of EllipticCurves (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 188 changed lines since `66d1f26`. I checked that this head repairs the previous review's one finding (the *Needs:* lines of §3.4 and §3.5 now reach §1.12), its correction on the description and its note on library names, and I reread the 26 new section headings, the 25 new *Needs:* lines and the 16 citation rewrites against the sections they name, `main`'s README and the pinned libraries. No finding remains. There are two small corrections and three format notes, all on untouched text and none blocking; the questions for the human reviewers are carried over.

## C01 — Untouched text: `README.md`, Scope and ownership, "Complex uniformisation" (lines 2515–2517), §7.2 (line 2154) and the end of "Continuous cohomology" under From Mathlib (line 2679)

These passages send `ℂ/Λ ≅ E(ℂ)` to "a dedicated complex-analytic roadmap", or "the complex-analytic successor roadmap", so a reader cannot find where it lives. ModularCurvesPartII §1.2 on `main` states it (`pointedEllipticUniformization`), and EllipticCurvePeriodsAndModularParametrizations takes it from there. A separate pull request would name ModularCurvesPartII §1.2 in these places. Carried over.

## C02 — Untouched text: `README.md`, §3.6 (iii)

The mass identity `p − 1 = 12(s_p − d − e) + 4d + 6e` (line 1028), together with the criteria for `j = 0` and `j = 1728`, is the same statement as ModularCurvesPartII §12.1's `gammaZeroPrime_mass`, `Σ_E 1/h_E = (p − 1)/12`, with thicknesses 3 and 2 at the exceptional `j`. One identity then has two owners. This pull request gave the item its heading and rewrote its *Needs:* line but did not touch the statement, so the repair belongs in a separate pull request: have one roadmap cite the other. Carried over.

## N01 — Untouched text: `README.md`, the heading of §1.3 (line 381)

The heading still ends "and the degree form", while the quadratic form is §1.12. "The standard isogenies, the hom-group, and the degree" would read more truly. This is an offer; the id stays. Carried over.

## N02 — Untouched text: `README.md`, §1.12, line 695

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the clash. Carried over.

## N03 — Untouched text: `README.md`, Exact supplier contracts

§7.1's *Needs:* line cites ProfiniteCohomology, but the contracts have `### From` subsections only for Mathlib, Tau Ceti and AlgebraicCurves. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list. Carried over.

## Previous findings

The previous review read `233ef48`.

- R01 (the *Needs:* lines of §3.4 and §3.5 omit §1.12): repaired. Line 972 reads "*Needs:* §§1.3, 1.8, 1.12, 3.1, 3.2; Layers 0 and 0.5." and line 1010 "*Needs:* §§1.3, 1.7, 1.12, 3.1, 3.2, 3.4; Layer 0.5; Mathlib `PowerSeries.exp`, `FiniteField.Extension`." §1.12 needs §§1.2, 1.3, 1.7, 1.8 and Layer 0.5 (line 711), none of which needs Layer 3, so no cycle.
- C01 (the description counts five sections in Layer 3): repaired. The entry now reads "EllipticCurves: 3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7", which is the head (§§3.1–3.6, 4.5a.1–4.5a.7, 4.5b.1–4.5b.6, 8.1–8.7).
- C02 (complex uniformisation has an owner on `main`): not repaired, untouched. Now C01.
- C03 (the mass identity has two owners): not repaired, untouched. Now C02.
- N01 (seven library names without a namespace): repaired. The lines of §§4.5a.2, 4.5a.7, 4.5b.1, 4.5b.2, 4.5b.6 and 8.7 now write `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.IsIntegral`, `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`, `WeierstrassCurve.HasAdditiveReduction` and `WeierstrassCurve.exists_isMinimal`, each present under that name at the pin.
- N02, N03, N04: not repaired, untouched. Now N01, N02, N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.4 Hasse `a_q² ≤ 4q`, through §1.12's form | `y² = x³ + x` over `𝔽₅`; form at `(r, s) = (a, 2q)` | `#E = 4`, `a₅ = 2`, `4 ≤ 20`; `q r² − a r s + s² = 20 − 40 + 100 = 80 = 5·(20 − 4) ≥ 0` | holds; §1.12 now in the line | none |
| §3.4 at the edge | `y² + y = x³ + x + 1`, `y² + y = x³ + x` over `𝔽₂` | 1 point, `a = 2`; 5 points, `a = −2`; `4 ≤ 8` | holds | none |
| *Needs:* closures of §3.4 and §3.5 | follow every cited id | §3.4: §§1.1, 1.2, 1.3, 1.7, 1.8, 1.12, 3.1, 3.2, Layers 0, 0.5; §3.5 adds §3.4; §1.12 reached, no Layer 3 id below it | closed, acyclic | none |
| §3.5 trace recursion | `y² = x³ − x` over `𝔽₃`, `t₀ = 2`, `t₁ = 0` | `X² + 3`; `t₂ = 0·0 − 3·2 = −6`; `#E(𝔽₉) = 9 + 1 + 6 = 16` | holds | none |
| §1.12 point count (cited from §3.4) | `y² = x³ − x` over `𝔽₃` | `x = 0, 1, 2` give `y = 0`: 4 points with `O`; `deg(1 − π) = 1 − 0 + 3 = 4` | holds | none |
| §3.3 trace criterion | `y² + y = x³ + x` over `𝔽₂` | `a = −2`, `2 ∣ −2`: supersingular | holds | none |
| §4.5a.5 sharp predicate (placed after §4.5a.4) | `[0, 0, 8, −16, 0]`; 37.a1 scaled by `aᵢ ↦ 4ⁱaᵢ` | `Δ = 2¹²·37`: defect 12, exponent 1; scaled: defect 24, exponent 2 | holds | none |
| The record | lines removed since `66d1f26` | 35 removed: moved verbatim or citation rewrites (`§Layer k` to a section id), each resolved at the head; 0 headings removed, 26 added; 12 layer ids kept | kept | none |
| Description, "3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7" | `####` headings at the head | 6, 7, 6, 7; total 26 | agrees | none |
| Headline: Tate uniformisation (unchanged) | `a₄`, `a₆` to `q²` | `s₃ = q + 9q²`, `s₅ = q + 33q²`; `a₄ = −5q − 45q²`; `a₆ = −(12q + 276q²)/12 = −q − 23q²` | consistent | none |
| Headline: Nagell–Lutz (unchanged) | `y² = x³ + 1` | `4A³ + 27B² = 27`; `(2, ±3)`: `9 ∣ 27`; `(0, ±1)`: `1 ∣ 27`; `(−1, 0)`: `y = 0` | holds | none |
| Headline: `L`-functions of isogenous curves (unchanged) | 11.a2 against 11.a3 at `p = 2` | both have 5 points mod 2, `a₂ = −2` | consistent | none |
| Headline: Cassels (unchanged) | 11.a2, 11.a3 | `∏c_p/#tors² = 5/25, 1/25`; `Ω ≈ 1.26921, 6.34605`; products `0.25384` both | holds | none |
| Seeded: "Already in Tau Ceti" and From Tau Ceti | 11 declarations opened by file | `tateUniformization`, `shortCurve`, `lutz_nagell`, `minimalRealPeriod`, `finite_sha_iff`, `localPolynomial_eq_of_hasPotentialGoodReduction`, `frobeniusTrace_sq_le_four_mul_card`, both minimality predicates, `obstructionExponentAt`, `naiveHeight`: all present in the stated files | holds | none |
| Seeded: "Complex uniformisation", "Out of scope" | ModularCurvesPartII on `main` | §1.2 "Pointed elliptic uniformization" exists; the README defers to an unnamed roadmap | owner exists | C01 |
| §3.6 (iii) mass identity | `p = 5, 7` | `12·0 + 4 = 4 = p − 1`; `0 + 6 = 6 = p − 1` | holds; two owners | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 (one citation rewritten) | AlgebraicCurves §10.3 | yes, "The elliptic invariant differential" | yes: the invariant differential and its local generation | on `main` |
| §1.8 (one citation rewritten) | AlgebraicCurves Layer 0 | yes, "function fields, constant fields, and places" | yes: constant field and places | on `main` |

The 25 new *Needs:* lines and §3.6's rewritten line cite no other roadmap.

- Source locators: the change adds none; the seeded targets carry no source locator (they cite Tau Ceti, Mathlib and external repositories).
- Library declarations opened at the pins: Mathlib `Reduction.lean` (`WeierstrassCurve.IsIntegral`, `IsMinimal`, `exists_isMinimal`, `HasAdditiveReduction`) and `AdicValuation/Valuation.lean` (`mem_integers_of_valuation_le_one` in namespace `IsDedekindDomain.HeightOneSpectrum`); 11 Tau Ceti declarations by file.
- Cross-roadmap citations resolved on `main` (`6586a17`): AlgebraicCurves §10.3 and Layer 0; ModularCurvesPartII §§1.2 and 12.1. The folder on `main` is unchanged since the merge base.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`, which this pull request does not change: four `sorry` warnings (lines 43, 65, 84, 97), no error. The four elaborated types agree with §§4.6, 6 and 7.2; no section binder lost.
- Automatic checks: all passed at this head. The files outside the folder are this pull request's other roadmap folders, each with its own review.
- Ownership against open pull requests: #5417 (metadata only, merges cleanly) is the other open pull request changing this folder; no open pull request drops an id this README cites or adds one it adds.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods and TameSzpiro (open); nothing shared with the changed sections. EllipticCurvePeriodsAndModularParametrizations consumes this roadmap's carriers and takes the uniformisation from ModularCurvesPartII §1.2. HyperellipticCurves owns genus-two models. EffectiveDiophantineMethods owns integral points of particular equations, consistent with §8.7. TameSzpiro cites this roadmap's minimal models and abc statement. ModularCurvesPartII §12.1 shares §3.6's mass identity (untouched; C02).

Source independence: changed passages only. The change adds 26 headings, 25 *Needs:* lines and 16 citation rewrites; the headings are standard names and the lines are lists of ids and library names, so 0 source passages were there to compare and none is shared. The largest share of locators is AEC's, about 50 of about 85, and its text could not be read. No layer is added, removed or reordered, so contents were not compared.

Research link: Layer 3 is Hasse's bound (Hasse 1936) through the degree form; Layer 7 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3); Layer 8 states Szpiro and abc with the Frey-curve implications. SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems consume Layer 7. Rests on the README's overview and references.

## Not verifiable

- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance): the external repositories and revisions it names were not opened. The passage is untouched.
- "No schemes": the Mathlib pull requests it links to were not opened. The passage is untouched.
- The description's tree-wide counts for the whole pull request: the script that produces them is not in this checkout.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (about 50 of about 85) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 carry AEC chapter numbers, for example "(AEC V.1)" on Layer 3. None of the 26 headings this change adds names a source.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
