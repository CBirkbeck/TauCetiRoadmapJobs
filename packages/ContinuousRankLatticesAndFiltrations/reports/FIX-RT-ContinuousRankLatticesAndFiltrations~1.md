# FIX-RT-ContinuousRankLatticesAndFiltrations~1

Red-team round 1, passes a and b, on head 6887fa1. Both reviews raise one finding each. The two findings are the same defect (example sentences that fail for the zero space), so they are settled together below. All small corrections and format notes are applied; none is disputed. The two C02s are the same remark.

## RT-ContinuousRankLatticesAndFiltrations~1a/F01, RT-ContinuousRankLatticesAndFiltrations~1b/F01 (P2) — applied

True: at V = 0 total rank and mass are 0. 1.4(a): "For V ≠ 0, normalised dimension …", plus a new Check "The zero space in (a)". 12.1: "nonzero finite-dimensional V". 13.2: "For n ≥ 1". 13.3: "nonzero … V, V′". 6.2 Check: a copy of ℝ when val(⊤) > 0, one filtration when val(⊤) = 0.

## RT-ContinuousRankLatticesAndFiltrations~1a/C01 (small correction) — applied

Verified in VonNeumannAlgebras on main. V4.Core defines normality of a bounded positive functional as preservation of bounded increasing nets (`IsNormalFunctional`), and V4.Normality owns the tracial predicate. The route of 1.4(c), its *Needs* line, the "Stated elsewhere" list and the VonNeumannAlgebras contract now cite V4.Core for normality and V4.Normality for the tracial predicate.

## RT-ContinuousRankLatticesAndFiltrations~1a/C02, RT-ContinuousRankLatticesAndFiltrations~1b/C02 (small correction) — applied

`IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` is deleted from `Suggested.lean`. A scratch proof checks it in three rewrites (`rel_image_sup` with E = ⊥, `rel_inf_right`, `rel_chain`). 10.2 keeps the statement, minus its Lean pointer. The module docstring and the Conventions sentence "Every headline statement is in the Lean file" now say that rank–nullity is kept in the README only.

## RT-ContinuousRankLatticesAndFiltrations~1a/C03 (small correction) — applied

Verified: ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels and its Part II are not on main, not in ORDER.txt and have no board package folder. They are named only in other packages' target files. "Scope and ownership" now reads "planned for later roadmaps of the source family (…, and roadmaps planned under the names ArithmeticGaussianGeometriesPartII … and EntropyProfilesAndGaussianModels with its Part II …)".

## RT-ContinuousRankLatticesAndFiltrations~1a/N01, RT-ContinuousRankLatticesAndFiltrations~1b/N01 (format note) — applied

8.1 and 6.4 gain 3.2 in *Needs* and Dependencies. 3.4 marks the power-map case as a forward example, used by the Checks of 10.3. 4.3 marks 5.1(c) as a forward reference. The guide adds "apart from one Check of 10.3". The same scan adds 3.1 to 5.1 and 9.3 to 12.1.

## RT-ContinuousRankLatticesAndFiltrations~1b/C01 (small correction) — applied

Verified at the pin: `Mathlib/LinearAlgebra/Matrix/Module.lean` has the scoped instance `Matrix.Module.matrixModule : Module (Matrix ι ι R) (ι → M)` (it needs `[DecidableEq ι]`) and `Matrix.Module.smul_apply`. A scratch check proves `matrixAct t v = t • v` for square t. The Conventions and the Mathlib contract now say this, and keep `matrixAct` for rectangular matrices.

## Repairing the pattern

- Zero-space normalisations: every "normalised dimension", "mass 1" and "total rank 1" in the README was checked. Lines 156, 389, 440, 474, 627, 694, 717 and 1195 use K² or ℂ², which are nonzero. The field systems of 10.1, 10.2 and 11.5 use a field, which is nonzero. In 1.4(c) a state forces M ≠ 0, since VonNeumannAlgebras V4.Core notes that the zero algebra has no state. 7.2(d) already assumes val(⊤) > 0. `Suggested.lean` mentions no normalised dimension.
- *Needs* omissions: a script compared every section's references (outside its Checks and source lines) with its *Needs* line. Besides the four of N01 it found 5.1 → 3.1 and 12.1 → 9.3, both added. The remaining hits are forward pointers or analogies, not inputs: 1.1 → 1.3 ("completeness is a theorem (1.3)"), 1.3 → 10.3, 6.2 → 6.4 (a Lean pointer and a Check), and 10.1 → 1.3 ("the argument of 1.3(c)").
- V4.Normality: all four places that cite it were updated.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4(a) normalised dimension | V = K; V = K²; V = 0 | dim/1, total 1; lines 1/2, total 1; 0/0, one-point lattice, val(⊥) = 0 forces total 0 | true for V ≠ 0 | hypothesis + Check |
| 1.4 Check "zero space" | V = 0 | one point; val = 0 | true | new |
| 6.2 Check constants | val(⊤) = 1, c = 0, e = 2; val(⊤) = 0 | ν = val(⊤)δ_(c,e), d = 2; d ≡ 0 and ⊤ = ⊥, so all const_c are equal | true; image is closed because it is a complete subset | split by val(⊤) |
| 12.1 Check GL(V) | V = K; V = K²; V = 0 | mass dim V/dim V = 1; 1; V = 0 gives mass rel(0, 0) = 0 | true for V ≠ 0 | "nonzero" |
| 13.2 Check matrices | n = 1; n = 2 (e₁₁); n = 0 | ρ ∈ {0, 1}; 1/2; 0/0 | true for n ≥ 1 | "n ≥ 1" |
| 13.3 Check tensors | V = V′ = K; V = K², V′ = K; V = 0 | mass 1, families {0, K}, 1·1 = 1, 0·1 = 0; mass 2/2 = 1; W = 0, mass 0 | true for nonzero V, V′; agrees with 13.3(a) | "nonzero" |
| 10.2 rank–nullity (README only) | A = K·(1,1), t = (1 1), char ≠ 2 and char 2; Lean proof | 1 = 1 + 0; 1 = 0 + 1; scratch proof from the three axioms elaborates | true | Lean copy deleted |
| Conventions: `matrixAct` = square action | ι = Fin 2, t = [[0,1],[1,0]], v = (w₁, w₂) | both give (w₂, w₁); scratch `matrixAct t v = t • v` by `ext; simp` elaborates | true (needs DecidableEq ι) | sentence added |
| 1.4(c) route citations | V4.Core text; V4.Normality text | normality = bounded increasing nets (V4.Core); tracial predicate (V4.Normality) | citations now exact | re-cited |
| 4.3 forward reference | does 5.1(c)'s convergence proof use 4.3(b)–(e)? | it uses μ_x, μ_y = marginals (4.3(a)) and abs(st) ≤ (s² + t²)/2 | no cycle | marked |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4(c) | VonNeumannAlgebras V4.Core | yes, on main | yes | "Define normality of a bounded positive functional by preservation of bounded increasing positive nets", `IsNormalFunctional` |
| 1.4(c) | VonNeumannAlgebras V4.Normality | yes, on main | yes | "own the tracial predicate" |
| 1.4(c) | VonNeumannAlgebras Layer 2 | yes, on main | yes | unchanged: projection lattice, Vigier, Kaplansky |
| 1.4(c) | VonNeumannAlgebras Layer 5 | yes, on main | yes | unchanged: `exists_faithful_tracialState`, trace values |

## Checks

- `lake env lean packages/ContinuousRankLatticesAndFiltrations/Suggested.lean` from the content checkout: exit 0, no errors, 16 warnings "declaration uses `sorry`" (17 before the deletion). The file imports no Tau Ceti module, so nothing had to be built.
- `#check @name` for all 33 declarations, in one scratch copy elaborated once: every elaborated type is the one in the supplied signatures and matches its README statement. No declaration has a section `variable` (the file has none). Only the deleted theorem changed.
- Scratch probes (not in the package): the three-step proof of rank–nullity and `matrixAct t v = t • v` both elaborate.
- Dependency check (command of the brief): `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- Scratch package gate on README, Suggested.lean and metadata.toml: `set_option=0 … depcheck=0 gaps=0 metadata=0 stray-files=0 … source-material=0 OK`.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. `Matrix.Module.matrixModule` and `Matrix.Module.smul_apply` were grepped at the pin (lines 37 and 57 of the file).
- `additions.json` stays `{"additions": []}`, `plan.json` is unchanged, and `sources.toml` is unchanged (no new source is cited).

## For the maintainer

- The Lean name `IsMeasuredSystem.rel_map_bot_add_rel_inf_ker` is gone. No other roadmap or package cites it: a board grep finds it only in this package's reports. RealisationOfMatrixRankFunctionals cites 10.2 by section, which is unchanged.
- Ownership: no new construction was added, so no new ownership question arises. The reviews' search by object in the open pull requests and on main stands.
- Review b's question for the author (universe of 11.2): the witness construction takes the free R-module on witnesses (`Finsupp`), which lives in `max u v`. That is why `exists_surjective_isSystemHom` puts W′ in `Type (max u v)`. Beyond universe bookkeeping no obstacle is known, and nothing was changed.
- The human-reviewer questions (AAC26 as the main source, licence) are left to the humans as the brief says.
