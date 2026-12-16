# Review of StructuralRamseyAndTopologicalDynamics (pull request #5503 at c5da09b)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. §0.4 now amalgamates the orders through a strong amalgam of the reducts, and the above/below ordering stands where it belongs, as the route for the forward half of KPT Proposition 5.3; both routes were recomputed on instances. The two small corrections and the format note are repaired as well, and this review adds no remark. Two licence questions remain for a human, unchanged.

## Previous findings

- R01 — repaired: "take a strong amalgam of the reducts. The orders of the two factors agree on the image of the base, and the two images meet only there, so their union extends to a linear order of the amalgam".
- C01 — repaired: "Four other roadmaps supply the rest", with "ClassicalErgodicTheory: the natural extension of an endomorphism and its history law (§0.7)"; Layer 0 Dependencies read "RandomGraphs Layer 1 and §§2.2 and 4.2".
- C02 — repaired: the module docstring reads "and the shift of Tau Ceti's natural extension as a `ℤ`-action (Layer 1)".
- N01 — repaired: "the history law with its uniqueness, for §§1.6 and 4.5 (in the library, `TauCeti.existsUnique_naturalExtensionHistoryLaw`)".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.4 strong AP of `K` ⇒ AP of `K ∗ LO`, new route | `A={a}`, `B={b<a}`, `C={c<a}`; `B={a<b}`, `C={c<a}`; `A=∅` | cuts `∅,∅`: `b<c<a`, both maps order embeddings; cuts `{a},∅`: `c<a<b`; empty base: one cut, all of `B` before `C` | holds | none |
| 0.4 the rule defines a linear order | new `b`, `c` with cuts `S_b ⊊ S_c` of the base | some `a ∈ S_c ∖ S_b` gives `b<a<c`, forced; equal cuts: `b` first; order is lexicographic in (cut, factor, own order), so transitive | holds | none |
| 0.4 Prop. 5.3 forward half, route | `A≠∅`, `f(A)<B∖f(A)`, `C∖g(A)<g(A)`; `A=∅`, one-point `B`, `C` | `r(b)=s(c)` gives `r(f(a))<d<s(g(a))=r(f(a))`, absurd; `A=∅`: `B`, `C` amalgamate in one point, so nonemptiness is needed | holds over nonempty bases | none |
| summary: four supplier roadmaps | supplier contract headings | RandomGraphs, AmenableGroups, ClassicalErgodicTheory, CountableStructureSpaces: 4 headings, 4 bullets | agrees | none |

The rows for the untouched statements stand as in the previous review, of `b7a3036`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | RandomGraphs Layer 1 | yes, on main | yes: strong amalgamation of representative families, the free amalgam of finite graphs | also in the Layer 0 Dependencies now |
| Summary, contracts (§§1.6, 4.5) | ClassicalErgodicTheory §0.7 | yes, on main | yes: natural extension of an endomorphism, unique invariant law over `μ` | library name now marked as the library's |

- Source locators checked against the text this round: 1 (KPT Proposition 5.3 and its proof, p. 27 of arXiv v4; KPT lines 1198–1220): the above/below orders are chosen in the implication from amalgamation of the ordered class to strong amalgamation, and the other implication uses only disjointness of the three sets, as the README now has it.
- Library declarations opened at the pin: 1, `TauCeti.existsUnique_naturalExtensionHistoryLaw` in `TauCeti/Dynamics/Ergodic/NaturalExtension/HistoryLaw.lean`.
- Cross-roadmap citations resolved: 2 of 2 in the changed passages, on main.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates; the only warnings are 24 `declaration uses sorry`. The change touches only the module docstring of the Lean file, so no signature changed.
- The pull request's text agrees with this head: a new roadmap, five layers, 24 admitted targets, the four supplier roadmaps with ClassicalErgodicTheory §0.7 among them.

Overlap check: read RandomGraphs, CountableStructureSpaces, RamseyNumbers (and ClassicalErgodicTheory §0.7); strong amalgamation and the free amalgam → RandomGraphs Layer 1, cited; the logic action and closed stabilizers → CountableStructureSpaces §1.2, cited; natural extensions → ClassicalErgodicTheory, cited; Ramsey numbers and Hales–Jewett → RamseyNumbers and Mathlib, not restated.

Source independence: changed passages only; 2 passages compared with 1 source (KPT, proof of Proposition 5.3), none shared; largest share KPT, 27 of 68 locators; no layer added, removed or reordered, so the comparison of contents stands: independent. Henson 1971, Nešetřil 1995, Oxtoby 1952 and Downarowicz 2005 could not be read.

Research link: Layers 1–3 are the correspondence of Kechris–Pestov–Todorčević (2005) between Ramsey classes, extreme amenability and universal minimal flows; Layer 4 reaches Angel–Kechris–Lyons (2014) on unique ergodicity. Nguyen Van Thé (2013) and Zucker's metrizability results, named as out of scope, build on it. Rests on the README and the sources read.

## Not verifiable

- Henson 1971 (§0.4: §2, condition (Aₚ), Lemmas 2.1–2.2, Theorem 2.3): the publisher's host is in no licence class of the sources service; not read, untouched by this change.
- Nešetřil 1995, p. 1376; Oxtoby 1952 §10; Downarowicz 2005 Example 10.3; Pestov 1998; Glasner–Weiss 2002; Nešetřil–Rödl 1977: no legal copy; each is cited through KPT or Deka–Jackson–Kwietniak–Mance, which were read in the previous review.
- The agreement of KPT's journal numbering with arXiv `math/0305241`: only the arXiv version (v4) was read.

## Source issues

- **Misprint** in KPT at Proposition 5.3, proof, p. 27 of arXiv v4: the source says the second embedding goes from `B₀` to `C₀`, and compares `C₀ ∖ g(A₀)` with `f(A₀)`; it should be an embedding from `A₀` to `C₀`, and a comparison with `g(A₀)`; affects nothing.

## For the human reviewers

- **Licence.** Henson, Pacific J. Math. 38 (1971): the publisher's page is on a host the sources service does not classify; the copy was not fetched, so the §0.4 locators rest on the author's check alone.
- **Licence.** §4.5 follows an arXiv preprint (2210.08937, version 1 read) for Oxtoby's subshift; the original papers it credits were not read.
