# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #6701 at 11b3c3e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `ecfde0d`. Checked: the previous review's remarks, each of the fifteen changed lines (the removal of the `gap:finite-quadratic-arf` tokens in favour of GeometricTopology Layer 4.3.1, and nine sharpened *Needs* lines), the two source locators of 2.9.1 and 2.9.2, the supplier citation, the dependency check and the elaboration. The previous finding is repaired: the twenty hermitian sections and the two Lean declarations that duplicated HermitianFormsAndLattices are no longer in this folder, which is now `main`'s text with citation repairs only. Accepted; two small corrections and one format note, none blocking, and one licence question in untouched text is left for the human reviewers.

## C01 — The description still announces twenty new sections in this folder

A reader of the description expects a new Layer 2a and new Lean targets here and finds none. The description says "**GeometryOfNumbersAndQuadraticArithmetic (20).** Hermitian lattices and spaces: gluing lattices from local data, Shimura's special genera, … Landherr's theorem (a new Layer 2a, also stated in `Suggested.lean`)". At this head the folder has no Layer 2a, none of 2.2.6, 2.4.7, 2.4.8, 2.5.7, 2.7.4–2.7.7, 2.9.3a, 2.12.1–2.12.4, 3.2.8, 3.2.9, and `Suggested.lean` is `main`'s file unchanged: the folder's whole change is fifteen lines of `README.md`, with no heading and no declaration added or removed. The title's and the first paragraph's "69 sections in nine roadmaps", the "gains the 69 sections" of the checks paragraph, and the sentence "where 2.2.6 cites it, O'Meara 1963 and Kirschmer 2016 are cited for the same theorem" count or name those sections too.

Text that would be right for this folder: "GeometryOfNumbersAndQuadraticArithmetic (no new section): the `gap:finite-quadratic-arf` tokens become citations of GeometricTopology Layer 4.3.1 (finite quadratic Arf algebra), nine *Needs* lines name the item they use (2.2.1, 2.2.2, 2.7.1, 2.7.2, 3.2.1), and 2.9.1 and 2.9.2 no longer list the integral hermitian lattice carrier among their needs. The hermitian sections stay in #3027, with the HermitianFormsAndLattices change that makes its sections corollaries of them." The totals then drop by twenty sections, and the sentence about 2.2.6 goes.

## C02 — 2.9.3 still lists the integral hermitian lattice carrier among its needs

The change removes "2.7 `IntegralHermitianLattice.ofCarrier`" from the *Needs* lines of 2.9.1 and 2.9.2, which use no lattice, but in 2.9.3 (line 597) it only sharpens the same entry to "2.7.1 `IntegralHermitianLattice.ofCarrier`". The twist `h_a(v,w) = h(v,aw)` of 2.9.3 is built from a perfect ε-hermitian pairing on a finite-dimensional space over a field with involution and an invertible endomorphism with `adjoint(a) = ηa`: it uses the carrier `SignedHermitianSpace` and the adjoint of §2.9, and no ring R, no lattice. As written, an implementer of 2.9.3 waits for 2.7.1 for nothing. The line would read as 2.9.2's now does: "*Needs:* the carrier `SignedHermitianSpace` and `signedHermitianAdjoint` of §2.9."

## N01 — Untouched text: README 2.2.3 and 2.2.4 (lines 344, 354) cite `localize` under 2.2

The change sharpens 2.2.5's entry to "2.2.2 `IntegralQuadraticLattice.localize`"; the *Needs* lines of 2.2.3 and 2.2.4 keep the older "2.2 `IntegralQuadraticLattice.localize`" and would read 2.2.2.

## Verified sound

Earlier remarks, at this head:
- R01 (the hermitian sections duplicate HermitianFormsAndLattices on `main`): repaired by its option (b). The README has no "Landherr", no Layer 2a, none of the nineteen listed sections; §2.9 has `main`'s heading "Signed hermitian forms over a local field of odd residue characteristic" and 2.9.2 has `main`'s statement; `Suggested.lean` is identical to the merge base (section `Landherr` gone); the Scope and ownership claims went with them. No README of the pull request's other folders cites one of the removed ids of this roadmap.
- C01 (three adders of ReductiveGroups 9D.10): no longer concerns this folder; the README cites no 9D.10 (its ReductiveGroups citations are §§9B, 9B.6, 9B.7 and Layer 9, all on `main`).
- C02 (description leaves out part of the change): superseded by C01 above; the description now overstates the change.
- N01 ("of one dimension"): the sentence is gone with Layer 2a. N02 (`localize` under 2.2): the two added lines are gone; 2.2.5 reads 2.2.2; the untouched ones are N01 above.

| statement | instances tried | README value | computed value | result | change |
|---|---|---|---|---|---|
| 2.9.1 norm group (its *Needs* changed; in sampled §2.9) | unramified `ℚ₃(i)/ℚ₃`, x = 3; ramified `ℚ₃(√3)/ℚ₃`, x = −3; KSS Lemma 3.1 | 3 not a norm; −3 a norm; even-valuation elements in the unramified case | −3 is not a square in `ℚ₃(i)` (it would ramify); `N(√3) = −3`, `−(−3) = (√3)²`; (3.2) and (iii), printed p.10 | holds | none |
| 2.9.2 determinant class (its *Needs* changed) | basis change B; trivial extension; hyperbolic plane, Gram `[[0,1],[ε,0]]` | changes by `N(det B)`; squares; −ε | `det(Bᴴ J B) = conj(det B)·det J·det B` by `Matrix.det_conjTranspose`, `Matrix.det_mul`; `(det B)²`; `0·0 − 1·ε = −ε` | holds | none |
| 2.9.3 twist (its *Needs* changed) | `h(x,y) = x̄y` on ℂ, a = i | perfect ηε-hermitian, η = −1 | `adjoint(i) = −i`; `h_a(x,y) = i x̄y`, `conj(h_a(y,x)) = −i x̄y = −h_a(x,y)`; no lattice enters | holds | C02 |
| §6.8 `wallFormGroupArf`, Arf classification over 𝔽₂ (citation changed) | `xy` and `x²+xy+y²` on `𝔽₂²`; m = 1 zero count | Arf 0, 1; `2^(2m−1) + (−1)^Arf·2^(m−1)` | `0·0 = 0`, `1·1 = 1`; zeros 3 = 2 + 1 and 1 = 2 − 1 | holds | none |
| 2.2.3–2.2.5, 2.7.2, 2.7.3, 3.2.2 (*Needs* ids sharpened) | each named declaration against the item of that id | 2.2.1 `ofCarrier`, 2.2.2 `localize`, 2.7.1, 2.7.2 `dual`, 3.2.1 `normalizedHermitianCount` | defined at "(2.2.1)", "(2.2.2)", "(2.7.1)", "(2.7.2)", "(3.2.1)" of lines 316, 329, 510, 521, 730 | holds | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| overview; §6.8 (two paragraphs and the *Needs* of the integral surgery calculations); Scope and ownership; supplier contract and its table row | GeometricTopology Layer 4.3.1, **Finite quadratic Arf algebra** | yes, on `main` (README of GeometricTopology, 4.3.1 "Quadratic refinements and proper links") | yes | Arf invariant on a symplectic basis with basis independence, isometry invariance, additivity; hyperbolic/anisotropic planes; classification by dimension and Arf; zero count `2^(2m−1)+(−1)^Arf·2^(m−1)` for m ≥ 1; Arf 0 iff a half-dimensional q-zero subspace. The contract sentence here matches clause for clause |
| 2.9 (item 2.9.4, *Needs*; untouched line of a section the change edits) | QuadraticFormInvariants Layer 4 | yes, on `main` (README of QuadraticFormInvariants, "Layer 4: the Witt ring and the fundamental ideal", 4A) | yes | 2.9.4's orthogonal case (trivial extension, ε = 1) imports the Witt ring `W(K)` of a field with 2 invertible: quotient by the hyperbolic ideal, classes represented by anisotropic parts. Odd residue characteristic covers the supplier's hypothesis |
| 2.9 (item 2.9.6 `signedHermitianTransfer`, *Needs*; untouched line of a section the change edits) | QuadraticFormInvariants Layer 9 | yes, on `main` (README of QuadraticFormInvariants, "Layer 9: transfer and the relative Stiefel-Whitney formula", 9A) | yes | 9A states the Scharlau transfer along a nonzero functional for a finite extension: rank `[L:K]·dim`, regularity, additivity, hyperbolic plane to hyperbolic form, descent to Witt rings. That is the trivial-involution case of 2.9.6, whose hermitian case is this roadmap's own |
| 6.8 (`rationalFormationParity`, source line and *Needs*; untouched lines of a section the change edits) | QuadraticFormInvariants Layer 1 | yes, on `main` (README of QuadraticFormInvariants, "Layer 1: hyperbolic planes and Witt theory") | yes | Layer 1 states the hyperbolic plane, the splitting of a hyperbolic plane off a regular isotropic form and Witt decomposition, over a field with 2 invertible; the use is over ℚ, for the hyperbolic basis in the determinant argument |

- Source locators checked against the text: 2 (Kurinczuk–Skodlerack–Stevens Lemma 3.1 with (3.2) and (i)–(iii), `KurinczukSkodlerackStevens2020` line 457; §3.2, the determinant class in `F^×/N_F`, lines 538–551).
- Library declarations opened at the pin: `Matrix.det_mul` and `Matrix.det_conjTranspose` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`), `Algebra.norm` (`Mathlib/RingTheory/Norm/Defs.lean`).
- Cross-roadmap citations resolved: 4 (table above). No `gap:` token and no "must provide" remains in the README.
- Seeded sample: of the fifteen targets, 2.9 and 3.2 contain changed lines (rows above; 3.2.2's change is the id of its first need). The other thirteen (1.1, 2.6, 2.10, 3.1, 3.3, 4.3, 4.5, 4.7, 5.1, 6.1a, 6.5, 6.8a, 6.9) lie in untouched text the change does not affect.
- Record kept: 0 headings removed or added against the merge base; every layer and item keeps its id and subject; `Suggested.lean` unchanged.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and no error. Automatic checks: all passed; the one note is a bare `import Mathlib` (form). Dependency check: `depcheck: 41 roadmaps, 151 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Open pull requests touching this folder: a trial merge of this head with `main` is clean. #3027 conflicts here because it carries the hermitian sections this head no longer has; it is rebased on this one (the description says so in general terms). None drops an id this README cites.

Overlap check: read HermitianFormsAndLattices, HermitianKTheoryOfPoincareCategories and GeneralAlgebraicKTheory; nothing shared in the change (the objects formerly shared with HermitianFormsAndLattices are no longer added here; the finite quadratic Arf algebra over `𝔽₂` is owned by GeometricTopology Layer 4.3.1 and cited).

Source independence: changed passages only. The fifteen changed lines are *Needs* lines, citations and one contract sentence; 3 passages compared with 1 source (Kurinczuk–Skodlerack–Stevens, at 2.9.1, 2.9.2, 2.9.3), none shared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 ends in Oppenheim-type theorems (Margulis; Dani–Margulis) and Duke's equidistribution theorem (Duke 1988), Layer 3 in mass formulas (Gan–Hanke–Yu 2001), and Layer 6 in Schlichting's hermitian K-theory of exact categories (2010). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source (citation repairs only), so the check passes without more; headline sources as the README's references give them, venues not re-verified this round: Duke, Invent. Math. 92 (1988); Gan–Hanke–Yu, Duke Math. J. 107 (2001).

## Not verifiable

- Nothing in the changed text. The thirteen sampled targets in untouched text were not re-read this round.

## Source issues

- none

## For the human reviewers

- Licence: README line 1888 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's; the reference entry at line 3199 links *Hermitian K-theory of exact categories* to the same host.
