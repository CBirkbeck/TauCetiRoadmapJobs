# Review of AlgebraicTopologyPartII (pull request #4811 at 953bb29)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `27d4498`, together with the pull request's title and description. The one changed sentence, the ownership bullet for configuration spaces, now names InverseGaloisAndArithmeticFundamentalGroups §IG.5.9 beside §IG.5.1, which is the previous review's small correction made exactly; I checked its three clauses against §IG.5.9 at this head, and the title and description say nothing this folder's change contradicts or leaves out. No finding, no small correction, one format note carried over about untouched text; nothing is left for a human to decide.

## N01 — Untouched text: source locators throughout the README (for example in the contract paragraph on the configuration permutation torsor, line 1494) still cite a line of a text extraction

About 115 lines carry locators such as "BS line 1197" after the printed one. A reader holding the published paper cannot resolve a line of an extraction; the section, theorem or printed page given beside each is enough, and the line numbers would be dropped. This change did not write them; for a separate change.

## Previous findings

- The previous review (of `27d4498`) raised no finding (no R-numbered point), so there is none to account for.
- C01 (small correction) — repaired: "§IG.5.1 owns ordered/unordered configurations, … and §IG.5.9 the same carriers over every topological space, the left permutation action and the coefficient-tuple presentation of monic polynomials over every commutative ring" (line 1356).
- N01 (format note) — not repaired: the extraction line numbers remain; written again above.

## Verified sound

| Statement | Instances | Computed, one side | Computed, other side | Result |
|---|---|---|---|---|
| Changed bullet (line 1356), clause "the same carriers over every topological space" | T=∅, n=0; one-point T, n=2; indiscrete {a,b}, n=2 | PConf₀(∅)=Conf₀(∅)= one point; PConf₂(pt)=∅; indiscrete: PConf₂ two indiscrete points, Conf₂ a point | §IG.5.9 defines PConf_n(T), Conf_n(T) "with no separation hypothesis"; §IG.5.1 keeps the covering theorem for Hausdorff T | §IG.5.9 is the owner named; true |
| Clause "the left permutation action" | σ=(12), τ=(23), x=(a,b,c) | τ·x=(a,c,b); σ·(τ·x)=(c,a,b); (στ)·x=(c,a,b) with (σ·x)(i)=x(σ⁻¹i) | with x(σi): (στ)∗x=(b,c,a) ≠ σ∗(τ∗x)=(c,a,b)=(τσ)∗x, a right action | agrees with §IG.5.9, Conventions and the contract sentence (line 1472) |
| Clause "coefficient-tuple presentation of monic polynomials over every commutative ring" | zero ring, n=2; ℤ, x=(0,2); 𝔽₂[ε]/(ε²), x=(0,ε); a noncommutative ring | zero ring: R² one point, 0=1 a unit; (0,2): X²−2X, disc 4 not a unit; (0,ε): disc ε²=0 | noncommutative: (X−a)(X−b) has constant term ab, (X−b)(X−a) has ba, so e is not S₂-invariant: "commutative" is needed | bullet matches §IG.5.9 ("For every commutative ring R, including the zero ring") |
| Contract sentence citing §IG.5.9 (line 1472, unchanged since `27d4498`) and its Checks (lines 1488–1492) | the same instances | Checks: singletons for n=0, empty for one point and m=2, (0,2) not an integral point | §IG.5.9 Checks give the same values | consistent with the repaired bullet |
| Description against this folder's change (2 insertions, 2 deletions against `main`) | "49 gap declarations become ordinary citations: 32 of the new sections"; table row "InverseGaloisAndArithmeticFundamentalGroups: §IG.1.5, §IG.5.9" | folder diff against `main`: the `gap:configuration-carrier-generality` contract becomes "Consume §IG.5.9 …"; the ownership bullet names §IG.5.9 | §IG.5.9 heading present in the supplier's README at this head; its Downstream consumers names this roadmap; no heading, layer or Lean declaration of this folder removed | agree |

Rows for untouched statements stand as in the previous review, of `27d4498`.

- **Changed passages:** 1 sentence (README line 1356); it cites a roadmap section and no source, so 0 source locators were checked. None of the fifteen seeded targets (§§3.5, 5.1, 5.3, 5.4, 7.1, 7.2, 10.3, 11.2, 11.4, 13.3, 14.1, 15.1, 15.2, 16.1, 16.1d) lies in or cites the changed sentence; not reviewed again.
- **Citations resolved:** 2 (§IG.5.1 and §IG.5.9 of InverseGaloisAndArithmeticFundamentalGroups at this head). §IG.5.9 is unchanged since `27d4498`; the supplier's README changed since then only in its guide, its Layer IG.1 and IG.5 introductions and one locator, none of which this roadmap cites.
- **Record:** 16 layers at the merge base and at the head, none removed or retitled; no heading and no Lean declaration removed, added or restated.
- **Dependency check:** `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 14 ``declaration uses `sorry` `` warnings and nothing else; the file is unchanged since the merge base. The worker's automatic checks all passed, including the targeted build.
- **Overlaps:** no id this README cites is dropped or defined only by an open revision; the open pull requests that conflict with this pull request do so in other folders, not in this one.
- **Outside the folder:** every other file the pull request changes lies in a roadmap folder that is the pull request's own.
- **Title and description:** read against the folder's change; the title's "analytic, explicit and Diophantine number theory" is qualified by the description's "chiefly", which covers this topology roadmap's one closed gap. The quoted description is cut near its end; what follows the cut was not checked.

Overlap check: read TangentialBordism, RealSurfacePeriodIndex, ExponentialSumsAndCircleMethodPartII; the one shared object is configuration spaces, owned by InverseGaloisAndArithmeticFundamentalGroups (§IG.5.1, §IG.5.9), which this roadmap consumes; nothing else shared.

Source independence: changed passages only; 1 passage (the repaired ownership bullet) compared with the supplier's §IG.5.9 and 0 sources, since it cites none; nothing shared beyond standard names; largest share BW, about 75 of about 206 locators, unchanged; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 build the Browning–Sawin (2020) stable configuration diagonal from the Church–Ellenberg–Farb (2014) trace formula; Layers 6–13 the real-locus results of Benoist–Wittenberg (2020) and Benoist (2019); Layer 16 Thom's first isotopy lemma after Mather (1970). Rests on the README's Summary and its sources BS, CEF, BW, B19, MATHER.

## Not verifiable

- Nothing in the changed text: the sentence cites a roadmap section, not a source.
- The end of the pull request's description, beyond the point where the quoted text is cut.

## Source issues

- none

## For the human reviewers

- none
