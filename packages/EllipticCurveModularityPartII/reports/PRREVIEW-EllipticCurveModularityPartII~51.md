# Review of EllipticCurveModularityPartII (pull request #4629 at a634f00)

**Verdict:** accepted

**Summary.** Accepted: the revised supplier citation supports the unchanged modularity contract, with no blocking findings. There are no small corrections and one carried format note on untouched text, for a separate pull request. No question remains for human reviewers.

## N01 — Untouched text: README scope and supplier contract retain the former id §H3.6

In `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, lines 1036 and 1096 cite ImaginaryQuadraticClassNumber §H3.6, whereas lines 475 and 569 use its present heading §3.6. Using §3.6 throughout would make the references consistent. These lines are unchanged from the merge base; this note belongs to a separate pull request.

## Previous findings

- The previous review of `ff00df2` had no R findings.
- N01 — not repaired: “ImaginaryQuadraticClassNumber §H3.6” remains at lines 1036 and 1096; the present supplier heading is “3.6 Recovering D and the field theorem”. Carried above as a nonblocking note on untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `elliptic-modularity`, README line 1122: good-prime coefficients | E: y²+y=x³−x²; primes 2, 3; supplier's level-11 eta product | Point counts: 5, 5; traces: 3−5=−2, 4−5=−1. Product expansion: q−2q²−q³+O(q⁴). | Equal at both primes | Citation only |
| Same contract: exact conductor level | Supplier's 11a1 input; old eigenform at level 22 | Conductor 11; primitive level 11. Raised level 22≠11; excluded by newness. | Hypothesis distinguishes oldforms | Citation only |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract `elliptic-modularity` | EllipticCurveModularity §R29.3.5 | yes, README line 591 | yes: normalized weight-two trivial-character F_E, level N_E, all good-prime coefficients | Same pull request's supplier section |
| contract `elliptic-modularity` | EllipticCurveModularity §R29.4.3 | yes, README line 744 | yes: every attached newform has level M=N_E | Replaces the whole-layer locator |

- Source locators newly checked: 0; none changes, and none of the 15 seeded targets lies in the changed passage.
- Cross-roadmap citations resolved: the 2 entries above; contract uses in §§2.2, 3.3, 3.4, 5.6 and the two level-lowering contracts retain exactly the supplied hypotheses.
- Library declarations newly opened: 0; no Lean declaration, binder, import or docstring changed. The earlier signature and padding checks stand.
- Record and scope: against the merge base, only the two locators on README line 1122 change; no target, source, layer, section or Lean declaration is added, removed or renumbered; `core = true` remains.
- Outside paths: all belong to the pull request's listed folders or its fingerprint record; 91 READMEs and 15 Lean files agree with the description. Its sentence “Citations elsewhere of a single section's title or object name that section” describes this update.
- Automatic checks supplied for this head: all passed, including the targeted build and supplier-gap check; no false positives set aside. Independent Lean elaboration exited successfully with 17 `sorry` warnings only.
- Independent dependency output: `depcheck: 144 roadmaps, 760 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read EllipticCurveModularity §§R29.3.5 and R29.4.3; it owns the attached newform and conductor comparison consumed here. The scopes of EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and WindingQuotientsAndUniformTorsionBounds stand as in the previous review. The newly listed #6810 retains the old contract locators and the same mathematics; its folder text otherwise agrees. No competing ownership or conflicting repair was introduced; other supplier-id collisions concern other folders' reviews.

Source independence: changed passages only; 1 citation-only passage compared with its 2 supplier sections, 0 external sources needed; no source wording or reused material added. Largest source share remains Lemos2017 as in the previous review; arrangement not compared again because no layer was added, removed or reordered.

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

Scope: mainstream mathematics — number theory; the revision adds no target. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020); Kraus, Canadian Journal of Mathematics 49 (1997); Mazur, Inventiones mathematicae 44 (1978); Kato, Astérisque 295 (2004), each venue read from the text's own first page. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the worker could not produce this head's fingerprint report; the recorded kinds were not assessed.
- Description-wide layer-size and fingerprint totals concern other folders and were not recomputed in this incremental review.
- Kenku1982 remains settled as uncertified and is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
