# Review of EllipticCurveModularityPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: the supplier locators resolve, and the threshold attribution corrected since the previous review agrees with the published formulas. There are no findings, small corrections or format notes; the previous numbering note is withdrawn because the supplier explicitly preserves the former numbering. Fingerprint classifications remain unverified; no scope or licence question requires a human decision.

## Previous findings

- The review of `5ec944d` had no R findings.
- N01 — withdrawn: README lines 1036 and 1096 still cite §H3.6, but ImaginaryQuadraticClassNumber's Conventions, item 9, explicitly maps H3.6 to §3.6. The citation remains valid; no repair is needed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary and §1.8: identifying the source thresholds | N=11; μ(11)=12, μ(44)=72, g⁺(11)=1 | Both sources: F=3+2√2≈5.828; G=H=13+4√3≈19.928. Root-free majorants: F_K=9, H_K=169. | Source attribution agrees | Correction inherited from main |
| §1.8: F♯≤F_K at the exceptional small levels | N=1,2,3; μ=1,3,4; g⁺=0 | F♯=F_K=1 at all three levels, despite √(μ/6)>μ/6. | Inequality survives exponent zero | Statement unchanged |
| §1.8: G♯≤G_K and H♯≤H_K | N=1,2,3,4 | G♯=H♯: 4,4,9,4; G_K=H_K: 4,4,25,4. | All four comparisons hold | Statement unchanged |
| §5.6: full-two-torsion realization | 15a1, ℓ=37, C=E; Δ=3⁴·5⁴ | M₀=15; H♯=25+4√6≈34.798<37; conductor(C)=15; torsion comparison is identity; four rational two-torsion points. | Hypothesis and conclusion agree | Source attribution corrected |
| §5.6 Check: strict threshold comparison | M₀=11; ℓ=7,11,13,17,19,23 | First five: 5.828<ℓ<19.928. At 23: 19.928<23<169. | Separates sharp threshold from majorant | Corrected description agrees |
| Contract elliptic-modularity, line 1122 | y²+y=x³−x²; q=5,7; level-11 eta product | Point counts: 5,10. Traces: 1,−2. Eta-product coefficients at q⁵,q⁷: 1,−2. | Both coefficients agree | Two supplier locators narrowed |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| contract elliptic-modularity; used in §5.6 | EllipticCurveModularity §R29.3.5 | yes, README line 591 | yes: normalized weight-two trivial-character newform and every good-prime coefficient | Supplier's section in this pull request |
| contract elliptic-modularity; used in §5.6 | EllipticCurveModularity §R29.4.3 | yes, README line 744 | yes: level equals the full arithmetic conductor | Includes bad-prime conductor exponents |
| §5.6 | EllipticCurves Layer 4 | yes, reduction filtration in §4.2 | yes, together with its formal-group input; the pinned local-field torsion equivalence also supplies this | At odd good primes, 2 is invertible in the residue field |

- Incremental scope: 58 changed lines since `5ec944d`; four README passages correct attribution, with generated progress/status changes inherited from main. The PR's own base diff is only the two locators on line 1122; no section, target, source or Lean declaration changes. `core = true` remains.
- Sources: Kraus1997 equations (7)–(9), pp. 1143–1144, and BS2020 §2 definitions and Theorem 4, p. 360, checked. The [published BS2020 page](https://annals.math.princeton.edu/wp-content/uploads/annals-v191-n2-p02-s.pdf#page=6) visibly contains both radicals omitted by the text extraction. The seeded threshold targets §§1.5 and 1.7 agree; the other sampled statements are unchanged.
- Library: opened `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/LocalField.lean`, lines 122–154: unique torsion lifting and `WeierstrassCurve.torsionNonsingularReductionAddEquivOfLocalField`, requiring residue-characteristic invertibility. Four relevant elaborated signatures inspected: sharpF, sharpG, sharpH and deletion_level_full_two_realization; no missing binders or changed statements.
- PR text: “In the other changed READMEs only citations change” accurately describes this folder against the merge base. The description's 91 READMEs and 15 Suggested.lean files match the diff; outside paths belong to the named folders or the one fingerprint record.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent Lean elaboration succeeded with 17 `sorry` warnings only; Suggested.lean is unchanged, Mathlib's pin is unchanged, and Tau Ceti's pin advanced.
- Independent dependency output: `depcheck: 168 roadmaps, 1181 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read EllipticCurveModularity §§R29.3.5 and R29.4.3, and the scopes of EisensteinIdealAndRationalTorsion and ErdosProgressionPowers. EllipticCurveModularity owns attachment and conductor comparison; EisensteinIdealAndRationalTorsion owns prime rational torsion; this roadmap owns the residual comparison consumed by ErdosProgressionPowers. No object is added by this revision. The earlier comparison with WindingQuotientsAndUniformTorsionBounds stands; the overlap data reports no dropped cited id, and #6810 merges cleanly. The two supplier-id collisions concern other folders' reviews.

Source independence: changed passages only; four README passages compared with two sources, with no copied prose or reused material. The largest overall source share remains Lemos2017 as recorded previously. No layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: Layers 1–4 are the effective residual comparisons of Kraus (1997) and Bennett–Siksek (2020) that ErdosProgressionPowers uses; Layers 5–6 carry Mazur (1978), Lemos (2017), Bilu–Parent–Rebolledo (2013) and Darmon–Merel (2001) on rational isogenies and Serre's uniformity question. Rests on the README's summary and references.

Scope: mainstream mathematics — number theory; the revision adds no target. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020); Kraus, Canadian Journal of Mathematics 49 (1997); Mazur, Inventiones mathematicae 44 (1978); Kato, Astérisque 295 (2004), each venue read from the text's own first page. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be produced; the record's classifications were not assessed.
- Description-wide layer-size and fingerprint totals concern other folders and were not recomputed.
- Kenku1982 remains settled as uncertified; its citation is untouched.

## Source issues

- none

## For the human reviewers

- none
