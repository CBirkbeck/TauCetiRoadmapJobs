# Review of HabiroCohomologyFoundations (pull request #9430 at 9817abc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `d163a5c`. Accepted: the corrected reverse expansion of §1.7 is true on every instance I computed, and QH Remark A.7 as printed does fail for odd p. I recomputed γ_q^(n)(x) on ℤ_p[x] with J=(x) for three δ-structures (δ(x)=0, 1, x) at p=2, 3, 5; every coefficient lies within the corrected bounds, and the coefficient of h at n=1 is −((p−1)/2)·φ(x)/p as stated. The p^(−N) bound that §3.29 uses is unchanged. No finding; the previous review had none to repair. One small correction and one format note concern untouched text, and one format note the changed paragraph. Nothing is left for a human to decide.

## C01 — Untouched text: five supplier statements are still written as gaps ("What … must provide") rather than as sections of their suppliers

In README.md, under `### From TauCetiRoadmap: algebraic and cohomological interfaces`, the roadmap names `gap:relative-witt-factorization` (used in §3.6), `gap:unbounded-derived-commutative` and `gap:filtered-graded-derived-commutative` (§§0.2, 1.18, 3.30), and `gap:fully-faithful-pushout` and `gap:oplax-dual-fibration` (§§5.11–5.12). Each is a statement no supplier states yet, so the sections that rest on them have no owner to be scheduled against. This pull request did not write them and they do not block it. In a separate pull request, state each in its supplier as a new section at the end of the layer the contract names (CrystallineCohomology for the de Rham–Witt factorisation, EnhancedDerivedSheaves for the other four) and cite it, or state here any that is special to this roadmap.

## N01 — In the corrected paragraph of §1.7 the letter n names both the iterate and the truncation order

Line 311 now opens "for x∈J and n≥1" for γ_q^(n), and two sentences later writes "truncation order n … for some N depending on p and n". The bound on qdR needs N independent of the iterate, which the expansion gives (its denominators do not depend on the iterate: at p=3 the coefficients of h⁰–h³ have the same bounds for the first, second and third iterate). A second letter for the truncation order would make that plain.

## N02 — Untouched text: TeX-style braces outside code spans in §§1.23–1.25

Lines 545, 547, 570 and 622 write `σ_{a+b}`, `q^{a_i}`, `Γ_i^{a_i}` in running text; a code span or Unicode sub- and superscripts would render as intended. For a separate pull request.

## Verified sound

Previous review: no findings, so none to repair; the head is the one it read.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7 corrected expansion | P=ℤ_p[x], J=(x), δ(x)=0; p=3, iterates 1–3 mod h⁴; iterates 1–2 mod h⁵ | every coefficient c·x^m h^k has v₃(c)+v₃(m!) ≥ 0 for k≤1, ≥ −2(1+⋯+3^(k−2)) for k≥2; h⁰ part has m≥1 | holds | none |
| same | δ(x)=1 and δ(x)=x; p=2 (iterates 1–3 mod h⁵), p=3 (1–2 mod h⁵), p=5 (1 mod h⁶) | all coefficients within bounds; no x⁰h⁰ term in any iterate | holds | none |
| §1.7: printed Remark A.7 fails for odd p | p=3, 5, first iterate, δ(x)=0 | h-coefficient −x³/3 = −2·x³/3! ≠ 0; −2x⁵/5 ≠ 0; printed sum starts at h² resp. h⁴ | printed form refuted | none |
| §1.7: h-coefficient of γ_q(x) is −((p−1)/2)φ(x)/p | δ(x)=1: p=2,3,5 | −x²/4−1/2; −x³/3−1; −2x⁵/5−2; formula with φ(x)=x^p+p gives the same | true | none |
| §1.7 Check 1 | p=3, δ(x)=0 | [3]_q=3+3h+h²; γ_q(x)=x³/3−(x³/3)h+⋯; x³/3=2·x^[3]∈D | true | none |
| §1.7 Check 2 | p=2, all three δ | h¹ coefficient −x²/4 (−1/2, −x/2 extra): in 2⁻²D; y₀ degree 0 | true | none |
| §1.7 consequence, as used by §3.29 | QH Lemma 3.29 proof and Lemma 4.27 proof | both use only the factorisation through p^(−N)(…)/hⁿ (QH lines 1749–1750, 2990–2991); denominators unchanged by the correction | unchanged | none |
| degenerate | x=0; p=2 | γ_q(0)=0; p=2 statement equals the printed one | true | none |
| fingerprint kind of §1.7 | base vs head | conclusion changes (y₀ may depend on h), Checks added; recorded and read as strengthened | right kind | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | DerivedDeRhamCohomology §PD.6 | yes (main) | yes: divided-power envelopes and their PD ideal | "the divided-power ideal of D" |
| 1.7 | PrismaticCohomologyPartII §§5.7–5.8 | yes (main) | yes: q-PD envelope; modulo q−1 the p-completed PD envelope with its complete PD ideal (5.8(b)) | qD and D |

- Source locators checked against the text: QH Remark A.7 (printed pp.72–73, QH lines 3324–3340), Lemma A.6 (p.71), Lemma A.5 (p.71, beside untouched §1.5: agrees), Lemma 3.29's use of A.7 (QH line 1749), Lemma 4.27's proof (QH line 2990): 5. No target of the seeded sample lies in the changed text or in §3.29, the one section that needs §1.7.
- Library: the pinned Tau Ceti (f98bd9c) has `TauCeti/RingTheory/DeltaRing/QDividedPower.lean` and no statement of the reverse expansion; the README names no declaration for §1.7.
- Cross-roadmap citations resolved: 2 (table). No roadmap on main cites HabiroCohomologyFoundations §1.7; inside the roadmap only §3.29 needs it.
- Overlap check: read HabiroCohomologyFoundationsPartII, QWittVectors, RefinedTraceMethods, PrismaticCohomologyPartII; nothing shared (PD and q-PD envelopes are owned by DerivedDeRhamCohomology and PrismaticCohomologyPartII and cited). The other open pull request touching this roadmap merges cleanly with this one.
- Automatic checks, run again: dependency check `depcheck: 156 roadmaps, 895 edges, 0 problem(s)`; section check `sections: 0 finding(s) against d163a5cce7e5`; no new supplier gap, five inherited (C01); TeX syntax on untouched lines (N02); nothing changed outside the folder but the pull request's own fingerprint record.
- Elaboration: `Suggested.lean` (unchanged) elaborates with three `sorry` warnings only.
- Downstream use: §3.29, 1 clause from §1.7: the factorisation of qdR→(dR)^∧_p[1/p][[h]]/hⁿ through p^(−N) → §1.7's consequence, which the corrected expansion still gives.
- Pull request text: title and description agree with the head (one section, README only, recorded as strengthened, §3.29 the only consumer).
- Filed text: none found.

Source independence: changed passages only; 4 passages (the corrected statement, the sentence on the printed remark, the two Checks) compared with 1 source (QH Remark A.7, Lemma A.6), none shared beyond the forced formula; largest share QH; contents not compared, since no layer is added, removed or reordered.

Research link: §1.7 is the denominator bound that Wagner, q-Hodge complexes over the Habiro ring (QH, 2025), uses in Lemmas 3.29 and 4.27 towards Habiro descent of q-Hodge complexes, on the q-PD envelopes of Bhatt–Scholze, Prisms and prismatic cohomology (BS). Rests on README §§1.7, 3.29 and QH §3, §A.

Scope: mainstream mathematics — the change corrects §1.7 of a roadmap on main and adds no target or source. Its notions (PD and q-PD envelopes) are in Bhatt–Scholze, Annals of Mathematics 196 (2022), verified on the Annals page. §1.7 itself is QH Remark A.7, in an arXiv preprint (2025) with no journal found.

## Filed text

Filed text: none found.

## Not verifiable

- The description says the Tau Ceti library proves the corrected form (library commit 584544f). That commit is not in the pinned Tau Ceti, so the library's statement was not opened; the README makes no such claim.
- The expansion was checked by computation on one polynomial ring with three δ-structures and truncated in h, not proved in general.

## Source issues

- **Error** in QH at Remark A.7, p.72: the source says every yᵢ, y₀ included, lies in D, so no terms in (q−1),…,(q−1)^(p−2) occur; it should be y₀ a polynomial in q−1 of degree below p−1 over D; affects a stated result.
- **Misprint** in QH at Remark A.7, proof sketch, p.72: the source writes γ_q(x) as p/[p]_q times γ(x) plus (([p]_q−p)/p)·δ(x); it should be minus, as the identity in the proof of Lemma A.6 gives; affects nothing.
- **Misprint** in QH at Remark A.7, proof sketch, p.73: the source expands p/[p]_q as u⁻¹ times the sum of p^(−i)u^(−i)(q−1)^((p−1)i); it should carry the sign (−1)^i in each term; affects nothing.

## For the human reviewers

- none
