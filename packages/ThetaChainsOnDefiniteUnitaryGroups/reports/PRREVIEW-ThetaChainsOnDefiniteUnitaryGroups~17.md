# Review of ThetaChainsOnDefiniteUnitaryGroups (pull request #3027 at 9b33c79)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `61d121e`: in the `*Needs:*` line of 2.6 the citation "ImaginaryQuadraticClassNumber H3.1" now reads "ImaginaryQuadraticClassNumber §3.1", which is the id the heading of that section carries and the section that states what 2.6 (a)(ii) uses. There is no finding. Two format notes remain (the same citation still under its former label in two other places; topical `*Sources:*` lines), neither blocking, and one question to the author is repeated; nothing new is left for a human beyond the standing facts at the end.

## N01 — The same section is still cited as "H3.1" in two other places

The route of 2.6 (line 1163, "ComplexMultiplicationAndExplicitReciprocity §3.2 and ImaginaryQuadraticClassNumber H3.1") and the supplier contract (line 2978, "- H3.1 (the imaginary-quadratic CM dictionary …)") keep the former label, while the `*Needs:*` line of 2.6 now says §3.1. Both resolve, since Convention 9 of ImaginaryQuadraticClassNumber maps H3.1 to §3.1, but a reader meets two ids for one section inside one unit. Writing §3.1 in both places would make them agree.

## N02 — Several `*Sources:*` lines still name topics rather than sources

"*Sources:* (construction)" (line 479), "(divisibility of `ℚ̄^×`)" (1928), "(Minkowski; composition)" (2562), "(finite Fourier analysis)" (2634) and "(stabiliser denominators)" (2825) read better with the source named, for example "*Sources:* Minkowski's bound (Serre, §1.1, Theorem 1)".

## Questions for the author

- The method label of 3.7 says that the identities it describes "are the statements of [FormalProof], at level `0`", but 3.7 names no file or declaration of the formal proof, unlike the other sections. Which declarations are meant? Without a name I could not find them in the source. (Asked in the two previous reviews; 3.7 is unchanged.)

## Previous findings

- The previous report had no finding (no R-numbered remark). Its small correction and note, for the record:
- C01 (description silent on the move of the label of a character to FiniteReductiveGroups §5.2) — repaired: the description now says "It defines the label of a character in §5.2 (on `main`, §5.7) … ThetaChainsOnDefiniteUnitaryGroups 2.9a cites it there."
- N01 (topical `*Sources:*` lines) — not repaired: written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed (README side / other side) | Result |
|---|---|---|---|
| 2.6 `*Needs:*`: "ImaginaryQuadraticClassNumber §3.1" | supplier README at this head | heading "### 3.1 Modular functions and the imaginary-quadratic CM dictionary" exists; Convention 9: "H3.1 … are now §§3.1 …"; same subject as the former label | resolves |
| 2.6 (a)(ii), generation of `K(n)` by level-`n` values, against the supplier's finite-level reciprocity and degree `[K_(N) : H_K]` | `K = ℚ(i)`, `N = 2`; `2` inert, `D ≠ −3`; `D = −3`, `N = 2` | `ℚ(i)`: `#(𝒪_K/2)^× = 2`, unit image `{1, i}` of order 2, degree 1, ray class number `1·2/(4/2) = 1`; inert: `3/1 = 3`; `D = −3`: `3/3 = 1` | agree |
| 2.6 route, `K(n)·E ⊂ E(N)` for `n ∣ N` (the sentence after the citation in the route) | `E = K`, `n = N`; `α ≡ 1 mod^× N𝒪_E` | `E = K`: `K(n) ⊂ K(N)`, equality at `n = N`; conjugates of `α` over `K` are `≡ 1`, so `N_{E/K}α ≡ 1 mod^× n𝒪_K` | holds |

The rows for the statements the change does not touch stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.6 | ImaginaryQuadraticClassNumber §3.1 | yes | yes | the CM dictionary (`H_K = K(j(τ_D))`, the action of `Pic(𝒪_K)`) and the finite-level reciprocity action on level-`N` values, with the kernel the image of the units; the changed citation |
| 2.6 | ComplexMultiplicationAndExplicitReciprocity §§3.2, 4.3 | yes | yes | unchanged; §3.2 "Regular level values and exact generation", §4.3 present |
| 2.6 | ShimuraVarieties §5.9 | yes | yes | unchanged; "CM ideal reciprocity with prime generation" |
| 2.6 | EllipticCurves Layer 4; SlopesOfHermitianVectorBundles §3.5 | yes | yes | unchanged; as resolved in the earlier reviews |
| 2.6 | FrobeniusRestrictedRieszSums §0.1 | yes | yes | unchanged; "0.1 Abelian CM hosts" defines the host `E ⊃ K`, `G`, `c`, `F = E⁺`, `f`, `Φ` that 2.6 builds its fields over |
| 2.6 | ClassFieldTheory §13.1 | yes | yes | unchanged; "13.1 Class fields and the global comparisons" names all six declarations; `rayClassField`, `gal_rayClassField_equiv_rayClassGroup`, `isAdmissibleModulus_iff_le_rayClassField`, `mem_support_of_ramified`, `isPrincipal_map_hilbertClassField`, `count_relDiscr_eq_finsum_abelianConductor_exponent` found in the pinned Tau Ceti |
| 2.6 | NumberFieldArithmetic §§6.4, 4.2 (Completed) | yes | yes | unchanged; §6.4 states `e ≤ v_P(𝔡) ≤ e − 1 + v_P(e)` in the wild case and `v_P(𝔡) = e − 1` in the tame one; §4.2 has the multiplicativity of `relDiscr` in a tower |

- Source locators checked against the text: none new; the change adds no locator and falls in none of the sampled sections (2.6 is not among them; their locators stand as verified in the earlier reviews).
- Library declarations opened: none; the change names none.
- Cross-roadmap citations resolved at this head: the changed one (ImaginaryQuadraticClassNumber §3.1, lines 636–717 of that README) and the four neighbouring ones of the same `*Needs:*` line; the two remaining "H3.1" citations (lines 1163, 2978) resolve through Convention 9 of the supplier.
- Origin of the change: the line is the one main carries; the folder's difference from main is unchanged in substance (580 lines, 0 headings removed, 7 added, no Lean declaration changed).
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gave no message; the file declares nothing and is unchanged, so there is no signature to compare and no declaration to probe.
- Overlap check: read ThetaChainsAndFrobeniusPrimeSums, RowTowerAndRallisIdentities, GluedTargetAndDivisionInequality, SeesawForThetaChains, LocalGainOfThetaChains, CongruenceModulesOfThetaLifts; nothing shared. No open pull request changes this folder or drops an id it cites; two ids this pull request adds to AlgebraicModuliForArithmeticGeometry (§7.10.3) and AutomorphicLFunctionsAndLocalFactors (§AL.3.9.7) are also added by other open pull requests (the second to merge renumbers its addition and its citations), neither cited from the changed passage.
- The pull request's text: read against this head; the description names the move of the label of a character, and the changed line needs no sentence, being main's own.
- Source independence: changed passages only; 0 passages of prose changed (the change replaces one section id), so none to compare with a source; largest share [FormalProof], 94 file-and-declaration locators; arrangement not compared, since the change adds, removes and reorders no layer.
- Research link: the chain lift, its source lattices and its top period are steps of Alpöge's formal proof of GRH for Dirichlet L-functions (2026; README summary and `Announcement`), built on Gross's algebraic modular forms (1999), theta correspondence for compact pairs (Kashiwara–Vergne 1978, Howe 1989) and Shimura's CM theta functions (1976). Rests on the README.

## Not verifiable

- The claim that [FormalProof] uses 3.1e (a), (b) "for the consistency 3.1d (o)": untouched; not traced in this round either.
- Gras and Munnier 1998, Green 1980, Shimura 1976, Mumford 1970, Howe 1989, Weil 1955, Gross 1999, Kashiwara–Vergne 1978, Bannai–Kobayashi 2010, Amir-Khosravi 2018: origins of sections the change does not touch; not read in this round.

## Source issues

- none

## For the human reviewers

- Neither decision recorded for this pull request concerns this folder: it removes, moves and renumbers no section, so none was applied.
- The source with the largest share of locators, [FormalProof], is a Lean formalisation in a public repository announced in 2026 (`Announcement`), not a refereed publication; 3.1e and 3.1f have no other source.
- [FormalProof] was read from the operator's copy of the public repository, which states no licence. The README cites file paths and declaration names only.
