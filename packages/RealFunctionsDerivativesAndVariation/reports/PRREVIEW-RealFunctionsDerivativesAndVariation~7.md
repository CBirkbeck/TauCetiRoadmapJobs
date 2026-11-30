# Review of RealFunctionsDerivativesAndVariation (pull request #2971 at 02288e1)

**Verdict:** accepted

**Summary.** Accepted: the 21 changed lines replace the out-of-date sentence that no roadmap on main consumes this one by a paragraph naming NonabsoluteIntegration, and name it under *Beyond this roadmap*; this repairs the previous review's one small correction, and no statement or line of `Suggested.lean` changes. No finding; one small correction (the image estimate of 3.1 is said to serve the `ACG*` characterization, where the consumer uses it for uniqueness) and no format note. As before, none of the cited books could be read legally, so no locator is verified; that, the licence of the prior formalization and the scope are left to the human reviewers.

## C01 — The image estimate of 3.1 serves the uniqueness theorem of NonabsoluteIntegration §3.2, not the characterization of `ACG*` functions

*Downstream consumers* (line 714) says the consumer uses "the image estimates of 3.1 and property (N) of 4.3 (for the characterization of `ACG*` functions in its §3.2)". A reader who follows the pointer finds that only property (N) enters that characterization. In NonabsoluteIntegration on main, §3.2, the proof route applies the image estimate, with bound `0`, to the set where `F` has derivative `0` in the proof of uniqueness (README lines 357–360), and its supplier contract says so: "property (N) of §4.3 there for §3.2; and the image estimate of §3.1 there … for uniqueness in §3.2" (lines 646–649).

The smallest change: "property (N) of 4.3 (for the characterization of `ACG*` functions in its §3.2) and the image estimate of 3.1 (for uniqueness in its §3.2)". No stated result is affected.

## Previous findings

The previous report, of `4d41a12`, had no finding (R) and no format note (N); its one small correction is accounted for here.

- C01 (previous) — repaired: "[NonabsoluteIntegration](../NonabsoluteIntegration/README.md) consumes the Dini derivatives of 1.1 … and the image estimates of 3.1 and property (N) of 4.3"; *Beyond this roadmap* names and links it; the description reads "NonabsoluteIntegration (main)". The repair's one inexact clause is C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 `volume_image_le_of_abs_deriv_le`, cited by the changed paragraph, as the consumer uses it (`K = 0`) | `f` constant, `A = ℝ`; `f = id`, `A = [0,1]`, `K = 1`; `K = 0`, `λ(A) = ∞` | left `λ({c}) = 0`, right `0 · ∞ = 0` in `ℝ≥0∞`; left `1`, right `1 · 1 = 1`; Lean: `volume (f '' A) ≤ K * volume A`, `K : ℝ≥0` | true in each; the `K = 0` use in the consumer's uniqueness proof is covered | none |
| "its §4.1 lemma … which 2.2 here does not state" (2.2 `monotoneOn_of_upperRightDini_nonneg`) | `f = 0` on `[0,1)`, `−1` at `1`; `f = 0` on `[−1,0]`, `−1` on `(0,1]` | first: `D⁺f = 0` on `(0,1)`, `f` not monotone, `f` discontinuous at `1`, so 2.2 does not apply; second: right quotient at `0` is `−1/h → −∞`, `D⁺f(0) = −∞ < 0` | 2.2 needs continuity and bounds `D⁺`; the consumer's lemma has two-sided lower hypotheses and no continuity: different statements, one owner each | none |
| 4.3 `HasLusinN`, cited by the changed paragraph, against the consumer's local copy | both bodies read | here: `∀ t ⊆ s, volume t = 0 → volume (f '' t) = 0`; there, in namespace `TauCetiRoadmap.NonabsoluteIntegration`: the same body | agree; no fully qualified name declared twice | none |
| Changed paragraph against NonabsoluteIntegration on main | each clause | Dini derivatives: its §2.1 proof route, §3.2 proof route, §4.1 definitions and *Needs*; property (N): §3.2; image estimate: uniqueness in §3.2; ownership of its §4.1 lemma: its scope section; Layer 7: its *Beyond this roadmap* | true except the purpose given for the image estimate | C01 |

The rows of the earlier reviews stand for every untouched statement, as in the previous review, of `4d41a12`; the diff changes no statement and no line of `Suggested.lean`.

- Source locators checked against the text: 0; the diff adds or changes no locator.
- Library declarations opened at the pin: 0 new; the changed text names none.
- Cross-roadmap citations resolved: 2 (both to NonabsoluteIntegration, read on main: its §§2.1, 3.2, 4.1, Layer 4, its scope section, supplier contract and *Beyond this roadmap*); none unresolved. The folder is on main and not on this branch, so the relative link resolves after the merge.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new links name a consumer, not a supplier; *From other roadmaps* is unchanged.
- Elaboration of `Suggested.lean`: exit 0, 50 `sorry` warnings and no other warning or error; `import Mathlib` plus one Tau Ceti module, no `set_option`; nothing changed outside the roadmap folder.
- Automatic checks: all pass except the one set aside below.
- Seeded sample: none of the fifteen targets falls in the changed passages (§§1.1, 3.1 and 4.3 are only cited by them); their locators are not verifiable.
- Pull request text: the title and description agree with this head, including "NonabsoluteIntegration (main) consumes §§1.1, 3.1, 4.3" and the counts (62 declarations, 50 with `sorry`).

Overlap check: read CantorSetAndCompactMetricSpaces (open; list only, the change adds no object it could share), NonabsoluteIntegration, GeometricMeasureTheory and Isoperimetry (main). NonabsoluteIntegration consumes the Dini derivatives, property (N) and the image estimates, names this roadmap as their owner, and owns its own §4.1 monotonicity lemma and the integrals; density and Lebesgue's density theorem are owned by GeometricMeasureTheory G5 and cited here; nothing else shared.

Source independence: changed passages only; 2 passages compared with 0 sources, because none of the cited texts could be read legally (the two passages were compared with NonabsoluteIntegration's README instead: no shared sentence); largest share Bruckner, about 30 of 86 locators; its table of contents could not be read. No layer was added, removed or reordered.

Research link: Layers 1–4 and 7 are prerequisites of the descriptive theory of the Denjoy, Perron and Henstock–Kurzweil integrals, planned in the roadmap NonabsoluteIntegration, which cites §§1.1, 3.1, 4.3; Layers 5 and 7 of the Zahorski classes (Bruckner, 1978, Chapter VI). Rests on the README and on that roadmap's text.

## Not verifiable

- Every locator into Bruckner, Thomson, Hewitt–Stromberg, Benedetto–Czaja, Kechris and Kharazishvili, including all fifteen sampled targets: the texts are paywalled and not held locally.
- Every locator into Leoni, Bourbaki and Stein–Shakarchi: no legal copy found.
- That Thomson's Example 9.2 refers to Goffman–Neugebauer–Nishiura 1961, and the page range 497–506 of that article: Thomson is paywalled, and the bibliographic record has no page field.
- The content of the proposed Mathlib file named under *From Mathlib*: it is not in the pinned Mathlib.

Automatic checks set aside as false positives: the report of a section comment with no declaration under it, for the closing block of `Suggested.lean`, which holds only `#check` lines pinning library declarations, as is allowed.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bruckner, *Differentiation of Real Functions* (1978), has the largest share of the locators (about 30 of 86). Neither its text nor its table of contents could be read; wording and arrangement were compared with no source.
- **Licence.** README, *Prior formalization*: §§1.1, 2.1, 3.2, 5.1, 7.1 start from the author's Lean project CKMA (github.com/bjbraams/lean-CKMA, Apache 2.0 by the README's statement). `Suggested.lean` was not compared with its files.
- **Scope.** The sources are textbooks and monographs of 1975–2017 and one article of 1961 on classical real analysis; the only consumer found is NonabsoluteIntegration, on main, by the same author.
