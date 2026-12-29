# Review of LocalAnabelianGeometryPartIII (pull request #9705 at afb6f2c)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, and this round read the pull request's title and description against the head; every sentence about this roadmap agrees with the README and `Suggested.lean` as they stand, and no change of the folder is left unstated. There are no findings, no small corrections and no format notes. The author-supplied proof routes and the unread [Abrashkin 2003] remain for the human reviewers.

## Previous findings

- none: the previous report, of `afb6f2c`, carried no finding, small correction or format note, and the folder has not changed since.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `bijOn_reindexB2` (README 0.3), which the description cites as the one stated theorem | `p=3`: `(1/3,1)`, `(0,2)`, `(2/9,−1)`; targets `(3,1)`, `(1,3)`, `(3,9)`, `(0,−1)`; `a=0` | Images `(1,3)`, `(0,2)`, `(2,−9)`, all in `A2`; preimages `(3,1)`, `(1/3,1)`; `(3,9)`, `(0,−1)` outside `A2`, no preimage needed; `sExp 0 = 0`. | Inverse `(i,j) ↦ (i/p^s, j/p^s)`, `s=v_p(j)`, is well defined; bijection holds on the instances. | none |
| 4.5 Check, cited by point 1 of the description | `K=K'`, `ι` = conjugation by `g ∈ Γ_K` | `μ=g̃`: `μ^*=ι`, `μ(K_c)=K_c`, `μ(R_c(K))=R_c(K)`; a second `μ₂` gives `μ₂⁻¹μ` with trivial `Co`, so equal by 4.1. | Unique `μ` is the extension of `g`, as stated. | none |

Rows for untouched statements stand as in the previous review, of `afb6f2c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| — | — | — | — | No section changed; the citation rows of the previous review stand. |

- The pull request's text, read sentence by sentence against the head: the layer list and its locators (Props. 1.1–1.4, 2.1–2.5, N1–N3 and 4.1–4.9, 5.1–5.5, Theorems 2–6) match the README's sections and References; the five Lean names and the "sanity check, headlines not stated" description match the module docstring; the supplier list for this roadmap (LocalAnabelianGeometryPartII §§0.3, 1.1, 1.3, 6.5, 7.1–7.3; FieldOfNorms §§1.1, 1.4, 2.2, 3.3; PerfectoidSpaces §§P1.15–P1.19) matches the supplier contracts; the out-of-scope sentence matches Scope and ownership; points 1 and 3–7 match §§4.5, 8.2, 9.3, 9.2, 7.2 and 8.1 (seven steps counted in 4.5; the restriction to `cl(𝒦)` in 9.2; the valuation-ring restriction and the converse of (b) in 7.2; the comparison target in 8.1).
- Unstated changes: none. The description says it adds two roadmaps and states the two edits to LocalAnabelianGeometryPartII (its Scope item and its References entry), which is all the diff outside the two new folders holds.
- Supplier citations: 31 `*Needs:*` citations of five roadmaps tallied, all written with the roadmap's full name and a sign; none changed since the previous review.
- Automatic checks: the targeted build and the supplier-gap check passed; the one scanner failure is set aside below. No fingerprint changes in this folder.
- Dependency output: `depcheck: 168 roadmaps, 1148 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration of `TauCetiRoadmap/LocalAnabelianGeometryPartIII/Suggested.lean`: one warning, `declaration uses sorry` at `bijOn_reindexB2`; no error. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII and FieldOfNorms (on main and in their open revision) and HigherLocalClassFieldTheoryKato; nothing shared. Part II owns the one-dimensional theorem and the class-two input, FieldOfNorms the classical field of norms, Kato higher reciprocity; this roadmap owns the two-dimensional reconstruction and the higher field of norms.

Source independence: changed passages only; the folder has no changed passage, so no passage was compared in this round. [Abrashkin 2003] keeps the largest share of the locators (41 of 91 dated Abrashkin citations, as counted before) and remains unread; no layer changed, so the earlier comparison of contents with [Abrashkin 2007, §§4, 7] stands: independent.

Research link: Layers 0–4 are the theorem of Abrashkin (2003) with its input from Abrashkin (2004); Layers 5–9 are the field-of-norms functor and Theorems 2–6 of Abrashkin (2007), continuing Abrashkin (2000) and Mochizuki in dimension one; README Summary and the two papers read.

Scope: mainstream mathematics — headline targets are in V. Abrashkin, J. Algebraic Geom. 16 (2007), 671–730 (publisher DOI record), J. Théor. Nombres Bordeaux 16 (2004), 293–333 (Numdam copy), and Trudy Mat. Inst. Steklova 241 (2003), 8–42 (Math-Net record); none by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Abrashkin 2003]: no legal copy was read in the earlier rounds and none was sought in this one; the description's locators into it (Props. 1.1–1.4, 2.1–2.5, 4.1–4.9, 5.1–5.5, §1.4) were checked against the README's own References entry, not against the text.
- The description's sentences about HigherLocalFieldRamification (its first bullet, points 2, 8 and 9, and the sources it lists as not read) belong to that folder's review and were not checked here.
- The seeded sample of source locators was not reopened: no passage of the folder changed, and the limitations the previous review records for [Abrashkin 2004, §4.2] and [Abrashkin 2007, pp. 702, 708, 718] stand.

Automatic checks set aside as false positives: the scan for TeX syntax outside code spans flags twelve occurrences in §§0.3 and 2.4, all inside code spans that continue over a line break (lines 152–153 and 358–359).

## Source issues

- none

## For the human reviewers

- §4.5's isomorphism form and uniqueness, inverse continuity in §8.2, the converse of Prop. 7.4(b), and uniqueness in §9.3 use author-supplied proof routes for statements from [Abrashkin 2007], rather than proofs located in a source.
- Not tested: [Abrashkin 2003], the most-cited source, remains unavailable for wording and arrangement. The previous comparison of §§5.1–5.5 and §§7.1–7.3 with [Abrashkin 2007, §§4, 7] stands; their order is forced by dependencies.
