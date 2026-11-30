# Review of CompositeThetaLiftsAndShortForms (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 142 changed lines since `30bd232`. Accepted, with no findings. Every added statement was recomputed and read against the supplier sections it cites and the formal statements it points to: the reading of the colength through elementary divisors and lengths (Summary, Conventions, 4.9, Layer 6 with 6.1) and the reading of 3.5 (a) on Satake parameters. All five layers of the README on `main` are kept with their ids and items, and Layer 6 is new. There are two small corrections, one of them on untouched text, and two format notes; none blocks. The scope and licence questions about the formal proof the family follows are for the human reviewers.

## C01 — The description does not say that this roadmap gains a supplier, AdelicUnitaryGroupsAndAlgebraicModularForms.

A reader of the pull request cannot tell that this roadmap's supply changes. The method and the *Needs:* line of 6.1, and the new entry under "From other roadmaps" (line 1694), cite AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b); the README at the merge base does not name that roadmap anywhere. The description lists the suppliers gained by three other roadmaps and says nothing of this one. A sentence such as "CompositeThetaLiftsAndShortForms gains AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b) as a supplier, cited only by its Layer 6" would state it. (ThetaLiftChainsAndTheSeesawIdentity §2.10 (a) is also newly cited, but that roadmap was already a supplier.)

## C02 — Untouched text: in `README.md`, under *Not owned here*, the bullet on ThetaLiftsForDefiniteUnitaryGroups §2.2 says that the *Needs:* line of 3.5 names its case as background, but that line cites WeilRepresentationsOnBanachSpacesOfData §9.3.

The new paragraph *In standard terms* of 3.5 sends the reader to this bullet ("see Not owned here", line 1028), whose last clause (lines 1656–1657) does not describe the *Needs:* line of 3.5: that line has no background entry and takes the operator identity from WeilRepresentationsOnBanachSpacesOfData §9.3. For a separate pull request: replace "its *Needs:* line therefore names that case as background and does not cite §2.2" by "its *Needs:* line takes that case from WeilRepresentationsOnBanachSpacesOfData §9.3 and does not cite §2.2".

## N01 — The *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

The index (`TauCetiRoadmap/ShortGRH/README.md`, lines 200–204) lists them; "this roadmap's own formulation:", which OneSidedPrimeSumBoundsAndAdmissibleData §7.3 uses for a section of the same kind, would fit line 1556.

## N02 — In the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

Lines 1608–1609 and 1671. Elsewhere in this README `N` is the level prime; `M′`, as in the statement of 6.1, would avoid the clash.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Summary (1), parenthetical; 4.9 *In standard terms* | `M = 𝒪_ι²`, `S = span(pε₁, p^{1/2}ε₂)` | total valuation `3/2`; colength divides `p²` via `diag(p, p^{1/2})`; not `p` (any `A` with rows in `S` has `v(det) ≥ 3/2`) | agree |
| 6.1 (a), ⇒ direction | basis `ε`, `A = U₁·diag(a)·U₂` | row span of `A` = span of `a_i·(U₂ε)_i`; `∏a_i = unit·det A | z` | holds |
| 6.1 (a), ⇐ direction, families longer than the rank | family of `k > n` elements | kernel `𝒦 ⊂ O^k` contains rows of `diag(α)·U₂`-type matrix; supplier §7.3 (d) via §1.1 (f), (d) | matches supplier |
| 6.1 (a), degenerate | `n = 0`; `z` unit; `z = 0` | empty product `1 | z`; unit forces `M′ = M` both sides; `z = 0`: zero matrix, all `α_i = 0` | agree |
| Conventions gloss and 6.1 DVR paragraph | `ℤ_p²`, `M′ = pℤ_p ⊕ ℤ_p`, `z = p`, `1`, `0` | length `1`; `diag(p,1)` for `p`; `z = 1` forces `M′ = M`, false; `z = 0`: `v = ∞` | agree with OSPSB §7.3 (b) |
| DVR case, non-free `M` | `M = ℤ_p/p²`, `M′ = 0`, `z = p` | length `2 > 1`; `a·1̄ = 0` needs `p² | a`, so `a ∤ p` | both false |
| Layer 6 intro: `𝒪_ι/p𝒪_ι` of infinite length | ideals `p^{j/k}𝒪_ι`, `0 ≤ j ≤ k` | `k + 1` distinct ideals between `p𝒪_ι` and `𝒪_ι` for each `k` | holds |
| 6.1 (b): `∏α_i | p^l` ⇔ `Σ v_p(ι α_i) ≤ l` | `l = 0`; some `α_i = 0` | `l = 0`: all units, `S` everything; `α_i = 0`: `v = ∞`, and `0 ∤ p^l` | agree |
| 6.1 method: `𝓜_ι` free of rank `D_X` | classes with trivial stabiliser; integral representatives | values at representatives arbitrary; gauge `≤ 1` ⇔ coordinates in `𝒪_ι`; rank `h·dim W = dim_ℂ 𝒮` | holds |
| 6.1 method: `𝓜_ι ∩ 𝒮^ram` free, via Smith form | `D_X = 2`, `𝒮^ram = ℂ·(p,1)`, chosen vector `(p², p)` | `C = U₁·diag(p, 0)·1`, `U₁ = [[p,1],[1,0]]`; basis column `(p,1)`, saturated; `(p²,p)` alone is not a basis | holds |
| 6.1 method: an `𝒪_ι`-basis is a `ℂ`-basis | relation `Σc_ib_i = 0` | divide by `c_j` with largest `|ι(c_j)|`: integral relation with coefficient `1`; spanning: `p^k φ ∈ 𝓜_ι` for large `k` | holds |
| 6.1, parenthetical on `M ∩ M′`; use for 4.8 | `S ⊄ 𝓜_ι` | combinations of a family in `M` lie in `M`, so landing in `M′` ⇔ in `M ∩ M′` | holds |
| 4.8, 4.9 (d) against the formal statements | `ShortProof` lines 411–418, 498–513 | 4.8: `l ≤ allowedLoss·finrank`, colength of `S` in integral forms; 4.9: `S ≤ 𝓜_ι ⊓ 𝒮^ram`, `l ≤ err·finrank ℂ 𝒮` | match README |
| 3.5 *In standard terms*: exponent identity | `n_{e+1} − n_e = t + 1` (supplier §2.2: `n_j = k + j(t+1)`) | `z^{t+1}·N𝔩^{(n_e−1)/2} = z^{n_e+t} = N𝔩^{(n_{e+1}−1)/2}` | holds |
| 3.5: reciprocal roots = `N𝔩^{(n−1)/2}` × Satake parameters | coefficient of `U^i` | `N𝔩^{binom(i,2)}·N𝔩^{i(n−i)/2} = N𝔩^{i(n−1)/2}` | agrees with WRBSD §9.3 |
| 3.5: extra parameters of the lift | `R = ∏_{l≤t}(1 − q^l z^{n_e}χU)` | `q^l z^{n_e}χ / z^{n_e+t} = χ·q^{l−t/2}`, `l = 0..t`; TLFDUG §2.2 segment `χ q^{±(d−n−1)/2}`, `d − n = t+1` | agree |
| 3.5 (a): rescaling carries no character factor | `ShortProof` line 487–491 | variable `z^(t+1)·U` exactly; so the factor `c` of WRBSD §9.3 is `1` here | "those of `φ`" correct |
| 2.4 (d) (sampled; read by 6.1) | `ShortProof` MarkedPrimes line 78 | comap of the forms of gauge `≤ 1`, a submodule over the `ι`-integral numbers | matches |
| Headlines 4.9, 5.4, 5.7 in `Suggested.lean` | module docstring | all three named as not statable (no adelic unitary groups, automorphic forms or theta kernels at the pins); file unchanged | no change needed |

- Source locators checked against the text: 5 declarations in 4 files of [ShortProof] at `72fead1` (`New.IsValuationPair.smith_normal_form`, IntegralLattices line 261; `exists_heckePolyOp_lift`, ValuationAtNonSplitPrimes line 479; `exists_colengthDvd_gaugeLe_compositeLift` and `exists_err_gaugeLe_compositeLift`, LocalDivisibility lines 411, 498; `integralSourceForms`, MarkedPrimes line 78).
- Cross-roadmap citations resolved (9): OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 (b), (d) (at this head); AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b); ThetaLiftChainsAndTheSeesawIdentity §2.8, §2.10 (a); AutomorphicFormsOnReductiveGroups §7.5 (`main`); WeilRepresentationsOnBanachSpacesOfData §9.3 *In standard terms*, §10.7 (b) (at this head); ThetaLiftsForDefiniteUnitaryGroups §2.2 (`main`).
- Library declarations opened: Tau Ceti `Matrix.exists_smith_normal_form_of_isDiscreteValuationRing` (`LinearAlgebra/Matrix/SmithNormalForm/Basic.lean`, discrete valuation rings only), so the background entry for the Smith form over `𝒪_ι` in the *Needs:* line of 6.1 stands.
- The record: the merge-base README has Layers 1–5; the head keeps every id and item (59 layer and section headings at the base, 61 at the head) and adds Layer 6 with 6.1. The six deleted lines are re-wrapped and extended, none removed.
- Previous review: it had no findings to repair; its two small corrections and two format notes are unchanged at this head and are repeated above after re-verification.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and no output; the file declares nothing, so there were no signatures to compare. Nothing outside the 22 roadmap folders of the family is changed.
- Overlap check: read OneSidedPrimeSumBoundsAndAdmissibleData, ThetaLiftChainsAndTheSeesawIdentity, DeterminantsOfThetaLiftChains (on `main`) and LocalGainOfThetaChains (open); the colength and its comparison with elementary divisors and length are owned by OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 and cited here; nothing else is shared with the change.

Source independence: changed passages only; 6 passages compared with 1 external source ([ShortProof], four files) and 4 supplier roadmaps, none shared beyond formulas and supplier statements recalled with their citation; largest share [ShortProof], 47 of the 51 pointer lines; no layer was removed or reordered, and the added Layer 6 has no counterpart in it: independent.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980 and Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The seeded targets 1.1, 1.3, 1.6, 1.14, 2.1, 2.5, 3.1, 3.2, 3.3, 3.4, 4.3, 4.5 and 5.3 lie in untouched text that the change does not affect; under the rules of a review of a change they were not re-checked. The sampled 6.1 and 2.4 were checked.
- The supplier statements OneSidedPrimeSumBoundsAndAdmissibleData §7.3 and AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (b) were read and used as stated; their own proofs belong to the reviews of those folders.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged five spots on README lines 381 and 533 (untouched 1.7 and 1.12); all five are inside code spans that continue across a line break and render as code.

## Source issues

- none

## For the human reviewers

- Scope: 47 of the README's 51 source pointers go to [ShortProof], an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), the route this family follows; the four published works are cited for adapted lemmas only.
- Licence: four files of that repository were read through the sources service as its owner's page, the class the family's other manifests record; the repository's licence was not checked.
