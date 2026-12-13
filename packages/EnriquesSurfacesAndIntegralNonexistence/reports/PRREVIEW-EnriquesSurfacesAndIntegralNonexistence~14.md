# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 59 changed lines since `aa3a6a0`, all of which came in with the merge of `main`. In the README nine `*Needs:*` lines now cite EnriquesSurfaces §§1.1–1.6 in place of the labels E1a–E1f, and those six sections exist and state what each line uses; the other changed lines are the generated progress and status files. There is no finding. There are two small corrections (the pinned Tau Ceti already proves all four theorems that `Suggested.lean` states with `sorry`; seven further lines still cite EnriquesSurfaces by the labels E0–E1f, which no heading carries) and three format notes, none blocking. One question of scope, on unchanged text, stays with the human reviewers.

## C01 — The pinned Tau Ceti proves all four theorems of `Suggested.lean`, and declares its five definitions

The progress file that this head brings in from `main` links the library declarations, and they are at the pin `f98bd9c` that the README and the module docstring name. So the file asks an implementer for nothing, and its docstring ("states the roadmap's headline theorems against the pinned APIs") reads as if these were open.

- `positive_cone_decomposition` (§1.26) is `TauCeti.IntegralLattice.exists_eq_add_enriquesNumericalLattice`, with the same binders and conclusion, and `enriquesNumericalLattice` is `TauCeti.IntegralLattice.enriquesNumericalLattice` with the same body (`TauCeti/LinearAlgebra/IntegralLattice/Enriques/NumericalLattice.lean`).
- `dyadic_square_classes` and `dyadicRepresentative` (§3.6) are `TauCeti.existsUnique_isSquare_div_dyadicRepresentative` (with `x` implicit) and `TauCeti.dyadicRepresentative` (`TauCeti/NumberTheory/Padics/SquareClassRepresentatives.lean`).
- `firstLattice_discriminant_group` and `secondLattice_discriminant_group` (§§6.1–6.3) are the conjunctions of `natCard_discriminantGroup_firstLattice` with `exponent_discriminantGroup_firstLattice`, and of their `secondLattice` counterparts, in `TauCeti.EnriquesTenCurve` (`TauCeti/LinearAlgebra/IntegralLattice/Enriques/TenCurve.lean`). `firstGram`, `secondGram`, `firstLattice` and `secondLattice` there have the same entries and the same constructor.

The items are this roadmap's own and stay in the README with their statements. The smallest change: give §1.26, §3.6 and §§6.1–6.3 an `*In Tau Ceti:*` line naming these declarations; take the four `sorry` statements out of `Suggested.lean` (the local definitions can go with them, or be replaced by opening the library's names), with the docstring saying they are proved at the pins; and reword the sentence of the supplier contracts that says "Layer 3 supplies the explicitly ordered representative comparison" (line 1907), since the library now has it. This was decided by reading the three library files against `Suggested.lean`; their compiled files are not built on the reviewing host, so no probe was elaborated.

## C02 — Seven lines still cite EnriquesSurfaces by the labels E0–E1f, which no heading of that roadmap carries

The nine `*Needs:*` lines now say "EnriquesSurfaces §§1.1–1.6", but the routes beside them and the scope and contract paragraphs keep the old labels: "EnriquesSurfaces E1b–E1e" (line 68), "E1f" (lines 178, 188), "E1a" (lines 1007, 1780), "E0–E1f" (line 1853), and "E0 … E1a … E1b–E1e" (line 1890). The EnriquesSurfaces README has no heading or table with these labels (its sections are 0.1–0.3 and 1.1–1.6), so a reader cannot find them, and the same README now names one section in two ways.

By content the correspondence is E0 → §§0.1–0.3, E1a → §1.1 (canonical cover, Picard kernel, the lift for p > 2), E1b–E1e → §§1.2–1.5 (integral pairing and normal form), E1f → §1.6 (genus-one geometry, nef reduction). Writing those ids in the seven lines would settle it.

## N01 — Carried over, untouched text: §8.2a attributes `χ(L)=χ(L⊗ω_Y)` to the curve H

In the route of §8.2a (line 1764), "H makes h²(L) and h²(L⊗ω_Y) vanish and χ(L)=χ(L⊗ω_Y)" reads as if H gave the equality of Euler characteristics. H gives the two vanishings; the equality is Riemann–Roch with ω_Y numerically trivial. Splitting the sentence would make this clear.

## N02 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests

This pull request, #4856 and #3027 each add a §7.10.3 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §§2.3, 8.2, the Layer 8 Dependencies and two list entries). The description says so.

## N03 — Thirteen locators give a line of a text extraction, which a reader cannot resolve

Untouched text: for example "Lang1983 line 757" (line 528), "SCH23 lines 601–610" (line 609), "CDL2021 lines 28665–28696" (line 1780); the others are at lines 402, 410, 530, 619, 1013, 1079, 1682 and 1927. Each stands beside a theorem, section or page number, so dropping the line numbers loses nothing.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding and no small correction; its two format notes are accounted for.

- N01 — not repaired: line 1764 is unchanged. Written again as N01.
- N02 — stands as a note: §7.10.3 is still added by this pull request, #4856 and #3027. Written again as N02.

## Verified sound

### Adversarial table

The diff since `aa3a6a0` changes no statement. The first row is a statement the changed `*Needs:*` lines cite; the others are the statements C01 touches.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §0.4, Num(Y) ≅ U ⊕ E₈(−1), citing EnriquesSurfaces §§1.1–1.6 outside characteristic two | rank, parity, determinant, signature of U ⊕ E₈(−1) | rank 2 + 8 = 10; even; det = (−1)·(+1) = −1, unimodular; signature (1,1) + (0,8) = (1,9); SCH23 line 516 agrees | Sound; none |
| §1.26 `positive_cone_decomposition` | h = d = e + f in U (e² = f² = 0, e·f = 1) | h² = d² = 2, d·h = 2; d₁ = e, d₂ = f: squares 0, 0; e·h = f·h = 1 | Holds; library theorem identical (C01) |
| §3.6 `dyadic_square_classes` | x = 3; x = 0 excluded | 3/(−5) ≡ 3·3⁻¹ = 1 mod 8, a square: (e,a,b) = (1,0,1); 3/1 ≡ 3, 3/(−1) ≡ 5, 3/5 ≡ 7 mod 8, not squares | Holds, unique; library theorem identical up to implicit x (C01) |
| §6.2 `firstLattice_discriminant_group` | order from the determinant | library `det_firstGram`: −4, so order 4; exponent 2 with order 4 gives (ℤ/2)², not ℤ/4 | Holds; library has both conjuncts (C01) |
| §6.3 `secondLattice_discriminant_group` | D₈(−1) ⊕ U | det D₈(−1) = (−1)⁸·4 = 4, det U = −1, product −4; D₈ has discriminant group (ℤ/2)² (8 ≡ 0 mod 4) | Holds; library has both conjuncts (C01) |
| §1.10, two tame double fibres, citing EnriquesSurfaces §1.6 | canonical bundle formula with multiplicities 2, 2 | K ≡ −F + F₁ + F₂ with F = 2F₁ = 2F₂, so K = F₂ − F₁ and 2K = 0, K ≠ 0 | Agrees with §1.6 there ("their relation by K"); none |

The rows of the earlier reviews for statements this change does not touch stand as in the previous review, of `aa3a6a0`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2 | EnriquesSurfaces §§1.1–1.6 | yes, headings 1.1–1.6 at this head (lines 104–244) | yes: §1.1 proves the kernel of Pic → Num is {O, K} | characteristic ≠ 2 only, as the line says |
| §0.3 | EnriquesSurfaces §§1.1–1.6 | yes | yes: §1.1 H⁰(K) = 0, H²(O) = 0, χ(O) = 1; §§1.2–1.4 rank and cycle comparisons | |
| §0.4 | EnriquesSurfaces §§1.1–1.6 | yes | yes: §§1.2–1.5 integral pairing and normal form | route still says "E1b–E1e" (C02) |
| §1.1 | EnriquesSurfaces §§1.1–1.6 | yes | yes: §1.6 half-fibres, F² = 0 and the pencil of 2F | |
| §1.5 | EnriquesSurfaces §§1.1–1.6 | yes | yes: §1.6 effective-root reflection reduction to nef representatives | route still says "E1f" (C02) |
| §1.6 | EnriquesSurfaces §§1.1–1.6 | yes | yes: §1.6 existence of genus-one fibrations | route still says "E1f" (C02) |
| §1.10 | EnriquesSurfaces §§1.1–1.6 | yes | yes: §1.6 two tame double fibres in characteristic ≠ 2 and their relation by K | |
| §3.10 | EnriquesSurfaces §§1.1–1.6 | yes | yes: §1.1 connected étale canonical cover with K3 invariants | route still says "E1a" (C02) |
| §8.3a | EnriquesSurfaces §§1.1–1.6 | yes | yes: §1.1 projective W(k)-lift for p > 2 | route still says "E1a" (C02) |
| §0.2 | WeilConjectures §7.12 | yes, heading 7.12 "Numerical divisor descent and surface invariant comparisons" | yes: it defines the Enriques condition (numerically trivial canonical bundle, χ(O) = 1), nonclassical characteristic-two surfaces included | unchanged item |
| §0.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes, Layer R07.1 | yes: §R07.1.34 Oort–Tate classification of groups of prime order gives μ₂, α₂, ℤ/2 in characteristic two | cited by layer, not by section; unchanged item |
| §0.3 | WeilConjectures §7.12 and §§7.12–7.14 | yes, headings 7.12, 7.13, 7.14 | yes: §7.12 Enriques condition and invariant comparisons, §7.13 `b₁ = 0`, `b₂ = ρ = 10` | unchanged item |
| §0.3 | SchemeAndStackFoundations §§2.6, 2.20 | yes, headings 2.6 and 2.20 | yes: quasi-coherent cohomology; relative dualising module and Serre duality | unchanged item |
| §0.3 | SchemeAndStackFoundations §§2.2–2.4, 2.11, 2.15, 2.22 | yes, all six headings | yes: Leray, torsor classes, Kummer and Artin–Schreier sequences, étale cohomology, Brauer group | unchanged item |
| §0.4 | SchemeAndStackFoundations §§5.9–5.10 | yes, headings 5.9 and 5.10 | yes: surface intersection pairing; Riemann–Roch, Noether's formula, numerical equivalence, Hodge index | unchanged item |
| §0.4 | IntegralLattices, Layer 6, milestone 6A | yes, bold label 6A under Layer 6 | yes: an even indefinite unimodular lattice of signature (1, 9) is `U ⊕ E₈` up to sign | unchanged item |
| §1.1 | WeilConjectures §7.12 | yes | yes: the Enriques condition | unchanged item |
| §1.1 | SchemeAndStackFoundations §§5.9–5.10 | yes | yes: intersection numbers and Riemann–Roch on the surface | unchanged item |
| §1.5 | SchemeAndStackFoundations §§5.9–5.10 | yes | yes: intersection pairing and Riemann–Roch for the reflection reduction | unchanged item |
| §1.6 | SchemeAndStackFoundations §§5.9–5.10 | yes | yes: Riemann–Roch and Hodge index for an isotropic nef class | unchanged item |
| §3.10 | SchemeAndStackFoundations §§2.6, 2.20 | yes | yes: coherent cohomology and duality on the cover | unchanged item |
| §3.10 | K3SurfacesAndSymplecticBoundedness §§1.1–1.3 | yes, headings 1.1, 1.2, 1.3 | yes: §1.1 the predicate `IsK3`, §1.2 field extension, §1.3 projectivity | unchanged item |
| §8.3a | SchemeAndStackFoundations §§4.1–4.6 | yes, headings 4.1–4.6 | yes: lifting criterion, deformation functors, Schlessinger, obstruction theories, deformations of smooth schemes and line bundles | unchanged item |
| §8.3a | AdicSpacesPartIII F0.6, F0.7, F0.8 | yes, headings F0.6, F0.7, F0.8 | yes: coherent formal modules, Grothendieck existence, algebraization of morphisms | unchanged item |
| §8.3a | AdicSpacesPartIII R2.9 *smooth-formal-scheme*, R2.1 *adic-local-flatness-criterion* | yes, both labels under those headings | yes: smoothness of a formal scheme; flatness from flatness modulo powers of an ideal | unchanged item |
| §8.3a | K3SurfacesAndSymplecticBoundedness §§1.1–1.3 | yes | yes: the K3 predicate for the canonical cover | unchanged item |
| §8.3a | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes, Layer R07.1 | yes: groups of order two, as in §0.2 | cited by layer; unchanged item |

The remaining items of these nine lines are unchanged: the README at this head equals the README at `aa3a6a0` with "EnriquesSurfaces E1a–E1f" replaced by "EnriquesSurfaces §§1.1–1.6" and nothing else.

### Counts

- Change since `aa3a6a0`: README 9 lines replaced (one substitution, compared mechanically); the progress and status files are those of `main`; `Suggested.lean` unchanged. Against `main` the folder differs in the README (78 lines) and two docstring lines, as before; the merge base has `main`'s copy of the folder.
- Library declarations opened at the pin `f98bd9c`: 3 files (`Enriques/NumericalLattice.lean`, `Enriques/TenCurve.lean`, `Padics/SquareClassRepresentatives.lean`), 13 declarations compared with `Suggested.lean`, the two Gram matrices entry by entry.
- Cross-roadmap citations resolved at this head: EnriquesSurfaces §§1.1–1.6 (9 lines); AlgebraicModuliForArithmeticGeometry §7.10.3 (line 9457), FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 (line 8925), SmallRamificationAndAbelianVarietyBaseCasesPartII §§3.3, 4.2 (lines 485, 528), NeronModelsAndSemistableAbelianVarietiesPartII §2.9 (line 3909). D01's three supplier lines (569, 592; 1127) are still as deferred.
- Source locators: 1 checked (§0.4, SCH23 §4, p. 12: SCH23 lines 497–517 give even, unimodular, U ⊕ E₈ with negative definite E₈). The other fourteen sampled targets lie outside the changed passages.
- Elaboration of `Suggested.lean`: 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors, exit 0.
- Automatic checks, run again on this head: every text check zero; one note, the bare `import Mathlib`. Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No `gap:` token and no "must provide" in the README.
- Title and description, read in the live text in full: 35 + 2 + 4 + 6 + 4 + 1 + 2 = 54 closures, as the title says; 24 README files and five `Suggested.lean` files changed, as it says; its sentences about this roadmap (§8.2a, §8.4, the removed subsection, the pins, the two stale supplier paragraphs) agree with this head; it says #4628 is on `main` and `main` is merged in, which is the source of this round's change. The pull request's live head is two commits past `4afc439`; they change two other folders and not this one.
- Overlap check: read EnriquesSurfaces, K3Surfaces, K3SurfacesAndSymplecticBoundedness; nothing shared in the changed passages, which only cite EnriquesSurfaces for the case of characteristic ≠ 2. No open pull request drops an id this README cites; #5417 also changes this folder and merges cleanly, and the description's merge-order block names it.

Source independence: changed passages only; 0 passages compared (the changed README text is nine section ids; the other changed files are generated); largest share SCH23, as in the earlier reviews; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§3–7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §§1–6, read in an earlier review.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed.
- C01 was decided by reading: the compiled files of the three library modules are not built on the reviewing host, so the identity of the statements was not elaborated.
- The description's sentences about the mathematics of the other 23 folders were not checked beyond the counts above; each of those folders has a review of its own.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the pull request's 23 other roadmap folders as not being supplier additions; they are the pull request's own folders, each with its own review, and the diff against `main` touches nothing outside the roadmap folders.

## Source issues

- none

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; the Layer 5 exclusions are called "a new proof target" (line 1332), with no source cited that proves them.
