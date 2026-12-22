# Review of ExceptionalThetaCorrespondencesForG2 (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** No blocking finding remains. The README and Suggested.lean are unchanged since the previous review; the 50 changed lines update generated progress and status files already on main. One inherited small correction and one inherited format note remain, neither blocking; no additional decision is requested from human reviewers.

## C01 — The twelve inherited supplier gaps remain

The contracts in `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/README.md`, lines 1704–1758, still request schematic centralizers, Whittaker multiplicity one, wavefront comparison, Steinberg restriction, rank-one Plancherel theory, torus distinction, division-algebra characters, two isotypic comparisons, Schwartz Ext, and two spin-factor inputs. These are inherited from main. State each input in its named supplier layer, or here when special to this roadmap, and replace the request with its section citation.

## N01 — Extraction-line locators remain in the unchanged text

In `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/README.md`, line 1387 and the References preamble, extraction-line references accompany public theorem and page locators. The public locators suffice; the extraction-line references could be omitted.

## Previous findings

The previous report contained no R findings.

- C01 — not repaired: the twelve contracts at lines 1704–1758 remain unchanged; carried as C01, nonblocking.
- N01 — not repaired: extraction-line references remain at line 1387 and in the References preamble; carried as N01, nonblocking.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 null subspaces, cited by updated progress | Zero space; span of upper e₁ and lower e₂; span of upper e₁ and lower e₁ | Dimensions 0, 2, 2; first two have all products 0; third has product diag(1,0)≠0 | Nullity distinguishes the two planes; bound attained | No target change |
| §0.2 conjugacy boundary | Zero subspace and identity automorphism | id(0)=0; dimensions 0=0 | Dimension-zero case included | Progress records conjugacy |
| §0.9 twisted action and Pfaffian | h=zI₆, r=z², z≠0; arbitrary invertible h,r | r⁻¹hxhᵀ=x; Pf(r⁻¹hxhᵀ)=r⁻³det(h)Pf(x) | Central pairs act trivially; det(h)=r³ preserves Pfaffian | Progress records model |
| §0.9 unit stabilizer | r=1,h=I₆; general h,r | r⁻¹hehᵀ=e iff hehᵀ=re; identity gives e=e | Same similitude condition | Progress records stabilizer |
| §0.9 parabolic moduli | q=2, determinant/similitude equal to a uniformizer | P₃: 1/4; P₂: 1/32; P₁: 1/8, matching q⁻²,q⁻⁵,q⁻³ | Coordinates retained | Status frontier |
| §0.10 reflection and chamber | (1,2,3)→(6,−3,−2); (3,2,−1) | Quadratic forms 50=50; simple pairings 3,1,1>0 and 3>2>1 | Reflection and chamber witnesses agree | Updated library link only |

Rows for untouched statements stand as in the previous review of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7; Layer 5 Dependencies; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 | yes, main and head | yes: nonzero adjacent-rank invariant functional | Previously repaired citation remains unchanged |
| 8.9; Layer 8 Dependencies; supplier contract | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes, head | yes: unramified determinant Euler factor for specified r | No new ramified-factor claim |

- Source contexts opened: GS §2.4, printed p. 7, and HKT Appendix A.1, printed pp. 22–23, for the §0.2 statement cited by progress; no seeded README target changed.
- Pinned declarations opened: `TauCeti.Octonion.IsNullSubspace`, `TauCeti/Algebra/Octonion/NullSubspace.lean:71`, and `IsNullSubspace.finrank_le_two`, same file:207; dimension bound covers every field.
- All worker automatic checks passed, including targeted build, dependency, section and supplier-gap checks; none set aside.
- Independent dependency output: `depcheck: 73 roadmaps, 273 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Direct Lean elaboration: exit 0, no output. Zero declarations, so no signature or one-tactic probes apply; no Lean text changed.
- Against the merge base, all 11 layers remain; only six citation lines change. Every outside file belongs to an explicitly included folder or fingerprint record. The generated progress/status updates equal main; the citation-only PR title and description remain accurate. Core metadata is present.
- Filed text: none found.

Overlap check: read scope summaries of LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII, GanGrossPrasadUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison, MetaplecticAutomorphicForms and ModularityAndLanglandsExtensions on main; no new owned object is introduced. The exceptional correspondences remain here, classical oscillator inputs belong to MetaplecticAutomorphicForms, and the adjacent-rank period belongs to AutomorphicLFunctionsAndLocalFactors. The open/main object search found no change requiring a new ownership decision.

Source independence: changed passages only: zero README or Lean passages changed; no new source expression or reused table is introduced there. Two null-geometry source contexts were read for the progress citation. Largest-share count and arrangement comparison stand from the previous review; no layer was added, removed or reordered.

Research link: The roadmap formalises the exceptional theta correspondences for G₂ of Gan–Savin (2021, 2023) and Savin–Weissman (2009), used in the local Langlands conjecture for G₂ (Gan–Savin 2023); rests on the README's summary and reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README lists them: Gan–Savin, Forum Math. Pi (Cambridge, 2023); Gan–Savin, Compositio Math. 140 (2004); Savin–Weissman arXiv:0908.3340; venues read from the README's publisher links, not re-verified.

## Not verifiable

- Fingerprint comparison: the worker could not produce its report; record classifications were not inferred.
- Generated progress reports cite later library implementations absent from the pinned Tau Ceti checkout, including null conjugacy and PGSp₆/Jordan; their completion claims were not certified against that later revision. These reports are inherited unchanged from main.
- Published venues were not reverified in this incremental review; the previous scope determination is carried forward.

## Source issues

- none

## For the human reviewers

- none
