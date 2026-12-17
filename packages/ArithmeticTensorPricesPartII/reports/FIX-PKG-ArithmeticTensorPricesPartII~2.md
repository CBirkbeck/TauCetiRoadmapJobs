# Repair report: FIX-PKG-ArithmeticTensorPricesPartII~2

Review settled: REV-PKG-ArithmeticTensorPricesPartII (head fb8a477): one finding (F01), one small correction (C01), two format notes (N01, N02), one question for the author. Files changed: `packages/ArithmeticTensorPricesPartII/Suggested.lean` and `packages/ArithmeticTensorPricesPartII/README.md`. No change to `metadata.toml`, `sources.toml`, `design/plan.json` or `additions.json` (still `{"additions": []}`).

## F01 (P2) — applied

New theorem `IsGeometricPrice.placewise_choice` (Lean section "Layer 3") states README 3.1: obstruction at natural rates, β_v = n_v·a_v with finite support, `normAbs` at every place, bounds converted nats → bits. Added to 3.1 ("Lean:" line), the module docstring list, and both sentences enumerating 9.2(b)'s clauses (Conventions; docstring), which now name residue recovery as the one unstatable clause.

## C01 (small correction) — applied

1.3 "Route detail": "descent of step 3 in Residue.lean" → "in Tangent.lean (tangent_congr, with tangent_sum for the soft-maximum bound)". Verified: Residue.lean declares only `ProductFormulaAt.exists_reduction` (OAI26lib Residue.lean extraction line 32); `tangent_sum` and `tangent_congr` are at Tangent.lean extraction lines 148 and 197. The locator of 1.3 is unchanged.

## N01 (format note) — applied

The Conventions sentence "restated in the Lean file under their names there" now lists the 25 restated definitions by name, grouped by supplier exactly as the module docstring of `Suggested.lean` groups them. That includes the thirteen names the note lists. Each is declared in `Suggested.lean`, and the gate reports `readme-ids-missing=0`.

## N02 (format note) — applied

Downstream consumers: "*Existing roadmaps that could cite this one* (nothing is edited there):" → "*Existing roadmaps that could cite this one*:".

## Question for the author (no finding)

`AsymptoticOrder.of_iterates` is declared in Transcendence/Schanuel/TensorPrice/Composition.lean (extraction line 554), which Menu.lean imports. That module is not Basic.lean or Labels.lean, so the 8.4 locator line did not cover it. Added "TensorPrice/Composition.lean (AsymptoticOrder.of_iterates)" to the 8.4 locator and "Composition.lean" to its Route detail line. The text was fetched from the same commit d8a83e9 as a raw file, as the manifest's version note says of every cited module.

## What F01 needed beyond the reviewer's draft

- **Normalisation of the rates.** The reviewer asked for this check, so I fetched the library's Gauge modules (Transcendence/Arith/Gauge/Defs.lean, Gauge/NF.lean, commit d8a83e9) and read them. The `Menu` hypotheses are `Gauge.Light a` (finite support, NF line 37), `Gauge.mean a = Σᶠ_v weight(v)·a_v` (NF line 36) and `Gauge.arch v c = if IsArch v then c else 0` (Defs line 65). Here `weight = deg/[K:ℚ] = n_v`, with deg = mult at infinite places and e·f at finite ones (Place/Defs line 190). `Place.abv` extends the usual absolute values: w itself at infinite places, and (adicAbv)^(1/(e f)) at finite ones.
- **Agreement with Tau Ceti.** `TauCeti.GlobalNumberFields.normAbs` is `w x ^ (mult w/[K:ℚ])` at infinite places (`normAbs_inr`) and `adicAbv^(1/[K:ℚ])` at finite ones (`normAbs_inl`). That is |·|_v^(n_v) at every place. So `normAbs v y ≤ e^(β_v)` with β_v = n_v·a_v is the library's `v.abv y ≤ e^(a_v)`, and `Σᶠ β_v` is `Gauge.mean a`.
- **Reviewer's draft kept.** Only the name changed (`placewise` → `IsGeometricPrice.placewise_choice`) and the product is now cast explicitly as `∏ s, (T.dim s : ℝ)`. The README's Conventions sentence on `normAbs` said "At a finite place". It now covers every place, which 3.1 needs, and gives the nats form of the bound.
- **Supplier contract.** "From Tau Ceti" now also names `TauCeti.GlobalNumberFields.Place`.

## Checks run

- **Elaboration.** `lake env lean packages/ArithmeticTensorPricesPartII/Suggested.lean`, run from the content checkout: exit 0, 15 warnings, all "declaration uses `sorry`" (14 before, plus the new theorem), no error. No `set_option`, no new import, no sorried definition.
- **`#check @` comparison.** I wrote one scratch file with `#check @name` for all 54 declarations and elaborated it once: 54 outputs, no error. I normalised the elaborated types and diffed them against the 53 of `signatures.md`: all 53 are identical, and only `IsGeometricPrice.placewise_choice` is new. Its type carries `[Field K] [NumberField K] [DecidableEq K]` and every hypothesis of README 3.1. Nothing was dropped.
- **One-tactic probe of the new theorem.** None of these closes it: `simp_all` (heartbeat timeout), `intros; simp_all` (unsolved goals), `tauto`, `infer_instance`, `rfl`.
- **Dependency check.** I ran the brief's `gate --depcheck … --movable --content …` command. Output:

```
depcheck: 39 roadmaps, 146 edges, 0 problem(s)
```

  No UPWARD, CYCLE or moved line. The review counted 40 roadmaps and 151 edges; the counts drift between runs, and no citation was added or removed except the OAI26lib module name.
- **Full gate.** I ran it on a scratch git copy of README.md, Suggested.lean and metadata.toml with `gate . ArithmeticTensorPricesPartII --base HEAD~1`. Output:

```
set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK
```

- **Citations.** `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere. The six earlier leads were this roadmap's own theorems, and they now resolve.
- **Gate failures listed in the brief.** None were listed.

## Adversarial pass on the added and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `placewise_choice`: infinite places | ℚ(i), complex w: mult 2, [K:ℚ] = 2; ℚ(√2), real place with √2 ↦ √2, y = 1 + √2, a = 1 | n_w = 1, so normAbs = \|·\| and library weight = 1. n_w = 1/2: normAbs(y) = 2.414^(1/2) = 1.554 ≤ e^(1/2) = 1.649 ⟺ 2.414 ≤ e = 2.718 | β_w = n_w·a_w is the library's rate | none |
| `placewise_choice`: finite places | ℚ(i) above 5 (split), 3 (inert), 2 (ramified) | normAbs(5) = 5^(−1/2) = (1/5)^(1/2), n = 1/2; normAbs(3) = 1/3 = library abv(3), n = 1; normAbs(2) = 1/2 = library abv(2), n = 1 | normAbs = \|·\|_v^(n_v) | none |
| units nats/bits | wire E_ab(4), ‖a − b‖ = 3 | H = 6 bits, H_e = 3·ln 4 = 4.159 nats, 4.159/0.6931 = 6.000 | H_e ≤ p ⟺ H ≤ p/ln 2 | none |
| smallest scale | ζ = 1, h = 16, S three corners of a unit right triangle (V₁ = 1.707) | #X ≤ e² = 7.389, so ≤ 7; Σβ ≤ −8; bound p + 300·2.707 = p + 812.1 nats = (p + 812.1)/0.6931 bits | matches `Menu` constants 16, 1/8, 10, 1/2, 300 | none |
| one point, all Y_v = 0 | T nonzero entry y | product formula: 0 = Σ_v log normAbs_v(y) ≤ Σ β_v ≤ −8, impossible; so T = 0 and H(T) = ⊥ | holds; agrees with the 3.1 Check "One point" | none |
| non-vacuity | S = {a}, T = 1, ζ = 1, h = 16, β = −8 at the place 2 of ℚ, Y_v = 1, p = 0 | hX: log 1 = 0 ≤ 2; hinf: 1 ≤ e^160; \|T − Y\| = 0 ≤ e^β; H(1) = 0 ≤ 0; conclusion 0 ≤ 300/ln 2 = 432.8 | hypotheses satisfiable with T ≠ 0 | none |
| junk: a dimension 0 | T.dim s = 0 at some s | ∏ = 0, Real.log 0 = 0 ≤ ζh/8; T has no entries, ¬IsNonzero T, H(T) = ⊥ | conclusion holds; library has the same junk (Nat.card ∅ = 0) | none |
| junk: β of infinite support | ∑ᶠ = 0 | hmean reads 0 ≤ −ζh/2 ≤ −8, false | excluded anyway; hβ mirrors `Gauge.Light` | none |
| p < 0 with some Y_v ≠ 0 | trivial absolute value | entry bound (ArithmeticTensorPrices 9.1): H(Y_v) ≥ log₂ 1 = 0 > p/ln 2 | hypothesis fails at that v, as the 3.1 Check says | none |
| 9.2(b) placewise clause | price of 9.2(a), rates α = γ = log₂ e = 1.4427 > 0 | obstruction at all positive rates gives hobs | 9.2(a) + 3.1 give the clause; the sentence "other clauses are 2.1, 2.2, 3.1 and 9.2(a)" holds | sentence corrected |
| Conventions normAbs sentence | finite and infinite places | as in the first two rows | "\|·\|_v^(n_v) at finite and infinite places alike" is true; `localWeight` stays finite-only | wording extended |
| C01 route detail | Residue.lean, Tangent.lean texts | Residue.lean: only exists_reduction (line 32); Tangent.lean: tangent_sum (148), tangent_congr (197) | correction holds | applied |
| 8.4 locator | Composition.lean text | of_iterates at line 554; Menu.lean line 346 calls it | locator now covers it | added |

## Ownership and citations

Placewise choice was already owned here (Scope and ownership: "placewise choice, one-sided prices, residue recovery and means of samples (Layers 3–4)"). `roadmaps grep -i 'placewise choice|placewise_choice'` finds no match on main or in any open roadmap pull request. The ownership of the 42 open pull requests in `open-pull-requests.md` was checked through that search. No supplier gap; the package adds nothing to a supplier.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ArithmeticTensorPrices 2.1–2.5 | yes (open head) | yes | local weights, independence of the field, small scalars, common denominators, adelic covering |
| 3.1 | ArithmeticTensorPrices 9.2 | yes | yes | sum bound |
| 3.1 | ArithmeticTensorPrices 11.1 | yes | yes | obstruction and height inequality, restated as `HasArchObstruction` |
| 3.1 | Tau Ceti `TauCeti.GlobalNumberFields.Place`, `normAbs` | yes (pin) | yes | `normAbs_inl`, `normAbs_inr`, `finprod_normAbs_eq_one` |

The 3.1 *Needs:* line is unchanged.

## For the maintainer

- New Lean name: `TauCetiRoadmap.ArithmeticTensorPricesPartII.IsGeometricPrice.placewise_choice`. No other roadmap cites a name of this package. No name was renamed or removed.
- Read for this round, not cited in the README: the OAI26lib modules Transcendence/Arith/Gauge/Defs.lean and Gauge/NF.lean (at commit d8a83e9). They give the normalisation of `Menu`'s rates. The manifest is unchanged: OAI26lib is one key, and its version note covers every cited module at that commit.
- Nothing in the review text was read as an instruction; nothing suspicious was found.
