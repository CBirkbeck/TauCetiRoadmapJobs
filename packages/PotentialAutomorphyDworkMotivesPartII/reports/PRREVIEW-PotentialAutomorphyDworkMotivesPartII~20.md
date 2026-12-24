# Review of PotentialAutomorphyDworkMotivesPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `279a23c`: accepted, with no finding. None of those lines is the pull request's text: the merge of `main` brought a new entry of `PROGRESS.md`, a regenerated `STATUS.md` and the line `core = true` of `metadata.toml`, and left `README.md` and `Suggested.lean` as the previous review read them. Against `main` the folder still differs only by the three "EllipticCurves §3.3" lines of §§9.11–9.13, and §3.3 exists at this head and states what they use. There is one small correction (a supplier contract inherited from `main`) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, §7.12 and the contract with PadicDifferentialEquationsAndRigidCohomology still ask for crystalline companions in "must provide" form, and no roadmap states Abe's theorem

Carried from the previous review; the lines are `main`'s and unchanged. §7.12 (line 1266) "uses the requirement `gap:curve-crystalline-companions` stated in the contract with PadicDifferentialEquationsAndRigidCohomology", and the contract (line 1721) asks that roadmap for a crystalline companion of an irreducible lisse `ℚ̄_ℓ`-sheaf with finite-order determinant on a smooth curve over a finite field. An implementer of §7.12(iii) has no section to build on: PadicDifferentialEquationsAndRigidCohomology has no section on companions at this head.

The repair, in a pull request of its own: state Abe's theorem as a new section at the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.3, with the locator this README already gives through Drinfeld–Kedlaya §5.1 (Abe, Theorem 4.4.1), and cite that section from §7.12's *Needs:* line, its route and the supplier contract. Nothing is asked of this pull request.

## N01 — §3.3 gives the trace criterion and the invariance of the type under field extension, not the step "equal `j`, hence isomorphic over an algebraic closure" that §§9.11–9.12 also use

Carried from the previous review; lines 1517 and 1541 are unchanged. "…has the `j`-invariant of that of `D_v`, hence the same ordinary or supersingular type (EllipticCurves §3.3)" uses two facts, and §3.3 supplies one. The other is Mathlib's `WeierstrassCurve.exists_variableChange_of_j_eq`, with Tau Ceti's `WeierstrassCurve.isSupersingular_variableChange_iff` carrying the type across it (both exist at the pins); naming them beside §3.3 would let a reader find the whole step.

## N02 — Untouched text: `README.md`, the contracts with EtaleCohomologyFoundations and InverseGaloisAndArithmeticFundamentalGroups name three declarations that exist nowhere

Lines 1679 and 1689 write `VanishingCycles.finiteEtaleGaloisCategory`, `VanishingCycles.lisseMonodromyEquiv` and `VanishingCycles.etaleTraceFormulaFinite` in code font and say that the roadmap consumes §F.0.2 "only through these two declarations". No `Suggested.lean` of any roadmap, and neither pinned library, declares them, so a reader who searches for them finds nothing. The text is `main`'s; in a separate pull request, say that they are the names LefschetzPencilsAndVanishingCycles proposes, or cite the sections by title alone.

## Previous findings

- none: the previous review, of `279a23c`, accepted with no finding. Its small correction C01 (the crystalline-companion contract) is C01 above, unchanged; its format note N01 is N01 above, unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| §9.13 "supersingular exactly when `p` divides its trace", cited to EllipticCurves §3.3 | trace `1`, trace `0`; `y² + y = x³ + x` over `𝔽₂` | §3.3 states `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E`; `p ∤ 1`: ordinary; `p ∣ 0`: supersingular; trace `−2`, `2 ∣ −2`: supersingular with nonzero trace | §3.3 states the criterion as §9.13 uses it |
| §9.13 headline `exists_ellipticCurve_frobeniusTrace`, Waterhouse Theorem 4.1 at `q = p` | `p = 2`: `β ∈ {0, ±1, ±2}`; `p = 3`: `β ∈ {0, ±1, ±2, ±3}`; `p = 5`, `β = 5` | `p = 2`: `±1` prime to 2, `0`, `±2 = ±p`, all `≤ 8`; `β = 3`: `9 > 8` excluded. `p = 3`: `±3`: `9 ≤ 12`. `p = 5`: `25 > 20` excluded | every integer with `β² ≤ 4p` is admissible; README and Lean agree |
| §§9.11–9.12 "same `j`, hence the same type (EllipticCurves §3.3)" | two curves over `k(v)` with equal `j` | isomorphic over `k̄` (Mathlib, `IsomOfJ.lean`); type invariant under change of variables and under field extension (§3.3) | holds; the first step is N01 |

The rows of the previous review for untouched statements stand as in that review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.11 | EllipticCurves §3.3 | yes (heading "3.3 The ordinary/supersingular dichotomy", a section this pull request cuts out of Layer 3) | yes: the type is defined over an algebraic closure, hence stable under field extension | the step from equal `j` is N01 |
| 9.12 | EllipticCurves §3.3 | yes | yes, as for 9.11 | |
| 9.13 | EllipticCurves §3.3 | yes | yes: supersingular exactly when the characteristic divides the Frobenius trace | *Needs:* keeps "EllipticCurves Layers 1 and 3", which contains §3.3 |

- Changed since `279a23c`: `PROGRESS.md` (+7), `STATUS.md` (+23, −18), `metadata.toml` (+1, `core = true`, correct for a `math.NT` roadmap); `README.md` and `Suggested.lean` byte-identical. All three files are `main`'s at the merge base `b25317f`: against `main` the folder differs by three README lines.
- Source locators checked against the text: 1 (WATERHOUSE69 Theorem 4.1, printed p. 536, line 619; page 16 of the file is printed 535). Of the seeded sample only 9.13 touches a line the pull request changed; no other sampled target falls in a changed passage.
- Library declarations opened at the pins: `WeierstrassCurve.exists_variableChange_of_j_eq` (Mathlib, `AlgebraicGeometry/EllipticCurve/IsomOfJ.lean`), `WeierstrassCurve.isSupersingular_variableChange_iff` (Tau Ceti, `AlgebraicGeometry/EllipticCurve/Supersingular.lean`), `WeierstrassCurve.frobeniusTrace_eq_card_point` (Tau Ceti, `AlgebraicGeometry/EllipticCurve/PointCount.lean`).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 122 roadmaps, 575 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Citation signs: `signs: 0 problem(s)`. The one supplier gap inherited from `main` is C01.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, nine `declaration uses 'sorry'` warnings and nothing else.
- Outside the folders the pull request owns: only `goals/fingerprint-changes/section-remaining-layers.toml`, its own record. The head merges with `main` without conflict.
- Pull request text against this head: 91 READMEs and 15 `Suggested.lean` files changed against `main`, as the description says; the record holds 2420 editorial and 48 strengthened entries over 86 roadmaps, as it says; its sentence that citations of a single section's object now name that section covers this folder's three lines. No sentence is contradicted by this folder.
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensionsPartII; the self-dual Dwork switch and its pencil data (§§1.1, 6.8, 7.8, 7.10, 9.4) are owned here and consumed by PotentialAutomorphyInfrastructurePartII; nothing else shared. The open pull request #6810 changes this folder and merges cleanly with this head; no open pull request drops an id cited here.

Source independence: changed passages only; the diff since `279a23c` adds no prose to `README.md` or `Suggested.lean`, so 0 passages compared; the three lines the pull request owns change a citation only; largest share Qian (QIAN23/QIAN21); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 9 builds the auxiliary compatible systems for the `p`–`r` switch of Boxer–Calegari–Gee–Newton–Thorne (2023) toward Ramanujan and Sato–Tate for Bianchi modular forms, on the Dwork motives of Qian (2021) and Barnet-Lamb–Geraghty–Harris–Taylor (2011); §9.13 is Deuring–Waterhouse (1969, Theorem 4.1). Rests on the README overview and its sources.

Scope: mainstream mathematics — number theory; headlines stated in Qian (Invent. Math. 231, 2023, pp. 1239–1275, verified at Crossref by its DOI) and Waterhouse (Ann. Sci. École Norm. Sup. (4) 2, 1969, read from the article's own header); no cited source is by the pull request's author; the diff adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds in the pull request's fingerprint-change record: the fingerprint report for this head could not be made, so the entry for this roadmap (three sections, `editorial`) was not checked against computed fingerprints.
- Abe's Theorem 4.4.1 (the companion on a curve, C01): not in the sources held for this roadmap; no line changed since `279a23c` depends on it.
- The venue of Barnet-Lamb–Geraghty–Harris–Taylor (the README gives Publ. Res. Inst. Math. Sci. 47, 2011): read as the author copy only, which prints no journal; not confirmed from the publisher.

## Source issues

- none

## For the human reviewers

- none
