# Review of ModularDataClassificationCertificates (pull request #6929 at 508fc0c)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `508fc0c`, whose subject is the pull request's title and description. Each of their sentences that can be checked against the files agrees with this head: the sections added, the four suppliers the new sections consume, the unchanged Lean declarations, the fingerprint classification, the merge order with #6418 and the metadata. The small correction carried by the previous review (the core designation) is settled, since main now has the line and this pull request leaves the file alone. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- C01 — repaired: `TauCetiRoadmap/ModularDataClassificationCertificates/metadata.toml` on main now reads `topic = "math.QA"`, `core = true`; the pull request does not change the file against its merge base, so the merge keeps the line, as the description says.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.4.1 width-h transport, as the description states it (`ℓ=h n+κ_j`, `−h<κ_j≤0`, `μ_j=(λ_j+κ_j)/h`) | h=3, λ_j=1/2, κ_j=−2, n=1 | μ_j=−1/2; μ_j+n=1/2; (λ_j+h n+κ_j)/h=(1/2+3−2)/3=1/2 | the two frequencies agree | none |
| §3.4.1 uniqueness of κ_j | h=3, κ∈{−2,−1,0} | the three values `exp(2πi(λ_j+κ)/3)` are the three distinct cube roots of `exp(2πiλ_j)` | exactly one κ matches a given t_j | none |
| §3.4.1 nonpositive-index equivalence `h n+κ_j≤0 ⇔ n≤0` | h=3, κ=−2: n=0, n=1; h=1, κ=0 | n=0: −2≤0; n=1: 1>0; h=1: ℓ=n | holds; width one reduces to the identity transport | none |
| §3.4.1 finite window `−floor((N_j+κ_j)/h)≤n≤0` | h=3, κ=−2, N=4; N=1 | N=4: −4≤3n−2≤0 gives n=0, and −floor(2/3)=0; N=1: no n, and −floor(−1/3)=1>0 | agree, empty interval included | none |
| Description: "Main … contains `core = true` for both changed roadmaps; this PR has no metadata diff" | both `metadata.toml` files on main and at the merge base | main: `core = true` in both; diff of the pull request against its merge base: no metadata file | true | none |
| Description: "22 editorial, 1 strengthened" | the repository's fingerprint check on the merge of this head into main | 23 transitions of 2 roadmaps: 22 editorial, 1 strengthened, 0 unclassified, 0 record problems; 22 of them in this folder | true | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `508fc0c`.

No section changed since the previous review, so no changed section cites another roadmap and the table of supplier citations has no row.

- Pull request text, sentence by sentence against the head: six headings added (§3.3.6, §3.4, its decorated-data subsection, §§3.4.1–3.4.3), none removed; 0 Lean declarations added, removed or restated (9 docstring lines added); the README at the merge base names none of VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation, ModularRepresentationCertificates, and the description names all four as consumed by the new sections.
- Source statements of the description found in the files: Evertse, Compositio 1984, Theorem 1, printed p. 227 at c=1, d=0 (README lines 1144–1145, 1473–1474, 1828–1830); the Leiden author-hosted 1995 manuscript and the Numdam originals (lines 1828–1843); Manschot–Moore Appendix A.1, (A.1)–(A.5), pp. 41–42 and Whalen Definition 1, Appendix A Corollary 2, Appendix B Theorem 8 in the CertifiedModularFunctionComputation change (three passages, locators only).
- Width transport and the unused `P_λ⁻¹(Q_N)`: README lines 1547–1593; decorated records before finite restriction: lines 1610 and 1650.
- Merge order with #6418: the two heads still conflict in this README; the description states the order (this pull request first) and the resolution of §3.3.5.
- Automatic checks rerun: `depcheck: 90 roadmaps, 368 edges, 0 problem(s)`; `sections: 0 finding(s) against df213dda2089 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; direct elaboration of `Suggested.lean` exits 0 with nine warnings and no error.
- Outside the folder: only the pull request's own CertifiedModularFunctionComputation README (15 lines, source locators) and its two fingerprint-record files.
- Previous findings: one accounted for (repaired).
- Filed text: none found.

Overlap check: read ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms and CertifiedModularFunctionComputation as cited by §3.4; nothing shared beyond the cited sections, each owned by its supplier. The conflict with #6418 in §3.3.5 has a stated order.

Source independence: changed passages only: none changed, so no passage was compared again; no layer was added, removed or reordered, and the previous reviews' comparison stands (BNRW the largest share of the changed body).

Research link: the added sections support the low-rank modular-data classification in Ng–Rowell–Wen (2023 preprint), combining the categorical rank-finiteness context of Bruillard–Ng–Rowell–Wang (2016), S-unit finiteness of Evertse (1984,1995) and principal-part theory of Gannon (2014). This rests on the README and the latter source texts read in the previous review.

Scope: mainstream mathematics — added statements rest on Bruillard–Ng–Rowell–Wang, J. Amer. Math. Soc. 29 (2016), Gannon, Springer (2014), Evertse, Compositio Math. 53 (1984) and 101 (1996) (Numdam scans read). The decorated statement, which the README says no paper states, instantiates ModularRepresentationCertificates §4.3 as the previous review asked.

## Not verifiable

- The description's sentences on hosted runs (the two workflow links, the merge commit they checked) and on the author's own local checks were not opened; the same checks were rerun here on this head with the results above.
- Ng–Rowell–Wen arXiv:2308.09670v2 was not read in the earlier reviews and is not cited by any changed passage; that limit stands.

Automatic checks set aside as false positives: the six uses of “catalogue” (README lines 1394–1675) name the finite mathematical candidate sets and their coverage, not process residue.

## Source issues

- none

## For the human reviewers

- none
