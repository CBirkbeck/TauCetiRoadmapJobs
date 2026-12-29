# Review of CountableModelCounting (pull request #10120 at 0ffdcfa)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `c076895`. The three added ownership pointers resolve to the stated mathematics on `main`, and the dependency check, section check and Lean elaboration pass. Accepted with no findings, one nonblocking small correction in untouched text for a separate pull request, and no format notes. No new question requires a human decision beyond final approval.

## C01 — Untouched text: the Tau Ceti supplier list in README.md, line 1469, names a missing declaration

The reference to `TauCeti.RelationalConfiguration.isoSetoidOn_apply` sends a reader to a declaration absent from the pin; `#check` reports an unknown constant. The intended fact is available as `TauCeti.RelationalConfiguration.classIso_apply` in `TauCeti/ModelTheory/RelationalConfiguration/Isomorphism.lean`, line 187: `isoSetoidOn` abbreviates `classIso (modelsOf φ)` in `TauCeti/ModelTheory/RelationalConfiguration/ModelsOf.lean`, line 351. A separate follow-up can replace the cited name with `classIso_apply`; this scope-only revision should leave the untouched line alone.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Burgess bound cited at README lines 1335–1337 | Empty space; universal relation on Cantor space | Quotient sizes 0 and 1, both ≤ ℵ₁; Cantor-antichain alternative false in both cases | Matches InvariantDescriptiveSetTheory §1.5 | None |
| Burgess perfect-set alternative | Equality on Cantor space | Quotient size 2^ℵ₀; identity gives an antichain with 2^ℵ₀ distinct points, independently of CH | Matches the cited perfect-set alternative | None |
| Harrington–Kechris–Louveau pointer, lines 1341–1342 | E₀ on Cantor space; sequences 0∞, 10∞, 1∞ | E₀ relates the first pair, not the first and third; identity preserves both. Smoothness false; negated embedding existence false | Matches GlimmEffros §§4.1, 5.1 | None |
| Gandy–Harrington topology pointer, lines 1342–1343 | Singleton {0∞} in Baire space | Lightface analytic singleton: GH-open; usual interior empty, since every finite zero prefix extends to a nonzero sequence | Matches HigherRecursionTheory §8.1 | None |
| Coanalytic Silver pointer, line 1343 | Equality on discrete ℕ; equality on Cantor space | Quotients ℵ₀ and 2^ℵ₀; countability true/false, Cantor-antichain existence false/true | Matches HigherRecursionTheory §8.4 | None |
| Restricted-isomorphism fact behind C01 | One unary predicate, carrier Fin 1, tautological sentence; codes c(P)=false, d(P)=true | Restricted and ambient relations: c~c true/true; c~d false/false, since the sole permutation fixes the predicate value | Statement available under classIso_apply | Separate citation correction |

- Record comparison: all 7 layers, 68 headings and 31 Needs paragraphs retained; no Lean declaration changed, no fingerprint transition, and `core = true` retained. Outside-folder changes are confined to the four other folders authorized for this pull request.
- Cross-roadmap verification: 3 added scope citations resolved against 7 existing sections on main; none is a consumed prerequisite. The citation table below records them.
- Source reading: BFKL-RedHerrings Theorem 3.3, printed pp. 12–13, and AGHKM-Scattered §1 and bibliography support the research context. All 15 seeded targets are untouched and unaffected; their locators were not re-reviewed as changed targets.
- Pinned declarations opened: 5 — `isoSetoidOn` (ModelsOf.lean:351), `classIso` and `classIso_apply` (Isomorphism.lean:177,187), `eZero` and `not_isSmooth_eZero` (SetTheory/Descriptive/EZero.lean:86,207). The first two files are under `TauCeti/ModelTheory/RelationalConfiguration/`.
- Automatic checks: all worker checks passed, including the targeted build, dependency check, section check and supplier-gap check; none set aside. Independent dependency and section reruns returned the output below.
- Elaboration: `lake env lean` on the original Suggested.lean succeeded with 34 sorry warnings only. A scratch copy with `#check @name` checked all 50 declarations; the two binder leads are intentional: thinness needs no countability, and reduct configurations need no relational instance.
- Headlines remain Morley's theorem, bounded-rank dichotomy, thin/scattered equivalence and Vaught reformulations/minimal-counterexample reduction. No signature or headline changed; the docstring's fragment-spectrum limitation and existing one-tactic/padding questions are outside this revision.
- Filed text: none found.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, lines 1335–1337 | InvariantDescriptiveSetTheory §1.5 | Yes, README.md:295–309 on main | Yes: analytic graph on Polish space, ≤ ℵ₁ classes or Cantor antichain | Ownership pointer, no supplier edge |
| Scope and ownership, lines 1341–1342 | GlimmEffros | Yes, README.md:374–416 on main | Yes: §§4.1, 5.1 state the HKL dichotomy for Borel equivalence relations | Ownership pointer, no supplier edge |
| Scope and ownership, lines 1342–1343 | HigherRecursionTheory §§8.1–8.4 | Yes, README.md:1027–1107 on main | Yes: GH topology, its auxiliary results, and coanalytic Silver | Ownership pointer, no supplier edge |

Dependency and section output:

```text
depcheck: 169 roadmaps, 1166 edges, 0 problem(s)
sections: 0 finding(s) against c07689552e85 (CYCLE, UNRESOLVED and HELD block)
```

Previous review: no blocking finding was outstanding. Its C01 concerned an earlier pull request's description, “corrects the nine statements listed below”; that sentence and list do not occur in this pull request. The present description instead says “Only the scope sections change; no target, dependency or Lean file is touched”, which the diff confirms. The earlier §4.1 and §6.4 repairs remain in the merge-base text and are unaffected.

Overlap check: read CountableStructureSpaces, CountableStructureSpacesPartII, InfinitaryLogic, InfinitaryModelExistence and HanfNumbers on main and at #6810, plus the three newly cited owners. Code spaces/separation belong to CountableStructureSpaces; Borel-completeness reductions to its Part II; syntax/Scott analysis to InfinitaryLogic; fragments/Morleyization to InfinitaryModelExistence; Hanf bounds to HanfNumbers; model counting to CountableModelCounting. Burgess belongs to InvariantDescriptiveSetTheory §1.5, HKL to GlimmEffros §§4.1, 5.1, and GH/coanalytic Silver to HigherRecursionTheory §§8.1–8.4. No ownership is duplicated by this change. The CountableModelCounting README returned for #6810 equals this pull request's merge-base README, so its scope paragraph does not conflict with this change.

Source independence: changed passages only — 1 paragraph compared with the 3 cited roadmap texts; the additions are theorem names and ownership links, with no copied exposition. There are 0 new external-source locators, hence no largest source share within this change. No layer was added, removed or reordered; source arrangement is unchanged and was not re-audited.

Research link: the README's counting and thinness programme serves Vaught's conjecture. Baldwin–Friedman–Koerwien–Laskowski (2016), Theorem 3.3, relates scatteredness to countable back-and-forth levels; Andrews–Goldbring–Hachtman–Keisler–Marker (2016), §1, connects these notions to Morley's bound and the absolute Vaught conjecture. These are context for the unchanged targets.

Scope: mainstream mathematics — this revision adds no target, only ownership pointers in mathematical logic. Morley's counting theorem (JSL 35, 1970) and Baldwin–Friedman–Koerwien–Laskowski (TAMS 368, 2016) are identified in AGHKM-Scattered's bibliography. The no-new-target rule applies; no personal result or new foundational layer is introduced.

## Not verifiable

- No changed ownership claim remains unverified. Unchanged source locators and the provenance repository's licence were not re-audited in this review of the change.

## Source issues

- none

## For the human reviewers

- none
