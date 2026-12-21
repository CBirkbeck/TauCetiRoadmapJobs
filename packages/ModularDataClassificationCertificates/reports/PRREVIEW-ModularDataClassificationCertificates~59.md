# Review of ModularDataClassificationCertificates (pull request #6929 at 508fc0c)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 21 lines changed since `bc026de`. The one finding of the previous review is repaired: row 6 of §3.4 now requires an independent proof that every coefficient is real, and the counterexample `c=1+i`, `M=E=1` is rejected. The merge order with #6418, the fingerprint record and the Lean module docstring are repaired as well. One small correction is carried over (the core designation in the metadata), not blocking; nothing is left for a human to decide.

## C01 — Untouched text: the metadata omits the core designation for this algebra roadmap

`TauCetiRoadmap/ModularDataClassificationCertificates/metadata.toml`, line 1, still contains only `topic = "math.QA"`. The roadmap develops algebraic modular data, fusion rules and their arithmetic classification, so the project's filing rule calls for the line `core = true` after the topic; without it, workers that choose a roadmap for themselves pass this one over. The description says this is tracked as a separate follow-up, which is a fine way to settle it; it does not block this pull request.

## Previous findings

- R01 — repaired: row 6, lines 1437–1439, now reads “A sufficient certificate includes independently proved `∀i,n, Im(c_i(n))=0`, an exact finite prefix, an effective cutoff”; lines 1453–1454 add that the tail bound “does not prove coefficient reality”.
- C01 — repaired: the description now says “Merge order with #6418: this PR lands first; #6418 is then rebased onto the main commit containing it”, and keeps the abstract supplier and the numerical adapter distinct.
- C02 — repaired: `goals/fingerprint-changes/ModularDataClassificationCertificates-review7912509740.toml` marks 21 units `editorial` and §3.3.5 `strengthened`; the blanket record file is gone.
- C03 — not repaired: `metadata.toml` is unchanged (`topic = "math.QA"` only); written again as C01 above.
- N01 — repaired: the module docstring of `Suggested.lean`, lines 21–29, names the §3.4 decorated-data classification and says its actual-function and coefficient-map carriers “are not yet defined here”.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.4 row 6, sufficient certificate (changed) | c=1+i, M=E=1 | error norm 1≤1≤1 holds; Im c=1≠0, so the reality input fails | former counterexample now rejected | R01 of the previous review repaired |
| §3.4 row 6, real-part deduction (added sentence) | c=1/2, M=1, E=1/2; c=0, M=E=0 | first: error 1/2≤1/2≤1, Re c=1/2≥M−E=1/2≥0; second: error 0, Re c=0≥0 | inequality `Re(c)≥M−E≥0` holds, with equality at the boundary | none |
| §3.4 row 6, cancellation control | c=−1/20, M=0, E=1/10 | error 1/20≤1/10 holds; E≤M is 1/10≤0, false | certificate rejects undominated cancellation | none |
| §3.4 row 6, reality without the tail bound | c=−1 real, M=E=0 | Im c=0; error 1≤0 false; Re c=−1<0 | reality alone does not give nonnegativity; both inputs needed | none |
| §3.4 row 6 against CertifiedModularFunctionComputation §4.7 | the supplier's target `∀i,n, Im(c_i(n))=0 ∧ 0≤Re(c_i(n))` | supplier: reality proved independently, then `|c−M|≤E`, `E≤M`; consumer row 6 now lists the same three inputs | the two agree | none |
| `Suggested.lean` module docstring (changed) | nine sorried theorems at the head | nine `sorry` warnings, no error, exit 0; 9 added comment lines, 0 changed declaration lines | docstring only; no statement changed | previous N01 repaired |

The rows of the previous review for the untouched statements stand as in the previous review, of `bc026de`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.4 row 6 | CertifiedModularFunctionComputation §4.7 | yes, at this pull request's head | yes | §4.7 requires independently proved reality, the exact prefix, and `|c−M|≤E≤M` with real-part contraction; row 6 now lists each |
| 3.4 | ModularRepresentationCertificates §4.3 | yes, on main | yes | §4.3 states the relative assembly with entry soundness, catalogue no-loss, two-sided `AllowedInput` transport, Target transport and fixed-entry classification; the decorated raw-data application in 3.4 uses its forward and reverse directions with those inputs; citation untouched by the change |
| 3.4 | VectorValuedModularFunctions §§2.1–2.2, 4.1–4.2 | yes, on main | yes | §2.1 fixes the cusp expansion with exponents `0 ≤ Re(r_j) < 1` and §2.2 the finite augmented key; §§4.1–4.2 give the scalar Sturm comparison under independently proved kernel containment and all-cusp pole clearing, the hypotheses 3.4 retains; citation untouched by the change |
| 3.4 | PrincipalPartsOfVectorValuedModularForms §§1.1, 2.1, 4.1–4.3 | yes, on main | yes | §1.1 defines the principal-part map `P_λ` and its finite cutoffs, §2.1 the finite kernel and cokernel, §4.1 the bounded image and kernel coordinates, §4.2 the qualified finite-equality branches, §4.3 the providers; §§2.1d and 4.2a, named in the prose of 3.4, also exist; citation untouched by the change |

- Previous findings: five accounted for (four repaired, one carried as C01).
- Changed passages: two in the README (row 6 statement, owner and acceptance paragraphs) and one in `Suggested.lean` (module docstring); no heading, layer, source locator or Lean declaration added or removed.
- Cross-roadmap citations resolved: one (CertifiedModularFunctionComputation §4.7, lines 1526–1545 and 1579–1583 of its README at this head).
- Fingerprint record: the README's difference from `main` is confined to the overview (line 18), §3.3.5, the added §§3.3.6–3.4.3 and the ownership section, so the 21 units recorded `editorial` have unchanged statements; §3.3.5 has changed statements and is recorded `strengthened`. The repository's check reads 23 transitions, 22 editorial and 1 strengthened, 0 unclassified, 0 record problems.
- Automatic checks rerun: `depcheck: 68 roadmaps, 246 edges, 0 problem(s)`; `sections: 0 finding(s) against df213dda2089 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; direct elaboration of `Suggested.lean` succeeds with nine `sorry` warnings only.
- Outside the folder: nothing beyond the pull request's own CertifiedModularFunctionComputation folder and its two fingerprint-record files.
- Pull request text: title and description read against this head; the repair paragraph (row 6 reality, docstring, 22 editorial and 1 strengthened transitions, metadata unchanged) matches the files. No sentence contradicted.
- Filed text: none found.

Overlap check: read ModularRepresentationCertificates, PrincipalPartsOfVectorValuedModularForms and CertifiedModularFunctionComputation for the changed row; the real-order deduction and its reality hypothesis belong to CertifiedModularFunctionComputation §4.7 and are cited, not restated; nothing else shared by the change. The conflict with #6418 in §3.3.5 now has a stated order.

Source independence: changed passages only: 3 passages compared with the one text they cite (CertifiedModularFunctionComputation §4.7, a roadmap, not an external source), none shared; no source locator was added. No layer was added, removed or reordered, so the arrangement was not compared again; the previous review's count (BNRW the largest share of the changed body) stands.

Research link: the added sections support the low-rank modular-data classification in Ng–Rowell–Wen (2023 preprint), combining the categorical rank-finiteness context of Bruillard–Ng–Rowell–Wang (2016), S-unit finiteness of Evertse (1984,1995) and principal-part theory of Gannon (2014). This rests on the README and the latter source texts read in the previous review.

Scope: mainstream mathematics — added statements rest on Bruillard–Ng–Rowell–Wang, J. Amer. Math. Soc. 29 (2016), Gannon, Springer (2014), Evertse, Compositio Math. 53 (1984) and 101 (1996) (Numdam scans read). The decorated statement, which the README says no paper states, instantiates ModularRepresentationCertificates §4.3 as the previous review asked.

## Not verifiable

- Ng–Rowell–Wen arXiv:2308.09670v2 was not read in the previous review and is not cited by the changed passages; that limit stands.
- Whalen v2 (Definition 1, Appendix A Corollary 2, Appendix B Theorem 8), named in row 6's untouched source paragraph, was not reopened in this re-review; the previous review read it.

Automatic checks set aside as false positives: the six uses of “catalogue” (lines 1394–1675) name the finite mathematical candidate sets and their coverage, not process residue.

## Source issues

- none

## For the human reviewers

- none
