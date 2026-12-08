# Review of AlgebraicTopologyPartII (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7d85c93`. The change replaces the declared gap on configuration carriers with a citation of the new InverseGaloisAndArithmeticFundamentalGroups §IG.5.9. I checked it against that section at this head. §IG.5.9 states every clause the sentence consumes: carriers over every topological space, embedding functoriality, the Hausdorff hypothesis kept only on the covering theorem, coefficient tuples over every commutative ring including the zero ring, and the left action (σ·x)(i)=x(σ⁻¹i). Its action convention agrees with this README's Conventions and Layer 1, and the untouched contract paragraphs and Checks that now rest on it stay true. No finding. One small correction, no format notes, and nothing left for a human to decide.

## C01 — The new citation of §IG.5.9 appears only in the supplier contract, and the ownership bullet still credits configurations to §IG.5.1 alone

A reader who uses the scope section to find the owner of configurations over non-Hausdorff spaces, of the left permutation action, or of the coefficient-tuple presentation over the zero ring is sent to §IG.5.1. That section defines `PConf_n(T)` only for Hausdorff T and fixes no action convention (InverseGaloisAndArithmeticFundamentalGroups README, §IG.5.1 *Ordered and unordered configurations*). After the change, the only place that names §IG.5.9 is the contract sentence at line 1472. The ownership bullet at line 1356 still reads "§IG.5.1 owns ordered/unordered configurations, their discriminant-open schemes, permutation torsors and complex comparison".

The fix is to add to that bullet ", and §IG.5.9 the same carriers over every topological space, the left permutation action and the coefficient-tuple presentation of monic polynomials over every ring". No *Needs:* line has to change, because the layer targets use only configurations of ℂ and polynomials over finite fields.

## Verified sound

| Statement | Instances | Computed, one side | Computed, other side | Result |
|---|---|---|---|---|
| Changed contract (line 1472): carriers over every space, Hausdorff only for covering (§IG.5.9) | T=∅, n=0; one-point T, n=2; indiscrete {a,b}, n=2 | PConf₀(∅)=Conf₀(∅)= one point (empty tuple); PConf₂(pt)=∅ | Indiscrete T: PConf₂ is two indiscrete points, Conf₂ a point; action free, fibre not discrete, so not a covering | agrees with contract Checks, lines 1489–1490 |
| Embedding functoriality (consumed; disc comparison, line 1501) | f: ℂ→𝔻, z↦z/(1+∣z∣); m=2 | PConf₂(ℂ)=(f²)⁻¹PConf₂(𝔻) because f is injective; f² is an open embedding, so PConf₂(f) is one | Conf₂(f) injective; the image of a saturated open set is saturated and open, so Conf₂(f) is an open embedding | holds |
| Left action (σ·x)(i)=x(σ⁻¹i) (contract, Conventions, Layer 1) | σ=(123), τ=(12), x=(a,b,c) | τ·x=(b,a,c); σ·(τ·x)=(c,b,a) | στ=(13), so (στ)·x=(c,b,a); the formula x(σi) gives (τσ)·x | one convention in all three places and in §IG.5.9 |
| Coefficient tuples over every ring (contract; Checks, lines 1490, 1492) | zero ring, m=2; ℤ with (0,2); 𝔽₂ with X²+X; m=0,1 | Zero ring: R² is one point, every difference a unit, so one point; no injective map Fin 2→0 | discr(X²−2X)=4, not a unit; discr(X²+X)=1 over 𝔽₂; Mathlib gives 1 in degrees 0 and 1 | agrees |
| §IG.5.9 tuple map and discriminant (consumed) | n=2 | ∏(X−xᵢ)=X²−(x₁+x₂)X+x₁x₂, so c₁=−e₁, c₀=e₂ | disc=(x₁+x₂)²−4x₁x₂=(x₁−x₂)² | holds |
| C01: ownership bullet (line 1356) | lines 1356, 1472; Layer 1 lines 41, 61 | line 1356 names §IG.5.1 only, for configurations, schemes, torsors and comparison | §IG.5.9 named only at line 1472; §IG.5.1 is Hausdorff-only and fixes no action | incomplete record, C01 |
| Description against this folder | table row "§IG.1.5, §IG.5.9"; consumer line; "Every cited roadmap is on main" | §IG.5.9 heading at line 6748 of the supplier README at this head; consumer sentence at its line 7267 | supplier on main, position 58 in the merge order (this roadmap 244) | agree |

- **Previous review** of this folder raised no finding, so there was nothing to repair. Untouched text that the change does not affect was not reviewed again, and the seeded sample (§§3.1, 3.5, 4.2, 4.3, 6.1, 7.1, 10.4, 11.3, 11.5, 12.2, 13.2, 14.2, 15.1, 16.1e, 16.2) lies outside the changed and affected passages.
- **Gate**, run by hand on this head: every check passes except the check for edits outside the folder (set aside below). The worker's run reports every check passed, including the targeted build.
- **Dependency check:** `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. §IG.5.9 needs only §IG.5.1 and Mathlib, and the supplier names this roadmap only as a consumer.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives 14 ``declaration uses `sorry` `` warnings and nothing else. The file is unchanged since `7d85c93`. The per-stratum topology and chart instances that looked dropped from `ControlData` and its predicates are present in the elaborated types.
- **Outside the folder:** after excluding the pull request's own roadmap folders, the diff is empty.
- **Citations resolved:** §IG.5.1 and §IG.5.9 at this head. §IG.5.9 is a new id: main at 5973e91 has §§IG.5.1–IG.5.8, and no other open head defines it. The four open pull requests that touch this README keep the old contract line, which is unchanged there, and do not conflict in this folder. The four names in code font at README lines 1229–1233 are declared in `Suggested.lean`.
- **Library declarations opened at the pin:** `Polynomial.discr`, `Polynomial.discr_C`, `Polynomial.discr_of_degree_eq_one` and `Polynomial.discr_of_degree_eq_two` in `Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`; `MvPolynomial.esymm` in `Mathlib/RingTheory/MvPolynomial/Symmetric/Defs.lean`; `MulAction.orbitRel` in `Mathlib/GroupTheory/GroupAction/Defs.lean`; `Topology.IsEmbedding` and `Topology.IsOpenEmbedding` in `Mathlib/Topology/Defs/Induced.lean`.
- **Board record:** the design plan still lists `gap:configuration-carrier-generality`, which this README no longer declares.

Overlap check: read TangentialBordism, RealSurfacePeriodIndex and ExponentialSumsAndCircleMethodPartII. The one shared object is configuration spaces: ExponentialSumsAndCircleMethodPartII consumes them from InverseGaloisAndArithmeticFundamentalGroups §IG.5.1 and owns none. Nothing else is shared. The change moves the carriers' generality to the owner InverseGaloisAndArithmeticFundamentalGroups (§IG.5.9).

Source independence: changed passages only. I compared 1 passage (the new contract sentence) with 1 source (BS §1, p.894, BS line 55) and with the supplier's §IG.5.9; they share nothing beyond standard names. The largest share of locators is BW, about 75 of about 206, unchanged by this change. Contents were not compared, because no layer was added, removed or reordered.

Research link: Layers 1–3 build the Browning–Sawin (2020) stable configuration diagonal from the Church–Ellenberg–Farb (2014) trace formula. Layers 6–13 build the real-locus splitting results of Benoist–Wittenberg (2020) and Benoist (2019). Layer 16 proves Thom's first isotopy lemma after Mather (1970). This rests on the README's Summary and its sources BS, CEF, BW, B19 and MATHER.

## Not verifiable

- Nothing in the changed text: the sentence cites a roadmap section, not a source.

Automatic checks set aside as false positives: run by hand without the list of the pull request's own folders, the check for edits outside the roadmap folder flagged 44 files. All of them belong to the other roadmap folders that this pull request also changes, which are its own; the run that knows those folders passed.

## Source issues

- none

## For the human reviewers

- none
