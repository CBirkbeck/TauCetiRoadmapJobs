# Review of EllAdicHomotopyTypesAndWeights (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `7d85c93`. The change replaces the declared supplier gap for the unipotent étale category of normal varieties with a citation of the new AnabelianGeometryAndNonabelianChabauty §2.14. That section states everything the old contract asked for, under the same hypotheses, and its supply runs downward, with no cycle. No finding remains. The review checked the seeded target §8.5 against Weil II (5.3.8), Poids §§7.1, 8.3 and 10, and Morgan Theorem 9.4 with its correction. It also reran the check that every supplier comes earlier in the merge order, with no cycle, the automatic checks of the folder's text and form, and the elaboration of `Suggested.lean`, which elaborates cleanly. There are two small corrections, one about a stale pointer in §8.4 and one about the pull request's title, and one format note on untouched text. None blocks, and nothing is left for a human to decide.

## C01 — The statement of §8.4 still names AnabelianGeometryAndNonabelianChabauty §§2.1–2.3 as the supplier of the geometric unipotent group of a normal variety, which the change now attributes to §2.14

A reader who follows the statement's pointer lands on §2.2, which, as the contract on line 1091 says, is stated for smooth characteristic-zero curves. The normal-variety group, in any characteristic, is the one §2.14 constructs, and the Needs line of §8.4 (line 870) already lists it. The statement on line 866 reads "the unipotent Tannakian fundamental group supplied by AnabelianGeometryAndNonabelianChabauty §§2.1–2.3". It would be right as "… supplied by AnabelianGeometryAndNonabelianChabauty §2.14, which extends §§2.1–2.3 to normal varieties". The Scope paragraph (line 979, "§§2.1–2.3 retains tensor reconstruction and the geometric unipotent group") could name §2.14 in the same way.

## C02 — The title and opening sentence of the description place every closed gap in number-theory roadmaps, but this roadmap is ℓ-adic homotopy theory and the description never names it

The title says "Close 47 declared supplier gaps of the analytic, explicit and Diophantine number theory roadmaps". The first paragraph says the pull request "closes 47 of them in analytic, explicit and Diophantine number theory". The change here, gap `normal-variety-unipotent-category` turned into a citation of AnabelianGeometryAndNonabelianChabauty §2.14, appears only inside the aggregate "Citations in 27 consumer roadmaps". A reader looking for changes to this roadmap finds none named. Two fixes would work, either one: add "(consumed by EllAdicHomotopyTypesAndWeights §§8.4–8.5)" to the §2.14 row of the table, or widen the title to "… of number theory and neighbouring roadmaps".

## N01 — Untouched text: the README cites sources by line numbers of the worker's text extractions

There are 128 such locators on 87 lines, for example "(weil-II line 3956)" and "(poids line 164)" in §8.4 (line 866) and §8.5 (line 879), and "morgan line 1017" in the RationalHomotopyModels contracts. A reader of the published paper cannot resolve them. Each already sits beside the source's own theorem or page number, so deleting the parentheticals is enough. This belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Overview, line 17: AnabelianGeometryAndNonabelianChabauty provides the unipotent group "including its extension to all normal varieties" | 𝔸¹ over 𝔽̄_p; proper nodal rational curve; two points; Spec of dual numbers | 𝔸¹: normal, §2.14 applies, H¹=0, U=1. Nodal: not normal, H¹ weight 0, excluded. Disconnected or nonreduced: excluded by §2.14 and by line 15 | Agrees |
| Contract, line 1093, against §2.14 at head | Clauses (a)–(d), hypotheses, Needs line | (a) category, ω_x, completion; (b) H¹ iso, H² injective; (c) obstruction, torsor; (d) finite towers. k alg. closed, ℓ invertible, connected normal. Needs: no EllAdic | Covers the old gap entirely |
| §8.4 comparison with §2.14 as supplier | Elliptic curve; ℙ¹−{0,1,∞}; ℙ² | E: u abelian, dim 2, H²(u)=1=H²_et; M⁽¹⁾=Λ(a,b), H²=1. ℙ¹−3: depth-2 dimension 3 on both sides, H²=0. ℙ²: U=1, H²(M⁽¹⁾)=0↪ℚ_ℓ(−1) | Consistent |
| §8.5 presentation (Needs changed) | 𝔾_m×E over 𝔽̄_p | V weights (−2,−1,−1); u abelian; R=Λ²V weights (−3,−3,−2), dim 3 = dim H²_et with weights (3,3,2) | Inside {−2,−3,−4}; holds |
| §8.5 input chain | Normal H¹ weights; H² bound | H¹ weights 1,2 from §5.1 via normal-h1-weights; H² in [0,4] via ordinary-cohomology-weight-bounds; H² injection from 1-minimality and §2.14(b) | Every input owned |
| §8.5 sources (seeded) | weil-II (5.3.8); poids §§7.1, 8.3, 10; morgan Thm 9.4; correction Thm 9.2 | p. 242 normal-X analogue; p. 83 generators −1,−2, relations −2,−3,−4; p. 82 H¹ in {1,2}, H² ≤4; pp. 198–199 smooth V−D; p. 185 | Locators and hypotheses agree |
| Layer 8 Dependencies, line 898 | Anabelian headings at head and at 8 open heads | §§2.1, 2.2, 2.3, 2.14 present here; open heads stop at §2.13; none defines another §2.14 | Resolves |
| §8.4 statement, line 866 (affected) | Which section supplies the normal-variety group | §2.2 is for smooth characteristic-zero curves (line 1091); §2.14 covers normal varieties in any characteristic | C01 |
| Description against this folder | Table, closing line, title | §2.14 row present; "Every cited roadmap is on main" true for Anabelian; title restricts to number theory; this roadmap unnamed | C02 |

Downstream use: §8.5, presentation of u_ℓ(X,x) for normal X, 6 clauses: X connected normal separated finite type, k algebraically closed, ℓ invertible → Conventions; u_ℓ(X,x) → AnabelianGeometryAndNonabelianChabauty §2.14(a) through §8.4; V≅H¹∨ in weights −1,−2 → §5.1 with gap:normal-h1-weights; L(V) and lower-central completion → §8.3, §8.3a; R finite-dimensional, dual to H²(M⁽¹⁾) → §8.3a and §2.14(b); weights of R in [−4,−2] → gap:ordinary-cohomology-weight-bounds and §8.1.

- Previous review: of an earlier pull request, accepted with no open finding, so there was nothing to re-check.
- Sources: 6 locators of the seeded target §8.5 checked against the text: weil-II line 3956 (p. 242); poids lines 127, 152 and 164 (pp. 82–83); morgan line 2245 (pp. 198–199); morgan-correction line 29 (p. 185). The other 14 seeded targets lie outside the changed and affected passages.
- Cross-roadmap citations resolved: AnabelianGeometryAndNonabelianChabauty §§2.1, 2.2, 2.3, 2.14 at this head. At the heads of the 8 open pull requests the overlap report names, this README is identical to main's and Anabelian's Layer 2 ends at §2.13.
- Library at the pin: Tau Ceti has Tannaka reconstruction for algebraic groups (`TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/`) and the Galois group of a field as a fibre-functor automorphism group (`TauCeti/AlgebraicGeometry/FiniteEtale/Galois/FundamentalGroup.lean`). It has no lisse ℚ_ℓ-sheaves and no unipotent completion, so the docstring's reason that §§8.4–8.5 are not statable stands.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Anabelian is at position 188 of the merge order and this roadmap at 319; Anabelian's new line naming this roadmap is a consumer note, not a supply edge.
- Gate rerun: every check 0 except the check for files outside the folder (44, set aside below). The worker's run, including the targeted build, passed every check.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllAdicHomotopyTypesAndWeights/Suggested.lean` exited 0 with no output. The file has no declaration and the pull request does not change it, so there was no `#check @` comparison or one-tactic probe to run.
- Record: no layer, heading or item of the merge-base README is removed or retitled; the overlap report lists no dropped or only-open ids.

Overlap check: read RationalHomotopyModels, EtaleHomotopyTypes, CompletedCohomologyPartII; nothing shared with the changed text. The normal-variety unipotent étale category is owned by AnabelianGeometryAndNonabelianChabauty §2.14 and cited here. On main only that roadmap, this one and PeriodsAndSpecialValues (the motivic π₁ of ℙ¹−{0,1,∞} only) mention unipotent fundamental groups.

Source independence: changed passages only; 7 changed passages compared with 2 sources (weil-II (5.3.8), poids §10), none shared: the changed text is supplier bookkeeping and the sources are in French. Largest share weil-II, 35 of 53 linked citations. No layer was added, removed or reordered, so the contents were not compared.

Research link: §§8.4–8.5 are Morgan's presentation theorem for the fundamental group (Morgan 1978, Theorem 9.4) in Deligne's ℓ-adic form for normal varieties (Weil II 1980, (5.3.8); Poids 1975, §10). This rests on the README's summary and on weil-II and poids as read.

## Not verifiable

- `sga5` and `miller` are settled as uncertified; neither is cited in the changed or affected passages.

Automatic checks set aside as false positives: the check for files changed outside the roadmap folder flagged 44 files in the 43 other roadmap folders this pull request also revises. They are the pull request's own, each with its own review, and nothing changes outside them.

## Source issues

- none

## For the human reviewers

- none
