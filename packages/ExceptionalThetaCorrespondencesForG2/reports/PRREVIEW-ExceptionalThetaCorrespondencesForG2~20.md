# Review of ExceptionalThetaCorrespondencesForG2 (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** The six changed lines repair the two adjacent-rank-period citation corrections from the previous review; no blocking finding remains. One inherited small correction and one inherited format note remain, neither blocking. The fingerprint comparison cannot be verified because the head conflicts with its merge destination; there is no additional question for human reviewers.

## C01 — The twelve inherited supplier gaps remain

The contracts in `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/README.md`, lines 1704–1758, still request schematic centralizers, Whittaker multiplicity one, wavefront comparison, Steinberg restriction, rank-one Plancherel theory, torus distinction, division-algebra characters, two isotypic comparisons, Schwartz Ext, and two spin-factor inputs. These are inherited from main, not introduced by this repair. In a separate change, state each input in its named supplier layer, or here when special to this roadmap, and replace the request with its section citation.

## N01 — Extraction-line locators remain in the unchanged text

In `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/README.md`, line 1387 and the References preamble, private extraction-line locators accompany public theorem and page locators. The public locators suffice; the extraction-line references could be omitted.

## Previous findings

The previous review had no R findings.

- C01 — repaired: the supplier contract at line 1754 explicitly names AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 instead of attaching “Central periods” to §AL.4.1.1.
- C02 — repaired: §5.7 and the Layer 5 Dependencies, lines 1008 and 1045, now cite §AL.3.8.1 by its published section id.
- C03 — not repaired: the twelve inherited contracts remain; carried as C01, nonblocking.
- N01 — not repaired: extraction-line references remain; carried as N01, nonblocking.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.7 uses the adjacent-rank functional | n=3, V=τ generic supercuspidal, W=St on GL₂ | dim Hom(V⊗W∨,ℂ)=1; currying gives dim Hom(V,W)=1; image=W, while the zero map has image=0 | Same nonzero quotient; Pra Theorem 3 and GS Proposition 8.4 proof | Citation repaired |
| §5.7 smooth currying convention | v fixed by open K; k∈K, w′∈W∨ | T(v)(k·w′)=λ(k⁻¹v,w′)=λ(v,w′); thus T(v)∈(W∨)∨=W | Smooth dual, not unrestricted algebraic dual | None |
| Supplier contract at line 1754 | Opposite characters; spherical inputs; s=0 | ψ(u)ψ(u)⁻¹=1; normalized spherical value=1; determinant change factor at s=0 is 1 | §AL.3.8.1 supplies the stated invariant functional | Citation repaired |

Rows for untouched statements stand as in the previous review of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | SmoothRepresentationsOfLocalGroups §§SR.3.1–SR.3.4 | yes, main | yes: cuspidal support, Bernstein components and splitting | SR.3.2 supplies the projective cuspidal generator; compact center removes unramified parameters |
| 5.7 | MetaplecticAutomorphicForms §§3.4–3.8, 3.34, 3.37–3.40 | yes, main | yes: classical theta and oscillator inputs | §3.37 gives the conjugate-oscillator even/odd constituents; characteristic zero includes residue characteristic 2 |
| 5.7 | AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 | yes, main line 1817; head line 1821 | yes: nonzero invariant functional for generic adjacent ranks | m=n−1, π_m=W∨, opposite Whittaker characters; statement unchanged between main and head |
| Layer 5 Dependencies; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 | yes | yes | Same functional as the §5.7 citation |

- Source locators: 2 opened, Pra Theorem 3, pp. 173–174, and GS Proposition 8.4 and proof, pp. 26–27; no seeded target falls in the changed passages.
- Supplier inputs: the three cross-roadmap citation groups of §5.7 resolved on main; internal §§5.4–5.5 also opened. No Lean declarations changed or require signature/padding probes.
- All worker automatic checks passed, including the targeted build, dependency, section and supplier-gap checks; no failed check set aside.
- Independently rerun dependency check: `depcheck: 66 roadmaps, 244 edges, 0 problem(s)`.
- Independently rerun section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration of `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/Suggested.lean`: exit 0, no output; zero declarations.
- PR title and description remain accurate for this citation-only revision; no headings, targets or sources added; every outside file belongs to a folder or record explicitly included in this PR's scope. Core metadata is present.
- Filed text: none found.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII, GanGrossPrasadUnitaryGroups and MetaplecticAutomorphicForms scope summaries; ownership is unchanged. AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 owns the adjacent-rank functional, MetaplecticAutomorphicForms owns the classical oscillator inputs, and this roadmap owns their exceptional application. The current open/main search found the same period owner; no new construction is added.

Source independence: changed passages only: 3 citation edits compared with the supplier text, and their §5.7 context compared with 2 sources (Pra and GS); no source expression introduced. Largest-share count and arrangement comparison were not repeated: no layer was added, removed or reordered.

Research link: The roadmap formalises the exceptional theta correspondences for G₂ of Gan–Savin (2021, 2023) and Savin–Weissman (2009), used in the local Langlands conjecture for G₂ (Gan–Savin 2023); rests on the README's summary and reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README lists them: Gan–Savin, Forum Math. Pi (Cambridge, 2023); Gan–Savin, Compositio Math. 140 (2004); Savin–Weissman arXiv:0908.3340; venues read from the README's publisher links, not re-verified.

## Not verifiable

- Fingerprint comparison: the head conflicts with the branch it merges into, so no merged fingerprint report is available; record classifications were not inferred.
- Published venues of GS and SW were not reverified in this citation-only re-review, as in the previous report.

## Source issues

- none

## For the human reviewers

- none
