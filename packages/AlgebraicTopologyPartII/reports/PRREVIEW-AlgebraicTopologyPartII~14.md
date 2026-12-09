# Review of AlgebraicTopologyPartII (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7d85c93`. The one changed sentence replaces the declared gap on configuration carriers by a citation of InverseGaloisAndArithmeticFundamentalGroups §IG.5.9, and I checked it clause by clause against that section at this head, together with the untouched contract paragraphs and Checks that now rest on it; every clause is stated there and the action convention agrees. The folder is unchanged since the previous review, which raised no finding. No finding; one small correction (carried over, not yet made) and one format note about untouched text, neither blocking, and nothing left for a human to decide.

## C01 — The ownership bullet still credits configurations to §IG.5.1 alone, although the contract now takes the general carriers from §IG.5.9

A reader who uses the scope section to find the owner of configurations over non-Hausdorff spaces, of the left permutation action, or of the coefficient-tuple presentation over the zero ring is sent to §IG.5.1, which defines `PConf_n(T)` only for Hausdorff `T` and fixes no action convention. In `## Scope and ownership` (README line 1356) the bullet reads "§IG.5.1 owns ordered/unordered configurations, their discriminant-open schemes, permutation torsors and complex comparison"; §IG.5.9 is named only in the contract sentence at line 1472. This was the previous review's small correction and the head has not changed the bullet.

The smallest change: append to that bullet ", and §IG.5.9 the same carriers over every topological space, the left permutation action and the coefficient-tuple presentation of monic polynomials over every ring". No `*Needs:*` line has to change: the layer targets use only configurations of ℂ and polynomials over finite fields.

## N01 — Untouched text: README, source locators throughout (for example the contract paragraphs at lines 1476 and 1500) cite a line of a text extraction

About 115 lines of the README carry locators such as "BS line 55" or "BW lines 310…" after the printed locator. A reader holding the published paper cannot resolve a line number of an extraction; the section, theorem or printed page already given beside each is enough, and the line numbers would be dropped. For a separate pull request; this change did not write them.

## Verified sound

| Statement | Instances | Computed, one side | Computed, other side | Result |
|---|---|---|---|---|
| Changed contract (line 1472): carriers over every space, Hausdorff only for the covering theorem | T=∅, n=0; one-point T, n=2; indiscrete {a,b}, n=2 | PConf₀(∅)=Conf₀(∅)= one point; PConf₂(pt)=∅ | indiscrete T: PConf₂ two indiscrete points, Conf₂ a point; free action, fibre not discrete, no covering | §IG.5.9 Checks and contract Checks (lines 1489–1490) agree |
| Embedding functoriality consumed by the plane/disc comparison (lines 1474, 1500) | f: ℂ→𝔻, z↦z/(1+∣z∣), m=2 | f injective, so PConf₂(ℂ)=(f²)⁻¹PConf₂(𝔻); f² open embedding | §IG.5.9: open embedding f gives open embeddings PConf_n(f), Conf_n(f) (saturated opens to saturated opens) | supplied |
| Interface law "a continuous embedding X→Y induces equivariant maps" (line 1479) | X→Y injective continuous, not an embedding | §IG.5.9 gives PConf_n(f), Conf_n(f) for every continuous injective f | contract asks only for embeddings | supplier is more general; no drift |
| Left action (σ·x)(i)=x(σ⁻¹i): contract, Conventions (line 39), §IG.5.9 | σ=(123), τ=(12), x=(a,b,c) | τ·x=(b,a,c); σ·(τ·x)=(c,b,a) | στ=(13): (στ)·x=(c,b,a); x(σi) would give (τσ)·x=(a,c,b) | one left action in all three places |
| Coefficient tuples over every ring (contract Checks, lines 1490, 1492) | zero ring, m=2; ℤ, x=(0,2); 𝔽₂, X²+X | zero ring: R² one point, every difference a unit; e(0,2)=X²−2X, disc 4, not a unit in ℤ | X²+X over 𝔽₂: disc=1²−4·0=1, roots 0,1, difference 1 a unit | agrees with §IG.5.9 Checks |
| §IG.5.9 tuple map and discriminant identity | n=2 | ∏(X−xᵢ)=X²−(x₁+x₂)X+x₁x₂: c₁=−e₁, c₀=e₂ | disc=(x₁+x₂)²−4x₁x₂=(x₁−x₂)² | holds |
| C01: ownership bullet (line 1356) | lines 41, 61, 1356, 1472 | line 1356 names §IG.5.1 only | §IG.5.1 is Hausdorff-only, fixes no action; §IG.5.9 named only at line 1472 | incomplete record, C01 |
| Description against this folder | table row "§IG.1.5, §IG.5.9"; "Every cited roadmap is on `main`" | §IG.5.9 heading at line 6748 of the supplier README at this head; its consumer sentence at line 7267 | supplier on main, earlier in the merge order | agree; nothing about this folder is left out |

- **Previous review:** accepted with no finding, so nothing to repair; its small correction C01 is not made and is carried above. The folder and the supplier's §IG.5.9 are byte-identical to the head it read.
- **Seeded sample:** the fifteen sampled targets (§§2.1, 2.2, 3.5, 4.2, 4.3, 5.2, 5.3, 7.1, 9.2, 9.5, 11.2, 11.4, 13.1, 14.3, 16.1) all lie outside the changed and affected passages; not reviewed again. Source locators checked: 0 (the changed sentence cites a roadmap section, no source).
- **Record:** 16 layers at the merge base, 16 at the head, none removed or retitled; no heading and no Lean declaration removed, added or restated.
- **Dependency check:** `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. §IG.5.9 needs only §IG.5.1 and Mathlib.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 14 ``declaration uses `sorry` `` warnings and nothing else; file unchanged since `7d85c93`. The worker's automatic checks all passed, including the targeted build.
- **Citations resolved:** 2 (§IG.5.1 and §IG.5.9 of InverseGaloisAndArithmeticFundamentalGroups at this head; §IG.5.9 is new in this pull request, its own folder). No id this README cites is dropped by an open pull request; the other open pull requests that touch this pull request do not conflict in this folder. The four names in code font at README lines 1229–1233 are declared in `Suggested.lean`.
- **Library declarations opened at the pin:** `Polynomial.discr`, `Polynomial.discr_of_degree_eq_two` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`); `MvPolynomial.esymm` (`Mathlib/RingTheory/MvPolynomial/Symmetric/Defs.lean`).
- **Outside the folder:** every other changed file belongs to a roadmap folder the pull request also changes; since the previous head only AnalyticNumberTheoryPartI's README changed.

Overlap check: read TangentialBordism, RealSurfacePeriodIndex, ExponentialSumsAndCircleMethodPartII; the one shared object is configuration spaces, owned by InverseGaloisAndArithmeticFundamentalGroups (§IG.5.1, §IG.5.9), which the other roadmaps and this one consume; nothing else shared.

Source independence: changed passages only; 1 passage (the new contract sentence) compared with 1 source (BS §1, p.894, BS line 55) and with the supplier's §IG.5.9, none shared beyond standard names; largest share BW, about 75 of about 206 locators, unchanged; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 build the Browning–Sawin (2020) stable configuration diagonal from the Church–Ellenberg–Farb (2014) trace formula; Layers 6–13 the real-locus results of Benoist–Wittenberg (2020) and Benoist (2019); Layer 16 Thom's first isotopy lemma after Mather (1970). Rests on the README's Summary and its sources BS, CEF, BW, B19, MATHER.

## Not verifiable

- Nothing in the changed text: the sentence cites a roadmap section, not a source.

## Source issues

- none

## For the human reviewers

- none
