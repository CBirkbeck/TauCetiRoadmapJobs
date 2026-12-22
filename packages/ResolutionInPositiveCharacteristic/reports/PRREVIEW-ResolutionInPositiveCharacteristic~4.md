# Review of ResolutionInPositiveCharacteristic (pull request #7690 at 02752b8)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the last review, and the pull request's title and description agree with this head. The two edits made since then in supplier folders are correct: SchemeAndStackFoundations §4.26(a) now requires every exponent to be at least one, and StableReduction gains a true consumer entry for this roadmap. There is one small correction, a second section id shared with another open pull request, which does not block; there are no format notes. One attribution question is left for the human reviewers.

## C01 — Another open pull request also adds a SchemeAndStackFoundations §4.26

If both additions merge under the same id, this roadmap's citations of SchemeAndStackFoundations §4.26 point at the wrong statement. This pull request adds “Ideal sheaves monomial along a strict normal crossings support” at the end of Layer 4; at its head, #7915 (TwistedBundlesAndHermitianPencilsPartII) adds “The embedding of a blow-up by generators of its centre” as §4.26, followed by its §4.27. Main ends Layer 4 at §4.25.

The second to merge renumbers its addition and its citations. For this roadmap those stand in the Conventions, the *Needs:* lines of §§1.1, 2.3, 3.3, 7.1, 7.2 and 9.4, the Dependencies of Layers 1, 2, 3, 7 and 9, the scope section and the supplier contracts, as the description already lists. Nothing needs to change before then.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- C01 — not repaired: deferred (D02)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SchemeAndStackFoundations §4.26(a), minimal primes and radical (changed since `afffa68`; cited by §§1.1, 2.3, 3.3, 7.1, 7.2, 9.4) | R = k[x,y] localised at (x,y); exponents (1,0), then (2,1) | (1,0): ideal (x), minimal primes {(x)}, radical (x), against claimed {(x),(y)} and (xy). (2,1): (x²y), minimal primes {(x),(y)}, radical (xy) | false with a zero exponent, true with all eᵢ ≥ 1; the new hypothesis is the right one | none |
| This roadmap's summary of §4.26(a) in its supplier contracts | same ring, exponents (2,1); n = 0 | the summary's exponents are those of its monomial ideals, eᵢ ≥ 1, and it says n ≥ 1; n = 0 gives R, no minimal prime | agrees with the repaired clause | none |
| StableReduction consumer entry for §2.9, clauses (a)–(e) | §8.1 for X projective over k; §8.2 with I = {0,1} | §8.1 route uses (a), (c), then (d); §8.2 uses form (e) with S × Proj ℤ[x₀,x₁] = ℙ¹_S; *Needs:* of §§8.1, 8.2, 9.1–9.4 all cite §2.9, §8.2 also §2.5 | entry true | none |

The rows for untouched statements stand as in the previous review, of `afffa68`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SchemeAndStackFoundations §4.26 (addition, changed) | SchemeAndStackFoundations §4.17 (its own); Tau Ceti `AlgebraicGeometry.Scheme.SNCData.IsTransverse.exists_stalkIdeal_eq_span` | yes: declared in TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean, in that namespace | yes: local equations, part of a regular system of parameters, product generating the stalk | only the way the name is written changed |
| StableReduction downstream consumers (added entry) | ResolutionInPositiveCharacteristic §§8.1, 8.2, 9.1–9.4 | yes, at this head | yes: each *Needs:* line cites §2.9; §8.2 cites §2.5 | names only which roadmap uses §§2.5 and 2.9 |

Overlap check: as in the previous review (NormalizedLinksAndModelFunctions, MinimalModelProgramDictionary, LocalUniformization, NashBlowups, WeightedBlowUps; nothing shared beyond what is cited); read again at their heads the SchemeAndStackFoundations additions of #4629, #7685, #7710 and #7915: different subjects under the shared ids 0.32 and 4.26, no shared object.

- Changed passages: none in the folder; outside it, three hunks of SchemeAndStackFoundations §4.26 and one consumer entry of StableReduction, all read.
- Library declarations opened at the pin: 1 (`exists_stalkIdeal_eq_span`, in the namespace `AlgebraicGeometry.Scheme.SNCData.IsTransverse`).
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§0.32 and 4.26 at this head, at main (Layer 0 ends at 0.31, Layer 4 at 4.25) and at four open heads; StableReduction §§2.5 and 2.9.
- Automatic checks: all passed. Rerun: `depcheck: 83 roadmaps, 328 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45`. No UPWARD or CYCLE line. Changes outside the roadmap folder and the four supplier folders: none.
- Elaboration: `lake env lean` on `Suggested.lean` gives twelve `sorry` warnings and nothing else.
- Seeded sample: none of the 15 targets falls in a changed passage.
- Pull request text: title, summary block and prose read against this head. It adds the roadmap (three files, 35 declarations); the four supplier folders gain sections 6.8, 6.9, 10.4, 0.5, 2.6, 0.32, 4.26 and 2.9, one consumer entry in LocalUniformization (§§0.5, 2.6) and one in StableReduction (§§2.5, 2.9), as stated; the lists of citations of §§0.32 and 4.26 match the README; the competing additions of #4629, #7685, #7710 and #7915 are as described. No sentence contradicted, no change left unstated.
- Filed text: none found.

Source independence: changed passages only: the folder has no changed passage and the supplier edits cite no source, so 0 passages compared; no layer added, removed or reordered, so the contents comparison of the earlier review stands (largest share OAI26lib, 42 of 48 citation groups).

Research link: the conditional resolution statements supply the function-field route named in the README. The SNC compactification supplies Jannsen's (RS), used in his Hasse-principle results for higher-dimensional fields (Jannsen 2016, Definition 4.18 and Theorem 4.19; arXiv v2 pp. 39–40).

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published and personal mathematics and importance for 7.2, 8.1, 9.1–9.3, 9.4(c): openai/math lean/OAI at 25d68c0, its FunctionFieldBSD resolution input, consumed by the Tate-divisor route built on its tensor geometry. Field: algebraic geometry. (RS)_k: Jannsen, Annals of Mathematics 183 (2016), publisher's page.

## Filed text

Filed text: none found.

## Not verifiable

- OAI26lib was read as text at commit 25d68c0 and not built, so its proofs are not certified here.

## Source issues

- none

## For the human reviewers

- Licence/attribution: `IsGrading`, `IsIntegrallyClosedIdeal` and `Resolves` in `Suggested.lean` closely follow definitions in OAI26lib (Resolution/Graded/Basic.lean, RingTheory/IdealClosure.lean), an Apache-2.0 repository; confirm what attribution this adaptation requires.
