# Review of YangMillsConnectionsAndCaloricGauge (pull request #5317 at 0ef49f3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `5c0b808`, with the pull request's title and description read against this head. Both small corrections the previous review made on the changed lines are repaired: the §6.10 contract entry now cites OhTataru-TopClass Lemma 6.4 with its hypotheses (simple `𝔤`, highest roots of length `√2`), which the source supports, and §7.7's Needs line and Layer 7's Dependencies name LieGroups §6.6, which states the map `𝔰𝔲(2) → 𝔤` that §7.7 composes with `A_BPST`. The title and description agree with the head. Accepted with no finding; two small corrections and two format notes on untouched text are carried over, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: five supplier gaps on PDE remain declared

`lp-neumann-ball`, `lp-divcurl-normal-ball`, `hardy-inequality`, `vector-valued-wkp` and `inhomogeneous-besov-partition` are still declared: the "What PDE must provide" paragraphs (README lines 2495–2507), the tokens in Layers 2–6, and item (a) of the `Suggested.lean` docstring. A reader cannot follow them to a stated section, since PDE on `main` states none of them.

The repair belongs in a separate pull request: the `L^p` Neumann problem and the `L^p` div–curl estimate as a new section at the end of PDE Layer 5; Hardy's inequality and the classes `W^{k,p}(Ω; V)` at the end of PDE Layer 1; the inhomogeneous partition with its Besov norms at the end of PDE Layer 7; then cite them here and delete the five paragraphs.

## C02 — Untouched text: §1.6 does not name the pinned declarations that realise `γ₀`, and the `Suggested.lean` docstring still lists `γ₀` as something to build

A reader cannot tell that §1.6's `γ₀` and the `QuadraticMap.lieBracketNorm` that LieGroups §6.10 uses are one object. At the pin, `TauCeti/Algebra/Lie/BracketNorm.lean` declares `QuadraticMap.lieBracketNorm` with `lieBracketNorm_smul`, `lieBracketNorm_of_isLieAbelian` and the attainment and product statements the previous review listed. An `*In Tau Ceti:*` line in §1.6 naming them, the statement kept, would record it; item (b) of the docstring (lines 32–34 of `Suggested.lean`) would then drop "the structure constant `γ₀`".

## N01 — Untouched text: about 140 README lines and two `Suggested.lean` docstrings cite sources by line numbers of a text extraction

For example "OhTataru-TopClass Theorem 1.32, lines 910–918" in §7.7. The theorem, equation and section numbers are what a reader can use; the line ranges would be dropped, as the repaired §6.10 entry now does.

## N02 — LieGroups §5.5, which this pull request adds, is added under the same id by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629

The second to merge renumbers its addition and its citations. This roadmap cites only §6.6 and §6.10, which no other open pull request adds or drops; the description already says so.

## Previous findings

The previous report (of `5c0b808`) had no finding (no R-numbered point). Its small corrections and notes:

- C01 (line-number locator and wrong route in the §6.10 contract entry) — repaired: "For simple `𝔤` normalised so that the highest roots have length `√2`, this is OhTataru-TopClass Lemma 6.4. Consumed by §7.7."
- C02 (§6.6 missing from §7.7's Needs) — repaired: "*Needs:* LieGroups §6.6 and §6.10; 1.6, 7.5, 7.6." and "Layers 1, 3–6; Yamabe Y2; PDE §1.4 and §2.3; LieGroups §6.6 and §6.10."
- C03 (five inherited PDE gaps) — not repaired, untouched text: C01 above.
- C04 (§1.6 and the pinned `lieBracketNorm`) — not repaired, untouched text: C02 above.
- N01 (line-number locators) — not repaired elsewhere: N01 above.
- N02 (shared LieGroups §5.5) — unchanged: N02 above.

No repair introduced a new problem.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| New contract sentence: for simple `𝔤` with highest roots of length `√2`, §6.10 is Lemma 6.4 | `SU(2)`, `−tr` | source (6.3): `⟨α,α⟩=2`, bound `√2|A||B|`, equality on `i_α, j_α, k_α`; §6.10: `‖α‖²=α(α♯)=2`, `γ₀=√2`; `X=diag(i,−i)`, `Y=[[0,1],[−1,0]]`: `|[X,Y]|²=8=2·2·2` | agree, `√2` | none |
| same, "simple" needed for the sentence | `𝔰𝔲(2)⊕𝔰𝔲(2)`, `−tr ⊕ −4tr` | `‖α₁‖²=2`, `‖α₂‖²=½`: one normalisation cannot give all highest roots length `√2`; §6.10 still gives `max=√2` | restriction to simple `𝔤` is right | none |
| §7.7 Needs now cites §6.6: `dφ_α(diag(i,−i))=α∨` gives the `φ` of the upper bound | `SU(2)`, `−tr` | `α∨=diag(i,−i)`, `φ_α=id`, `c=1`, `ℰ_e=8π²=16π²/(√2)²` | equal | none |
| same | `SO(3)`, `−½tr`, `φ_α` the double cover | `⟨φX,φX⟩=2·(−tr X²)`, `c=2`; `γ₀(𝔰𝔬(3))=1` (`[L₁,L₂]=L₃`, unit vectors); `ℰ_e=8π²·2=16π²=16π²/1²` | equal | none |

The rows for the untouched statements stand as in the previous review, of `5c0b808`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.7, Needs (line 1356) | LieGroups §6.6 | yes, on `main` and at this head (unit "6.6 Rank-one representatives") | yes: compact `𝔰𝔲(2)` subalgebra of each root, `φ_α : SU(2) → G`, `dφ_α(diag(i,−i)) = α∨` | used on `G⁰` |
| §7.7, Needs (line 1356) | LieGroups §6.10 | yes, added by this pull request after §6.9 | yes: compact connected `G`, any `ad`-invariant positive `B`, noncommutative `𝔤`; `γ₀ = max ‖α‖ = γ₀(𝔰_α)` for a longest root | unchanged since `5c0b808` |
| Layer 7, Dependencies (line 1365) | LieGroups §6.6, §6.10 | yes | yes | as above |
| Layer 7, Dependencies | Yamabe Y2; PDE §1.4, §2.3 | on `main` (previous review) | not re-read | entries unchanged |
| Contracts, §6.10 entry (lines 2571–2578) | LieGroups §6.10 | yes | yes; hypotheses restated faithfully | source sentence now by lemma number |

- Source locators checked: 2 in OhTataru-TopClass, normalisation (6.3) (line 2337) and Lemma 6.4 with its proof (lines 2381–2401); the lemma's standing hypothesis is simple `𝔤` (line 2333, Theorem 6.1 at line 2340). The seeded sample has no target in the changed passages.
- Library: `QuadraticMap.lieBracketNorm`, `lieBracketNorm_of_isLieAbelian`, `lieBracketNorm_smul` seen in `TauCeti/Algebra/Lie/BracketNorm.lean` at the pin.
- Cross-roadmap: LieGroups §6.6 and §6.10 read at this head; LieGroups' Downstream consumers names this roadmap's §7.7 for §6.10; no `compact-su2-subalgebra` token remains in the folder.
- Automatic checks re-run: all text, Lean-form, gap and dependency checks clean; five inherited gaps (C01); the outside-folder check set aside below.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warnings at lines 139 and 152; the file is unchanged by this pull request.
- Pull request text against the head: 7 new units in 5 suppliers (headings `0.4`, `5.5`, `6.10`, `9.4`, `7.10`, `7.11`, `4.10` counted in the diff); 6 gap tokens leave 2 consumers (5 in TensorProductCombinatorics, `compact-su2-subalgebra` here) and none is added; 7 READMEs and 3 Lean files changed; for this folder, 23 lines, no heading, layer or Lean declaration removed, LieGroups (already a supplier, on `main`) the only roadmap newly cited by section. No sentence contradicted; nothing a reader must know is unstated.
- Record: 10 layers at the merge base, all kept with their titles.

Overlap check: read GeometricWaveEquations, PDE and IncompressibleFluids on `main` (scope as in the previous review; the change adds no object); nothing shared. `γ₀` is Tau Ceti's `QuadraticMap.lieBracketNorm`, its root-length formula is LieGroups §6.10 (this pull request), `E_GS` is this roadmap's §7.7. The other pull request that touches this folder, #5417, merges cleanly and the description orders it after this one.

Source independence: changed passages only; 3 changed passages compared with 1 source (OhTataru-TopClass Lemma 6.4 and normalisation (6.3)), none shared beyond notation; largest share OhTataru-TopClass, 56 of 150 source citations; no layer added, removed or reordered, so contents not compared again.

Research link: the headline targets are the gauge-theoretic inputs of Oh and Tataru's proof (2017) of the threshold conjecture for the energy-critical hyperbolic Yang–Mills equation: topological classes, the energy gap and `E_GS = 16π²/γ₀²`, the Dichotomy and Threshold Theorems for the heat flow, the caloric manifold. Rests on the README Summary and OhTataru-TopClass Theorem 1.32.

## Not verifiable

- The printed journal page of OhTataru-TopClass Lemma 6.4: only the arXiv version was read; the README cites the lemma number alone.
- PDE §1.4 and §2.3 and Yamabe Y2 were not re-read: those entries of the changed Dependencies line are unchanged.

Automatic checks set aside as false positives: the check for changes outside the folder, run without the list of this pull request's own folders, flags edited old lines in the LieGroups, LieHighestWeight, SchurWeyl, SmoothRepresentationsOfLocalGroupsPartII and TensorProductCombinatorics folders; those folders are this pull request's own, each with a review of its own, and none is this roadmap's text.

## Source issues

- none

## For the human reviewers

- none
