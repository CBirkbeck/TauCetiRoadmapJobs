# Review of EllipticCurvePeriodsAndModularParametrizations (pull request #7171 at c4be794)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `7562b7c` (0 lines), so this round read the pull request's title and description against the head. They now describe this folder's change correctly: one section, §1.7, at the end of Layer 1, and one theorem at the end of `Suggested.lean`, cited by ExplicitConsequencesOfAbc §§7.1 and 10.1. No finding; two small corrections and one format note are carried from the previous review, all about text this pull request does not touch, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README Layer 1, §§1.1–1.3, 1.5 and 1.6 — items the pinned Tau Ceti realises name no declaration

§1.7 starts from the lattice of 1.1, and a reader of 1.1 is not told that the library already has it: the README has no `*In Tau Ceti:*` line, while the pinned Tau Ceti has, among others, `WeierstrassCurve.periodLattice` and `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq` (for 1.1), `WeierstrassCurve.Δ_eq_of_periodLattice_eq` (1.2), `WeierstrassCurve.covolume_variableChange_periodLattice` (1.3), `WeierstrassCurve.covolume_periodLattice_map_conj` (1.5) and `WeierstrassCurve.periodLattice_rectangular_of_pos` (1.6). The previous review lists the eleven names with their files. In a separate pull request, add an `*In Tau Ceti:*` line to each of these items, keeping its statement.

## C02 — Untouched text: README §4.10 rests on `gap:eisenstein-elliptic-unit-inputs`

The roadmap had this gap on main: §4.10 names it on its needs lines and the supplier contracts state it as a contract (the token occurs 9 times at this head), so the CM Iwasawa comparison, the elliptic-unit interpolation and the non-vanishing input rest on statements no section states. In a separate pull request, state the three clauses as new sections at the end of the relevant layer of the supplier the text names and cite them, or state them in §4.10 if they are special to this roadmap.

## N01 — §1.7's route could name the pinned declarations behind three of its steps

The cubic `F_W` is Mathlib's `WeierstrassCurve.Ψ₂Sq`; "its discriminant is `16Δ`" is Mathlib's `WeierstrassCurve.twoTorsionPolynomial_discr`; the substitution `x = t − b₂/12` is Tau Ceti's `WeierstrassCurve.eval_Ψ₂Sq_eq_c₄_c₆`. Naming them on the *Needs:* line would show an implementer that only the change of variables and the degree-2 count remain.

## Previous findings

- The previous report (of `7562b7c`) had no finding (no R01).
- Its C01 (the description did not say what this folder gains) — repaired: "Supplier addition: EllipticCurvePeriodsAndModularParametrizations §1.7, the covolume as an area integral, at the end of Layer 1, with the theorem `covolume_periodLattice_eq_two_mul_integral` at the end of its `Suggested.lean`".
- Its C02, C03 and N01 concern untouched text; the folder did not change, and they are carried above as C01, C02 and N01.

## Verified sound

The pull request's text against this head: the description says the folder gains §1.7 at the end of Layer 1 and the theorem at the end of `Suggested.lean` (the diff against main: 43 README lines and 14 Lean lines added, none removed, one heading and one declaration added); that ExplicitConsequencesOfAbc §§7.1 and 10.1 cite it (their route and *Needs:* lines at README lines 618–622 and 816–820 do, as do the Dependencies of its Layers 7 and 10 and its supplier list); that nothing else in the folder changes (true); and that outside the new roadmap's folder the diff has only this folder's README and `Suggested.lean` (true: the diff against main touches five files, three of ExplicitConsequencesOfAbc and these two). No sentence contradicts the head and no change to this folder is left unstated. The title names only the new roadmap; the description states the supplier addition.

The change outside the folder since `7562b7c` (6 lines of the ExplicitConsequencesOfAbc README: the Formal statements bullet and the source locators of its 7.3 and 8.1) touches no citation of this roadmap; its citations of §§1.1, 1.7, 2.6, 5.1 and 5.2 read as before.

### Adversarial table

The diff since `7562b7c` changes no statement; one row for the statement the changed text cites.

| Statement | Instance | Left side | Right side | Result |
|---|---|---|---|---|
| §1.7 identity `covol Λ(W) = 2∫_ℂ abs(F_W)⁻¹ dλ` | `y² = x³ + 1`, `F = 4z³ + 4`, `Δ = −432 < 0` | real period `∫_{−1}^∞ dx/√(x³+1) = 4.2065463`; hexagonal lattice with `g₃ < 0`, real period `√3`·shortest vector: covol `(√3/2)·ω²/3 = 5.1081157` | own quadrature (polar grids at the roots, inverted radius at infinity): `5.1081095` | agree to 6·10⁻⁶; the wrong reading "real period = shortest vector" would give `15.324` |

The rows for the other statements stand as in the previous review, of `7562b7c`.

No changed section cites another roadmap (the folder has no changed section since `7562b7c`), so there is no table of supplier citations this round; the one of the previous review stands.

- Source locators checked: none; no passage changed, so no target of the seeded sample falls in a changed passage, and §1.7 cites no source.
- Library declarations opened at the pins: none new; the statement of `covolume_periodLattice_eq_two_mul_integral` was read again at this head and is the one the previous review compared.
- Cross-roadmap citations resolved: the 9 passages of ExplicitConsequencesOfAbc that cite this roadmap, read at this head.
- Record: against main, 57 insertions, 0 deletions; the 5 layers keep ids and titles; one heading added (§1.7), none removed.
- Elaboration of `Suggested.lean`: exit 0, 38 `declaration uses sorry` warnings, no other message.
- Dependency check: `depcheck: 47 roadmaps, 168 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check; it notes the bare `import Mathlib` (form, no remark) and the gap inherited from main (C02).
- Overlap check: read EllipticCurveModularity, BianchiModularForms and HeegnerPointEulerSystems on main and WindingQuotientsAndUniformTorsionBounds at its open head, as the previous review did; the overlap report lists no other pull request changing this roadmap, no dropped id and no second adder of §1.7; nothing shared.

Source independence: changed passages only; no passage of the folder changed since `7562b7c`, and §1.7 and its docstring cite no source, so 0 passages had a source text to compare with; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: the period lattice and its covolume enter the Birch–Swinnerton-Dyer period, the Faltings height (Faltings 1983) and Stevens' minimal curve (Stevens 1989); §1.7 is the analytic input of ExplicitConsequencesOfAbc's Szpiro-type bounds for the Faltings height. Rests on the README's summary and references and on the consumer's README.

Scope: mainstream mathematics — §1.7 is the classical identity covol Λ = ½|∫_{E(ℂ)} ω∧ω̄| (Faltings, Invent. Math. 73, 1983; Silverman, AEC, Springer GTM 106, 2009; venues verified via Crossref) written in the x-coordinate through its degree-2 map, derived in the section; no author matches the pull request's.

## Not verifiable

- Faltings 1983 (the Hodge metric as an area integral): paywalled; §1.7 does not cite it, and the identity was checked by its derivation and numerically instead.

Automatic checks set aside as false positives: when the checks are rerun on this folder alone, the check for changes outside the roadmap's folder reports the three files of ExplicitConsequencesOfAbc as "not a supplier addition"; they are the pull request's own new roadmap, which has its own review, and the worker's run, which knows this, passed.

## Source issues

- none

## For the human reviewers

- none
