# Review of GL2AutomorphicRepresentationsAndTransfer (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `fd432a3`. The one changed line, the `*Needs:*` line of R17.1.5, now cites GlobalQuadraticForms §4.1, item 3 for the Hilbert-sign prescription for a pair; that item exists on main, states the prescription for number fields in every universe under exactly the parity hypothesis R17.1.5 uses, and matches the generality of `existsQuaternionRamification_iff`. There are no findings; two format notes, neither blocking. Nothing is left for a human to decide.

## N01 — R17.1.5 now names two places in GlobalQuadraticForms for the same input

The changed `*Needs:*` line (line 1290) cites GlobalQuadraticForms §4.1, item 3, while the proof route two paragraphs above it (line 1273) and the layer's Dependencies paragraph (line 1300) still say "GlobalQuadraticForms §4.4". Both resolve: the supplier's section map sends citations of 4.4 for the pair prescription to its 4.1, item 3. A reader comparing the route with its needs line would find the match sooner if the two lines said §4.1, item 3 as well; this is offered, not required.

## N02 — Untouched text (README.md, lines 1045, 1061 and 1141): TeX-style exponents outside code spans

`|det|_f^{−(k−2)/2}` and `K₁^{pt}` are written with brace exponents in running text. They would read as the rest of the README does inside a code span. For a separate pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| R17.1.5 *Needs:* (changed): pair sign prescription from GlobalQuadraticForms §4.1, item 3 | hypotheses of item 3 against the route: S finite places, T real places, `#S+#T` even | item 3: some a,b with symbol −1 exactly on S∪T; route needs `(a,b)_v=−1` exactly on `S_f∪S_∞`, `S_∞` real, even size: identical | supplied | none |
| Ramification realization (sampled; uses the changed citation) | ℚ, S={3,∞}: a=−1, b=−3; S={2,∞}: a=b=−1; S={3} | (−1,−3): ∞ −1, 3 `(−1/3)`=−1, 2 +1 (−3≡1 mod 4), others +1; (−1,−1): −1 at 2, ∞ only; {3}: size 1 odd, product formula forbids | true both directions | none |
| Ramification realization, complex place | F=ℚ(i), `S_∞`={complex place} | symbol over ℂ is 1, algebra splits; README requires `S_∞` real: excluded | hypothesis needed and present | none |
| `existsQuaternionRamification_iff` generality against the cited supplier | universe of K | Lean: `K : Type*`; §4.1 item 3: every universe; pinned `exists_pair_hilbertSymbol_eq_ite` elaborates at `Type u_1` | generalities agree | none |
| R17.1.5 Checks against the realization theorem | ∅; {p,∞}; {p}; real quadratic {τ₁,τ₂}, {v₀,τ}; {q,q′}; q=q′ | sizes 0, 2, 1, 2, 2, 2, 1: even ones realizable, odd ones not | Checks agree with the theorem | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R17.1.5 | GlobalQuadraticForms §4.1, item 3 | yes, on main (`### 4.1`, item 3, bullet "Sign prescription for a pair") | yes: a,b with symbol −1 exactly on S and T, `#S+#T` even, every universe | names `TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite`, present at the pin |
| R17.1.5 | PadicLocalLanglandsForGL2Qp §6.9 | yes (`### 6.9`, at this head) | unchanged by this pull request's edit of the line | not re-read beyond the heading |
| R17.1.5 | QuadraticFormInvariants Layers 2, 5–6D | yes, on main (`## Layer 2: quaternion algebras and the four-fold splitting criterion`, `## Layer 5: the Brauer-valued invariants`, `## Layer 6: forms over a nonarchimedean local field`) | yes: quaternion algebras, their splitting and local invariants; item unchanged by this pull request | accepted text on main |
| R17.1.5 | ClassFieldTheory Layer 10 | yes, on main (`## Layer 10: global carriers, the Brauer sequence, and the sum of local invariants`) | yes: injectivity of `Br K → ⨁_v Br(K_v)` (`eq_zero_of_localInv_eq_zero`, listed there as `brLocalization_injective`); item unchanged | accepted text on main |
| R17.1.5 | SemisimpleAlgebras Layer 6 | yes, on main (`RepresentationTheory/SemisimpleAlgebras`, `## Layer 6: the Brauer group and splitting fields`, `### 6.1 The Brauer group and its division representatives`) | yes: existence and uniqueness up to algebra equivalence of the central division representative of a Brauer class; item unchanged | cited in the README as RepresentationTheory/SemisimpleAlgebras Layer 6 |

- Source locators checked against the text: 1 ([cdn23] §4.1.2 and equation (4.6), read in the arXiv version, `cdn23` lines 1805–1815: the swap of invariants at p and one infinite place and the identification away from them, as R17.1.5 uses it).
- Library declarations opened at the pin: 1 (`TauCeti.NumberField.QuadraticForm.exists_pair_hilbertSymbol_eq_ite`, `TauCeti/NumberTheory/QuadraticForm/Global/SignPrescription.lean`; `#check` with universes printed).
- Cross-roadmap citations resolved: GlobalQuadraticForms §4.1 item 3 and its section map for 4.4 on main; AlgebraicModularFormsAndSerreWeights R15.2 (its Layer 2, by that roadmap's own identifier sentence).
- Record comparison with the merge base: 13 layers, none removed, retitled or added; no heading and no Lean declaration removed or changed.
- Dependency check: `depcheck: 36 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 19 `sorry` warnings, no other message. The file is unchanged, so the one-tactic probe and the `#check` comparison were not repeated.
- Pull request text: the description's "stale dependency citations … replace retired citations with … the roadmap that owns the required generality" describes this folder's change; no sentence contradicted by the head.
- Overlap check: read AutomorphicLFunctionsAndLocalFactors, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory; nothing shared by the changed line. The other open pull request that changes this README leaves the changed line as on main and merges cleanly in this folder.
- Downstream use: not repeated (a review of a change; the changed line alters no statement).

Source independence: changed passages only; 1 passage compared with 1 source (`cdn23`), none shared; the diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Jacquet–Langlands (1970) for GL(2) and its quaternionic transfer, with the quaternionic set-up that Colmez–Dospinescu–Nizioł (2023) use for the Drinfeld tower and Pan (2022) for completed cohomology of modular curves; README sources.

## Not verifiable

- [cdn23] pages 38–39 as printed in the journal: only the arXiv version is readable, where §4.1.2 and (4.6) are on its page 47; the section and equation numbers agree.
- [prr23] Theorem 1.33, pp. 42–43: no legal copy; untouched by the change.

Automatic checks set aside as false positives: a citation of AlgebraicModularFormsAndSerreWeights R15.2 reported as found nowhere (that roadmap declares R15.1–R15.5 as identifiers of its Layers 1–5); a section binder reported as lost from the definition of the integral subgroup of GL₂ (the definition has a real body that uses only the valuation, so nothing it needs is missing).

## Source issues

- none

## For the human reviewers

- none
