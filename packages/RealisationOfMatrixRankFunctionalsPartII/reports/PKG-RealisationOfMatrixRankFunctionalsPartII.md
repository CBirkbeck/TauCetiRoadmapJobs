# PKG-RealisationOfMatrixRankFunctionalsPartII

Package of the accepted design (7 layers, 17 targets, 0 gaps). Files written: `packages/RealisationOfMatrixRankFunctionalsPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.RA"`, as the suppliers), `additions.json` (`{"additions": []}`: the plan has no `gaps` entry and the package found no missing supplier statement), `sources.toml` (wording only), this report. `design/plan.json` is unchanged.

## Headline theorems

All seven are statable at the pins and stated, each with `sorry`:

| README | headline | Lean |
| --- | --- | --- |
| 2.1(b) | log index of p(X ∩ ker k) for every k, p with [k; p] right-invertible (the lattice-word form 2.1(c) is its case at normal-form data) | `IsLatticeSystem.latticeLogIndex_map_inf_ker` |
| 4.1 | comparison of two closed systems with densely generating families | `IsClosedSystem.exists_iso_of_isDenselyGenerating` |
| 5.2 | uniqueness of closed realisations of a shift-preorder datum | `IsShiftPreorderRealisation.exists_iso` |
| 6.3 | uniqueness of closed realisations of a column functional (Q(zero)) | `Alphabet.IsColumnRealisation.exists_iso` |
| 6.4 | action of the renaming group 𝒢 | `Alphabet.IsColumnRealisation.exists_renaming_action` |
| 7.1 | one prime acting by scale_t, t > 0, gives the (t·v_ℓ)-scalar condition | `IsClosedSystem.isScalarCondition_of_prime` |
| 7.2(b) | prime law at ℓ gives the scalar condition at ℓ | `Alphabet.IsColumnRealisation.isScalarCondition_of_primeLaw` |

None is "not statable". Not headlines, and not in the Lean file (the README's Conventions bullet "Formal statements" says so): Layer 1, 2.2, 3.2, 4.2 (serve the headlines and later roadmaps), 5.1(a)–(c), 5.3, 6.1, 6.2 (steps), 7.2(a) (the general-t law, of which 7.2(b) is the t = 1 case through the prime law) and 7.2(c) (composite of 7.2(b), 6.3, 6.4 and the existence of EntropyProfilesAndGaussianModelsPartII 6.4).

Definitions in the Lean file, all with real bodies, no sorry'd data:

- restated with bodies identical to the suppliers' companion files (checked by a script that compares each declaration block with the files at the open heads; every one reports IDENTICAL): `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsStrictCompleteSystem`, `coordPower`, `coordSum`, `IsLatticeSystem`, `latticeLogIndex`, `IsClosedSystem`, `IsScalarCondition` (LatticeSystemsWithRealScalingAndPlaces file), `colSpan` (RealisationOfMatrixRankFunctionals file), `HasUnitColumns`, `Alphabet`, `Alphabet.Space`, `Alphabet.zeroPath`, `Alphabet.IsRenamingOn`, `Alphabet.pathTransport`, `Alphabet.IsFiniteRenaming`, `Alphabet.ColumnMap`, `Alphabet.IsAdmissibleSystem`, `columnScaled` (EntropyProfilesAndGaussianModelsPartII file). Only docstrings were reworded (they cite the supplier's section instead of "README").
- formalised here from supplier prose (the suppliers' companion files have no declaration): `LatticeWord` with `LatticeWord.wordValue` (RealisationOfMatrixRankFunctionals 2.1), `IsDenselyGenerating` (3.4 there), `Alphabet.IsColumnRealisation` (EntropyProfilesAndGaussianModelsPartII 6.4). These remain the suppliers' notions; the README cites them there.
- this roadmap's own: `oneCoordScale` (scale_t on one-coordinate subspaces of W), `IsClosedSystemHom`, `IsClosedSystemIso` (3.1), `IsShiftPreorderRealisation` (5.1).

## Review notes applied (REV-DESIGN~2, accepted, 0 blocking)

- **C01 — applied.** Summary, third headline: "for a predicate Q that holds at the path zero"; fourth headline: "For a predicate Q that holds at zero, every closed realisation for Q of a column functional with the prime law at ℓ …".
- **N01 — applied.** Needs lines gain "used by the Checks only" clauses: 3.1 (LatticeSystemsWithRealScalingAndPlaces 6.1), 5.1 (EntropyProfilesAndGaussianModelsPartII 6.3, "for the comparison in the text and the Checks only"), 6.2 (RealisationOfMatrixRankFunctionals 9.1), 6.4 (EntropyProfilesAndGaussianModels 8.5), 7.1 (LatticeSystemsWithRealScalingAndPlaces 6.1, 7.2), 7.2 (LatticeSystemsWithRealScalingAndPlaces 6.1). The Dependencies paragraphs of Layers 3, 6 and 7 say the same. The Conventions bullet on test systems now says that every Check using the ℚ, 𝔽_p or ℚ² system rests on LatticeSystemsWithRealScalingAndPlaces 6.1 and 4.5. I scanned every Check for a supplier citation missing from its needs line; these six were all.

## Changes made at the package stage

- **2.1 generalised.** (b) is now the identity for every μ × ν matrix k and ι × ν matrix p with [k; p] right-invertible and every family of one-coordinate lattices: ind(p(X ∩ ker k)) = ind([k; p][U]) − ind(k[U]), with X = ∏ U_j. The old statement is (c), at normal-form data, via RealisationOfMatrixRankFunctionals 2.3. The route is unchanged; it never used the word, only the data. A sentence says the general form is this roadmap's.
- **Uniqueness among morphisms.** 4.1, 5.2, 6.3 and 6.4 now say that every *morphism* with the matching property equals the isomorphism. The routes already proved this: 4.1's bullet "Uniqueness and converse" starts from a morphism. I also adjusted the routes of 5.2 and 6.3, and added the bullet *Uniqueness* to 6.4. That bullet shows that (C, x ↦ U(g·x)) is a closed realisation of f for Q, and it adds 6.3 to the needs line of 6.4.
- **Layer 6 definition made explicit.** "ind(U[s]) = f(s)" becomes "U[s] is a lattice with ind(U[s]) = f(s) (the log index is defined on lattices)". In LatticeSystemsWithRealScalingAndPlaces 3.1 the log index is defined on lattices only. EntropyProfilesAndGaussianModelsPartII 6.4 proves that U[s] is a lattice, and so does 6.2(b) here. In Lean the property is a separate field, so the `toReal` junk value of `latticeLogIndex` off lattices cannot satisfy the definition vacuously.
- **Summary.** It now says where the base stops: "it stops at the realisation of a shift-preorder functional in a measured system, and this part goes on to closed systems, maps between them and their realisations". The Summary still has no Lean identifiers and no locators.
- **Lean sentences.** Every section with a declaration has a "Lean:" sentence (2.1, 3.1, 4.1, 5.1, 5.2, Layer 6 opening, 6.3, 6.4, 7.1, 7.2). The Conventions bullet "Formal statements" names every declaration of the file.
- **Supplier contracts.** These now record the restated definitions and the three notions formalised from prose, and list the Mathlib modules the Lean file imports.
- **Kept.** All 17 targets, every Check (96 bullets) and every worked example of the design. Layer numbering and section numbering are unchanged.

## What the README could not support

Nothing was weakened. Two formal choices are recorded in the README:

- uniqueness is an equality on closed subspaces, because morphisms are families of maps on all submodules, constrained only on closed ones;
- column systems have shape Fin m × Fin n, as in the companion file of EntropyProfilesAndGaussianModelsPartII.

The action on X in 6.4 (LatticeSystemsWithRealScalingAndPlaces 8.2 applied) and the converse of 4.1 are named in the Lean sentences as not restated.

## Notions moved down from later roadmaps

None.

## Duplication sweep (by object)

`roadmaps grep` over main (cdc0e2a) and the open heads:

- "morphism / isomorphism of closed systems": no match anywhere.
- "closed realisation": only EntropyProfilesAndGaussianModelsPartII (its 6.4 definition, 6.5, and Scope sentences that name this roadmap) and SchrodingerOperatorsAndSpectralTypes. The latter is the closed extension of an operator, another object; the README's Boundaries already says so.
- "lattice word": only RealisationOfMatrixRankFunctionals and EntropyProfilesAndGaussianModelsPartII (supplier definitions, cited).
- "closed systems over": LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, EntropyProfilesAndGaussianModelsPartII, ContinuousRankLatticesAndFiltrations (suppliers).
- "scalar condition at": LatticeSystemsWithRealScalingAndPlaces 4.2 (definition, cited) and EntropyProfilesAndGaussianModelsPartII. The latter is a Scope sentence naming this roadmap, plus 6.5(c) on the trivial condition, which is cited.
- "isomorphi… closed system": no match.

Pinned Tau Ceti has no submodule, lattice or closed systems (`grep -rl "ClosedSystem\|LatticeSystem\|SubmoduleSystem"` over `TauCeti/` is empty). Mathlib has none either; the Mathlib declarations the README cites all exist at the pin (a `#check` file elaborated them all: `continuous_of_le_add_edist`, `Isometry.isUniformInducing`, `uniformly_extend_spec`, `uniformContinuous_uniformly_extend`, `uniformly_extend_unique`, `padicValInt_dvd`, `padicValInt_dvd_iff`, `padicValInt.mul`, `IsCoprime.pow_right`, `Prime.coprime_iff_not_dvd`, `Nat.prime_iff_prime_int`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Matrix.mulVec_surjective_iff_exists_right_inverse`, `Matrix.fromRows`, `Matrix.fromCols`, `PseudoEMetricSpace`, `EMetricSpace`).

**Removals: none.** Ownership against open work: the five suppliers are open pull requests whose heads I read through `roadmaps show`. The open-pull-request list was searched with `roadmaps grep` as above. No declaration of `Suggested.lean` has the fully qualified name of a supplier's declaration: all are in `TauCetiRoadmap.RealisationOfMatrixRankFunctionalsPartII`.

AAC26 identifiers: I extracted the names (4193) and structure fields (351) of the 254 cached project-11 files. None of the file's 36 declaration names, 77 field names or 4 constructor names is one of them, except the field `strict`. That field comes from the restated `IsStrictCompleteSystem`, whose body must stay identical to ContinuousRankLatticesAndFiltrations', as in the supplier packages.

## Elaboration

`lake env lean <Suggested.lean>` from the content checkout: **exactly 7 warnings, each `` warning: declaration uses `sorry` ``** (lines 379, 452, 520, 581, 613, 647, 665), no other message, exit 0. Rerun in the third to sixth runs of this job with the same result (same seven lines). The pins have not moved: Mathlib `9a422c5`, Tau Ceti `f98bd9c`, and `lake-manifest.json` was last changed on 2026-12-09. Imports are the five modules printed by `#min_imports` (`Mathlib.Data.Matrix.ColumnRowPartitioned`, `Mathlib.NumberTheory.Padics.PadicVal.Basic`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.SetTheory.Cardinal.Finite`, `Mathlib.Topology.Order.Real`); no Tau Ceti module is used. The file still elaborates with this header.

**Binder audit.** I put `#check @name` for all eight own definitions and seven theorems in one scratch file and elaborated it once. Every hypothesis of the README statements is in the declaration's own signature (no section `variable`s are used):

- 2.1(b) carries `IsLatticeSystem`, `[k; p]` right-invertible, and the U_j lattices;
- 4.1 carries both `IsClosedSystem`, both `IsDenselyGenerating`, and (c1)–(c3);
- 6.3, 6.4 and 7.2(b) carry `Q A.zeroPath`;
- 6.4 also carries the stability of Q under 𝒢 and move;
- 7.1 carries `ℓ.Prime` and `0 < t`.

Nothing changed after the audit.

## Adversarial pass (statements written or changed here)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.1(b) data form | ℚ system, U = (shift_a o, shift_b o), k = [1 −1], p = [1 0] | det [[1,−1],[1,0]] = 1; p(X ∩ ker k) = shift_min(a,b) o, ind min(a,b); [k;p]X has ind a + b; kX = shift_max(a,b) o; a + b − max = min | holds | new form |
| 2.1(b) degenerate | ν empty (R ≠ 0 forces μ, ι empty); μ empty | all in W^∅ = 0: 0 = 0 − 0; ker of the no-row matrix is everything: ind(pX) = ind(pX) − 0 | holds | none |
| 2.1(b) hypotheses | 𝔽_2 system, k with no rows, p = (2) over ℤ; U_1 = W | pX = 2·o = 0, rel(o, 0) = ∞, not a lattice; X ⊇ W, rel(W, o) = ∞ | both hypotheses needed | Check extended |
| 2.1(b) ⇒ k right-invertible | [k; p]s = 1 | k·(μ-columns of s) = 1_μ | holds | none |
| 2.1(c) | word g ∩ 1⁻¹g′ | data (g, g′; [1 −1]; [1 0]), value U ∩ U′ = p(X ∩ ker k) | holds | none |
| 4.1 uniqueness among morphisms | morphism Ψ carrying V to V′ | Ψ carries e(V) ↦ e(V′) (atom, ⊕, right-invertible image, ∩t⁻¹ are fields); rel-preserving, so δ-isometric on lattices; equals Φ on lattices by density and strictness; Ψ(trunc_n S) = Ψ S ⊔ Ψ(scale_n o^ι) = trunc′_n(Ψ S); 4.3(b) | holds | statement strengthened |
| 4.1 hypotheses | ℚ vs 𝔽_2, V(c) = shift_c o; ℚ² system | (1 2), labels (0, 1): ind 1 vs 0, (c1) fails; ℚ² family not dense | no isomorphism claimed | none |
| 4.1 degenerate | A empty | dense generation of L ∋ o^ι is impossible; (c2) impossible | vacuous, not false | none |
| 5.2 uniqueness among morphisms | Ψ with Ψ(U x) = U′(x) | Ψ(U x ⊔ scale_φ o) = U′(x) ⊔ scale′_φ o′ by apply_sup, apply_scale, apply_coordPower; then 4.1 | holds | strengthened |
| 5.1 definition (Lean) | integral functional, ℚ system, U(x) = shift_x o; T = {base} | (3): shift_(x+ϑ) o = scale_(−ϑ) shift_x o; (5) at φ = 0: ind shift_max(x,0) o = max(x, 0) = r_0((1),(x)) (base 9.1 Checks: max(0, φ + x₀)); point: o = scale_(−ϑ) o gives ϑ = 0 | holds; point excluded | none |
| Layer 6 definition | ℚ system, Q = {zero}, U(zero) = o; m = 0; n = 0 < m | U[s] ⊇ Σ_j e_j shift_β o, rel(o^ρ, U[s]) < ∞, lattice; m = 0: U[s] ⊆ W^∅, ind 0 = f(s) forced; n = 0 < m: no unit columns, not admissible | holds | lattice clause explicit |
| 6.3 uniqueness among morphisms | Q = {zero} | every endomorphism fixes o, commutes with scale and word operations, so is the identity on lattices and on closed subspaces; agrees with the Check "every automorphism is the identity" | holds | strengthened |
| 6.4 uniqueness route | g ∈ 𝒢 renaming on I | g⁻¹ is a renaming on I (g = (φ on Ω_I) × id, φ bijective); U(g·zero) = U(zero) = o since comap of ⊥/⊤ along a bijection is ⊥/⊤; {scale_β U(g·x) : Q x} = {scale_β U(y) : Q y}; ind U[g·s] = f(g·s) = f(s) by move | (C, U∘g) is a closed realisation, 6.3 applies | bullet added, needs 6.3 |
| 6.4 group law (Lean) | (gh)·x vs g·(h·x) | (g*h).symm = h.symm ∘ g.symm, so comap (g*h).symm = comap g.symm ∘ comap h.symm: a left action; 1·x = x | holds | none |
| 7.1 (Lean) | ℓ = 2, t = 1, q = 12; q = −1; 𝔽_p with ℓ ≠ p, t = 0; 𝔽_p with ℓ = p | 12·S = scale_2 S, v_2(12) = 2; (−1)·S = S = scale_0 S; ℓ·S = S = scale_0 S but p·o = 0; p·o = 0 ≠ scale_t o for every t, so the hypothesis never holds | holds; t > 0 needed | none |
| 7.1 additivity | q, q′ nonzero | t·v_ℓ(qq′) = t·v_ℓ(q) + t·v_ℓ(q′) (`padicValInt.mul`) | holds | none |
| 7.2(b) (Lean) | ℚ system, Q = {zero}, f(s) = ind U[s]; P = (1 1), labels zero, zero, shifts 0, 0 | `columnScaled` on column 1 gives (1 ℓ), shift 0 + 1; U[P] = o (ind 0), U[P′] = shift_1 o (ind 1): the prime law fails, and so does the condition (ℓ·o = o ≠ scale_1 o) | consistent | none |
| 7.2(b) admissibility | P and P′ | column 0 is (1) = e_0 in both, labels zero ∈ Q | the law applies | none |
| `IsClosedSystemHom` | identity; scale_t, t ≠ 0; zero map | identity satisfies every field; scale_t(o) has ind −t ≠ 0, fails `apply_coordPower`; zero map gives rel(0, 0) = 0 ≠ rel(o, scale_1 o) = 1, fails `rel_apply` | determines the object | none |
| `IsDenselyGenerating` | Λ empty; field system with U_g = K | no lattice words over ∅, so it needs every 𝓛(ι) empty (base 3.4 Check); K² ⊇ line ℓ: rel(K², ℓ) + rel(ℓ, K²) = 1 against every value K^ι | matches base 3.4 Checks | none |
| `LatticeWord.wordValue` | the 0 × 1 matrix on g; g ⊕ g | right inverse exists vacuously, value 0 = U_g^∅; coordSum of two powers = U_g^2 | matches base 2.2(c) | none |
| `oneCoordScale` | t = 0; V = o, t = 1 in the ℚ system | the comap of the diagonal of S ⊆ W^1 has power S, so the power of `oneCoordScale scale t V` is scale_t(V^1); scale_0 = id on closed; scale_1 o = ℚ on (−∞, −1] | holds | none |
| Summary (C01) | Layer 6 standing hypothesis | the Summary now has Q(zero) in both sentences | agrees with 6.3, 7.2 | applied |

## Dependency check

**Status after six runs: this package needs a human decision or a revision of EntropyProfilesAndGaussianModelsPartII, not another run.** Both CYCLE lines come from one sentence in that roadmap's README, at line 1205 of its open head (#7129) and of its board package. Nothing in this folder enters that edge. Either one-line change, (a) or (b) below, clears both lines, and the checker's own `depcheck_lines` confirms it. That change revises the other roadmap's pull request, which this job may not touch. This is the third repair round to report the same `depcheck=2`. Re-dispatching this package cannot change the result while that sentence stands.

**Sixth run (the third repair round, `depcheck=2`).** No deliverable changed; only this report did. I reran everything on the current state:

| input or check | sixth run | same as run 5? |
| --- | --- | --- |
| README of EntropyProfilesAndGaussianModelsPartII at #7129 (`roadmaps show`) | byte-identical; line 1205 unchanged | yes |
| five supplier heads, README and `Suggested.lean` | byte-identical to the run-5 copies | yes |
| main of the content repository | `cdc0e2a` | yes |
| pins | Mathlib `9a422c5`, Tau Ceti `f98bd9c` | yes |
| ORDER | EntropyProfilesAndGaussianModelsPartII at 502, this roadmap at 503 (last) | yes |
| the brief's dependency command | the two CYCLE lines below; `41 roadmaps, 139 edges, 2 problem(s)` | yes |
| `depcheck_lines` with fix (a) or (b) applied in memory to that README | `41 roadmaps, 138 edges, 0 problem(s)` each | yes |
| elaboration | exactly 7 `` warning: declaration uses `sorry` `` lines, exit 0 | yes |
| full gate on a scratch copy | `depcheck=2 git=1`, every other count 0 | yes |
| `additions.package_problems`, `board.file_problems`, `gates.manifest_text_problems` | `[]` each | yes |
| `roadmaps resolve` on the README (380 open heads) | no citation and no Lean name found nowhere | yes |

In run 5 the open-pull-request index grew from 368 to 380 heads, and it has not changed since. I searched the 380 heads for "closed realisation", "morphism of closed systems" and "isomorphism of closed systems". The only new matches are copies of SchrodingerOperatorsAndSpectralTypes in other open pull requests, where a closed realisation is that of an operator, a different object. There is no new owner and no new duplication.

**Runs 3 to 5** found the same inputs. Run 3 was a re-dispatch: the only change it found was in the module docstring of EntropyProfilesAndGaussianModelsPartII's `Suggested.lean`, and the restated bodies were untouched. Run 4 was the second repair round and added the end-to-end test in the table below. Run 5 was a full re-dispatch with byte-identical inputs. In each run the other README was fed into the checker's `depcheck_lines` in three forms, with the same text in its board snapshot and in its #7129 copy:

| README of EntropyProfilesAndGaussianModelsPartII | output |
| --- | --- |
| as it stands | the two CYCLE lines below, exactly; `41 roadmaps, 139 edges, 2 problem(s)` |
| fix (a) below applied | `41 roadmaps, 138 edges, 0 problem(s)` |
| fix (b) below applied | `41 roadmaps, 138 edges, 0 problem(s)` |

The checker's other inputs were the brief's: this README, `ORDER.txt`, the board snapshots, the open-head copies, the roadmaps on main, and `movable`. The only edge that disappears is the one from that README's line 1205.

The brief's command, rerun in this run:

    CYCLE among: EntropyProfilesAndGaussianModelsPartII, RealisationOfMatrixRankFunctionalsPartII
    CYCLE through open pull requests: RealisationOfMatrixRankFunctionalsPartII cites EntropyProfilesAndGaussianModelsPartII; EntropyProfilesAndGaussianModelsPartII (#7129) cites RealisationOfMatrixRankFunctionalsPartII (no merge order exists while all of these stand)
    depcheck: 41 roadmaps, 139 edges, 2 problem(s)

**Repair round (`depcheck=2`): this package cannot clear the two lines, so I changed no deliverable for them.** Both lines come from one false edge, which is built from another roadmap's README.

- **Where the reverse edge comes from.** I ran the checker's own reader (`depgraph._units` and `depgraph.supplier_edges`) on the README of EntropyProfilesAndGaussianModelsPartII at its open head (#7129).
  - It names this roadmap in exactly one supplier unit: README line 1205, in `## Scope and ownership`. The line reads "*Layer 6* belongs with RealisationOfMatrixRankFunctionalsPartII, a planned second part of RealisationOfMatrixRankFunctionals: … They are stated here in a layer of their own, which uses only the base and the suppliers. …".
  - The word "suppliers" makes `SUPPLY_LINE` take the line as a supplier statement.
  - That roadmap declares no consumer, so the mention becomes an edge. Its `## Downstream consumers` paragraphs say "is planned to use", which the checker does not read as a declaration.
  - Its needs lines, Dependencies sections and supplier contracts never name this roadmap.
  - The package round gave line 1206: that is the line number in the `roadmaps show` output, whose first line is a header comment.
- **Mathematically there is no cycle.** EntropyProfilesAndGaussianModelsPartII uses nothing of this roadmap. Its Layer 6 rests on its own suppliers and states:
  - flowing families;
  - the closed-system realisation (6.3);
  - closed realisations of a column functional, with their existence (6.4);
  - scalar laws from dense generation (6.5).

  This roadmap cites those sections, and the edge points downward: that roadmap is at 502 in ORDER and this one at 503. The citations are in:
  - the needs lines of 5.1, 5.2, 6.2 and 7.2;
  - the Dependencies of Layers 5–7;
  - `### From TauCetiRoadmap.EntropyProfilesAndGaussianModelsPartII`.
- **Why nothing here can clear it.** The edge into this roadmap is built from the other README alone; no line of this README enters it. The only change here that would clear the two lines is to drop every citation of EntropyProfilesAndGaussianModelsPartII 6.3–6.5. That leaves two outcomes, and both are wrong:
  - this roadmap restates that Layer 6. That would give the same statements a second owner, which the ownership rule forbids, since that roadmap comes earlier in the order;
  - or 5.2, 6.2 and 7.2 lose the supplier of what they use: the definition of a closed realisation of a column functional, the existence of closed realisations, and the law q·S = scale_t(S).

  Moving the citations into prose that the checker does not read would keep the dependency and only hide it from the check. I did none of these.
- **The repair belongs to the other roadmap, and I tested it on a scratch copy.** Either of two one-line changes to the README of EntropyProfilesAndGaussianModelsPartII removes its edge to this roadmap, and with it both lines. I checked each with the checker's `supplier_edges` on a scratch copy of the head: the edge's line list went from `[1205]` to `[]`.
  - (a) In that Scope line, replace "which uses only the base and the suppliers" with wording that does not contain "supplier", for example "which uses only the base and the roadmaps cited in its needs lines".
  - (b) In its `## Downstream consumers`, add the paragraph "RealisationOfMatrixRankFunctionalsPartII consumes the closed realisations of Layer 6 (6.3, 6.4) and the scalar laws of 6.5." This is also true as a record: these are exactly the sections this roadmap uses.

  Both changes revise the open pull request of that roadmap, outside this job's folder. Only such a revision clears the two lines; another repair round of this package cannot.

There is no UPWARD line and no `moved:` line.

**Full gate on a scratch copy** (`gate <scratch>/gatewt RealisationOfMatrixRankFunctionalsPartII`):

    set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=2 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` is an artefact of the scratch copy, which is not a repository. `depcheck=2` is the CYCLE above.

Other worker checks, run locally:

- `additions.package_problems`: `[]`;
- `board.file_problems` on each deliverable: `[]`;
- `gates.manifest_text_problems`: `[]`;
- `roadmaps resolve` on the README: no citation and no Lean name found nowhere.

## Supplier citations added or changed here

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 (Checks) | LatticeSystemsWithRealScalingAndPlaces 6.1 | yes | yes | Checks: ℚ satisfies the trivial scalar condition |
| 5.1 (text, Checks) | EntropyProfilesAndGaussianModelsPartII 6.3 | yes | yes | its (1)–(5) and its ℚ-system Check |
| 6.2 (Checks) | RealisationOfMatrixRankFunctionals 9.1 | yes | yes | Checks: r_φ((1), (x₀)) = max(0, φ + x₀) |
| 6.4 | 6.3 (own) | yes | yes | uniqueness of the action |
| 6.4 (Checks) | EntropyProfilesAndGaussianModels 8.5 | yes | yes | "filtration on {0}" is not stable under 𝒢 |
| 7.1 (Checks) | LatticeSystemsWithRealScalingAndPlaces 6.1, 7.2 | yes | yes | 6.1(b): no v-scalar condition with v ≠ 0 when q is not bijective; 7.2: rel(o^ι, p·o^ι) = v(det p) |
| 7.2 (Checks) | LatticeSystemsWithRealScalingAndPlaces 6.1 | yes | yes | Check: ℓ·o = o ≠ scale_1(o) for E = ℚ |
| 2.1(c) | RealisationOfMatrixRankFunctionals 2.3 | yes | yes | e(U) = p(1[U∘g] ∩ ker k), [k; p] right-invertible |
| Layer 6 definition | EntropyProfilesAndGaussianModelsPartII 6.4 | yes | yes | its route shows U[s] is a lattice ("Then X is a lattice with ind X = …") |

## Sources

No fetch and no request: AAC26 is the only source and is certified. Its version note and locator now say "README" instead of "design README". The version note is 977 characters. No locator changed.

## Stale sentences in suppliers (not edited here)

These suppliers still describe this roadmap as the place of the closed-system realisation of shift-preorder functionals, which is EntropyProfilesAndGaussianModelsPartII 6.3:

- the Downstream and Scope sentences of RealisationOfMatrixRankFunctionals;
- the Downstream and Scope sentences of LatticeSystemsWithRealScalingAndPlaces.

This README's Scope says so. Nothing here depends on those sentences.
