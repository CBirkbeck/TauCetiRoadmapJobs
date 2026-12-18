# Review of ExplicitConsequencesOfAbcPartII (pull request #7201 at 62c2412)
**Verdict:** accepted

**Summary.** Accepted, with no findings: this incremental re-review of the four lines changed since `6ac4690` confirms that the three small corrections of the previous review are repaired, and the direct Fermat bound added to 10.2 was recomputed and holds. The title and description were read against this head; two small corrections on the description remain, neither blocking, and there is no format note. One licence point is left to the human reviewers, as before.

## C01 — The description's summary still lets any one predicate seem to give all the consequences

A reader of the description can take a proof of P to give asymptotic Fermat, or a proof of N to give the run bound; neither route exists, and the README no longer says so. The summary block, under "Why Tau Ceti wants it", says: "Any roadmap that proves one of the predicates with explicit constants gets these consequences by substitution." The Downstream consumers section at this head (line 724) separates the cases: P gives 9.1, N gives Layer 10, S gives both, Q(1/10, K) gives Layer 2.

It would be right as: "A roadmap that proves one of the predicates with explicit constants gets the consequences that rest on it by substitution: 9.1 from P, Layer 10 from N, both from S, Layer 2 from Q(1/10, K)."

## C02 — The description says the sequences, rather than their squares, are (i + c)²

The description's prose says that "integer sequences whose squares have second differences 2 are of the form (i + c)²". In 8.2 and 9.1(b) the conclusion is x(i)² = (i + c)² for some integer c, so the sequence itself is ±(i + c) termwise; the sequence 6, 23, 32, 39 of the Check of 8.2 shows that the squares are what is meant.

It would be right as "integer sequences whose squares have second differences 2 have squares (i + c)²", which is the wording of the README's overview.

## Previous findings

The previous review, of `6ac4690`, had no finding; its three small corrections are accounted for here.

- C01 — repaired: "A roadmap that proves P with explicit constants obtains 9.1; one that proves N obtains Layer 10; one that proves S obtains both, through ExplicitConsequencesOfAbc §3.3 (9.2) and §2.3(c)."
- C02 — repaired: the description now lists "the explicit height gap that the library's count implies in one number field" among the results the library lacks, and no longer the count.
- C03 — repaired: 10.2 now says "(b) is 10.1 read at d = 1, kept as a test of its constants; it is not the best bound under Q(1, K)", and gives the direct bound n ≥ 6 + L/log 3.

## Verified sound

Adversarial pass over what the change touches (values computed on each side):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 10.2, the direct bound (new sentence) | n = 1 and n ≥ 2 at w = 2; K ≤ 0; K = 1/2, 1, e, 10⁶, 10¹⁰⁰ | w = 2 forces u = v = 1, 2 = 2ⁿ only at n = 1, so w ≥ 3 for n ≥ 2; rad(uvw) ≤ uvw < w³; w^(n−6) ≥ exp(L·log w/log 3) ≥ max(1, K); K ≤ 0 makes Q(1, K) false | holds | none |
| 10.2, "a range that contains that of (b)" | K = 1/2, 1, e, 10⁶, 10¹⁰⁰ | 6 + L/log 3 = 6, 6, 6.91, 18.58, 215.6 against 3R + 1 = 31, 31, 43, 1259.1, 319526.4; 6 + L/log 3 ≤ 31 + 6L + 6L² for all L ≥ 0 | holds | none |
| 10.2(b) against `AbcBound` | a = uⁿ, b = vⁿ, c = wⁿ, coprime | the Lean body gives c ≤ K·rad(abc)^(1+1), and rad(uⁿvⁿwⁿ) = rad(uvw); the theorem's hypothesis is 3·(2·(5 + L + L²)) + 1 ≤ n, unchanged | README and Lean agree | none |
| Downstream consumers (changed sentence) | P alone, N alone, S, Q(1/10, K) | P → 9.1; N → 10.1–10.3; S(d, 1/(t+1), C′) for all d, t → P by §3.3 of the parent, and S(e, 1, C) → N(e, 1, max(C, 2)) by its §2.3(c) (t = 0 gives ε = 1); Q(1/10, K) → 2.2 | true as written | none |
| Description, discriminant bound | d = 2 | d(d − 1)(2d³ − d² + d + 2) = 32 = c_gen(2) of 3.4, below the source's c_disc(2) = 180 | description agrees with 3.4 | none |
| Description, k-full bound and Fermat range | against 2.1, 2.2, 10.2(b) | exponent 1 − (1+ε)(1/p + 1/q + 1/r) and K·abs(ABC)^(2+ε) as in the overview; n ≥ 3R + 1 as in 10.2(b) | description agrees | none |

The rows for the untouched statements stand as in the previous review, of `6ac4690`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | ExplicitConsequencesOfAbc §3.3 | yes (open head) | yes, the reduction: S(d, 1/(t+1), C′(d, t)) for all d, t gives P(C) | 9.2 is its case C′ = C₅ |
| Downstream consumers | ExplicitConsequencesOfAbc §2.3(c) | yes (open head) | yes, for 0 ≤ ε ≤ 1, S(d, ε, C) implies N(d, ε, max(C, 2)) | |
| 10.2 (new sentence) | ExplicitConsequencesOfAbc §2.2 (Q) | yes (open head) | yes, c ≤ K·rad(abc)^(1+ε) for coprime positive a + b = c | cited in 10.2(b) and its needs line |

- Changed passages read: the new paragraph of 10.2 and the Downstream consumers sentence; nothing else in the folder changed, and nothing outside it.
- Seeded sample: of the fifteen sampled targets only 10.2 has a changed passage; its locator block is unchanged, and the new paragraph is the roadmap's own argument and carries no locator.
- Text depending on the change: the Check of 10.3 ("10.2(b) at K = 1 reaches 31 instead") names (b) and stays correct; the Layer 10 Examples (n ≥ 43 for K ≤ e) are the bound of (b) and stay correct.
- Cross-roadmap citations resolved: ExplicitConsequencesOfAbc §2.2, §2.3(c), §2.3(e) and §3.3 at its open head, which still names this roadmap as its Part II.
- Title and description read against this head: it adds a new roadmap (0 headings and 0 declarations removed, 53 and 24 added), as the description says; the two suppliers it names are the two of the supplier contracts; C01 and C02 above are the only sentences this head does not bear out.
- Automatic checks: all passed, rerun at this head. Dependency check: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`.
- Elaboration: `sorry` warnings only, on the 13 theorems; no `set_option`; `Suggested.lean` is unchanged since `6ac4690`.

Overlap check: read ExplicitConsequencesOfAbc (the parent, at its open head, this round: its scope still hands k-full numbers, polynomial values, Büchi sequences and asymptotic Fermat to this Part II); CyclotomicPolynomialsAndMahlerMeasure stands as read in the previous review, since the change adds no object; nothing shared.

Source independence: changed passages only; 2 passages compared with 1 source (AAC26), none shared: both are the roadmap's own sentences with no counterpart in the source. Largest share AAC26, all 30 locator blocks, unchanged; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are the explicit consequences of abc-type predicates in Alpöge–Anonymous–Claude (AAC26, 2026): Büchi's problem, powerful and square values, asymptotic Fermat over number fields of bounded degree. The line from abc to Fermat for large exponents goes back to Oesterlé 1988. Rests on the README and the AAC26 statement files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets … Alpöge–Anonymous–Claude proofs") meets the published, personal and fit tests: AAC26 further/statements and project 05 carry 2.1, 2.2, 3.4 (c_disc), 9.1 and 10.3. Field: number theory. 10.2(b) and c_gen are corollaries proved here. Oesterlé, Astérisque 161–162 (SMF 1988), exp. 694, derives FLT for large exponents from Szpiro/abc. CBirkbeck matches no AAC26 author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `IsBuchiSequence` in `Suggested.lean` has the name, binders and body of AAC26 further/statements/BuchiSquaringDefinable.lean; `IsKFull`, `IsPowerfulOutside`, `runStep` and `runBound` repeat source bodies under other names. The README gives AAC26's licence as Apache 2.0.
