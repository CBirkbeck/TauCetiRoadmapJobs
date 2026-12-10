# Review of AlgebraicTopologyPartII (pull request #4811 at 30ce5e6)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `953bb29`, so this round read the pull request's title and description against this head and ran the checks again. The mathematics stands as accepted; the title and description say nothing that this folder's change (one closed gap, now two citations of InverseGaloisAndArithmeticFundamentalGroups §IG.5.9) contradicts or leaves out. No finding; one small correction (the branch's newer Mathlib pin deprecates a lemma name that `Suggested.lean` uses twice, so the file no longer elaborates with `sorry` as its only warning) and one format note carried over. Nothing is left for a human to decide.

## C01 — `Suggested.lean` uses `continuous_subtype_val` twice, a name the Mathlib pin of this head deprecates

The file itself is unchanged, but the pin moved under it (Lean `v4.37.0-rc1`, Mathlib `f98bd9c`), and elaboration now prints two deprecation warnings beside the 14 `sorry` warnings: in the continuity proof of `configurationPermutation` (line 63) and in `phamInclusion` (line 209). Mathlib at the pin declares `continuous_subtypeVal` in `Mathlib/Topology/Constructions.lean` and keeps the old name only as a deprecated alias, which will disappear with a later pin.

Replace `continuous_subtype_val` by `continuous_subtypeVal` in both places. I made that replacement on a scratch copy and elaborated it at this head: 14 `sorry` warnings and nothing else. Neither statement changes.

## N01 — Untouched text: about ninety lines of the README still give a line of a text extraction beside the printed locator

For example "MATHER Proposition 10.1, PDF p.29, MATHER line 825" in §16.1d. A reader holding the published text cannot resolve a line of an extraction; the proposition, section or printed page beside each is enough, and the line numbers would be dropped. This pull request did not write them; for a separate change.

## Previous findings

- The previous review (of `953bb29`) raised no finding (no R-numbered point), so there is none to account for.
- N01 (format note) — not repaired: the extraction line numbers remain (91 README lines); written again above.

## Verified sound

| Statement | Instances | Computed, one side | Computed, other side | Result |
|---|---|---|---|---|
| `configurationPermutation` (touched by C01; the action the §IG.5.9 citation fixes) | m=0; m=3, σ=(0 1), τ=(1 2), z=(a,b,c) | m=0: one point. τ·z=(a,c,b); σ·(τ·z)=(c,a,b) | (στ)·z with (σ·z)(i)=z(σ⁻¹i): (c,a,b); with z(σi) instead: (b,c,a) | left action, as README Conventions and §IG.5.9; statement unchanged by the rename |
| `phamInclusion` (touched by C01) | n=0; n=1,k=2; n=1,k=0 | n=0: empty sum 0≠1, fibre and skeleton empty. k=2: fibre {±1}, z²=1 real ≥0, skeleton {±1} | k=0: z⁰=1, fibre ℂ, skeleton ℂ; the retraction theorem assumes positive exponents | inclusion is `Subtype.val`, continuous in each case; unchanged by the rename |
| Contract sentence "Consume §IG.5.9 …" (line 1472) and ownership bullet (line 1356) against the supplier at this head | T=∅, n=0; one-point T, n=2; indiscrete two points, n=2; zero ring | PConf₀(∅) one point; PConf₂(pt)=∅; indiscrete: PConf₂ two indiscrete points, Conf₂ a point; zero ring: R^n one point | §IG.5.9 at this head: "every topological space T, with no separation hypothesis"; "every commutative ring R, including the zero ring"; same Checks | citation resolves; §IG.5.9 text unchanged since `953bb29` |
| Description against the head | "49 gap declarations become ordinary citations"; "No other Lean changes"; table row "InverseGaloisAndArithmeticFundamentalGroups: §IG.1.5, §IG.5.9" | folder diff against `main`: 2 insertions, 2 deletions, the gap contract becomes "Consume §IG.5.9"; no heading or declaration removed | Lean files changed by the pull request: the two the description names (AnalyticNumberTheoryPartI, ArithmeticGaloisRepresentations) | agree |

Rows for untouched statements stand as in the previous review, of `953bb29`.

- **Changed passages:** none in the folder since `953bb29` (0 lines); 0 source locators fall in changed text, and none of the fifteen seeded targets (§§2.3, 3.1, 3.3, 4.2, 5.1, 5.3, 5.4, 6.1, 7.3, 9.2, 9.3, 12.1, 13.3, 15.3, 16.1e) is touched; not reviewed again.
- **Library declarations opened:** 1 (`continuous_subtypeVal` and its deprecated alias, `Mathlib/Topology/Constructions.lean` at the pin). The pins moved since `953bb29` (Lean `v4.36.0-rc2` → `v4.37.0-rc1`, Mathlib `2fd255d` → `f98bd9c`); the four Tau Ceti modules the file imports still exist and load.
- **Citations resolved:** 2 (§IG.5.1 and §IG.5.9 of InverseGaloisAndArithmeticFundamentalGroups at this head; that README changed since `953bb29` in two lines, a Mathlib name in Layer IG.1 and a Tau Ceti file path, neither cited here). Four backticked `ControlData.*` names listed as found nowhere are declared in `Suggested.lean` (lines 357–403).
- **Record:** 16 layers at the merge base and at the head, none removed or retitled; no heading and no Lean declaration removed, added or restated.
- **Dependency check:** `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 14 ``declaration uses `sorry` `` warnings and 2 deprecation warnings (C01); with the rename on a scratch copy, the 14 `sorry` warnings only.
- **Overlaps and outside the folder:** no id this README cites is dropped or defined only by an open revision; the open pull requests that conflict with this one do so in other folders; every file the pull request changes lies in a roadmap folder that is its own.
- **Title and description:** read against the folder's change and the head; no sentence contradicted, nothing about this folder left unstated. The title's "analytic, explicit and Diophantine number theory" is qualified by the description's "chiefly", which covers this topology roadmap's one closed gap.

Overlap check: read TangentialBordism, RealSurfacePeriodIndex, ExponentialSumsAndCircleMethodPartII; the one shared object is configuration spaces, owned by InverseGaloisAndArithmeticFundamentalGroups (§IG.5.1, §IG.5.9), which this roadmap consumes; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage since `953bb29`; largest share BW, about 75 of about 206 locators, unchanged; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 build the Browning–Sawin (2020) stable configuration diagonal from the Church–Ellenberg–Farb (2014) trace formula; Layers 6–13 the real-locus results of Benoist–Wittenberg (2020) and Benoist (2019); Layer 16 Thom's first isotopy lemma after Mather (1970). Rests on the README's Summary and its sources BS, CEF, BW, B19, MATHER.

## Not verifiable

- The end of the pull request's description, beyond the point where the quoted text is cut (in its note on new dependencies between roadmaps).

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning reports a failed build, but the build succeeds: `Suggested.lean` elaborates at the pins with no error, and the check's two hits are deprecation warnings for the renamed lemma `continuous_subtype_val` (lines 63 and 209), which state nothing false and are raised as the small correction C01.

## Source issues

- none

## For the human reviewers

- none
