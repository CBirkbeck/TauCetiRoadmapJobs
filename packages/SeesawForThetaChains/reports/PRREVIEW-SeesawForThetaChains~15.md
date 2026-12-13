# Review of SeesawForThetaChains (pull request #3027 at 9b33c79)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SeesawForThetaChains/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `f0da4ff`: the `*Needs:*` lines of 6.8 and 6.11 now write the roadmap's own sections as `§§6.2–6.7` and `§§6.2–6.10`, set off by semicolons from the supplier citations; no statement, heading or Lean declaration changed. The previous review had no finding and this change introduces none; every supplier section the two lines cite exists at this head and states what is used. Accepted, with no small correction and three format notes (two carried, one new), none blocking. Nothing is left for a human to decide beyond the standing questions of scope and licence about the formal proof.

## N01 — At 6.3, 6.4, 6.6, 6.10 and 6.13 the label `*Sources:*` is followed by a topic in parentheses and no source

For example "*Sources:* (Kudla's seesaw)." at 6.3 (line 213), likewise lines 229, 265, 339 and 393; the works are in the origin lines. The parenthesis could be dropped, or the works named there.

## N02 — The origin labels of 6.2c, 6.3, 6.4, 6.9 and 6.10 name works without a theorem or page

Gan–Gross–Prasad (2012), Kudla (1984), Mœglin–Vignéras–Waldspurger (1987), Howe (1979), Weil (1964), Kashiwara–Vergne (1978) and Gross (1999); 6.2a, 6.2b and 6.2d give theorem numbers. Would add the locators.

## N03 — Seven other `*Needs:*` lines still write this roadmap's own sections as bare numbers after a supplier's name

6.8 and 6.11 now separate them ("RowTowerAndRallisIdentities §5.2; §§6.2–6.7"), but 6.4, 6.5, 6.6, 6.7, 6.12, 6.14 and 6.15 (lines 229, 249, 265, 285, 379, 414, 441) keep the older form, for example "RowTowerAndRallisIdentities §5.4, 6.6, 6.7, 6.8, 6.10, 6.11" at 6.12, which can be read as sections 6.6 to 6.11 of that supplier. The form of 6.8 and 6.11 would suit all of them.

## Previous findings

- The previous review raised no finding (no R-numbered point) and no small correction. Its format notes:
- N01 — not repaired: "*Sources:* (Kudla's seesaw)." and four like it; written again above.
- N02 — not repaired: the origin labels named are unchanged; written again above.

## Verified sound

| Statement | Instances tried | Values computed (README / supplier) | Result | Change |
|---|---|---|---|---|
| 6.8 `*Needs:*`, "§§6.2–6.7" | the route's own-section uses | route applies 6.4, 6.5, 6.6, 6.7 after the normal form, in the setting of 6.2/6.3; range 6.2–6.7 covers 6.2, 6.3, 6.4, 6.5, 6.6, 6.7 / same range as at `f0da4ff` | agrees | none |
| 6.11 `*Needs:*`, "§§6.2–6.10" | the route's own-section uses | route names 6.2, 6.3, 6.8, 6.9, 6.10 and the laws of 6.5; all inside 6.2–6.10 / same range as at `f0da4ff` | agrees | none |
| 6.11 route, identity cited to RowTowerAndRallisIdentities §5.4 | the constant `c_I(j)(ξ)` | README: theta integral with the row-type test vector equals `c_I(j)(ξ)·io_j(ξ)` on forms of row type level / §5.4: `∫ conj θ_j·F = c_I(j)(ξ)·(io_j F)(…)`, for `F` of level `(P_1, χ_{P_1})` | agrees | none |
| 6.8 (a), data cited to RowTowerAndRallisIdentities §5.2 | row test vectors, descent | §5.2 fixes the Weil data and test vectors of the row steps and defines `io_j(ξ)` as the theta integral against the conjugate kernel, adjoint `Θ_j` / README uses exactly these | agrees | none |

The rows of the previous review for the untouched statements stand as in that review, of `f0da4ff`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.8 | ThetaChainsOnDefiniteUnitaryGroups §2.9 | yes | yes | the level structure, the unramified places, the rule for the characters |
| 6.8 | ThetaChainsOnDefiniteUnitaryGroups §2.9a | yes | yes | levels at the type primes |
| 6.8 | ThetaChainsOnDefiniteUnitaryGroups §2.9b | yes | yes | levels at the level primes |
| 6.8 | ThetaChainsOnDefiniteUnitaryGroups §2.9c | yes | yes | levels and test vectors at the twist places |
| 6.8 | ThetaChainsOnDefiniteUnitaryGroups §3.2 | yes | yes | the step of the chain and its finite data (column test vectors) |
| 6.8 | ThetaChainsOnDefiniteUnitaryGroups §3.3 | yes | yes | the step as a class-set theta lift with its test vectors |
| 6.8 | RowTowerAndRallisIdentities §5.2 | yes | yes | row test vectors, Weil data, descent `io_j(ξ)` |
| 6.11 | RowTowerAndRallisIdentities §5.2 | yes | yes | descent and up-lift of a row step, archimedean intertwiner `I^∞_j` |
| 6.11 | RowTowerAndRallisIdentities §5.4 | yes | yes | the identity with `c_I(j)(ξ)` on forms of row type level |
| 6.11 | AutomorphicFormsOnReductiveGroups §2.1 | yes | yes | density of compact-finite vectors (`compactFinite_dense_locallyConvex`) |
| 6.11 | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes | smooth Fréchet representations, Casselman–Wallach globalization |

- Source locators checked against the text: 0 (the change adds or alters no locator; the seeded sample falls in the changed passages only through the two `*Needs:*` lines of 6.8 and 6.11, which carry no source locator of their own beyond unchanged [FormalProof] names).
- Cross-roadmap citations resolved at this head: 11 (the table above). ThetaChainsOnDefiniteUnitaryGroups, RowTowerAndRallisIdentities and AutomorphicFormsOnReductiveGroups changed since `f0da4ff`, by citation renumberings outside the cited sections and, in RowTowerAndRallisIdentities §5.2a, the generality of a contract; §§2.9–2.9c, 3.2, 3.3, 5.2, 5.4, 2.1, 2.7 keep their numbers and subjects.
- Record: no heading added, removed or renumbered against the merge base or against `f0da4ff`; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing (its docstring names the headlines as not statable), so no `#check` comparison and no one-tactic probe applies.
- Automatic checks: all passed.
- The pull request's text: its part 2 (origin and method labels, section numbers unchanged) still describes this folder; the change since `f0da4ff` alters nothing it states.

Overlap check: read RowTowerAndRallisIdentities, ThetaChainsOnDefiniteUnitaryGroups and ThetaLiftsForDefiniteUnitaryGroups; nothing shared: the change adds no object, and no open pull request other than this one changes the folder or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 0 sources (the two changed lines alter punctuation of citations only and carry no prose from a source); largest share [FormalProof], about 70 of 83 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 of the chain in Alpöge's formal proof of GRH for Dirichlet L-functions (Announcement, 2026). Its unfoldings 6.2a–6.2d are unitary forms of the Bessel/Fourier–Jacobi exchange under theta lifts of Wang (2025, Theorem 4.5) and Furusawa–Morimoto (2025, Proposition 3.1), used for Gan–Gross–Prasad; rests on the README's origin labels and the two papers as read.

## Not verifiable

- Journal data and printed numbering of Wang (J. Number Theory 271, 2025) and Furusawa–Morimoto (Math. Ann. 391, 2025): only the arXiv versions were read, by an earlier review.
- The works named without a locator in the origin labels of 6.2c, 6.3, 6.4, 6.9 and 6.10: not opened, there being no locator to check.

## Source issues

- none

## For the human reviewers

- Scope: the main source is [FormalProof], an unrefereed Lean development announced on 20 November 2026 (Announcement); published sources are named for 6.2a–6.4, 6.9 and 6.10 (Wang 2025, Furusawa–Morimoto 2025, Kudla 1984, Gross 1999, among others).
- Licence: the family index says the formal proof was published without a licence; this README cites its file paths and declaration names only, with no text.
- Decisions: neither recorded decision bears on this folder, which removes no section and hands none to another roadmap.
