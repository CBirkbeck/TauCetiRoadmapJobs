# Review of ModularDataClassificationCertificates (pull request #6929 at b018e2a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 556 changed lines since `df213dd`. The rewritten source paragraphs of §3.3.5 and the added §§3.3.6, 3.4, 3.4.1–3.4.3 were read against their sources, the four supplier roadmaps on `main` and the previous review; its three findings are repaired. One finding blocks: the conditional decorated-data statement of §3.4 is written at a cusp width `h` with `exp(2πiλ)=ρ(T^h)`, but the principal map and bounded space it takes from PrincipalPartsOfVectorValuedModularForms exist only at width one. There are four small corrections and one format note, none blocking, and one point for the human reviewers.

## R01 (P2) — The decorated-data statement of §3.4 uses the supplier's principal map `P_λ` at a width `h` for which the supplier does not define it

An implementer of hypothesis 3 ("supply the actual bounded space `W_i=P_λ⁻¹(Q_N)`") cannot tell which map `P_λ` is, and for `h≥2` the two available readings are different spaces. The statement fixes "a positive integer width h", requires `exp(2πiλ)=ρ(T^h)`, expands in `q=exp(2πiτ/h)` and then says "use the inclusive principal map of PrincipalPartsOfVectorValuedModularForms §1.1". That roadmap's conventions, and its §§1.1, 2.1c and 4.1 that rows 3–4 and §3.4.2 consume, take `q=exp(2πiτ)` and an exponent with `exp(2πiλ)=ρ(T)`; the full-sum bridge of CertifiedModularFunctionComputation §4.2 also has `q(τ)=exp(2πiτ)`.

Two instances. (a) Rank one, a character with `ρ(T)=−1`, `h=2`, `λ=0`: `exp(2πiλ)=1=ρ(T²)` is admitted here, but `exp(2πiλ)≠ρ(T)`, so the supplier has no `P_0` for this datum. (b) Trivial `ρ`, weight 0, `h=2`, `λ=0`, `N=1`: `J=q_2⁻²+744+…` has `c(−2)=1`, so the pole clause of `Target` excludes it, while the supplier's `P_0⁻¹(Q_1)` (pole order at most one in `q`) contains it. So `W_i`, its kernel bound from §2.1c and the coordinates `φ_i` are not the objects the supplier provides.

The smallest repair: take `h=1` (the strict width at infinity of SL₂(ℤ), which is the only group the statement uses), so that `exp(2πiλ)=ρ(T)` and every cited section applies as written. If a general `h` is wanted, define the width-`h` principal map and `Q_N` here by the reindexing of VectorValuedModularFunctions §4.2 (`ℓ=t(n+r_j)`, support in one residue class), and say that the supplier's kernel and image statements are used after that conversion.

## C01 — §3.3.5 now calls the `c=1, d=0` case of Evertse's Theorem 1 unverified and its pages unavailable; the scan linked in the reference list shows both

The paragraph beginning "BNRW v3 Theorem 3.19 (p.18) is the actually read mathematical source" says "Original PDF images and exact printed theorem pages remain unavailable" and "The precise c=1,d=0 specialization is therefore unverified". The Numdam scan of Compositio Math. 53(2) (the link in the reference list) has Theorem 1 on printed p. 227, for constants `c>0`, `0≤d<1` and a finite set of primes containing the infinite ones, and the sentence before it says that (1, 0, S)-admissible points are those with S-unit homogeneous coordinates (Evertse84 lines 86–93). The text on `main` ("Theorem 1 with c=1,d=0") was right. Restore the locator "Theorem 1, p. 227, with c=1, d=0" and drop the two sentences.

## C02 — The conclusion of the decorated-data statement uses `≈` between arbitrary records, but hypothesis 5 supplies it only on the candidate set `E`

The conclusion reads `AllowedInput(d) ∧ Target(d,F) ⇔ ∃! (e,G)∈Q, (d,F)≈(e,G)` for every `d:D`, `F∈X(d)`, while hypothesis 5 supplies "the exact equivalence induced by the datum transports and actual-function actions" on `E` only. The proof needs `≈` on all decorated records: (d,F)≈(e,G) when a datum transport `d→e` carries `F` to `G`, with symmetry and transitivity from inverse and composite transports. Say so before the conclusion. With that, the equivalence holds: coverage, Target transport and hypothesis 4 give the forward direction; entry soundness, the inverse-transport clause of hypothesis 1 and Target invariance give the reverse; pairwise inequivalence gives uniqueness.

## C03 — Four of the new `*Needs:*` lines name inputs that are no section, and §3.3.6 names its owners only by role

Every item of a `*Needs:*` line is read as a prerequisite to schedule. "the independent categorical order bound and exact congruence-factorization witnesses" (§3.3.6), "row3's actual image/kernel coordinates and row4's same-function separation" (§3.4.2), "exact retained-fibre and RawEquivalent normalization witnesses" (§3.4.3) point to nothing a reader can open; the first is the statement of §3.3.6 itself. In §3.3.6, "The modular-order owner", "The representation and group-family owners" and "The raw classification owner" name no roadmap. Replace each by the section that provides it (§3.3.1, §3.3.4, §3.4, ModularRepresentationCertificates §§4.1–4.2), or say that the item is a hypothesis of the statement, outside the `*Needs:*` line.

## C04 — The description says the new sections are "retained" and does not say what the pull request adds to the roadmap on `main`

"This roadmap retains the full eight-obligation boundary" and "Section3.3.6 retains the separate BNRW categorical order bound" read as if these were on `main`. Against `main` the pull request adds §§3.3.6, 3.4 (with the conditional decorated-data statement), 3.4.1, 3.4.2 and 3.4.3 (545 added lines, six headings) and replaces the source paragraph of §3.3.5; no layer, section or Lean declaration is removed. A sentence saying this would be right; the four roadmaps added as suppliers are already named.

## N01 — The new text of §3.3.5 and the reference list narrate an audit

"the actually read mathematical source", "The cached original journal transcription … was actually read", "The original-source audit has now actually read", "garbled", "remain unverified in this audit", "No unpinned implementation is an input": a README is timeless and cites a source by theorem and printed page. What a reader needs from these paragraphs is the three facts they contain (which theorem of which paper each step uses, that the 1995 count is not a height bound, that reference numbers differ between the papers); the account of which copies were read can go.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.3.6 order bound | r = 12; r = 1 | `2^16·3^8 = 65536·6561 = 429981696`; r=1: `2^(26/3)·3^(2/3) ≈ 845` | agrees with BNRW Prop. 3.15 (p. 17) | none |
| §3.3.6 level bound | `N∣n∣12N` | `12·429981696 = 5159780352` | as stated | none |
| §3.3.6 `|range ρ| ≤ n⁴` | n = 1; q not surjective | SL₂(ℤ/n) inside `Fin 2→Fin 2→ℤ/n`, `n⁴` functions; n=1: one element; `range ρ ⊆ range ρₙ` | true | none |
| §3.3.5 comparison vector `(−1,x_0,…,x_(r−1))` | subsets with and without the coordinate −1 | without: positive sum; with −1 and a proper part: `−1+Σ' x_i < 0`; `{−1}`: −1 | every proper nonempty subsum nonzero | none |
| §3.3.5 Evertse 1984 Theorem 1 | c=1, d=0 | hypotheses `c>0`, `0≤d<1` hold; (1,0,S)-admissible = S-unit coordinates; printed p. 227 | README says unverified | C01 |
| §3.4 decorated statement, width | `ρ(T)=−1`, h=2, λ=0; trivial ρ, h=2, N=1, F=J | `exp(2πiλ)=1=ρ(T²)≠ρ(T)`; `c_J(−2)=1` excluded, supplier's `P_0⁻¹(Q_1)∋J` | supplier map undefined or different for h≥2 | R01 |
| §3.4 decorated statement, the iff | forward, reverse, uniqueness; one-way AllowedInput control of ModularRepresentationCertificates §4.3 | reverse needs `AllowedInput(d_i)→AllowedInput(d)`: the inverse-transport clause gives it; uniqueness from pairwise inequivalence and transitivity | true once `≈` is on all records | C02 |
| §3.4 row 6 inequality | real M, E | `|c−M|≤E≤M` gives `Re c ≥ M−E ≥ 0` | true | none |
| §3.4.1 boundary coefficient | cutoff L=−N in CertifiedModularFunctionComputation §4.2 | `b_n=a(L+n)`: gauge index 0 at n=N, negatives at n=0,…,N−1 | agrees with supplier | none |
| §3.4.2 kernel bound | b_j=S; S=0 | supplier §2.1c: `dim ker P_λ ≤ Σ_j b_j = dS` when `Re(λ_j+b_j)≥B`; S=0: kernel zero | agrees | none |
| §3.4.3 `canon(a)=canon(b) ⇔ a∼b` | two list members in one orbit; in two orbits | same orbit: `canon(a)∼a∼b∼canon(b)`, both in Q, equal; different: `canon(a)=canon(b)` would give `a∼b` | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3.6 | ModularRepresentationCertificates §§4.1–4.2 | yes, on main | yes | finite image through the congruence quotient, factorization witness; the `n⁴` bound is §3.3.6's own |
| 3.4 | ModularRepresentationCertificates §4.3 | yes | yes | relative assembly with AllowedInput equivalence and Target transport |
| 3.4 | VectorValuedModularFunctions §§2.1–2.2, 4.1–4.2 | yes | yes | width-`w` expansion, integer-lift transport, Sturm interval |
| 3.4 | PrincipalPartsOfVectorValuedModularForms §§1.1, 2.1, 4.1–4.3 | yes | only at width one | R01; §§4.2a, 2.1d named in row 4 exist, 2.1d read by heading |
| 3.4 | CertifiedModularFunctionComputation §§4.1–4.2, 4.6–4.8 | yes, at this head | yes | bridge at `q=exp(2πiτ)`; §4.7 as revised by this pull request |
| 3.3.5 | SubspaceTheorem §8.2 | yes, on main | as on main | nondegenerate affine S-unit finiteness; the adapters and the fusion bound are §3.3.5's own |
| 3.4 (rows 1, 7) | SubspaceTheorem §8.2; BraidedFusionAndModularData (no section) | yes | as on main | through §§3.2, 3.3.5 |
| 3.4.1 | VectorValuedModularFunctions §§2.1–2.2, 4.1–4.2 | yes | yes | same sections as §3.4; consumes, restates nothing |
| 3.4.1 | PrincipalPartsOfVectorValuedModularForms §§1.1, 2.1, 4.1–4.3 | yes | yes | same sections as §3.4; consumes, restates nothing |
| 3.4.1 | CertifiedModularFunctionComputation §§4.1–4.2, 4.6–4.8 | yes, at this head | yes | same sections as §3.4; consumes, restates nothing |
| 3.4.2 | PrincipalPartsOfVectorValuedModularForms §§1.1, 2.1a–2.1c, 4.1–4.3 | yes | yes | §2.1c bound needs `Re(λ_j+b_j)≥B` |
| Ownership paragraph | ModularRepresentationCertificates §§4.1–4.3 | yes | yes | |

- Previous findings: R01 (unpinned Tau Ceti commits in §3.4.3) repaired, the citations and audit sentences are gone; R02 (restated supplier lemmas) repaired, §§3.4.1–3.4.2 now cite CertifiedModularFunctionComputation §4.2 and PrincipalPartsOfVectorValuedModularForms §§2.1a–2.1c; R03 (unstated completion theorem) repaired by the conditional decorated-data statement, see R01 and C02 here. C01, C03, C05, N02 repaired; C02 partly (lines added, see C03 here); C04 partly (see C04 here); N01 partly (see N01 here).
- Source locators checked against the text: 14 (BNRW Prop. 3.15 p. 17, Remark 3.18 and Thm 3.19 p. 18, proof of rank-finiteness p. 18, Algorithm 4.1 p. 19, Remark 4.2 and Prop. 4.3 p. 20, Question 4.6 p. 21, refs [25], [26]; Gannon eq. (23) p. 10, Thm 3.2 p. 11, sketch p. 12, ref. 6 p. 37; Evertse 1984 Thm 1 p. 227 and §3; Evertse 1996 Lemma 10 and refs [4], [6]). All agree except as in C01.
- Library declarations: none opened; the change adds or alters no Lean declaration and no library name.
- Cross-roadmap citations resolved: the rows above, all on main; none found nowhere; the citation-form check reports no problem.
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against df213dda2089`.
- Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else.
- Record: three layers at the merge base, all kept with their titles; no heading or item removed. Fingerprints: 23 transitions over the two roadmaps, all recorded `strengthened`, none `editorial`, none unclassified.
- Outside the folder: only CertifiedModularFunctionComputation (the pull request's own, 43 lines, source qualifications of §4.7 and its bibliography) and the two fingerprint records.

Overlap check: read ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation (main and as revised here), VectorValuedModularFunctions; relative assembly: ModularRepresentationCertificates §4.3; finite-kernel coefficient injection: PrincipalPartsOfVectorValuedModularForms §2.1c; full-sum coefficient bridge: CertifiedModularFunctionComputation §4.2; each cited here, none restated. HopfBraidingAndDoubles, TypeAFusionReconstruction and BraidedFusionAndModularData were not reread. The other open pull request that changes this folder (#6418) merges cleanly with this head.

Source independence: changed passages only: 8 passages compared with 4 sources (BNRW, Gannon, Evertse 1984, Evertse 1996), none shared; largest share of the new locators BNRW, about 12 of 35; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the added sections serve the rank ≤ 12 classification of Ng–Rowell–Wen (2023 preprint), with the order bound and S-unit finiteness of Bruillard–Ng–Rowell–Wang (2016), Evertse (1984, 1995) and the principal-part theory of Gannon (2014); rests on the README's sources, read except Ng–Rowell–Wen and Evertse 1995.

Scope: mainstream mathematics — added statements rest on Bruillard–Ng–Rowell–Wang, J. Amer. Math. Soc. 29 (2016), Gannon, Springer (2014), Evertse, Compositio Math. 53 (1984) and 101 (1996) (Numdam scans read). The decorated statement, which the README says no paper states, instantiates ModularRepresentationCertificates §4.3 as the previous review asked.

## Not verifiable

- Ng–Rowell–Wen v2, Definition II.5, equations (39)–(41), pp. 13–14 (row 8 of §3.4): the arXiv text could not be fetched in two attempts; the other locators of that paper are those of the text on `main`.
- Evertse 1995 (Invent. Math. 122), Theorems 3–4 and Lemma 6, and Evertse 1984 (Invent. Math. 75), Theorem 1: paywalled, not read; what §3.3.5 says of them was checked only against BNRW Prop. 4.3 and the bibliography of Evertse 1996.
- Whalen, "Definition 1": not located in the arXiv v2 text (Corollary 2 is on p. 13); the README makes no mathematical claim from it.
- PrincipalPartsOfVectorValuedModularForms §§2.1d, 4.2a, 4.3: headings confirmed, bodies not read in full.

Automatic checks set aside as false positives: the five uses of "catalogue" in §3.4 are the finite catalogue of input data of ModularRepresentationCertificates §4.3, an object of the statement, not process residue.

## Source issues

- none

## For the human reviewers

- Licence: §3.3.5 and the reference list say an "author-hosted 1995 manuscript" and a "cached … transcription" of Evertse's papers were read; neither host is named in `TauCetiRoadmap/ModularDataClassificationCertificates/README.md`, so the status of those copies could not be settled.
