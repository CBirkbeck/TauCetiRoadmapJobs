# Review of SimultaneousNearMinimizers (pull request #9204 at bb345ef)
**Verdict:** accepted

**Summary.** Accepted with no findings: the revised numerical Check and source attribution repair the previous mathematical commentary, and the description now identifies the three planned suppliers. There are no remaining small corrections and two unchanged, nonblocking format notes. The previous licence questions remain for human reviewers.

## N01 — Supplier citations still omit section signs, and 2.11 cites a whole layer

In `TauCetiRoadmap/SimultaneousNearMinimizers/README.md`, the unchanged *Needs:* paragraphs use forms such as `HyperfiniteLengthCategories 2.5` (line 591); §2.11 names `ConvexAnalysisAndDuality Layer 1` although it uses §1.5. The signed forms would be `HyperfiniteLengthCategories §2.5` and `ConvexAnalysisAndDuality §1.5`.

## N02 — One Lean docstring line exceeds 100 characters

Line 105 of `TauCetiRoadmap/SimultaneousNearMinimizers/Suggested.lean` remains 109 characters; it could be wrapped.

## Previous findings

The previous review had no P1 or P2 findings. Its five remarks are accounted for below.

- C01 — repaired: README line 598 now uses evaluations 8 and 5, with residuals 2 and 5; both evaluations are inside the window, and only 8 wins against both members.
- C02 — repaired: README line 42 explicitly excepts the product law of §1.1(c), §1.8(d) and §2.12(c) from the claim of source formalisation.
- C03 — repaired: the description now names HyperfiniteLengthCategories and its Parts II and V as planned suppliers and says this roadmap merges after them.
- N01 — not repaired: supplier citations and the §2.11 layer reference are unchanged; retained as N01 above.
- N02 — not repaired: Suggested.lean line 105 is unchanged; retained as N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.21, direction-of-answer Check | ρ = 10, γ = 100; evaluations 8, 5; boundary 9 | Window (−90, 9); residuals 2, 5; 2 ≤ 5.05; 5 > 2.02; boundary residual 1 fails 1 < 1 | Repaired example lies inside the window; reversed choice fails | C01 repaired |

Rows for untouched statements stand as in the previous review of `9a67924`.

- Source locators: four OAI26lib files revisited at 25d68c0: Particle/Joint.lean (`joint`, `resample`, `supported`), Round.lean (`obstruct`), Picks.lean (`picks`), Ready.lean (`Trail.wins`, `Trail.spec`, `Oracle.ready`); the three exclusions match the README's own attribution paragraphs.
- Seeded sample: no sampled target changed; the status correction was checked against §§1.1(c), 1.8(d), 2.12(c), and the changed Check against §4.21 and its suppliers. No Lean statement changed; the earlier signature and one-tactic checks stand.
- Supplier citations: four citations of changed §4.21 resolved in the current accepted designs, as tabulated below; their hypotheses cover the use.
- Automatic checks at this head all passed, including the targeted build, dependency, section and supplier-gap checks; no false positives were set aside. No outside-folder changes; `metadata.toml` retains `core = true`; no fingerprint transition requires classification.
- Dependency check rerun: `depcheck: 153 roadmaps, 794 edges, 0 problem(s)`.
- Section check rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee)`; `sections: 0 finding(s) against f69b32ec39c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration rerun: `lake env lean` on Suggested.lean succeeds, with only three `sorry` warnings at lines 108, 149 and 229. The title and description match the addition of three files, 927 lines, with no removed sections, declarations or suppliers.
- Filed text: one section (§21 of board issue 41572), the status preamble and the end-goal paragraph compared; departures: none. The changed Check is additional illustration; the attribution exceptions concern additions beyond the filed statements.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.21 | HyperfiniteLengthCategories 2.5 | §2.5, accepted design | yes: transfer, quantifiers and quotation | Choice transfers in the directed collection universe |
| 4.21 | HyperfiniteLengthCategories 3.6 | §3.6, accepted design | yes: internal maps and predicates | Provides the selector's type and action |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.1 | §1.1, accepted design | yes: menus, fitting sets, window and Wins | γ ≥ 2ρ; window (ρ − γ, ρ − 1) |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.2 | §1.2, accepted design | yes: observers, nearness, specification and ready | Fullness True and robust window hypothesis agree |

Overlap check: the previous review read GlobalAndLocalRegisters, SamplingFromExpandingNets, PressureLawsAndTaggedPacketsPartII, SimultaneousFeasibilityOfPricesPartII, SamplingFromExpandingNetsPartII and FiniteLinearConstraintCertificates; its ownership conclusions stand. Neither edit changes ownership. The three open revisions supplying ConvexAnalysisAndDuality §1.5 remain named in the description's dependency and merge-order blocks; no conflicting change or dropped citation is reported at this head.

Source independence: changed passages only, two passages compared with one source (OAI26lib, four files); no copied expression or reused material found. Largest share remains OAI26lib, 24 of 54 locators, as counted in the previous review. No layer was added, removed or reordered, so its independent-arrangement assessment stands.

Research link: 2.12 is a quantitative form of the cost-comparison lemma behind the simultaneous selection theorems of OpenAI's 2026 manuscripts (OAI26BSD Lemma 3.27 and Theorem 3.26; OAI26TSF Theorem 7.6); its tools are Helly's and Carathéodory's theorems (Bárány–Kalai 2022, §1). Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests: the obstruction, selection lemma, response tree and readiness are obstruct, picks, tree and Oracle.ready in openai/math, lean/OAI/NumberTheory/EllipticRank/Particle. Field: convex geometry and nonstandard analysis, mathematics. Authors: OpenAI, not the pull request's author.

## Not verifiable

- OAI26lib was consulted as source text, not built; the previous review's limitation on verification of its closed proof terms remains.
- HyperfiniteLengthCategories and its Parts II and V remain accepted designs rather than merged or open-pull-request suppliers; their text can change before merging.

## Source issues

- none

## For the human reviewers

- Licence: `Clock` and `Pins` in Suggested.lean match names, binders and statements in openai/math, lean/OAI/NumberTheory/EllipticRank/Particle/Clock.lean and Pin.lean (the latter over ℝ^X). The README cites Apache-2.0; the previous licence question remains.
- Licence: the README's sections follow those Particle files in import order (1.1 Basic, Thin, Joint … 4.21 Ready); the *Needs:* lines force this order and the filed text prescribes it.
