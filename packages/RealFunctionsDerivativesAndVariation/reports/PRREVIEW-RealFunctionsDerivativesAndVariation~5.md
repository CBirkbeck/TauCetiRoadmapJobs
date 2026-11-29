# Review of RealFunctionsDerivativesAndVariation (pull request #2971 at 4d41a12)

**Verdict:** accepted

**Summary.** Accepted: the six changed lines add the primary reference for the failure of normality of the density topology (§7.3 and the References), which answers the previous review's question, and they change no statement. No finding; one small correction (the sentence that no roadmap on main consumes this one is out of date, since NonabsoluteIntegration is now on main) and no format note. As before, none of the cited books could be read legally, so no locator is verified; that, the licence of the prior formalization and the scope are left to the human reviewers.

## C01 — "No roadmap on main consumes this one" no longer holds: NonabsoluteIntegration is on main and consumes §§1.1, 3.1, 4.3

A reader of *Downstream consumers* (line 712) is told that the consumer on nonabsolute integration is only intended, and *Beyond this roadmap* (line 841) lists it as "A separate roadmap; it consumes Layers 1–4 and 7" without naming it. NonabsoluteIntegration is now on main: its README names this roadmap as owner of the Dini derivatives, the monotonicity criteria, property (N), Banach–Zarecki and the image estimates (its scope section, lines 591–595), and its `Suggested.lean` carries local copies of the four Dini derivatives and of `HasLusinN` in its own namespace (lines 21–23, 72–96), so no name is declared twice.

The smallest change: in line 712, replace the first sentence by one naming the consumer, for example "NonabsoluteIntegration consumes the Dini derivatives of §1.1, the image estimates of §3.1 and property (N) of §4.3", and name it in line 841 as well. In the description, "NonabsoluteIntegration (#2977) consumes §§1.1, 3.1, 4.3" would then read "NonabsoluteIntegration (main)". Nothing in a stated result changes.

## Previous findings

The previous report, of `56cdcad`, had no finding (R), no small correction (C) and no format note (N). Its one question, whether the primary reference behind Thomson's Example 9.2 would be worth adding, is answered at this head: §7.3 now reads "among them Goffman–Neugebauer–Nishiura 1961", and the References list the article.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.3 `not_normalSpace_densityTopology`, to which the changed locator is attached, with its proof route | closed pair `ℚ`, `H` = Liouville numbers; `Dₙ` at a rational `q ∈ J`; `h → 0` | both null, disjoint, so density-closed; threshold `3h/2 = (3/4)·2h`; at `q`: `λ(V ∩ I) ≥ 3h/2`, `λ(U ∩ I) > h`, sum `> 5h/2 > 2h`, so `λ(U ∩ V) > h/2 > 0` | true; Lean `¬ @NormalSpace ℝ densityTopology` says the same | none |
| New reference: Goffman, Neugebauer, Nishiura, Duke Math. J. 28 (1961) | Crossref record of DOI 10.1215/s0012-7094-61-02847-2 | authors Goffman, C. J. Neugebauer, T. Nishiura; title as cited; Duke Mathematical Journal, vol. 28, issue 4, December 1961; no page field | authors, title, journal, volume, year agree; pages 497–506 not confirmed | none |
| Ownership against NonabsoluteIntegration (main) | Dini derivatives, `HasLusinN`, image estimates | owner there: this roadmap, §§1–4; its copies live in namespace `TauCetiRoadmap.NonabsoluteIntegration`; its §4.1 monotonicity lemma differs (no continuity, two-sided lower derivatives) | one owner each; no shared fully qualified name | C01 |

The rows of the previous reviews stand for every untouched statement, as in the previous review, of `56cdcad`; the diff changes no statement and no line of `Suggested.lean`.

- Source locators checked against the text: 0; the changed locator (Thomson, Example 9.2, p. 19, now naming the 1961 article) is into texts that could not be read.
- Bibliographic records checked: 1 (Crossref, above).
- Library declarations opened at the pin: 0 new; `NormalSpace` is pinned by `#check` in `Suggested.lean` and elaborates.
- Cross-roadmap citations resolved: none changed; none found unresolved. NonabsoluteIntegration read on main for C01.
- Dependency check: `depcheck: 47 roadmaps, 415 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 50 `sorry` warnings and no other; `import Mathlib` plus one Tau Ceti module, no `set_option`; nothing changed outside the roadmap folder.
- Automatic checks: all pass except the one set aside below.
- Seeded sample: of the fifteen targets only §7.3 falls in the changed passages; its locator is not verifiable.

Overlap check: read CantorSetAndCompactMetricSpaces (open; list only, the change adds no object it could share), NonabsoluteIntegration, GeometricMeasureTheory and Isoperimetry (main). NonabsoluteIntegration consumes the Dini derivatives, property (N) and the image estimates and names this roadmap as owner; density and Lebesgue's density theorem are owned by GeometricMeasureTheory G5 and cited here; nothing else shared.

Source independence: changed passages only; 2 passages compared with 0 sources, because none of the cited texts could be read legally; largest share Bruckner, about 30 of 86 locators; its table of contents could not be read. No layer was added, removed or reordered.

Research link: Layers 1–4 and 7 are prerequisites of the descriptive theory of the Denjoy, Perron and Henstock–Kurzweil integrals, planned in the roadmap NonabsoluteIntegration, which cites §§1.1, 3.1, 4.3; Layers 5 and 7 of the Zahorski classes (Bruckner, 1978, Chapter VI). Rests on the README and on that roadmap's text.

## Not verifiable

- That Thomson's Example 9.2 refers to Goffman–Neugebauer–Nishiura 1961, and that the article proves the failure of normality: Thomson is paywalled and not held locally, and the article is on a host that cannot be fetched.
- The page range 497–506 of the new reference: the Crossref record has no page field.
- Every other locator into Bruckner, Thomson, Hewitt–Stromberg, Benedetto–Czaja, Kechris and Kharazishvili, including all fifteen sampled targets: the texts are paywalled and not held locally.
- Every locator into Leoni, Bourbaki and Stein–Shakarchi: no legal copy found.
- The content of the proposed Mathlib file named under *From Mathlib*: it is not in the pinned Mathlib.

Automatic checks set aside as false positives: the report of a section comment with no declaration under it, for the closing block of `Suggested.lean`, which holds only `#check` lines pinning library declarations, as is allowed.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bruckner, *Differentiation of Real Functions* (1978), has the largest share of the locators (about 30 of 86). Neither its text nor its table of contents could be read; wording and arrangement were compared with no source.
- **Licence.** README, *Prior formalization*: §§1.1, 2.1, 3.2, 5.1, 7.1 start from the author's Lean project CKMA (github.com/bjbraams/lean-CKMA, Apache 2.0 by the README's statement). `Suggested.lean` was not compared with its files.
- **Scope.** The sources are textbooks and monographs of 1975–2017 and one article of 1961 on classical real analysis; the only consumer found is NonabsoluteIntegration, now on main, by the same author.
