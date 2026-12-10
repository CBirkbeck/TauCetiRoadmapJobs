# Review of YangMillsConnectionsAndCaloricGauge (pull request #5317 at 5c0b808)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `32c9f79`. The change turns the gap declared for §7.7 into a citation of the new LieGroups §6.10; that section's statement and route (`γ₀` is the largest root length, attained on the `𝔰𝔲(2)` of a longest root) were read against OhTataru-TopClass Lemma 6.4 and computed on `SU(2)`, `SU(3)`, `SO(3)`, `SO(4)`, `U(2)`, `SO(5)` and a non-simple sum, and its hypotheses cover §7.7's use on the identity component of `G`. Accepted with no finding. The head is the one the previous review read, so its two small corrections on the changed lines stand (a line-number locator with a route description in the new contract entry, and §6.6 missing from §7.7's Needs line), with two small corrections and one format note on untouched text and one note on a shared LieGroups id. Nothing is left for a human to decide.

## C01 — The last sentence of the new §6.10 entry under Exact supplier contracts gives a line range no reader can find, and describes a route §6.10 does not take

In the LieGroups contract entry for §6.10 (lines 2576–2578): "are the argument of OhTataru-TopClass line 2381–2401, applied in each simple ideal with its prescribed metric". A reader holding the paper has no such line numbers. LieGroups §6.10 also does not argue ideal by ideal: it conjugates `X` into `𝔱` (§6.7) and uses the `B`-orthogonal decomposition of all of `𝔤` into `𝔱` and the real root planes. The passage meant is Lemma 6.4 of OhTataru-TopClass with its proof, stated there for simple `𝔤` under the normalisation (6.3). One wording: "For simple `𝔤` normalised so that the highest roots have length `√2`, this is OhTataru-TopClass Lemma 6.4." The sentence could also go, since a contract states what is consumed.

## C02 — §7.7's Needs line names LieGroups §6.10 but not §6.6, which supplies the map `𝔰𝔲(2) → 𝔤` that the upper bound composes with `A_BPST`

The route of §7.7 (lines 1336 and 1342) uses "an embedding `φ` of `𝔰𝔲(2)` onto a subalgebra `𝔰`". LieGroups §6.10 states only that `𝔰_α` with the restricted metric attains `γ₀`; the Lie algebra map onto `𝔰_α`, pinned by `dφ_α(diag(i, −i)) = α∨`, is LieGroups §6.6. The supplier contracts already list Layer 6's rank-one representatives as consumed by §7.7; adding "LieGroups §6.6" to the Needs line at line 1356 completes it.

## C03 — Untouched text: five supplier gaps on PDE remain declared

`lp-neumann-ball`, `lp-divcurl-normal-ball`, `hardy-inequality`, `vector-valued-wkp` and `inhomogeneous-besov-partition` are still declared: the "What PDE must provide" paragraphs (lines 2495–2507), the tokens in Layers 2–6, and item (a) of the `Suggested.lean` docstring. A reader cannot follow them to a stated section, since PDE on `main` states none of them (its Neumann problem is the weak `H¹` one of §4.5).

The repair belongs in a separate pull request: the `L^p` Neumann problem and the `L^p` div–curl estimate as a new section at the end of PDE Layer 5; Hardy's inequality and the classes `W^{k,p}(Ω; V)` at the end of PDE Layer 1; the inhomogeneous partition with its Besov norms at the end of PDE Layer 7; then cite them here and delete the five paragraphs. PDE is also edited by the open pull requests #3027, #4628 and #4629.

## C04 — Untouched text: §1.6 does not name the pinned declarations that realise `γ₀`, and the `Suggested.lean` docstring still lists `γ₀` as something to build

A reader cannot tell that §1.6's `γ₀` and the `QuadraticMap.lieBracketNorm` that LieGroups §6.10 uses are one object. At the pin, `TauCeti/Algebra/Lie/BracketNorm.lean` has `QuadraticMap.lieBracketNorm` (the closed-ball supremum), `exists_sqrt_apply_lie_eq_lieBracketNorm` (attainment), `lieBracketNorm_eq_sSup_div`, `lieBracketNorm_smul` (the `c^{−1/2}` scaling), `lieBracketNorm_eq_zero_iff` (zero exactly for abelian `𝔤`) and `lieBracketNorm_prod` (an orthogonal sum has the larger constant). These realise §1.6's definition and its first bullet. An `*In Tau Ceti:*` line in §1.6 naming them, the statement kept, would record it; item (b) of the docstring (lines 32–34 of `Suggested.lean`) would then drop "the structure constant `γ₀`".

## N01 — Untouched text: about 140 README lines and two `Suggested.lean` docstrings cite sources by line numbers of a text extraction

For example "OhTataru-TopClass Theorem 1.32, lines 910–918". The theorem, equation and section numbers are what a reader can use; the line ranges would be dropped.

## N02 — LieGroups §5.5, which this pull request adds, is added under the same id by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629

The second to merge renumbers its addition and its citations. This roadmap cites only §6.10, which no other open pull request adds.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| LieGroups §6.10(i) as consumed: `γ₀ = max ‖α‖` | `SU(2)`, `B = −tr` | `X=diag(i,−i)`, `Y=[[0,1],[−1,0]]`: `|[X,Y]|²=8`, `|X|²=|Y|²=2`, ratio `√2`; `α♯=diag(i,−i)`, `‖α‖²=2` | equal, `√2` | none |
| same | `SU(3)`, `−tr` | `X=diag(i,−i,0)`, `Y=E₁₂−E₂₁`: ratio `√2`; `X=diag(i,i,−2i)`: `α(X)²/|X|²=9/6<2`; all `‖α‖²=2` | equal, `√2` | none |
| same, non-simple with roots of one length | `SO(4)`, `−½tr` | roots `±θ₁±θ₂`, `‖α‖²=2`; self-dual `I,J,K` of norm `√2` with `[I,J]=2K`: ratio `2√2/2=√2` | equal, `√2` | none |
| same, disconnected `G` through `G⁰` | `O(3)`, `−½tr` | `𝔰𝔬(3)≅(ℝ³,×)`: `γ₀=1`; `α(L₃)=1`, `α♯=L₃`, `‖α‖=1` | equal, `1` | none |
| same against §1.6 (max over simple ideals) | `𝔰𝔲(2)⊕𝔰𝔲(2)`, `−tr ⊕ −4tr` | §1.6: `max(√2, √2/2)=√2`; §6.10: `‖α₁‖²=2`, `‖α₂‖²=½`, max `√2` | agree | none |
| same, non-semisimple | `𝔲(2)`, `−tr` | `α=θ₁−θ₂`, `α♯=diag(i,−i)`, `‖α‖²=2`; §1.6 Check gives `γ₀(𝔲(2))=√2` | agree | none |
| "noncommutative" on both sides | `U(1)`; `O(2)` | Conventions: `[𝔤,𝔤]≠0`; both have abelian `𝔤`: no roots, `γ₀=0`, `E_GS=+∞`; §6.10 excludes them | hypotheses coincide | none |
| §6.10(ii): a longest root is needed | `SO(5)`, long `‖α‖²=2`, short `1` | long: `γ₀(𝔰_α)=√2=γ₀`; short: `1`, so `φ∘A_BPST` has `ℰ_e=16π²>E_GS=8π²` | longest root needed | none |
| §7.7 `E_GS=16π²/γ₀²`, attained by `φ∘A_BPST` | `SU(2)`, `−tr` | `16π²/2=8π²`; §7.6: `96π²·(1/12)=8π²` | equal | none |
| same | `SO(3)`, `−½tr`, `φ` the derivative of the double cover | `⟨φX,φX⟩=c·(−tr X²)` with `c=2`; `γ₀(𝔰)=√2/√2=1`; `ℰ_e=8π²c=16π²=16π²/1²` | equal | none |
| §7.7 against source value `16π²/⟨α,α⟩` | normalisation (6.3), `⟨α,α⟩=2` | source: `8π²`; here `γ₀=|α|=√2`, `16π²/2=8π²` | agree | none |
| rescaling `B → cB` | any `c>0` | `‖α‖²→‖α‖²/c`, `γ₀→c^{−1/2}γ₀`; `E_GS→c·E_GS` (§7.7 Check) | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.7, Needs (line 1356) | LieGroups §6.10 | yes, added by this pull request after §6.9 | yes: compact connected group, any `ad`-invariant positive `B`, noncommutative `𝔤` | used on `G⁰`; `Ad(G)`-invariance gives `ad`-invariance |
| §7.7, route (line 1342) | LieGroups §6.6 (through the contracts) | yes, on `main` and at this head | yes: `dφ_α : 𝔰𝔲(2) → 𝔤`, `dφ_α(diag(i,−i)) = α∨` | missing from the Needs line (C02) |
| Layer 7, Dependencies (line 1365) | LieGroups §6.10 | yes | yes | as above |
| Layer 7, Dependencies | Yamabe Y2 | yes, on `main` | yes, item 1 for §7.5 | entry unchanged |
| Layer 7, Dependencies | PDE §1.4, §2.3 | yes, on `main` | not re-read | entries unchanged |
| Scope, LieGroups bullet (lines 2319–2320) | LieGroups §6.10 | yes | yes | — |
| Contracts, §6.10 entry (lines 2571–2578) | LieGroups §6.10 | yes | yes; hypotheses restated faithfully | locator and route sentence: C01 |

- Previous review (accepted, same head): no finding to repair; its small corrections C01–C04 and notes N01–N02 are unchanged and repeated above.
- Source locators checked: 5 in OhTataru-TopClass: Theorem 1.32 (line 910), normalisation (6.3) (line 2337), Theorem 6.1 (line 2340), Lemma 6.4 with proof (lines 2381–2401), `E_i = 16π²/⟨α,α⟩` (line 2445). The seeded sample has no target in the changed or affected text; §7.6, which §7.7 uses, was recomputed (row above).
- Library: `QuadraticMap.lieBracketNorm` and its `_smul`, `_eq_zero_iff`, `_prod`, `_eq_sSup_div`, `exists_sqrt_apply_lie_eq_lieBracketNorm` opened in `TauCeti/Algebra/Lie/BracketNorm.lean` at the pin.
- Cross-roadmap: LieGroups §§6.5, 6.6 and 6.10 read at this head; §6.10's consumer and scope lines name §7.7; no `compact-su2-subalgebra` token remains in the folder.
- Automatic checks re-run: text, Lean-form, dependency and gap checks clean; five inherited gaps (C03); the outside-folder check set aside below.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warnings at lines 139 and 152; the file is unchanged by this pull request, and the elaborated types of its 5 declarations show no lost binder.
- PR text: title, table of new units and notes agree with the head: this roadmap's one gap becomes a citation of LieGroups §6.10; READMEs only; no heading, layer or Lean declaration removed. Record: 10 layers at the merge base, all kept with their titles.

Overlap check: read GeometricWaveEquations, IncompressibleFluids, CriticalDispersiveScattering and PDE on `main`, IncompressibleFlows and InstantonFloerTheory by search at their open heads; nothing shared. `γ₀` is Tau Ceti's `QuadraticMap.lieBracketNorm`, its root-length formula is LieGroups §6.10 (this pull request), `E_GS` is this roadmap's §7.7; a search of every open head and `main` for the bracket constant and the ground state energy finds only these.

Source independence: changed passages only; 4 changed passages and LieGroups §6.10 compared with 1 source (OhTataru-TopClass Lemma 6.4 with proof, Theorem 1.32), none shared beyond notation; largest share OhTataru-TopClass, 56 of 150 source citations; no layer added, removed or reordered, so contents not compared again.

Research link: the headline targets are the gauge-theoretic inputs of Oh and Tataru's proof (2017) of the threshold conjecture for the energy-critical hyperbolic Yang–Mills equation: topological classes, the energy gap and `E_GS = 16π²/γ₀²`, the Dichotomy and Threshold Theorems for the heat flow, the caloric manifold. Rests on the README Summary and OhTataru-TopClass Theorem 1.32.

## Not verifiable

- The printed journal page of OhTataru-TopClass Lemma 6.4: only the arXiv version was read.
- PDE §1.4 and §2.3 were not re-read: those entries of the changed Dependencies line are unchanged.

Automatic checks set aside as false positives: the check for changes outside the folder flags edited old lines in the LieGroups, SchurWeyl and TensorProductCombinatorics READMEs; those folders are this pull request's own, each with a review of its own, and none is this roadmap's text.

## Source issues

- none

## For the human reviewers

- none
