# Review of SmoothRepresentationsOfLocalGroups (pull request #4856 at a3c0f35)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 228 changed lines since `66d1f26`. The four new sections SR.3.5, SR.4.6, SR.5.4 and SR.5.5, the four list sentences, the corrected sentence of SR.6.1 and the three references were read against their sources, the cited targets and the cited sections of ReductiveGroupsPartII; every finding and correction of the previous review is repaired. One finding remains: clause (3) of SR.3.5 says that split E is included, but its hypothesis is written for a field E and, read for E = F × F, does not exclude a reducible induction (an instance in GL_3(F) is given). There is one format note; nothing is left for a human to decide.

## R01 (P2) — SR.3.5 (3) is false for split E as its hypothesis is written: half of τ may meet π_W

The consumer applies SR.3.5 "factor by factor for split E" (GanGrossPrasadUnitaryGroups §2.4), and the section closes with "every residue characteristic, split E and k = 1 are included" (line 2703). For E = F × F the hypothesis of (3), that [τ] differs "from [c(τ)^∨] and from the classes of the rank-k general linear blocks of ρ_W and of their conjugate duals" (line 2671), does not say what a block of ρ_W is: G(W) is GL(W₁) for W = W₁ × W₁^∨, the Levi subgroup of a cuspidal support there is any product of groups GL_a(F), and τ = τ₁ ⊠ τ₂ is a representation of GL_k(F) × GL_k(F). A class of pairs cannot equal the class of one block, and the blocks of the form GL_E(Y_i), Y_i a direct summand of constant rank k (the modules of ReductiveGroupsPartII RG2.0a.4), are pairs of blocks of GL(W₁) of rank k, which need not exist.

An instance: k = 1, W′ of rank 3, so G(W′) = GL_3(F), Y gives a full flag ℓ ⊂ H of W′₁, P is a Borel subgroup, GL_E(Y) = F^× × F^× (acting on ℓ and on W′₁/H) and G(W) = GL(H/ℓ) = F^×. Take π_W = 1 and τ = (1, θ) with θ ramified. Then [τ] ≠ [c(τ)^∨], the two components differing on O_F^×; W has rank 1, so ρ_W = π_W on L_W = G(W) has no general linear block of an isotropic summand, and the hypothesis of (3) holds. But I(τ, π_W) is the unnormalized induction of 1 ⊗ 1 ⊗ θ^{±1} from the Borel subgroup of GL_3(F), and by induction in stages it contains the induction of 1_{GL_2} ⊗ θ^{±1} from the (2,1) parabolic as a proper nonzero subrepresentation (the constants in the functions on B_2\GL_2). The route fails at the same place: "moving it would send it to a block of ρ_W or to c(τ)^∨" (line 2687) treats τ as one block, while for split E the Weyl group of GL(W′₁) moves τ₁ alone into G(W).

The smallest repair is a clause for split E in (3), and the matching words in (2): write τ = τ₁ ⊠ τ₂, identify the inducing representation with τ₁ ⊠ π_W ⊠ τ₂′ on GL_k(F) × GL(W₁) × GL_k(F) (τ₂′ the representation of the last block that τ₂ gives), and ask that [τ₁] ≠ [τ₂′] and that neither be the class of a rank-k block of the cuspidal support of π_W as a representation of the general linear group GL(W₁). With that hypothesis the route goes through as written (the normaliser fixes each of the two blocks), and (1), which already holds "for each factor", still gives such τ outside any finite set. In (2) the finite set for split E is the set of pairs both of whose components are classes of rank-k blocks of the supports of the π_j.

## N01 — Two page ranges in SR.3.5 and SR.5.5 are wider than the place cited

[GGP09] Theorem 15.1 is stated on p. 61 and proved on pp. 61–63 (the set-up begins on p. 60); the theorem of Gelfand and Kazhdan is quoted on p. 63, not pp. 62–63 (lines 2675 and 4747).

## Previous findings

- R01 (the existence of τ with I(τ, π_W) irreducible rested on a proof that only chooses τ): repaired. Clause (3) now states irreducibility for every unramified ψ under explicit hypotheses on [τ], with a route through the geometric lemma, first adjointness and [Ber92] Theorem 28, and says of [GGP09] only that "the proof of [GGP09] Corollary 15.2, p. 63, applies Theorem 15.1 … with such a choice". For a field E and for E = F the statement and route hold; the split case is R01 above.
- R02 (Macdonald's formula named but not stated; [Harris] §2.2 does not carry it): repaired. The first statement is now `Γ_t(ϖ^λ) = S(1_{K₀ϖ^λK₀})(t) / vol(K₀ϖ^λK₀)`, the Weyl sum is written out with [Cas80] Theorem 4.2, p. 403, and [Harris] is cited only for the unramified base change "at the places of odd residue characteristic it treats".
- C01 (existence of one cuspidal τ): repaired, by the depth-zero construction through *compact-induction-criterion* and *harish-chandra-compactness*.
- C02 (route of the Whittaker statement; *whittaker-functionals* missing from *Needs:*): repaired; the second route is written and the target is listed.
- C03 (the description did not say that #5277 adds another SR.5.4): repaired in the description ("the second to merge keeps all entries and renumbers its §SR.5.4").
- C04 (Weil group namespace in SR.6.1): repaired; the sentence names `TauCeti.ClassFieldTheory.WeilGroup`, declared in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`.
- N01 (TeX outside code spans): repaired.

## Verified sound

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.3.5 (1) existence | k = 1; k ≥ 2, λ dominant non-central | k = 1: any character of the residue units; k ≥ 2: `ϖ^{−λ}xϖ^λ ≡ 1` reduces onto a proper unipotent radical; intertwining = K | holds | none |
| SR.3.5 (1) infinitely many classes | χ, χ′ in one class | (χ′/χ)^k unramified, so χ′/χ on O_E^× has order dividing k: finite group in characteristic zero; characters of O_E^× infinite | holds | none |
| SR.3.5 (1) conjugate duals | central character on O_F^× | c(τ′)^∨ has ω^{−1} on F^×; equality forces `χ^{2k} = ω_τ^{−2}` on O_F^×: finitely many χ^k, infinitely many occur | holds | none |
| SR.3.5 (2) | E field, W = 0; split E | field: classes among blocks of supports and conjugate duals, finite; split: pairs of block classes, finite, description needs the split wording | finiteness holds | R01 |
| SR.3.5 (3), E a field or E = F | normaliser of L fixing s; SL_2, τ = 1; SO_{2k}, W = 0 | element fixing the τ-block centralises the split centre of GL_E(Y), so lies in M; SL_2: [τ] = [τ^∨], constants ⊂ C^∞(P\G) | holds; hypothesis needed | none |
| SR.3.5 (3), split E | GL_3(F), τ = (1, θ), π_W = 1 | hypothesis holds (no rank-1 block of ρ_W; components differ on O_F^×); Ind_B(1 ⊗ 1 ⊗ θ^{±1}) reducible | false as written | R01 |
| SR.3.5 route, [Ber92] Theorem 28 | Ber92 lines 3279–3350 | reducible corank-one induction forces N = M and σ(ρ) = φρ; first Corollary p. 95; compact centre assumed, as the README says | locator correct | none |
| SR.4.6 Γ_t = S(1_λ)/vol | GL_1; GL_2, λ = (1,0); trivial representation | t^m; `q^{1/2}(t₁+t₂)/(q+1)`; at `(q^{1/2}, q^{−1/2})`: (q+1)/(q+1) = 1 | holds | none |
| SR.4.6 volume | GL_2, λ = (1,0), q = 2 | cosets: q with u ∈ U(O), 1 with diag(1, ϖ): q + 1 = 3; `q^{1/2}(X₁+X₂)` at `(q^{−1/2}, q^{1/2})` = 1 + q | holds | none |
| SR.4.6 Weyl sum | GL_2, λ = (1,0); page image of Cas80 p. 403 | source: `γ(χ) = ∏ (1 − q_{α/2}^{−1/2}q_α^{−1}χ(a_α)^{−1})(1 + q_{α/2}^{−1/2}χ(a_α)^{−1})/(1 − χ(a_α)^{−2})`, same as README; sum = `q^{−1/2}(t₁+t₂)/(1+q^{−1})` | agrees with first formula | none |
| SR.4.6 split specialisation | q_α = q, q_{α/2} = 1 | (1 − q⁻¹x)(1 + x)/(1 − x²) = (1 − q⁻¹x)/(1 − x), x = χ(a_α)⁻¹ | holds | none |
| SR.4.6 GL_n(E) | n = 2 over K against *macdonald-formula* | q_E = q²: `q_E^{⟨λ,ρ⟩}` = `q^{⟨λ,2ρ⟩}`, P_λ(t; q_E⁻¹) = P_λ(t; q⁻²) | holds | none |
| SR.4.6 Whittaker vanishing | λ_i < λ_{i+1}, u with entry x at (i, i+1) | `ϖ^λuϖ^{−λ}` has entry `xϖ^{λ_i−λ_{i+1}}` ∈ `ϖ^{−1}O_K`·O_K, ψ nontrivial there | holds | none |
| SR.4.6 W°(1) ≠ 0 | GL_2, λ = (1,0) | q·W(diag(ϖ,1)) + W(diag(1,ϖ)) = eigenvalue·W(1), second term 0; index of `ϖ^λU(O)ϖ^{−λ}` in U(O) is `q^{⟨λ,2ρ⟩}` | holds | none |
| SR.5.4 coinvariants | k = 1; k = 2, χ₁ = χ₂; χ = ν^{1/2} ⊗ ν^{−1/2} | dim 1; Hom_T(r_Bπ, χ) = End(π) = line, so nonsplit; χ₁ = νχ₂ reducible | holds | none |
| SR.5.4 T-action | normalised versus ordinary | `r_B = δ_B^{−1/2} ⊗ π_U` has wχ, so π_U has `δ_B^{1/2}·wχ`; k! pieces | holds | none |
| SR.5.5 | n = 1; n = 2; principal series of GL_2 | P_1 trivial, line; Kirillov space C_c^∞(F^×); first derivative 2-dimensional, codimension 2 | holds; cuspidality needed | none |
| Sample: *admissibility-of-irreducibles* | Ber92 | Theorem 12 on p. 37 (line 1213); Theorem 15 on p. 43 (line 1412) | locators correct | none |
| Sample: *mirabolic-derivatives* | EH | Remark 3.1.2 p. 12; Proposition 3.1.4 p. 13; Proposition 3.1.6 p. 15, top derivative of unnormalised induction | locators correct | none |
| Sample: *pseudoroot* (used by SR.4.6) | GL_2 | `(Σ*/2)(q)⁻¹ = (q^{−1/2}, q^{1/2})`, the parameter in the second Check of SR.4.6 | consistent | none |
| Sample: *highest-derivative-adapter* (used by SR.5.5) | τ cuspidal, r = n | irreducible highest derivative of GL_0 is a line; normalised = unnormalised on the trivial group | use is covered | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.3.5 | ReductiveGroupsPartII RG2.0a.4 | yes (added by this pull request, at this head) | yes | Hermitian modules over a quadratic étale algebra, k × k included; isotropic summands of constant rank with dual complement; the unitary group scheme |
| SR.4.6 | ReductiveGroupsPartII RG2.3 | yes (main; RG2.3.3–RG2.3.4) | yes | hyperspecial parahoric with reductive integral model |
| SR.4.6 | ReductiveGroupsPartII RG2.4 | yes (main; RG2.4.4) | yes | Cartan and Iwasawa decompositions |
| SR.5.4 | ReductiveGroupsPartII RG2.4 | yes (main; RG2.4.4) | yes | Iwasawa decomposition behind the integral over K |
| SR.5.5 | none outside this roadmap | — | — | six targets of this roadmap, all found |
| SR.6.1 | ReductiveGroupsPartII RG2.5 | yes (main and this head; RG2.5.1–RG2.5.2) | yes | *crossed-cocycles*: the dual group with its Galois action and the L-group `Ĝ(R) ⋊ Γ`, with the section `γ ↦ (1,γ)`; the *Needs:* line is untouched, only the Weil group's namespace changed in this section |
| SR.6.1 | ReductiveGroups §§9B and 9B.1 | yes (main; this pull request does not change that folder) | yes | *finite-wild-representability*: the split group over ℤ and its base change (§9B); smoothness, relative dimension rank X + \|Φ\| and compatibility with base change from the integral charts (§9B.1); untouched *Needs:* line |

- Source locators read at the text: 14 (GGP09 Theorem 15.1 and Corollary 15.2, pp. 61–63; Ber92 Theorem 28 and Corollary, pp. 93–95, Theorems 12 and 15; Cas80 (8)–(14), pp. 389–390, and Theorem 4.2, p. 403, from page images; Harris §2.2, pp. 7–8 and 21–22; Zhang14 (3.3), p. 14, and (3.26), p. 19; EH 3.1.2, 3.1.4, 3.1.6).
- Seeded sample: 4 of the 15 targets are cited by the changed sections and were checked (rows above); the other 11 lie in untouched text the change does not affect.
- Internal citations: the 28 targets named on the four *Needs:* lines all exist in this README; *compact-induction-criterion* asks K ⊇ Z with K/Z compact and admissible irreducibles, which E^×GL_k(O_E) and *admissibility-of-irreducibles* give.
- Cross-roadmap citations resolved: 7 (table), and the consumers sentence against GanGrossPrasadUnitaryGroups §§2.4, 3.10 and 5.3 at this head.
- Added list lines: the three Dependencies sentences, the consumers sentences and the three references are true and name only what the new sections use; the four sections stand after the last unit of their layers with the next free ids, carry *Needs:* lines, no record line and no gap. [Ber92] Theorem 28 and [Cas80] §1 and Theorem 4.2 are locators neither README gave before; both were read at the text and the description names them.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (not changed by this pull request): 12 `sorry` warnings, no error. No declaration was added or changed, so no signature was compared again.
- Pull request text: the table row for this folder, the sentence on the corrected sentence of SR.6.1, the sentence on the new locators (Ber92 Theorem 28, Cas80 §1 and Theorem 4.2), SR.4.6 among the targets resting on a cited source, and the sentence on #5277 agree with this head. Layers: none removed, retitled or added against the README at `66d1f26`; five lines deleted, each replaced by itself with a sentence appended or, in SR.6.1, the namespace corrected.

Overlap check: read LocalFactorsOfTwistsAndTypes (main), SmoothRepresentationsOfLocalGroupsPartII (main), LocallyAnalyticRepresentationsOfLocalGroups (main). LocalFactorsOfTwistsAndTypes §3.2 owns `S(1_λ) = Q^{⟨λ,ρ⟩}P_λ(X; Q⁻¹)` for GL_n over every local field; SR.4.6 states the matrix coefficient and uses only this roadmap's *macdonald-formula* for GL_n(E): no shared owner. LocalFactorsOfTwistsAndTypes §1.1 (tempered representations of GL_n) and SmoothRepresentationsOfLocalGroupsPartII §2.4 (induction preserves unitarity) own the general statements of which the irreducibility, temperedness and unitarity clauses of SR.5.4 are the case of unitary characters; SR.5.4 derives them from this roadmap's own *modular-generic-segments* and *casselman-criterion*, and both roadmaps consume this one, so no citation is possible and the owners stand. #5277 adds another SR.5.4 and a reference to this README; the description states the order.

Source independence: changed passages only; 6 passages compared with 4 sources (GGP09, Ber92, Cas80, EH), none shared beyond the formula of Cas80 Theorem 4.2, which the mathematics forces; largest share Ber92, as in the earlier reviews; no layer added, removed or reordered, so contents not compared.

Research link: SR.5.5 is the Gelfand–Kazhdan restriction theorem and SR.3.5 the choice of auxiliary cuspidal data that Gan, Gross and Prasad (2009, §15) use for uniqueness of Bessel models; SR.4.6 is Macdonald's formula as proved by Casselman (1980), used by Harris (2012) and Zhang (2014). Rests on the README's references and on those texts.

## Not verifiable

- [AKY] §1.2, §2.3 and Lemma 2.9, the locators of *highest-derivative-adapter*: not opened in this review; the target is untouched and only its use by SR.5.5 was checked.

## Source issues

- **Gap** in GGP09 at the proof of Corollary 15.2, p. 63: the source applies Theorem 15.1 with a supercuspidal τ meeting its conditions and making the induced representation irreducible, without showing one exists; it should give or cite the irreducibility used; affects the proof.
- **Misprint** in GGP09 at the proof of Theorem 15.1, p. 63: the source writes the restricted induced representation with π₀ as the second factor; it should be π_W, as in the line above it; affects nothing.
- **Misprint** in Ber92 at Ch. IV §3.1, second Corollary to Theorem 28, item (2), p. 95: the source calls the faithful functor r with subscripts D, M; it should be r with subscripts D, G, as defined in the same sentence; affects nothing.

## For the human reviewers

- none
