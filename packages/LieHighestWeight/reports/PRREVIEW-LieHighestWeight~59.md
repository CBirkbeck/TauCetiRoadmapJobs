# Review of LieHighestWeight (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `66d1f26`. Checked: the six new sections of Layer 8 and their *Needs:* paragraphs, every name and section they cite, the README at the merge base against the head, and the title and description. The sampled locators of §§8.1, 8.2 and 8.6 match the sources, the build passes and the dependency check is clean. There is no finding. Accepted with five small corrections and one format note, none blocking. Three corrections concern the new *Needs:* paragraphs: they cite Layer 7 where only §7.1 is meant, §8.5 restates a target of §8.4, and a pointer in §8.3 reads as a dependency on §8.5. Two concern untouched text: the README and the Lean docstring miss that the pin already has the compact Albert algebra, and seven locators carry extraction line numbers. Nothing is left for a human to decide.

## C01 — The new *Needs:* paragraphs of §§8.2, 8.3 and 8.6 cite Layer 7 where only §7.1 is meant, so these sections appear to wait on §7.2 as well

The normalized Serre presentation these sections use is `serreLift_injective_of_base`, which §7.1 owns ("Own the remaining `serreLift_injective_of_base` for this actual normalized lift", line 1314). §7.2 contains only the polynomial carriers for the Chevalley and Harish-Chandra comparisons, and Layer 8 uses none of them. The description says the new paragraphs cite "a single section … by its id where one is meant". Writing "Layer 7's normalized presentation" (lines 1512 and 1565) and "Layer 7 (`serreLift_injective_of_base` and the presentation isomorphism)" (line 1964) leaves the dependency at the coarseness the sectioning was meant to remove. Write "§7.1's normalized presentation" and "§7.1 (`serreLift_injective_of_base` …)".

## C02 — After the split, §8.4 and §8.5 both ask for the complexification of the division octonions and for the Leibniz-kernel base change, but §8.5's new *Needs:* line cites §8.4 only for "the division octonions"

§8.4 states the target `exists_complexified_divisionOctonion_equiv` (lines 1644–1647) and asks for "the finite-dimensional Leibniz-kernel base-change statement needed for the derivation comparison" (line 1650). §8.5 again asks to "Construct the division-octonion and compact-Albert complexification comparisons" (line 1711) and proves the derivation base change "for either finite-dimensional real algebra" (lines 1716–1719 and 1822–1824). While both sat in one layer this was harmless repetition. As separate sections, the two now own the same octonion object, and a worker on §8.5 would prove §8.4's target again. The smallest repair is to §8.5's *Needs:* line (line 1859): "§8.4's division octonions, their complexification `exists_complexified_divisionOctonion_equiv` and its Leibniz-kernel base change". Line 1711 could then say that §8.5 extends §8.4's equivalence by preserving the norm and the involution.

## C03 — §8.3 points to "the scalar-extension comparison specified in the compact track below", which is §8.5, a section that needs §8.3; read beside §8.3's new *Needs:* line, the sentence looks like a dependency in a cycle

The sentence (lines 1548–1549) says that the extra determinant comparison is made "with the scalar-extension comparison specified in the compact track below". The Albert scalar-extension comparison that preserves the determinant is §8.5's (lines 1710–1714). §8.5's *Needs:* line cites §8.3's split F₄ identification. §8.3's *Needs:* line correctly omits §8.5, but a reader who meets "below" cannot tell whether §8.3 has to wait for it. Name the section and say that it is not an input. For example: "(the scalar-extension comparison is §8.5's target and is not used here)".

## C04 — Untouched text: §8.5 (lines 1665–1690) and the module docstring of `Suggested.lean` (lines 47–49) do not record that the pinned Tau Ceti already has the compact Albert algebra, and the docstring calls the compact F₄ headline unstatable although it can be stated

The docstring says that the formally real Albert algebra and the compact form of F₄ "lack the Albert carrier over the division octonions". The pin has `TauCeti.CompactAlbertAlgebra` (`TauCeti/Algebra/AlbertAlgebra/Compact.lean`, with `Compact/Determinant.lean` and `Compact/Jordan.lean`). It is built on `CayleyDickson ℍ[R]`, which for `R = ℝ` is `TauCeti.DivisionOctonionReal`, in the same cyclic layout, and it already provides much of what §8.5 asks for:

- the `NonAssocCommRing`, `Module`, `SMulCommClass` and `IsScalarTower` structures, and `IsCommJordan`;
- `trace` and `traceZero`, with `finrank_eq_twentySeven` and `finrank_traceZero`;
- the positive-definite trace form (`trace_mul_self_pos`), its associativity (`trace_mul_assoc`) and `IsFormallyReal`;
- the frame `diagIdempotent`;
- `det`, with exactly §8.5's formula, and the cubic identity.

A probe file importing that module finds the `IsFormallyReal (TauCeti.CompactAlbertAlgebra ℝ)` instance. The statement "the derivation algebra `TauCeti.derivationLieAlgebra ℝ (TauCeti.CompactAlbertAlgebra ℝ)` has dimension 52 and negative-definite Killing form" elaborates with `sorry` alone. EuclideanJordanAlgebras, in this same pull request, already cites `TauCeti.CompactAlbertAlgebra ℝ` as §8.5's.

The repair has three parts. Add an `*In Tau Ceti:*` line to §8.5 naming these declarations, keeping its statements. Correct the docstring. State the compact F₄ headline in `Suggested.lean`, or say why not.

## C05 — Untouched text: seven source citations carry line numbers of the worker's text extractions, which no reader can resolve

These are at lines 556 (`GuttDeformationQuantization line 902`), 1340 (`EtingofLieGroupsLieAlgebras line 4884`), 1507 (`SchaferNonassociative line 1022`), 1540 (`SchaferNonassociative line 1461`), 1874 (`GaribaldiE8 line 382`), 1884 (`LandsbergManivelMagicSquare lines 66–79`) and 2088 (`Stembridge2002LR line 109`). Each already has the source's own locator beside it (for example Schafer, Chapter III, p. 28), so the parentheticals can simply be deleted.

## N01 — §8.6's new *Needs:* line (lines 1966–1968) names `TauCeti.E6Minuscule` and `TauCeti.E7Minuscule`, which are namespaces with no declaration of that name, and Mathlib `exteriorPower`, which the pin declares as `ExteriorAlgebra.exteriorPower`; name `TauCeti.E6Minuscule.serreRepresentation`, `TauCeti.E7Minuscule.serreRepresentation` and `ExteriorAlgebra.exteriorPower` (notation `⋀[R]^n M`).

## Previous findings

The previous review (of the other open revision of this README, #5317, at `685601b`) had no finding. Its two format notes both concern §9.4, which only #5317 adds; this head has no §9.4, so neither applies to this pull request.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §8.1 *Needs:* | the section's text | names only `TauCeti.Octonion` (structure, `Octonion/Basic.lean`); uses no other section | list complete | none |
| §8.2 *Needs:* | `#check` of the 6 Tau Ceti names and `LieAlgebra.g₂` | all exist; `g₂ToDerivationLieAlgebra : g₂ R →ₗ⁅R⁆ Der(𝕆_R)`; surjectivity needs `Invertible 2, 3`, true in char 0 | holds; Layer 7 is too coarse | C01 |
| §8.2: dimension 14 | native rank; Schafer p. 28 | `finrank_derivationLieAlgebra = 14` = 8+3+3; Schafer: dimension 14, characteristic ≠ 3 | agrees | none |
| §8.3 *Needs:* | `#check`; the section's text | §8.1 used ("using the octonion comparison"); `F4ShortRoot.serreRepresentation` has 26×26 matrices, 27−1 = 26 | holds; pointer to §8.5 | C03 |
| §8.3: determinant Check | diag(1,2,3); 𝔽₃ | det 6, spur 11; trace powers 6, 14, 36 give (216−252+72)/6 = 6; over 𝔽₃ both sides 0 | true | none |
| §8.4 *Needs:* | `#check` of all 9 names | all exist; dimension 14 comes from the native rank through complexification | complete | none |
| §8.4: non-associativity Check | native product (ac−d̄b, da+bc̄) | (ij)ℓ = (k,0)(0,1) = (0,k); i(jℓ) = (i,0)(0,j) = (0,ji) = (0,−k) | true | none |
| §8.4: Moufang Check | z=ℓ, x=i, y=j | ℓi = (0,−i), (0,−i)ℓ = (i,0), so the left side is ij = k; ℓ(i(ℓj)) = ℓ(0,k) = (k,0) | true | none |
| §8.5 *Needs:* | sections and names | §8.4 → §8.5 → §8.3, no cycle; `QuadraticForm.baseChange` needs `Invertible 2`, true over ℝ | holds; restates §8.4's target | C02 |
| §8.5 inner *Needs:*: "§8.3's split F₄" | §8.3 | §8.3 holds `nonempty_derivationAlbert_equiv_f4` | correct | none |
| §8.5: determinant Check | diag (3,1,1), x₁ = 1 | 3·1·1 − 1·N(1) = 2; without the norm terms 3; pinned `CompactAlbertAlgebra.det` has the same formula | true | C04 |
| §8.5: derivation Check | A=E₀₀, B=E₀₁+E₁₀ | B∘A = B/2; D(A) = B/4 − B/2 = −B/4; D₁₂(A) = 0, D₁₂(B) = −(E₀₂+E₂₀)/4, so [D,D₁₂](A) = −(E₀₂+E₂₀)/16 | true | none |
| §8.5: Albert complexification Check | B, C as given | B∘C = (E₀₂+E₂₀)/2, BC = E₀₂; (iB)² = −(E₀₀+E₁₁), trace −2 | true | none |
| §8.6 *Needs:* | RootSystems on main; `#check` | Layers 1–6 exist; `serreLift_injective_of_base` is in the Lean file; `exteriorPower` is unknown, `ExteriorAlgebra.exteriorPower` exists | holds | N01, C01 |
| §8.6: dimensions | ranks plus roots | 2+12=14, 4+48=52, 6+72=78, 7+126=133, 8+240=248; 80+2·84=248; Λ² gives 80+72=152 | true | none |
| `Suggested.lean` docstring: compact F₄ not statable | pinned `CompactAlbertAlgebra ℝ` | the carrier exists; the instance is found; finrank 52 ∧ Killing < 0 elaborates | docstring false at pin | C04 |
| Layer 8 headlines against the new sections | the six Lean names | `octonionSerreLift_injective` §8.2; `…f4` §8.3; `finrank_e6_e7`, `finrank_e8` §8.6; `exists_complexified…`, `compact_g2…` §8.4 | each in its section | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.6 | RootSystems Layers 1–6 | yes, on main (Layers 1–6: geometric roots to invariant metrics) | yes: the finite root systems; root counts are the native `TauCeti.DynkinType.numRoots` | also in the supplier contracts |

### Counts

- Source locators checked against the text: 14. Schafer Ch. III p. 28 (SchaferNonassociative line 1022) and Ch. IV p. 41 with (42′) (lines 1453–1464). Baez §4.1 Thm 4 p. 37, §4.2 Thm 5 p. 41, §4.3 pp. 41–44, §4.4 p. 45 and Thm 6 p. 46, §4.5 p. 47 and Thm 7 with the 56-dimensional space p. 48, §2.2 eqs (2)–(3) p. 8 and Props 4–5 p. 9, §3.4 determinant p. 32. Garibaldi Example 4.4 p. 9 (line 382). Landsberg–Manivel §1.1 p. 2 (lines 72–79).
- Convention: Baez's eq. (2) and the native product correspond under (a,b) ↦ (a, b̄), with the involutions matching.
- Library declarations confirmed at the pin by `#check` or in the source: 37, among them the new *Needs:* names, `TauCeti.CompactAlbertAlgebra` (`AlbertAlgebra/Compact.lean`), `LieAlgebra.Basis.isTriangularizable` (`Algebra/Lie/Basis/Root.lean`), `TauCeti.DynkinType.instIsKillingLieAlgebraBaseChange` (`…/LieAlgebra/Killing.lean`) and `ExteriorAlgebra.exteriorPower`.
- Cross-roadmap citations resolved: RootSystems Layers 1–6 on main; the TangentialBordism §9.1 and §9.2 anchors at this head; the consumers that cite the new ids at this head (TangentialBordism §§8.4–8.5, §8.5; EuclideanJordanAlgebras §8.5) match the subjects of those sections.
- Record: 0 headings removed and 6 added (§§8.1–8.6); no layer removed, retitled or added. Every line of the base README stands except the indented *Needs:* paragraph of the formally real Albert supplier, which becomes §8.5's closing *Needs:* paragraph, and one "Layer 8's" changed to "§8.3's". No Lean declaration changed; main has not changed the folder or the pins since the merge base.
- Automatic checks: all passed. `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else. Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Outside the folder: 87 READMEs change, all in folders this pull request owns; no other file changes. The other open revision of this README (#5317) changes Layer 3, §9.4 and two later rows, not Layer 8; the two merge cleanly.
- Title and description against this head: "RepresentationTheory/LieHighestWeight: 8 → 6", the closing *Needs:* paragraphs, and "Text is moved, not rewritten, except the *Needs:* paragraphs" all agree with the diff; "changes 87 READMEs" agrees with the count.

Overlap check: read LieHighestWeightPartII, SpinRepresentations, ClassicalGroups, NilpotentOrbits and LocallyAnalyticDistributionsPartII. Nothing shared with the objects of Layer 8: SpinRepresentations relates triality to octonion multiplication, a different object, and LieHighestWeightPartII treats exceptional root data combinatorially.

Source independence: changed passages only. The changed passages are six headings and six *Needs:* paragraphs, which carry section ids and library names and no source wording, so 6 passages were compared with 4 sources (Baez, Schafer, Garibaldi, Landsberg–Manivel), with no wording shared. The largest share of locators is EtingofRepresentationsLieGroups and EtingofLieGroupsLieAlgebras together, about 12 of 26 by a pattern count. No layer is added, removed or reordered, so the contents were not compared as a rule. Set beside Baez Ch. 4 (§§4.1–4.6, G₂, F₄, magic square, E₆, E₇, E₈), the new sections map onto it independently: §§8.1, 8.4 and 8.5 have no counterpart, and E₆–E₈ form one section.

Research link: Layer 8 constructs the exceptional Lie algebras from composition and Albert algebras. This is the Freudenthal–Tits magic square (Landsberg–Manivel 1999, §1.1) and Vinberg's ℤ/3-graded E₈ (Garibaldi 2016, Example 4.4), with their compact forms (Baez 2001, Theorems 4–7). TangentialBordism §§9.1–9.2 and StringOrientation S1.5 use them for the Cayley plane F₄/Spin(9). This rests on the README's text and the sources read.

## Not verifiable

- Nothing in the changed passages. The other targets of the seeded sample (§§0.1, 3.1, 3.2, 5.1, 6.1, 6.2, 7.1, 7.2, 9.1, 9.2, 9.3, 10.1) lie in untouched text the change does not affect. HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are settled as uncertified.

Automatic checks set aside as false positives: the report of elaborated signatures says that `invariantForm_isSymm_iff_tits_sign` and `serreLift_injective_of_base` look to have lost the triangularizability binder. Both elaborated types contain it, written `LieModule.IsTriangularizable K (↥H) L`. Two names that the citation search found nowhere (`Subalgebra.centralSubalgebraAlgebra` and its scalar-tower instance, Layer 3) are indeed absent at the pin. They lie in untouched text, and the other open revision of this README already corrects them, so they are not raised here.

## Source issues

- none

## For the human reviewers

- none
