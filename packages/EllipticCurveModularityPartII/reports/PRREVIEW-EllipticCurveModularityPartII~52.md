# Review of EllipticCurveModularityPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and the title and description accurately cover this folder's citation-only change. There are no small corrections and one carried format note on text unchanged by this pull request, for a separate pull request. Fingerprint classifications remain unverified; no scope or licence question is raised for human reviewers.

## N01 — Untouched text: README scope and supplier contract retain the former id §H3.6

In `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, lines 1036 and 1096 cite ImaginaryQuadraticClassNumber §H3.6, whereas lines 475 and 569 use its present heading §3.6. Using §3.6 throughout would make the references consistent. These lines are unchanged from the merge base; this note belongs to a separate pull request.

## Previous findings

- The previous review of `a634f00` had no R findings.
- N01 — not repaired: “ImaginaryQuadraticClassNumber §H3.6” remains at lines 1036 and 1096; the supplier's heading is “3.6 Recovering D and the field theorem” (line 956). Carried above as a nonblocking note on untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract `elliptic-modularity`, README line 1122: good-prime coefficients | E: y²+y=x³−x²; primes 5 and 7; supplier's level-11 eta product | Counts 5,10; traces 6−5=1, 8−10=−2. Product coefficients at q⁵,q⁷: 1,−2. | Equal at both primes | No change since a634f00; citation-only base diff |

The rows for untouched statements stand as in the previous review, of `a634f00`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract `elliptic-modularity` | EllipticCurveModularity §R29.3.5 | yes, README line 591 | yes: normalized weight-two trivial-character newform and every good-prime coefficient | Same pull request's supplier section |
| contract `elliptic-modularity` | EllipticCurveModularity §R29.4.3 | yes, README line 744 | yes: attached newform level equals the arithmetic conductor | Retains full conductor, including bad primes |

- Incremental scope: 0 changed folder lines; README and Suggested.lean are regular files and byte-identical to a634f00. The pins are unchanged; the base diff changes only the two locators on README line 1122; `core = true` remains.
- Source locators newly checked: 0; none of the 15 seeded targets changes. Library declarations newly opened: 0; the earlier signature and padding checks stand.
- Cross-roadmap citations rechecked: the 2 supplier entries above and the former/current class-number section ids relevant to N01.
- PR text: “Citations elsewhere of a single section's title or object name that section” and “In the other changed READMEs only citations change” describe this folder's base diff; no layer, target, supplier or Lean declaration is added or removed here.
- Outside paths all belong to the listed roadmap folders or the fingerprint record; the description's 91 READMEs and 15 Suggested.lean files agree with the diff.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; none set aside. Independent Lean elaboration succeeded with 17 `sorry` warnings only.
- Independent dependency output: `depcheck: 156 roadmaps, 1042 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read EllipticCurveModularity §§R29.3.5 and R29.4.3; it owns the attached newform and conductor comparison consumed here. The prior scope comparisons with EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and WindingQuotientsAndUniformTorsionBounds stand as in the review of a634f00. The overlap data reports no dropped cited id or competing ownership introduced in this unchanged folder; supplier-id collisions belong to the other folders' reviews.

Source independence: changed passages only; 0 roadmap passages changed, 0 external sources newly compared. No source wording or reused material was added here. Largest source share remains Lemos2017 as recorded previously; arrangement was not compared again because no layer was added, removed or reordered.

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

Scope: mainstream mathematics — number theory; the revision adds no target. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020); Kraus, Canadian Journal of Mathematics 49 (1997); Mazur, Inventiones mathematicae 44 (1978); Kato, Astérisque 295 (2004), each venue read from the text's own first page. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: this head conflicts with the branch it merges into, so no merged fingerprint report could be produced; the record's kinds were not assessed.
- Description-wide layer-size and fingerprint totals concern other folders and were not recomputed in this incremental review.
- Kenku1982 remains settled as uncertified and is cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
