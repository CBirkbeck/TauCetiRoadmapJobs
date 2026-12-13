# Review of SmoothRepresentationsOfLocalGroups (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 39 lines changed since `a3c0f35`, all in SR.3.5 and one locator of SR.5.5. The one finding of the previous review, that clause (3) of SR.3.5 was false for split E, is repaired: the section now sets up the split case inside GL(W′₀), states the hypothesis on the two blocks τ₁ and τ₂′ separately, and records the earlier counterexample as a Check; the statement, the route and the Check were recomputed and hold. The format note on the two [GGP09] page ranges is repaired as well. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "for split E, with τ = τ₁ ⊠ τ₂, let [τ₁] ≠ [τ₂′] and let neither be the class of a rank-k block of ρ_W, the cuspidal support of π_W as a representation of the general linear group GL(Z/Y₀)". Clause (2), the route and a new Check carry the matching split wording; no new problem introduced.
- N01 — repaired: "applies Theorem 15.1, p. 61" in SR.3.5 and "quoted in [GGP09] §15, p. 63" in SR.5.5; both read at the text (GGP09 lines 2158 and 2217, printed pages 61 and 63).

## Verified sound

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.3.5 set-up for split E | W′ = W′₀ ⊕ W′₀^∨, Y = Y₀ ⊕ Y₁ | Y isotropic ⇔ Y₀ ⊂ Z = ann(Y₁); g and (g⁻¹)^∨ stabilise Y₀, Y₁ ⇔ g stabilises Y₀ ⊂ Z; Levi GL(Y₀) × GL(Z/Y₀) × GL(W′₀/Z) | agrees with RG2.0a.4 (4) | none |
| SR.3.5 `τ₂′(g) = τ₂(ᵗg⁻¹)` | h ∈ GL(W′₀/Z), dual bases | h acts on Y₁ = (W′₀/Z)^∨ by (h^∨)⁻¹, matrix ᵗh⁻¹; k = 1: (t, t⁻¹), τ₂′ = τ₂⁻¹ | holds | none |
| SR.3.5 (3), split E, hypothesis | c(τ)^∨ = τ₂^∨ ⊠ τ₁^∨ | [τ] ≠ [c(τ)^∨] ⇔ [τ₁] ≠ [τ₂^∨] = [τ₂′]: the split clause is the field clause plus the block condition for each half | consistent with the field case | none |
| SR.3.5 (3), split E, conclusion | GL_{2k+m}(F), blocks (k, m, k) | δ_P trivial on the middle block (exponent k − k = 0); τ₁ψ₁, τ₂′ψ₂ and the segments of π_W pairwise unlinked, inertial classes differ; product irreducible for all ψ | holds | none |
| SR.3.5 (3), split E, each hypothesis needed | GL_3(F), k = 1: τ = 1 ⊠ θ, π_W = 1; GL_2(F), W = 0, τ₁ = τ₂′ | first: Ind_B(1 ⊗ 1 ⊗ θ⁻¹) ⊃ Ind_{(2,1)}(1_{GL_2} ⊠ θ⁻¹), proper; second: twist ψ with τ₁ψ₁ = ν·τ₂′ψ₂ reducible | both excluded by the new hypothesis | none |
| SR.3.5 (2), split E | π_j subquotient of the induction of τ₁ ⊠ μ ⊠ τ₂′ | cuspidal support of π_j contains twists of τ₁ and τ₂′ as rank-k blocks; finitely many pairs, τ₂ ↔ τ₂′ a bijection of classes | finite set, as stated | none |
| SR.3.5 existence sentence, split E | finite set of pairs, blocks of ρ_W | choose [τ₁] outside first components and blocks of ρ_W; then [τ₂′] ≠ [τ₁] outside blocks: each a finite exclusion, (1) gives infinitely many classes per factor | holds | none |
| SR.3.5 route, split E | normaliser of L = GL(Y₀) × L_W × GL(W′₀/Z) in GL(W′₀) | Weyl group of GL permutes blocks only; fixing s it cannot send τ₁ or τ₂′ to a ρ_W block or to each other, so lies in M | holds | none |
| SR.3.5 new Check | k = 1, dim W′₀ = 3 | τ₂′ = θ⁻¹; [1] ≠ [θ⁻¹] so [τ] ≠ [c(τ)^∨]; constants in the functions on B_2\GL_2 give the subrepresentation; [τ₁] = [1] = block of π_W | true, and tells the two hypotheses apart | none |
| SR.5.5 locator | GGP09 p. 63 | the Gelfand–Kazhdan restriction is quoted on printed p. 63, before Corollary 15.2 | locator correct | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.3.5 | ReductiveGroupsPartII RG2.0a.4 | yes (at this head; unchanged since `a3c0f35`) | yes | clause (4): for E = k × k, M = M₀ ⊕ M₀′ with M₀′ the dual of M₀ and isometries the pairs (g, (g⁻¹)^∨); *unitary-group-scheme*: U(h) ≅ GL(M₀). The flag description of P is derived from these in the section itself |

- Source locators read at the text: 3 (GGP09 Theorem 15.1, printed p. 61; the Gelfand–Kazhdan quotation and Corollary 15.2, printed p. 63).
- Seeded sample: none of the 15 targets lies in the changed passages; SR.3.5 and SR.5.5 cite none of them in changed text.
- Internal citations: the *Needs:* line of SR.3.5 is unchanged; the split route uses the same targets (*bernstein-components*, *geometric-lemma*, *first-adjointness*, *cuspidal-support*, *parabolic-induction*) and [Ber92] Theorem 28, already listed.
- Cross-roadmap citations resolved: 1 (table); the consumer GanGrossPrasadUnitaryGroups §2.4 asks for a τ with the exclusion and with the induction irreducible, which (1)–(3) now give for split E as well.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): 12 `sorry` warnings, no error. No declaration was added or changed, so no signature was compared again.
- Changes outside the folder: only the other roadmap folders of this pull request; none of ReductiveGroupsPartII or GanGrossPrasadUnitaryGroups since `a3c0f35`.
- Pull request text: the description states nothing about the hypotheses of SR.3.5 that this head contradicts; the four added sections, the corrected sentence of SR.6.1 and the order against the other open pull request adding an SR.5.4 are as described. No layer, heading or declaration added or removed since `a3c0f35`.

Overlap check: read LocalFactorsOfTwistsAndTypes (main), SmoothRepresentationsOfLocalGroupsPartII (main), LocallyAnalyticRepresentationsOfLocalGroups (main); owners as in the previous review, and the changed passages of SR.3.5 share nothing with them. The other open pull request that adds an SR.5.4 to this README is unchanged in its relation to this one: the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; 2 passages compared with 1 source (GGP09, §15), none shared: the split set-up, hypothesis and Check are not in the source; largest share Ber92, as in the earlier reviews; no layer added, removed or reordered, so contents not compared.

Research link: SR.5.5 is the Gelfand–Kazhdan restriction theorem and SR.3.5 the choice of auxiliary cuspidal data that Gan, Gross and Prasad (2009, §15) use for uniqueness of Bessel models; SR.4.6 is Macdonald's formula as proved by Casselman (1980), used by Harris (2012) and Zhang (2014). Rests on the README's references and on those texts.

## Not verifiable

- [AKY] §1.2, §2.3 and Lemma 2.9, the locators of *highest-derivative-adapter*: not opened; the target is untouched.

## Source issues

- **Gap** in GGP09 at the proof of Corollary 15.2, p. 63: the source applies Theorem 15.1 with a supercuspidal τ meeting its conditions and making the induced representation irreducible, without showing one exists; it should give or cite the irreducibility used; affects the proof.
- **Misprint** in GGP09 at the proof of Theorem 15.1, p. 63: the source writes the restricted induced representation with π₀ as the second factor; it should be π_W, as in the line above it; affects nothing.
- **Misprint** in Ber92 at Ch. IV §3.1, second Corollary to Theorem 28, item (2), p. 95: the source calls the faithful functor r with subscripts D, M; it should be r with subscripts D, G, as defined in the same sentence; affects nothing.

## For the human reviewers

- none
