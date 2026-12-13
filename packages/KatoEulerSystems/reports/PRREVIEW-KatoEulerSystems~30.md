# Review of KatoEulerSystems (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `9df4214`, and a reading of the pull request's title and description against this head. The change rewrites three citations of ModularCurves in the *Needs:* lines of 0.1, 0.2 and 4.7 from former lettered labels to the section numbers the headings carry (`§§2A, 5B` to `§§2.1, 5.2`, `§5B` to `§5.2`, `§2E` to `§2.5`); each new number is the section the old label named, and each states what the citing section uses. There are no findings and no small corrections; two format notes, neither blocking. Nothing is left for a human to decide.

## N01 — In 4.10 "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

In the proof of 4.10 (line 1623), "lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would read unambiguously as "lowers the Frobenius weights by `2r`". Carried from the two previous reviews; the sentence is unchanged.

## N02 — The same ModularCurves sections are now cited under two labels

The three changed *Needs:* lines cite `ModularCurves` §§2.1, 2.5 and 5.2, while four untouched passages cite the same sections by their former labels: the Conventions (line 139, `§5B`), the *Needs:* line of 0.3 (line 353, `§§2A, 5B`), the text of 4.7 (line 1573, `§2E`, eleven lines above a *Needs:* line that now says `§2.5`) and the *Needs:* line of 4.8 (line 1680, `§2E`). The former labels still resolve, through the table "Labels used by other roadmaps" of ModularCurves (2A is 2.1, 2E is 2.5, 5B is 5.2), so no citation is broken; one form throughout would spare a reader the lookup.

## Previous findings

The previous review had no findings (R) and no small corrections; its one format note is accounted for here.

- N01 — not repaired: "The twist by r shifts the degrees by `−r` and lowers the weights by `2r`" stands at line 1623; written again above as N01.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 0.1 *Needs:* `ModularCurves` §§2.1, 5.2 (was §§2A, 5B) | ModularCurves label table; headings at this head | table: 2A → 2.1, 5B → 5.2; headings "2.1 Group homomorphisms, multiplication maps, and their degree", "5.2 Full ordered bases and fixed pairing" | same sections; multiplication by an integer and the full-level basis are what 0.1 uses |
| 0.2 *Needs:* `ModularCurves` §5.2 (was §5B) | same table; Check of 0.2 at N = 5 | 5B → 5.2; `(1/5,0)·[[1,1],[0,1]] = (1/5,1/5)`, `(1/5,1/5)·diag(2,1) = (2/5,1/5)`, product `[[2,1],[0,1]]` gives `(2/5,1/5)` | same section; row action on the ordered basis of §5.2, right action as stated |
| 4.7 *Needs:* `ModularCurves` §2.5 (was §2E) | same table; p = 5 | 2E → 2.5, "Cartier–Nishi duality and the Weil pairing"; det of `[[1,x],[0,1]]` is 1, so it lies in `ρ⁻¹(SL₂(ℤ_5))` as Rubin's proof of III.5.8 uses | same section; the Weil pairing is what the cyclotomic-kernel sentence uses |
| 0.2, Kato 1.6 and Lemma 1.7(2), p. 123 (seeded sample, in a changed section) | locator | 1.6: left action of `GL₂(ℤ/N)` on `Y(N)`, constants by `det`; 1.7(2): product over `(α′,β′)` with `aα′ = α`, `aβ′ = β`, c prime to a and the orders; printed p. 123 | supports the statement |
| 4.7, Rubin III.5.6, III.5.8, III.5.9, III.5.10 (seeded sample, in a changed section) | locator | 5.8(i): non-CM gives `Hyp(ℚ_∞,V)` and finite H¹; (ii): surjective gives `Hyp(ℚ_∞,T)`; proof by the Weil pairing and `SL₂`; 5.9 almost all p; 5.10 CM excluded | supports the statement; the README's restriction of the vanishing to odd p is narrower than 5.8(ii) and was passed before |

The rows of the previous reviews for untouched statements stand as in the previous review, of `9df4214`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PadicFamilies §4.0.1 | yes | yes: theta unit with smoothing parameter c, its characterisation by divisor and isogeny norm, smoothed Siegel units | "Geometric classes, moments and norm relations" |
| 0.1 | ModularCurves §2.1 | yes | yes: homomorphisms and multiplication by an integer, with its degree | former label 2A |
| 0.1 | ModularCurves §5.2 | yes | yes: full ordered bases with fixed pairing, `Y_full(N)` | former label 5B |
| 0.1 | ModularCurvesPartII §3.14 | yes | yes, as in the earlier reviews; statement unchanged since | "Open modular uniformization with the specified level" |
| 0.1 | ModularCurvesPartII §§8.1–8.5 | yes | yes, as in the earlier reviews; headings 8.1–8.5 present | generic models, component fields, level compatibility |
| 0.2 | PadicFamilies §4.0.1 | yes | yes: the isogeny norm of the theta unit | |
| 0.2 | ModularCurves §5.2 | yes | yes | former label 5B |
| 0.2 | ModularCurvesPartII §5.12 | yes | yes: the determinant map to the constant field | "The cyclotomic structure of `X_H`" |
| 0.2 | ModularCurvesPartII §5.15 | yes | yes: the action `c_g` of `GL₂(Ẑ)` on the coarse curves; the right-label convention itself is in that roadmap's Conventions | untouched sentence, passed before |
| 4.7 | NoncommutativeAndEquivariantIwasawa §4.0 | yes | yes: image open in `Aut_ℤ_p(T_pE) ≅ GL₂(ℤ_p)` for non-CM E | "Local elliptic image theorems" |
| 4.7 | AdelicImagesAndModularCurves §4.3 | yes | yes: surjectivity for all but finitely many primes | "Surjectivity for almost all ℓ" |
| 4.7 | ModularCurves §2.5 | yes | yes: the Weil pairing into `μ_N` and its perfection | former label 2E |
| 4.7 | EllipticCurves Layers 4 and 6 | yes | yes, as in the earlier reviews | local theory; Mordell–Weil |
| 4.7 | EllipticCurveModularity R29.4–R29.6 | yes | yes: Euler factors, parametrisation, modularity | consistency remark only |

- Source locators checked against the text: 6, in the two sampled sections whose *Needs:* line changed (Kato2004 1.6 and Lemma 1.7 at Kato2004 lines 271–300, printed p. 123; Rubin2000 III.5.6, 5.8, 5.9, 5.10 at Rubin2000 lines 2279–2321).
- Seeded sample: 0.2 and 4.7 lie in the changed passages and were checked; the other thirteen targets neither lie in nor cite the changed lines.
- Cross-roadmap citations resolved at this head: 14 in the three changed *Needs:* lines (table above); the four remaining former labels of ModularCurves (lines 139, 353, 1573, 1680) resolve through that roadmap's label table.
- Record: against the merge base no layer or item of this README is removed or retitled; the three changed lines came with the merge of `main` and are not part of this pull request's own change to the folder, which stays at 74 insertions and 11 deletions. No file outside the pull request's own folders changes against `main` (24 READMEs and 4 Lean files at this head).
- Title and description against this head: the sentences on this folder (the new §4.10 cited from §7.9, EllipticCurveModularityPartII a consumer and not a supplier, the scope sentence on §2.0, the two contracts left declared on this roadmap) agree with the head; the renumbered citations need no mention, being `main`'s. The description names the conflicting open revision of this roadmap with its order ("whichever of the two merges second is rebased on the first") and the second adder of SmoothRepresentationsOfLocalGroups §SR.5.4 ("the second to merge renumbers its addition and its citations"). Its count of five changed Lean files describes a later head of the pull request than the one read here, which changes four; it concerns another folder.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the diff): only `declaration uses sorry`, at lines 50 and 75; the three elaborated signatures agree with 7.3 and 7.9 as before.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared. The open pull request that gives Kato's reciprocity law a layer of this roadmap still conflicts with this head in this README and in EllipticCurveModularityPartII; the description states the order.

Source independence: 3 passages compared with 2 sources (changed passages only: the three *Needs:* lines are lists of section numbers with no counterpart in a source; the statements of 0.2 and 4.7 beside Kato2004 1.6–1.7 and Rubin2000 III.5.8), none shared; largest share Kato2004, the large majority of the README's locators. Contents not compared: the diff adds, removes and reorders no layer.

Research link: 4.10 is the local input (Kato 2004, Proposition 14.12) to the finiteness of Bloch–Kato Selmer groups in 7.9; CMRankZeroConverse uses it toward the rank-zero p-converse of Burungale–Tian (2025), cited in this README. Rests on the README and Kato2004 §14.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
