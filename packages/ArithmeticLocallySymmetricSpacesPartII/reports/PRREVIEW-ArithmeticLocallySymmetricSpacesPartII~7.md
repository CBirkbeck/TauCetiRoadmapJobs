# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at 4d3c1d3)

**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `329dc8e` (the route of §2.7), together with the pull request's title and description read against this head. There is no finding: accepted, with one small correction, which is not blocking. The correction withdraws the previous review's own request: Ardakov–Wadsley's §10.12 assumes `m ≥ 0`, not `m > 0`, so their Lemma 10.13 applies to the first congruence kernel directly, and the clause the repair added to §2.7 describes a detour that NoncommutativeAndEquivariantIwasawa §0.19 does not take. Nothing is left for a human to decide.

## C01 — The clause added to the route of §2.7 routes Lemma 10.13 through the kernel modulo p², but the lemma applies to G itself, and §0.19 applies it there

A reader of §2.7 (line 290: "sourced at aw13 Lemma 10.13 applied to the open subgroup `∏_{i=1}^m ker(SL₂(ℤ_p) → SL₂(ℤ/p²))`") concludes that the group G of the Conventions falls outside the lemma's hypotheses, and then finds that the cited section says the opposite. NoncommutativeAndEquivariantIwasawa §0.19, step 5 of its proof, takes `L_G = p·sl₂(ℤ_p)^m`, "which is §10.12 with `n=0`", so `H = G`; and this roadmap's own supplier-contract paragraph for §0.19 (line 695) cites Lemma 10.13, p. 77, for the equivalence with no passage to a subgroup.

§0.19 is right. On the printed page 77 of aw13, the first standing assumption of §10.12 reads `p^{m+1}𝔤 = R ⊗ L_G` for some integer `m ≥ 0`, and the model case is the (m+1)-st congruence kernel; for `ker(SL₂(ℤ_p) → SL₂(𝔽_p))` the Lie lattice is `p·sl₂(ℤ_p)`, which is `m = 0`, and p odd is very good for type A₁. The previous review of this folder read that inequality as `m > 0` from a text extraction that had lost the sign, and asked for this clause; the request was mistaken, and the gap it recorded against fu24 §1, p. 4 does not exist. The clause asserts nothing false (the lemma does hold for the smaller subgroup, and restriction to an open subgroup changes neither invariant, as the proof of Theorem A on p. 78 uses), so nothing stated in §2.7 is affected.

The smallest change is to return the sentence to "Use NoncommutativeAndEquivariantIwasawa §0.19, sourced at aw13 Lemma 10.13, for the finite-dimensional criterion." If a pointer to the hypotheses is wanted, "(G meets the assumptions of aw13 §10.12 with `m = 0`)" would be accurate.

## Previous findings

- none: the previous report had no finding. Its one small correction (C01, on the hypotheses of aw13 Lemma 10.13) was applied as asked at line 290; the request was mistaken, as C01 above explains.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.7 route: aw13 §10.12 hypotheses for G | G₁ = kernel mod p, G₂ = kernel mod p²; 𝔤 = sl₂(ℤ_p)^m | L_{G₁} = p𝔤 gives m = 0, allowed (printed `m ≥ 0`); L_{G₂} = p²𝔤 gives m = 1; index p^{3m} | Lemma 10.13 applies to G and to the subgroup | C01 |
| §2.7 route: invariance under restriction to the open subgroup | M = trivial ℚ_p, W_k, A (m = 1) | grades over G: 3, 3, 0; over G₂: 3, 3, 0 (A free of rank p³); dimensions 1, k+1, ∞ on both | δ and finiteness unchanged; clause true | C01 |
| §0.19 as consumed by §2.7: δ_A(M) = 0 ⇔ dim M < ∞ | m = 1: trivial ℚ_p, W_k, A, A/Aδ | δ_A = 0, 0, 3, 2; dimensions 1, k+1, ∞, ∞ | agree in both directions | none |
| §2.7 Hom ≤ length ≤ dim | M = W_(1,2); M = W₀ ⊕ W_(1,2) | 1 ≤ 1 ≤ 6; per weight 1 ≤ 2 ≤ 7 | holds | none |

The rows for the statements the change does not touch stand as in the previous review, of `329dc8e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | (i): W_k absolutely irreducible on every open subgroup of G₁^m, p odd |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes | named case is this G and A; nonzero finitely generated left modules; its step 5 takes H = G |

- Source locators checked against the text: 4. aw13 §10.12 and Lemma 10.13 on printed p. 77 (the page itself, rendered from the author's preprint; aw13 lines 3598–3625 of the extraction, where the sign in `m ≥ 0` is lost); aw13 proof of Theorem A on printed p. 78 (lines 3652–3657); fu24 §1, printed p. 4, after Theorem 1.4 (lines 142–143). Of the seeded sample, only §2.7 falls in the change; the README flags no locator as unverified.
- Supplier sections read at this head: NoncommutativeAndEquivariantIwasawa §0.19 (definition, theorem, source line, proof steps 1–5, needs) and its consumer line for this roadmap; LocallyAnalyticDistributionsPartII §5.2 on main.
- Revision record: unchanged since the previous review; from the merge base to this head no heading, layer or Lean declaration is removed, added or retitled.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94); the file is unchanged since the merge base.
- Pull-request text against this head: the table row giving §§0.19 and 1.15 to this roadmap, the note that §0.19 is stated for split semisimple Lie algebra with p very good and has this roadmap's G as its named case, the note on §1.15, "README files (19) and three Lean files" (the diff has 19 and 3), 24 units in 11 suppliers (the table sums to 24), and "Every cited roadmap is on `main`" all hold; the text names no section or declaration of this folder that the head lacks. No correction.
- Changes outside this folder lie only in the other folders the pull request owns.

Overlap check: read CompletedCohomologyPartII, LocallyAnalyticDistributionsPartII and AutomorphyLiftingBeyondTaylorWiles as in the previous review; the changed sentence adds no object. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19. No open pull request changes this folder or drops an id cited here. Nothing else shared.

Source independence: changed passages only; 1 passage compared with 1 source (the added clause of §2.7 against aw13, proof of Theorem A, lines 3652–3657), none shared; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- None in the changed passage.

## Source issues

- none

The previous report's entry here (a gap in fu24 at §1, p. 4) is withdrawn: aw13 Lemma 10.13 covers the first congruence kernel, as C01 explains.

## For the human reviewers

- none
