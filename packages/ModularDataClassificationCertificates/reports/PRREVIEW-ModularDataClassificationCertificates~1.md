# Review of ModularDataClassificationCertificates (pull request #4815 at 38ef27d)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. From 1.3 onwards the roadmap plans certificates, machine-readable manifests and a replay of computer enumerations instead of mathematical statements, and the classification theorem it exists for is stated nowhere, in the README or in `Suggested.lean`. The conventions that are stated (raw `S`, the relation `(ST)³=p⁺S²`, Verlinde, balancing) are correct and agree with the cited propositions. There are four small corrections and three format notes, and the scope of the subject is left to the human reviewers.

## R01 (P1) — From 1.3 to Layer 3 the targets are certificates, data manifests and re-runs of a computer search, not theorems

A roadmap states mathematics: definitions and theorems with hypotheses and locators. Certificates, executable procedures and large computations are outside it, so an implementer of these layers has no statement to prove and a reader cannot tell what will be true when a layer is done. The text is explicit: 1.3 asks to "Provide reproducible machine-readable data" (line 88), 2.1 to "Give every rejection an exact contradiction certificate" (line 103), 2.2 to "Import the exact enumerator output … and produce rejection/coverage certificates independently of its GAP, Normaliz and Sage execution" (lines 119–121), 2.3 to "construct a finite representative list" for each "envelope" (line 130), and 1.1 asks for "exact algebraic isolation/sign certificates" (line 58). None of 1.3, 2.1, 2.2, 2.3 or Layer 3 contains a single statement with hypotheses and a conclusion; Layer 3 has no `*Needs:*` line and no locator.

The smallest change that keeps the subject is to replace each instruction by the theorem it is meant to establish, with its source locator, and to drop the manifests and certificate formats. The mathematics is there to be stated: for 2.1, the properties of the twelve `SL₂(ℤ)` representations attached to a modular datum (Ng–Rowell–Wen, Proposition II.4: level, conductor, Galois symmetry, the divisibility `ord(T) | ord(ρ(t)) | 12·ord(T)`) and the Cauchy theorem on the primes of `ord(T)` and `D²` (Proposition II.1, item 7); for 2.2, the squared-denominator Egyptian-fraction identity `q = Σ 1/s_i²` for an integral half-Frobenius fusion ring and its bound (Alekseyev–Bruns–Palcoux–Petrov, §1 and Proposition 4.1) and the type criteria of its §5; for 2.3 and Layer 3, the classification theorem itself at each rank the roadmap commits to (see R02). How a proof enumerates cases is then the implementer's business, and small ranks can appear as worked Checks.

## R02 (P2) — The classification theorem the roadmap is for is never stated, and three of its clauses have no provider

The summary says the roadmap proves "completeness of precisely delimited searches", and 2.3 that "every admissible input is equivalent to a listed member", but no rank, no level bound, no admissibility predicate and no list is given anywhere, so the statement cannot be written from the README. Clause by clause: the carrier (a pair `S`, `T` with a duality, rank `r`) is `NumericalInput`; "admissible" has no provider, since 1.2 says the core record "is deliberately smaller than the source's entire admissibility list" and leaves the rest as "source-specific … tests with their proved hypotheses" without saying which enter the theorem; "equivalent" is described in the conventions (lines 38–42) but is not a target and is absent from the Lean file; "listed member" and the "envelope" (which ranks, which levels, which class) have no provider at all. Two readings of "admissible" give different theorems: `CoreConditions` alone does not include integrality of the Verlinde numbers, the Cauchy theorem, the Galois condition or `Tr(C) > 0` of Proposition II.1, and the source's list is a list for the full set of conditions.

`Suggested.lean` consequently states no classification: its docstring says none is given because the manifests "must first be constructed", which is a statement about work, not about statability. With `NumericalInput` and `CoreConditions` in the file, a classification at a small rank is statable now, and so is the equivalence relation. The repair is to fix the admissibility predicate as a named definition (the items of Proposition II.1 the roadmap adopts, listed), to define equivalence of raw data as a target, to state in the README the classification at each rank it commits to with the list written out or cited by locator (for the rank-12 case with the level 5, 7, 14 hypotheses named, as Layer 3 already requires), and to state in Lean those that are statable, naming the others in the module docstring with what they lack.

## C01 — Five of the six theorems of `Suggested.lean` follow from Mathlib in a few lines and are not headline statements

`remainder_complete` closes by rewriting with `Polynomial.modByMonic_eq_zero_iff_dvd`, `Polynomial.cyclotomic_eq_minpoly_rat` and `minpoly.dvd_iff` and then `rfl`; `remainder_sound` is one direction of it; `inverse_sound` and `matrix_certificate_sound` follow from `remainder_sound` by `simp` and one lemma each (all four checked by elaboration on a copy of the file). `conjugate_evaluate` is the same kind of fact. As acceptance tests they ask an implementer for nothing, and they are about `ℚ[X]` and a complex number, not about modular data; 1.1 itself says to use `CyclotomicField N ℚ`, which already carries this arithmetic. Would you keep them as README statements of 1.1 that cite those Mathlib lemmas, mark the ones you keep in Lean as sanity checks, and let the file carry `verlinde_associative` and the statements of R02?

## C02 — `verlinde_associative` uses only part of `CoreConditions`, and neither `N` nor `hN`

The proof by diagonalisation needs symmetry of `S`, `S S† = D²·1`, `d_l ≠ 0` and `S_00 = 1` (so that `D² ≠ 0`): the unit rule is `D⁻²·(S·conj S)_jk = δ_jk`, and both sides of associativity equal `D⁻²·Σ_l S_li S_lj S_lk conj(S_lm)/d_l²`. The twist-order condition, the duality and the relation `(ST)³ = p⁺S²` play no role, so `N` and `hN : 0 < N` are unused. Either say in 1.2 that the full record is assumed for uniformity, or state the theorem under the four conditions it uses.

## C03 — The comparison with BraidedFusionAndModularData is promised but is not a target, and it can be stated exactly

The conventions say the categorical convention "needs a proved inverse-twist/S adapter" (line 34) and the ownership section that "the categorical comparison consumes that supplier", but no section states the comparison or cites a section of that roadmap. From the two balancing identities, with the same twists `θ`, the raw matrix here is the complex conjugate of that roadmap's trace-of-double-braiding matrix, and its `T = diag(θ⁻¹)`, `τ⁻` relation is the conjugate of `(ST)³ = p⁺S²` with `T = diag(θ)`. For `ℤ/3` with `θ = (1, ω, ω)` the balancing identity of this roadmap gives `S_11 = ω`, the other gives `ω²`. Stating this as a target of 1.2, with *Needs:* BraidedFusionAndModularData §§2.2, 3.1–3.2, would turn the remark into something an implementer can prove.

## C04 — The credits name "textbook suppliers" and the description "textbooks", but no textbook is cited

The last line of the README (line 171) and the description ("using the textbooks and papers credited in the README") refer to textbooks; the references are two arXiv papers. Name the textbook or drop the word in both places. In the description, "native `Suggested.lean` specifications" should also say what the file does not contain: it states no classification theorem.

## N01 — A Check that fixes the twist convention would be worth adding

The semion (`S = [[1,1],[1,−1]]`, `θ = (1, i)`) satisfies `(ST)³ = p⁺S²` with `p⁺ = 1+i`, but because its `S` is real it also satisfies the relation with every twist inverted, so it cannot detect a wrong convention. `ℤ/3` with `S_11 = ω`, `θ = (1, ω, ω)` can: `(ST)³ = p⁺S²` holds with `p⁺ = 1+2ω = i√3` and fails with `θ⁻¹`; the Verlinde formula returns the group law, and the balancing identity as written holds while the one with `θ_k/(θ_iθ_j)` fails.

## N02 — Locators and versions

"arXiv:2302.01613v10, classification algorithm" (line 126) is not a locator: the squared Egyptian fractions are §4 with Proposition 4.1, the type criteria §5, the solver §6, the rank-12 ring count §7 (and §1 for the count 10628). The Ng–Rowell–Wen reference has no version, while the summary relies on its second version (the first is titled "up to rank 11" and has no rank-12 non-integral result); cite v2. "§III" for 2.1 would be more useful with the statement used.

## N03 — Wording that dates the text

"has an August 2026 version" (line 11), "Integral rank-13 certification is a later, separately stated extension" (line 142), "must remain optional filters" (line 77) and the credit line "the original sol 6.1-assisted roadmap campaign; AI-assisted follow-up" (lines 170–171) describe the history of the text or leave scope open; a roadmap says what each layer contains. The opening would also read more easily starting `**Summary.**` with the theorems named (after R02).
## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `remainder_sound` / `remainder_complete` | N = 0; N = 1, ζ = 1; general N | N = 0: `Φ₀ = 1`, every remainder is 0, so `hN` is needed; N ≥ 1: `Φ_N = minpoly ℚ ζ`; proof closes by three Mathlib lemmas | true | C01 |
| 1.1 `conjugate_evaluate` | N = 1; N = 0 with p = X; N = 4, p = X | N = 1: `p(1)` real, both sides equal; N = 0: lhs 1, rhs `conj ζ`, so `hN` needed; N = 4: `ζ³ = −i = conj(i)` | true | none |
| 1.1 `inverse_sound`, 1.2 `matrix_certificate_sound` | from `remainder_sound` | `p(ζ)q(ζ) = 1` gives both clauses; entrywise `A_ij(ζ) − B_ij(ζ) = 0`; both closed in the probe | true | C01 |
| Conventions: `(ST)³ = p⁺S²`, `S² = D²C` | rank 1; semion; ℤ/3 | rank 1: 1 = 1; semion: `(ST)³ = (2+2i)·1`, `p⁺S² = (1+i)·2·1`; ℤ/3: holds with `p⁺ = i√3`, fails with `θ⁻¹` | true, convention pinned by ℤ/3 | N01 |
| Conventions: Verlinde formula `verlinde` | ℤ/3; normalised versus raw | ℤ/3: `N_11^2 = 1`, `N_12^0 = 1`, others 0; `s·s·conj(s)/s_0l` with `s = S/D` gives the stated `D⁻²` and `1/d_l` | true | none |
| Conventions: `SourceBalancing` | semion; ℤ/3 | semion `S_11 = i·i/1 = −1`; ℤ/3 `S_11 = ω·ω/ω = ω`; opposite convention gives `ω²` | true, agrees with Ng–Rowell–Wen (8) | C03 |
| 1.2 `verlinde_associative` | hand proof; r = 1; ℤ/3 | unit: `D⁻²(S conj S)_jk = δ_jk`; both sides `D⁻²Σ_l S_li S_lj S_lk conj(S_lm)/d_l²`; r = 1: n = 1; `NeZero r` present in the elaborated type | true | C02 |
| `chargeMatrix`, `CoreConditions` | ℤ/3; `#check` | `S² = 3·C` with C swapping 1 and 2 = `dual j = i`; `chargeMatrix` drops `[NeZero r]`, which its type does not need | sound | none |
| 2.1 lifted level bounds | Proposition II.4, item 1 | source: `ord(T) | ord(ρ_α(t)) | 12·ord(T)`, α ∈ ℤ/12, central charge c; README says the same | supported | R01 |
| 2.2 integral pipeline | ABPP §1 | 10628 half-Frobenius integral rings up to rank 12 from 71 types; modular data to rank 13; v10 dated 6 Aug 2026 | supported as source claims | R01, N02 |
| 1.3, 2.3, Layer 3 | — | no statement to instantiate: no rank, bound, predicate or list | not a statement | R01, R02 |

Downstream use: "every admissible modular datum in the envelope is equivalent to a listed member" (README summary and 2.3), 5 clauses: carrier → `NumericalInput`; admissible → no provider (`CoreConditions` is declared smaller than the source's list); equivalent → conventions prose only, no target; list → no provider; envelope (rank, level, class) → no provider. Raised as R02.

- Source locators checked against the text: 4 (Ng–Rowell–Wen Proposition II.1 items 3, 5, 8, 10 and Proposition II.4 item 1, read in arXiv v1, lines 665–790 of a local extraction; ABPP abstract and §1, ABPP2023 lines 11–60; Proposition 4.1, line 428).
- Library declarations opened at the pin: `Polynomial.cyclotomic_eq_minpoly_rat` (Mathlib/RingTheory/Polynomial/Cyclotomic/Roots.lean), `Polynomial.modByMonic_eq_zero_iff_dvd` (Mathlib/Algebra/Polynomial/Div.lean), `minpoly.dvd_iff` (Mathlib/FieldTheory/Minpoly/Field.lean), `Polynomial.cyclotomic.monic` (Mathlib/RingTheory/Polynomial/Cyclotomic/Basic.lean); no fusion-ring or modular-datum carrier in Mathlib or Tau Ceti at the pins.
- Cross-roadmap citations resolved: 1 (BraidedFusionAndModularData, open, read at its head: conventions, §§2.1–3.2, scope; its Lean names live in another namespace, none shared).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only (6); every declaration's elaborated type compared with the README; one-tactic probe run on a copy, four of six theorems closed.
- Overlap check: read BraidedFusionAndModularData, KazhdanLusztigCombinatorics (no roadmap on main is close); categorical S, Verlinde, Gauss sums and the projective action are owned by BraidedFusionAndModularData and cited so here; the numerical carrier and classification are this roadmap's; nothing shared with KazhdanLusztigCombinatorics.
- Source independence: 7 passages compared with 2 sources, none shared; largest share Ng–Rowell–Wen, 4 of 5 locators; contents compared with Ng–Rowell–Wen (v1 table of contents, §§I–IX): independent, the layers do not follow its sections.
- Research link: The targets restate and would verify Ng–Rowell–Wen (2023, arXiv, classification of modular data up to rank 12) and Alekseyev–Bruns–Palcoux–Petrov (2023–2026, arXiv, integral modular data up to rank 13); rests on the README and both texts.

## Not verifiable

- Ng–Rowell–Wen, second arXiv version (828 pages): the sources service did not finish extracting it; Propositions II.1 and II.4 were read in the first version, the level 5, 7, 14 statement only on the arXiv abstract page, and §III and the tables of v2 not at all.
- "Its physical central-charge conditions presented as conjectures or observations" (1.2): the passage was not located in the pages read.

Automatic checks set aside as false positives: the word "certificates" in the opening sentence was flagged as process vocabulary; there it is the roadmap's subject, not a trace of the drafting process (the substance is R01).

## Source issues

- none

## For the human reviewers

- Scope: the subject is a computer-assisted classification; both sources are cited as arXiv preprints, the larger (828 pages) is mostly GAP-produced tables. The README plans certificate checking of those tables (R01). Whether a restated version belongs is yours to decide.
- Not tested: the wording and arrangement were compared with the first arXiv version of Ng–Rowell–Wen only; the second version, which the README relies on for rank 12, could not be extracted.
