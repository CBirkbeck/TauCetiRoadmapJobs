# Review of QSeriesPartitionsAndMockModularForms (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** An incremental re-review of the 51 lines changed since `a1addea`. The change is a merge of `main`: it brings in the regenerated `STATUS.md` and `PROGRESS.md`, both identical to `main`'s, and leaves `README.md` and `Suggested.lean` byte for byte as the previous review read them. No finding. Accepted; the two small corrections of the previous review, both on text this pull request does not touch, stand unchanged and do not block, and nothing is left for a human to decide.

## C01 — Untouched text: README Layers 7, 9, 10 and 11 still give locators as line numbers of a text extraction

24 lines of §§7.1–7.5, §§9.1–9.5, §§10.1–10.8 and §§11.2–11.3 cite a source by the line of a file a reader does not have (for example "A source locator is Andrews1986 line 241." in §10.3a, line 1543). The pull request removed these from Layers 1–6 and 8 and from the References; the same deletion in the remaining four layers, in a separate pull request, finishes it. No passage this pull request adds or changes has the defect.

## C02 — Untouched text: the supplier contract "From Tau Ceti" names a pin that is not the pinned commit

The paragraph (line 1772) opens "Tau Ceti pin: `2fd255d997f47c0b5d834ee416c7015d55444ce5`", while the manifest at this head pins Tau Ceti at `f98bd9c3`. The declarations the paragraph lists are present at the manifest's pin (`TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean` and `TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Basic.lean`), so nothing stated about them is false; only the hash is out of date. Replace it by the pinned commit, or drop the hash, in a separate pull request.

## Previous findings

The previous report (of `a1addea`) had no findings. Its two small corrections:

- C01 (line-number locators in Layers 7, 9, 10, 11) — not repaired: the README is unchanged since `a1addea`; 24 lines remain, for example "Andrews1986 line 241" in §10.3a. Written again as C01 above.
- C02 (stale Tau Ceti hash in the supplier contract) — not repaired: line 1772 still reads "Tau Ceti pin: `2fd255d9…`"; the manifest pins `f98bd9c3`. Written again as C02 above.

## Verified sound

The diff changes no statement; the row is for a statement the changed text cites (the new `STATUS.md` names §3.1's unit-free Gaussian identity as remaining, and §3.6 rests on it).

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §3.6 product identity `G(n,k)Pₖ(Q;Q)=∏_(i<k)(1−Q^(n−i))` and its Checks | Q=2/3, n∈[−9,9], k∈[0,7]; Q=−1, ζ₃ | equal as rationals in all 152 cases; G(4,2)=1+Q+2Q²+Q³+Q⁴ gives 2 at −1, 0 (3.5·10⁻¹⁶) at ζ₃; G(−1,1)(−1)=1 | holds |

The rows for the untouched statements stand as in the previous review, of `a1addea`.

- The change since `a1addea`: `README.md` and `Suggested.lean` have an empty diff; `STATUS.md` and `PROGRESS.md` have an empty diff against `main` (generated files, brought in by the merge, not part of the pull request's change to the folder).
- Against the merge base (`b1afaa5`) the folder's change is `README.md` only, 153 insertions and 89 deletions: 0 headings removed or retitled, 4 added (§3.6, §3.7, §5.8, the QuantumEnvelopingAlgebras contract), no layer changed, no Lean declaration changed.
- Cross-roadmap citations resolved again after the merge (4): QuantumEnvelopingAlgebras §0.3 on main ("Laurent Gaussian binomials and the quantum Lucas theorem"); ModularForms §10E at this head, which names this roadmap as its consumer; ComplexKahlerGeometry K2, K5b.1 in the contract; HabiroNahmSeries at this head cites §§1.6, 2.4, 3.3, 3.6, 3.7, 5.2, 5.8 here, all present.
- Library: the Tau Ceti pin is `f98bd9c3` and Mathlib `9a422c5b`, as at the previous review; the two files of the Tau Ceti contract are present at the pin.
- Files changed outside the folder all lie in the other folders that are the pull request's own.
- Dependency check with movable order: `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `declaration uses sorry` warnings and nothing else. The automatic checks all passed (one note on form, the bare `import Mathlib`, not raised).
- Pull-request text: the entry "§3.6, §3.7, §5.8", the sentence on the locators of Layers 1 to 6 and 8 ("The locators of Layers 7, 9, 10 and 11 are unchanged"), the sources of §§3.6 and 3.7 and the dependency of §3.6 on QuantumEnvelopingAlgebras §0.3 agree with this head. The seeded sample falls in no changed passage.

Overlap check: read HalfIntegralWeightModularForms, PartitionFunctionAsymptotics and HabiroNahmSeries; the first two consume §5.2 and §3.5 and own nothing stated here; HabiroNahmSeries consumes §§3.6, 3.7, 5.8, this roadmap being the owner; the symmetric quantum Lucas theorem is owned by QuantumEnvelopingAlgebras §0.3 and cited; vector-bundle vanishing is owned by ModularForms §10E and cited. Nothing else shared. #4856 changes this README as well and the two heads conflict in it; whichever merges second is rebased on the other.

Source independence: changed passages only. 0 passages compared with 0 sources: the change adds no roadmap prose and no locator (generated status and progress text only); the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 5–11 build Zwegers' completion (Zwegers2002) and the Bringmann–Ono mock modularity of rank deviations (BringmannOno2006). §§3.6, 3.7, 5.8 are the q-Lucas, Andrews–Gordon and Rogers–Ramanujan inputs of Calegari–Garoufalidis–Zagier 2017 on Nahm's conjecture, consumed by HabiroNahmSeries §2.7. Rests on the README overview and CGZ2017 §7.2.

## Not verifiable

- Andrews1976, GasperRahman2004, BFOR2017, Hickerson1988, AtkinSwinnertonDyer1954: uncertified or waived, not read; the change alters no locator into them.
- The pull request's description was available only in part (its long paragraphs were cut); a paragraph naming #4856 was not read.

Automatic checks set aside as false positives: the citation resolver listed "AndrewsGarvan1988, §1" (README §4.1) and "BruinierFunke2003, §3" (README §8.1) as roadmaps found nowhere; both are source keys inside a locator, not cross-roadmap citations.

## Source issues

- none

## For the human reviewers

- none
