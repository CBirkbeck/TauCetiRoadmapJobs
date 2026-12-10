# Review of AlgebraicTopologyPartII (pull request #4811 at fac0236)

**Verdict:** accepted

**Summary.** An incremental re-review of the four lines changed since `30ce5e6`: `Suggested.lean` now writes Mathlib's `continuous_subtypeVal` in its two continuity proofs, which repairs the previous small correction; the file elaborates with `sorry` as its only warning and no statement changes. The title and description were read against this head and agree with this folder's change (one closed gap, cited as InverseGaloisAndArithmeticFundamentalGroups §IG.5.9, and the lemma rename). No finding; one small correction (thirteen supplier gaps the roadmap already had on `main` stay declared) and one format note carried over, neither blocking. Nothing is left for a human to decide.

## C01 — Thirteen supplier gaps that the roadmap already had on `main` remain declared

The supplier contracts still ask MotivesAndAlgebraicCycles §§7.6a–7.6b (ten statements, from the free semialgebraic quotient to the Steenrod-conjugated real pushforward), SchemeAndStackFoundations §2.23, AffineMorseLefschetz A4.1, EtaleDualityAndPerverseSheaves §§3.5–3.8 and 6.5, and StableHomotopyKTheory §3.37 for statements those roadmaps do not make, so the targets of Layers 4 and 6–13 that use them rest on text nobody owns yet. This pull request did not introduce them and closed one (the configuration carriers, now §IG.5.9); the count is 13 `gap:` slugs in the README at this head.

The repair is the one used for §IG.5.9: state each as a new section at the end of the supplier's layer and cite it, or state it in this roadmap where it is special to it. It can be a separate change.

## N01 — Untouched text: about a hundred lines of the README still give a line of a text extraction beside the printed locator

For example "MATHER Proposition 10.1, PDF p.29, MATHER line 825" in §16.1d. A reader holding the published text cannot resolve a line of an extraction; the proposition, section or printed page beside each is enough. This pull request did not write them; for a separate change.

## Previous findings

- The previous review (of `30ce5e6`) raised no finding (no R-numbered point), so there is none to account for.
- C01 of that review (small correction) — repaired: lines 63 and 209 of `Suggested.lean` read `continuous_subtypeVal`; no occurrence of the deprecated alias remains in the folder; elaboration gives 14 `sorry` warnings only.
- N01 of that review (format note) — not repaired: the extraction line numbers remain; written again above.

## Verified sound

| Statement | Instances | Computed, one side | Computed, other side | Result |
|---|---|---|---|---|
| `configurationPermutation` (line 63 changed: proof term only) | m=0; m=3, σ=(0 1), τ=(1 2), z=(a,b,c) | m=0: one point, identity. τ·z=(a,c,b); σ·(τ·z)=(c,a,b) | (στ)·z by (σ·z)(i)=z(σ⁻¹i): (c,a,b); the right-action variant z(σi) gives (b,c,a) | left action, as README Conventions and §IG.5.9; elaborated type identical before and after the rename |
| `phamInclusion` (line 209 changed: proof term only) | n=0; n=1,k=2; n=1,k=0 | n=0: empty sum 0≠1, fibre and skeleton empty. k=2: fibre {±1}, each z² = 1 ≥ 0, skeleton {±1} | k=0: z⁰=1, fibre ℂ, skeleton ℂ; the retraction theorem assumes positive exponents | `Subtype.val`, continuous in each case; type `C(phamSkeleton k, fermatFiber k)` unchanged |
| Description sentence on the Lean change | "in five continuity proofs; no statement changes. No other Lean changes" | this folder: 2 replacements; StableHomotopyKTheory `Suggested.lean`: 3 replacements; total 5 | Lean files the pull request changes: 4, the four the description names; 0 declarations added, removed or restated here | agree |
| Title against description | "Close 60" | description: 52 counted in its first paragraph + 8 further in AutomorphicPadicLFunctionsPartII = 60 | supplier table: 19 rows = 18 + PadicMeasuresIwasawaAlgebras, "besides those counted" | agree |

Rows for untouched statements stand as in the previous review, of `30ce5e6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, "Consume §IG.5.9 …" (unchanged since `30ce5e6`; the one citation this pull request adds to the folder) | InverseGaloisAndArithmeticFundamentalGroups §IG.5.9 | yes, heading "IG.5.9 Configuration carriers over arbitrary spaces and rings" at this head | yes: every topological space, every commutative ring including the zero ring, left action | that README is unchanged since `30ce5e6`; its consumer list names this roadmap |

- **Changed passages:** 4 lines, both in proof terms of `Suggested.lean` (lines 63 and 209); no statement, no README line, no source locator and none of the fifteen seeded targets falls in them, so no locator was checked against a source this round.
- **Library declarations opened:** 1: `continuous_subtypeVal`, `Mathlib/Topology/Constructions.lean` at the pin, with `continuous_subtype_val` kept there as a deprecated alias.
- **Citations resolved:** 1 (§IG.5.9, above). Four backticked `ControlData.*` names reported as found in no library are this roadmap's own, declared in `Suggested.lean`.
- **Record:** 16 layers at the merge base and at the head, none removed or retitled; no heading and no Lean declaration removed, added or restated. Folder against `main`: 4 insertions, 4 deletions.
- **Dependency check:** `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration:** `lake env lean` on `Suggested.lean` at this head: 14 ``declaration uses `sorry` `` warnings, no error, no other warning. The automatic checks all passed.
- **Overlaps and outside the folder:** no id this README cites is dropped or defined only by an open revision; the open pull requests that conflict with this one do so in other folders; every file the pull request changes lies in a roadmap folder that is its own.
- **Title and description:** read in full (the live text, including the part after the cut of the quoted copy) against the folder's change and the head; no sentence about this folder is contradicted and no change to it is left unstated. The title's subject, number theory, is qualified by the description's "chiefly".

Overlap check: read TangentialBordism, RealSurfacePeriodIndex, ExponentialSumsAndCircleMethodPartII; the one shared object is configuration spaces, owned by InverseGaloisAndArithmeticFundamentalGroups (§IG.5.1, §IG.5.9), which this roadmap consumes; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the four changed lines are Lean proof terms with no prose; largest share BW, about 75 of about 206 locators, unchanged; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 build the Browning–Sawin (2020) stable configuration diagonal from the Church–Ellenberg–Farb (2014) trace formula; Layers 6–13 the real-locus results of Benoist–Wittenberg (2020) and Benoist (2019); Layer 16 Thom's first isotopy lemma after Mather (1970). Rests on the README's Summary and its sources BS, CEF, BW, B19, MATHER.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
