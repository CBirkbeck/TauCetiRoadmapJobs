# Review of DeligneInterpolationCategories (pull request #6419 at 73b309b)

**Verdict:** accepted

**Summary.** Accepted: the one sentence changed since the previous review, in §0.1, now says that each block acts by iterated multiplication followed by transposed iterated multiplication, which is what Deligne (8.3.1) and §2.1 of the roadmap say, and it repairs the one open format note. There are no findings, no small corrections and no format notes. One point for a human is carried from the previous review.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|

§0.1, the only section changed, cites no other roadmap; its two internal references (§2.1 for compatibility with composition, §4.2 for the Bell number) hold at this head.

Dependency check: `depcheck: 45 roadmaps, 152 edges, 0 problem(s)`; no upward or cyclic edge.

Overlap check: read DeligneAbelianEnvelopesAndTensorIdeals, TemperleyLieb, TannakianCategories; one object shared, the negligible-kernel quotient of `Rep(S_n)`: owner this roadmap §4.1, consumed by DeligneAbelianEnvelopesAndTensorIdeals §0.3, as in the previous review; the change does not bear on it.

## Previous findings

- N01 — repaired: "Each block acts by iterated multiplication followed by transposed iterated multiplication" (§0.1, line 23), the wording of §2.1 (line 100). The previous report had no finding (R) and no small correction.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 a block with a lower and b upper vertices acts as `X^a → X → X^b`, iterated multiplication then its transpose (Deligne (8.3.1)) | `A = k×k`; (a,b) = (2,1), (1,2), (0,1), (1,0), (1,1) | (2,1): `eᵢ⊗eⱼ ↦ δᵢⱼeᵢ` = μ; (1,2): `eᵢ ↦ eᵢ⊗eᵢ` = μᵗ; (0,1): empty product, `1 ↦ e₁+e₂` = η; (1,0): `eᵢ ↦ 1` = ε; (1,1): identity | true; agrees with the source and with §2.1 | none |
| 0.1 partition basis of `Hom(𝟙, X^n)` (cited by the changed sentence) | n = 0, 1, 2, 3 | 1, 1, 2, 5 = B_n; each basis vector is a tensor product over blocks of the (0,b) maps above | true | none |

The rows for the untouched statements stand as in the previous review, of `5b32189`.

- Source locators checked against the text: 1, Deligne 2007 equation (8.3.1) with the sentence after it (Deligne2007 line 1525–1532: the morphism of a partition is the tensor product over its parts of an iterated product followed by the transpose of an iterated product). It supports the changed sentence. Of the seeded sample only §0.1 falls in the change.
- Library declarations opened: none needed; the change touches no Lean statement and no library name.
- Cross-roadmap citations resolved: 0 in the changed passage.
- Automatic checks: all passed on this head; dependency check clean; nothing changed outside the folder.
- Elaboration: `Suggested.lean` (unchanged since `5b32189`) elaborates with five `sorry` warnings and no other message.
- Pull request text: title and description agree with this head; the last prose paragraph describes exactly this change (§0.1 wording, section ids, Needs lines and `Suggested.lean` unchanged), and no sentence is contradicted.

Source independence: changed passages only; 1 passage compared with 1 source (Deligne 2007 at (8.3.1); the source is in French), none shared beyond the standard phrase "iterated multiplication" and its transpose, which the mathematics forces; largest share EGNO, 24 of about 50 locators; the diff adds, removes and reorders no layer, so the contents comparison stands: independent. Deligne 2002 was not read.

Research link: The four categories are those of Deligne–Milne 1982 and Deligne 2007; Layer 3 states results of Comes–Ostrik 2011 and Comes–Wilson 2012, Layer 4 the specializations to supergroups, and §4.2 the failure of the growth condition of Deligne 2002. Rests on the README's references and on EGNO §9.12, Comes–Ostrik, Comes–Wilson and Deligne 2007 as read.

Scope: mainstream mathematics — EGNO, Tensor Categories (AMS, 2015; Crossref); Comes–Ostrik, Advances in Math. 226 (2011) (arXiv record); Comes–Wilson, Representation Theory 16 (2012) (Crossref); Deligne, Moscow Math. J. 2 (2002) (Crossref); Deligne 2007, TIFR colloquium proceedings (its first page). No source is the pull request author's.

## Not verifiable

- Deligne, Catégories tensorielles (2002), Proposition 0.5 and the proof of 4.5: not opened; untouched by this change.
- The volume and page range of the published proceedings containing Deligne 2007: only the first page of the author's copy was read, which names the colloquium and not the publisher.

## Source issues

- none

## For the human reviewers

- **Licence / authorship.** The pull request's description states the text was written "aided by Muse Spark and Codex" and gives the contributor's e-mail address; the README does not carry that line.
