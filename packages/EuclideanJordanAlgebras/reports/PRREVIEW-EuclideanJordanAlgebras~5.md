# Review of EuclideanJordanAlgebras (pull request #4629 at 1fc077c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. Accepted, no finding. The change makes three citations of LieHighestWeight Layer 8 point at its new §8.5. At this head that section states everything §6.4 takes from it: the carrier, the product, formal reality, the diagonal frame with its Peirce products, the trace and cubic, the two identities, the Jordan identity and dimension 27. The compact Albert row of §6.4 checks out against the pinned Tau Ceti. There are three small corrections and four format notes, none blocking. Only N01 concerns the changed text. C01–C03 and N02–N04 concern untouched text and belong in a separate pull request. The folder is unchanged since the previous review, so all seven remarks are the same as before. For the human reviewers: Faraut–Korányi remains unread, and there is an ownership note on the compact Albert algebra.

## C01 — Untouched text (README, §1.1, §6.4 and the supplier contracts): the account of Tau Ceti predates the pinned commit

At the pinned Tau Ceti `f98bd9c` an implementer finds more than the README says is there, and one name it gives is missing:

- `peirceLinearEquiv` (From Tau Ceti, line 849) is not declared in `TauCeti/Algebra/Jordan/Peirce.lean`. The decomposition at one idempotent is `TauCeti.Jordan.isInternal_peirceSpaces`, packaged as `peirceGrading`.
- All four Jordan modules are now at the pin. That makes the sentence at line 844 (that `Peirce` and `TraceForm` are particular Tau Ceti commits) out of date.
- `IsCommJordan (CompactAlbertAlgebra R)` is an instance at the pin (`TauCeti/Algebra/AlbertAlgebra/Compact/Jordan.lean`), yet line 872 and §6.4 (line 657) call it a target of LieHighestWeight.
- The first half of §1.1 is proved at the pin. Power-associativity, commuting `L_(xᵐ)`, and an associative span of the powers are `TauCeti.Jordan.npowRec_add`, `commute_mulLeft_npowRec` and `mul_assoc_of_mem_span_range_npowRec` (`TauCeti/Algebra/Jordan/PowerAssoc.lean`).

Smallest repair: replace the missing name; drop the commit sentence; say that the pin proves the Jordan identity; and add an `*In Tau Ceti:*` line to §1.1.

## C02 — Untouched text (`Suggested.lean`, `simple_rank_one`, line 255; README §6.3): rank one already forces `J ≅ ℝ`, so the simplicity hypothesis is not needed

Suppose `rank J = 1`. Then a Jordan frame with one member exists, and that member is `1`, so `1` is primitive. The only idempotents are then `0` and `1`, and the spectral theorem gives `J = ℝ·1`. The statement is true as written, but `hs` hides that rank one is enough. Either drop `hs`, or keep it and say in §6.3 that every EJA of rank one is `ℝ`.

## C03 — Untouched text (README summary, line 15, and §4.3): the cited source does not attribute the theorem to Koecher

Westerbaan–Westerbaan–van de Wetering, Proposition 36 (printed p. 356), states and proves exactly the statement of §4.3, but it gives the result no name. That paper cites Koecher (its reference [21]) only for the Koecher–Vinberg theorem, in its introduction. Either add a locator for the attribution, or say that the name is this roadmap's.

## N01 — In §6.4 (lines 654 and 657), "that layer" now follows "LieHighestWeight §8.5"

"that section" would fit the new antecedent. Optionally, the heading "From LieHighestWeight Layer 8" of the supplier contracts could name §8.5 too, since every item it lists is in that section.

## N02 — Untouched text (README, Scope and ownership, line 800): the roadmap it delimits itself against is not named

"the roadmap on the mathematical foundations of quantum systems (its §1.6, §1.8, §2.1 and §2.3)" is QuantumFoundations. It is on `main` with those four sections, so naming it would let a reader find it.

## N03 — Untouched text (README §1.1, line 145): one Faraut–Korányi citation is still by chapter only

§1.1 cites "Chapter II" with no result number. §5.1 and §5.2 now also give a result number beside their chapter.

## N04 — Untouched text (`Suggested.lean`, docstring of `spectralTrace`, line 123): "`0` when there is none" reads as "no primitive idempotent"

The body returns `0` when no functional with value `1` at every primitive idempotent exists. "and `0` when no such functional exists" would say what the definition does.

## Earlier findings

- The previous review had no findings. The folder is unchanged since the head it read, so none of its remarks is repaired.
- Its N01 ("that layer" after "§8.5", in the changed text) is not repaired: lines 654 and 657 still read "that layer". Repeated as N01.
- Its C01, C02, C03, N02, N03 and N04 lie in untouched text that the change does not affect. They are repeated under the same numbers, for a separate pull request.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (text, line 653, and *Needs:*) | LieHighestWeight §8.5 | yes, at this head (the heading is new; on `main` the same text is unsectioned Layer 8) | yes: carrier, Jordan product, `NonAssocCommRing`/`Module ℝ`, `IsCommJordan`, trace, cubic, cubic identity, trace-form associativity, formal reality, diagonal frame and Peirce products, dimension 27 | #5317 keeps Layer 8 unsectioned; whichever merges second is rebased |
| §6.4 (*Needs:*) | CompactQuantumMetricSpaces §0.2 | yes, `main` | yes: restriction to `selfAdjoint A` and complex-linear extension are inverse bijections of states | item unchanged, on a changed line |
| Summary (line 34) | LieHighestWeight §8.5 | yes, at this head | yes: the compact Albert algebra | — |

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.4 table: compact Albert algebra, rank 3, `d = 8`, dimension 27 | dimension formula; `Tr L_c` at a diagonal idempotent | `3 + 8·3 = 27` = Tau Ceti `finrank_eq_twentySeven`; `Tr L_c = 9·T(c) = 9` (`trace_mulLeft`) = `27/3` of §6.2 item 4 | holds | none |
| §6.4: `tr`, `det` equal coordinate trace and cubic | `diag(1,2,3)`; diagonal `(3,1,1)` with `x₁ = 1`; `e` | eigenvalues 1, 2, 3 give tr 6, det 6, `tr x² = 14`; block `[[3,0,1],[0,1,0],[1,0,1]]` has eigenvalues `1, 2±√2`, product 2 = `3·1·1 − N(1)`, sum 5; at `e`, `(λ−1)³ = λ³−3λ²+3λ−1` | holds | none |
| §6.4 Check: split Albert algebra not formally real | isotropic Zorn entry; compact carrier | split: `Σaᵢ² + 2ΣN(xᵢ) = 0` with `A ≠ 0`; compact: `trace(A∘A) > 0` for `A ≠ 0` (`trace_mul_self_pos`) | holds | none |
| Changed citation (lines 34, 653, 667) | this head; `main`; #5317 head | §8.5 heading at this head; `main` and #5317 have Layer 8 without sections; LieHighestWeight cites nothing of this roadmap | resolves at this head | N01 |
| Spectral theorem (`spectralResolution`, `card_frame`, `spectralFrame`) | zero algebra; `ℝ²`, `x = (3,3)` | `n = 0`, empty sum `0 = 1`, rank 0; `n = 1`, `p = (1,1)`, coefficient 3; size-2 frame with coefficients `(3,3)` | holds | none |
| Squares form a self-dual cone | `Herm₂(ℝ)` | squares are the PSD matrices; `tr(AB) ≥ 0` for every PSD `B = vvᵀ` gives `vᵀAv ≥ 0` | holds | none |
| Koecher (§4.3) | `x ↦ (2x₁,x₂)` on `ℝ²`; WWvdW Prop. 36 | `f(e) = (2,1)`; `f((1,0)²) = (2,0) ≠ (4,0) = f(1,0)²`; Prop. 36 p. 356 gives unital order iso ⇒ Jordan iso | holds | C03 |
| Koecher–Vinberg | orthant `ℝ²≥0`, `e = (2,1)` | product `(x₁y₁/2, x₂y₂)`; unit `(2,1)`; squares `(x₁²/2, x₂²)` fill the orthant | holds | none |
| Simple algebras: dimension `r + d·r(r−1)/2`, ranks 1 and 2 | `Herm_r(ℍ)`; `Spin_n`; rank 1 without simplicity | `r + 2r(r−1) = r(2r−1)`; `2 + (n−1) = n+1`; rank 1 gives frame `{1}`, `J = ℝe` | holds; `hs` unused | C02 |
| Sequential product: `a & b = b & a` ⇔ operator commute; §7.2 item 1 | `p = diag(1,0)`, `q = ½[[1,1],[1,1]]` | `pqp = diag(½,0)`, `qpq = q/2`; `[L_p,L_q]p = ⅛[[0,−1],[−1,0]] = −¼(1−0)²·q₁₂` | both sides fail; formula holds | none |

- Source locators checked against the text: 1, reread at the previous head and unchanged (Westerbaan–Westerbaan–van de Wetering, Proposition 36, p. 356, WWvdW2019 line 476, for C03). The changed passages cite no source.
- Library declarations opened at the pins:
  - Mathlib (5): the `MatrixOrder` scope (`Analysis/Matrix/Order.lean`); `Matrix.IsHermitian.eigenvalues` and `spectral_theorem` (`Analysis/Matrix/Spectrum.lean`); `Matrix.PosSemidef`; `IsStarProjection`.
  - Tau Ceti `CompactAlbertAlgebra` with its instances: `finrank_eq_twentySeven`, `trace`, `trace_mul_assoc`, `trace_mul_self_pos`, `IsFormallyReal`, `diagIdempotent`, `trace_mulLeft`; `det` and `isCubicMinimalPolynomial`; the `IsCommJordan` instance.
  - The Jordan contract names: all found except `peirceLinearEquiv`. `PowerAssoc` was also opened.
- Cross-roadmap citations resolved: LieHighestWeight §8.5 (this head), CompactQuantumMetricSpaces §0.2 (`main`), and QuantumFoundations §§1.6, 1.8, 2.1, 2.3 (`main`).
- Dependency check: `depcheck: 31 roadmaps, 131 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Automatic checks: all pass at this head.
- Elaboration: `Suggested.lean` gives 30 warnings, all `declaration uses 'sorry'`. The file is unchanged by this pull request. The 15 declarations whose elaborated type omits some section instances are all definitions or a structure that bind their own instances; no theorem lost one.
- Trial merges: this head merges cleanly into current `main`, which has not changed this folder or LieHighestWeight since `66d1f26`. #5417 merges cleanly with this head.
- Downstream-use check: not run, since this is a review of a change.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones, ZonalPolynomialsOfMatrixArgument, RieszDistributionsAndFractionalIntegralsOnMatrixCones, HypergeometricFunctionsOfMatrixArgument (open) and QuantumFoundations (`main`); the third list is empty. The four open roadmaps leave the Jordan structure theory (spectral theorem, frames, Peirce decomposition, cone of squares, Koecher–Vinberg) to this roadmap, its owner. QuantumFoundations owns the JB-algebra forms of the fundamental formula, inverses and `P(x)C ⊆ C`, and this roadmap the forms without a norm, as its scope says. The change moves no object.

Source independence: changed passages only, 3 changed lines compared with 0 sources; they re-point a supplier citation and carry no source wording. Largest share: Faraut–Korányi, 25 of 32 locators. Contents were not compared, because no layer was added, removed or reordered.

Research link: The README's sources tie the roadmap to research. The sequential-product layer is van de Wetering (2020), Proposition 3.9 and Theorem 4.2, in finite dimension. Koecher's theorem of §4.3 is Westerbaan–Westerbaan–van de Wetering (2019), Proposition 36 (read). The faces of §3.5 are those Lourenço (2021) uses for error bounds on symmetric cones.

## Not verifiable

- Faraut–Korányi, *Analysis on Symmetric Cones*: not read; no legal copy is on record for it (a book of Oxford University Press). Its 25 locators lie in untouched text, and none is in the changed passages.
- Foulis–Bennett and Gudder–Greechie (§7.1): paywalled; untouched text.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi carries 25 of the 32 locators, and no legal copy was found. This review compared only the changed passages, which cite no source.
- **Ownership.** LieHighestWeight §8.5 plans the Albert-specific spectral decomposition, trace-one primitives and three-element frames. §6.4 here (lines 660–664) derives them as instances of Layers 1–2 and leaves those targets to LieHighestWeight.
