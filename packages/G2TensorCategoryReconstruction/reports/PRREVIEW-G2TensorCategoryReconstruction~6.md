# Review of G2TensorCategoryReconstruction (pull request #6762 at a4d0364)
**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and its small correction and format note are both repaired correctly. The converse of the rank-two classification is now stated over every field, in §4.1 and in `Suggested.lean`, and the sentence on the two gauge classes keeps the algebraically closed, characteristic-zero hypothesis it needs, with the coalescence at `a=2` in characteristic 5 stated correctly. There is one small correction, on the pull request's description, not blocking; two facts are left for the human reviewers.

## C01 — The description's validation paragraph speaks of the previous head and does not say that the rank-two converse is now over every field

The paragraph **Validation** says "Commit `a01076c5e7ed` merges cleanly with roadmap `main`" and reports the elaboration "at that commit". The head is now `a4d0364`, which drops `[CharZero F] [IsAlgClosed F]` from `rankTwo_fSymbols_invariants` and the import `Mathlib.FieldTheory.IsAlgClosed.Basic`, and rewrites the opening of the classification paragraph of §4.1; a reader of the description learns of neither. The three admitted statements it counts are still three, and the file elaborates here at this head with those three warnings only.

Would you name `a4d0364` in that paragraph and add a sentence such as "§4.1's classification of the F-symbols for X²=1+X and both rank-two statements of `Suggested.lean` are over an arbitrary field; only the two-class sentence assumes an algebraically closed field of characteristic zero"?

## Previous findings

The previous review, of `a01076c`, had no finding (no R01). Its other remarks:

- C01 — repaired: "Over any field, prove that for the fusion rules X²=1+X the F-symbols are, up to gauge, exactly those …"; the theorem reads `rankTwo_fSymbols_invariants (P : TauCeti.FSymbols F rankTwoRules)` under `[Field F]` alone.
- N01 — repaired: "For a=φ⁻¹ and `λ=exp(3πi/5)`, the twist of X is `θ_X=exp(6πi/5)=exp(−4πi/5)`."

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `rankTwo_fSymbols_invariants` over any field (§4.1 converse) | 𝔽₂, 𝔽₃, 𝔽₄, 𝔽₅, ℂ; forced relations `x²+x=1`, `g=1`, `y=−x`, `bc=x` use only division by nonzero elements | 𝔽₂: `x²+x∈{0}`; 𝔽₃: `a²+a−1∈{2,1,2}`: no root, no F-symbols, statement vacuous; 𝔽₄: `a=ω`, `−a=a`; 𝔽₅: `a=2` | true; no field hypothesis used | none |
| `exists_rankTwo_fSymbols` / `rankTwoF` at the coalesced root | 𝔽₅, `a=2`: `[[2,1],[2,3]]` | square `[[6,5],[10,11]] ≡ 1`; `a²+a=6≡1` | consistent | none |
| §4.1 "In characteristic 5 they coalesce at a=2" | discriminant of `a²+a−1`; other characteristics | discriminant `5`; `(a−2)²=a²−4a+4≡a²+a−1 (mod 5)`; char 2: `a²+a+1` separable | true | none |
| §4.1 two classes over an algebraically closed field of characteristic zero | roots `(−1±√5)/2` | diagonal entry `a` is a gauge invariant; `0.618… ≠ −1.618…` | true; hypothesis sufficient | none |
| §4.1 gauge class of the supplier's Fibonacci entry | `[[a,a],[1,−a]]` against `[[a,1],[a,−a]]` | diagonals `a,−a` both; off-diagonal products `a·1`, `1·a` | same invariants | none |
| §4.1 Check | `λ=exp(3πi/5)`, `θ_X=λ²` | `λ²=exp(6πi/5)`; `6π/5−2π=−4π/5`; `λ+λ⁻¹=2cos(108°)=−0.618=−a` | true | none |

The rows of the previous review for untouched statements stand as in that review, of `a01076c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | QuantumGroupsAtRootsOfUnity §§10.1, 10.2 | yes, main | yes | unchanged line |
| 4.1 | PresentationsOfMonoidalCategories §§1.1, 1.2, 2.2, 2.3, 3.2, 4.1, 4.2, 5.1, 5.2 | yes, main | yes | §3.2 "Classification" is the section the two-class sentence cites |
| 4.1 | PivotalSpherical §§6.1, 6.2 | yes, main | yes | unchanged line |
| 4.1 | TensorMoritaAndCentres §§0.2, 1.1, 3.1 | yes, main | yes | unchanged line |
| 4.1 | BraidedFusionAndModularData §§2.3, 3.1, 3.3 | yes, main | yes | unchanged line |

- Source locators checked this round: none changed; the diff adds no locator. The seeded sample falls in the changed text only at 4.1, whose reference line `[O], §§2.1–2.5` is unchanged and stands as in the earlier reviews.
- Library declarations opened at the pin: `TauCeti.FusionRules`, `TauCeti.PreFSymbols` (fields `F_mul_Finv`, `Finv_mul_F`, `triangle`) and `PentagonAt` in TauCeti/CategoryTheory/Monoidal/FSymbols/Pre.lean; `TauCeti.FSymbols` in …/FSymbols/Defs.lean, over `[CommSemiring R]`, so no field hypothesis comes from the carrier.
- Cross-roadmap citations resolved: the 5 rows above.
- Automatic checks: all passed. Dependency check: `depcheck: 150 roadmaps, 784 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; citations of CubicBraidAlgebrasAndPathRigidity and G2PolynomialRecognitionAndDeformations read at the heads of the pull requests that add them.
- Elaboration of `Suggested.lean` at this head: `sorry` the only warning (three theorems, lines 52, 72, 83). Elaborated type of `rankTwo_fSymbols_invariants` compared with §4.1: `{F} [Field F] (P : TauCeti.FSymbols F rankTwoRules)`, no other instance; README and Lean now at the same generality. The removed import is not needed.
- No file outside the folder changed since `a01076c`; no layer, section or declaration added or removed; fingerprints: no unit of this folder changes.
- Pull request text: one small correction (C01); eighteen sections and three admitted statements still agree with the head.
- Filed text: none found.

Overlap check: read CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations, TypeAFusionReconstruction, PresentationsOfMonoidalCategories, OcneanuRigidity, QuantumGroupModularData; the change adds no object; F- and R-symbol model: PresentationsOfMonoidalCategories, cited; rank-two classification: this roadmap.

Source independence: changed passages only: 2 passages compared with 1 source ([O] §2.5), none shared; largest share G with G3 (Martirosyan–Wenzl), as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the reconstruction theorem of Martirosyan–Wenzl (2025) for ribbon categories with G₂ fusion rules, built on their path-rigidity paper (2020); Layer 4 uses Ostrik (2003) and Tuba–Wenzl (2005); Layer 5 connects to Kuperberg's spiders (1996), Gannon (2002) and Snyder–Spencer (2026). Rests on the sources read.

Scope: mainstream mathematics — the headline reconstruction is Martirosyan–Wenzl, arXiv:2510.09922 (a preprint), counted with refereed literature stating its notions: Tuba–Wenzl, J. reine angew. Math. 581 (2005), read from its erratum; Kuperberg, Comm. Math. Phys. 180 (1996), and Rowell, J. Pure Appl. Algebra 212 (2008), from the arXiv records; no cited work is the pull request author's.

## Not verifiable

- That the head merges cleanly with main and elaborates on the author's machine, as the description says of the previous head: not reproduced beyond the elaboration at the pins here.
- The 44 pentagon instances behind the relations `x²+x=1`, `g=1`, `y=−x`, `bc=x` were not enumerated again; they are taken from the previous review, which derived them over an arbitrary field.

## Source issues

- none

## For the human reviewers

- Section 5.2's statements at `3∤k` (automorphisms at `k=1, 2, 4`, the identification `C(Q)≃C(−Q)` at `k=4`, triviality for `k≥5`) are in no source and contradict [G3] Theorem 6.9; an earlier review reproduced the computation for `−2≤k≤30` only.
- Both files carry an author line naming AI tools, the README's with an e-mail address (last line of the README, line 2 of `Suggested.lean`); whether roadmap files carry such a line is yours to decide.
