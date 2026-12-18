# FIX-RT-EntireCurvesAndGeneralTypePartIII~1

This round repairs red-team round 1, passes a and b, both of head dcb241a. Both passes accepted the roadmap and raised no finding (no F or R item). Between them they raised six small corrections and eight format notes. Four items appear in both reviews, and each such pair is settled once below, in a section that names both ids. Nine are applied as asked. One pair (a/C01, b/C01) is applied differently: the fix takes review a's second option, not review b's extra Summary bullet.

Three files changed:
- `packages/EntireCurvesAndGeneralTypePartIII/README.md`, 19 lines:
  - the Summary;
  - Conventions;
  - the source parentheses of (6), (14), (26) and (58);
  - the needs lines of 13.1(e), (5), (19), (25) and (27);
  - the route of (19), step 4, and the route of (20);
  - the Remark of 14.2;
  - Layer 16 Dependencies;
  - two boundary paragraphs;
  - the Mathlib contract.
- `packages/EntireCurvesAndGeneralTypePartIII/Suggested.lean`: the module docstring and the docstring of `Cone.envelope_viscosity_bound`. No declaration changed.
- `packages/EntireCurvesAndGeneralTypePartIII/sources.toml`: the `version_note` of AAC26.

`metadata.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`) are unchanged. No statement changed its hypotheses or its conclusion. Neither review's section for the human reviewers asks for a change, and none was made for them (licence of AAC26, the base roadmap being a board design, scope).

## RT-EntireCurvesAndGeneralTypePartIII~1a/C01, RT-EntireCurvesAndGeneralTypePartIII~1b/C01 (small correction) — applied differently

**What changed.** Conventions, "Formal statements": "states the five headline theorems (4), (58), (19), (21) and (29)" → "states the four headline theorems of the Summary, (4), (58), (21) and (29), and the peak functions with Gaussian decay (19), the L² step on which the bump property (21) rests". The `Suggested.lean` module docstring says the same.

**Verification.** The mismatch is real. Before the fix:
- the Summary listed four theorems;
- the Conventions and the docstring spoke of five, and `exists_peak_function` had no Summary bullet.

Review a offered two repairs, and the fix is its second. Review b asked for a fifth Summary bullet. That bullet is not added, for two reasons:
- The brief's opening overview lists "its headline theorems, two to four".
- The overview already runs to about 750 words, against a guide of about 500 for a long roadmap.

(19) is a step toward (21): the route of (21), step 3, applies (19) with the constant C_1 for (σ²l, σ²Λ), and the needs line of (21) lists (19). The new wording says exactly that. The Lean file is unchanged apart from its docstring. This is the form EntireCurvesAndGeneralTypePartII uses for its two non-headline Lean statements.

**Pattern.** "these five" in the last sentence of the same convention still counts the five Lean theorems, which are now four headlines plus (19). The docstring of `exists_peak_function` makes no headline claim. No other place counts headlines.

## RT-EntireCurvesAndGeneralTypePartIII~1a/C02 (small correction) — applied

**What changed.** The Remark after (11): "of SingularHermitianMetricsAndL2Methods §3.2 with η ≡ 1" → "… with η ≡ 1, in the limit λ → 0". The boundary paragraph on plurisubharmonic functions and L² methods, which says the same of (11), now reads "with η ≡ 1 and in the limit λ → 0".

**Verification.** SingularHermitianMetricsAndL2Methods §3.2 on main states the inequality ‖(η + λ)^(1/2)∂̄*u‖² + ‖η^(1/2)∂̄u‖² ≥ ⟨⟨[η·iΘ − i∂∂̄η − iλ⁻¹∂η∧∂̄η, Λ]u, u⟩⟩ for smooth η, λ > 0.
- With η ≡ 1 the terms in ∂η and ∂∂̄η vanish, and the inequality reads (1 + λ)‖∂̄*u‖² + ‖∂̄u‖² ≥ ⟨⟨[iΘ, Λ]u, u⟩⟩.
- (11) has coefficient 1 on its ∂̄* term. It is therefore the limit λ → 0, equivalently the statement for every λ > 0. It is not an instance.
- Witness, from (11)'s own Check, with n = 1, φ = |z|², α = e^(0·|z|²) cut off (a = c = 1): ‖∂̄*‖-term = π, ∂̄-term = 0, right side π. (11) holds with equality. The §3.2 form at λ > 0 gives (1 + λ)π > π, strict.
- §3.2's own first Check says "η ≡ 1 … with λ → 0".

**Pattern.** The boundary paragraph was the only other place relating (11) to §3.2. It was repaired, as above.

## RT-EntireCurvesAndGeneralTypePartIII~1a/C03, RT-EntireCurvesAndGeneralTypePartIII~1b/N01 (small correction) — applied

**What changed.** In the source parentheses of (14) and (26), the clauses ", a file of the development the sources service does not read; the statement is read in Space.lean" and "… in EqnRoot.lean" are deleted, leaving "proof in AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean" and "proof in AH/PlurisubharmonicWeights/NormIdentityKey.lean".

**Verification.** Both files are in the sources cache, fetched by the sources service from the repository's GitHub file pages at commit 91ea0fd. Neither contains `sorry`, `admit` or `axiom`.
- AAC26, DifferentiableOnConstHM.lean extraction, line 986: `theorem differentiableOnConstHM : ArithmeticHyperbolicCondition_40`.
- AAC26, NormIdentityKey.lean extraction, line 1426: `theorem normIdentityKey : ArithmeticHyperbolicCondition_5`.
- In AH/AnalyticStepProofs/BirationalData.lean (AAC26 extraction lines 26 and 38; step k sits at line 12 + k), step 14 is the field of type `ArithmeticHyperbolicCondition_40` and step 26 the field of type `ArithmeticHyperbolicCondition_5`.

So each file proves the step it is cited for, and the deleted clause described an earlier state of the tools, not the source.

**Pattern.** The same sentence stood in the AAC26 `version_note` of `sources.toml`. It now reads: "32 further files of the folder were read through the service and contain no sorry, admit or axiom, among them PlurisubharmonicWeights/DifferentiableOnConstHM.lean and PlurisubharmonicWeights/NormIdentityKey.lean, which end with the theorems proving steps 14 and 26." No other README line mentions the sources service.

## RT-EntireCurvesAndGeneralTypePartIII~1a/C04, RT-EntireCurvesAndGeneralTypePartIII~1b/N02 (small correction) — applied

**What changed.** The Mathlib contract (Measure and integration): "(`measureSpaceOfInnerProductSpace`, `OrthonormalBasis.volume_parallelepiped`, `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`)" → "(`measureSpaceOfInnerProductSpace`, `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean`; `OrthonormalBasis.volume_parallelepiped`, `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`)".

**Verification.** At the pinned Mathlib, `instance (priority := 100) measureSpaceOfInnerProductSpace` is at `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean` line 310. `theorem OrthonormalBasis.volume_parallelepiped` is at `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean` line 85.

**Pattern.** The contracts attach a file to the declaration written right before it. I scanned all 46 name–file pairs of the Mathlib and Tau Ceti contracts against the pinned sources. The volume pair was the only group with two declarations inside one parenthesis. One more name could be misread the same way: `Real.circleAverage` stood right before "`DiffContOnCl.circleAverage` (`Mathlib/Analysis/Complex/MeanValue.lean`)", but it is defined in `Mathlib/MeasureTheory/Integral/CircleAverage.lean` (line 55). It now carries that file. Every other declaration followed by a file is in that file.

## RT-EntireCurvesAndGeneralTypePartIII~1a/N01 (format note) — applied

**What changed.** The needs line of (19) gains "; for the second Check only, EntireCurvesAndGeneralType §3.2(c)". It is written with the roadmap's name and a sign, so the tools read it as a supplier edge.

**Verification.** The second Check of 15.2 takes a limit of the h obtained as R → ∞ "by normal families (EntireCurvesAndGeneralType §3.2(c))". The base design's §3.2(c)(iii) is normal families in eventual form: h_k holomorphic and bounded on a polydisc about each point for all large k. This is what the Check uses. Layer 15 Dependencies already lists §3.2(c), so no edge is new.

## RT-EntireCurvesAndGeneralTypePartIII~1a/N02, RT-EntireCurvesAndGeneralTypePartIII~1b/N03 (format note) — applied

**What changed.** Boundary paragraph, first item:
- "in its sections 0.1, 0.3(a), 0.3a, 1.2, 3.1 with 3.8, 3.2 and 9.1" → "in SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 0.3a, 1.2, 3.1, 3.8, 3.2 and 9.1";
- "Its §3.8a" → "SingularHermitianMetricsAndL2Methods §3.8a";
- "compares its plurisubharmonic functions with §0.1" → "… with SingularHermitianMetricsAndL2Methods §0.1".

**Verification.** All nine sections exist on main under SingularHermitianMetricsAndL2Methods. The headings are §0.1, §0.3 (clause (a)), §0.3a, §1.2, §3.1, §3.2, §3.8, §3.8a and §9.1. "Of the last two" still names §§3.2 and 9.1, which still end the list.

**Pattern.** Two more bare signs for another roadmap stood in prose:
- the subharmonic-functions boundary, "in the sense of §3.2a" → "in the sense of PDE §3.2a";
- the route of (19), step 4, "and §3.7(a) with the weight Ψ_0" → "and SingularHermitianMetricsAndL2Methods §3.7(a) with the weight Ψ_0". That one opens a new sentence after a sentence citing §3.7(a) with the full name.

The remaining bare signs are left as they are:
- The Scope list "Stated elsewhere and used here" opens each item with the roadmap's name.
- The `### From TauCetiRoadmap.…` subsections of the supplier contracts are read as that roadmap's by the tools.

## RT-EntireCurvesAndGeneralTypePartIII~1a/N03 (format note) — applied

**What changed.** The Summary's first sentence: "… has function field of general type." → "… has function field of general type; and the variant in which the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety."

**Verification.** EntireCurvesAndGeneralTypePartII's Summary (at its open head) carries this variant word for word. The base design's Summary carries it with S(V) and V. Lines 12, 715, 716 and 748 of this README speak of "the family's two theorems", and they now match the opening.

## RT-EntireCurvesAndGeneralTypePartIII~1b/C02 (small correction) — applied

**What changed.**
- (6): "(AAC26, Space.lean, step 6, for the unit ball of ℝ^d; …" → "(AAC26, Space.lean, step 6, which states the ball mean at the centre of the unit ball of ℝ^d; the sphere means and the comparison with PDE §3.2a are this roadmap's; …".
- (58): "step 58, without the condition B(t, r) ⊆ U" → "step 58, which states (ii) and (iii), the latter without the condition B(t, r) ⊆ U, …; clause (i) is this roadmap's".

**Verification.**
- AAC26 line 96 to line 100 (Space.lean): step 6 (`EuclideanSpaceUpperSemicontinuous`, the field at BirationalData.lean extraction line 18) concludes only `w 0 ≤ ⨍ y in ball 0 1, w y`.
- AAC26 Brody.lean extraction, lines 38 to 43: step 58 (`SpaceIsOpenCondition_7`) concludes `ExpCondition U w ∧ ∀ t ∈ U, ∃ r > 0, ∃ c > 0, …`. That is class P and the determinant bound, with no finiteness of the infimum, which the development takes in ℝ.

**Pattern.** The Lean docstring of `Cone.envelope_viscosity_bound` said "(AAC26, step 58.)". It now says "(AAC26, step 58, which states the last two conclusions; the finiteness of `φ_min,δ` is this roadmap's.)". The other departures from the development are already declared at their statements:
- 12.3(e) (infimum in ℝ);
- (15) and (16) (constant 1 against 2);
- (17) (explicit P);
- 16.1(b) (B(ξ, r) ⊆ U);
- 13.1(d), 13.1(e), 14.4(a) and 15.4(a) (own clauses).

## RT-EntireCurvesAndGeneralTypePartIII~1b/N04 (format note) — applied

**What changed.** Needs lines:
- 13.1(e) gains "13.1(a), 13.1(b);";
- (5) gains "12.1(a)";
- (25) gains "13.1(a), 13.1(b)";
- (27) gains "12.1(a)".

Layer 16's Dependencies paragraph gains 12.1(a), 13.1(a) and 13.1(b).

**Verification.** Each added section is earlier than its user, and each use is in the route:
- 13.1(e): its equivalence is between the disc form (13.1(a)) and the viscosity form (13.1(b)).
- (5): it reads "w is bounded and Borel there (12.1(a))".
- (25): step 3 composes with the projection pr (the bullet of 13.1(a) on complex-affine maps) and uses that the viscosity form is local (the bullet of 13.1(b)).
- (27): step 1 cites "16.1(b)(ii), 12.1(a)" for the boundedness of w∘β.

**Pattern.** A scan of every bold-labelled target compared the own ids named in its route with its needs line. After the change it finds no other omission. (5) uses the definition 13.4(c) of its own section; it is not listed, as for the other units of one section.

## RT-EntireCurvesAndGeneralTypePartIII~1b/N05 (format note) — applied

**What changed.** The route of (20) ends with: "This is the case n ≥ 1, where θ is defined. For n = 0, ℂ^0 is a point of measure 1, G is that point, and k = 1 with y_1 that point and c = 1 serves for every ε and s."

**Verification.** For n = 0, θ = (ε/(12√n))^(2n)/(…) is 0/0. The statement is true, as computed in the pass below. The wording follows the n = 0 clause of (10), which already says "ℂ^0 is a point of measure 1".

## Checks

- **Elaboration.** `lake env lean packages/EntireCurvesAndGeneralTypePartIII/Suggested.lean` (run from the content checkout) took 1.2 s. The only output is five warnings "declaration uses `sorry`", at lines 254, 285, 297, 332 and 360. There are no errors. The two `TauCeti.*` imports have up-to-date object files.
- **`#check @name`.** I ran `#check @` on all 36 declarations in one scratch copy of the file, with 0 errors. I compared each elaborated type mechanically, after normalising whitespace and the namespace prefix, with the round's recorded signatures: 36 of 36 are identical. No binder is lost or gained, and only docstrings changed.
- **Dependency check.** `gate --depcheck …/README.md --name EntireCurvesAndGeneralTypePartIII --order …/ORDER.txt --movable --content …` printed:

      depcheck: 45 roadmaps, 151 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line. The count of roadmaps went from 44 to 45, and the edges are unchanged.
- **Full gate on a scratch copy** (README, Suggested.lean and metadata.toml): every check is 0 except `git=1`. That failure ("not a git repository") is an artefact of the scratch copy.
- **Worker checks.** `board.file_problems` on README.md, Suggested.lean, sources.toml and this report returns `[]` for each. `gates.manifest_text_problems` on sources.toml returns `[]`, and no field exceeds 900 characters. `additions.package_problems` with the plan returns `[]`.
- **Citations.** `roadmaps resolve` gives one lead: "EntireCurvesAndGeneralType §3.1: no roadmap … on main or in an open pull request". This is expected, because the base is a board design. No Lean name is unresolved. The lead for EntireCurvesAndGeneralTypePartII §8.2 in the worker's list has gone: that roadmap is now an open roadmap pull request.

### Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, the family's goal and its variant | the Summaries of the base design and of PartII; the README's mentions of "two theorems" (lines 12, 715, 716, 748) | the base and PartII both name the main theorem and the variant (hyperbolic modulo the zero set of a form not vanishing on the variety); 1 + 1 = 2 statements | consistent | clause added |
| Conventions and docstring: four headlines plus (19) | the Lean file; the Summary bullets; the route and needs line of (21) | 5 `theorem`s in Suggested.lean = 4 Summary headlines + `exists_peak_function`; (21) step 3 applies (19) with constants (σ²l, σ²Λ) | consistent | wording |
| (58) attribution | source step 58 (Brody.lean); README (i)–(iii); Lean conclusion; C = ℂ², K = 0, δ = 0 | source has 2 conjuncts (class P, det bound on `ball t r`); README and Lean have 3; for C = ℂ², K = 0, δ = 0 every constant γ is a supersolution, so no D bounds them below and the hypothesis fails: (i) needs the lower bound | (i) is own | attribution |
| (6) attribution | source step 6; E = ℝ, w = abs(x), c = 0, r = 1; dim E = 0 | source: w(0) ≤ ball mean, 0 ≤ 1/2; own clause at x = 0, t = 1/2: sphere mean (1/2 + 1/2)/2 = 1/2 ≥ 0 = w(0); dim 0: ball = {c}, both sides w(c), spheres empty | sphere clause is own | attribution |
| Remark of 14.2 and boundary: (11) against SHML §3.2 | η ≡ 1; constant λ = 1; λ → 0; (11)'s Check with a = c = 1 | η ≡ 1 kills the ∂η terms: (1 + λ)·A + B ≥ C; at a = c = 1, A = π, B = 0, C = π: (11) is equality, (1 + λ)π > π for λ > 0, 2π at λ = 1 | (11) is the limit λ → 0 | wording |
| (20), n = 0 | ℂ^0 = {0} with λ = 1; G = {0}; G = ∅ | k = 1, k·s^0 = 1 ≥ c = 1; B(0, s) = {0} ⊆ G, distance 0 < εs; route's θ has 12√0 = 0 in a denominator; route's c = μ_0/(2·9^0) = 1/2 also works; G = ∅ has λ = 0, excluded | true | clause added |
| (19), second Check, needs §3.2(c) | h_R from (19) for R → ∞, n = 1, v = l·abs(z)² | for y fixed and R ≥ ‖y‖_∞ + 2, abs(h_R)² ≤ C·max e^v on B(y, 1), a bound independent of R: the eventual form of §3.2(c)(iii) applies | uses §3.2(c)(iii) | needs line |
| 13.1(e) needs 13.1(a), (b) | w = abs(z_1)² − ½·abs(z_2)² (its Check) | Lev(w; y; e_2) = −½; both forms fail by definition 13.1(a), 13.1(b) | uses both definitions | needs line |
| (5) needs 12.1(a) | w class P on B̄(y, s′) compact | bounded above (usc on compact), below (finite cover); Borel on Ω | uses 12.1(a) bullet | needs line |
| (25) needs 13.1(a), (b) | pr : ℂ × ℂ^n → ℂ^n, (s, ξ) ↦ ξ | pr complex-linear, so (w∘β_1)∘pr is psh in disc form (13.1(a) bullet); viscosity form local (13.1(b) bullet) | uses both bullets | needs line |
| (27) needs 12.1(a) | w∘β class P on U, B̄(ξ_0, r) ⊆ U compact | bounded on B̄(ξ_0, r) by the second bullet of 12.1(a) | uses 12.1(a) | needs line |
| (19) step 4 citation | SHML §3.7(a) with Ψ_0, A = Λ + 2n | §3.7(a) asks A ≥ 0 and A·abs(z − a)² − φ psh; Lev(Ψ_0) ≤ (Λ + 2n)·abs(·)² on B_e(y, 1/4) | hypotheses met | name added |
| Mathlib contract, volume | the pinned Mathlib | `measureSpaceOfInnerProductSpace` OfBasis.lean line 310; `OrthonormalBasis.volume_parallelepiped` InnerProductSpace.lean line 85 | true | file added |
| (14), (26) proof files | BirationalData.lean lines 26, 38; the two cached files | step 14 = `ArithmeticHyperbolicCondition_40` = type of `differentiableOnConstHM` (line 986); step 26 = `ArithmeticHyperbolicCondition_5` = type of `normIdentityKey` (line 1426) | readable, prove the steps | clause deleted |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (19), needs line | EntireCurvesAndGeneralType §3.2(c) | board design of the base (not on main, no open pull request) | yes | (iii) normal families in eventual form, for the second Check |
| (19), route step 4 | SingularHermitianMetricsAndL2Methods §3.7(a) | yes, main | yes | A ≥ 0 and A·abs(z − a)² − φ plurisubharmonic |
| 13.1(e), needs line | EntireCurvesAndGeneralType §3.1(b) | board design of the base | yes | (i): m(u) − u(0) = ∫ G·Lev(u; z; 1) for u of class C² near the closed disc |
| (25), needs line | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a) and 6.2(b) | board design of the base | yes | unchanged citations; 6.2(b) is step 24 with Ω, r and a |
| (27), needs line | EntireCurvesAndGeneralType §6.2(a) | board design of the base | yes | (i) a point, (iii) a branch through it |
| (6), source parenthesis | PDE §3.2a | yes, main | yes | sphere means on every closed ball in the open set |
| (58), source parenthesis | EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.2(b) (needs line, unchanged) | yes, open roadmap pull request (new roadmap), at its head | yes | supersolutions at a point; infimum in [−∞, +∞] |
| Remark of 14.2; boundary | SingularHermitianMetricsAndL2Methods §3.2 | yes, main | yes, in the limit λ → 0 | its first Check says the same |
| Boundary | SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 0.3a, 1.2, 3.1, 3.8, 3.2, 9.1 and 3.8a | yes, main | n/a | boundary only |
| Boundary | PDE §3.2a | yes, main | n/a | boundary only |

## Notes for the maintainer

- No name that other roadmaps cite changed. No section, layer, label or Lean declaration was added, moved or removed, and no section tag was touched.
- No new target or construction was introduced, so ownership was not searched again. The cited sections of SingularHermitianMetricsAndL2Methods and PDE were re-read on main.
- EntireCurvesAndGeneralTypePartII is now an open roadmap pull request, a new roadmap. At its head, §8.2(a), (b), (e) and §8.3 (43)(i), (iii), (iv) state what this roadmap cites.
- The base EntireCurvesAndGeneralType is still only a board design, as both reviews tell the human reviewers. This roadmap can be ported only after it.
- No text was requested, and `needs-references.toml` was not written.
