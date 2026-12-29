# Review of InfinitaryModelExistence (pull request #10120 at 0ffdcfa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `c076895`. Accepted: the ownership links resolve to the named mathematics on `main`, and the change preserves every target, section, dependency and Lean declaration. There are no findings, small corrections or format notes; the automatic checks and independent elaboration pass. The earlier question about provenance of unchanged material remains for human review.

## Verified sound

| Statement | Instances tried | Input / left value | Output / right value | Result; change |
|---|---|---|---|---|
| Glimm–Effros, cited owner §§4.1, 5.1 | E = E₀; x = 000…, y = 100…, z = 111… | E₀(x,y) = true; E₀(x,z) = false; smoothness = false | Identity preserves both values; continuous injective reduction exists, so its nonexistence = false | Both sides of the owner's iff are false; no correction |
| Gandy–Harrington topology, cited §8.1 | Singleton {000…} in Baire space | Singleton is recursive closed, hence lightface Σ¹₁ | GH-open = true; usual-open = false, since every finite zero prefix has another extension | Correct effective topology; no correction |
| Coanalytic Silver, cited §8.4 | Equality on Cantor space | Quotient cardinality = 𝔠; countability = false | Identity gives a Cantor antichain; second disjunct = true | Correct coanalytic version; no correction |
| Burgess, cited §1.5 | Universal relation on empty and one-point Polish spaces | Quotient cardinalities = 0 and 1 | Both ≤ ℵ₁; Cantor antichain = false in both cases | Analytic dichotomy includes both cases; no correction |
| Burgess, cited §1.5 | Equality on Cantor space | Quotient cardinality = 𝔠 | Identity gives antichain = true, regardless of whether 𝔠 = ℵ₁ | No disjointness of alternatives assumed; no correction |

The following are ownership references in “Out of scope,” not prerequisites. All three destinations are on `main`; none creates a supplier edge.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Out of scope, line 1140 | GlimmEffros | yes | yes: general Borel Glimm–Effros dichotomy | `TauCetiRoadmap/GlimmEffros/README.md`, §§4.1, 5.1, lines 374–419 |
| Out of scope, line 1142 | HigherRecursionTheory §§8.1–8.4 | yes | yes: effective topology and coanalytic Silver | `TauCetiRoadmap/HigherRecursionTheory/README.md`, lines 1027–1108; §§8.2–8.3 supply intervening topology |
| Out of scope, line 1144 | InvariantDescriptiveSetTheory §1.5 | yes | yes: analytic Burgess dichotomy | `TauCetiRoadmap/InvariantDescriptiveSetTheory/README.md`, lines 294–315 |

- Source sample: 0 of the 15 seeded sections intersects changed or affected mathematical text; 0 literary locators added or altered. The changed paragraph was compared with all three named owners, and the retained Borel-Silver reference with BorelEquivalenceRelations §4.2.
- Pinned declarations opened: 7 — `TauCeti/SetTheory/Descriptive/EZero.lean:86,207`, `Antichain.lean:112`, `BorelReducibility.lean:213,345`; `TauCeti/ModelTheory/Infinitary/Syntax.lean:76`, `ModelExistence/ModelExistence.lean:84`.
- Record comparison: 9 layers preserved, 0 removed or retitled units, 0 changed Lean declarations, 0 fingerprint transitions; no changes outside the five folders explicitly included in this pull request.
- Automatic checks: every check passed, including the targeted build, dependency check, section check and supplier-gap check; no failed check was set aside.
- Independent elaboration: `lake env lean` exits 0, with 7 `sorry` warnings and the existing `Fragment.generated_countable` signature; no other warning or error. The 13 recorded elaborated signatures and their source declarations are unchanged; no new binder issue or padding claim arises from this diff.
- Dependency check output: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check output: `sections: 0 finding(s) against c07689552e85 (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Previous review: the supplied report concerns pull request #1615 at `050522d` and contains no R-numbered finding. Its C01 quotes “except the bound-opening `toFormula` (§0.4)” from that earlier description. That sentence is absent from #10120: the present description instead says “Only the scope sections change; no target, dependency or Lean file is touched,” which the diff confirms. The old description correction does not apply to this pull request.

The unchanged headline inventory is model existence with omission requests; fragment and first-order omitting types; first-order presentation; Craig interpolation and PC separation; Lyndon interpolation; relational Malitz interpolation; and well-order boundedness and undefinability. This ownership-only revision changes none of their hypotheses, routes, carriers or consumers; their source verification and one-tactic probes were not repeated.

Overlap check: read HanfNumbers, CountableStructureSpaces, CountableModelCounting, InfinitaryLogic, AdmissibleSets (#6756) and SequentCalculusAndCutElimination, including the listed #6810 versions. InfinitaryLogic owns syntax and Scott analysis; InfinitaryModelExistence owns fragments, model existence, Morleyization and interpolation; HanfNumbers and CountableModelCounting consume those interfaces; CountableStructureSpaces owns coded structures and López–Escobar; AdmissibleSets owns admissible compactness; SequentCalculusAndCutElimination owns the finitary proof calculus. The changed descriptive-set-theory references name GlimmEffros, HigherRecursionTheory and InvariantDescriptiveSetTheory as owners, with no duplicated target. The #6810 README of this folder equals the merge-base README, so it imposes no conflicting change or merge order. No cited id is dropped.

Source independence: changed passages only; 1 paragraph compared with 3 owner READMEs, containing names and ownership pointers rather than source exposition; no copied passage, table or proof. There are 0 literary locators in the change, hence no largest-share source in the reviewed passages. No layer is added, removed or reordered, so the inherited arrangement was not re-audited.

Research link: the README connects model existence, omitting types and interpolation to countable-structure model theory and López–Escobar. Marker (2016) places this theory in the study of abstract elementary classes and categoricity; the publisher's [Introduction](https://www.cambridge.org/core/books/abs/lectures-on-infinitary-model-theory/introduction/81BAF681CE103B1EEABFEC3829148375) confirms that research connection.

Scope: mainstream mathematics — ownership-only correction, with no new target or central notion. Existing headlines have published sources: Marker (Cambridge, 2016), López-Escobar (Fundamenta Mathematicae 57, 1965), and Harrison-Trainor–Kretschmer (Journal of Symbolic Logic 89, 2024); publisher records verified.

Scope evidence: mathematical logic; no new personal mathematics is introduced. The unchanged provenance names Cameron Freer's formalisation, while the mathematical targets have independent published sources. Tau Ceti already provides infinitary syntax and model existence at the pin, so the roadmap directly meets existing formal mathematics. Publication records checked: [Marker](https://www.cambridge.org/core/books/lectures-on-infinitary-model-theory/41B869C0A1B8F0335474CCC28B58AC6A), [López-Escobar](https://www.impan.pl/en/publishing-house/journals-and-series/fundamenta-mathematicae/all/57/3), and [Harrison-Trainor–Kretschmer](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/infinitary-logic-has-no-expressive-efficiency-over-finitary-logic/6795D48C78D52B3313FB9D62609B79C9). These are venue checks, not renewed certification of untouched theorem locators.

## Not verifiable

- No changed ownership claim remains unverified; full-text source comparisons and the external formalisation's provenance were not repeated for untouched material.
- The Malitz DOI landing page could not be opened; no changed passage depends on its text or a new locator into it.

## Source issues

- none

## For the human reviewers

- The earlier provenance question remains: `TauCetiRoadmap/InfinitaryModelExistence/README.md`, lines 1175–1190, names Freer's Apache-2.0 formalisation as a proof-script source. Whole-repository reuse was not audited; this revision adds no code or source-derived mathematics.
