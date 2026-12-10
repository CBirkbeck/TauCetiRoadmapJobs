# Review of YangMillsConnectionsAndCaloricGauge (pull request #5317 at 5c0b808)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `32c9f79`. The change replaces the gap declared for §7.7 with a citation of the new LieGroups §6.10. That section's statement and route (`γ₀` equals the largest root length, and the `𝔰𝔲(2)` of a longest root attains it) were checked against OhTataru-TopClass Lemma 6.4. They were computed on `SU(2)`, `SU(3)`, `SO(3)`, `U(2)`, `B₂` and a non-simple sum, and its hypotheses cover §7.7's use through the identity component of `G`. Accepted with no findings. There are two small corrections on the changed lines: a line-number locator and route description in the new contract entry, and §6.6 missing from §7.7's Needs line. There are also two small corrections and one format note on untouched text, and one note on a LieGroups id that other pull requests also add. Nothing is left for a human to decide.

## C01 — The last sentence of the new §6.10 entry under Exact supplier contracts points to a line range nobody can find, and describes a route §6.10 does not take

The sentence is in the LieGroups contract entry for §6.10, lines 2576–2578: "are the argument of OhTataru-TopClass line 2381–2401, applied in each simple ideal with its prescribed metric". A reader holding the paper cannot use a line range of a text extraction. Also, §6.10 does not argue ideal by ideal. It conjugates `X` into `𝔱` (§6.7) and uses the `B`-orthogonal decomposition of the whole `𝔤` into `𝔱` and the real root planes. The passage meant is Lemma 6.4 of OhTataru-TopClass with its proof (p. 49 of arXiv:1709.08604v2), stated for simple `𝔤` under the normalisation (6.3). One possible wording: "For simple `𝔤` normalised so that the highest roots have length `√2`, this is OhTataru-TopClass Lemma 6.4." The sentence could also be dropped, since a contract states what is consumed.

## C02 — §7.7's Needs line names LieGroups §6.10 but not §6.6, which supplies the embedding `𝔰𝔲(2) → 𝔤` that the upper bound composes with `A_BPST`

The route of §7.7 (lines 1336 and 1342) uses "an embedding `φ` of `𝔰𝔲(2)` onto a subalgebra `𝔰`". LieGroups §6.10 states only that `𝔰_α`, with the restricted metric, attains `γ₀`. The Lie algebra map `𝔰𝔲(2) → 𝔰_α`, pinned by `dφ_α(diag(i, −i)) = α∨`, is LieGroups §6.6. The supplier contracts already list Layer 6's rank-one representatives as consumed by §7.7. Adding "LieGroups §6.6" to the Needs line at line 1356 would make that line complete.

## C03 — Untouched text: five supplier gaps on PDE remain declared

The five gaps are `lp-neumann-ball`, `lp-divcurl-normal-ball`, `hardy-inequality`, `vector-valued-wkp` and `inhomogeneous-besov-partition`. They appear as the "What PDE must provide" paragraphs at lines 2495–2507, as tokens at lines 422, 445, 573, 727, 776, 832, 930, 962, 1044, 1080 and 1188, and in item (a) of the `Suggested.lean` docstring. A reader cannot follow these to a stated section: PDE on `main` states none of them, and its Neumann problem is the weak `H¹` one of §4.5.

The repair belongs in a separate pull request, on the text of `main`:
- the `L^p` Neumann problem and the `L^p` div–curl estimate with vanishing normal component, as a new section at the end of PDE Layer 5;
- Hardy's inequality and the vector-valued classes `W^{k,p}(Ω; V)`, at the end of PDE Layer 1;
- the inhomogeneous partition with its Besov norms, at the end of PDE Layer 7.

Then cite these sections here and delete the five paragraphs. PDE is also edited by the open pull requests #3027, #4628 and #4629.

## C04 — Untouched text: §1.6 does not name the pinned declarations that realise `γ₀`, and the `Suggested.lean` docstring still lists `γ₀` as missing

As things stand, a reader cannot tell that §1.6's `γ₀` and the `QuadraticMap.lieBracketNorm` used by LieGroups §6.10 are one object. The file `TauCeti/Algebra/Lie/BracketNorm.lean` at the pin has:
- `QuadraticMap.lieBracketNorm`, the closed-ball supremum of `|⁅X, Y⁆|`;
- `QuadraticMap.exists_sqrt_apply_lie_eq_lieBracketNorm` (the maximum is attained) and `QuadraticMap.lieBracketNorm_eq_sSup_div`;
- `QuadraticMap.lieBracketNorm_smul` (the `c^{−1/2}` scaling);
- `QuadraticMap.lieBracketNorm_eq_zero_iff` (zero exactly for abelian `𝔤`);
- `QuadraticMap.lieBracketNorm_prod` (an orthogonal sum gives the maximum of the two constants).

These realise the definition in §1.6 and its first bullet. An `*In Tau Ceti:*` line in §1.6 naming them, with the statement kept, would record this. The docstring item (b) at lines 32–34 of `Suggested.lean` would then drop "the structure constant `γ₀`" from what a general-`G` statement must build.

## N01 — Untouched text: about 140 README lines and two `Suggested.lean` docstrings cite sources by line numbers of a text extraction

An example is "OhTataru-TopClass Theorem 1.32, lines 910–918". The theorem, equation and section numbers are what a reader can use. The line ranges would be dropped, with a printed page given where the source has no number.

## N02 — LieGroups §5.5, which this pull request adds, is also added under the same id by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629

The second to merge renumbers its addition and its citations. This roadmap cites only §6.10, which no other open pull request adds.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| LieGroups §6.10(i) as consumed: `γ₀ = max ‖α‖` | `SU(2)`, `B = −tr` | `X=diag(i,−i)`, `Y=[[0,1],[−1,0]]`: `|[X,Y]|²=8`, `|X|²=|Y|²=2`, `γ₀=√2`; `α♯=diag(i,−i)`, `‖α‖²=α(α♯)=2` | equal, `√2` | none |
| same | `SU(3)`, `−tr` | `X=diag(i,−i,0)`, `Y=E₁₂−E₂₁`: ratio `√2`; `X=diag(i,i,−2i)`: max `α(X)²/|X|²=9/6<2`; every `‖α‖²=2` | equal, `√2` | none |
| same, disconnected `G` through `G⁰` | `O(3)=SO(3)×{±1}`, `B=−½tr` | `𝔰𝔬(3)≅(ℝ³,×)`: `γ₀=1`; `𝔱=ℝL₃`, `α(L₃)=1`, `α♯=L₃`, `‖α‖=1`; `Ad(G)`-invariant implies `ad`-invariant | equal, `1` | none |
| same against YM §1.6 (max over simple ideals) | `𝔰𝔲(2)⊕𝔰𝔲(2)`, `−tr ⊕ −4tr` | §1.6: `max(√2, √2/2)=√2`; §6.10: `‖α₁‖²=2`, `‖α₂‖²=½`, max `√2` | agree | none |
| same, non-semisimple | `𝔲(2)`, `−tr` | `𝔱`-metric `θ₁θ₁′+θ₂θ₂′`, `α=θ₁−θ₂`, `α♯=diag(i,−i)`, `‖α‖²=2`; §1.6 Check `γ₀(𝔲(2))=√2` | agree | none |
| "noncommutative" hypothesis on both sides | `U(1)`; `O(2)` (non-abelian group, abelian `𝔤`) | YM Conventions: `[𝔤,𝔤]=0` is commutative, `E_GS=+∞`; §6.10: no roots, `γ₀=0`, excluded | hypotheses coincide | none |
| §6.10(ii): a longest root is needed | `SO(5)` (`B₂`), long roots `‖·‖²=2`, short `1` | long: `γ₀(𝔰_α)=√2=γ₀`; short: `1=γ₀/√2`, so its `φ∘A_BPST` has `ℰ_e=16π² > E_GS=8π²` | longest root needed | none |
| §7.7 `E_GS=16π²/γ₀²`, attained by `φ∘A_BPST` | `SU(2)`, `−tr` | `16π²/2=8π²`; §7.6: `ℰ_e=96π²·(1/12)=8π²` | equal | none |
| same | `SU(3)`, `−tr`, upper-left `𝔰𝔲(2)` | `c=1`, `γ₀(𝔰)=√2=γ₀(𝔤)`; `ℰ_e=8π²c=8π²=16π²/2` | equal | none |
| same | `SO(3)`, `−½tr`, `φ` = derivative of double cover | `⟨φe₁,φe₁⟩=4=c·2`, so `c=2`; `ℰ_e=16π²=16π²/1²` | equal | none |
| rescaling `B → cB` | any `c>0` | `α♯→α♯/c`, `‖α‖²→‖α‖²/c`, `γ₀→c^{−1/2}γ₀` (`lieBracketNorm_smul`); `E_GS→c·E_GS` (§7.7 Check) | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.7, Needs (line 1356) | LieGroups §6.10 | yes, added by this pull request after §6.9 | yes: compact connected group, any `ad`-invariant positive `B`, noncommutative `𝔤` | used on `G⁰`; Ad(G)-invariance gives ad-invariance |
| §7.7, route (line 1342) | LieGroups §6.6 (through the contracts) | yes, on `main` and at this head | yes: `dφ_α : 𝔰𝔲(2) → 𝔤`, `dφ_α(diag(i,−i)) = α∨` | missing from the Needs line (C02) |
| Layer 7, Dependencies (line 1365) | LieGroups §6.10 | yes | yes | as above |
| Layer 7, Dependencies | Yamabe Y2 | yes, on `main` ("Y2: sharp Euclidean Sobolev theory") | yes, item 1 for §7.5 | entry unchanged |
| Layer 7, Dependencies | PDE §1.4, §2.3 | yes, on `main` (Embeddings; Calderón–Zygmund theory) | not re-read | entries unchanged |
| Scope, LieGroups bullet (lines 2319–2320) | LieGroups §6.10 | yes | yes | — |
| Contracts, §6.10 entry (lines 2571–2578) | LieGroups §6.10 | yes | yes; hypotheses restated faithfully | locator and route sentence: C01 |

- Previous review (accepted) left no open finding; nothing to repair.
- Source locators checked: 6. These are OhTataru-TopClass Theorem 1.32 (line 910), the Step 1 root conventions with `Hα` and `kα = 2Hα/⟨α,α⟩` (lines 2271–2312), normalisation (6.3) (line 2337), Lemma 6.4 with its proof (lines 2381–2401) and `E_i = 16π²/⟨α,α⟩` (line 2445), and GurskyKelleherStreets-GapTheorem Definition 2.3 (line 164).
- Library: the `QuadraticMap.lieBracketNorm` API was opened in `TauCeti/Algebra/Lie/BracketNorm.lean` at the pin (definition, attainment, `_smul`, `_eq_zero_iff`, `_prod`, `_eq_sSup_div`).
- Cross-roadmap: 9 citations resolved. LieGroups §§5A.1, 6.3, 6.5–6.7 and 6.10 were read at this head, and Yamabe Y2, PDE §1.4 and §2.3 on `main`. §6.10 is the next free id after §6.9 and is mentioned nowhere on `main`.
- Automatic checks were re-run at this head. The text, Lean-form, dependency and gap checks found nothing. Five gaps are inherited (C03). The check for changes outside the folder is set aside below.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, with only the `sorry` warnings at lines 139 and 152. `#check @name` of the 5 declarations matches the README and shows no lost binder. The file is unchanged by this pull request.
- PR text: the title, the table of new units and the notes agree with the head. This roadmap's one gap becomes a citation of LieGroups §6.10, the change touches README files only, and no heading, layer or Lean declaration of this roadmap is removed.

Overlap check: read GeometricWaveEquations, IncompressibleFluids, CriticalDispersiveScattering and PDE on `main`, and IncompressibleFlows and InstantonFloerTheory at their open heads. Every open head and `main` were searched for the bracket constant, longest roots and the ground state energy, and nothing is shared. `γ₀` is Tau Ceti's `QuadraticMap.lieBracketNorm`, its root-length formula is LieGroups §6.10 (this pull request), and `E_GS` is this roadmap's §7.7.

Source independence: changed passages only. 4 changed passages and the supplier unit LieGroups §6.10 were compared with 1 source (OhTataru-TopClass Lemma 6.4 with its proof, and Theorem 1.32), with no shared run beyond notation and the term "highest root". The largest share is OhTataru-TopClass, 55 of 137 locators. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are the gauge-theoretic inputs of Oh and Tataru's proof of the threshold conjecture for energy-critical hyperbolic Yang–Mills (2017–2021): the good global gauge and topological class, the energy gap and `E_GS = 16π²/γ₀²`, the Dichotomy and Threshold Theorems and the caloric manifold. This rests on the README Summary, OhTataru-TopClass Theorem 1.32 and OhTataru-Threshold Theorem 1.6.

## Not verifiable

- The printed page of Lemma 6.4 in the Comm. Math. Phys. version: only arXiv:1709.08604v2 was read (p. 49 there).
- PDE §1.4 and §2.3 were not re-read: those entries of the changed Dependencies line are unchanged.

Automatic checks set aside as false positives: the check for changes outside the folder flagged edited old lines in the LieGroups, SchurWeyl and TensorProductCombinatorics READMEs. Those folders are this pull request's own, each with a review of its own, and none of them is this roadmap's text.

## Source issues

- none

## For the human reviewers

- none
