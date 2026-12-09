# Review of EllAdicHomotopyTypesAndWeights (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `7d85c93`. The change turns the declared supplier gap for the unipotent étale category of normal varieties into a citation of AnabelianGeometryAndNonabelianChabauty §2.14; that section, re-read at this head (its proof route and Needs line changed since the last review), still states everything the old contract asked for under the same hypotheses, and the supply runs downward with no cycle. No finding remains. Checked: the seeded target §8.5 and the affected §8.4 against Weil II (5.3.8) and Poids §§7.1, 8.3 and 10, the dependency check, the automatic checks and the elaboration of `Suggested.lean`. There is one small correction (a stale pointer in the statement of §8.4, carried over from the last review) and one format note on untouched text; neither blocks, and nothing is left for a human to decide.

## C01 — The statement of §8.4 still names AnabelianGeometryAndNonabelianChabauty §§2.1–2.3 as the supplier of the geometric unipotent group of a normal variety, which the change now attributes to §2.14

A reader who follows the statement's pointer lands on §2.2, which the supplier contract of this README (line 1091) says is stated for smooth characteristic-zero curves; the group of a normal variety in any characteristic is the one §2.14 constructs, and the Needs line of §8.4 (line 870) already lists it. The statement on line 866 reads "the unipotent Tannakian fundamental group supplied by AnabelianGeometryAndNonabelianChabauty §§2.1–2.3". It would be right as "… supplied by AnabelianGeometryAndNonabelianChabauty §2.14, which extends §§2.1–2.3 to normal varieties".

## N01 — Untouched text: the README cites sources by line numbers of a private text extraction

Over a hundred locators on about seventy lines, for example "(weil-II line 3956)" and "(poids line 164)" in §8.4 (line 866) and §8.5 (line 879), name a place a reader of the published paper cannot find. Each already stands beside the source's own section and page number, so deleting the parentheticals is enough. This belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Overview, line 17: Anabelian provides the unipotent group "including its extension to all normal varieties" | 𝔸¹ over 𝔽̄_p; proper nodal cubic; 𝔾_m | 𝔸¹: normal, H¹=0, U=1 (§2.14 Check). Nodal: not normal, H¹ weight 0, excluded on both sides. 𝔾_m: U=𝔾_a | Agrees |
| Contract, line 1093, against §2.14 at this head | Clauses (a)–(d), hypothesis line, Needs line | (a) category, ω_x, completion; (b) H⁰,H¹ iso, H² injective; (c) obstruction and torsor; (d) finite towers. k alg. closed, ℓ invertible, X connected normal. Needs names no EllAdic section | Covers the old gap; no cycle |
| §8.4 comparison with §2.14 as supplier | Elliptic curve; ℙ¹−{0,1,∞}; ℙ² | E: u abelian dim 2, H²(u)=Λ²H¹ dim 1 = dim H²_ét; M⁽¹⁾=Λ(a,b). ℙ¹−3: free on 2, graded dims 2,1,2, H²=0. ℙ²: U=1, 0↪ℚ_ℓ(−1) | Consistent |
| §8.5 presentation (Needs changed; seeded) | 𝔾_m×E over 𝔽̄_p | H¹ weights (2,1,1); V (−2,−1,−1); u abelian dim 3; R=Λ²V dim 3, weights (−3,−3,−2); H²_ét dim 1+2=3, weights (2,3,3) | Inside {−2,−3,−4}; holds |
| §8.5 input chain | H¹ weights; H² bound; H² injection | H¹ in {1,2}: §5.1 with normal-h1-weights. H² in [0,4]: ordinary-cohomology-weight-bounds. Injection: 1-minimality and §2.14(b) | Every input owned |
| §8.5 sources | weil-II (5.3.8); poids (7.1), (8.3), 10 | p. 242: normal X, analogue of Morgan's theorem for unipotent ℓ-adic quotients. p. 82: Hⁿ in [0,n]², normal H¹ in {(0,1),(1,0),(1,1)}. p. 83: relations of degree −2,−3,−4 | Locators and hypotheses agree |
| Layer 8 Dependencies, line 898 | Anabelian headings at this head | §§2.1, 2.2, 2.3, 2.14 all present (2.14 is the last unit of Layer 2) | Resolves |
| §8.4 statement, line 866 (affected) | Which section supplies the normal-variety group | §2.2: smooth characteristic-zero curves (line 1091); §2.14: normal varieties, any characteristic | C01 |
| Description against this folder | Opening paragraph, table, closing line | "chiefly in … number theory"; §2.14 row present; "Every cited roadmap is on main" true for Anabelian | No remark |

Downstream use: §8.5, presentation of u_ℓ(X,x) for normal X, 6 clauses: X connected normal separated finite type, k algebraically closed, ℓ invertible → Conventions; u_ℓ(X,x) → AnabelianGeometryAndNonabelianChabauty §2.14(a) through §8.4; V≅H¹∨ in weights −1,−2 → §5.1 with gap:normal-h1-weights; L(V) and lower-central completion → §8.3, §8.3a; R finite-dimensional, dual to H²(M⁽¹⁾) → §8.3a and §2.14(b); weights of R in [−4,−2] → gap:ordinary-cohomology-weight-bounds and §8.1.

- Previous review (accepted at dbb3079, no finding): its C01 (pointer in §8.4, line 866) is not repaired and is carried as C01; its C02 (the description placed every gap in number theory) is repaired in the opening paragraph, which now says "chiefly", and is dropped; its N01 is carried. The folder is unchanged since that head.
- Sources: 4 locators checked against the text: weil-II line 3956 (p. 242); poids lines 127, 152, 164 (pp. 82–83). The other 14 seeded targets lie outside the changed and affected passages.
- Cross-roadmap citations resolved: AnabelianGeometryAndNonabelianChabauty §§2.1, 2.2, 2.3, 2.14 at this head; §2.14's new supplier CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 exists on main and never names this roadmap.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. Anabelian is at position 188 of the merge order, this roadmap at 319.
- Automatic checks: all passed on this head, including the targeted build.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllAdicHomotopyTypesAndWeights/Suggested.lean` exited 0 with no output. The file states no declaration and the change does not touch it, so there was no `#check @` comparison or one-tactic probe to run; its docstring's reasons for non-statability are unaffected by the change.
- Record: no layer, heading or item of the merge-base README is removed or retitled; no id is dropped, and no open pull request changes this folder's README in conflict.

Overlap check: read RationalHomotopyModels, EtaleHomotopyTypes, CompletedCohomologyPartII; nothing shared with the changed text. The unipotent étale category of normal varieties is owned by AnabelianGeometryAndNonabelianChabauty §2.14 and cited here.

Source independence: changed passages only; 7 changed passages compared with 2 sources (weil-II (5.3.8), poids §10), none shared: the changed text is supplier bookkeeping and the sources are in French. Largest share weil-II, as at the last review. No layer was added, removed or reordered, so the contents were not compared.

Research link: §§8.4–8.5 are Morgan's presentation theorem for the fundamental group (Morgan 1978, Theorem 9.4) in Deligne's ℓ-adic form for normal varieties (Deligne, Weil II 1980, (5.3.8); Poids 1975, §10). Rests on the README's summary and on weil-II and poids as read.

## Not verifiable

- `sga5` and `miller` are settled as uncertified; neither is cited in the changed or affected passages.

## Source issues

- none

## For the human reviewers

- none
