# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `6efc72c`. This folder is byte-identical to the head the previous review read; two of its suppliers (AutomorphicFormsOnReductiveGroups and GanGrossPrasadUnitaryGroups) changed since, so every cited supplier section (AutomorphicFormsOnReductiveGroups §2.17, AutomorphicSpectralTheory §§4.21–4.22, GanGrossPrasadUnitaryGroups §§2.7a and 3.11a, TwistedAutomorphicDescents §1.4) was read again at this head and still states what this roadmap takes from it, with matching hypotheses; the Nelson–Venkatesh locators in the changed passages were this time checked against the arXiv text. There are no findings. The four small corrections of the previous review, none blocking, are not repaired and stand as written below. The human reviewers have one point: the published text of the main source could not be read, only its arXiv version.

## C01 — The overview names only the orthogonal period factorization as asked of GanGrossPrasadUnitaryGroups, Part II, but six other contracts on it remain open

A reader of the overview would think one orthogonal input is outstanding. The overview's paragraph on suppliers (line 15) reads "its second part is asked for the orthogonal period factorization", while the contracts still assign six further requests to that roadmap: orthogonal Ξ-integrability, its polynomially weighted form, the orthogonal local period form, the orthogonal cases of the induced multiplicity bound and of upper semicontinuity, and the positivity of relative characters (lines 1543–1555). Only orthogonal multiplicity one moved, to TwistedAutomorphicDescents. Wording that would be right: "and its second part is asked for the remaining orthogonal counterparts (convergence, local period forms and period factorization)".

## C02 — The Needs line of §7.5 and the Layer 7 dependencies do not name GanGrossPrasadUnitaryGroups §3.11a, although the changed contracts take the unitary case from it

The contracts for gap:induced-multiplicity-one and gap:distinction-upper-semicontinuity (lines 1551 and 1553) now say that §3.11a states the bound by one and the independence of the twist for unitary pairs, and that the gaps are for orthogonal pairs only; §3.11a at this head does state both, also for `Ī_λ`. The Needs line of §7.5 (line 1077) and the Layer 7 Dependencies (line 1133) still list only the two gaps, so an implementer of the unitary case of §7.5 is not pointed to the section that provides it. Adding "GanGrossPrasadUnitaryGroups §3.11a (unitary pairs)" before the two gaps in both lines, as §6.3 does with §2.7a, repairs it.

## C03 — gap:polynomial-eigenvalue-count follows from AutomorphicSpectralTheory §4.21 and §2.4(i) of this roadmap, so it could be closed with the other compact-quotient gaps

The contract (line 1509) asks AutomorphicSpectralTheory for `#{π : |λ_π| ≤ x} ≪ (1 + x)^A`. Its §4.21 has `eigenvalue_count`: an orthonormal eigenbasis (e_a) of `Δ = 1 − Σ R(X_j)²`, each e_a in one summand V_i, with `#{a : μ_a ≤ Λ} ≤ CΛ^{2N}`. With X_j the basis B of §2.4, §2.4(i) here (line 411) gives Δ an eigenvalue at most `C(1 + |λ_i|²)` on each V_i, and the least eigenvalue of Δ on V_i is attained by some e_a in V_i; distinct summands give distinct a, so the count is `≪ (1 + x)^{4N}`. On ℝ/ℤ both counts are `2⌊x/2π⌋ + 1`, since `μ_n = 1 + |λ_n|²`.

Closing it would mean stating the count in §9.2 with Needs "AutomorphicSpectralTheory §4.21 and §2.4(i)"; §9.2 would then rest on gap:vogan-minimal-ktype through §2.4. Keeping the gap is also sound: this is offered, not required.

## C04 — The description does not say that this roadmap gains TwistedAutomorphicDescents as a supplier

At the merge base this README does not cite TwistedAutomorphicDescents; at this head it cites §1.4 in §4.5, §9.1, the Layer 4 and Layer 9 dependencies and a new subsection "From TauCetiRoadmap.TwistedAutomorphicDescents". The description records a change of supplier for SelmerIwasawaCohomologyPartII, PadicFamiliesPartII and ExoticMonoidalStructuresAndAbstractAutomorphicity, but not this one. A line under "Citations in 26 consumer roadmaps" would cover it: "In QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, gap orthogonal-multiplicity-one, declared on GanGrossPrasadUnitaryGroups, becomes a citation of TwistedAutomorphicDescents §1.4 (orthogonal local Bessel uniqueness, case j = 0, on `main`), a new supplier of that roadmap."

## Verified sound

Adversarial table: one row for each statement the diff adds or changes, each target a remark touches, and the headline theorems (the Lean file is unchanged).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3 Needs: AutomorphicFormsOnReductiveGroups §2.17, `\|Re ν\| ≤ \|ρ_P\| ≤ \|ρ₀\|` | SL₂(ℝ), ρ₀ = 1; n-dimensional module | complementary series ν∈(0,1) < 1; trivial ν = 1, equality; dimension n ≥ 2 gives ν = n > 1, not unitary | holds; unitarity needed | none |
| §2.17 derivation `\|Re ν\|² ≤ ⟨ρ_P, Re ν⟩` | Y dual to Re ν | (Re ν − ρ_P)(Y) = \|Re ν\|² − ⟨ρ_P, Re ν⟩ ≤ 0; Cauchy–Schwarz gives \|Re ν\| ≤ \|ρ_P\| | holds | none |
| §2.3 statement against nv21 (arXiv v3 §9.7) | Ω ∋ 0, trivial representation | hλ → 0 irregular; source bounds `\|ω_σ\|` by ρ_P through bounded coefficients, as §2.17 | source supports statement and route | none |
| §4.5, §9.1: TwistedAutomorphicDescents §1.4 at j = 0, applied to π, σ̄ | SO(3) ⊃ SO(2), spin l, weight m; π = 1 ⊕ 1 | dim Hom = 1 for \|m\| ≤ l, 0 otherwise; reducible π gives 2 | ≤ 1; irreducibility needed | none |
| §4.5 nontempered ℓ_σ unique up to scalar | `Hom_H(π^∞, σ^∞) → Hom_H(π^∞ ⊗ σ̄^∞, ℂ)` | (v, w) ↦ ⟨ℓ(v), w⟩ injective; target ≤ 1-dimensional; nv21 §20 says the same | holds | none |
| §6.3 contract for GanGrossPrasadUnitaryGroups §2.7a | GL₂(ℝ) ⊃ GL₁(ℝ), `Ξ_G ≍ t^{−1/2}(1+log t)` | η = 1/4: `∫₁^∞ t^{−5/4}(1+log t) dt = 4 + 16 = 20`; η = 1/2: integrand 1+log t, diverges | agrees with supplier Check (finite iff η < 1/2) | none |
| §2.7a: η "depending only on the pair" | supplier: η depends on pair and R | §5.8 fixes R as the defining representation of H; another norm changes `\|h\|` by bounded factors | consistent | none |
| §6.3 tail estimate | integrand `≪ h^{−A} Ξ_G Ξ_H`, cut at `\|s\| > h^{−N′}` | tail `≪ h^{N′η − A}`, which is `O(h^N)` iff N′η ≥ N + A; nv21 (19.25) proof has `h^{−4L+ηN′}` | route sound | none |
| §9.2: AutomorphicSpectralTheory §4.21 | ℝ/ℤ, k = cos 2π(x−y) | k = ½e₁ē₁ + ½e₋₁ē₋₁; off-diagonal k_ij = 0; ∫k(x,x) = 1 = ½ + ½ | agrees | none |
| §9.2: AutomorphicSpectralTheory §4.22 | ℝ²/ℤ², H = ℝ(1,0), f_B | ‖f_B‖ = 1, restriction norm (2B+1)^{1/2}, unbounded in B | Sobolev norm needed; contract states it | none |
| gap:polynomial-eigenvalue-count (C03) | ℝ/ℤ | #{n : \|2πn\| ≤ x} = 2⌊x/2π⌋+1 = #{n : μ_n ≤ 1+x²} | derivable from §4.21 and §2.4(i) | C03 |
| gap:induced-multiplicity-one, appended sentence | GL₃ ⊃ GL₂, Borel; P = U(W) | I_λ irreducible, dimension 1 for every λ; P = U(W) reduces to §2.6 | §3.11a covers unitary pairs | none |
| gap:distinction-upper-semicontinuity, appended sentence | I_{λ₀} = σ₁ ⊕ σ₂, m = (1, 0) | nearby I_λ irreducible with value 1; at σ₂ limsup 1 > 0; full inductions constant 1 | sentence true | none |
| §7.5 Needs (C02) | unitary against orthogonal pairs | unitary: §3.11a gives both inputs; orthogonal: the two gaps | Needs line incomplete | C02 |
| Overview sentence (C01) | contracts, lines 1543–1555 | 7 contracts on GanGrossPrasadUnitaryGroups, 6 orthogonal-only or mixed besides factorization; overview names 1 | understated | C01 |
| Headline `isStable_iff_isCoprime_unitary` | GL₂ ⊃ GL₁, x = [[a,b],[c,d]] | χ_x(a) = a² − (a+d)a + ad − bc = −bc; coprime ⟺ bc ≠ 0 ⟺ orbit (tb, c/t) closed, trivial stabilizer | holds | none |
| Headlines `stableFibre_isTorsor_*`, `jointFibre_nonempty_*` | GL₂ ⊃ GL₁, invariants (s, p, a) | d = s − a, bc = a(s−a) − p: always solvable; t acts simply transitively when bc ≠ 0 | holds | none |
| Headline `exists_norm_quantize_le` | ℝ, a ≡ 1 | a^∨ = δ₀, Op(1) = χ(0)·I = I, norm 1 | consistent | none |
| Headline §9.5 (not statable; named in the module docstring) | inputs in its Needs chain after the change | all six changed inputs resolve (below) | unchanged statement | none |

- Previous review: no findings; its small corrections C01–C04 are not repaired (the folder has not changed since the head it read) and are repeated above after re-verification.
- Folder change against the merge base: 44 lines (23+, 21−), all in README.md; 0 layers or headings removed or retitled, 1 heading added; `Suggested.lean` identical to the merge base.
- Cross-roadmap citations resolved at this head: 6 sections (AutomorphicFormsOnReductiveGroups §2.17; AutomorphicSpectralTheory §§4.21, 4.22; GanGrossPrasadUnitaryGroups §§2.7a, 3.11a; TwistedAutomorphicDescents §1.4 on `main`, not changed by this pull request). §2.17, §2.7a and §3.11a changed since the previous review and were read in full.
- Source locators checked against the text: 3 in nv21 arXiv v3 (the temperedness lemma, §9.7 there, nv21 line 2531; §§19.6–19.7 with (19.25)–(19.27), nv21 lines 4519–4639; §20, nv21 lines 4875–4878). The content and equation numbers agree with §2.3, §6.3 and §4.5.
- Merge order: AutomorphicFormsOnReductiveGroups 66, AutomorphicSpectralTheory 104, GanGrossPrasadUnitaryGroups 273, TwistedAutomorphicDescents 274, this roadmap 321; all four suppliers are on `main`.
- Dependency check: `depcheck: 36 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration with `lake env lean` from the repository root: seven `declaration uses sorry` warnings, nothing else; no `set_option`. The one-tactic probe and the `#check` comparison were not rerun: the Lean file is unchanged and the elaborated signatures show 0 lost binders. Files changed by the pull request: 37, each the README of one of its own roadmap folders.
- Downstream use: §9.5, the clauses the change touches, 6: orthogonal local multiplicity one → TwistedAutomorphicDescents §1.4; smooth kernel expansion → AutomorphicSpectralTheory §4.21; restriction to [H] → §4.22; unitary polynomial Ξ-tail → GanGrossPrasadUnitaryGroups §2.7a; orthogonal polynomial Ξ-tail → gap:orthogonal-xi-polynomial-tail; polynomial count → gap:polynomial-eigenvalue-count (derivable, C03).

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups (the closest lists), and TwistedAutomorphicDescents and GanGrossPrasadUnitaryGroups for the cited ids. The objects the change shares are each cited from one owner: kernel expansion and closed-orbit restriction (AutomorphicSpectralTheory §§4.21–4.22), the unitary exponent bound (AutomorphicFormsOnReductiveGroups §2.17), orthogonal local multiplicity one (TwistedAutomorphicDescents §1.4), the polynomially weighted Ξ-integrability and the multiplicities of tempered inductions for unitary pairs (GanGrossPrasadUnitaryGroups §§2.7a, 3.11a). Nothing is owned twice. No open pull request drops an id this README cites; #4352, #4628 and #4629 conflict with this pull request only in other folders.

Source independence: changed passages only. 20 changed passages in 13 hunks, compared with the five supplier READMEs they paraphrase and with 1 external source (nv21, arXiv v3, at 3 locators); none shared beyond formulas and the one-sentence statement of the temperedness criterion, which the mathematics fixes. Largest share: nv21, 127 of the parenthesised locators. Arrangement not compared: the diff adds, removes or reorders no layer. The published nv21 text and its table of contents could not be read.

Research link: the roadmap plans the microlocal calculus on unitary representations of Nelson and Venkatesh and their asymptotic formula for smoothly weighted Gan–Gross–Prasad periods (Acta Math. 226, 2021), resting on Rossmann's character formula (1978) and Ratner's theorems; from the README's summary and references and from nv21 §§9, 19 and 20 as read.

## Not verifiable

- nv21, published version: the cached publisher PDF yields no text on this machine. The arXiv version leaves its lemmas unnumbered within subsections, so the lemma numbers (Lemma 9.4, Lemmas 19.6–19.8) and the printed pages (pp. 76–77, 131–136, 142–143) of the cited passages were not checked; their content and equation numbers were.
- Seeded sample: of its 15 targets only §2.3 lies in a changed or affected passage; it was checked as above, the other 14 not this round.

## Source issues

- none

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators (127). Its published text could not be read here; arXiv v3 was read at three places only, so lemma numbers, printed pages and the table of contents were not compared.
