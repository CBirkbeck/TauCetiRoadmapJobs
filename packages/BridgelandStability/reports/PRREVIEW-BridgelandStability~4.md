# Review of BridgelandStability (pull request #3351 at aea865a)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 26 lines changed since `06b2f2f`: the change only re-breaks lines (three Lean lines brought under 100 characters, four code spans of the README no longer split across a line break), no statement changed, and the file elaborates with `sorry` as the only warning. The previous review had no findings; its one small correction (unused hypotheses on the action of `ℂ`) and one of its two format notes (a locator) are not taken up and are repeated below, neither blocking. For the human reviewers: the same licence remark and the same unread source as before.

## C01 — The action of `ℂ` is stated with three hypotheses it does not use

`exists_complexAddAction` (`Suggested.lean`, line 229) carries `[Module.Free ℤ Λ]`, `[Module.Finite ℤ Λ]` and `[IsTriangulated C]`, so an implementer reads it as a statement about finite-rank lattices on triangulated categories, while §6.2 of the README builds the action already on `PreStabilityCondition v`. None of the three is needed: for `E ∈ P(φ + Re l)` one has `exp(−iπl) · m e^{iπ(φ + Re l)} = m e^{π Im l} e^{iπφ}` with `m e^{π Im l} > 0`; the family `φ ↦ P(φ + Re l)` satisfies the slicing axioms with the same Harder–Narasimhan filtrations (phases lowered by `Re l`); and `(c • Z)_ℝ = c · Z_ℝ` for `c ≠ 0` has the same kernel, so the same `Q` works. The module docstring says the triangulated hypothesis is on every headline on purpose (Convention 1), so this is the author's choice; if it stays, a clause in the docstring saying that the statement holds for every `Λ` and every pretriangulated `C` would tell the implementer so. Dropping the three binders from this one theorem would do the same.

## N01 — The extension-closure description of `P(I)` has two different locators

§0.3 (README, line 198) gives "the paragraph after Definition 3.3" and the docstring of `Slicing.interval` (`Suggested.lean`, line 110) gives "the paragraph before Lemma 3.4". The passage is the second paragraph after Definition 3.3, the one directly before Lemma 3.4 (Bridgeland 2007, arXiv v3, p. 11); the docstring's locator is the exact one.

## Previous findings

The previous review (of `06b2f2f`) had no finding (no R-numbered remark). Its other remarks:

- C01 (unused hypotheses of `exists_complexAddAction`) — not repaired: line 229 still reads `theorem exists_complexAddAction [IsTriangulated C]` under `variable [Module.Free ℤ Λ] [Module.Finite ℤ Λ]`, docstring unchanged; repeated as C01 above.
- N01 (three Lean lines over 100 characters) — repaired: the docstring of `exists_tStructure` and the signatures of `chargeTopology` and `isCoveringMap_Z_restrict` are re-broken; the longest line of the file is now at most 100 characters.
- N02 (two locators for the extension closure) — not repaired: README line 198 still says "the paragraph after Definition 3.3"; repeated as N01 above.

The repair introduced no new problem: the statements are token-for-token those of `06b2f2f`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `exists_tStructure` (docstring re-broken) | `a = 0` on the slicing of a bounded heart `A`; `ge 1` | `le 0 = P(>0)`, heart `P((0,1]) = A`; `ge 1 = P(≤ a)`, and `Hom(P(>a), P(≤a)) = 0` by phase order | true; elaborated type keeps `[IsTriangulated C]` | none |
| `chargeTopology` (signature re-broken) | `Λ = 0`; `Λ = ℤ` | one point; `Z ↦ Z(1)` is a bijection to `ℂ` and the induced pointwise topology is that of `ℂ` | elaborated type `(Λ : Type) → [AddCommGroup Λ] → TopologicalSpace (Λ →+ ℂ)`, unchanged | none |
| `isCoveringMap_Z_restrict` (signature re-broken) | `Λ = 0`; `σ.Z ∈ U` | `Hom(0, ℂ)` a point, `negDefKernelCharges Q` is everything (no `x ≠ 0`), `U` a point; `hσ` puts `σ.Z` in `negDefKernelCharges Q`, so `U ≠ ∅` | elaborated type has `Module.Free`, `Module.Finite`, `IsTriangulated`, `σ`, `Q`, `hσ` in that order, as before | none |
| Convention 1 (code span split in two) | the two spans against the `variable` line of `Suggested.lean` | six binders, same order: `Category`, `Preadditive`, `HasZeroObject`, `HasShift C ℤ`, additive shifts, `Pretriangulated` | agrees | none |
| §2.1 Check, quiver `1 → 2` (span rejoined) | `Z(S₁) = −1 + i`, `Z(S₂) = 1 + i`; exchanged | `Z(P₁) = 2i`: phases `1/4 < 1/2 < 3/4`, sub `S₂` of smaller phase; exchanged: `φ(S₂) = 3/4 > 1/2`, HN `0 ⊂ S₂ ⊂ P₁` | true | none |
| §7.2 tilt of a stability condition (spans rejoined) | `b ∈ (0,1)`; action formula with `l = b` | `Hom(P((b,1]), P((0,b])) = 0`; tilt heart is extensions of `P((0,b])[1] = P((1,b+1])` and `P((b,1])`: `P((b,b+1])`; `(b·σ).P((0,1]) = σ.P((b,b+1])` | true; agrees with `exists_complexAddAction` (`P'φ = P(φ + Re l)`) and §7.1 (`H⁻¹ ∈ F`, `H⁰ ∈ T`) | none |
| `exists_complexAddAction` (touched by C01) | ray; `l = 1`; `l = 2` | `e^{−iπl} m e^{iπ(φ + Re l)} = m e^{π Im l} e^{iπφ}`; `l = 1`: `(−Z, P(φ+1))`, the shift; `l = 2`: `(Z, P(φ+2)) ≠ σ` | true; needs none of `Free`, `Finite`, `IsTriangulated` | C01 |

The rows for the untouched statements stand as in the previous review, of `06b2f2f`.

- Source locators checked against the text in this round: none new; the diff changes no locator and no cited statement. The 31 of the previous review stand.
- Library declarations: none newly cited; the pins did not change.
- Cross-roadmap citations: the diff touches none; the tool's list of citations found nowhere is empty. The six Lean names it lists as found nowhere are the three declarations the README says are on Tau Ceti's main branch and not at the pin, `TauCeti.RankDegree` (likewise), and two proposed names the README marks as its own notation.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four warnings, all `declaration uses sorry` (lines 128, 202, 216, 229, theorems only); no `set_option`, imports `Mathlib` and one `TauCeti` module. Elaborated types of the three re-broken declarations compared with the README: unchanged.
- Automatic checks: all passed on this head. One-tactic probe: not repeated, since no statement changed; the result at `06b2f2f` (nothing closes) stands.
- Pull request text read against this head: no sentence contradicted; the change (line breaks) alters nothing it describes. Files changed outside the folder: none.
- Form: no Lean line over 100 characters; no README code span is split across a line break.

Overlap check: read StableInfinityCategories, PrestableInfinityCategories, GrothendieckEulerForms; nothing shared. As in the previous review, the one shared object found by search, torsion theories and the tilt, is owned by EtaleDualityAndPerverseSheaves §2.3, which this roadmap cites. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages compared with 1 source (Bridgeland 2007), none shared (the diff changes line breaks, not wording); largest share Bridgeland 2007, 21 of 48 locators; contents not compared again (no layer added, removed or reordered). Happel–Reiten–Smalø could not be read.

Research link: The headline is the deformation theorem of Bridgeland (2007, Theorem 1.2) in the effective form of Bayer–Macrì–Stellari (2016, Proposition A.5) and Bayer (2019, Theorem 1.2); Layer 7 is the wall-and-chamber input of Bridgeland's K3 paper (2008, §9). Rests on the README's references and the texts read.

## Not verifiable

- Happel–Reiten–Smalø, Chapter I, Proposition 2.1 (AMS Memoir 575): no legal copy found; as before, the statement it is cited for was checked against Huybrechts 2014, Proposition 1.17 and the sentence after it.
- Kontsevich–Soibelman, §§1.2 and 2.1: not opened; cited only for the origin of the support property.
- Ownership against open pull requests was checked through the roadmap search tools at their indexed heads.

Automatic checks set aside as false positives: the comparison of elaborated signatures reports the section binders of 13 declarations as dropped, although each elaborated type shows them; it compares the source spelling `[Category.{v} C]` with the printed `CategoryTheory.Category.{u_1, u_2} C`.

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section names the author's own repository derived-alg-geo-lean (MIT/Apache-2.0). Its `Slicing` structure (`Weak/Foundation/Slicing.lean`) has the same six axioms as `TauCetiRoadmap/BridgelandStability/Suggested.lean` lines 97–104, with different field names and a different `HNFiltration`.
- **Not tested.** Happel–Reiten–Smalø (AMS Memoir 575) could not be read; its one locator (§7.1) was checked only through Huybrechts' notes.
