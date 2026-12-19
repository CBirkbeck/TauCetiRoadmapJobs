# Review of ModularDataClassificationCertificates (pull request #6929 at 3a4b870)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 454 changed lines since `df213dd`. All five added sections (§§3.3.6, 3.4, 3.4.1–3.4.3) were read against their sources, the supplier roadmaps on `main` and the pinned libraries; the computations and source locators in them are correct, but three findings block: §3.4.3 names as suppliers two Tau Ceti commits that are not in the pinned library, §§3.4.1 and 3.4.2 state and claim lemmas that CertifiedModularFunctionComputation §4.2 and PrincipalPartsOfVectorValuedModularForms §2.1c already own, and §3.4 promises a "global completion theorem" that is never stated and ties rows 2–6 to no object of this roadmap. There are five small corrections and two format notes, none blocking, and three points for the human reviewers.

## R01 (P2) — §3.4.3 rests on two Tau Ceti commits that are not in the pinned library, and reports an audit of code a reader cannot find

An implementer who follows "Sources, owners and acceptance" of §3.4.3 (last paragraph of the README) is told that "the finite index supplier is the bounded finite-group family API in Tau Ceti #61729 at 46b8332…" and that "the general classification interface is #61682 at 407a0ed…", and that "the native composition consumer has passed an OD audit of 96 owned declarations and 90 bodies across five defining modules". None of this exists at the pin. The files those commits touch, `TauCeti/GroupTheory/FiniteGroupFamily.lean` and `TauCeti/Data/Set/Classification.lean`, are absent from the pinned Tau Ceti (`f98bd9c`), and neither commit is an ancestor of the pin (they are dated 17 and 18 December 2026; the pin is of 7 December) or lies on any branch of the library's repository as fetched. A roadmap consumes Mathlib and Tau Ceti at the pins and cites suppliers by name and section, never by pull-request number; a statement about an audit of unmerged code is not something the roadmap can assert.

The smallest repair: delete the two pull-request citations and the audit sentences, and state the conditional join as a target of this roadmap with its hypotheses, which is what the first three paragraphs of §3.4.3 already do. Its inputs are then §3.3.4 (the finite-list equivalence) and §3.3.6 (the group-order bound); say so on a `*Needs:*` line. If a declaration reaches the pin later, an `*In Tau Ceti:*` line names it then.

## R02 (P2) — §§3.4.1 and 3.4.2 restate, and claim for this roadmap, lemmas that two supplier roadmaps on `main` already own

Two owners of one statement means two implementations with different hypotheses and no rule for which one a consumer cites.

- §3.4.2 (lines 1631–1687) defines the truncation map `J : ker P_λ → (ℂᵈ)ˢ` and deduces `dim ker P_λ ≤ dS` from injectivity of the shifted principal map, and says "This roadmap owns the generic truncation connection". PrincipalPartsOfVectorValuedModularForms §2.1c (first paragraph) states the same map and bound, in the more general form of a nonnegative integer vector `b` (bound `Σ_j b_j`, which is `dS` for `b = S·(1,…,1)`), and its source qualification calls the finite-kernel coefficient map that roadmap's own. §3.4.2 names PrincipalPartsOfVectorValuedModularForms as owner of the maps but cites no section of it.
- "Complete-sum uniqueness" and "Finite poles and a specified exponent" in §3.4.1 (lines 1465–1491) are the "Same-object full-sum coefficient bridge" of CertifiedModularFunctionComputation §4.2, including the pole shift and the inclusive boundary coefficient. The supplier assumes both sums for every `Im τ > h` together with absolute majorants for every `r < R`; §3.4.1 assumes the sums only eventually and derives the majorants. The paragraph on changing `λ` by an integer and the width by a factor `t` is the integer-lift and width conversion of VectorValuedModularFunctions §§2.2 and 4.2.

The smallest repair: in §3.4.2, replace the statement and proof by a citation of PrincipalPartsOfVectorValuedModularForms §§2.1a–2.1c and drop the ownership sentence; keep the source limitation paragraph if wanted, since it is accurate (below). In §3.4.1, cite CertifiedModularFunctionComputation §4.2 for the bridge and VectorValuedModularFunctions §§2.2 and 4.2 for the conversions, and keep only what is this roadmap's: the order of the six supplier obligations. If the weaker hypothesis (majorants derived from one point of convergence) is wanted, it is a remark on that supplier's statement, one sentence here with the supplier cited.

## R03 (P2) — §3.4 promises a "global completion theorem" that is nowhere stated, and rows 2–6 are attached to no object this roadmap classifies

§3.4 opens with "the eight logically distinct obligations used by a certified rank-at-most-twelve classification" and closes with "The global completion theorem may compose these rows only in the forward DAG" (lines 1275 and 1446). No section gives that theorem's hypotheses or conclusion. Rows 2–6 are about an "actual function", its pole bounds, the space `W_N = P_λ⁻¹(Q_N)`, and integrality and nonnegativity of all coefficients `c_i(n)`. Before §3.4 the README mentions no vector-valued function, principal part or `Allowed` predicate (the only earlier "Fourier coefficient" is a Gauss sum in §2.1), and the classification statements of §§3.1–3.2 and their source (Ng–Rowell–Wen v2, Propositions II.1 and II.4, Appendix G) are about the pair (S, T) alone. So a reader cannot tell which function is attached to a raw datum, what `Allowed` is for it, or what is classified once rows 2–6 are added: the rows quantify over data with no hypothesis relating them to a modular datum.

The smallest repair is one of two. Either state the theorem: the object classified (a raw datum together with which function, in which space), each hypothesis, the conclusion, and a source that states it; then rows 2–6 become its hypotheses with their owners. Or change the opening and closing sentences so that rows 1, 7 and 8 are the obligations of the classification of §§3.1–3.3, and rows 2–6 are named as the separate boundary that PrincipalPartsOfVectorValuedModularForms §§4.1–4.3 and CertifiedModularFunctionComputation §§4.1–4.2 and 4.6–4.8 own, with no "global completion theorem" claimed here.

## C01 — The finiteness half of the finite-group statement of §3.3.6 is on `main` in ModularRepresentationCertificates §4.1

ModularRepresentationCertificates §4.1 proves that a representation whose kernel contains Γ(L) has finite image "by factoring through the finite congruence quotient", and §4.2 there owns the factorization witness. §3.3.6 (lines 1201–1222) states the same finiteness for a general group Γ and adds the bound `|range(ρ)| ≤ n⁴`, citing neither. Cite ModularRepresentationCertificates §§4.1–4.2 for finiteness and factorization and keep the cardinality bound as what §3.3.6 adds.

## C02 — The four new sections §§3.3.6, 3.4.1, 3.4.2 and 3.4.3 have no `*Needs:*` line

Work is scheduled from those lines, so the dependence of §3.4.1 on the three vector-valued roadmaps (given only in its last paragraph), of §3.4.2 on PrincipalPartsOfVectorValuedModularForms, and of §§3.3.6 and 3.4.3 on §§2.1, 3.3.1 and 3.3.4 is invisible to it. Add one line to each; for §3.4.1 the sentence beginning "Consume VectorValuedModularFunctions §§2.1–2.2,4.1–4.2, …" already has the content. The `*Needs:*` paragraph of §3.4 ends with a remark ("This ledger records … does not transfer ownership among them"): every sentence there is read as a need, so move it out of the paragraph.

## C03 — The finite-list equivalence is now stated three times

§3.3.4 proves `FullAdmissible a ↔ ∃ b ∈ L, RawEquivalent a b` from coverage, reduction, soundness and invariance, and already says that a duplicate-free list needs one selected member per orbit. The last paragraph of "Uniform and enumeration interfaces" in §3.3.6 (lines 1233–1243) and §3.4.3 state it again for a general predicate P with branches indexed by a group. Cite §3.3.4 in both places and keep only what is new: the indexing of branches by the bounded group family, and in §3.4.3 the statement `canon(a) = canon(b) ↔ a ∼ b`.

## C04 — The description omits §3.3.6 and the three roadmaps the change adds as suppliers

The description lists the eight obligations and "a same-function coefficient identification, a conditional finite-kernel argument, and finite reconstruction branches". It does not mention the new §3.3.6 (the categorical order bound of Bruillard–Ng–Rowell–Wang and the congruence-image bound), nor that the change makes VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms and CertifiedModularFunctionComputation suppliers of this roadmap for the first time (the `*Needs:*` line of §3.4). Add a sentence for each.

## C05 — "Gannon 2013" and "Whalen" are cited in §3.4 but the reference list has neither

Rows 2–4 of §3.4 cite "Gannon 2013 §2 and §3.2", "Theorem 3.2(a),(b)" and "§3.5", and row 6 cites "Whalen's convergence and Kloosterman estimates". The reader learns only in §3.4.2 that Gannon is arXiv:1310.4458, and never which work of Whalen is meant (CertifiedModularFunctionComputation lists D. Whalen, *Vector-Valued Rademacher Sums and Automorphic Integrals*, arXiv:1406.0571v2). Add both entries to the reference list; for Gannon the published version is in *Conformal Field Theory, Automorphic Forms and Related Topics*, Springer, 2014.

## N01 — Process vocabulary in the new text

"source-bound kernel/type/body/axiom and genuine lint receipts", "a successful CI run" (§3.4.1), "public delivery and upstream acceptance" (§3.4.2), "concrete claimable tasks", "pinned e925 producer and combined consumer lint" (§3.4.3), "a green finite computation, a passing documentation build" (§3.4): a README states mathematics and is timeless; these sentences describe a workflow and can go without loss to any statement.

## N02 — Placement and notation of §§3.4.1–3.4.3

§§3.4.2 and 3.4.3 stand after "Ownership, references and credits" and the authorship line, so they read as part of the references and not of Layer 3; they would sit after §3.4.1. In §3.4.2 the letter w is the weight of the multiplier (ρ, w), while in §3.4.1 it is the cusp width; one of the two could take another letter.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.3.6 order bound | r = 12; r = 1 | `2^16·3^8 = 65536·6561 = 429981696`; r = 1 gives about 844 ≥ 1; bound increasing in r | agrees with Bruillard–Ng–Rowell–Wang Prop. 3.15 | none |
| §3.3.6 level bound | N ∣ n ∣ 12N | `12·429981696 = 5159780352` | agrees with Ng–Rowell–Wen Prop. II.4(1) | none |
| §3.3.6 `|range ρ| ≤ n⁴` | n = 1; q not surjective; H infinite | SL₂ ⊆ 2×2 matrices, `n⁴` entries; n = 1: one element; range ρ ⊆ range ρₙ | true | C01 |
| §3.3.6, §3.4.3 unique representative | all branches empty; duplicates in L | empty branches with coverage force P empty; c ∼ c′ in Q gives c = c′ | true; restates §3.3.4 | C03 |
| §3.4 row 2, family `J^m` | trivial representation, weight 0 | pole order m at the cusp, unbounded in m at fixed rank 1 | true | none |
| §3.4 row 6 inequality | real M, E | `|c − M| ≤ E ≤ M` gives `Re c ≥ M − E ≥ 0` | true | none |
| §3.4 "global completion theorem" | search of the README before §3.4 for a function attached to a datum | none found; rows 2–6 have no object in §§1.1–3.3 | not stated | R03 |
| §3.4.1 complete-sum uniqueness | `τ = wθ/2π − i w log|z|/2π` | `q_w(τ) = z`; `Im τ > Y ⇔ |z| < exp(−2πY/w)` | true; duplicates supplier | R02 |
| §3.4.1 gauge and width change | λ → λ+s; w → 2w on `1 + q_w` | `a′ₙ = aₙ₊ₛ`; `b_{tn+s} = aₙ`; indices 1 and 2 | true | R02 |
| §3.4.1 boundary coefficient | lower bound −K, m = 0 | cleared coefficient `c_j = a(j−K)`; `a₀ = c_K`, not `c_{K−1}` | true | none |
| §3.4.1 kernel as shifted space | gauge λ+1 | `a′ₙ = aₙ₊₁`; `a′ₙ = 0 (n<0) ⇔ aₘ = 0 (m ≤ 0)` | true | none |
| §3.4.2 truncation map | S = 0; F ∈ ker P_λ with J(F) = 0 | S = 0: kernel zero; shifted coefficients `a^(λ+S)_m = a^λ_{m+S}` vanish for m ≤ 0 | true; Gannon p. 12 gives `Σ_j max{λ_jj − λ′_jj, 0}`, equal to dS here | R02 |
| §3.4.3 suppliers | the two named commits against the pin | files absent at the pin; commits not ancestors of the pin | not at the pin | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4 | VectorValuedModularFunctions §§2.1–2.2 | yes, on main | yes | fixed cusp expansion; integer-lift transport in §2.2 |
| 3.4 | VectorValuedModularFunctions §§4.1–4.2 | yes | yes | congruence kernel, Sturm interval with strict width |
| 3.4 | PrincipalPartsOfVectorValuedModularForms §§1.1, 2.1 | yes | yes | principal map, finite kernel and cokernel (Gannon Thm 3.2) |
| 3.4 | PrincipalPartsOfVectorValuedModularForms §§4.1–4.3, 4.2a, 2.1d | yes | yes for 4.1, 4.2; headings only read for 4.2a, 2.1d, 4.3 | `Allowed`, `Q_N`, `W_N` and the degenerate-case table are there |
| 3.4 | CertifiedModularFunctionComputation §§4.1–4.2, 4.6–4.8 | yes | yes for 4.2, 4.6; headings read for 4.1, 4.7, 4.8 | 4.6 has the integrality target verbatim in form |
| 3.4 | SubspaceTheorem §8.2 | yes | as on main | unit equation in n variables |
| 3.4 | BraidedFusionAndModularData (no section) | yes | as in §3.2 on main | owner clause of row 1 only |
| 3.4.1 | the same three roadmaps, in prose | yes | yes | no `*Needs:*` line (C02); duplicates §4.2 of the third (R02) |
| 3.4.2 | PrincipalPartsOfVectorValuedModularForms (no section) | yes | §2.1c states the same lemma | R02 |

- Source locators checked against the text: 11 (BNRW Prop. 3.15 p. 17, Thm 3.19 p. 18, Remark 4.2 p. 20, proof of rank-finiteness p. 18; Gannon Defs 2.1–2.2 pp. 5–6, eq. (23) p. 10, Thm 3.2 p. 11, sketch p. 12, Lemma 3.2 and its proof, ref. [6] p. 37, §3.5; Ng–Rowell–Wen v2 Prop. II.4(1)). All agree.
- Library checks at the pin: `TauCeti/GroupTheory/FiniteGroupFamily.lean` and `TauCeti/Data/Set/Classification.lean` absent; the two commits named in §3.4.3 are not ancestors of the pinned revision.
- Cross-roadmap citations resolved: 9 rows above, all on main; none found nowhere.
- Dependency check over 51 roadmaps and 174 edges: 0 problems, no upward or cyclic line. Section check: no blocking line; four sections without a needs line (C02).
- Elaboration of `Suggested.lean`: `sorry` the only warning; the change touches no Lean declaration, and no headline is added or removed.
- Record: the README at the merge base has three layers; the head keeps all three with their titles and removes no item.

Overlap check: read PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates, CertifiedModularFunctionComputation (main and its open revision by name only), BraidedFusionAndModularData; shared: truncation finite-kernel lemma (owner PrincipalPartsOfVectorValuedModularForms §2.1c), full-sum coefficient bridge (owner CertifiedModularFunctionComputation §4.2), finite image through the congruence quotient (owner ModularRepresentationCertificates §4.1). HopfBraidingAndDoubles and TypeAFusionReconstruction were not read. The other open pull request changing this roadmap merges cleanly with this head.

Source independence: 9 passages compared with 3 sources, changed passages only, none shared; largest share of the new locators Gannon 2013, 9 of about 22; the change adds no layer, so the arrangement was not compared.

Research link: the added sections serve the classification of modular data through rank 12 of Ng–Rowell–Wen (2023 preprint), using the order bound of Bruillard–Ng–Rowell–Wang (2016) and the principal-part theory of Gannon (2014); this rests on the README's sources, which were read.

Scope: mainstream mathematics — the added statements are carried by Bruillard–Ng–Rowell–Wang, J. Amer. Math. Soc. (2016), and Gannon, Springer (2014), venues verified in Crossref by DOI; Ng–Rowell–Wen was read as arXiv v2 and its venue not verified; no statement rests on a manuscript of the pull request's author.

## Not verifiable

- Ng–Rowell–Wen v2, Definition II.5, §III and Appendix G as cited in rows 1 and 8 of §3.4: only Proposition II.4 was read; these locators are those of the text on `main`.
- Evertse, Theorem 1, and Whalen: not opened; cited in §3.4 as on `main` or in the supplier.
- The bodies of PrincipalPartsOfVectorValuedModularForms §§2.1d, 4.2a, 4.3 and CertifiedModularFunctionComputation §§4.1, 4.7, 4.8: headings confirmed, text not read in full.

Automatic checks set aside as false positives: the two uses of "catalogue" in the new text (a finite integer catalogue, a finite candidate catalogue) are ordinary words for a list, not process residue.

## Source issues

- none

## For the human reviewers

- Rows 2–6 of §3.4 bring coefficient integrality and nonnegativity of vector-valued modular functions into a roadmap on modular data; no cited refereed source states a joint theorem. Whether that programme belongs here is yours to decide (R03).
- §3.4.3 cites two unmerged Tau Ceti commits as suppliers; their git author names ("Jin", "Jincheng Guu") match the pull request's author (R01).
- The venue of Ng–Rowell–Wen, the base roadmap's main source, was not verified; only its arXiv v2 was read.
