# Review of OcneanuRigidity (pull request #6725 at 7906e4f)
**Verdict:** accepted

**Summary.** An incremental re-review of the 127 lines changed since `ccec213`, all in section 1.9 and its reference entry. The one finding of the previous review is repaired: 1.9 is now stated for a monoidal functor `F : C ⥤ D` with C rigid, object by object, with the subcategory inclusion as a special case; both mate formulas, the new C₃ Check and the source locators were recomputed and hold, and the three statements elaborate at the pin. No finding remains; there is one small correction and no format note, none blocking, and nothing is left for a human to decide.

## C01 — The needs line of 1.9 reads as if `CategoryTheory.Functor.mapExactPairing` were Mathlib's; it is Tau Ceti's

The needs line (line 402–403) lists "Mathlib left and right exact pairings, `CategoryTheory.Functor.mapExactPairing` and monoidal coherence", after a semicolon that closes the Tau Ceti items. The declaration is in the pinned Tau Ceti, `TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean` (it requires `[F.Monoidal]`), and the pinned Mathlib has no declaration of that name; this README's own list "From Tau Ceti" already places it there. A reader who looks for it in Mathlib finds nothing. Moving the name before the semicolon, with the other Tau Ceti declarations, settles it.

## Previous findings

- R01 — repaired: "Let `F : C ⥤ D` be a monoidal functor, with C rigid and D monoidal … assume only that its underlying object X has the dual being lifted in D"; the inclusion B → A is kept as the specialization, marked as the source's statement.
- C01 — repaired: the needs line names §§1.1–1.2, `Functor.RelativeCenter`, `forget` with its `Faithful` and `Monoidal` instances and `centerEquiv`; the first Check names `Center.hasRightDual` and `Center.rigidCategory`. One name is attributed to the wrong library (C01 above).
- C02 — repaired: the C₃ Check gives ω⁻¹·ω = 1 for the correct R-mate and ω² ≠ 1 for the wrong one, and the same for L; the C₂ Check now says it does not distinguish the directions.
- N01 — repaired: the entry [TVGC] gives the arXiv version, the published citation and the locators §2.3 and §4.2.
- N02 — repaired: both composites are indented code blocks.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.9, half-braiding of R for general F | types with η : 𝟙 → X ⊗ R, ε : R ⊗ X → 𝟙, σ_Y : X ⊗ F Y → F Y ⊗ X | R⊗FY → R⊗FY⊗X⊗R; σ_Y⁻¹ : FY⊗X → X⊗FY; ε leaves FY⊗R | well typed; at F = 𝟭 it is the pinned `HalfBraiding.rightDualβHom` | none |
| 1.9, inverse half-braiding of L | η : 𝟙 → L ⊗ X, ε : X ⊗ L → 𝟙 | FY⊗L → L⊗X⊗FY⊗L; σ_Y : X⊗FY → FY⊗X; ε leaves L⊗FY | well typed; in a braided category equals c_{L,Y}⁻¹ (L stays over Y) | none |
| 1.9, objectwise statements and rigidity | probe statements for `F.RelativeCenter` with `[RigidCategory C]`, `[F.Monoidal]`, `ExactPairing X.obj R`, resp. `ExactPairing L X.obj`, resp. `[RigidCategory D]` | all three elaborate, `sorry` the only warning; no extra instance needed | README generality equals what can be written | none |
| 1.9, "needs F monoidal, not merely lax" | `Functor.mapExactPairing` at the pin | signature requires `[F.Monoidal]`; the carrier itself is defined for `[F.LaxMonoidal]` | true | none |
| 1.9, C₃ Check | Vec(C₃), X = (δ_g, χ), χ(g) = ω | R: χ⁻¹(g)·χ(g) = ω⁻¹·ω = 1; wrong mate ω·ω = ω² ≠ 1. L: inverse ω, half-braiding ω⁻¹, product 1; wrong ω·ω = ω² | true and discriminating | none |
| 1.9, first Check | F = 𝟭 C | `centerEquiv : Center C ≌ (𝟭 C).RelativeCenter`; `Center.hasRightDual` under `LeftRigidCategory C`; left duals of the centre from its braiding | declarations exist with these types; comparison has content for L | none |
| 1.9, C₂ Check | sign character against trivial representations | interchange is the flip, own inverse; (−1)² = 1 | true; says itself that it does not discriminate | none |
| 1.9, naming against the source | [TVGC] §2.3 | source's left dual: ev : ∨X ⊗ X → 1, coev : 1 → X ⊗ ∨X; Mathlib's Xᘁ: ε : Xᘁ ⊗ X → 𝟙 | "opposite left/right names" true | none |
| 1.9, inclusion case against the source | [TVGC] §4.2 | source: C rigid, D a monoidal subcategory stable under left and right dualities ⇒ Z(C;D) rigid, printed p. 12, before (18); no functor form | locator, hypotheses and "not stated in that source" agree | none |
| 1.9, needs line | `mapExactPairing` | defined in the pinned Tau Ceti, absent from the pinned Mathlib | misattributed | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `ccec213`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.9 | no other roadmap (§§1.1–1.2 of this roadmap, Tau Ceti and Mathlib) | n/a | n/a | §§1.1 and 1.2 exist under these ids; the five named declarations exist at the pin |

- Source locators checked against the text: 4 ([TVGC] §2.3 on printed pp. 4–5, TVGC lines 188–213; §4.2 rigidity sentence on printed p. 12, TVGC lines 634–636; formula (18), TVGC line 639; published citation as the previous review verified it). The seeded sample does not fall in the changed text.
- Library declarations opened at the pin: `Functor.RelativeCenter`, `RelativeCenter.forget` with `Faithful` and `Monoidal` (`TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean`); `RelativeCenter.centerEquiv` (`.../Relative/Functoriality.lean`); `HalfBraiding.rightDualβHom`, `Center.hasRightDual`, `Center.rigidCategory` (`.../Center/Rigid.lean`); `Functor.mapExactPairing` (`TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean`).
- Cross-roadmap citations resolved: the consumers of §1.9, GradedCentresAndHQFTComparison §0.2 (this pull request; it cites the objectwise functor form "specialized to this inclusion") and BraidedFusionAndModularData §5.2 (open), both consistent with the head.
- Record against the merge base: 89 lines added, none removed; no layer or item removed, renumbered or retitled; 1.9 stands after 1.8, before the layer's Examples; no fingerprint changes.
- Automatic checks: all passed. Dependency check: `depcheck: 163 roadmaps, 907 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against fb53e3105924`. `Suggested.lean` is unchanged and elaborates with `sorry` the only warning. No change outside the two roadmap folders of the pull request.
- Pull request text: the description states the functor form of §1.9, the kept title and id, the C₃ controls, the named declarations and the reference entry; nothing it says of this folder is contradicted by the head.
- Filed text: none found.

Overlap check: read PivotalSpherical, PresentationsOfMonoidalCategories, BraidedFusionAndModularData; duals of the ordinary centre are the pinned library's, duals in the relative centre are owned here alone; nothing shared.

Source independence: 5 passages compared with 2 sources ([TVGC] §§2.3, 4.2; the module docstring of the pinned `Center/Rigid.lean`), none shared beyond the displayed composites, which are formulas; changed passages only; arrangement not compared (no layer added, removed or reordered).

Research link: Ocneanu rigidity and its Davydov–Yetter form (Etingof–Nikshych–Ostrik 2005; Gainutdinov–Haferkamp–Schweigert 2023), from the README; the added 1.9 is the rigidity of relative centres that Turaev–Virelizier (2013) use for graded centres, from the source read.

Scope: mainstream mathematics — the added statement is in Turaev–Virelizier, J. Pure Appl. Algebra 217 (2013), 1895–1941 (venue from the Crossref record; text read on arXiv); the roadmap's headlines rest on Ann. of Math. 162 (2005) and Adv. Math. 414 (2023) as its reference list gives them; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of Turaev–Virelizier was not read; §2.3, §4.2 and the printed pages were checked in arXiv:1208.5696v1, the version 1.9 cites.

## Source issues

- none

## For the human reviewers

- none
