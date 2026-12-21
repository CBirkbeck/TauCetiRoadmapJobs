# Review of TwistedAutomorphicDescents (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: the citation repairs introduce no blocking defect. The earlier citation-summary correction and group-title note are repaired; one inherited small correction and one format note remain, neither blocking. No question requires a human decision beyond final approval; the merge-conflict fingerprint comparison remains unavailable.

## C01 — The inherited supplier-gap descriptions still include material now explicitly supplied

The contracts in `TauCetiRoadmap/TwistedAutomorphicDescents/README.md`, lines 1133–1135, still request signed Asai factors and tempered positive-half-plane regularity, although the revised list at line 1131 now explicitly imports them from AutomorphicLFunctionsAndLocalFactors §§AL.4.2.5–AL.4.2.6. Narrow that request to the remaining all-place tensor comparisons, standard-module multiplicativity and unipotent-radical normalization. Align the type-pole contract's section list with the Needs lines it summarizes.

This is the previous C02, covering all 18 inherited supplier gaps once. For the remaining gaps, state the missing result in its supplier at the end of the relevant layer and cite it, or state it here when special to this roadmap. None is introduced by this change.

## N01 — Extraction-line locators remain in the unchanged text

The previous N02 remains: for example, `TauCetiRoadmap/TwistedAutomorphicDescents/README.md`, lines 501 and 673, gives “JZ2020 line” locators alongside usable published locators. Omit the extraction-line references; retain the theorem, equation, section and printed-page references.

## Previous findings

There were no P1 or P2 findings at c72263e.

- C01 — repaired: lines 534 and 1131 now list AL.4.2.5–AL.4.2.6; line 1064 identifies AL.4.2.2 as the factor-operations supplier and removes the unused section references.
- C02 — not repaired: the inherited contracts at lines 1133–1135 remain unchanged; carried as C01 above.
- N01 — repaired: lines 683 and 837 now describe AL.3.6.1–AL.3.6.3 in parentheses rather than attaching the group's title to its last section.
- N02 — not repaired: extraction-line references remain beside published locators; carried as N01 above.

## Verified sound

No mathematical statement changes. These computations check statements cited by the repaired summaries and the sampled §3.5 that the scope sentence names.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AL.4.2.5–AL.4.2.6, cited at lines 534, 1064, 1131 | unramified quadratic E/F, q=2, trivial one-dimensional M, s=1 | As⁺=1 gives (1−1/2)⁻¹=2; As⁻=η gives (1+1/2)⁻¹=2/3; both finite and nonzero | agrees with supplied bounded-parameter regularity | citation repair only |
| §3.5 shifted arguments | α=1/5, β=2/5; boundary α=β=1/2 | 1−α−β=2/5; 3/2−α−β=9/10; 2−2α=8/5; boundary numerator=0 | positive arguments; strict hypothesis excludes boundary | none |
| §5.1 residual parameter, cited by line 683 | a=1, H_W=SO₁, trivial orthogonal GL₁ block | ambient dimension=3; standard dimension=2+0=2; ν₂ changes sign + to − | agrees with dual Sp₂ parameter constructor | description of dependency range only |

Untouched adversarial rows stand as in the previous review of c72263e.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes, main and head | yes: Satake determinant | q>1, unramified data retained |
| Layer 3 Dependencies; scope; contracts | AutomorphicLFunctionsAndLocalFactors §§AL.4.2.5–AL.4.2.6 | yes, main and head | yes: signed parameter factors and tempered regularity | not a ramified LLC construction |
| §5.1; Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1–AL.3.6.3 | yes, main and head | yes: continuation, poles, functional equation and boundary nonvanishing | type-pole supplement remains inherited C01 |
| scope | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes, main and head | yes: global functional equation | unitary cuspidal GL constituents |
| scope | AutomorphicLFunctionsAndLocalFactors §§AL.4.2.1–AL.4.2.2 | yes, main and head | yes: conditional parameter transport and unramified operations | all-place supplements remain separate |
| §5.1 | ModularityAndLanglandsExtensions §3.8 | yes, main | yes: dimension, parity and determinant conditions | orthogonal parameter constructor |
| §5.1 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, 11.0g | yes, main | yes: quasi-split unitary and orthogonal classification | original group and parameter restrictions retained |
| §5.1 | ModularityAndLanglandsExtensions §§3.8, 3.16–3.18, 3.23 | yes, main | classification in the specified scopes; not the marked extra comparisons | unchanged inherited gaps, C01 |
| §5.1 | GanGrossPrasadUnitaryGroups §§4.3–4.4 | yes, main | tensor L-representation and fixed-pair proposition | not an unconditional general period theorem |
| §5.1 | EndoscopicTransferAndUnitaryTraceComparison §§11.2–11.4 | yes, main | yes: bounded packets, induced extension and generic global spectrum | inner-twist and classification premises retained |

- Source checks: JZ2020, proof of Proposition 5.6, pp.789–790, and Appendix B (B.5)–(B.7), p.819, support §3.5's exponent route; GGP2012 §7, Propositions 7.4–7.5, supports the signed Asai distinction. Other seeded targets are unchanged and unaffected.
- Eight revised L-function supplier section references were checked on main and head; their mathematical statements agree. The table records the changed citations and all external suppliers of the edited §5.1 Needs line.
- The worker's automatic checks all passed, including the targeted build, dependency, section and supplier-gap checks; no failed check was set aside. Independent dependency output: `depcheck: 66 roadmaps, 241 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Independent `lake env lean` elaboration succeeded without errors or warnings. Suggested.lean is unchanged and contains zero declarations: signature and one-tactic probes have no targets.
- Record and scope: five citation/summary lines changed; no target, source, heading, anchor or declaration added or removed. `metadata.toml` retains `core = true`; all changed files belong to the folders and fingerprint record authorized for this pull request.
- Pull request text: “Replace whole-layer and multi-layer citations … with the specific results each roadmap uses” still describes this folder's revision; no contrary sentence or omitted mathematical change found.
- Filed text: none found.

Overlap check: read the scope of GanGrossPrasadUnitaryGroups, AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactorsPartII, MetaplecticAutomorphicForms and ModularityAndLanglandsExtensions on main. The changed text imports L-factors from AutomorphicLFunctionsAndLocalFactors; general spectral theory, packets and unitary Bessel data remain with their named suppliers. No object is introduced or assigned a second owner by this diff; the previous overlap assessment otherwise stands.

Source independence: changed passages only: five edited paragraphs compared with the relevant supplier statements and two sources (JZ2020 and GGP2012); no copied source prose or reused material found. JZ2020 remains the principal source; no layer is added, removed or reordered, so arrangement and locator-share counting were not repeated.
Research link: The roadmap formalises the twisted automorphic descent and the reciprocal Bessel-period non-vanishing of Jiang–Zhang (2020), resting on Ginzburg–Rallis–Soudry descent (2011), the Gan–Gross–Prasad conjectures (2012) and local multiplicity one (Aizenbud–Gourevitch–Rallis–Schiffmann 2010; Sun–Zhu 2012); from the README's summary and sources and JZ2020 §§5–6.
Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only); the headline source is Jiang–Zhang, Annals of Mathematics 191 (2020), 739–827, venue read from the article's first page; no cited manuscript or repository is the pull request author's.

## Not verifiable

- The fingerprint report could not be made because this head conflicts with the branch it merges into; no fingerprint-change kinds were inferred from the record.
- GRS2011 remains uncertified by prior settlement; no new use of it occurs in this diff.

## Source issues

- none

## For the human reviewers

- none
