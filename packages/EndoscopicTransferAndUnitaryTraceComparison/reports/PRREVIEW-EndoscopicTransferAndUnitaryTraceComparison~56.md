# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #9283 at c517d1b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `3c75d60`: the `*In Tau Ceti:*` line added to §1.1. It repairs the one small correction of the previous review: all five declarations it names exist in the pinned Tau Ceti under exactly those names and are the objects §1.1 describes. The title and description were read against this head and nothing in them is contradicted. Accepted with no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its one small correction is accounted for here.

- C01 — repaired: "*In Tau Ceti:* `TauCeti.CrossedModule.H0`, `TauCeti.CrossedModule.H0.ofFixedPoints`, `TauCeti.CrossedModule.H0.toH1`, `TauCeti.CrossedModule.H1`, `TauCeti.CrossedModule.H1.ofH1`." (README line 57, after the sources of §1.1). The repair introduced no new problem.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 record line: `TauCeti.CrossedModule.H0` and its product | README product `u″_σ = (h′⁻¹·u_σ)u′_σ` against the pinned `Mul` on `ZeroCocycle` | pin: `elem := z.elem * z'.elem`, `toFun g := M.act z'.elem⁻¹ (z.cocycle g) * z'.cocycle g`; `∂(u″_σ) = h′⁻¹(h⁻¹σ(h))h′·h′⁻¹σ(h′) = (hh′)⁻¹σ(hh′)` | same product; `H0` carries a `Group` instance | none |
| 1.1 record line: `H0.ofFixedPoints` | `h, h′ ∈ H^Γ` | README: `(h,1)(h′,1) = (hh′,1)`; pin type `FixedPoints.subgroup G H →* H0 G M` | a homomorphism on both sides | none |
| 1.1 record line: `H0.toH1`, `H1`, `H1.ofH1` | README says pointed-set maps that need not be homomorphisms | pin: `toH1 : H0 G M → NonabelianH1 G T`, `ofH1 : NonabelianH1 G H → H1 G M`, plain functions; `H1` a `Type`, with `ofH1_one` | agree: no homomorphism claimed in the library either | none |

The rows of the previous review for the untouched statements of §1.1 and for §1.5 stand as in the previous review, of `3c75d60`.

- Library declarations opened at the pinned Tau Ceti (`f98bd9c`), modules `TauCeti.RepresentationTheory.Homological.ContCohomology.Nonabelian.CrossedModule.H0` and `.H1`: `ZeroCocycle` product, `H0`, `H0.ofFixedPoints`, `H0.toH1`, `H1`, `H1.ofH1`: 6 opened, 5 named by the README, all found under the names given.
- Source locators: the diff adds none; no seeded target lies in the changed passage. Cross-roadmap citations: the diff adds none (the `*Needs:*` line of §1.1 is unchanged).
- Automatic checks: all passed. Dependency check: `depcheck: 160 roadmaps, 869 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19d1e784e0d3 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: exit 0, no messages; the file declares nothing.
- Fingerprints: one unit, §1.1, recorded `strengthened` and read so by the check (`7910f062632e` → `851b88d6b5c6`); right, since against `main` the section gains the `H⁰` group law for every crossed module and two Checks. No unit is recorded `editorial`.
- Record: no heading, layer or declaration removed against the merge base; nothing changed outside the folder but the pull request's own fingerprint record. `metadata.toml` has `core = true`.
- Pull request text against the head: the title, "Only §1.1 of the README changes; `Suggested.lean` is untouched", the three bullets of "What changes" (the bullet, two Checks, the record line with its five names) and "§1.1 is recorded as strengthened" all agree with the 5 insertions and 1 deletion against `19d1e78`. No sentence contradicted, no change left unstated.
- Overlaps: no cited id dropped or defined only by an open revision; two other open pull requests change this README, one merges cleanly and the description's merge-order paragraph names the other with the rebase rule.

Overlap check: read IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII, AutomorphicSpectralTheory; nothing shared (none states crossed-module cohomology; SchemeAndStackFoundations §1.24 owns the crossed module, this §1.1 its Galois cohomology).

Filed text: none found.

Source independence: changed passages only. 1 passage (the record line) compared with 0 sources: it is a list of library names and has no source wording to share. Largest share as the earlier review counted: Shin, 29 of 474 linked citations. Arrangement not compared: no layer added, removed or reordered.

Research link: Layer 1's crossed-module and abelianized Galois cohomology is the input of Labesse (1999, §1) and Kisin's (3.2.7), feeding the roadmap's fundamental lemma and unitary trace comparison; from the README's statement of purpose and the two texts read.

Scope: mainstream mathematics — the change is a correction adding no target or source; §1.1 rests on Labesse, Astérisque 257 (1999), read on Numdam, and Kisin, read from the author's page (its journal not verified this round). No cited author matches the pull request's author.

## Not verifiable

- `TauCeti.CrossedModule.TwoTermComplexExample.ofH1_mk_sign_mul_self_ne`, which the description says the library proves at a later commit, is not in the pinned Tau Ceti; the README does not name it, and the counterexample was recomputed by hand in the previous review.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
