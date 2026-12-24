# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 135 lines changed since `279a23c`: all of them arrived by merging `main` (generated `STATUS.md` and `PROGRESS.md`, the `core = true` key, and 15 README lines that drop the `gap:finite-quadratic-arf` token and sharpen eight *Needs:* lines), and the folder at this head differs from `main` only by the pull request's own 12 README lines, which narrow citations of EnhancedDerivedSheaves E5:spectra-comparison to its sections .1 and .2. Those citations and the ones the merged lines carry were resolved again at this head; the build, the dependency check and the section check are clean. There are no findings and no small corrections; the previous small correction is repaired by `main`'s text, one format note remains, not blocking, and one licence fact is left for the human reviewers.

## N01 — The *Needs:* line of **Spectra and stable equivalences** in §6.1a (line 1923) still cites the whole layer E5:spectra-comparison

Its paragraph names only E5:spectra-comparison.1's Eilenberg–Mac Lane objects, so the line could read "E5:spectra-comparison.1". The *Needs:* of **C₂ actions** (line 1934) names one object of each section and would be clearer as ".2 / `symmetricSpectra_equiv_spectra` and .1 / `eilenbergMacLane`", though the layer citation reaches both.

## Previous findings

- The previous review (of this pull request at `279a23c`) had no finding (no R item).
- Its C01 (the inherited `gap:finite-quadratic-arf` at four places): repaired by the text merged from `main`; lines 64, 2597, 2616, 2618, 3141 and 3176 now read "GeometricTopology Layer 4.3.1 … states what is consumed here" and name the paragraph **Finite quadratic Arf algebra**; no `gap:` token or "must provide" remains in the README.
- Its N01 (two *Needs:* lines citing the whole layer): not changed; lines 1923 and 1934; N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.9.1 norm group of a quadratic extension, odd residue characteristic (*Needs:* changed to Mathlib `Algebra.norm`) | ℚ₃(√3)/ℚ₃: −3, 3; ℚ₃(i)/ℚ₃: 3, 9 | −3 = N(√3) = −(√3)², a norm; 3: a²−3b²=3 forces −b²≡1 mod 3, impossible, and −3 is no square in F; a²+b² has even valuation, 9 = N(3) | statement holds; it needs no hermitian lattice carrier, as the new line says | none |
| 2.9.2 determinant class of an ε-hermitian space (*Needs:* changed) | hyperbolic plane, Gram [[0,1],[ε,0]]; basis change B | det = −ε; det(BᴴGB) = N(det B)·det G by `Matrix.det_mul`, `Matrix.det_conjTranspose` | agrees with "class −ε" and the cited Mathlib lemmas | none |
| §6.8 zero counts `Q^(2m−1) ± (Q−1)Q^(m−1)` against Cameron Theorem 6.13 and Table 6.1, and GeometricTopology §4.3.1 at Q=2 | hyperbolic (r=m, ε=−1); elliptic (r=m−1, ε=1); Q=2, m=1, 2 | (q^m−1)(q^(m−1)+1)+1 = q^(2m−1)+(q−1)q^(m−1); (q^(m−1)−1)(q^m+1)+1 = q^(2m−1)−(q−1)q^(m−1); xy: 3 = 2+1; x²+xy+y²: 1 = 2−1; xy+zw: 9+1 = 10 = 8+2 | README, source and supplier agree | none |
| 2.2.2 localisation, cited by the changed *Needs:* of 2.2.5 | ℤ_(2): 1/3, 1/2 | 3·(1/3) ∈ ℤ with 3 ∉ (2): in; s/2 ∈ ℤ needs s even: out | Check true; 2.2.2 is the item that defines `localize` | none |
| §6.1a derived two-adic completion, citation E5:spectra-comparison.2 (the pull request's own line) | Hℤ; H(ℤ/3) | lim ℤ/2^a = ℤ₂, lim¹ = 0; 2^a invertible on ℤ/3, cofibres 0, completion 0 | .2's statement unchanged since `279a23c` | none |

The rows of the previous review for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1.6 (statement and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_equiv_spectra` | yes, heading at README line 1947 | yes | statement unchanged since `279a23c` |
| §6.1a two-adic completion (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | yes | yes | as above |
| §6.1a Spectra paragraph (text) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes, heading at line 1931 | yes: `eilenbergMacLane`, `eilenbergMacLane_homotopy` | |
| §6.8a perfect derived enhancement (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.1 / `eilenbergMacLane`, `moduleSpectra_equiv_derived` | yes | yes | |
| 6.1.6, §6.1a (*Needs:*) | GeneralizedCohomology G2.8, G3.8–G3.9; BordismFormalGroups F6.5 | yes (headings 2.8, 3.8, 3.9; 6.5) | yes | GeneralizedCohomology gained text since `279a23c`; the three headings and their subjects stand |
| §6.8 Arf paragraph, Integral surgery calculations (*Needs:*), supplier contracts (lines 3141, 3176) | GeometricTopology Layer 4.3.1, **Finite quadratic Arf algebra** | yes, README line 2704 | yes: basis independence, isometry invariance, additivity, plane decomposition, classification by dimension and Arf, zero count `2^(2m−1)+(−1)^Arf·2^(m−1)` for m ≥ 1, Lagrangian criterion | every clause of the contract sentence is stated there |
| §6.8 Integral surgery calculations (*Needs:*) | IntegralLattices milestone 6A | yes | yes | line otherwise unchanged |
| 2.9 (2.9.4, *Needs:*) | QuadraticFormInvariants Layer 4 | yes, `## Layer 4: the Witt ring and the fundamental ideal`, §4A | yes: the Witt ring of a field with 2 invertible as the quotient of the Witt–Grothendieck ring by `ℤ·[ℍ]`, which the orthogonal case of 2.9.4 imports | citation not on a line the pull request changes; text as on `main` |
| 2.9 (2.9.6 `signedHermitianTransfer`, *Needs:*) | QuadraticFormInvariants Layer 9 | yes, `## Layer 9: transfer and the relative Stiefel-Whitney formula`, §9A | yes: the Scharlau transfer along a nonzero functional, rank `[L:K]·dim`, regularity, a hyperbolic plane sent to a hyperbolic form, descent to Witt rings; the hermitian form of these facts is 2.9.6's own target | as above |
| 6.8 (`rationalFormationParity`, source line and *Needs:*) | QuadraticFormInvariants Layer 1 | yes, `## Layer 1: hyperbolic planes and Witt theory` | yes: hyperbolic plane, Witt decomposition of a regular form into hyperbolic planes and an anisotropic part, Witt cancellation and extension, used for the hyperbolic basis of the determinant argument | as above; the determinant-one stabilizer step is the section's own route, not attributed to the supplier |

- Lines changed since `279a23c` in the folder: 135, all identical to `main`'s text (the folder differs from `main` by the pull request's 12 README lines only); 0 headings, layers, items or declarations added, changed or removed; `Suggested.lean` unchanged.
- Source locators checked against the text: 9, all in §6.8 (the one seeded sample target the changed lines touch): ElmanKarpenkoMerkurjev2008 Example 7.6, Proposition 13.2, Corollary 13.3, Lemma 13.4, Example 13.5(2) (lines 2281, 3345–3378); Cameron2000 Theorems 6.7, 6.10(a), 6.13 and Table 6.1 on printed p. 93 (lines 807, 932, 1959, 1862–1879).
- Library declarations opened at the pin: `Algebra.norm` (`Mathlib/RingTheory/Norm/Defs.lean`), `Matrix.det_mul`, `Matrix.det_conjTranspose` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`).
- Cross-roadmap citations resolved at this head: 11 (E5:spectra-comparison.1, .2, E5:presentability.2, G2.8, G3.8–G3.9, F6.5, GeometricTopology §4.3.1, IntegralLattices 6A, QuadraticFormInvariants Layers 1, 4 and 9).
- Elaboration: `lake env lean` on `Suggested.lean`: `sorry` warnings only, no error, no other diagnostic.
- Automatic checks: all passed. Dependency check: `depcheck: 109 roadmaps, 508 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Changes outside the pull request's own folders: none besides its fingerprint-change record.
- The pull request's text agrees with the head for this folder: its change falls under "Citations elsewhere of a single section's title or object name that section"; "EnhancedDerivedSheaves: E5:spectra-comparison → 2" matches the supplier; the shared-folders block lists this folder with #7217, #3027 and #2772 and states the rule; #7217 merges cleanly with this head, and the conflicts of #2772 and #3027 lie in other folders. `metadata.toml` has `core = true`.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory, GeometryOfNumbersAndQuadraticArithmeticPartII as listed closest; the change adds no object, so nothing new is shared. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Filed text: none found.

Source independence: changed passages only; the changed lines alter ids, *Needs:* items and one supplier sentence and add no prose taken from a source, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the contents were not compared.

Research link: Layer 4 states Margulis's theorem on the Oppenheim conjecture via Ratner-type rigidity (Dani–Margulis 1993; Margulis–Tomanov 1994) and Duke's equidistribution (Duke 1988); Layer 6 is Schlichting's hermitian K-theory of exact categories (Schlichting 2010), used by Berrick–Karoubi–Schlichting–Østvær 2015. Rests on the README's Summary and References.

Scope: mainstream mathematics — number theory and K-theory; the change adds no section, target or source. Venues read in cached texts: Gan–Hanke–Yu, Duke Math. J. 107 (2001), its own first page; Ratner, Duke Math. J. 63 (1991), and Schlichting, J. K-Theory 5 (2010), from bibliographies. Duke, Invent. Math. 92 (1988), as the README gives it. No cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the report of them could not be made at this head, so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this folder were not checked.
- Fourteen of the fifteen seeded sample targets have no statement or locator in the changed or affected text and were not read this round; §6.8 was (above).
- Wall §13A, Ranicki 1981 §4.3 and Kervaire–Milnor §§7–8, cited by the changed paragraph of §6.8, were not opened: the change there removes a token and alters no statement.

## Source issues

- none

## For the human reviewers

- Licence: README line 1888 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's.
