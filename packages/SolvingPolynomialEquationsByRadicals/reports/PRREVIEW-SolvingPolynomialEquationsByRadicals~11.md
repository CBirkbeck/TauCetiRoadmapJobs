# Review of SolvingPolynomialEquationsByRadicals (pull request #7032 at e4f3eac)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 327 changed lines since `7b4b437`. Accepted: no finding remains. The one finding of the previous review, the removal of Layer 6, is settled by the decision of the human reviewers, and the head removes exactly what that decision names (6.1–6.4, the constructibility convention, the scope, contract, provenance and reference entries of the layer, and its nine Lean declarations) and nothing else; the remaining layers keep their ids, their statements and their locators, the file elaborates, and the dependency check is clean. There is one small correction, about the supplier-contract entry for Multiquadratic, and no format note; nothing new is left for a human to decide.

## C01 — Multiquadratic is named in *Scope* but no longer has an entry in the supplier contracts

Every other roadmap that *Scope* names has a `### From …` entry in `## Exact supplier contracts`, also when nothing is consumed ("named in *Scope*; not used": Inverse Galois, Local Galois groups, PolynomialsOverFiniteFields, SymmetricPolynomialsAndBinaryForms). The head keeps the Scope sentence that leaves multiquadratic extensions, their degree `2ⁿ` and their Galois group to Multiquadratic (line 894) and its link (line 1218), but drops `### From [Multiquadratic]`, so the contracts list eleven of the twelve roadmaps the README links to, and a reader cannot tell from them that Multiquadratic is named but not used.

The entry of the README on main would fit as it was: "Layer 0: multiquadratic fields with radicands in the base field, named in *Scope*; not used." A clause in the Scope sentence that the Checks of 3.2 and 3.3 at `n = 2` (`ℚ(√2, √3)`, degree `4`, group `V₄`) agree with that layer would say why the sentence stays.

## Previous findings

- R01 — repaired: settled by a decision of the human reviewers
- C01 — partly repaired: the head has again "Multiquadratic extensions `K(√d₁, …, √dₙ)` with radicands in the base field, their degree `2ⁿ` under square-class independence and their Galois group are the [Multiquadratic] roadmap", with the link; the supplier entry is still absent (C01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Scope sentence on Multiquadratic (kept), against 3.2 and 3.3 at `n = 2` | `F = ℚ`, `B = ⟨2, 3⟩ℚ^{×2}`; `B = ⟨2, 8⟩ℚ^{×2}` | 2, 3, 6 non-squares ⇒ `[B : ℚ^{×2}] = 4 = [ℚ(√2, √3) : ℚ]`; `8 = 2·2²` ⇒ index 2, `ℚ(√2)`; `Hom(B/ℚ^{×2}, {±1})` has 4 elements, `V₄`; Multiquadratic Layer 0 gives `2² = 4`, `(ℤ/2)²` | agree | C01 (the contract entry) |
| Summary, quintic sentence (rewrapped; the constructibility sentences after it removed) against 5.4 | `X⁵ − 4X + 2` (`a = 4`, `b = 2`, `p = 2`); `a = b = 2` | `f(−2) = −22`, `f(−1) = 5`, `f(1) = −1`, `f(2) = 26` ⇒ 3 real roots, 2 nonreal, prime degree ⇒ `S₅`; `X⁵ − 2X + 2`: `f' = 5X⁴ − 2`, local minimum `≈ 0.73 > 0` ⇒ 1 real root, so the count of nonreal roots in the route needs `b < a` | consistent | none |
| Summary, remaining headlines against the layers | Abel–Ruffini at `n = 4, 5`; density for `X² + 1` | `S₄` solvable, `S₅` not (`A₅` simple) ⇒ `n ≥ 5`; group `C₂`, identity proportion ½ = density of `p ≡ 1 mod 4` | each is a target of 5.3, 5.4, 7.2 with the same hypotheses | none |
| Guide to the layers and ownership paragraph (Layer 6 clause removed) | layer headings at the head | Layers 1, 2, 3, 4, 5, 7 present, no id reused, no `6.x` citation left in the folder (the only `6.1` is PolynomialsOverFiniteFields 6.1) | consistent | none |
| Removed Layer 6 against RulerAndCompassConstructions | 6.1–6.4 ↔ 1.1, 1.2, 2.1, 2.2; nine declarations | all four headings and all nine declaration names present in the new folder; `φ(7) = φ(9) = 6`, `φ(17) = 16` in its Checks | the decision is applied as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, **Not owned here** (Multiquadratic bullet, shortened) | Multiquadratic (Layer 0) | yes, `### Layer 0: the multiquadratic field` of the completed roadmap | yes: degree `2ⁿ` under square-class independence and the Galois group `(ℤ/2)ⁿ` | a boundary, nothing consumed; C01 |

- Decision applied: the diff against the merge base removes Layer 6 with its four sections and Dependencies, the Constructibility convention, the Summary and guide sentences on constructibility, the Layer 6 clause of the ownership paragraph, the Mathlib and Tau Ceti contract entries of 6.3 and 6.4, the bullet on other instruments, the provenance line, the Layer 6 locators of Escofier, Stewart and Milne, the nine declarations and six imports. The 21 added lines are rewrapped or shortened retained text. No other layer, section or statement changes.
- Elaboration: `Suggested.lean` elaborates at the pins with 13 warnings, all `declaration uses sorry`, and no error; no `set_option`, no `lemma`, no sorry'd definition; no declaration changed, so no signature was compared again.
- Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- References: 13 retained locators (Stewart Lemma 9.5 to Theorem 18.16 and (1.11); Escofier §10.5–§10.8, §12.5.4; Milne Propositions 2.7 and 4.16) each still occur in the head; no Chapter 7 or Chapter 20 locator of Stewart, §5 locator of Escofier or constructibility locator of Milne is left in the body.
- Citations of the removed ids: none on main (PolynomialsOverFiniteFields line 763 cites 7.2, which resolves), none at the open heads listed for this roadmap.
- The pull request's text at its live state names the removal of Layer 6, everything removed with it (the contract from Multiquadratic included), the nine declarations and six imports, and that the id 6 is not reused; each agrees with the head. Changes outside the folder: only the new folder RulerAndCompassConstructions, which is the pull request's own.
- Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic, Multiquadratic and RulerAndCompassConstructions; factorization patterns belong to PolynomialGaloisGroups, the radical criterion to PolynomialGaloisGroupsPartIII 3.1–3.2, Dedekind's reduction to NumberFieldArithmetic 3.10, multiquadratic fields to Multiquadratic, ruler-and-compass constructibility now to RulerAndCompassConstructions alone; nothing is owned twice.
- This is a review of a change, so the downstream-use check was not run; the removed Gauss–Wantzel headline moved with its layer.

Source independence: changed passages only; the 21 added lines are retained wording rewrapped or lists shortened, none taken from a source, so 0 passages needed comparison with 0 sources; a layer is removed, so the arrangement was compared through the README's locators: largest share Escofier, about 15 of 60 body locators, in Layers 2, 4 and 5 only (§10.5–10.8, §12.5.4), not a run of chapters: independent. Escofier's table of contents was not read.

Research link: Layer 7 is Frobenius's density theorem for factorization patterns (Stevenhagen and Lenstra, 1996, §3), the polynomial form of the Chebotarev density theorem of the Chebotarev roadmap; Layers 3 and 5 are Kummer theory and the Abel–Ruffini theorem of classical Galois theory. Rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The remaining headlines rest on Stewart, Galois Theory (CRC Press, 2015), Lang, Algebra (Springer GTM 211, 2002), Escofier, Galois Theory (Springer GTM 204, 2001) and Stevenhagen–Lenstra (Math. Intelligencer 18, 1996); venues from standard bibliographic records, not re-read.

## Not verifiable

- The seeded sample (1.1–5.4, 7.1, 7.2): the change touches none of these sections, and their locators in Stewart, Escofier and Lang, books with no open copy, were not re-read.
- Escofier's table of contents was not read; the arrangement was compared only through the README's own locators.

## Source issues

- none

## For the human reviewers

- The decision that Layer 6 leaves this roadmap for RulerAndCompassConstructions (6.1 is 1.1, 6.2 is 1.2, 6.3 is 2.1, 6.4 is 2.2) was applied: the head removes what it names and nothing beyond it.
- The description announces a second pull request that moves the remaining layers and removes this roadmap; PolynomialsOverFiniteFields (README line 763) cites 7.2 of this roadmap.
- Not tested: Escofier, the source with the largest share of locators, and its table of contents could not be read, so wording and arrangement were checked against it only through the README's locators.
