# Review of QSeriesPartitionsAndMockModularForms (pull request #4811 at 8679e99)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `ac43bb3`. The locator of §3.6 now says that the cited theorem covers m≥2 and that m=1 is the value at Q=1, which is correct and was recomputed; the other two changes put formulas of §3.7 and of the QuantumEnvelopingAlgebras supplier paragraph into code spans without altering them. The previous review had no findings and this one has none. Accepted; one small correction, carried over on untouched text and not blocking, and nothing is left for a human to decide.

## C01 — Untouched text: README §§1.2–11.3 and References give locators as line numbers of a text extraction

82 lines of the README outside the change (for example "BruinierFunke2003 line 626" in §8.6 and "KnoppMason2009 line 220" in the References) still cite a source by the line of a file a reader does not have. Almost all of these places also give the theorem, equation or printed page, so the repair, which can be a separate pull request, is to delete the "line N" parts. None of the passages this pull request adds has the defect.

## Previous findings

The previous report (of `ac43bb3`) had no findings (no R01). Its two small corrections:

- C01 (locator of §3.6 covers m≥2 only) — repaired: "(FormichellaStraub2018, Theorem 1.7, p. 4, for m≥2; the case m=1 is the value at Q=1; …)", README line 415.
- C02 (line-number locators in untouched text) — not repaired: 82 README lines still contain "line N"; written again as C01 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §3.6 locator clause "the case m=1 is the value at Q=1" | m=1: n₀=k₀=0, n₁=n, k₁=k; n∈[−9,9], k∈[−3,8] | Φ₁=Q−1; G(n,k)(1)=C(n,k)·G(0,0)=C(n,k) in 228 of 228 cases; G(−2,3)(1)=−4=`Ring.choose (−2) 3`; k<0 gives 0=0 | holds |
| §3.6 reflection definition against the product identity | Q=2/3, n∈[−9,−1], k∈[0,8] | (−1)^k Q^(−(ak+k(k−1)/2))G(a+k−1,k) equals ∏(1−Q^(n−i))/Pₖ: 0 mismatches | holds |
| §3.6 source hypothesis | FormichellaStraub2018 Theorem 1.7 | the theorem assumes m≥2 (FormichellaStraub2018 line 253), as the locator now says | matches |
| §3.7 code spans `B^(i)_j=max(0,j−i+1)`, `B^(r+1)=0` | r=1, i=1,2; i=r+1 | B^(2)₁=max(0,0)=0 (first identity of §3.3), B^(1)₁=1 (second); j−r≤0 so B^(r+1)=0; text identical to `ac43bb3` apart from backticks | unchanged, true |
| Supplier paragraph, product law and `[j]_v` in code spans | compared with QuantumEnvelopingAlgebras §0.3 on main | same formula as before; `gaussian`, `signedGaussian`, `quantumLucas` are named in §0.3 on main | unchanged, resolves |

The rows of the previous review for the untouched statements stand as in the previous review, of `ac43bb3`.

- Source locators read at the text (1): FormichellaStraub2018 Theorem 1.7 (line 253), the only locator the diff changes; it is also the seeded-sample target §3.6. The other fourteen sampled targets lie in untouched text.
- Cross-roadmap citations resolved (2): QuantumEnvelopingAlgebras §0.3 on main; HabiroNahmSeries at this head still cites §§3.6, 3.7, 5.8, which exist with their subjects.
- Record: against the merge base, 0 headings removed or retitled, 4 added, 0 layers changed, as in the previous review; the 6 changed lines touch no heading, anchor or `*Needs:*` line. `Suggested.lean` is unchanged.
- Files changed outside the folder since `ac43bb3` all lie in folders that are the pull request's own; the diff outside those folders is empty.
- Dependency check with movable order: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `declaration uses sorry` warnings and nothing else. The automatic checks all passed.
- Pull-request text: the entry "§3.6, §3.7, §5.8", the sentence on the sources of §3.6 (Theorem 1.7, p. 4, and Lemma 1.3(c), p. 3), the dependency of §3.6 on QuantumEnvelopingAlgebras §0.3 and the paragraph on #4856 agree with this head; the change since `ac43bb3` alters nothing they describe.

Overlap check: read HalfIntegralWeightModularForms, PartitionFunctionAsymptotics and HabiroNahmSeries; as in the previous review, the first two name no Lucas, Andrews–Gordon or Rogers–Ramanujan transformation statement, HabiroNahmSeries consumes §§3.6, 3.7, 5.8 (this roadmap is the owner), and the symmetric quantum Lucas theorem is owned by QuantumEnvelopingAlgebras §0.3 and cited. Nothing else shared. #4856 conflicts in this README and the description states the order; #4770 does not touch this folder.

Source independence: changed passages only. 1 passage compared with 1 source (the locator clause of §3.6 with FormichellaStraub2018 Theorem 1.7), nothing shared; the other changed lines differ only in code spans; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 5–11 build Zwegers' completion (Zwegers2002) and the Bringmann–Ono mock modularity of rank deviations (BringmannOno2006). The new §§3.6, 3.7, 5.8 are the q-Lucas, Andrews–Gordon and Rogers–Ramanujan inputs of Calegari–Garoufalidis–Zagier 2017 on Nahm's conjecture, consumed by HabiroNahmSeries §2.7. Rests on the README overview and CGZ2017 §7.2.

## Not verifiable

- Andrews1976, Theorem 7.8 (cited in §3.7): uncertified, not read; the changed line of §3.7 alters only code spans.
- GasperRahman2004 and BFOR2017 (waived), Hickerson1988 and AtkinSwinnertonDyer1954 (uncertified): not cited by the changed passages.

Automatic checks set aside as false positives: the citation resolver listed "BruinierFunke2003, §3" at README line 1134 as a roadmap found nowhere; it is a source key in a locator, not a cross-roadmap citation.

## Source issues

- none

## For the human reviewers

- none
