# Review of ArtinRepresentations (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `e4921d5`. The folder is identical to the one the previous review read; the checks were run again on this head. The new §9.1 clause is true: ArithmeticGaloisRepresentations §1.7 defines the same absolute irreducibility, and the two definitions agree on the zero space, on lines and on the `C₃` action over `𝔽₂`. All nine repointed links resolve, the build and the dependency check are clean, and there is no finding. Three small corrections and one format note remain, none blocking: two of the repaired links stand beside layer ids the archived roadmap no longer has, the scope section credits an ownership the archived roadmap does not take, and the description's diff size and two of its "not changed" sentences describe an earlier head. A human has only the standing question of the publisher-only sources.

## C01 — The ramification citations whose links now open the archived local-fields roadmap name layers and a file that are not there

A reader who follows the repaired links lands on other material than the text announces. The archived `Completed/LocalFieldsRamification/README.md` has Layers 0, 1 and 2 only: complements on the native carriers, lower breaks of cyclic `p`-power extensions, and Hasse–Arf (its headings at lines 299, 367, 476).

- The supplier contract (lines 2141–2143) cites "Layer 2 (Frobenius of unramified extensions), Layer 3 (the lower and upper filtrations, Herbrand functions, Hasse–Arf) and Layer 4 (the tame quotient)". There is no Layer 3 or 4, and Layer 2 is Hasse–Arf.
- The *Needs:* line of §9.2 (lines 1670–1672) cites that roadmap's "Layer 3" and Tau Ceti `HasseArf.lean`. At the pin `TauCeti/NumberTheory/LocalField/Herbrand/HasseArf/` is a directory (`Abelian.lean`, `CyclicPGroup.lean`, `PrimeDegree.lean`); the theorem is `hasseArf` at `HasseArf/Abelian.lean:50`.

Nothing consumed is missing: the archived README lists Frobenius of unramified extensions, the lower filtration and the tame material in its section "From Tau Ceti" (lines 151–289). The smallest repair: in the contract, "Layer 2 (Hasse–Arf) and the results it lists as already in Tau Ceti: Frobenius of unramified extensions, the lower and upper filtrations and Herbrand functions, the tame quotient"; in §9.2, "Layer 2" for "Layer 3" and the declaration `hasseArf` (file `Herbrand/HasseArf/Abelian.lean`) for `HasseArf.lean`.

## C02 — The scope section credits the polynomial Galois groups roadmap with the classification of transitive groups in every degree; it owns it for degree at most 5

The bullet *Transitive-group classification* (lines 2215–2216) says "The classification of transitive subgroups of `Sₙ` and the data of `nTj` belong to" that roadmap. The repaired link opens a Scope that proves the classification "for `n ≤ 5` only" (its line 35) and lists completeness in degrees 6 to 11 among the subjects outside it (line 57); its `numTransitiveGroups` is `0` above 5 (line 205). A reader looking for the owner of, say, the degree-8 container of the 2-dimensional representation of `SL(2,3)` in §7.7 is sent to a roadmap that states nothing there, although §7.7 itself says correctly that no label above degree 5 is supplied.

Adding "for `n ≤ 5` (its Layer 6); above degree 5 neither roadmap states it" makes the bullet true. The parenthesis in *No label semantics* (line 1796) would take the same qualifier.

## C03 — The description gives the diff size and two "not changed" sentences of an earlier head

The description says "a human should read the diff (60 insertions, 37 deletions)". At this head the pull request is 18 files, 64 insertions and 40 deletions. It also says of ClassicalArithmeticCompletion that the Layer 7 paragraph of "Scope and ownership" and the "Layers 6–7 ownership index" "are not changed" (the A1 row, and again under "Left for a human decision"); the last commit rewrites both (the paragraph now says Layer 7 "proves in §7.44 that these groups meet the hypotheses of strong approximation", and the index gains a row "Imported strong approximation"). What the description says of this folder still holds: nine links to archived roadmaps, the §1.7 cross-reference, no target and no `Suggested.lean` changed.

The text that would be right: "(64 insertions, 40 deletions)", and in the A1 row and the A1 paragraph, that the Layer 7 scope paragraph and the ownership index now name AdelicAlgebraicGroups AA.1.2 and AA.4.2 as owner.

## N01 — The §1.7 cross-reference is missing from §9.1's *Needs:* line and from the supplier contract

The new clause of §9.1 cites ArithmeticGaloisRepresentations §1.7, but the *Needs:* line of §9.1 (line 1629, "§§1.4, 4.1") and that roadmap's entry in the supplier contracts (lines 2101–2117) do not list §1.7, although the converse §9.1 consumes from §4.1 is stated for §1.7's predicate. Adding §1.7 to both would close it.

## Verified sound

| Statement | Instances | Values computed on each side | Result; change |
|---|---|---|---|
| §9.1 new clause: IsAbsolutelyIrreducible ρ̄ is AGR §1.7's notion | `n = 0` | §9.1: no irreducible on `0` (Mathlib `IsIrreducible`, simple module). AGR §1.7 (line 627): defined for `V ≠ 0`, Check: zero is not. Both false. | Agree; none. |
| same | `n = 1` | §9.1: a line stays irreducible over `𝔽̄`. AGR: span of `ρ(Γ)` is `End = 𝔽`, dimension 1 = 1². Both true. | Agree; none. |
| same | `C₃` on `𝔽₂²` by `M = [[0,1],[1,1]]` (§9.1 Check) | `M² = [[1,1],[1,0]] = M + I`; span `{I, M, M²}` has dimension 2 < 4. Over `𝔽₄`, `X²+X+1` splits: two eigenlines. Both false. | Agree; none. |
| same | `𝔽_{p²}^×` on `𝔽_p²` (AGR's Check) | Span is `𝔽_{p²}`, dimension 2 < 4; over `𝔽̄` two eigenlines. Both false; irreducible over `𝔽_p`. | Agree; none. |
| §9.1 converse from AGR §4.1 | char ≠ 2 odd; char 2 with `ρ(c) ≠ 1`; `C₃ ⊂ GL₂(𝔽₂)` with `ρ(c) = 1` | AGR lines 2696–2706: eigenvalues `1, −1` distinct; char 2: `(ρ(c)−1)² = 0`, nonscalar split; counterexample splits over `𝔽₄`. §9.1 states the same three. | True; §1.7 absent from *Needs:* (N01). |
| §7.7 `T`-number via PGG Layer 6, degree ≤ 5 | `S₃` standard (degree 3); `SL(2,3)` 2-dimensional (degree 8) | PGG: `numTransitiveGroups` = 1, 1, 2, 5, 5 in degrees 1–5, `0` above. Degree 3 has a label; degree 8 none. | Matches "no numerical label above degree 5"; none. |
| Scope: transitive-group classification belongs to PGG | degree 6 | PGG Scope line 35: `n ≤ 5` only; line 57: degrees 6–11 outside. README line 2215: no degree bound. | Ownership overstated; C02. |
| §9.2 *Needs:* LFR "Layer 3", `HasseArf.lean` | archived LFR; Tau Ceti pin | Archived layers 0, 1, 2; Hasse–Arf is Layer 2; `HasseArf/` is a directory, `hasseArf` at `Abelian.lean:50`. | Pointers miss; C01. |
| Supplier contract: LFR Layers 2, 3, 4 | archived README headings | Layer 2 = Hasse–Arf; no Layer 3, no Layer 4. | Stale ids; C01. |
| §9.3 *Needs:* Chebotarev `hasDirichletDensity_frobeniusPrimeSet` | `ℚ(√17)/ℚ`, `C = {σ}` | Pin `Density/Chebotarev.lean:51`; density `1/2`: 3, 5, 7 inert (17 ≡ 2, 2, 3, non-residues), 2 split (17 ≡ 1 mod 8). | Resolves; none. |
| §9.3 locator Deligne–Serre Lemma 3.2, p. 513 | `deligneserre1974` lines 231, 245–253 | Printed p. 513: semisimple `ρ, ρ'`, density-1 set, unramified, equal `det(1 − F_p T)` (traces only in characteristic 0) ⇒ isomorphic. | Supports the README's sentence; none. |
| `finite_frobenius_recognition` (headline, §9.3) | over `𝔽₃`: trivial vs quadratic character of `ℚ(√17)`; `C₂` over `𝔽₂`: trivial plane vs Jordan block | Inert 3: `X − 1` vs `X + 1`, hypothesis fails. Jordan block: same `(X+1)²`, not isomorphic, excluded by semisimplicity. | Holds; none. |
| Scope: Chebotarev density belongs to Chebotarev | pin | `hasNaturalDensity_frobeniusPrimeSet` at `PrimeCounting/FrobeniusPrimeCount.lean:108`; `frobeniusPrimeSet` at `FrobeniusPrimeSet.lean:93`. | Resolves; none. |

- Earlier findings: the previous review left none. Its two small corrections and its format note are not repaired (the folder is byte-identical to the head it read) and are C01, C02 and N01 above; all lie on lines the diff changes or that the new clause affects.
- Record: no heading, layer or item removed or retitled; 9 layers at the merge base, 9 at the head; `Suggested.lean` unchanged since the merge base.
- Links and citations: all 84 relative links of the README (19 distinct targets) resolve at this head; cross-roadmap citations resolved: AGR §1.7 and §4.1 (main), archived PolynomialGaloisGroups Scope and Layer 6, archived LocalFieldsRamification layers and Tau Ceti list, archived Chebotarev, archived LocalGaloisGroups.
- Library declarations opened at the pins (5): Mathlib `Representation.IsIrreducible` (`RepresentationTheory/Irreducible.lean:29`); Tau Ceti `hasseArf`, `frobeniusPrimeSet`, `hasDirichletDensity_frobeniusPrimeSet`, `hasNaturalDensity_frobeniusPrimeSet` (files and lines in the table).
- Source locators checked against the text (1): Deligne–Serre Lemma 3.2, p. 513. Of the seeded sample only §9.1 contains a changed line, and its changed clause carries no source locator; the other 14 sampled targets lie in text the change neither touches nor affects.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 357 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArtinRepresentations/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. The file is unchanged, so signatures and the one-tactic probe of earlier rounds stand; no headline was added or removed.
- Changes outside the folder: none beyond the seventeen other roadmap folders the pull request names as its own. No other open pull request changes this roadmap; it cites no id an open pull request drops.

Overlap check: read InductionRestriction, ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences, PadicExtensionFamilies, AutomorphicLFunctionsAndLocalFactors (open heads), ArithmeticGaloisRepresentations, NumberFieldArithmetic, GL2AutomorphicRepresentationsAndTransfer (main); the third list is empty. Absolute irreducibility: ArithmeticGaloisRepresentations §1.7 (§9.1's predicate is a kept matrix-form variant, now cross-referenced). Conductors: ArithmeticGaloisRepresentations Layer 3. Root numbers of Artin representations: this roadmap, as ArithmeticGaloisRepresentations (lines 2021, 5192) and PadicExtensionFamilies (line 2096) say. Artin L-functions of degree above one are left by ZerosOfLFunctions (line 2645) and RiemannHypothesisStatementsAndConsequences (line 1560) to others; NumberFieldArithmetic (line 113) leaves Artin conductors here. The change adds no object.

Source independence: changed passages only; 2 passages compared (the new §9.1 clause with ArithmeticGaloisRepresentations §1.7, the §9.3 sentence with `deligneserre1974` lines 245–253) with 1 source, none shared; the source the README cites most, `neukirch1999`, is publisher-only and was not read; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 states the weight-one dictionary of Deligne–Serre (1974) and the proved cases of Artin's conjecture; Layers 2–6 carry Artin's formalism, Brauer's continuation and Deligne's local constants. Rests on the README's summary and `deligneserre1974` §3.

## Not verifiable

- Serre, *Linear Representations of Finite Groups*, §7.2 (the locator beside the changed line of §7.7): publisher-only, no legal copy known.
- The other publisher-only sources of the README (`neukirch1999` and others) lie in untouched text and were not sought.

## Source issues

- none

## For the human reviewers

- Not tested: `neukirch1999`, the source the README cites most, and Serre's *Linear Representations* (§7.7's locator) are publisher-only; no wording or arrangement comparison with them was possible.
