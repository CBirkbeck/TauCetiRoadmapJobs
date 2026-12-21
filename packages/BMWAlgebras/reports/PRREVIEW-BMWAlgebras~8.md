# Review of BMWAlgebras (pull request #7188 at bb65916)
**Verdict:** accepted

**Summary.** Accepted: no finding. The change since `bab760d` is one sentence of 5.1, which now makes the comparison of the Murphy basis at `q = 1`, `ζ = 1` with Enyang–Goodman's Brauer basis a part of the target; the comparison is true and the route named (matching the branching factors) works. One small correction: the new sentence says Enyang–Goodman do not state the comparison, and they do, in §6.2.4, without proof. No format notes; nothing is left for a human to decide.

## C01 — Enyang–Goodman do state that the Murphy basis of `BW_n` specializes to their Brauer basis; what they omit is the proof

In 5.1 (line 388) the new sentence reads "they do not state this comparison, and proving it, by matching their formulas (6.2) with §6.3.1, is part of this target". A reader who checks the source finds the opposite: in §6.2.4, in the paragraph before Lemma 6.13, Enyang–Goodman say that at `q = 1`, `z = 1` (their `z` is `ζ`) the Morton–Wassermann basis specializes to the diagram basis and the Murphy basis to the collection of elements of the Brauer algebra which they name by the symbol of their (6.9); the proofs of Lemma 6.13 and of Theorem 6.19 use it (EnyangGoodman2017 lines 1579–1583 and 1693–1696 of arXiv v7). They give no argument that this specialized collection is the set defined in §6.3.1 by (6.8) and Theorem 5.7, which is the point the sentence is after. The question of the previous review, which the sentence answers, made the same slip.

The mathematics of the sentence and the decision to make the proof part of the target are right. The smallest change: "Enyang–Goodman assert this in §6.2.4 without proof; proving it, by matching their formulas (6.2) with (6.8), is part of this target". Citing (6.8) rather than §6.3.1 names the formulas actually matched; that part is optional.

## Previous findings

- The previous report had no finding (R-numbered), no small correction and no format note; nothing to carry.
- Question for the author (5.1, whether the comparison at `q = 1`, `ζ = 1` is the author's own) — answered: 5.1 now reads "the basis specializes, transported along 4.1, to the cellular basis of the Brauer algebra of Enyang–Goodman §6.3 … proving it … is part of this target". The attribution in it is C01.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 5.1, the Murphy basis at `q = 1`, `ζ = 1` is Enyang–Goodman's Brauer basis (6.9), along 4.1 (`g_i ↦ s_i`, `λ = 1`, `z = 0`) | general `n`: the three ingredients; `n = 2` | `c_(μ,0) = Σ q^{l(v)} g_v ↦ Σ v`; (6.2) `g_{i,a} Σ q^k g_{a,a−k} ↦ s_{i,a} Σ s_{a,a−k}` and `g_{a,i} ↦ s_{a,i}`, which is (6.8); `e^{(m)}_{n−1}` and the formulas of Theorem 5.7 are the same on both sides. `n = 2`: `{1 + q g_1, 1, e_1} ↦ {1 + s_1, 1, e_1}` on both sides | holds | none (C01 concerns the attribution only) |
| 5.1, parameters of the specialization | `ζ = 1`, `q = 1` in `R₀` | relation `ζ⁻¹ − ζ = (q⁻¹ − q)(δ − 1)` gives `0 = 0`, `δ` free, quotient `ℤ[δ]`; as a `Λ`-algebra `λ = ζ⁻¹ = 1`, `z = q − q⁻¹ = 0`: the hypotheses of 4.1 | holds | none |

The diff changes no other statement; the rows of the earlier reviews stand for every untouched statement, as in the previous review, of `bab760d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | TypeAHeckeAlgebras §1.2 | yes (main) | yes | unchanged by the diff and resolved in the earlier reviews; the changed sentence adds no cross-roadmap citation |

- Source locators checked against the text (EnyangGoodman2017, arXiv 1106.5339v7): Definition 6.1, §6.2.1 with the ring `R₀`, the poset and its order, formulas (6.2), §6.2.4, Theorem 6.15, Corollary 6.17, §6.3 with Definition 6.18, §6.3.1 with (6.8), Theorem 6.19: ten, all as the README cites them except the attribution of C01.
- Seeded sample: only 5.1 falls in the changed passage; its locators are those above.
- Library declarations: the diff names none; none opened.
- Cross-roadmap citations: the diff adds none.
- Automatic checks: every check passed. Dependency check: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (six theorems); the file is unchanged since `bab760d`.
- The pull request's text against this head: still right; it does not describe the sentence changed and the change alters nothing it describes.

Overlap check: read SchurWeyl, SpidersAndWebs, CyclotomicHeckeAlgebras, QuantumTypeAWebs, TypeAHeckeAlgebras; SchurWeyl owns §9.1 (Brauer's relations) and §9.3 (the symplectic first fundamental theorem), cited here; TypeAHeckeAlgebras owns §1.2, cited; nothing else shared (as in the previous review; the diff adds no object).

Source independence: changed passages only: 1 passage (the sentence of 5.1) compared with 1 source (Enyang–Goodman §6.2.4 and §6.3.1), none shared; largest share Hu, about 45 of about 90 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again (independent, as in the earlier reviews).

Research link: Layers 3, 5 and 7 are Morton–Wassermann's basis theorem, Enyang–Goodman's (2017) Murphy cellular basis and Hu's (2011) integral type C Schur–Weyl duality; Layer 8 recovers Dipper–Doty–Hu (2008) at `q = 1`. This line rests on the README's sources and on Hu §1 as read.

Scope: mainstream mathematics — the headline targets are stated in Enyang–Goodman, Algebr. Represent. Theory 20 (2017) 71–121 (Theorems 6.4, 6.15), and Hu, Represent. Theory 15 (2011) 1–62 (Theorems 1.4, 1.5, Corollary 1.6). Morton–Wassermann is an unpublished arXiv preprint whose basis theorem Enyang–Goodman restate as Theorem 6.4. Venues were verified on Crossref and arXiv. No cited author is the pull request's author.

## Not verifiable

- The items of the earlier reviews stand (Kauffman 1990, Birman–Wenzl, Murakami, Lusztig 29.1.1 and 29.2, Oehms, Kashiwara, Du–Parshall–Scott, Dipper–Doty–Hu, Enyang 2004, Chari–Pressley, Hayashi, Murphy 1995, Xi 2000): not opened; the diff touches none of their locators.
- Enyang–Goodman was read in arXiv v7, the version the README's locators are taken from; the journal's numbering was not compared.

## Source issues

- **Gap** in EnyangGoodman2017 at §6.2.4 (paragraph before Lemma 6.13) and the proof of Theorem 6.19, arXiv v7 pp. 30–33: the source says the BMW Murphy basis specializes at `q = 1`, `z = 1` to the Brauer Murphy basis, and uses it; it should show that the specialized elements are those built from (6.8) by Theorem 5.7; affects the proof.

## For the human reviewers

- none
