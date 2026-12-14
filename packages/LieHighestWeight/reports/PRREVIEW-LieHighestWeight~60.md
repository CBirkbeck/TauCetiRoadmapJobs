# Review of LieHighestWeight (pull request #4629 at 84083f4)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `66d1f26`. Checked: the six new sections of Layer 8 with their *Needs:* paragraphs, every library name and section they cite, the Checks and source locators of those sections, the README at the merge base against the head, and the title and description. The folder is the same as at the previous review, whose remarks are therefore all still open; each was verified again. There is no finding: the mathematics of the changed sections is sound, the file elaborates and the dependency check is clean. Accepted with six small corrections and one format note, none blocking; four corrections concern the sectioning itself (three *Needs:* paragraphs and one group of citations the sectioning skipped), two concern untouched text. Nothing is left for a human to decide.

## C01 — The new *Needs:* paragraphs of §§8.2, 8.3 and 8.6 cite Layer 7 where only §7.1 is meant, so these sections appear to wait on §7.2 as well

The normalized Serre presentation these sections use is `serreLift_injective_of_base`, which §7.1 owns ("Own the remaining `serreLift_injective_of_base` for this actual normalized lift", line 1314). §7.2 holds only the polynomial carriers of the Chevalley and Harish-Chandra comparisons, and no section of Layer 8 uses them. The description says that the new paragraphs cite "a single section … by its id where one is meant". Write "§7.1's normalized presentation" at lines 1512 and 1565 and "§7.1 (`serreLift_injective_of_base` and the presentation isomorphism)" at line 1964.

## C02 — After the split, §8.4 and §8.5 both ask for the complexification of the division octonions and for the Leibniz-kernel base change, while §8.5's *Needs:* line cites §8.4 only for "the division octonions"

§8.4 states the target `exists_complexified_divisionOctonion_equiv` (lines 1644–1647) and asks for "the finite-dimensional Leibniz-kernel base-change statement needed for the derivation comparison" (lines 1649–1650). §8.5 asks again to construct "the division-octonion and compact-Albert complexification comparisons" (lines 1710–1711) and proves the derivation base change "for either finite-dimensional real algebra" (line 1822). Inside one layer this was harmless repetition; as two sections with separate *Needs:* lists, an implementer of §8.5 would prove §8.4's target a second time. The smallest repair is in §8.5's closing *Needs:* line (line 1859): "§8.4's division octonions, their complexification `exists_complexified_divisionOctonion_equiv` and its Leibniz-kernel base change". Line 1711 could then say that §8.5 adds preservation of the norm and the involution to §8.4's equivalence.

## C03 — §8.3 points to "the scalar-extension comparison specified in the compact track below", which is §8.5, a section that needs §8.3

The sentence at lines 1547–1549 says the determinant comparison is made "with the scalar-extension comparison specified in the compact track below". The Albert scalar-extension comparison that preserves the determinant is §8.5's (lines 1710–1714), and §8.5's *Needs:* line cites §8.3's split F₄ identification. §8.3's own *Needs:* line rightly omits §8.5, but a reader who meets "below" cannot tell whether §8.3 waits on it, which would be a loop. Name the section and say it is not an input, for example "(the scalar-extension comparison is §8.5's target and is not used here)".

## C04 — Three citations inside §8.5 still say "Layer 8's" for the split F₄ identification of §8.3, against the description's rule and against the two neighbouring lines that were converted

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and the entry for this roadmap says nothing otherwise. Lines 1856 and 1861 were changed to "§8.3's split F₄ identification". Lines 1694 ("Layer 8's split-F₄ theorem"), 1722 ("Layer 8's split Albert identification") and 1828 ("the composite with Layer 8's identification") name the same object and were left. They stand inside Layer 8, so as layer citations they make §8.5 cite the layer it belongs to. Write "§8.3's" in the three places, or have the description's entry for this roadmap say that they stay.

## C05 — Untouched text: §8.5 (lines 1665–1690) and the module docstring of `Suggested.lean` (lines 47–49) do not record that the pinned Tau Ceti has the compact Albert algebra, and the docstring calls the compact F₄ headline unstatable although it can be stated

The docstring says the formally real Albert algebra and the compact form of F₄ "lack the Albert carrier over the division octonions". The pin has `TauCeti.CompactAlbertAlgebra` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`, with `Compact/Determinant.lean` and `Compact/Jordan.lean`): a diagonal `Fin 3 → R` and off-diagonal entries `Fin 3 → CayleyDickson ℍ[R]` in the cyclic layout, which for `R = ℝ` are the division octonions. It carries `finrank_eq_twentySeven`, `finrank_traceZero`, `trace_mul_assoc`, `trace_mul_self_pos`, the `IsFormallyReal` and `IsCommJordan` instances, and `det` with exactly §8.5's formula `a₀a₁a₂ − Σ aᵢN(xᵢ) + T((x₀x₁)x₂)`. In a probe file importing those modules, `IsFormallyReal (TauCeti.CompactAlbertAlgebra ℝ)` is found by instance search, and the statement "`TauCeti.derivationLieAlgebra ℝ (TauCeti.CompactAlbertAlgebra ℝ)` has dimension 52 and negative-definite Killing form" elaborates with `sorry` as its only warning. EuclideanJordanAlgebras, in this same pull request, already cites `TauCeti.CompactAlbertAlgebra ℝ` as LieHighestWeight §8.5's carrier.

For a separate pull request: add an `*In Tau Ceti:*` line to §8.5 naming these declarations (its statements stay), correct the docstring, and state the compact F₄ headline in `Suggested.lean` beside `compact_g2_derivation_divisionOctonion`.

## C06 — Untouched text: nine source citations carry line numbers of a private text extraction, which no reader can resolve

They are at lines 170 ("line 2507"), 171 ("line 2597"), 556 (`GuttDeformationQuantization line 902`), 1340 (`EtingofLieGroupsLieAlgebras line 4884`), 1507 (`SchaferNonassociative line 1022`), 1540 (`SchaferNonassociative line 1461`), 1874 (`GaribaldiE8 line 382`), 1884 (`LandsbergManivelMagicSquare lines 66–79`) and 2088 (`Stembridge2002LR line 109`). Each stands beside the source's own locator (for example Schafer, Chapter III, p. 28), so the parentheticals can simply be deleted.

## N01 — §8.6's new *Needs:* line (lines 1966–1968) names `TauCeti.E6Minuscule` and `TauCeti.E7Minuscule`, which are namespaces and not declarations, and Mathlib `exteriorPower`, which the pin declares as `ExteriorAlgebra.exteriorPower`; name `TauCeti.E6Minuscule.serreRepresentation`, `TauCeti.E7Minuscule.serreRepresentation` and `ExteriorAlgebra.exteriorPower` (notation `⋀[R]^n M`).

## Previous findings

The previous review, of head `233ef48`, had no finding. The folder has not changed since, so none of its five small corrections or its format note is repaired: they are C01, C02, C03, C05, C06 and N01 above, each verified again at this head (C06 now also lists the two parentheticals at lines 170–171). C04 is new.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §8.1 *Needs:* | the section's text | names only `TauCeti.Octonion` (`Octonion/Basic.lean`); no other section is used | complete | none |
| §8.2 *Needs:* | six Tau Ceti names, `LieAlgebra.g₂` at the pin | all found; `g₂ToDerivationLieAlgebra : g₂ R →ₗ⁅R⁆ Der(Octonion R)`; surjectivity needs `Invertible 2, 3`, true in characteristic 0 | holds; Layer 7 too coarse | C01 |
| §8.2: dimension 14 | native rank; Schafer Ch. III p. 28 | 8+3+3 = 14; Schafer: 14, characteristic ≠ 3 (SchaferNonassociative line 1022) | agrees | none |
| §8.3 *Needs:* | names at the pin; section text | §8.1 used ("using the octonion comparison"); `finrank_traceZeroLieSubmodule` needs `Invertible 2`; 27−1 = 26 | holds; pointer to §8.5 | C03 |
| §8.3: determinant Check | diag(1,2,3); 𝔽₃ | trace powers 6, 14, 36: (216−252+72)/6 = 6; over 𝔽₃ diag(1,−1,0), both sides 0 | true | none |
| §8.4 *Needs:* | nine names at the pin | all found; `DivisionOctonionReal := CayleyDickson ℍ[ℝ]`; dimension 14 via complexification from the native rank | complete | none |
| §8.4: product convention against Baez (2) | map (a,b) ↦ (a, b̄) | native (ac − d̄b, da + bc̄); image of Baez's (ac − db̄, ād + cb) is (ac − db̄, d̄a + b̄c̄) on both sides | agree | none |
| §8.4: non-associativity Check | i, j, ℓ = (0,1) | (ij)ℓ = (k,0)(0,1) = (0,k); i(jℓ) = (i,0)(0,j) = (0,ji) = (0,−k) | true | none |
| §8.4: Moufang Check | z = ℓ, x = i, y = j | ℓi = (0,−i), (0,−i)ℓ = (i,0), left side ij = k; ℓj = (0,−j), i(0,−j) = (0,k), ℓ(0,k) = (k,0) | true | none |
| §8.5 *Needs:* | sections and names | order §8.4 → §8.3 → §8.5, no loop; `QuadraticForm.baseChange` exists; §8.4's complexification target is restated | holds | C02 |
| §8.5: "Layer 8's" citations | lines 1694, 1722, 1828 against 1856, 1861 | the object is §8.3's `nonempty_derivationAlbert_equiv_f4` in all five | three unconverted | C04 |
| §8.5: determinant Check | diagonal (3,1,1), x₁ = 1 | 3 − 1·N(1) = 2; without norm terms 3; pinned `CompactAlbertAlgebra.det` has the same formula | true | C05 |
| §8.5: derivation Check | A = E₀₀, B = E₀₁+E₁₀ | B∘A = B/2; D(A) = A∘(B/2) − B∘A = B/4 − B/2 = −B/4 | true | none |
| §8.6 *Needs:* | RootSystems on main; names at the pin | Layers 1–6 exist; `exteriorPower` unknown, `ExteriorAlgebra.exteriorPower` found; `TauCeti.E6Minuscule` unknown as a declaration | holds | N01, C01 |
| §8.6: dimensions | rank plus roots; Vinberg model | 2+12 = 14, 4+48 = 52, 6+72 = 78, 7+126 = 133, 8+240 = 248; 80+84+84 = 248; Λ² gives 80+72 = 152 | true | none |
| `Suggested.lean` docstring: compact F₄ not statable | pinned `CompactAlbertAlgebra ℝ` | the carrier exists; `IsFormallyReal` instance found; finrank 52 ∧ Killing < 0 elaborates | false at the pin | C05 |
| Layer 8 headlines against the new sections | six Lean names | `octonionSerreLift_injective` §8.2; `nonempty_derivationAlbert_equiv_f4` §8.3; `exists_complexified…`, `compact_g2…` §8.4; `finrank_e6_e7`, `finrank_e8` §8.6 | each in one section | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.6 | RootSystems Layers 1–6 | yes, on main (Layer 1 geometric roots … Layer 6 invariant metrics and root lengths) | yes: the finite root systems; the root counts are the native `TauCeti.DynkinType.numRoots` | also listed in the supplier contracts |

### Counts

- Source locators checked against the text: 13. Schafer Ch. III p. 28 (SchaferNonassociative line 1022) and Ch. IV p. 41 with (42′) (lines 1453–1464). Baez §2.2 eqs (2)–(3) p. 8 and Propositions 4–5 p. 9; §3.4 determinant p. 32; §4.1 Theorem 4 p. 37 and the 7-dimensional module after it; §4.2 Theorem 5 p. 41; §4.3 pp. 41–44; §4.4 Theorem 6 p. 46; §4.5 Theorem 7 and the 56-dimensional space p. 48. Garibaldi Example 4.4 p. 9 (GaribaldiE8 line 382). Landsberg–Manivel §1.1 p. 2 (LandsbergManivelMagicSquare lines 72–79).
- Library declarations opened at the pin: 30, among them every name of the six new *Needs:* paragraphs, `TauCeti.CompactAlbertAlgebra` and its `det`, `LieAlgebra.Basis.equivOfReindex` (`Mathlib/Algebra/Lie/Basis/Prod.lean`) and `TauCeti.DynkinType.instIsKillingLieAlgebraBaseChange`.
- Cross-roadmap citations resolved: RootSystems Layers 1–6 on main; TangentialBordism §§9.1–9.2 at this head; EuclideanJordanAlgebras cites §8.5 at this head for the compact Albert algebra, which is that section's subject.
- Record: 0 headings removed, 6 added (§§8.1–8.6); no layer removed, retitled or added. Every line of the base README stands except the indented *Needs:* paragraph of the formally real Albert supplier, now §8.5's closing paragraph, and one "Layer 8's" changed to "§8.3's". No Lean declaration changed.
- Automatic checks: all passed. `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Outside the folder: 87 READMEs change in all, each in a folder the pull request owns; no other file. The other open revision of this README (#5317) merges cleanly with this head and is named in the description's shared-folder list.
- Title and description against this head: "RepresentationTheory/LieHighestWeight: 8 → 6" and "Text is moved, not rewritten, except the *Needs:* paragraphs" agree with the diff; the rule on single-section citations is not followed at three places (C04).
- Downstream use: not rerun (a review of the change; no statement of the roadmap changes).

Overlap check: read LieHighestWeightPartII, SpinRepresentations and ClassicalGroups; nothing shared with Layer 8 (SpinRepresentations relates triality to the multiplication of the native `TauCeti.Octonion` and owns no derivation algebra; the other two do not mention octonions or Albert algebras).

Source independence: changed passages only; 6 passages (the six *Needs:* paragraphs with their headings) compared with 4 sources (Baez, Schafer, Garibaldi, Landsberg–Manivel), none shared: they hold section ids and library names. Largest share of locators: the two Etingof texts, about 10 of 28 by a pattern count. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 builds the exceptional Lie algebras from composition and Albert algebras: the Freudenthal–Tits magic square (Landsberg–Manivel 1999, §1.1), the ℤ/3-graded model of E₈ (Garibaldi 2016, Example 4.4) and the compact forms (Baez 2001, Theorems 4–7); TangentialBordism §§9.1–9.2 uses them for the Cayley plane. Rests on the README and the sources read.

## Not verifiable

- Nothing in the changed passages. The sampled targets outside Layer 8 (§§0.1, 3.2, 6.1, 6.2, 7.1, 7.2, 9.1, 9.3, 10.1) lie in untouched text that the change does not affect and were not rechecked. HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are settled as uncertified.

Automatic checks set aside as false positives: the list of elaborated signatures says two theorems (the Tits-sign symmetry criterion and the Serre-lift injectivity) look to have lost the triangularizability binder; both elaborated types contain it, printed with its full namespace. Two names of Layer 3 that the citation search found nowhere (`Subalgebra.centralSubalgebraAlgebra` and its scalar-tower instance) are indeed absent at the pin, but they lie in untouched text and the other open revision of this README already replaces them, so they are not raised here.

## Source issues

- none

## For the human reviewers

- none
