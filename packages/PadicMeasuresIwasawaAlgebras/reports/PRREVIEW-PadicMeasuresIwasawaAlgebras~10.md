# Review of PadicMeasuresIwasawaAlgebras (pull request #5059 at 6e2ba98)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 30 changed lines since `b1afaa5`. I checked the new §5.3 (finite free coefficient extension of inverse limits) and the new consumer line clause by clause, recomputed both Checks, resolved the consumer's citations, searched the pinned Mathlib and Tau Ceti, ran the dependency check (no problem) and elaborated `Suggested.lean` (no error). §5.3 is mathematically correct. Its defect (R01) is that it sets as a target what the pinned Tau Ceti already proves for ℕ-indexed towers, including the norm limit of principal units that its consumer uses, and it does not cite those declarations. There is one small correction in the changed text: the consumer line names the consumer's §1.3, but the section that cites §5.3 is §1.2. Two small corrections and three format notes about untouched text are carried from the previous review for a separate pull request. Nothing is left for a human to decide.

## R01 (P2) — §5.3 sets as a target a theorem that the pinned Tau Ceti already proves for ℕ-indexed towers, and does not cite it

As written, an implementer would prove again something the library already has. The section is also not the only owner of the result it claims. Every consumer case is ℕ-indexed: AnticyclotomicLocalUnits fixes countable cofinal systems in its Conventions.

How I know: I opened Tau Ceti at the pin `f98bd9c`.
- `TauCeti.ModuleTower.lTensorLimWithTopologyEquiv` (`TauCeti/Algebra/Category/ModuleCat/Tower/ContractionTopology.lean`) proves the main clause. For a tower `ℕᵒᵖ ⥤ ModuleCat R` whose stages have topologies, and a finite free `M`, it gives `M ⊗[R] lim F ≃L[R] lim (M ⊗[R] F_n)`. The limits carry the product-subspace topology, and transitions need not be continuous.
- The topology of §5.3 is `TauCeti.contractionTopology`. `Module.Basis.contractionTopologyEquivPi` proves that it is the product topology in any basis. It needs no topology on the ring, only continuity of each map `a·−`.
- Naturality in the tower and in the coefficient module is `TauCeti.ModuleTower.lTensorLim_naturality` (`…/Tower/TensorProduct.lean`). It gives the W-linearity clause (take the coefficient map to be multiplication by w) and the equivariance clause (take a tower endomorphism).
- Compactness and separation are `TauCeti.compactSpace_contractionTopology`, `TauCeti.t2Space_contractionTopology` and `TauCeti.ModuleTower.compactSpace_limWithTopology`.
- The consumer's own case, `O ⊗_(ℤ_p) lim U¹(K_n)` with its norm-compatible coordinates, is `TauCeti.PrincipalUnitNormLimit.tensorOfFamily`, `tensor_ext` and `continuous_tensor_iff` (`TauCeti/NumberTheory/LocalField/Norm/Coefficients.lean`). That file names Burungale–Kobayashi–Ota §2 as its source.

No roadmap, on `main` or at an open head, cites any of these declarations. Beyond Tau Ceti, §5.3 adds only index sets that are directed without a cofinal sequence. It also requires A to be a topological ring, which the library does not need.

The smallest change keeps §5.3 for the general directed case:
- its *Needs:* line (lines 3193–3194) cites the declarations above;
- the same declarations go in the "From Tau Ceti" table;
- its statement says that the ℕ-indexed case is in the library.

Alternatively, withdraw §5.3 and its consumer line, and have AnticyclotomicLocalUnits cite the declarations directly.

## C01 — The new consumer line names AnticyclotomicLocalUnits §1.3, but the consumer's section that uses §5.3 is §1.2

The consumer line (lines 4142–4144) sends a reader to a section that never mentions coefficient extension of limits. At this head:
- the *Needs:* lines that cite §5.3 are those of §§0.2, 1.2, 2.3 and 2.4 (AnticyclotomicLocalUnits README lines 94, 223, 357 and 371);
- §1.2 opens with the identification Ũ∞ ≃ (lim_n P_n) ⊗_(ℤ_p) O;
- the *Needs:* line of §1.3 is "§1.2; §0.1".

Read "§§0.2, 1.2 and 2.3–2.4".

## C02 — Untouched text: three items of §4.5 that the pinned Tau Ceti proves do not name their declarations

For a separate pull request. The pin has the following, which are the §4.5 identities Fitt⁰ ⊆ Ann, Fitt⁰ of a product, and Fitt⁰ = R iff M = 0:
- `TauCeti.fittingIdeal_zero_le_annihilator` (`TauCeti/RingTheory/FittingIdeal/Determinant.lean`);
- `TauCeti.fittingIdeal_prod_zero` (`…/Prod.lean`);
- `TauCeti.fittingIdeal_zero_eq_top_iff` (`…/BaseChange.lean`).

Each item keeps its statement and gains an *In Tau Ceti:* line. The `sorry`'d restatement `fittingIdeal_le_annihilator` (`Suggested.lean`, line 606) then leaves the Lean file.

## C03 — Untouched text: the `example`s of `Suggested.lean` that end in `sorry` test nothing

For a separate pull request. Examples are lines 180, 181, 202 and 203; there are some thirty more. Each would be proved, or left to the README Check it mirrors.

## N01 — Untouched text: TeX-style sub- and superscripts outside code spans throughout `README.md` (for example `T^{p^n}`, lines 109–110)

The new §5.3 has none.

## N02 — Untouched text: `cartier_pow_card_mul` (`Suggested.lean`, line 295) uses `[Fintype K]` beside `[Field K]`; it would read `[Finite K]` with `Nat.card K`

Likewise, the `letI` topology binders in four signatures (for example `isHomeomorph_clopenRecombine_weak`) could pass the named weak topology explicitly.

## N03 — Untouched text: "MassFormula #226" with a pull-request link at `README.md` lines 3634 and 4150

A roadmap is cited by name and section.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §5.3 basis independence of the transported topology | A = ℤ_p, d = 2, g = (1 1; 0 1); d = 0 | (n₁,n₂) ↦ (n₁+n₂, n₂), inverse (n₁−n₂, n₂), both continuous. d = 0: N⁰ is a point | true |
| §5.3 W ⊗ lim M_i ≅ lim (W ⊗ M_i), homeomorphism | A = ℤ_p, W = O (d = 2), M_n = ℤ/pⁿ; d = 0; one-element index | O ⊗ ℤ_p = O ≅ ℤ_p², lim O/pⁿO = O, p-adic on both sides. d = 0: 0 = 0. One index: identity | true |
| Same, non-compact system | A = ℤ, W = ℤ², M_n = ℤ, transitions ×3 | lim = 0, so the left side is 0; lim of ℤ² with ×3 is 0 | true; no compactness needed |
| Same, finite non-free W (hypothesis test) | A = ℤ, W = ℤ/2, M_n = ℤ, transitions ×3 | Left (lim M)/2 = 0; right lim(ℤ/2, identity) = ℤ/2 | fails, as freeness predicts |
| W-linearity | w′ ∈ W, w ⊗ (m_i) | w′w ⊗ (m_i) ↦ (w′w ⊗ m_i) = w′·(w ⊗ m_i) | true |
| Equivariance | compatible φ_i; Galois σ on P_n (norms commute, abelian tower) | w ⊗ (φ_i m_i) ↦ (w ⊗ φ_i m_i) = (1 ⊗ φ_i)(w ⊗ m_i) | true |
| Compact Hausdorff clause | M_n = ℤ/pⁿ, W = O | lim closed in ∏, so compact; both sides ≅ ℤ_p², compact Hausdorff | true |
| Check 1 (ℚ_p, M_n = ℤ/pⁿ) | n = 1 | ℚ_p ⊗ ℤ_p = ℚ_p ≠ 0; ℚ_p ⊗ ℤ/p = 0 because p is invertible | true |
| Check 2 (O unramified quadratic, p = 5) | n = 1, 2; the sequence 5ⁿ | #O/5O = 25, #O/25O = 625. 5ⁿ → 0 on the right; not in the discrete topology on the left | true |
| §5.3 against Tau Ceti `lTensorLimWithTopologyEquiv` (R01) | hypotheses on each side | Tau Ceti: ℕ-tower, any stage topologies, R any ring. §5.3: directed index, A topological, continuous transitions | ℕ case already proved |
| Consumer line (C01) | AnticyclotomicLocalUnits *Needs:* lines at this head | §0.2 l.94, §1.2 l.223, §2.3 l.357, §2.4 l.371 cite §5.3; §1.3 l.246 cites "§1.2; §0.1" | §1.3 wrong, §1.2 meant |
| Headline theorems (Summary: measures ≅ ℤ_p⟦Γ⟧, structure theorem, growth formula) | change touches none | `Suggested.lean` identical to `main` | unaffected |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.3 | Mathlib `TensorProduct`, `Module.Free`, `Module.Finite`, `Module.Basis` | yes (`LinearAlgebra/TensorProduct/Defs.lean`, `FreeModule/Basic.lean`, `RingTheory/Finiteness/Defs.lean`, `Basis/Defs.lean`) | yes, for the algebraic step | the Tau Ceti theorem that proves the section is not cited (R01) |
| consumer line | AnticyclotomicLocalUnits §§0.2, 2.3, 2.4 | yes, at this head | they use ℤ_p → O for Ũ∞ and O → W on the compact limits, Galois acting on the second factor | consistent with §5.3's convention W ⊗ M |
| consumer line | AnticyclotomicLocalUnits §1.3 | yes | no, §1.3 does not cite §5.3 | C01 |

Downstream use: AnticyclotomicLocalUnits §0.2, Ũ∞ ≅ (lim_n P_n) ⊗_(ℤ_p) O, 4 clauses:
- the topology on P_n ⊗ O → §5.3 standing assumptions, or Tau Ceti `contractionTopology`;
- the homeomorphism → §5.3, or `lTensorLimWithTopologyEquiv` / `PrincipalUnitNormLimit.tensorOfFamily`;
- O-linearity and Galois equivariance → §5.3, or `lTensorLim_naturality`;
- compactness → §5.3, or `compactSpace_contractionTopology`.

- Record against `b1afaa5`: 30 insertions and no deletion. No layer, section or item is removed or renumbered. §5.3 follows §5.2 and precedes the Examples of Layer 5. The consumer line ends the bullet list of Downstream consumers. The added lines contain no HTML, gap wording, link, or zero-width or bidirectional character.
- Seeded sample: none of its fifteen targets lies in the changed text or depends on it. §5.3 cites no other section of the roadmap. The README flags no unverified locator.
- Library declarations opened at the pins: in Mathlib, the four named in §5.3 and `AdicCompletion.ofTensorProduct` (`RingTheory/AdicCompletion/AsTensorProduct.lean`; algebraic and adic only, not a match). In Tau Ceti, the declarations of R01 and the three of C02.
- Duplication across roadmaps: a search of `main` and the open heads for finite free tensor products commuting with inverse limits finds only §5.3 and its consumer's citations.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 106 warnings, all "declaration uses `sorry`", and no error. The file is unchanged from `main`.
- Earlier review (of another pull request): its C01–C03 concern §2.13, which is not in this head. Its untouched-text remarks still hold at this head and are carried here as C02, C03 and N01–N03.
- Pull request text: its sentences on §5.3 (the new unit closing the coefficient-extension contract, with no source line, and a clean merge of this README with the other open heads) agree with the head and with the overlap data.

Overlap check: read PadicFunctionalAnalysis, ColemanPowerSeries and InertAnticyclotomicCMMainConjecture (on `main`), and IntegralIwasawaTheory (the closest open heads). None of them states finite free coefficient extension of inverse limits. The only other owner is the pinned Tau Ceti (R01).

Source independence: changed passages only. Two passages (§5.3 and the consumer line), neither citing a source, so none was compared with a source text. The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: the roadmap supplies the measure and Λ-module theory for p-adic L-functions, Euler systems and main conjectures (README summary; RJW 2025). §5.3 serves AnticyclotomicLocalUnits §0.2, the O-coefficient norm limit of principal units in Burungale–Kobayashi–Ota's proof of Rubin's conjecture (BKO21, Annals 2021, §2). This rests on the two READMEs.

## Not verifiable

- §5.3 cites no source. It was checked by computation and against the pinned libraries, not against a text.

Automatic checks set aside as false positives: none. The checks that fired (TeX-style scripts in prose, `example`s ending in `sorry`, signature form) are real and lie in untouched text: N01, C03, N02.

## Source issues

- none

## For the human reviewers

- none
