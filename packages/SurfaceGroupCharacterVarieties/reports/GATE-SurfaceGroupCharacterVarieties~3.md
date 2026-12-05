# GATE-SurfaceGroupCharacterVarieties~3: answers to the AI review of 9ec6e91

One comment (CBirkbeck, 2026-12-05T21:54:47Z) carries the AI review PRREVIEW-SurfaceGroupCharacterVarieties~8
of head 9ec6e91. The review makes seven points, numbered here as follows:

- H01: finding F01;
- H02 and H03: small corrections C01 and C02;
- H04 and H05: format notes N01 and N02;
- H06: the source misprint;
- H07: the "Not verified" remark on the Fricke–Vogt and Horowitz attributions.

Some of these points had already been repaired in 5a93503, which answered an earlier comment on
the same head. The repairs of this round are commit b4d1e0b on the pull-request branch (not pushed).
Line numbers refer to b4d1e0b.

## H01 (CBirkbeck) — applied

`Suggested.lean` now states the Fricke–Klein presentation (lines 139–177; added in 5a93503):
- `tripleTraceCoords` and `frickeKlein`, both with real bodies;
- the relation half `frickeKlein_dvd_iff`: `frickeKlein K ∣ P ↔ ∀ A B C : SL(2, K), eval (tripleTraceCoords A B C) P = 0` over a field of characteristic zero, which is the review's form;
- the generation half `exists_eval_eq_eval_tripleTraceCoords`, in the form the review suggests on
  points.

The module docstring (lines 32–34) now lists the presentation among the stated headlines, and the
claim that it is not statable is gone. README §0.3 (lines 340–348) names all four declarations.

## H02 (CBirkbeck) — applied

The locator-less `Horowitz1972` and `Magnus1980` were removed with their References entries (in
5a93503). The `SL₂` presentation is now cited where Goldman states it. README line 338, old:
"(Goldman2009, §5.1, over `ℂ`)". New: "(over `ℂ`: Goldman2009, §1, and §5.1, the equation after
(5.1.3); the passage to every field of characteristic zero, and the `GL₂` form below, rest on the
proof sketch)". The two `Suggested.lean` docstrings (lines 154 and 170) now read "over `ℂ`,
Goldman2009, §1 and §5.1".

## H03 (CBirkbeck) — applied

README lines 363–369 replace the generic-stabilizer step with the review's route. Old: "the
invariant ring is a domain of dimension `3 · 3 − 3 = 6` (the generic stabilizer of a triple is the
centre `±1`), so the kernel … is a prime of height one". New:
- `O(SL₂³)` is a domain;
- `x_1, …, x_23` are algebraically independent in it, because the trace map `SL₂³ → 𝔸⁶` is onto
  over an algebraically closed field (Goldman2009, Proposition 5.1.1);
- so the kernel is a prime meeting `K[x_1, …, x_23]` in zero, and has height at most one, because it
  localizes to a prime of `K(x_1, …, x_23)[x_123]`.

The same defect was repaired in the `GL₂` sentence (lines 375–381). Old: "dimension `12 − 3 = 9`".
New: the nine traces, determinants and pair traces are algebraically independent, by scaling each
`X_i` by `√det X_i`. The *Needs:* line (lines 399–402) and the Mathlib contract (line 2577) now list
the two Mathlib lemmas the route uses, `IsLocalization.height_map_of_disjoint` (`Mathlib/RingTheory/Ideal/Height.lean`, line 376) and `Ideal.eq_span_singleton_of_height_eq_one` (same file, line 496).

## H04 (CBirkbeck) — applied

The supplier contract was repaired in 5a93503 (README line 2777). Old: "Layer 10, added by that
roadmap's open revision, which merges first: …". New: "Layer 10: §10.6 …". The README no longer
mentions merging.

## H05 (CBirkbeck) — applied differently

The four citations of this place now share one wording, "the paragraph after Definition 1.1.1".
Line 732 already had it, and lines 1208, 2225 and 2239 changed from "the remark after". The
review's wording "remark" was not used because LandesmanLitt2024 has no remark there: Definition
1.1.1 is followed by an unnumbered paragraph ("Note here that …", LandesmanLitt2024 lines 45–50).
The paper's numbered remarks start at Remark 1.2.2 (line 106), so "the remark after Definition
1.1.1" sends a reader looking for a Remark 1.1.2 that does not exist.

## H06 (CBirkbeck) — answered

README §0.5, line 495, already records the misprint and its correction ("Goldman2009, §5.7, whose
term printed `t₁₃ t₂ t₂₄` reads `t₁₃ t₂₄`"), so no edit was needed. The corrected identity, with the
term `− t₁₃ t₂₄`, held on 200 of 200 random quadruples in `SL₂(𝔽_1000003)`.

## H07 (CBirkbeck) — answered

"Fricke–Vogt" and "Horowitz" are names of results, and the statements they label carry locators:
- §0.5 item 1 (line 462): Goldman2009, Theorem A of the introduction and §2.2; Vogt1889, n° 2;
- §0.5 item 2 (line 467): Goldman2009, §5.7, where the reduction to products of distinct
  generators in increasing order is stated.

The overview carries no locators, by the README's form.

## Suggested.lean: signatures

This round changed only two docstrings in `Suggested.lean` (lines 154–157 and 169–172), so no
signature changed. The job's elaborated signatures of the current declarations apply: 49
declarations, none with a dropped binder. They were compared with README §0.3 for the four Layer
0.3 declarations:
- `exists_eval_eq_eval_tripleTraceCoords : ∀ {K} [Field K] [CharZero K] f, (∀ g A, eval (g A g⁻¹ entries) f = eval (A entries) f) → ∃ P, ∀ A, eval (A entries) f = eval (tripleTraceCoords (A 0) (A 1) (A 2)) P`;
- `frickeKlein_dvd_iff : ∀ {K} [Field K] [CharZero K] P, frickeKlein K ∣ P ↔ ∀ A B C, eval (tripleTraceCoords A B C) P = 0`.

Each matches the README: a field of characteristic zero, conjugation by `SL₂(K)`, the same
coordinate order. No `#check` was re-run, because no type changed.

## Ownership

No new object was introduced. The four Layer 0.3 declarations had already been checked for
ownership in 5a93503: no roadmap on main or in an open pull request, and neither pinned library,
declares a Fricke–Klein polynomial or trace coordinates of triples. The two Mathlib lemmas added to
*Needs:* are cited, not restated.

## Adversarial pass (statements changed this round)

Exact arithmetic: rational fractions for the ranks, `𝔽_1000003` for the identity.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 locator: Goldman's principal ideal is the Fricke–Klein polynomial | Goldman2009 §1, `Φ` (lines 207–217), against `frickeKlein` | `Φ = x₁₂₃² − (x₁x₂₃ + x₂x₁₃ + x₃x₁₂ − x₁x₂x₃)x₁₂₃ + Q`, term by term (8 cubic or quartic terms, 7 squares, `−4`) | equal | locator added |
| `x_1, …, x_23` algebraically independent on `SL₂³` | Jacobian of the 6 trace maps along `sl₂³` at 3 random points of `SL₂(ℚ)³` | rank `6, 6, 6`; with `tr ABC` added, rank `6, 6, 6` | independent; exactly one relation | route changed |
| `GL₂`: three traces, three determinants and three pair traces algebraically independent on `M₂³` | Jacobian at 3 random points of `M₂(ℤ)³` | rank `9, 9, 9`; with `tr ABC` added, `9, 9, 9` | independent; one relation | route changed |
| Fricke–Klein polynomial in the kernel (kernel nonzero) | coordinates of the README triple `(2,2,3,3,4,4,7)` | `P = 13`, `Q = 42`, `49 − 91 + 42 = 0` | holds | none |
| "height at most one" for a prime meeting `K[x_1, …, x_23]` in zero | degenerate: zero ideal; the kernel | zero ideal: height `0`, contains no irreducible, excluded by "nonzero"; kernel: nonzero (row above), localizes to a nonzero prime of a PID, height `1` | holds | "nonzero" added |
| height-one prime containing an irreducible element is principal | Mathlib at the pin | `Ideal.eq_span_singleton_of_height_eq_one` needs `height = 1` and `Prime x`; irreducible implies prime in the UFD `MvPolynomial` (`Mathlib/RingTheory/Polynomial/UniqueFactorization.lean`, line 117) | matches | *Needs:* added |
| surjectivity over an algebraically closed field (Goldman2009, Prop. 5.1.1) | proof read, lines 2692–2881 | linear algebra, plus a degree-two polynomial with leading coefficient `2 − κ ≠ 0` being onto; reducible case by explicit triangular matrices; no analysis | algebraic | cited as over `ℂ` |
| `GL₂` scaling reduction | `X = (2A, 3B, C)` for the README triple | `tr X₁ = 4`, `det X₁ = 4`, `tr X₁X₂ = 6 · 3 = 18`, `tr X₂X₃ = 3 · 4 = 12` | as stated | none |
| H05 locator | LandesmanLitt2024 lines 45–50, 106 | Definition 1.1.1, then the unnumbered paragraph "Note here that …"; first numbered remark Remark 1.2.2 | "paragraph" is accurate | wording unified |
| H06 corrected four-matrix identity | 200 random quadruples in `SL₂(𝔽_1000003)` | `2 tr ABCD` equals the polynomial with `− t₁₃ t₂₄` in 200 of 200 | holds | none |

## Sources

No source was fetched and no `needs-references.toml` was written. Goldman2009 and LandesmanLitt2024
were read from the cached texts. In Goldman2009, the introduction is at lines 193–217, §5.1 and
Proposition 5.1.1 at lines 2512–2625 and its proof at lines 2692–2881. In LandesmanLitt2024,
Definition 1.1.1 is at lines 45–50.

## Build and gate

`lake build TauCetiRoadmap.SurfaceGroupCharacterVarieties.Suggested`: `Build completed successfully
(18606 jobs)`, with 31 `declaration uses sorry` warnings and no other diagnostic.

Gate at b4d1e0b: `gate SurfaceGroupCharacterVarieties: set_option=0 blob=0 latex=0 tex=0 prnum=0
sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0
no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0
stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`

Dependency check: `depcheck: 49 roadmaps, 238 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
SchurWeyl Layer 10 is still defined only by SchurWeyl's open revision, which must merge first, as
the previous report recorded. Nothing about that changed this round.
