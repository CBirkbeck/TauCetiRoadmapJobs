# Review of ReshetikhinTuraevSurgeryInvariants (pull request #6675 at b1a974b)

**Verdict:** needs changes

**Summary.** Needs changes, four findings. Section 0.2 plans again the framed-link Kirby moves, their boundary diffeomorphisms and the homology of the surgery manifold, which FourManifolds §§1.4–1.5 on main already owns; the converse Kirby theorem and its relative form are targets with no statement, route or prerequisites; the folder has no `Suggested.lean`; and one sentence of 2.1 is false for `Vec`. The formulas, values and Checks were recomputed and agree with each other and with Sözer–Virelizier. There are four small corrections and two format notes; one point is left for a human.

## R01 (P2) — The Kirby moves, their invariance of the surgery manifold and the homology of `M_L` are owned by FourManifolds §§1.4–1.5 and are planned again in 0.2

Two roadmaps would build the same objects, and an implementer of 0.2 cannot tell whether to use FourManifolds' moves or to construct new ones. FourManifolds §1.4 (on main, earlier in the merge order) says "Own the Kirby moves on these framed links": the handle slide with the congruence `PᵀQP` of the framed linking matrix, the addition of an unlinked `±1`-framed unknot with the summand `⟨±1⟩`, and "the oriented diffeomorphisms of the surgery three-boundaries for all these Kirby moves"; §1.5 proves `H₁(∂W) ≅ coker(Q)`. Section 0.2 of this README (lines 64–66 and 72–76) asks to "Construct the two Kirby moves", to prove that they preserve the oriented surgery manifold, the congruence and stabilization behaviour of `B_L`, and `b₁(M_L) = m − e+ − e−`; "Scope and ownership" (line 173) claims the "Kirby/surgery bridge", and the contract "From GeometricTopology" (lines 201–203) says 0.2 constructs the moves. FourManifolds is cited nowhere in the README.

The smallest change: cite FourManifolds §1.4 for the framed linking matrix, the two moves, the congruence and the boundary diffeomorphisms, and §1.5 for `H₁(M_L) ≅ coker(B_L)` (which gives `b₁ = m − rank B_L = m − e+ − e−`); add a `### From FourManifolds` contract; keep in 0.2 only what is new here: the identification of the boundary of the framed-link handlebody with the GeometricTopology §5.2 filling `M_L` (if FourManifolds does not already give it in the form needed), the bridge from the ribbon model, and the converse theorem of R02.

## R02 (P2) — The converse Kirby theorem and its relative form are targets with no statement, no route and no prerequisites

The invariant descends to manifolds only through this theorem, and as written an implementer has one sentence, "Prove the converse Kirby theorem for this model" (0.2, line 67), a citation of a whole article (Kirby 1978, pp. 35–56, no theorem number), and a `*Needs:*` line (lines 78–80) listing only GeometricTopology §5.2, DiagrammaticCoherence §7.1 and matrices and homology. No section, supplier or pinned declaration supplies what the proof uses. CerfTheory on main states that the completeness of Kirby calculus is outside its scope and that the theorem needs, besides its §3.5 (the handle-move theorem) and Layer 6 (handles of index three and four in dimension four), the oriented bordism group in dimension four, "which no layer here supplies". The same holds for 2.1 (lines 161–162): "The relative surgery theorem for a decorated pair is part of this target", with sources (Sözer–Virelizier §§4.2–4.3) that define `WRT(M_L, K)` by the formula and state no relative theorem (SozerVirelizier lines 453–455).

The smallest change: state each theorem with its quantifiers (if `M_L` and `M_L'` are diffeomorphic preserving orientation, then `L'` is obtained from `L` by framed isotopy and finitely many `±1` stabilizations, their inverses and handle slides; for a pair, the same with `K` carried along and allowed to slide over components of `L`), name a route, and list its inputs in the `*Needs:*` lines: for Kirby's own route CerfTheory §3.5 and Layer 6, FourManifolds §1.4 and the section that gives `Ω₄^SO ≅ ℤ` by the signature (state it here or add it to its owner if no roadmap has it); or another route (Fenn–Rourke, Lu) with its own inputs. Give the theorem numbers in the sources you rely on.

## R03 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and does not say which headline theorems are not statable

The folder contains `README.md` and `metadata.toml` only, and the description says "No new Lean files". A roadmap's Lean file states its headline theorems against the pins, or says in its module docstring which are not statable and which carrier each lacks. At the pin I found `RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), `TauCeti.LinkDehnFilling` and Mathlib's `sigPos`/`sigNeg`, but no framed-link or tangle carrier, no ribbon evaluation of a link and no categorical S-matrix, so the invariance theorem of 1.2 is probably not statable yet.

The smallest change: add `TauCetiRoadmap/ReshetikhinTuraevSurgeryInvariants/Suggested.lean` with the module docstring ("Reshetikhin–Turaev surgery invariants: target signatures"), the namespace, and for each headline (presentation independence of `WRT_C`, the values on `S³` and `S¹ × S²`, the weight-zero formula, the colored-link extension) either its statement or the sentence naming the missing carrier. No stand-in and no sorry'd data.

## R04 (P2) — "The two normalizations do not coincide even on S³" is false for `C = Vec` with `D = 1`

In 2.1 (line 154). With `C = Vec`, `Dim(C) = 1` and the admissible choice `D = 1`: `τ_C(S³) = D⁻¹ = 1 = WRT_C(S³)`, and `τ_C(M) = D^(−b₁−1) WRT_C(M) = WRT_C(M)` for every `M`. They differ on `S³` exactly when `D ≠ 1`. Replace by "they differ on `S³` unless `D = 1`", and the `Vec`, `D = 1` case can serve as the Check.

## C01 — The inertia counts `e±` and their congruence invariance are in Mathlib

Section 0.2 (lines 72–74) and the last contract (lines 216–218: "Section 0.2 constructs inertia counts and their congruence/stabilization properties") plan what `Mathlib/LinearAlgebra/QuadraticForm/Signature.lean` has: `sigPos`, `sigNeg`, `QuadraticMap.Equivalent.sigPos_eq` and `sigNeg_eq` (invariance under equivalence), `QuadraticForm.sigPos_add_sigNeg_add_radical` (so `m − e+ − e−` is the dimension of the radical) and the values on weighted sums of squares (which give the `±1` stabilization). Define `e±` as `sigPos`/`sigNeg` of the real quadratic form of `B_L` and cite these under the Mathlib contract.

## C02 — PivotalSpherical Layer 10 is cited for traces and dimensions, which are its Layer 2

"Use PivotalSpherical Layer 10 for ribbon/pivotal dimensions and traces" (line 207; also the `*Needs:*` of 0.1). Layer 10 holds one statement, that the twist of a spherical braided fusion category is ribbon (§10.1). The scalar traces are §2.1 and the nonvanishing of simple dimensions is §6.9; BraidedFusionAndModularData §3.3 cites exactly §§2.1, 6.9, 10.1. Cite those.

## C03 — Orientation reversal is discussed in 1.2 but no statement is made

Lines 127–130 say which mirror category to reuse and what not to assert, but not what is proved. The identity the conventions give is `WRT_C(−M) = WRT_(C^mirror)(M)`: for `M = M_L`, `−M` is surgery on the mirror link with `−B_L`, so `e±` are exchanged, `F_C(mirror L) = F_(C^mirror)(L)` by DiagrammaticCoherence §8.2, and `Δ±(C^mirror) = Δ∓(C)`. State it, and list DiagrammaticCoherence §8.2 in the `*Needs:*` of 1.2.

## C04 — The anomaly-free surgery formula of Turaev–Virelizier is in §11.1, not §13.2

Section 2.1 cites "Turaev–Virelizier §13.2 for the anomaly-free categorical-center specialization". §13.2 (Lemma 13.1) is a surgery formula for an arbitrary 3-dimensional TQFT in terms of its canonical torus vector; the formula `τ_B(M) = Δ^(−N−1) Σ …` for anomaly-free `B`, which is the case `κ = 1` of the formula of 2.1, is recalled in §11.1. Cite §11.1 for the formula (§13.2 may stay for the general statement).

## N01 — The `*Needs:*` line of 1.2 names "native modular Gauss identities" in words

These are BraidedFusionAndModularData §3.3 (`τ+ τ- = D ≠ 0`); cite the section, as 0.1 does.

## N02 — Three sentences of the References describe the writing of the README rather than the sources

"These HTML passages supply the displayed WRT normalization", "motivates this contribution" and "not … a new transcription of the book" will not mean anything to a later reader; the locators alone suffice.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `Δ+Δ− = Dim(C)`, `θ_i = (T_ii)⁻¹` | semion `d=(1,1)`, `θ=(1,i)`; Vec | `(1+i)(1−i)=2=Dim`; Vec `1·1=1`; BFMD has `T_ii=θ_i⁻¹` | holds | none |
| 0.1 unknot values | Vec; semion, framing `n=0,±1,2` | Vec `1`; semion `1+iⁿ`: `2, 1±i, 0`; SozerVirelizier line 375 gives `Δ±` | holds | none |
| 0.2 `b₁ = m − e+ − e−` | `B=(0)`, `(±1)`, `(2)`, `diag(0,1)` slid to `[[1,1],[1,1]]` | `1, 0, 0`; nullity 1 before and after the slide; `H₁=coker B` | holds | R01, C01 |
| 0.2 converse Kirby theorem | — | no statement to instantiate; CerfTheory scope names inputs nobody supplies | unsupported | R02 |
| 1.1 encircling scalar `Σ_i d_i S_ij/d_j` | `j=𝟙`; semion `j≠𝟙` (`S=[[1,1],[1,−1]]`); Vec | `Σ d_i² = Dim`; `(1−1)/1 = 0`; Vec `1`; `(S²)_{0j}=Dim·δ` by BFMD §2.1 | holds | none |
| 1.2 `WRT = Δ+^(−e+)Δ−^(−e−)F(L(Ω))` | unknot framings `±1, 0, 2`; unlink `(0,0)`; connected sum | `Δ±/Δ± = 1`; `Dim`; semion `0`; `Dim²`; `e±` and `F` additive/multiplicative | holds; equals Theorem 4.1 | none |
| 1.2 orientation reversal | mirror of `+1` unknot | `Δ−(C)=Δ+(C^mirror)`, value `1` both sides | consistent, unstated | C03 |
| 2.1 surgery formula for `τ` | general; `S³`, `S¹×S²`, `M#N` | `D^(−(m−e+−e−)−1)Δ+^(−e+)Δ−^(−e−) = D^(−m−1)κ^(−(e+−e−))` using `κ⁻¹=Δ−/D`; `D⁻¹`, `D⁻²·D²=1`, `D·τ·τ` | holds | none |
| 2.1 "do not coincide even on S³" | Vec, `D=1`; Vec, `D=−1`; semion | `1=1`; `−1≠1`; `D=±√2≠1` | false at Vec, `D=1` | R04 |
| 2.1 `WRT(M_L,K)` | `K=∅`; `K` unknot color `X_j`, `L=∅` | reduces to 1.2; `d_j` | holds; SozerVirelizier line 455 | R02 (relative theorem) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DiagrammaticCoherence §§7.1, 8.1–8.2 | yes, main | yes: framed tangle category, evaluation, closure = trace, scalar-valued links | |
| 0.1 | PivotalSpherical Layer 10 | yes, main | partly: ribbon twist only; traces are §2.1 | C02 |
| 0.1 | BraidedFusionAndModularData §§1.1, 3.3 | yes, main | yes: `S`, `d_j≠0`, `τ+τ-=D≠0` over `k` | |
| 0.2 | GeometricTopology §5.2 | yes, main | yes: link fillings, framing number, orientation compatibility, Lickorish–Wallace | Kirby moves are FourManifolds §1.4 (R01) |
| 0.2 | DiagrammaticCoherence §7.1 | yes, main | yes: framed links, smooth/PL models | |
| 1.1 | BraidedFusionAndModularData §§1.1, 2.1–2.2, 3.3 | yes, main | yes: `S²=dim(C)E`, characters `S_ij/d_j`, fusion identity | |
| 1.1 | DiagrammaticCoherence §7.1 | yes, main | yes | |
| 1.2 | DiagrammaticCoherence §8.2 | yes, main | yes: mirror category with inverse braiding and twist | not in the `*Needs:*` line (C03) |

- Source locators checked against the text: Sözer–Virelizier §2.8, §4.1, §4.2, Theorem 4.1, §4.3 (SozerVirelizier lines 329–376, 423–455, 456–490); Turaev–Virelizier §11.1, §13.2 (TuraevVirelizier lines 1958–1975, 3558–3595); EGNO §8.27.9 exists with that subject.
- Library declarations opened at the pin: Mathlib `sigPos`, `sigNeg`, `QuadraticMap.Equivalent.sigPos_eq`, `QuadraticForm.sigPos_add_sigNeg_add_radical` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`); Tau Ceti `RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), `LinkDehnFilling` (`TauCeti/LowDimTopology/DehnSurgery/Link/Filling.lean`); no framed-link, tangle or S-matrix declaration found.
- Cross-roadmap citations resolved: 8 (table above), all on main; FourManifolds §§1.4–1.5 and CerfTheory scope read for R01, R02.
- Dependency check: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. All four suppliers are on main.
- Elaboration: none possible, there is no Lean file (R03); `#check` comparison not applicable.
- Downstream use: `WRT_C` is a well-defined invariant of closed connected oriented 3-manifolds (Summary; consumed by the open TuraevViroCentreComparison and ModularFunctorsAndAnomalyReconstruction), 7 clauses: modular `C` over `k` → Conventions, BFMD §3.3; `F_C(L(Ω))` → 0.1, DiagrammaticCoherence §§7.1, 8.1–8.2; `M_L` → 0.2, GeometricTopology §5.2; `e±` → Mathlib `sigPos`/`sigNeg` (C01); every `M` is some `M_L` → GeometricTopology §5.2; equal manifolds give Kirby-equivalent links → no provider (R02); invariance under the moves → 1.1, 1.2, FourManifolds §1.4 (R01).
- Downstream use: `τ_C(M) = D^(−b₁(M)−1) WRT_C(M)` with its surgery formula and link extension (2.1; the two open consumers use §2.1), 4 clauses: `D` → 2.1; `b₁(M_L)` → FourManifolds §1.5 (R01); `WRT_C` → 1.2; pair `(M,K)` independence → no provider (R02). In Lean: not attempted, no carrier for a framed link at the pins.
- Overlap check: read TuraevViroCentreComparison, TuraevViroStateSum, ModularFunctorsAndAnomalyReconstruction (open), DiagrammaticCoherence, ModularCategoryCongruenceAndGalois, DAHAQuantumInvariants (main); the open three cite this roadmap as supplier and share nothing; Kirby moves and `H₁` of the surgery boundary are shared with FourManifolds, owner FourManifolds §§1.4–1.5 (R01). Open pull requests were read through the roadmaps index, not as checkouts.

Source independence: 9 passages compared with 2 sources (Sözer–Virelizier §§2.8, 4.1–4.3; Turaev–Virelizier §§11.1, 13.2), none shared beyond formulas; largest share Sözer–Virelizier, 4 of 8 locators; contents compared with Sözer–Virelizier: independent (2.8 is used after 4.1, and the order evaluation → surgery → sliding → invariant → normalization is forced by the `*Needs:*` lines of 1.1, 1.2, 2.1). Kirby 1978 and Reshetikhin–Turaev 1991 were not read.

Research link: The invariant is that of Reshetikhin–Turaev (1991) in the categorical form surveyed by Sözer–Virelizier (2024, Theorem 4.1); Turaev–Virelizier (2010, Theorem 11.1) identify the Turaev–Viro state sum of `C` with it for the centre `Z(C)`. Rests on the README's sources, both read.

## Not verifiable

- Kirby, *A calculus for framed links in S³* (1978): Springer, paywalled; cited without a theorem number.
- Reshetikhin–Turaev, Invent. Math. 103 (1991): Springer, paywalled; cited as the original construction only.

## Source issues

- none

## For the human reviewers

- Licence/credit: the README ends with a credit line giving a personal e-mail address and "aided by Muse Spark and Codex" (`TauCetiRoadmap/ReshetikhinTuraevSurgeryInvariants/README.md`, line 237); whether an address belongs in the published text is yours to decide.
- Not tested: Kirby (1978) and Reshetikhin–Turaev (1991) could not be read; the description says the author did not read them either.
