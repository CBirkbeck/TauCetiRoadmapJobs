# Review of EllipticCurves (pull request #4629 at 233ef48)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 184 changed lines since `66d1f26`. I checked the 26 new section headings, the 25 new *Needs:* lines, the rewritten line of §3.6 and the 16 citation rewrites against their sections, main's README and the pinned libraries. Everything else that was moved came across word for word, and every rewritten citation points at the right section. One finding: the *Needs:* lines of §3.4 (the Hasse bound) and §3.5 (the zeta function) do not reach §1.12. That section holds the quadratic degree form and `deg(1 − π_q) = #E(𝔽_q)`, which both sections are built on. The lines were written when §1.3 still held that material, and main has since moved it to §1.12. There are also three small corrections (one on the description, two on untouched text) and four format notes (three on untouched text), none blocking. The questions for the human reviewers are carried over.

## R01 (P2) — The *Needs:* lines of §3.4 and §3.5 omit §1.12, which proves the degree form and point-count identity both sections are built on

A worker or a goal that takes §3.4 or §3.5 with the sections its *Needs:* line names never gets §1.12. Nothing those lines cite leads there, so the section graph says the Hasse bound can be built before the quadratic form it rests on.

§3.4 derives the bound (lines 951–955) "from `deg(1 − π_q) = #E(𝔽_q)`, positivity `deg ≥ 0` of the degree form on `End E`, and Cauchy–Schwarz on it". Its line (972) reads "§§1.3, 1.8, 3.1, 3.2; Layers 0 and 0.5". Both inputs are stated in §1.12 (lines 679–683), whose own text says the identity is the one "§3.4 turns into the Hasse bound". §1.3 defines `deg` only as a function, with `deg 0 = 0` stipulated.

None of the cited sections leads to §1.12. §1.3 needs §§1.1, 1.2 and Layer 0.5. §1.8 needs §§1.1, 1.3, Layers 0 and 0.5, and AlgebraicCurves. §3.2 needs §3.1. The Dependencies of Layers 0 and 0.5 name no part of Layer 1.

§3.5 proves `π_q ∔ π̂_q = [a_q]` and the trace recursion "from the quadratic relation and bilinearity of the degree pairing" (lines 986–991). That is §1.12's "every endomorphism `f` is a root of `X² − tX + deg f`". Its line (1010) adds §§1.7 and 3.4, and neither leads to §1.12.

The pinned library agrees: `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (`HasseBound.lean`) is proved by `TauCeti.Isogeny.Hom.degree_zsmul_ofIsogeny_baseChangeFrobenius_sub_zsmul_id_eq_frobeniusTrace` (`Isogeny/Frobenius/Trace.lean`). That lemma states the degree of `rπ − s` as the quadratic form `q r² − a_q r s + s²`.

The lines were right when this branch divided Layer 3: §1.3 then carried the degree form and the identity. Main has since moved both to §1.12, and the merge kept the old lines.

Add §1.12 to both lines: "*Needs:* §§1.3, 1.8, 1.12, 3.1, 3.2; Layers 0 and 0.5." and "*Needs:* §§1.3, 1.7, 1.12, 3.1, 3.2, 3.4; Layer 0.5; Mathlib `PowerSeries.exp`, `FiniteField.Extension`." §1.12 itself needs only §§1.2, 1.3, 1.7, 1.8 and Layer 0.5, so this creates no cycle. §3.3 reaches §1.12 through Layer 2, whose *Needs:* line cites all of Layer 1, and needs no change.

## C01 — The description counts five sections in Layer 3; the head has six

The `EllipticCurves` entry reads "3 → 5, 4.5a → 7, 4.5b → 6, 8 → 7". The head divides Layer 3 into §§3.1–3.6. The sixth section, on supersingular invariants and the Frobenius over `𝔽_(p²)`, reached main after the entry was written and was given its heading when main was merged in; the branch's own sectioning commit has §§3.1–3.5. The entry would read "3 → 6, 4.5a → 7, 4.5b → 6, 8 → 7".

## C02 — Untouched text: `README.md`, Scope and ownership, "Complex uniformisation" (lines 2511–2513), and the end of "Continuous cohomology" under From Mathlib (lines 2673–2675)

Both passages send `ℂ/Λ ≅ E(ℂ)` to "a dedicated complex-analytic roadmap", or "the complex-analytic successor roadmap", so a reader cannot find where it lives. ModularCurvesPartII §1.2 on `main` states it (`pointedEllipticUniformization`), and EllipticCurvePeriodsAndModularParametrizations takes it from there. A separate pull request would name ModularCurvesPartII §1.2 in both places.

## C03 — Untouched text: `README.md`, §3.6 (iii)

The mass identity `p − 1 = 12(s_p − d − e) + 4d + 6e` (line 1028), together with the criteria for `j = 0` and `j = 1728`, is the same statement as ModularCurvesPartII §12.1's `gammaZeroPrime_mass`, `Σ_E 1/h_E = (p − 1)/12`, with thicknesses 3 and 2 at the exceptional `j`. That gives one identity two owners. This pull request gave the item its heading and rewrote its *Needs:* line but did not touch the statement, so the repair belongs in a separate pull request: have one roadmap cite the other. Carried over.

## N01 — Seven library names in the new *Needs:* lines lack their namespace

`IsMinimal`, `IsIntegral` and `mem_integers_of_valuation_le_one` (§4.5a.2, line 1405), `HasAdditiveReduction` (§4.5a.7), `IsMinimal` (§4.5b.1), `exists_isMinimal` (§§4.5b.2, 4.5b.6) and `IsIntegral` (§8.7) should be `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.IsIntegral`, `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`, `WeierstrassCurve.HasAdditiveReduction` and `WeierstrassCurve.exists_isMinimal`. Bare `IsIntegral` is Mathlib's predicate for integral elements, a different object; §4.1's line already uses the namespaced form.

## N02 — Untouched text: `README.md`, the heading of §1.3 (line 381)

The heading still ends "and the degree form", while the quadratic form is §1.12. That mismatch is how §3.4's line came to stop at §1.3 (R01). "The standard isogenies, the hom-group, and the degree" would read more truly. This is an offer; the id stays. Carried over.

## N03 — Untouched text: `README.md`, §1.12, line 695

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, but Layer 3 reserves `a₃` for a Weierstrass coefficient and writes the trace `a_q`. Writing `a_3` would remove the clash. Carried over.

## N04 — Untouched text: `README.md`, Exact supplier contracts

§7.1's *Needs:* line cites ProfiniteCohomology (Layers 2, 3, 4 and 10, and §§5.4 and 9.4), but the contracts have `### From` subsections only for Mathlib, Tau Ceti and AlgebraicCurves. A `From TauCetiRoadmap.ProfiniteCohomology` subsection would complete the list. Carried over.

## Previous findings

The previous review, of `b0e2a80` (another pull request on this folder, now on `main`), had no finding. Its small corrections and format notes:

- C01 (#4629 carrying Layer 1 as it was before §1.12, with a conflict in §1.3): repaired by the merge. Layer 1 ends at §1.12 (line 677), and its sentence reads "is the identity §3.4 turns into the Hasse bound". The §3.4 line was not updated to match: R01.
- C02 ("restriction maps on continuous cohomology" listed as missing): repaired on `main` and carried here. Line 2091 now reads "The restriction maps on continuous cohomology are Mathlib's".
- C03 (the mass identity has two owners): not repaired, untouched. Now C03.
- N01 (heading of §1.3): not repaired. Now N02.
- N02 (`a₃ = 0`): not repaired. Now N03.
- N03 (no ProfiniteCohomology contract): not repaired. Now N04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.4 Hasse `a_q² ≤ 4q`, through §1.12's form | `y² = x³ + x` over `𝔽₅`; pencil at `(r, s) = (a, 2q)` | `#E = 4`, `a₅ = 2`, `4 ≤ 20`; `q r² − a r s + s² = 20 − 40 + 100 = 80 = 5·(20 − 4)` | holds; its input is §1.12 | R01 |
| §3.4 at the edge (§3.2's Checks) | `y² + y = x³ + x + 1`, `y² + y = x³ + x` over `𝔽₂` | `y² + y ≡ 0` on `𝔽₂`; 1 point, `a = 2`; 5 points, `a = −2`; `4 ≤ 8` | holds | none |
| *Needs:* closures of §3.4 and §3.5 | follow every cited id and layer | §3.4: §§1.1, 1.2, 1.3, 1.8, 3.1, 3.2, Layers 0, 0.5, AlgebraicCurves; §3.5 adds §§1.4, 1.5, 1.7, 3.4; no §1.12 | gap | R01 |
| §3.5 trace recursion | `y² = x³ − x` over `𝔽₃`, `t₀ = 2` | `π₃² = [−3]`, so `X² + 3`; `t₂ = 0 − 3·2 = −6`; `#E(𝔽₉) = 10 + 6 = 16 = #E[4]` | holds; uses §1.12's relation | R01 |
| §1.12 point count (cited by §3.4) | `y² = x³ − x` over `𝔽₃` | `x = 0, 1, 2` each give `y = 0`: 4 points; `deg(1 + π) = 2·4 − 4 = 4`, trace `0` | holds | none |
| §3.3 trace criterion, and its closure | `y² + y = x³ + x` over `𝔽₂` (`j = 0`) | `a = −2`, `2 ∣ −2`: supersingular; Layer 2's line cites Layer 1, which reaches §§1.8, 1.12 | holds | none |
| §4.5a.5 sharp predicate (moved after §4.5a.4) | `[0, 0, 8, −16, 0]`; 37.a1 scaled `aᵢ ↦ 4ⁱaᵢ` | `Δ = 2¹²·37`: defect 12, exponent 1; scaled by 4: defect 24, exponent 2 | holds; `obstructionExponentAt` now precedes it | none |
| §4.5a.4 citing §4.1 | `[0, 0, 8, −16, 0]` at `2` | `v₂(Δ W) = 12 = 0 + 12·1`; §4.1 defines `localMinimalDiscriminant` | holds | none |
| The record | lines removed since `66d1f26` | 34 non-blank lines removed: 16 re-added verbatim, 18 citation rewrites, each checked; 0 headings removed, 26 added | kept | none |
| Description, "3 → 5" | Layer 3 `####` headings, head and the branch's sectioning commit | head: §§3.1–3.6 (six); earlier: §§3.1–3.5 (five) | stale | C01 |
| Headline: Tate uniformisation (unchanged) | `a₄`, `a₆` to `q²` | `s₃ = q + 9q²`, `s₅ = q + 33q²`; `a₄ = −5q − 45q²`; `a₆ = −(12q + 276q²)/12 = −q − 23q²` | consistent | none |
| Headline: Nagell–Lutz (unchanged) | `y² = x³ + 1`, `A = 0`, `B = 1` | `4A³ + 27B² = 27`; `(2, ±3)`: `9 ∣ 27`; `(0, ±1)`: `1 ∣ 27`; `(−1, 0)`: `y = 0` | holds | none |
| Headline: `L`-functions of isogenous curves (unchanged) | 11.a2 against 11.a3 at `p = 2` | 11.a2 mod 2 is `y² + y = x³ + x²`: 5 points, `a₂ = −2`, as for 11.a3 | consistent | none |
| Headline: Cassels (unchanged) | 11.a2, 11.a3 | `∏c_p/#tors² = 5/25, 1/25`; `Ω ≈ 1.26921, 6.34605`; products `0.25384` both | holds | none |
| Seeded: "Already in Tau Ceti" | 70 declarations against their stated files | all at the pin, e.g. `finite_point` in `Affine/FinitePoint.lean`, `ReductionSymbol` in `TateAlgorithm/Reduction/Symbol.lean` | holds | none |
| Seeded: "Complex uniformisation" | ModularCurvesPartII on `main` | §1.2 states `pointedEllipticUniformization`, `ℂ/Λ ≅ E^an`; the README defers to an unnamed roadmap | owner exists | C02 |
| §3.6 (iii) mass identity | `p = 5, 7, 47` | `12·0 + 4 = 4`; `0 + 6 = 6`; `36 + 4 + 6 = 46`; equals `12·Σ 1/h_E` | holds; two owners | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.8 (one citation rewritten) | AlgebraicCurves §10.3 | yes, "The elliptic invariant differential" | yes: local Kähler injections, `ω` generating each local image | on `main` |
| §1.8 (one citation rewritten) | AlgebraicCurves Layer 0 | yes, "function fields, constant fields, and places" | yes: `k̃ = ⋂_P 𝒪_P` | on `main` |

The 25 new *Needs:* lines and §3.6's rewritten line cite no other roadmap.

- Source locators: the change adds none. The seeded targets carry no source locator: they cite Tau Ceti, Mathlib pull requests and external repositories.
- Library declarations opened at the pins: Tau Ceti `HasseBound.lean`, `Isogeny/Frobenius/Trace.lean` and `Isogeny/Frobenius/Supersingular.lean` (for R01), plus the 70 declarations of "Already in Tau Ceti" by file. In Mathlib, the 18 names of the new *Needs:* lines, all present (`WeierstrassCurve.IsMinimal`, `exists_isMinimal`, `HasAdditiveReduction` in `Reduction.lean`; `c_relation`; `Rat.classNumber_eq`; `ClassGroup.mk0`; `UniqueFactorizationMonoid.radical`; `FiniteField.Extension`; `PowerSeries.exp`; `Field.finSepDegree`; and others).
- Cross-roadmap citations resolved on `main` (`5f5b59e`): AlgebraicCurves §10.3 and Layer 0; ModularCurvesPartII §§1.2 and 12.1. TameSzpiro read at its open head.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/EllipticCurves/Suggested.lean`, which this pull request does not change: four `sorry` warnings (lines 43, 65, 84, 97), no error. The four elaborated types agree with §§4.6, 6 and 7.2.
- Automatic checks: all passed at this head. The files outside the folder are this pull request's other roadmap folders, each with its own review.
- Ownership against open pull requests: #5417 (metadata only, merges cleanly) is the other open pull request changing this folder; no open pull request drops an id this README cites or adds one it adds.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods and TameSzpiro (open); nothing shared with the changed sections. EllipticCurvePeriodsAndModularParametrizations consumes this roadmap's carriers and takes the uniformisation from ModularCurvesPartII §1.2. HyperellipticCurves owns genus-two minimal models. EffectiveDiophantineMethods owns integral points of particular equations, consistent with §8.7's deferral of Siegel's theorem. TameSzpiro cites this roadmap's minimal models, Tate's algorithm and abc statement. ModularCurvesPartII §12.1 shares §3.6's mass identity (untouched; C03).

Source independence: changed passages only. The change adds 26 headings, 25 *Needs:* lines and 16 citation rewrites; the headings are standard names and the lines are lists of ids and library names, so no source wording is shared, and there were 0 source passages to compare. The largest share of locators is AEC's, about 50 of about 85 source mentions, and its text could not be read. No layer is added, removed or reordered (sections were added inside four layers, and one block moved within Layer 4.5a), so contents were not compared.

Research link: Layer 3 is Hasse's bound (Hasse 1936) through the degree form, and Layer 7 is Cassels' isogeny invariance of the BSD quotient (Cassels 1965; Milne, ADT I.7.3). Layer 8 states Szpiro and abc with the Frey-curve implications (Darmon–Diamond–Taylor 1995). SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems consume Layer 7. This rests on the README's overview and references.

## Not verifiable

- AEC and ATAEC (Silverman) are not among the readable sources. The change adds no locator to them.
- "Pinned sources" (Provenance): the external repositories and revisions it names were not opened. The passage is untouched.
- "No schemes": the Mathlib pull requests it links to were not opened. The passage is untouched.
- The description's tree-wide counts ("48 UNSECTIONED → 0", "UNRESOLVED 3188 → 3142"): the script that produces them is not in this checkout.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (about 50 of about 85) and could not be read, so the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7 carry AEC chapter numbers, for example "(AEC V.1)" on Layer 3 (line 834). None of the 26 headings this change adds names a source.
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision and no stated licence. This change leaves it untouched.
