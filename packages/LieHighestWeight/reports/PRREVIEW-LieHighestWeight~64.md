# Review of LieHighestWeight (pull request #4629 at ff00df2)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 113 lines changed since `84083f4`. The four small corrections of the previous review that concerned the sectioning itself (the *Needs:* paragraphs of §§8.2, 8.3, 8.5 and 8.6, the pointer in §8.3 and the "Layer 8's" citations inside §8.5) are repaired, and the repairs introduce no new problem; the remaining changed lines (§9.4, a library name in Layer 3, a consumer sentence) come from `main` and were checked for consistency only. There is no finding. Accepted with three small corrections and one format note, none blocking: one sentence of the description, and two points in text the pull request does not change. Nothing is left for a human to decide.

## C01 — The description says the Jordan identity of the compact Albert algebra is "no longer a target of LieHighestWeight", but §8.5 of this README still lists it

The description's entry for EuclideanJordanAlgebras reads: "The Jordan identity of the compact Albert algebra is Tau Ceti's instance, no longer a target of LieHighestWeight." At this head §8.5 still asks to "Give projection/extensionality, real bilinearity, unit, conjugation, `IsCommJordan`, power associativity and trace/trace-zero" on the compact Albert carrier (lines 1671–1672) and names no pinned declaration for it; this pull request does not change that sentence. What changed is EuclideanJordanAlgebras' own wording (its line 663 now says "the Jordan identity, an `IsCommJordan` instance in Tau Ceti"). A reader of the description would look for a change in LieHighestWeight §8.5 that is not there. The sentence would be right as: "EuclideanJordanAlgebras cites the Jordan identity of the compact Albert algebra as Tau Ceti's `IsCommJordan` instance; LieHighestWeight §8.5 is unchanged."

## C02 — Untouched text: §8.5 of `README.md` (lines 1664–1690) and the module docstring of `Suggested.lean` (lines 47–49) do not record that the pinned Tau Ceti has the compact Albert algebra, and the docstring calls the compact F₄ headline unstatable although it can be stated

The docstring says the formally real Albert algebra and the compact form of F₄ "lack the Albert carrier over the division octonions". The pin has `TauCeti.CompactAlbertAlgebra` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`, a structure with diagonal `Fin 3 → R` and off-diagonal entries in `CayleyDickson ℍ[R]`), with the `IsCommJordan` instance in `Compact/Jordan.lean` and the determinant with §8.5's formula in `Compact/Determinant.lean`. EuclideanJordanAlgebras, in this same pull request, already cites `TauCeti.CompactAlbertAlgebra ℝ` as LieHighestWeight §8.5's carrier. The previous review showed, in a probe file, that the statement "the derivation algebra of `TauCeti.CompactAlbertAlgebra ℝ` has dimension 52 and negative-definite Killing form" elaborates at the pin.

For a separate pull request: add an `*In Tau Ceti:*` line to §8.5 naming these declarations (its statements stay), correct the docstring, and state the compact F₄ headline in `Suggested.lean` beside `compact_g2_derivation_divisionOctonion`.

## C03 — Untouched text: nine source citations in `README.md` carry line numbers of a private text extraction, which no reader can resolve

They are at lines 170 ("line 2507"), 171 ("line 2597"), 556 (`GuttDeformationQuantization line 902`), 1340 (`EtingofLieGroupsLieAlgebras line 4884`), 1507 (`SchaferNonassociative line 1022`), 1540 (`SchaferNonassociative line 1461`), 1876 (`GaribaldiE8 line 382`), 1886 (`LandsbergManivelMagicSquare lines 66–79`) and 2090 (`Stembridge2002LR line 109`). Each stands beside the source's own locator (for example Schafer, Chapter III, p. 28), so the parentheticals can simply be deleted, in a separate pull request.

## N01 — §8.6's *Needs:* line (lines 1968–1970) names `TauCeti.E6Minuscule` and `TauCeti.E7Minuscule`, which are namespaces and not declarations, and Mathlib `exteriorPower`, which the pin declares as `ExteriorAlgebra.exteriorPower` (`Mathlib/LinearAlgebra/ExteriorAlgebra/Basic.lean`); name `TauCeti.E6Minuscule.serreRepresentation`, the E₇ declaration meant, and `ExteriorAlgebra.exteriorPower` (notation `⋀[R]^n M`).

## Previous findings

The previous review, of head `84083f4`, had no finding (no R-numbered point). Its small corrections and format note, for the record:

- C01 (Layer 7 where §7.1 is meant) — repaired: lines 1512 and 1565 read "§7.1's normalized presentation", line 1966 "§7.1 (`serreLift_injective_of_base` and the presentation isomorphism)".
- C02 (§8.5's *Needs:* line and §8.4's complexification) — repaired: line 1859 now reads "§8.4's division octonions, their complexification `exists_complexified_divisionOctonion_equiv` … and §8.4's finite-dimensional Leibniz-kernel base change".
- C03 (§8.3's pointer to the compact track) — repaired: "the scalar-extension comparison is §8.5's target and is not used here" (lines 1549–1550); the description states this change.
- C04 (three "Layer 8's" inside §8.5) — repaired: lines 1694, 1722 and 1828 read "§8.3's"; five further citations (lines 2643, 3204, 3322, 3515, 3517) now name §8.4 or §8.6, each checked against the section named.
- C05 (compact Albert algebra at the pin) — not repaired, untouched text: C02 above.
- C06 (private line numbers) — not repaired, untouched text: C03 above.
- N01 (namespaces and `exteriorPower` in §8.6's *Needs:* line) — not repaired: N01 above.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §§8.2, 8.3, 8.6 *Needs:* "§7.1" | §7.1's text, lines 1289–1314 | `serreLift_injective_of_base` and the split-field presentation are owned in §7.1; §7.2 holds only polynomial carriers | citation exact | none |
| §8.5 *Needs:* (new wording) | §8.4 lines 1643–1652; `Suggested.lean` line 282 | §8.4 states `exists_complexified_divisionOctonion_equiv` and the Leibniz-kernel base change; the theorem is declared | holds; order §8.4 → §8.3 → §8.5, no loop | none |
| §8.3: "§8.5's target and is not used here" | §8.3 *Needs:* line 1565; §8.5 lines 1710–1714 | §8.3 lists §8.1, §7.1 only; §8.5 owns the Albert complexification preserving trace and determinant | true | none |
| "those are §8.4 targets" (line 3322) | §8.4 lines 1602–1609 | imaginary part, cross product, 3-form and derivation algebra of the division octonions are listed there | true | none |
| "§8.6's dimension route" (line 2643); "stated in §8.6", "cited in §8.6" (lines 3515, 3517); "`TauCeti.E7Minuscule` (§8.6)" | §8.6 lines 1886–1925 | 6+72 = 78, 7+126 = 133, 8+240 = 248 at lines 1924–1925; Freudenthal–Tits citation at 1886; E₇ weight table at 1894 | all in §8.6 | none |
| §9.4 Check, gl₂ (from `main`) | `C = h² + 2h + 4fe`, weight `m` killed by `e` | `m² + 2m`; at `m = a − 1`: `(a−1)² + 2(a−1) = a² − 1`, even in `a`; `a = ±1` both give 0 | true | none |
| §9.4 Check, need for ρ (from `main`) | unshifted `h`-weights 1 and −1 | `1 + 2 = 3` against `1 − 2 = −1` | true; excludes the unshifted labelling | none |
| §9.4 Check, abelian `L = K` (from `main`) | `W` trivial, `ρ = 0` | `χ_λ` evaluates `t` at `λ(1)`; equal only for `λ = μ`; orbit `Wλ = {λ}` | true | none |
| Layer 3 remark: `Subalgebra.centerAlgebra` (from `main`) | pin, `TauCeti/Algebra/Subalgebra/Center.lean` | `instance centerAlgebra : Algebra (center R A) A` present; the former name absent | name exists | none |
| Description: "8 → 6" and the §8.3 sentence | headings added; diff against the merge base | six headings §§8.1–8.6, none removed; the one reworded body sentence is the one named | agrees | none |
| Description: Jordan identity "no longer a target of LieHighestWeight" | §8.5 lines 1671–1672 | `IsCommJordan` still listed among what §8.5 gives; no line of it changed | contradicted | C01 |

The rows for the untouched statements stand as in the previous review, of `84083f4`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.6 | RootSystems Layers 1–6 | yes, on main (Layer 1 geometric roots … Layer 6 invariant metrics and root lengths) | yes: the finite root systems and the based classification | the citation itself is unchanged; only "Layer 7" → "§7.1" changed on the line |
| §3.1 | GroebnerGeometry Layer 4 | yes, on main (Layer 4, Rees algebras and flat initial families; §4.1 builds the commutative weight-Rees algebra and `weightReesFamily`) | yes: nothing is used; the sentence only says §3.1's noncommutative Rees carrier is a different object, which Layer 4 bears out | the sentence stands in §3.1's *Needs:* paragraph and is as at the merge base `b25317f`; the pull request does not change it |

### Counts

- Source locators checked against the text: none new; the changed passages change no locator. Those of §§8.2–8.5 stand as checked at `84083f4` (Schafer Ch. III p. 28 and Ch. IV p. 41; Baez §§2.2, 3.4, 4.1–4.5). §9.4 cites no source: it derives its statements from §§7.1 and 9.2 and pinned declarations.
- Library declarations opened at the pin: 15. The thirteen names of §9.4's *Needs:* line (for example `TauCeti.reductiveCentralCharacter_eq_iff` and `TauCeti.exists_eq_reductiveCentralCharacter` in `HighestWeight/CentralCharacter/Reductive/Points.lean`, `TauCeti.ReductiveVermaModule` in `HighestWeight/Verma/Reductive.lean`), `Subalgebra.centerAlgebra`, `TauCeti.CompactAlbertAlgebra` with its `IsCommJordan` instance, and `ExteriorAlgebra.exteriorPower`.
- Cross-roadmap citations resolved: RootSystems Layers 1–6 on main; AutomorphicFormsOnReductiveGroups §2.2 at this head (it cites §9.2); EuclideanJordanAlgebras at this head cites §8.5.
- Record: against the merge base `b25317f`, 0 headings removed and 6 added (§§8.1–8.6); no layer removed, retitled or added; no Lean declaration changed.
- Automatic checks: all passed. `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else. Dependency check: `depcheck: 125 roadmaps, 563 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The check of citation signs on supplier lines reports 0 problems.
- Outside the folder: against `main` the pull request changes 91 READMEs and 15 `Suggested.lean` files, all in folders it owns, and its fingerprint record; nothing else.
- Title and description against this head: the entry for this roadmap agrees with the diff; one sentence of the EuclideanJordanAlgebras entry is contradicted by §8.5 (C01).
- Filed text: none found.

Overlap check: read LieHighestWeightPartII, SpinRepresentations and ClassicalGroups; nothing shared with the changed passages (none of the three owns a derivation algebra of an octonion or Albert algebra, or the reductive central characters of §9.4). Two other open pull requests change this README and merge cleanly with this head; the pin-bump pull request conflicts with this one only in ReductiveGroups, not in this folder.

Source independence: changed passages only; 6 passages compared (the four rewritten *Needs:* lines, the reworded sentence of §8.3 and §9.4's route) with 3 sources (Baez, Schafer, Etingof's Lie groups and Lie algebras), none shared: they hold section ids, library names and a derivation from pinned declarations. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 builds the exceptional Lie algebras from composition and Albert algebras: the Freudenthal–Tits magic square (Landsberg–Manivel 1999, §1.1), the ℤ/3-graded model of E₈ (Garibaldi 2016, Example 4.4) and the compact forms (Baez 2001, Theorems 4–7); TangentialBordism §§9.1–9.2 uses them for the Cayley plane. Rests on the README and the sources read.

Scope: mainstream mathematics — highest-weight theory of Lie algebras (math.RT). The change adds no target of its own; §9.4 arrives from `main`. Stembridge, Electron. J. Combin. 9 (2002) verified from the journal's host; Baez, Garibaldi, Landsberg–Manivel and Etingof read as arXiv texts; Humphreys, Bourbaki and Goodman–Wallach (Springer) not opened. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report was available for this head, so the kinds given in `goals/fingerprint-changes/section-remaining-layers.toml` for this folder were not checked.
- The sampled targets outside the changed passages (§§3.1, 3.2, 5.1, 6.1, 6.2, 7.1, 7.2, 9.1–9.3, 10.1) lie in text unchanged since `84083f4` and were not rechecked. HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are settled as uncertified.

## Source issues

- none

## For the human reviewers

- none
