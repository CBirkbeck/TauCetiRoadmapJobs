# Review of AlgebraicFoliations (pull request #4690 at 72f3792)
**Verdict:** accepted

**Summary.** The bibliography repairs introduce no blocking defect, and both remarks from the previous review are repaired. There is one small correction about core metadata and no format notes. The folder is ready for human final approval; no additional human decision is requested.

## C01 — The geometry roadmap is missing its core designation

Workers selecting core mathematics will skip this roadmap. `TauCetiRoadmap/AlgebraicFoliations/metadata.toml`, line 1, contains only `topic = "math.AG"`, while the README builds algebraic geometry and commutative algebra. Add `core = true` after the topic. This is a nonblocking metadata correction.

## Previous findings

The previous report had no R-numbered findings. Its other remarks:

- C01 — repaired: the description now says all named suppliers are on main; JetSchemesAndArcSpaces, FormalLagrangeInversion and LogCalabiYauPairs are present there, and all three entries in the `depends-on` block are checked.
- N01 — repaired: README lines 1634 and 1645 identify the arXiv numbering for Cascini–Spicer and date Rebelo–Reis as arXiv:1712.10286v3 (2020). The additional Cano–Roche–Spivakovsky version clarification also matches the cached text.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §4.4, citing Cascini–Spicer §2.7 | O = ℂ⟦x,y⟧; D(x)=x, D(y)=y+x | S(x)=x, S(y)=y; N(x)=0, N(y)=x; S+N=D; [S,N]=0; Nʲ=0 on O/mʲ | Consistent | Citation version clarified |
| §7.3, citing Cano–Roche–Spivakovsky §0 | O = ℂ[x,y] localized at (x,y); L=K(x∂x+y∂y) | L∩Der(O)=O(x∂x+y∂y); generic rank=1; evaluation at origin=(0,0) | Consistent | Citation version clarified |
| §9.6, citing Rebelo–Reis §1 | x∂x+y∂y; y∂x; x²∂x+y²∂y | Linear parts: identity, nonzero square-zero matrix, zero; respectively elementary, nilpotent, degenerate | Matches all three definitions | Version and year supplied |

The rows for untouched statements stand as in the previous review, of `a37228b`.

- Incremental re-review: 7 changed lines, all bibliography; no new target, source or layer. No changes outside this folder against `origin/main...HEAD`; intervening changes from main are not this PR's edits.
- Three source versions checked: cascSpicer2025 arXiv v2 (3 September 2025), canoRocheSpivakovsky2014 arXiv v1 (7 September 2010), rebeloReis arXiv v3 (16 July 2020).
- Thirteen distinct affected locators opened: cascSpicer2025 §§2.1–2.3, 2.7–2.8, Lemmas 2.1, 2.6, 2.8, 2.9, Propositions 2.2, 2.16; canoRocheSpivakovsky2014 §0; rebeloReis §1. Seeded §§4.2, 4.4, 7.3 and 9.5 intersect these citations; the other seeded passages are unchanged.
- Four supplier sections re-read on main for the previous description correction: JetSchemesAndArcSpaces §0.2, FormalLagrangeInversion §§3.1–3.2 and LogCalabiYauPairs §1.2. Title, description and generated summary agree with the head.
- One pinned foundational declaration opened: Mathlib `Derivation`, `Mathlib/RingTheory/Derivation/Basic.lean:48`; its linearity and Leibniz fields supply the lowest rung. No Lean declaration changed.
- Worker automatic checks: every check passed. Independent elaboration: exit 0, nine `sorry` warnings only; targeted build also rerun successfully.
- Dependency output: `depcheck: 68 roadmaps, 250 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: none found.

Overlap check: the previous audit read LogCalabiYauPairs, NashBlowups and JetSchemesAndArcSpaces; its ownership conclusions stand because this diff changes only bibliography. Logarithmic normal-crossing forms belong to LogCalabiYauPairs §1.2, higher derivations to JetSchemesAndArcSpaces §0.2, and the Lie derivative and single-derivation minimal-prime result to NashBlowups §§4.2–4.3. No new construction is added; the current overlap report lists no conflicting revision or dropped citation.

Source independence: changed passages only: three bibliography entries compared with three source title/version records; no expressive prose or source arrangement is imported. Layers are unchanged, so the previous arrangement comparison stands. Its reported largest shares were druel2021 and cascSpicer2025, 14 each of 125 locators.

Research link: Layers 7–11 state the foliation, canonical class, invariance and discrepancy language of the foliated minimal model programme of McQuillan 2008, Cascini–Spicer 2021, 2025 and Druel 2021; Layers 1–5 state Brown–Kuan 1972, Seidenberg 1966 and the formal normal forms of Martinet 1981, inputs to Seidenberg's 1968 reduction theorem. Rests on the README and those sources.

Scope: mainstream mathematics — algebraic geometry: Brown–Kuan, Canadian J. Math. 24 (1972); Seidenberg, Pacific J. Math. 16 (1966); Martinet, Springer (1981); McQuillan, PAMQ 4 (2008); Saito, Tokyo IA 27 (1980). Venues verified from source headers, publisher and bibliographic records; additional geometric sources verified below.

The previous report supplied no Scope line, so the four scope tests were checked here. These are published algebraic and formal-geometric results, not personal mathematics: none of the named source authors matches CBirkbeck. The basic library contact is Mathlib's native derivations. The later theory is the foliated minimal model programme, explicitly treated by [Cascini–Spicer, Inventiones 225 (2021)](https://link.springer.com/article/10.1007/s00222-021-01037-1) and [Forum Math. Pi 13 (2025), e20](https://doi.org/10.1017/fmp.2025.10013). Central foliation notions also occur in Araujo–Druel, Advances 238 (2013), and Druel, Duke 170 (2021), verified on [Druel's publication list](https://druel.perso.math.cnrs.fr/publications.html). [Springer's contents](https://link.springer.com/book/10.1007/BFb0097185) confirm Martinet's venue; [CiNii's record](https://cir.nii.ac.jp/crid/1370306904384377991) confirms Saito's. The unchanged scope requires no maintainer exception.

## Not verifiable

- zariski1965, seidenberg1967, seidenberg1968, matsumura1986, bogomolovMcQuillan2016 and mcquillanPanazzolo2013 remain uncertified or waived as previously recorded; no new text requested.
- The description's historical count of earlier review rounds is not established by the roadmap files.

## Source issues

- none

## For the human reviewers

- none
