# Review of SurfaceGroupCharacterVarieties (pull request #3797 at b4d1e0b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 826 changed lines since `d1266a8`. The previous review's one finding and its four other remarks are all repaired at this head, and the passages changed since were recomputed: the two new statements of the Fricke–Klein presentation in `Suggested.lean` and their polynomial, the new proof of the relation half by algebraic independence, the `GL₂` form, the re-pointed SchurWeyl citations and the Goldman and Landesman–Litt locators; the mathematics holds and the file elaborates. Accepted; no finding, no small correction, one format note, not blocking. Nothing is left for a human to decide.

## N01 — The `*Needs:*` line of §0.5 no longer lists what its opening paragraph cites

The paragraph before item 1 of §0.5 (line 457) cites SchurWeyl §10.9 item 4 and §10.7 for the statement over a `ℚ`-algebra, while the `*Needs:*` line (line 511) and the layer's Dependencies give §10.9 item 3 only. The sentence is commentary and no route uses it; listing "§10.9 item 4 and §10.7 (the remark on `ℚ`-algebras only)" would make the two agree.

## Previous findings

- R01 (the Fricke–Klein presentation statable but absent from `Suggested.lean`, docstring saying it cannot be stated) — repaired. `Suggested.lean` now has `tripleTraceCoords`, `frickeKlein`, `exists_eval_eq_eval_tripleTraceCoords` (generation, on points) and `frickeKlein_dvd_iff` (relations), and the module docstring reads "over a field of characteristic zero the Fricke–Klein presentation of the invariants of triples, read on the points of `SL₂³`". §0.3 names all four and gives the density argument that justifies reading both halves on points.
- C01 (no locator for the presentation) — repaired. §0.3 now reads "over `ℂ`: Goldman2009, §1, and §5.1, the equation after (5.1.3); the passage to every field of characteristic zero, and the `GL₂` form below, rest on the proof sketch"; both places say what is claimed (Goldman2009 lines 207–212 and 2565–2580). The references Horowitz1972 and Magnus1980, which carried no locator, are no longer cited.
- C02 (dimension of the quotient taken from an unowned generic-stabilizer argument) — repaired. The sketch now reads "the six coordinates `x_1, …, x_23` are algebraically independent in it, since … the map `SL₂³ → 𝔸⁶` they define is onto (Goldman2009, Proposition 5.1.1 …)", and the `*Needs:*` line names the Mathlib declarations the route uses; all exist at the pin.
- N01 (the supplier contract narrated the merge) — repaired: the contract opens "Layer 10: §10.6 (…".
- N02 (one of four citations of the same place in LandesmanLitt2024 worded differently) — repaired, the other way round: all four now say "the paragraph after" Definition 1.1.1, which is what the source has there (a paragraph, not a numbered remark; LandesmanLitt2024 lines 47–50).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| `frickeKlein` against §0.3's `P`, `Q` | 300 random triples in `SL₂(𝔽_p)`, `p = 1000003`; integer triple `[[1,1],[0,1]]`, `[[1,0],[1,1]]`, `[[2,1],[1,1]]` | value `0` in 300 of 300; with `x_12`, `x_23` swapped `0` in 0 of 300; integer triple: coordinates `(2,2,3,3,4,4,7)`, value `0` | holds; order of variables pinned | none |
| `frickeKlein_dvd_iff`, forward | sum and product identities of §0.3 | `x_123² − P x_123 + Q = t² − (t + t')t + t t' = 0` | holds | none |
| `frickeKlein_dvd_iff`, converse | height argument; `K` not algebraically closed | six traces independent (Goldman Prop. 5.1.1: onto `ℂ⁶`), so kernel localizes to a prime of `K(x_1,…,x_23)[x_123]`; `SL₂(K)³` dense as `K` infinite | holds | none |
| Irreducibility of the Fricke–Klein polynomial | `(x_1,…,x_23) = (0,0,0,2,2,2)` | `P = 0`, `Q = 16`, `P² − 4Q = −64 < 0`; top-degree part of `P² − 4Q` is `(x_1x_2x_3)²` (degree 6, `Q` has degree 3) | holds | none |
| `exists_eval_eq_eval_tripleTraceCoords` | constant `f`; `f = tr(X_1²)`; SchurWeyl §§10.6, 10.7 at its open head | constant: `P` constant; `tr X² = x_1² − 2`; Sibirskii generators at `m = 3`: `3 + 3 + 3 + 1`, squares reduce on `SL₂`, leaving 7 | holds | none |
| Both new theorems: one-tactic probe | `simp` with the definitions unfolded, `aesop`, `simp_all` | none closes either statement | not padding | none |
| §0.3 `GL₂` form: independence of nine functions | scaling `X_i = √(det X_i) · Y_i`, `Y_i ∈ SL₂` | target `(t_i, d_i, t_ij)` with `d_i ≠ 0` reached from `tr Y_i = t_i/√d_i`, `tr Y_iY_j = t_ij/√(d_id_j)`; 10 generators, dimension `12 − 3 = 9` | holds | none |
| §0.3 `GL₂` form: discriminant not a square | specialization `det = 1` | specializes to `P² − 4Q` above, not a square; a square specializes to a square | holds | none |
| §0.3 sum by polarization | `X = B + C` in `X² = tr X · X − det X` | `BC + CB = tr C·B + tr B·C + (tr BC − tr B tr C)·1`, as SchurWeyl §10.9's first Check | holds | none |
| §0.5 new sentence on `ℚ`-algebras | SchurWeyl §10.9 item 4, §10.7 | item 4: rational polynomial in positive words of length at most `N(n)`; §10.7: `N(2) = 3` | cited correctly | N01 |
| §0.2 commutator traces (sample) | Goldman (2.2.8); Check pair | source: `κ = x² + y² + z² − xyz − 2`; `AB − BA = [[1,0],[0,−1]]`, `κ(2,2,3) = 3 = 2 − (−1)` | holds; locator right | none |
| §0.6 adjoint and squared trace (sample) | `G = [[2,1],[0,3]]`; SchurWeyl §10.11 item 2 | `tr G⁻¹ = 5/6`, `τ = 25/6`, trace on `𝔰𝔩₂` `19/6`; `τ(2G) = 100/24` | holds | none |
| §3.5 locator (sample; wording changed) | LandesmanLitt2024 Definition 1.1.1, Notation 1.10.3 | paragraph after 1.1.1: no natural action on the representation variety; 1.10.3: `PMod` of index `n!` | locators right | none |
| §§0.1, 0.4, 0.5 items, 0.7, 0.8 | unchanged since the previous review | its rows stand (200 random cases each) | holds | none |

- Source locators checked against the text this round: Goldman2009 §1 (the presentation of the character ring of `F₃`), (2.2.8), (5.1.1)–(5.1.3) and the equation after it, Proposition 5.1.1 (Goldman2009 lines 198–212, 486, 2549–2580, 2599–2624); LandesmanLitt2024 Definition 1.1.1 with the paragraph after it, Notation 1.10.3 (lines 45–50, 468–475).
- Seeded sample: §§0.2 and 0.6 lie in the changed text and §3.5's locator sentence was reworded; all three checked as above. The other sampled targets lie in untouched text the change does not affect. No locator of the README is flagged as unverified.
- Library declarations opened at the pins: Mathlib `IsLocalization.height_map_of_disjoint`, `Ideal.eq_span_singleton_of_height_eq_one` (`RingTheory/Ideal/Height.lean`), `MvPolynomial.eval`; Tau Ceti `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two` (`TauCeti/LinearAlgebra/Matrix/Trace/FinTwo.lean`).
- Cross-roadmap citations resolved: SchurWeyl §§10.3–10.11 at its open head `e12bd4d` (§10.6: restriction `K[M_n^g]^(GL_n) → O(SL_n^g)^(SL_n)` surjective, traces of words generate; §10.7: `N(2) = 3`, Sibirskii; §10.9 items 1–5), each saying what Layer 0 cites it for. That head assigns the Fricke presentation of the invariants of triples to Layer 0 here and cites §§4.1, 7.2 only to identify the quotient: no cycle.
- Record: the README at the merge base has 7 layers; the head keeps all with their titles and adds Layer 0; no heading and no Lean declaration of the base is removed. No file outside the folder changed.
- Automatic checks: all passed, rerun on this head. Dependency check: `depcheck: 49 roadmaps, 238 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 31 warnings, all ``declaration uses `sorry` ``, no error; single `import Mathlib` then four `TauCeti.*` modules, no `set_option`. Elaborated types of the 49 declarations compared with the README; none lost a binder (`tripleTraceCoords` keeps `[CommRing R]`, both theorems `[Field K] [CharZero K]`).
- Pull request text: a revision adding Layer 0; 25 declarations added, none removed; SchurWeyl Layer 10 named as the supplier still open; the presentation in characteristic zero is stated in the description; no sentence is contradicted by the head. Downstream use: the Fricke–Klein presentation, 4 clauses: characteristic-zero field → Mathlib `CharZero`; seven traces → `tripleTraceCoords`; generation → `exists_eval_eq_eval_tripleTraceCoords`, by SchurWeyl §§10.6, 10.7; relation ideal principal → `frickeKlein_dvd_iff`, §0.3.

Overlap check: read SchurWeyl (open head; scope and Layer 10) and searched every open roadmap and main for the Fricke–Klein presentation; GeometricTopologyPartII and SchurWeyl name it only as this roadmap's. Invariant theory of matrix tuples for general `n`: owner SchurWeyl Layer 10, cited here. The rank-two presentation of the invariants of triples: owner this roadmap. TanglesLongKnotsAndSatellites, MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry and MordellLawrenceVenkatesh share nothing with the changed passages, as read in the previous review.

Source independence: changed passages only. 6 passages compared with 2 sources (Goldman2009, LandesmanLitt2024), none shared beyond formulas; largest share in Layer 0 Goldman2009, 10 of 21 locators; the diff since the previous review adds, removes or reorders no layer, so the arrangement was not compared again (previous review: independent of Goldman2009 §§2–5).

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889 and Fricke–Klein as surveyed by Goldman 2009 for trace coordinates on Fricke spaces, the rank-two case of Procesi's invariant theory of matrix tuples; §0.7 follows Macasieb–Petersen–van Luijk 2011 on double twist knots. Rests on the README and the sources read.

## Not verifiable

- The attributions "Fricke–Vogt" and "Horowitz" in the overview and §0.5 are names without a reference of their own; the statements they label carry locators into Goldman2009 and Vogt1889, which were checked in the previous review.
- The `GL₂` form of the presentation in §0.3 has no source locator; the README says so, and it was checked by the argument of the proof sketch and, for the product formula, by the previous review's computation.

## Source issues

- **Misprint** in Goldman2009 at §5.7, the displayed identity for `2 t₁₂₃₄` (arXiv v1, p. 77): the source says the eighth term is `t₁₃ t₂ t₂₄`; it should be `t₁₃ t₂₄`; affects nothing.

## For the human reviewers

- none
