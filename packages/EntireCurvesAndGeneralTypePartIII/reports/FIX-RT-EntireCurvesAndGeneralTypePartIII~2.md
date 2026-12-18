# FIX-RT-EntireCurvesAndGeneralTypePartIII~2

This round repairs red-team round 2, passes a and b, both of head fce2b69. Both passes accepted the roadmap and raised no finding (no F or R item). Between them they raised two small corrections and two format notes, with no overlap. All four hold and are applied below, each in its own section.

Three files changed:
- `packages/EntireCurvesAndGeneralTypePartIII/README.md`, 8 lines changed and 1 added:
  - the Sources convention;
  - the needs lines of 12.3(e) and (56);
  - the routes of (54) and (14);
  - step 1 of the route of (21) and step 2 of the route of (27);
  - one new bullet in the Tau Ceti contract.
- `packages/EntireCurvesAndGeneralTypePartIII/Suggested.lean`: the body and docstring of `fsLength`, and one import line. No declaration changed its type.
- `packages/EntireCurvesAndGeneralTypePartIII/sources.toml`: the `version_note` of AAC26.

`metadata.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`) are unchanged. No statement changed its hypotheses or its conclusion. Pass b's question for the author (the reading of "subharmonic" in SingularHermitianMetricsAndL2Methods §0.1) is a question, not a finding. Neither review's section for the human reviewers asks for a change, and none was made for them. That section covers the scope decision, the licence of AAC26, and the base roadmap being only a design on the board.

## RT-EntireCurvesAndGeneralTypePartIII~2a/C01 (small correction) — applied

**What changed.** Manifest: "… no identifier or line of it is reused" → "Of its identifiers only pts, Cone with its fields eqn and smooth, and the field monic of branched-cover data are reused; of its lines only the last of the smoothness condition of Cone recurs in Suggested.lean." The README Sources convention gains the field `monic` of `BranchedCoverData`.

**Verification.** The review is right, and the manifest's "no line" was also wrong. The check was mechanical: the declaration and field names of `Suggested.lean` were compared with the declarations and structure fields of the development.
- Cone.lean: `structure Cone` (AAC26 Cone.lean line 18); fields `eqn` and `smooth` (lines 21 and 24); `def pts` (line 55).
- EqnRoot.lean: field `monic` (AAC26 EqnRoot.lean line 21); `def pts` (line 29).
- No other identifier of the file (`r`, `c`, `dim_eq`, `isHomogeneous`, `IsTangent`, `IsFrame`, `IsClassP`, …) is declared in the development's Space.lean, Cone.lean, EqnRoot.lean or Brody.lean.

The whole-line comparison covered all 83 files of the development folder that were read; whitespace and line numbers were ignored. It found:
- one line of mathematical content in common: the last line of the `smooth` field of `Cone` (AAC26 Cone.lean line 26, `Suggested.lean` line 76);
- otherwise only `structure Cone (N n : ℕ) where`, `namespace Cone`, `end Cone`, `noncomputable section` and the `variable` lines.

The manifest now says exactly this. The README sentence speaks of identifiers only, and it gains `monic`. The repository is Apache-2.0, as the manifest records. The Lean line stays as it is: rewording it only to avoid matching the development would change nothing mathematical, and Part II restates the same structure.

The `version_note` had to stay within the manifest's 1000-character field limit, so "read through the service" became "read" in the sentence on the 32 further files. It is now 994 characters, and `gates.manifest_text_problems` returns `[]`.

**Pattern.** The only other reuse statements are the Sources convention (README line 28), now aligned, and the module docstring of `Suggested.lean`, which makes no reuse claim.

## RT-EntireCurvesAndGeneralTypePartIII~2a/N01 (format note) — applied

**What changed.** Needs line of 12.3(e): "EntireCurvesAndGeneralTypePartII §§8.2(b) and 8.3" → "EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3".

**Verification.** The route opens with "every supersolution at level δ is smooth". That is the definition in EntireCurvesAndGeneralTypePartII §8.2(a), at the head of its open pull request: a supersolution is a scale-invariant φ, which is smooth on ℂ^N ∖ {0}.

**Pattern.** Every needs line that cites EntireCurvesAndGeneralTypePartII was checked:
- (55) lists §8.2(a).
- (58) lists §§8.2(a) and 8.2(b).
- (56) did not. Its statement assumes "ψ is a supersolution at level δ at y", which is §8.2(a). Its needs line now reads "EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3".
- The Layer 12 Dependencies paragraph already names §8.2 whole.

## RT-EntireCurvesAndGeneralTypePartIII~2b/C01 (small correction) — applied

**What changed.** Route of (14).
- Step 1: density of compactly supported smooth forms → cut-offs η_k·f that converge, with T* and S, for every f ∈ Dom T* ∩ Dom S.
- Step 2: (11) on smooth forms → (12) on compactly supported f ∈ Dom T* ∩ Dom S (for smooth f, (11)), then Fatou's lemma for every f.

**Verification.** The review is right: no step of the old route used (12), yet the needs line listed it. Its suggested repair holds; the details are below.
- *Domains.* For u ∈ Dom T, ∂̄(η_k·u) = η_k·∂̄u + u·∂̄η_k. Here ∫|u|²·|∂̄η_k|²·e^(−(φ−ψ)) ≤ (n/2)·b·∫|u|²·e^(−(φ−2ψ)), because |∂̄η|² ≤ (n/2)·‖Dη‖² for real η and the operator norm for ‖·‖_∞. So η_k·f ∈ Dom T*, and likewise η_k·f ∈ Dom S.
- *Error terms.* T*(η·f) − η·T*f = −e^(−ψ)·Σ_j ∂_jη·f_j, whose H_1-norm squared is ∫|Σ_j ∂_jη·f_j|²·e^(−φ). S(η·f) − η·Sf = ∂̄η ∧ f, and |∂̄η ∧ f| ≤ |∂̄η|·|f|. Both are at most (n/2)·b·∫_(supp Dη_k) |f|²·e^(−(φ−ψ)). This tends to 0 by dominated convergence, since every point of Ω leaves supp Dη_k for large k. The text writes the constant as n·b.
- *Hypotheses of (12) for compactly supported f.*
  - f ∈ Dom T* makes Σ_j ∂_j(e^(−(φ−ψ))·f_j) square integrable on Ω. The weights are smooth, so Σ_j ∂_jf_j is square integrable.
  - f ∈ Dom S makes the components ∂̄_jf_k − ∂̄_kf_j square integrable.
  - All of these vanish off the support of f.
  - (12) asks for φ smooth on all of ℂ^n. Its integrands see φ only on the support of f, so φ is replaced by a smooth function equal to it near there.
- *Inequality.* |Σ_j δ_jf_j|² ≤ 2·|Σ_j δ_jf_j + Σ_j ∂_jψ·f_j|² + 2·|∂ψ|²·|f|². Together with Lev(φ) ≥ Lev(φ_0) + 2|∂ψ|²·|·|², this gives ∫Lev(φ_0; f)·e^(−φ) ≤ 2‖T*f‖² + ‖Sf‖². The cancelled term is finite because f has compact support.
- *Limit.* Lev(φ_0; y; η_k·f) = η_k²·Lev(φ_0; y; f) ≥ 0 by admissibility, so Fatou's lemma and step 1 give the inequality for f.

Step 3 uses only this inequality and is unchanged. The Remark of 14.2 ("(12) and (14) use it in this form") is now borne out by the text.

**Pattern.** Every needs line was compared with its route by a script that lists the own items a block's text never names. The (14)/(12) case was the only item a route did not use at all. Three items were used but only implicitly, and each is now named in the route:
- (21), step 1, now says "by 13.1(b) (through 12.2(d)(ii), as its last bullet says)". 12.2(d) is on its needs line.
- (27), step 2, now says "(16.1(b), whose first bullet rests on 12.2(d)(ii))". 12.2(d) is on its needs line.
- (54) now cites EntireCurvesAndGeneralType §4.3(b)(iv), already on its needs line, at "choose a frame through y". In the board design of that roadmap, (iv) says that there is a frame through every point.

The script's other hits are items used by name: class P is 12.1(a), the disc form is 13.1(a), an admissible triple is 14.4(a), det ≥ c at a point is 12.1(b), and "scale-invariant" in the statement of (54) is EntireCurvesAndGeneralType §4.5.

## RT-EntireCurvesAndGeneralTypePartIII~2b/N01 (format note) — applied

**What changed.** `fsLength` body: `(‖y‖ ^ 2 * ‖V‖ ^ 2 - ‖⟪y, V⟫_ℂ‖ ^ 2) / ‖y‖ ^ 4` → `Real.pi * (TauCeti.fubiniStudyHermitian ℂ y V V).re`, the body of EntireCurvesAndGeneralTypePartII (and of the Part IV package). Also new: the docstring clause, the import `TauCeti.Analysis.InnerProductSpace.FubiniStudy`, and a Tau Ceti contract bullet for `TauCeti.fubiniStudyHermitian`.

**Verification.** At the pin, `TauCeti.fubiniStudyHermitian 𝕜 z v w = (‖z‖²⟪v, w⟫ − ⟪v, z⟫⟪z, w⟫)/(π‖z‖⁴)` (FubiniStudy.lean, `fubiniStudyHermitian_apply`). So π·Re H_y(V, V) = (|y|²|V|² − |⟪y, V⟫|²)/|y|⁴ for y ≠ 0, and both bodies are 0 at y = 0. A scratch Lean proof of the equality of the two bodies for all y and V elaborated (exit 0). Nothing of it is in the package. All 36 elaborated types are unchanged, `fsLength` included.

**Pattern.** `fsLength` was the only restated carrier whose body differed from Part II's file at its open head. A mechanical comparison found the other shared bodies identical: `Cone`, `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame`, `gramDet`, `lev`, `hermForm`, `Cone.IsCurvatureField`, `IsScaleInvariant`, `omega`, `potential`, `Cone.IsSupersolutionAt` and `Cone.IsSupersolution`. `frameOf` and `Cone.phiMin` have no counterpart in that file.

## Checks

- **Elaboration.** `lake env lean packages/EntireCurvesAndGeneralTypePartIII/Suggested.lean` from the content checkout exits 0, with only the five `declaration uses 'sorry'` warnings, at lines 256, 287, 299, 334 and 362. No object file had to be built.
- **Binders.** All 36 declarations were checked with `#check @` in one scratch file: the current file plus the 36 `#check` lines. After stripping positions, its output is identical line for line (165 lines) to the same check on the recorded copy of this head. No type changed, and no binder was lost.
- **Dependency check** (output, verbatim):

      depcheck: 45 roadmaps, 151 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- **Full gate on a scratch copy of the three package files:** every count is 0 except `git=1` ("not a git repository"), which comes from the scratch copy.
- **Manifest:** `gates.manifest_text_problems` returns `[]`.
- **Worker checks:** `board.file_problems` returns `[]` for the README, `Suggested.lean`, the manifest and this report. `replies.coverage_problems` returns `[]` for both reviews, and `additions.package_problems` returns `[]`.
- **Citations** (`roadmaps resolve`): no Lean name is unresolved. The only cross-roadmap lead is EntireCurvesAndGeneralType, which is not on main and is in no open pull request. This was already so at this head: it is a board design.

### Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| (14), step 1, error bound | n = 1, η(z) = Re z | Dη = (1, 0), operator norm 1; abs(∂η)² = 1/4 ≤ (n/2)·1 = 1/2 | bound holds | as written |
| (14), step 1, tails | n = 1, φ = abs(z)², ψ = 0, f = 1 | ‖f‖² = ∫e^(−abs(z)²) = π; tail outside the disc of radius R is π·e^(−R²) → 0 | tends to 0 | as written |
| (14), step 2 | n = 1, φ = φ_0 = abs(z)², ψ = 0, f = 1 (by cut-offs) | δ_1f = −conj(z); ‖T*f‖² = ∫abs(z)²e^(−abs(z)²) = π; left side ∫Lev·e^(−φ) = π; π ≤ 2π + 0 | holds | as written |
| (14), Fatou step | Lev(φ_0) of either sign | admissibility (14.4(a)) gives Lev(φ_0) ≥ 0, so η_k²·Lev(φ_0; f) ≥ 0 | Fatou applies | none |
| (14), Check | Ω = ℂ, ψ = 0, η_k = θ(z/k) | ‖Dη_k‖ ≤ ‖Dθ‖/k, so b = ‖Dθ‖²; conclusion asks ≤ 2π, h = 0 gives π | unchanged | none |
| `fsLength` | y = 2e_1, V = e_2; y = 0; y = e_1, V = e_1; y = (1, 1), V = (1, i) | old 1/4, 0, 0, (4 − 2)/4 = 1/2; new π·(4·1 − 0)/(16π) = 1/4, 0, 0, 1/2 | equal | body replaced |
| 12.3(e) needs | the route's first sentence | §8.2(a): a supersolution is scale-invariant, so smooth off 0 | needed | §8.2(a) added |
| (56) needs | its hypothesis "supersolution at level δ at y" | definition of EntireCurvesAndGeneralTypePartII §8.2(a) | needed | §8.2(a) added |
| (21), step 1 | n = 1, c = 1, w = abs(z)² | Levi matrix 1 ≥ 0, det 1 ≥ 1; the last bullet of 13.1(b) needs n ≥ 1 and c > 0, which (21) assumes | holds | citation named |
| (27), step 2 | trivial cover, w = abs(ξ)² | (ii) ⇒ (i) of 16.1(b) needs n ≥ 1, which (27) assumes; W_m = m·abs(ξ)² + τm·ℓ has Levi matrix ≥ m·I | holds | citation named |
| (54), frame through y | C = ℂ² (n = 1) | T_y = ℂ², (y, V) with V ∉ ℂ·y is a frame through y | holds | citation named |
| Manifest reuse sentence | identifiers and whole lines against 83 files | shared identifiers Cone, eqn, smooth, pts, monic; one content line | true as now worded | rewritten |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.3 (e) | EntireCurvesAndGeneralTypePartII §8.2(a) | open head | yes | "A supersolution at level δ is a scale-invariant φ …" |
| 12.3 (e) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3 | open head | yes | unchanged citations |
| 12.5 (56) | EntireCurvesAndGeneralTypePartII §8.2(a) | open head | yes | supersolution at level δ at a point |
| 12.4 (54) | EntireCurvesAndGeneralType §4.3(b)(iv) | board design only | yes | "so there is a frame through every point"; already on the needs line |
| 15.4 (21), 16.4 (27) | own sections 12.2(d)(ii), 13.1(b), 16.1(b) | this README | yes | no other roadmap cited |
| Tau Ceti contract | `TauCeti.fubiniStudyHermitian` | pin | yes | `TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`, `fubiniStudyHermitian_apply` |

Ownership against open pull requests: no new construction was introduced. `TauCeti.fubiniStudyHermitian` is a pinned library declaration, already used by EntireCurvesAndGeneralTypePartII at its open head.

## Notes for the maintainer

- No Lean name changed. No README id was added, removed or renumbered. The changed body of `fsLength` agrees with EntireCurvesAndGeneralTypePartII and with the Part IV package, so the three restatements are now identical.
- The base roadmap EntireCurvesAndGeneralType is still only a design on the board, as both reviews note for the human reviewers. The added inline citation of its §4.3(b)(iv) is checked against that design. Like the other base citations, it should be checked again when the base has a README.
