# Review of BelyiMaps (pull request #4172 at 4e1efbc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `f141f54`. Two sentences move out of the *Prerequisites:* lines of 9.1C and 10.5 into the prose above them, and no statement, heading, layer or Lean declaration changes. The 9.1C sentence is true: none of the AlgebraicCurves items it lists depends on BelyiMaps. The sampled 10.5 locators agree with Köck. There is no finding. There is one small correction: the moved 10.5 sentence says Layer 11 uses 10.5's conjugation, but 11.1 does not list 10.5 among its prerequisites. There are also two format notes on untouched text, carried from the earlier review. None blocks. For the humans, the only open point is that the README's most-cited source, Girondo–González-Diez, could not be read.

## C01 — The moved 10.5 sentence says Layer 11 uses 10.5's conjugation, but 11.1 defines it again and does not list 10.5

This pull request makes the stated needs fix the order of work. Here the one need the sentence describes is now written only as prose, and the place that should carry it does not. In 10.5 (line 4199) the text now reads: "Layer 11 restricts it to `Gal(ℚ̄/ℚ)`, adds nothing to it, and consumes it there". But 11.1 (lines 4376–4391) says "define the conjugate pair", calls it a "New object", and its *Prerequisites:* line lists only Layers 9.1 and 9.8. Layer 11 cites 10.5 nowhere. "Restricts" is also loose: `Gal(ℚ̄/ℚ)` is a quotient of `Aut(ℂ)`, not a subgroup, and 11.1's pairs are over `ℚ̄`. Both sections name the same pinned `TauCeti.AlgebraicBelyiPair.conj` (`TauCeti/FieldTheory/FunctionField/Belyi/GaloisAction.lean`). It is defined once, for any ring isomorphism `σ : k ≃+* k'`, so 11.1 is that one construction taken at `k = ℚ̄`.

The smallest repair has two parts. In 10.5, say "11.1 takes the same construction at the constant field `ℚ̄`, for `σ ∈ Gal(ℚ̄/ℚ)`". In 11.1, add Layer 10.5 to the *Prerequisites:* line. This makes no cycle, because 10.5 needs only 9.1. If 11.1 is meant to stand on its own, drop "and consumes it there" instead. The clause predates this change: at the merge base it stood in 10.5's *Prerequisites:* line.

## N01 — Untouched text: `Suggested.lean` line 11 runs to 128 columns

This line is in the module docstring. Rewrapping it at 100 columns fixes it. Carried from the earlier review.

## N02 — Untouched text: "frozen" LMFDB records, snapshot and schema are never identified (README 3.5, line 1560; Layer 14, lines 5375–5625; twelve times)

Saying once which state of the database is meant would fix this, and so would dropping the word. Carried from the earlier review.

## Previous findings

The earlier review read this folder in another pull request (#3170 at 9552dbc). It had no finding.
- C01 does not apply here: it concerned that pull request's description.
- N01 is not repaired: `Suggested.lean` line 11 still runs to 128 columns. It is in untouched text and is carried as N01.
- N02 is not repaired: the 12 uses of "frozen" remain. They are in untouched text and are carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 9.1C, new sentence: the AlgebraicCurves items listed below rest on nothing in Layers 9.2–14 (line 3528) | AlgebraicCurves on main: §8.1 items 1–2, 12B.0a–b, 12B.0d *Needs:* | needs are Layer 0, §§7.1, 8.1 item 2, 12B.0b, Layers 0, 2, Tau Ceti, Mathlib; BelyiMaps appears only in consumer notes (its lines 2050, 2083) | true |
| 9.1C, the move itself | merge-base *Prerequisites:* line against head | read as needs, "Layers 9.2–14" gave 9.1C → 10.6 → 9.1C; same sentence kept verbatim in prose; no prerequisite dropped | cycle removed, nothing lost |
| 10.5, changed sentence (line 4199) vs 11.1 | 11.1 lines 4376–4391; every "10.5" in the README | 11.1 defines conj over `ℚ̄`, "New object", needs 9.1, 9.8; 10.5 cited only at 4254, 4272, 4311, 4349 (Layer 10) | C01 |
| same, against the pin | `TauCeti.AlgebraicBelyiPair.conj`, `GaloisAction.lean` | `conj (σ : k ≃+* k')`: one construction for all fields; named in both 10.5 and 11.1 | same construction at `k = ℂ` and `k = ℚ̄` |
| 10.5 statement 1 vs Köck (1.4) | `K = ℚ(i)`; `x = π ∉ K` | `ℂ^{Aut(ℂ/ℚ(i))} = ℚ(i)`; the map sending `π` to `−π` over `K` extends, moves `π` | matches Koeck2004 lines 115–117 |
| 10.5 statement 2 vs Köck (1.5) | `U = Aut(ℂ/ℚ)`, `K = ℚ`; `U` = preimage of a dense index-2 `H ≤ Gal(ℚ̄/ℚ)` | first: closed; second: `ℂ^U = ℚ`, no finite `K/ℚ` with `Aut(ℂ/K) ⊆ U` (would make `U` open) | consistent; lines 139–140 |
| 10.5 statement 3 vs Köck (1.6) | `V = Aut(ℂ/ℚ(i))`; `V` = preimage of dense index-2 `H` | `[ℚ(i):ℚ] = 2 = [U:V]`; non-closed: `ℂ^V = ℚ`, `1 < 2` | equality needs `V` closed, as stated; lines 146–149 |
| 10.5 moduli field vs Köck (2.1) | `F = ℂ(z)`, `t = zⁿ` | every `σ` gives an isomorphic pair: `U = Aut(ℂ)`, `M(F,t) = ℚ = M(F)`; Köck's square `t ∘ f_σ = Proj(σ) ∘ t^σ` | matches lines 257–270; `M(F) ⊆ M(F,t)` as stated |
| 10.5 conjugation direction | `K ⊗_{ℂ,σ} ℂ → K`, `k ⊗ c ↦ k·ι(σ⁻¹c)` | well defined; new structure map `ι ∘ σ⁻¹`; Köck (1.2) uses `σ⁻¹(fᵢ)` | "precomposed by `σ⁻¹`" correct |
| Headline 13.5 `faithfulSMul_absoluteGaloisGroup_isoClass` | elaborated type | `FaithfulSMul Gal(AlgebraicClosure ℚ/ℚ) (IsoClass (AlgebraicClosure ℚ))`, `sorry`; unchanged since the merge base | elaborates |
| Description, BelyiMaps bullet | diff of the folder | §§9.1C, 10.5: a negation and a consumer note leave *Prerequisites:*; no section renumbered, no statement dropped | accurate |

The rows of earlier reviews stand for the untouched statements; the diff changes no statement and no Lean declaration, so the downstream-use and padding probes were not rerun.

- Source locators checked against the text: 4 (Köck (1.4), (1.5), (1.6), (2.1); Koeck2004 lines 115–117, 139–140, 146–149, 257–270, arXiv math/0108222v2).
- Library declarations opened at the Tau Ceti pin `2fd255d`: `TauCeti.AlgebraicBelyiPair.conj` and `IsoClass.conj` (`GaloisAction.lean`), `IsoClass.fieldOfModuli` and `curveFieldOfModuli_le_fieldOfModuli` (`FieldOfModuli.lean`).
- Cross-roadmap citations resolved: AlgebraicCurves Layers 0 and 6, §8.1 item 2, 12B.0a, 12B.0b, 12B.0d (main). FuchsianOrbifolds Layer 5 and AlgebraicTopology Stage 1 (§§1.1–1.6) are unaffected by this pull request's edits to those folders.
- Automatic checks: all passed; none set aside.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings (lines 113, 128) and nothing else.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: all 15 layers of the merge-base README are kept, none retitled; no heading or Lean declaration is removed or added. No file outside the folders this pull request owns is changed.
- Other open pull requests on this folder: #4186, #4189, #4349, #4355 and #4396 already carry this change, and #1791 merges cleanly. Seeded sample: only "Full faithfulness, as a finite-cover producer here" (9.1C), "The group-theoretic input" and "The moduli field of a pair" (10.5) meet the change, and all three were checked. The other sampled targets lie outside it.

Overlap check: read GroupActionsOnRiemannSurfaces (main and its open heads), NoncongruenceModularForms (main) and ProfiniteArithmetic. Nothing is shared with the changed passages. The first two consume BelyiMaps (Layers 0–1, 5–6, §5.8, 4.6); ProfiniteArithmetic supplies `ẑ` to Layers 12–13. The change adds no object.

Source independence: changed passages only. 4 passages compared (10.5 statements 1–3 and the definition of `M(F, t)`) with 1 source (Koeck2004). The longest shared run is four words ("then U is closed"), which the statement forces. The two moved sentences cite no source. No layer is added, removed or reordered, so the arrangement was not compared. The largest share of the README's source mentions is Girondo–González-Diez (20 mentions, against 12 for Köck); it was not read.

Research link: Layer 10 is Belyi's theorem by Köck's route (Köck 2004, (2.2), (3.3)), and Layer 11 covers fields of moduli and of definition (Couveignes 1994). Layers 12–13 cover the outer Galois action on the three-point π₁ (Szamuely 2009, §4.7) and its faithfulness on dessins (Girondo–González-Diez 2012). This rests on the README's References.

## Not verifiable

- Girondo–González-Diez 2012: no legal copy. The changed passages do not cite it.

## Source issues

- none

## For the human reviewers

- **Not tested.** Girondo–González-Diez 2012 is the README's most-cited source (20 mentions) and could not be read. The changed passages do not cite it, so the wording and arrangement checks were not run against it.
