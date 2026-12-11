# Review of SchurWeyl (pull request #5317 at 3b74168)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 64 lines changed since `5c5a00d`, together with the title and description as they now stand. The rule of §7.10 is now stated over Tau Ceti's count of Littlewood–Richardson tableaux, its route closes on pinned declarations alone, and `stableLittlewoodRichardson` is declared and elaborates; the rewritten module docstring agrees with the pin, and the description agrees with the head. No finding; one small correction, carried over from the previous review and about text already on `main`, and no format note. One point of testing is left for the human reviewers.

## C01 — Untouched text: §7.2 and `Suggested.lean` still restate the tableau carriers and the finite Littlewood–Richardson rule that the pinned Tau Ceti defines and proves

Since §7.10 now counts with `TauCeti.LRTableau`, the symbol `c^κ_(μ,ν)` stands for two counts in Layer 7: in §7.2 the roadmap's own `lrCoefficient`, on its own `SkewSemistandardYoungTableau` and `LRTableau` of `Suggested.lean`, and in §7.10 `Nat.card (TauCeti.LRTableau μ κ ν)`. The conventions are the same (rows from the top, each from right to left; every prefix has at least as many `k` as `k + 1`; letter `k` occurs `rowLen k` times), so the numbers agree, but no section states that, and `diagramLittlewoodRichardson` is the pinned `TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau` (`TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/LittlewoodRichardson.lean`) up to the carrier. §7.2 would keep its statements and name `TauCeti.SkewSemistandardYoungTableau`, `TauCeti.LRTableau` and that theorem on an *In Tau Ceti:* line, and `Suggested.lean` would drop the restatement it carries with `sorry`. This is text on `main` that the previous review passed, so it may go in a separate pull request.

## Previous findings

- none: the previous report (of `5c5a00d`) had no finding. Its five small corrections: the first four are repaired (the declaration `stableLittlewoodRichardson` and prose labels in §7.11; the module docstring; the coefficient of §7.10; the description's sentence on *How to read the build*); the fifth is C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §7.10 rule, coefficient `Nat.card (TauCeti.LRTableau μ κ ν)` | `μ = ν = (1)`; `μ = ∅`; `n = m = 0`; `μ = ν = (2,1)`, `κ = (3,2,1)` over `ℤ`, `𝔽₂`; zero ring | one cell holding `0`: count `1` for `(2)` and for `(1,1)`; straight shape forces `κ = ν`, count `1`; empty tableau, `1 · 1 = 1 • s_∅`; fillings `0 0 1`, `0 1 0`, count `2`, image `0` in `𝔽₂`; `0 = 0` | holds; three Checks true |
| Argument order of `TauCeti.LRTableau` | pinned `abbrev LRTableau (inner outer μ)`; pinned rule uses `LRTableau lam (ofPartition ν) μ` for `s_lam s_μ` | README and Lean: inner `μ`, outer `κ`, content `ν`; pinned rule with `lam := μ`, `μ := ν`: same triple | agrees |
| Conventions "as in §7.2" | Tau Ceti `readingWord`, `List.IsLatticeWord`, content | rows `range (colLen 0)` top down, each right to left; `count (i+1) ≤ count i` on every prefix; `content = rowLen`; §7.2: the same three | agrees |
| §7.10 route | `d = n + m`; `d = 1` at `n = m = 1` | `schurPoly_eq_rename` (by `rfl`) and `rename_diagramSchurPoly` give `schurPoly (Fin d) R λ = diagramSchurPoly d R (ofPartition λ)`; pinned rule over `CommSemiring`; injectivity needs `n + m ≤ d`; `d = 1`: `x·x = x²` loses `s₁₁` | sound; every input pinned or §7.5 |
| `stableLittlewoodRichardson` in Lean | elaboration; `simp`, `rfl`, `exact?` | 52 `sorry` warnings, no error; `simp` leaves the goal, `rfl` fails, `exact?` finds nothing | statable; not padding |
| Module docstring, "not restated" paragraph | each name at the pin | `SymmetricFunction.hallInner`, `.omega`, `.esymmAlgEquiv`, `stableFrobeniusCharacteristic`, `rsk` declared; `omega_esymmAlgHom`, `omega_of_stableSchur`, `hallInner_schurBasis`, `stableFrobeniusCharacteristic_spechtCharacter` proved | true |
| Docstring, stable induction compatibility | `frobeniusCharacteristic_inductionProduct` | hypothesis `m + n ≤ card σ`; the pin also proves that `ch_n` projects to the finite characteristic for `n ≤ d` | true |
| Docstring, RSK and evacuation | search of the pin for evacuation | `StandardYoungTableau.transpose` declared; "Schützenberger" occurs only for the inverse symmetry of RSK; no evacuation | true |
| §7.11 items 1–3 | diff changes the three labels only | statements and routes word for word as at `5c5a00d` | unchanged |

Rows for the untouched statements stand as in the previous review, of `5c5a00d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.10 | SchurWeyl §7.5 (`Λ_R`, specialisation, injectivity) | yes | yes | internal; no other roadmap is cited |
| §7.10 | Tau Ceti `schurPoly_eq_rename`, `rename_diagramSchurPoly`, `LRTableau`, `diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau` | yes, at the pin | yes | |
| §7.11 | SchurWeyl §§7.1–7.2 | yes | yes | internal; labels only changed |

- Source locators checked: none; the changed passages cite no source. Seeded targets 7.10 and 7.11 are the changed sections and carry no locator.
- Library declarations opened at the pin (16): those named in the table, with `TauCeti.LRTableau` (`Combinatorics/Young/LittlewoodRichardson/Basic.lean`), `SkewSemistandardYoungTableau.readingWord` (`Combinatorics/Young/SkewTableau.lean`), `List.IsLatticeWord` (`Combinatorics/Young/RobinsonSchensted.lean`), `TauCeti.isEmpty_lrTableau_of_card_ne`.
- Cross-roadmap citations resolved: TensorProductCombinatorics §§6.5, 8.2 and its SchurWeyl contract at this head cite §§7.5, 7.10 and §§7.1–7.2, 7.11, as the consumer line of this README says.
- Elaborated type of `stableLittlewoodRichardson` compared with §7.10: `R` with `CommRing`, `μ ⊢ n`, `ν ⊢ m`, sum over `κ ⊢ n + m`; all binders explicit, none lost. No other declaration changed.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: every check passed. No file changed outside the folders the pull request owns.
- Pull request text against the head: the title's 11 (6 citations and 5 against PDE), 7 units in 5 suppliers, 7 READMEs and four `Suggested.lean` files, the SchurWeyl row, the notes on SchurWeyl's `Suggested.lean`, Scope line and *How to read the build* sentence, and the stated relation to #4172 and #3027 in this folder: all as the head has them.

Overlap check: read SymmetricFunctions, ClassicalGroups, ModularSchurWeyl (on `main`); nothing shared: SymmetricFunctions leaves the Littlewood–Richardson rule, RSK and evacuation to SchurWeyl Layer 7, and the other two mention neither. The open pull requests listed as closest were not given as checkouts, so ownership against them was not checked.

Source independence: changed passages only; 4 passages compared (the statement and route of §7.10, its third Check, the docstring of `stableLittlewoodRichardson`, the two new docstring paragraphs) with 0 sources: none cites or paraphrases a source. The largest share of the README's locators is Procesi (1976, 1984), uncertified and not read. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: §§7.10–7.11 are the Littlewood–Richardson rule in `Λ` and Schützenberger's evacuation under RSK (Fulton 1997; Macdonald I.9; Stanley EC2 A1). TensorProductCombinatorics uses them for Grassmannian structure constants and its crystal involution (Henriques–Kamnitzer). Layer 10 states the Procesi–Razmyslov, Donkin and Zubkov matrix-invariant theorems. Rests on the README's references and consumer list.

## Not verifiable

- The seeded targets other than 7.10 and 7.11 (6.1, 7.1, 7.3, 7.7, 8.3, 9.3, 9.4, 9.5, 9.8, 9.9, 10.7, 10.8, 10.9) lie in text the change neither touches nor affects, so their locators were not re-read in this incremental round.
- Procesi 1976, Procesi 1984 and Domokos–Kuzmin–Zubkov 2002 are uncertified (paywalled), so they were not read.

Automatic checks set aside as false positives: the supplier gap reported as inherited from `main`. The `gap:` token in §10.10 and in the consumer list names a gap that NonabelianLevelStructures declares against LanglandsParameterStacks and that §10.10 meets; this roadmap declares no gap.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi (1976, 1984) has the largest share of the README's locators but is uncertified and was not read. The changed passages cite no source, so their comparison did not need it.
