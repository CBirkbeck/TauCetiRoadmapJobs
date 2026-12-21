# Review of ExceptionalThetaCorrespondencesForG2 (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `7bd4391`. The change narrows four citations of AutomorphicLFunctionsAndLocalFactors from the whole layer AL.4 to §AL.4.1.1 (the §8.9 needs line, the Layer 8 Dependencies, the scope paragraph and the supplier contract); the cited section exists at this head and on main and states exactly what §8.9 uses, so there is no finding. There are three small corrections and one format note, none blocking (two of the corrections and the note concern untouched text); nothing is left for a human to decide.

## C01 — After the narrowing, "its 'Central periods'" in the supplier contract points at §AL.4.1.1, which has no such part

In the contract paragraph under "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors and …PartII" (README line 1754) the sentence now reads "so §AL.4.1.1 alone does not select r; its “Central periods”, target normalized-rs-period, supplies the nonzero adjacent-rank invariant functional". The possessive now attaches to a single section about Satake polynomials; a reader looking for central periods inside §AL.4.1.1 finds nothing. In the supplier, "Central periods" is §AL.3.8, and the nonzero invariant adjacent-rank functional for generic inputs with opposite Whittaker characters is §AL.3.8.1 (The normalized adjacent-rank period). The smallest change: "…does not select r. AutomorphicLFunctionsAndLocalFactors §AL.3.8.1 supplies the nonzero adjacent-rank invariant functional…".

## C02 — Untouched text: §5.7's needs line and the Layer 5 Dependencies cite the adjacent-rank period by a label the supplier does not carry

README lines 1008 and 1045 cite AutomorphicLFunctionsAndLocalFactors, “Central periods”, target normalized-rs-period. The string `normalized-rs-period` occurs nowhere in the supplier's README, on main or at this head, and the citation carries no section sign, so the section-level need is not recorded against §AL.3.8.1. This pull request's own aim (sectional citations of that supplier) would be served by writing `AutomorphicLFunctionsAndLocalFactors §AL.3.8.1` in both places. For a separate change; nothing here depends on it.

## C03 — Untouched text: the twelve supplier gaps the roadmap has on main remain

The README still carries twelve "must provide" contracts (schematic-centralizers, quasisplit-whittaker, wavefront-all-residue, steinberg-unipotent, rank-one-plancherel, prime-degree-torus-distinction, local-division-characters, isotypic-parabolic, isotypic-compact, schwartz-ext, ramified-spin-factor, bg-spin-integral); the changed §8.9 needs line names the last two. None is introduced by this change. The repair, for a separate change, is the usual one: state each as a new section at the end of the named layer of its supplier (or here, when it is special to this roadmap) and cite that section.

## N01 — Untouched text: locators into a private text extraction

The §8.9 paragraphs (for example "(SW lines 2415–2426, 2473–2490)") and the References preamble cite line numbers of a text extraction that a reader of the arXiv version cannot resolve. The printed theorem and page numbers beside them suffice.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §8.9 needs AL §AL.4.1.1 for the unramified spin factor | t=1 with r=spin (dim 1+3+3+1=8); r trivial; r=r₁⊕r₂ | README: (1−T)⁸ and 1−T. §AL.4.1.1: P=det(1−T r(t)), r(t)=a gives 1−aT, P_{r⊕r′}=P_rP_{r′}; so (1−T)⁸ and 1−T | agree; §AL.4.1.1 takes arbitrary finite-dimensional r, covering Spin | none |
| "§AL.4.1.1 alone does not select r" (contract) | r=spin vs r=trivial at t=1 | (1−T)⁸ ≠ 1−T; the section is parametrised by r and fixes none | true | none |
| "its Central periods … supplies the adjacent-rank functional" | look for the functional in §AL.4.1.1 and in §AL.3.8.1 | §AL.4.1.1: none. §AL.3.8.1: λ♮ nonzero, H-invariant, opposite Whittaker characters, m and m+1 | located in §AL.3.8.1, not §AL.4.1.1 | C01 |
| §8.9 Check: normalized exponent −1 | α∨(ϖ): sim=ϖ², det₅₆=ϖ⁵⁶ | \|det₅₆\|^(3/28)=q^(−56·3/28)=q⁻⁶; \|sim\|³=q⁻⁶; δP₄^(1/2)=\|sim\|⁴, exponent 3−4=−1 | agree (untouched; cited by the changed line) | none |
| §8.9 first sentence against SW Prop. 4.6 | Θ(σ)≠0 ⇔ Sh(σ)≠0, lift generic supercuspidal irreducible | SW line 1921–1923 (printed p. 37): the same equivalence and conclusion for generic supercuspidal σ of PGSp₆ | supported | none |
| Scope paragraph "Unramified spin factors are AL §AL.4.1.1" | ownership | §AL.4.1.1 owns det(1−T r(t)) for a supplied r; Spin r from SpinRepresentations Layer 4 | consistent with the contract | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.9 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes, head line 2327 (main line 2321) | yes: unramified Euler factor for any finite-dimensional r | the changed citation |
| 8.9 | LieHighestWeight Layer 8 (written RepresentationTheory/LieHighestWeight Layer 8) | yes, on main: "Layer 8: the exceptional Lie algebras, explicitly" | yes (split exceptional Lie algebras, for the F₄ and E₈ models) | unchanged |
| 8.9 | ReductiveGroups Layer 9 | yes | yes (Chevalley–Demazure groups) | unchanged |
| 8.9 | SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.3 | yes | yes (induction, Jacquet functors, Whittaker functionals) | unchanged |
| 8.9 | SpinRepresentations Layer 4 (written RepresentationTheory/SpinRepresentations Layer 4) | yes, on main: "Layer 4: the spin and half-spin representations" | yes (the degree-eight spin representation of Spin₇) | unchanged |
| 8.9 | AutomorphicLFunctionsAndLocalFactorsPartII, gaps ramified-spin-factor and bg-spin-integral | gap contracts, on main already | not supplied | inherited; C03 |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | only §8.9 in Layer 8 cites this supplier |

- Source locators checked against the text: 1 (SW Proposition 4.6, p. 37); none of the seeded sample falls in the changed or affected passages.
- Supplier sections opened: §AL.4.1.1, §AL.3.8 and §AL.3.8.1 at this head and on main; the pull request does not alter either statement.
- Merge base against head: 11 layers, none removed, retitled or added; no heading and no Lean declaration changed.
- Fingerprints: Layer 8 and §§8.1–8.10 recorded editorial; the change is a narrowed citation with no statement, hypothesis or conclusion altered, so editorial is right.
- Dependency check: `depcheck: 55 roadmaps, 198 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7`. Citation-sign check: 0 problems.
- Elaboration of `TauCetiRoadmap/ExceptionalThetaCorrespondencesForG2/Suggested.lean`: no output (no declarations; the docstring names no headline as statable); unchanged by the pull request.
- Changes outside the folder: only the pull request's other roadmap folders and its fingerprint record.
- Pull request text: the first bullet of the description covers this folder's change; nothing contradicted.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII, GanGrossPrasadUnitaryGroups, MetaplecticAutomorphicForms; the change moves no ownership; nothing shared.

Source independence: changed passages only: 4 passages compared with 1 source (SW), none shared (the changed words are section ids); largest share and contents not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap formalises the exceptional theta correspondences for G₂ of Gan–Savin (2021, 2023) and Savin–Weissman (2009), used in the local Langlands conjecture for G₂ (Gan–Savin 2023); rests on the README's summary and reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README lists them: Gan–Savin, Forum Math. Pi (Cambridge, 2023); Gan–Savin, Compositio Math. 140 (2004); Savin–Weissman arXiv:0908.3340; venues read from the README's publisher links, not re-verified.

## Not verifiable

- The published venue of GS and SW: read only as arXiv versions; not needed for this change.

## Source issues

- none

## For the human reviewers

- none
