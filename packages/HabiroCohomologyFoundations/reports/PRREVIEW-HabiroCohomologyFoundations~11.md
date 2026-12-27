# Review of HabiroCohomologyFoundations (pull request #9430 at 9817abc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `d163a5c`. Accepted. The corrected expansion in §1.7 is true, and QH Remark A.7 as printed does fail for odd p. I recomputed the Check's instance (δ(x)=0, J=(x)) for the first three iterates at p=3 and p=5 and the first two at p=2. Every coefficient lies within the corrected form's bounds, and the coefficient of h at n=1 is −((p−1)/2)·xᵖ/p as the text says. The p^(−N) bound that §3.29 and QH Lemmas 3.29 and 4.27 rely on is unchanged. There is no finding. There are one small correction and one format note on untouched text (five inherited supplier gaps; TeX-style subscripts in §§1.23–1.25), and one format note on the changed paragraph (the letter n names two things). Nothing is left for a human to decide.

## C01 — Untouched text: five supplier statements are still written as gaps ("What … must provide") rather than as sections of their suppliers

This is in README.md, in the `### From TauCetiRoadmap: algebraic and cohomological interfaces` list (lines 2534–2542). The gaps are `gap:relative-witt-factorization` (used in §3.6), `gap:unbounded-derived-commutative` and `gap:filtered-graded-derived-commutative` (§§0.2, 1.18, 3.30), and `gap:fully-faithful-pushout` and `gap:oplax-dual-fibration` (§§5.11–5.12). Each is a statement the roadmap needs that no supplier states yet, so the sections that use them cannot be scheduled against an owner. The pull request did not introduce them and they do not block. In a separate pull request, state each one in its supplier as a new section at the end of the layer the contract names (CrystallineCohomology for the de Rham–Witt factorisation; EnhancedDerivedSheaves for the other four), and cite it. Alternatively, state any that is special to this roadmap here.

## N01 — In the corrected paragraph of §1.7, the letter n names both the iteration count and the truncation order

Line 311 now opens with "for x∈J and n≥1" for the iterate γ_q^(n). Two sentences later it uses n again for the truncation order h^n, "for some N depending on p and n". A reader can take N to depend on the iteration count. The bound on qdR needs N to be uniform in that count, which the expansion does give, since its denominators do not depend on the iterate. A second letter for the truncation order (k, say) would remove the ambiguity.

## N02 — Untouched text: TeX-style braces outside code spans in §§1.23–1.25

Lines 545 and 547 (§1.23: `σ_{a+b}`, `σ_{−a}`, `q^{a_i}`), line 570 (§1.24: `Γ_i^{a_i}`) and line 622 (§1.25) use `_{…}` and `^{…}` in running text. They would read as intended inside code spans, or written with Unicode sub- and superscripts. This is for a separate pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7 corrected expansion (y₀ ∈ D[h], deg < p−1, y₀(0) in PD ideal; yᵢ ∈ D for i≥1) | δ(x)=0, J=(x), D=ℤ_p⟨x⟩^∧; p=3, n=1,2,3 | n=1: h⁰…h⁴ coefficients x³·(1/3, −1/3, 2/9, −1/9, 1/27); v₃ bounds −1,−1,−3,−9,−27 all met | holds | none |
| same | p=3, n=2 | x⁹·(1/81, −4/27, 38/81, −2/3, 47/243); D needs v₃≥−4 at h⁰,h¹; h² allows −6 | holds; h¹ term in D | none |
| same | p=5, n=1,2; p=2, n=1,2 | p=5,n=1: x⁵·(1/5, −2/5, 2/5, −1/5, −1/25); h⁰–h³ in D, h⁴ allows 5⁻³ | holds | none |
| §1.7: QH Remark A.7 as printed fails for odd p | p=3 and p=5, n=1 | h-coefficient −x³/3 = −2x^[3] ≠ 0 and −2x⁵/5 ≠ 0; printed sum starts at h^(p−1) | printed form refuted | none |
| §1.7: h-coefficient of γ_q(x) is −((p−1)/2)·φ(x)/p | p=2,3,5 with φ(x)=xᵖ | −x²/4, −x³/3, −2x⁵/5 computed; formula gives the same | true | none |
| §1.7 Check 1 | p=3 | [3]_q = 3+3h+h²; 3/[3]_q = 1 − h + (2/3)h² + ⋯; h-term −x³/3 | true | none |
| §1.7 Check 2 (p=2 is the printed form) | p=2, n=1,2 | deg y₀ < 1; n=1 h¹ coefficient −x²/4 = 2⁻²·(−x²), y₁=−x² ∈ D | true | none |
| §1.7 consequence (p^(−N) bound mod hⁿ), used by §3.29 | p=3, truncation h³ | denominators at h⁰–h² at most 3⁻²·D across n=1,2,3 iterates | unchanged | none |
| degenerate cases | x=0; p=2 | γ_q(0)=0, all yᵢ=0; at p=2 y₀ constant, statement equals the printed one | true | none |
| fingerprint kind of §1.7 | base vs head | statement changes (y₀ may depend on h) and two Checks are added; recorded and read as strengthened | correct kind | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | DerivedDeRhamCohomology §PD.6 | yes (main) | yes: divided-power envelope and its PD ideal | the "divided-power ideal of D" |
| 1.7 | PrismaticCohomologyPartII §§5.7–5.8 | yes (main) | yes: q-PD envelopes; modulo q−1 the p-completed PD envelope (§5.8(b)) | qD and D |

- Source locators checked against the text: QH Remark A.7 (printed p.72, continuing on p.73), Lemma A.6 (p.71), Lemma 3.29 (p.38, with its use of Remark A.7 in the footnote on p.39), Lemma 4.27 (p.65): 5. Seeded sample: none of the fifteen sampled targets falls in the changed text or in the text it affects (§§1.4, 3.29).
- Library: the pinned Tau Ceti (f98bd9c) has no statement of the reverse expansion. It has `TauCeti.RingTheory.DeltaRing.QDividedPower` (the q-divided power operation) only. The README names no declaration for §1.7, so none is owed.
- Cross-roadmap citations resolved: 3 (above). No roadmap on main or at an open head cites §1.7. Only this roadmap's own §3.29 lists it among its needs, and §1.4 refers to §§1.5–1.8 in its text; both use only the denominator bound.
- Overlap check: read HabiroCohomologyFoundationsPartII, QWittVectors, RefinedTraceMethods and PrismaticCohomologyPartII on main, and #6810's copy of this README (identical to the merge base, merges cleanly), for the reverse q-divided-power expansion and its bound. Nothing is shared: a search of every roadmap on main and at the open heads finds the expansion only here.
- Automatic checks: the dependency check reports 167 roadmaps, 935 edges and 0 problems. The section check reports 0 findings against d163a5c. The supplier-gap check reports no new gap and 5 inherited (C01). The only failed check is TeX syntax, on untouched lines (N02). No change is outside the folder apart from the pull request's own fingerprint record.
- Elaboration: `Suggested.lean` (unchanged) elaborates with three `sorry` warnings and nothing else.
- Downstream use: §3.29 (Nygaard filtration after inverting p), 1 clause from §1.7 → the p^(−N) factorisation of qdR→(dR)^∧_p[1/p][[h]]/hⁿ, still provided by the corrected §1.7.
- Filed text: none found.

Source independence: changed passages only. 4 passages (the corrected statement, the sentence on the printed remark, the two Checks) were compared with QH Remark A.7 and Lemma A.6 (pp.71–73); nothing is shared beyond the forced formula and standard terms. The largest share is QH, about 154 of 293 source mentions by pattern count. Contents were not compared, since no layer is added, removed or reordered.

Research link: §1.7 is the denominator bound that Wagner, q-Hodge complexes over the Habiro ring (QH, 2025), uses in Lemma 3.29 and Lemma 4.27 for the Nygaard and flat-base-change comparisons behind Habiro descent of q-Hodge complexes. It builds on Bhatt–Scholze's prisms and q-PD envelopes (BS, 2019). This rests on README §1.7 and QH pp.38–39 and 65.

Scope: mainstream mathematics — the change corrects §1.7 of a roadmap on main and adds no target or source. Its notions (PD and q-PD envelopes) are in Bhatt–Scholze, Annals of Mathematics 196 (2022), verified on the Annals page. §1.7 itself is QH Remark A.7, in an arXiv preprint (2025) with no journal found.

## Filed text

Filed text: none found.

## Not verifiable

- The description says the Tau Ceti library proves the corrected form (commit 584544f). That commit is not in the history of the pinned Tau Ceti, so the library's statement was not opened. The README makes no such claim.

## Source issues

- **Error** in QH at Remark A.7, p.72: the source says all yᵢ, y₀ included, lie in D, so no terms in (q−1)¹,…,(q−1)^(p−2) occur; it should let y₀ be a polynomial in q−1 of degree below p−1 over D; affects a stated result.
- **Misprint** in QH at Remark A.7, proof sketch, p.72: the source writes γ_q(x) as p/[p]_q times γ(x) plus (([p]_q−p)/p)·δ(x); it should be minus, as the identity in the proof of Lemma A.6 gives; affects nothing.
- **Misprint** in QH at Remark A.7, proof sketch, p.73: the source expands p/[p]_q as u⁻¹ times the sum of p^(−i)u^(−i)(q−1)^((p−1)i); each term should carry the sign (−1)^i; affects nothing.

## For the human reviewers

- none
