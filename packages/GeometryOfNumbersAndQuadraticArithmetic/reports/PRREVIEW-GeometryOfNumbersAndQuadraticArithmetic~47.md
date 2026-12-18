# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #6701 at e1411a3)
**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `11b3c3e` (the *Needs* line of 2.9.3), together with a reading of the pull request's title and description against this head. The change is correct: 2.9.3 now names the signed hermitian carrier and its adjoint, which is all the twist uses, and the description's paragraph on this folder agrees with the folder's change against `main` line for line. Accepted; no finding, no small correction, one format note in untouched text, and one licence question in untouched text is left for the human reviewers.

## N01 — Untouched text: README 2.2.3 and 2.2.4 (lines 344, 354) cite `localize` under 2.2

2.2.5 (line 364) reads "2.2.2 `IntegralQuadraticLattice.localize`"; the *Needs* lines of 2.2.3 and 2.2.4 keep "2.2 `IntegralQuadraticLattice.localize`" and would read 2.2.2.

## Previous findings

The previous report had no finding (R); its other remarks, at this head:

- C01 — repaired: the description now reads "GeometryOfNumbersAndQuadraticArithmetic (no new section)", names the Arf citation repair, five *Needs* ids and the 2.9.1–2.9.3 repairs; title and totals read 45 sections in eight roadmaps.
- C02 — repaired: line 597 reads "*Needs:* the carrier `SignedHermitianSpace` and `signedHermitianAdjoint` of this section's opening paragraph."
- N01 — not repaired (format only): lines 344 and 354 still read "2.2 `IntegralQuadraticLattice.localize`"; written again as N01 above.

## Verified sound

| statement | instances tried | README value | computed value | result | change |
|---|---|---|---|---|---|
| 2.9.3 twist `h_a(v,w) = h(v,aw)` (its *Needs* changed) | general ε, η; `h(x,y) = x̄y` on ℂ with a = i; a = 1 | perfect ηε-hermitian; adjoint `b ↦ a⁻¹ adjoint(b) a`; a = 1 leaves h unchanged | `h_a(w,v) = ε·conj(h(av,w)) = ε·conj(h(v,ηaw)) = ηε·conj(h_a(v,w))`; `h_a(bv,w) = h(v,b*aw) = h_a(v,a⁻¹b*aw)`; a = i: `adjoint(i) = −i`, `h_a = i x̄y`, sign −1; only carrier and adjoint enter | holds | none |
| 2.9 opening paragraph (cited by the new line) | names the new line cites | defines `SignedHermitianSpace K V ε` and `signedHermitianAdjoint` by `h(av,w) = h(v,a*w)` | both are introduced at line 578, before 2.9.1; no ring R or lattice in either | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `11b3c3e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.9.3 (changed *Needs* line) | no other roadmap | n/a | n/a | the line cites only this section's opening paragraph |
| 2.9 (items 2.9.4, 2.9.6; untouched lines of the section the change edits) | QuadraticFormInvariants Layers 4 and 9 | yes, on `main` ("Layer 4: the Witt ring and the fundamental ideal", "Layer 9: transfer and the relative Stiefel-Whitney formula") | yes | as in the previous review; headings re-read on `main` this round |

- The pull request's text against the head: title and first paragraph (45 sections = 22 + 14 + 2 + 2 + 2 + 1 + 1 + 1, eight roadmaps); 15 files changed and five `Suggested.lean` files changed or new, both as the diff against `main` shows; the paragraph on this folder checked clause by clause against the folder's 15 changed lines: the Arf gap tokens and contract become citations of GeometricTopology Layer 4.3.1 (lines 61, 2597, 2616, 2618, 3009, 3141, 3176); five *Needs* lines sharpened (2.2.1, 2.2.2, 2.7.1, 2.7.2, 3.2.1); 2.9.1 cites `Algebra.norm`, 2.9.2 the carrier, 2.9.3 the carrier with its adjoint. No heading and no Lean declaration added or removed, as "(no new section)" says.
- Source locators checked against the text: 0 new (the changed line carries none; 2.9.3's source line is untouched).
- Library declarations opened at the pin: 0 new (the changed line names none).
- Cross-roadmap citations resolved: 2 (table above). No `gap:` token and no "must provide" in the README.
- Seeded sample: none of the fifteen sampled targets contains the changed line (2.9 is not among them this round); they lie in untouched text.
- Record kept: 0 headings removed or added against the merge base; `Suggested.lean` unchanged.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and no error. Automatic checks: all passed; the one note is a bare `import Mathlib` (form). Dependency check: `depcheck: 42 roadmaps, 146 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Changes outside the pull request's own folders: none. Open pull requests: none drops an id this README cites; #3027 conflicts in this README because it carries the hermitian sections, as the description says.

Overlap check: read HermitianFormsAndLattices, HermitianKTheoryOfPoincareCategories and GeneralAlgebraicKTheory; nothing shared in the change (one *Needs* line pointing inside §2.9).

Source independence: changed passages only. The one changed line is a *Needs* line naming two carriers of this README; 1 passage compared with 1 source (Kurinczuk–Skodlerack–Stevens §3.3), none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 ends in Oppenheim-type theorems (Margulis; Dani–Margulis) and Duke's equidistribution theorem (Duke 1988), Layer 3 in mass formulas (Gan–Hanke–Yu 2001), and Layer 6 in Schlichting's hermitian K-theory of exact categories (2010). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only), so the check passes without more; headline sources as the README's references give them, venues not re-verified this round: Duke, Invent. Math. 92 (1988); Gan–Hanke–Yu, Duke Math. J. 107 (2001).

## Not verifiable

- Nothing in the changed text. The description's statements about what #3027 keeps were read against the overlap of the two heads only (they conflict in this README), not against #3027's text.

## Source issues

- none

## For the human reviewers

- Licence: README line 1888 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's; the reference entry at line 3199 links *Hermitian K-theory of exact categories* to the same host.
