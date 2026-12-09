# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `6efc72c`. I checked every replacement of a supplier gap by a citation (AutomorphicFormsOnReductiveGroups §2.17, AutomorphicSpectralTheory §§4.21–4.22, GanGrossPrasadUnitaryGroups §2.7a, TwistedAutomorphicDescents §1.4) and the two contracts extended by GanGrossPrasadUnitaryGroups §3.11a. Each cited section is on `main` or added by this pull request, comes earlier in the merge order, and states what this roadmap uses it for, with matching hypotheses. There are no findings. The four small corrections, none blocking, are: one overview sentence now understates what is asked of GanGrossPrasadUnitaryGroups, Part II; the Needs line of §7.5 does not name §3.11a; the gap for the polynomial count could be closed from §4.21 together with §2.4(i) here; and the description does not mention the new supplier. The human reviewers have one point: the main source could not be read on this machine.

## C01 — The overview now names only the orthogonal period factorization as asked of GanGrossPrasadUnitaryGroups, but six other contracts on it remain open

A reader of the overview would think only one orthogonal input is outstanding. The overview's paragraph on suppliers (line 15) now reads "its second part is asked for the orthogonal period factorization". However, the contracts still assign six other requests to it: orthogonal Ξ-integrability, its polynomially weighted form, the orthogonal local period form, the orthogonal cases of the induced multiplicity bound and of upper semicontinuity, and the positivity of relative characters (lines 1543–1555). Only orthogonal multiplicity one has moved, to TwistedAutomorphicDescents. Suggested wording: "and its second part is asked for the remaining orthogonal counterparts (convergence, local period forms and period factorization)".

## C02 — The Needs line of §7.5 and the Layer 7 dependencies do not name GanGrossPrasadUnitaryGroups §3.11a, although the changed contracts now take the unitary case from it

After this change, the contracts for gap:induced-multiplicity-one and gap:distinction-upper-semicontinuity (lines 1551 and 1553) state that §3.11a supplies the bound by one and the twist-independence for unitary pairs, and that the gaps cover orthogonal pairs only. The supplier's consumers entry records that this roadmap consumes §3.11a. However, the Needs line of §7.5 (line 1077) and the Layer 7 Dependencies (line 1133) still list only the two gaps. So an implementer of the unitary case of §7.5 is not pointed to the section that already provides it. The fix is to add "GanGrossPrasadUnitaryGroups §3.11a (unitary pairs)" before the two gaps in both lines, as §6.3 now does with §2.7a.

## C03 — gap:polynomial-eigenvalue-count follows from AutomorphicSpectralTheory §4.21 and §2.4(i) of this roadmap, so it could be closed with the other compact-quotient gaps

The contract (line 1509) still asks AutomorphicSpectralTheory for `#{π : |λ_π| ≤ x} ≪ (1 + x)^A`. Its new §4.21 provides `eigenvalue_count`: an orthonormal eigenbasis (e_a) of `Δ = 1 − Σ R(X_j)²` on `L²` of the level quotient, each e_a lying in one summand V_i, with `#{a : μ_a ≤ Λ} ≤ CΛ^{2N}`. Take X_j to be the basis B of §2.4. Then §2.4(i) here (line 411) gives Δ an eigenvalue at most `C(1 + |λ_i|²)` on each V_i, so each summand with `|λ_i| ≤ x` contains its own e_a with `μ_a ≤ C(1 + x²)`. Hence the count is `≪ (1 + x)^{4N}`. On ℝ/ℤ the two counts agree exactly: `λ_n = 2πin` and `μ_n = 1 + |λ_n|²`.

Closing the gap would mean stating the count in §9.2 with Needs "AutomorphicSpectralTheory §4.21 and §2.4(i)", and moving the contract to a citation of §4.21. The cost is that §9.2 would then rest on gap:vogan-minimal-ktype, through §2.4. Keeping the gap is also sound; this is offered, not required.

## C04 — The description does not mention that this roadmap gains TwistedAutomorphicDescents as a supplier

At the merge base this README does not cite TwistedAutomorphicDescents. At this head it cites §1.4 in §4.5, §9.1, the Layer 4 and Layer 9 dependencies, and a new subsection "From TauCetiRoadmap.TwistedAutomorphicDescents". The description notes a change of supplier for SelmerIwasawaCohomologyPartII but not this one. A line under "Citations in 26 consumer roadmaps" would cover it, for example: "In QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, gap orthogonal-multiplicity-one, declared on GanGrossPrasadUnitaryGroups, becomes a citation of TwistedAutomorphicDescents §1.4 (orthogonal local Bessel uniqueness, case j = 0, on `main`), a new supplier of that roadmap."

## Verified sound

Adversarial table: one row for each statement the diff adds or changes, each target a remark touches, and each headline theorem (the Lean file is unchanged).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3 route with AutomorphicFormsOnReductiveGroups §2.17: `\|Re ν\| ≤ \|ρ₀\|` | SL₂(ℝ), `λ(H)` with ρ(H)=1; finite-dimensional module | Complementary series s∈(0,1) < 1; trivial s=1, equality; w=−1 fixes μ=0, so hλ→0 is singular; dimension n gives ν=n>1 (unitarity needed) | holds; §2.3's Weyl-symmetry step agrees | none |
| §2.17 contract, `ρ_P` projection | GL_n(ℝ) trivial module; P=G tempered | Trivial at ν=ρ₀ (equality); tempered Re ν=0 | agrees with supplier Checks | none |
| TwistedAutomorphicDescents §1.4, j=0, applied to π, σ̄ | SO(3)⊃SO(2) spin-l; π=1⊕1; dim V=2, W a line | dim Hom = 1 for \|m\|≤l, 0 otherwise; reducible gives 2; SO(1) trivial, character π gives 1 | ≤1, irreducibility needed | none |
| §4.5 nontempered ℓ_σ uniqueness via §1.4 | `Hom_H(π^∞,σ^∞) ↪ Hom_H(π^∞⊗σ̄^∞,ℂ)` | (v,w)↦⟨ℓ(v),w⟩ injective; σ̄ irreducible | dim ≤ 1 | none |
| GanGrossPrasadUnitaryGroups §2.7a contract (η fixed by §5.8's R) | GL₂(ℝ)⊃GL₁(ℝ) | η=1/4: `∫₁^∞ t^{−5/4}(1+log t)dt = 4+16 = 20`; η=1/2 diverges; tail ≍ X^{−1/2}log X | agrees with §6.3 Check | none |
| §6.3 tail with §2.7a | log weight vs power | `h^{−A}(N′log(1/h))^{−d}` not O(h^N); `h^{N′η−A}` is, once N′η > N+A | route sound | none |
| AutomorphicSpectralTheory §4.21 contract and §9.2 Parseval | ℝ/ℤ, k=cos 2π(x−y) | k₁₁=½e₁ē₁, k₋₁₋₁=½e₋₁ē₋₁, off-diagonal 0; ∫k(x,x)=1=½+½; off-diagonal traces vanish | agrees | none |
| AutomorphicSpectralTheory §4.22 contract | ℝ²/ℤ², H=ℝ(1,0), f_B | ‖f_B‖=1, restriction (2B+1)^{1/2}; N=1: ‖Δf_B‖ ≍ B² | Sobolev norm needed, bound holds | none |
| gap:polynomial-eigenvalue-count derived (C03) | ℝ/ℤ | #{n:\|2πn\|≤x} = 2⌊x/2π⌋+1 = #{a: μ_a ≤ 1+x²} | derivation holds | C03 |
| gap:induced-multiplicity-one appended sentence | GL₃⊃GL₂ Borel; P=U(W) nonsplit | dim 1 for every λ; P=U(W) reduces to §2.6 | §3.11a covers unitary | none |
| gap:distinction-upper-semicontinuity appended sentence | reducible I_{λ₀}=σ₁⊕σ₂, m=1,0 | Nearby I_λ irreducible, value 1; at σ₂ limsup 1 > 0; on full inductions constant 1 | claim true | none |
| §7.5 Needs (C02) | unitary vs orthogonal pairs | Unitary: §3.11a gives injectivity and twist-independence; orthogonal: two gaps | Needs line incomplete | C02 |
| Overview sentence (C01) | contracts lines 1543–1555 | 7 contracts to GanGrossPrasadUnitaryGroups (6 orthogonal-only); overview names 1 | understated | C01 |
| Headline: `isStable_iff_isCoprime_unitary` | GL₂⊃GL₁, x=[[a,b],[c,d]] | det(x−a)=−bc; coprime ⟺ bc≠0 ⟺ orbit (tb,c/t) closed with trivial stabilizer | holds | none |
| Headline: `stableFibre_isTorsor_*`, `jointFibre_nonempty_*` | GL₂⊃GL₁, (tr,det,a)=(s,p,a) | Fibre: d=s−a, bc=a(s−a)−p; solvable always; simply transitive if bc≠0 | holds | none |
| Headline: `exists_norm_quantize_le` | ℝ, a≡1 | a^∨=δ₀, Op(1)=χ(0)·I=I, norm 1 = C·M with M=1 | consistent | none |
| Headline §9.5 (not statable; named in docstring) | U(2)⊃U(1) Example | d=1; about h^{−1} characters with hλ_σ ∈ supp k | Needs inputs after change all resolve | none |

- Previous findings: the previous report had no findings, small corrections or format notes.
- Folder change: 44 lines (23+, 21−), all in README.md; 0 layers or headings removed or retitled, 1 heading added; `Suggested.lean` byte-identical to the merge base. `main` has not changed this folder or the cited supplier folders since `6efc72c`.
- Cross-roadmap citations resolved at this head: 6 sections (AutomorphicFormsOnReductiveGroups §2.17; AutomorphicSpectralTheory §§4.21, 4.22; GanGrossPrasadUnitaryGroups §§2.7a, 3.11a; TwistedAutomorphicDescents §1.4 on `main`). §1.4 also keeps its number at the heads of #4628 and #4629.
- Merge order: TwistedAutomorphicDescents 274, GanGrossPrasadUnitaryGroups 273, AutomorphicSpectralTheory 104, AutomorphicFormsOnReductiveGroups 66; this roadmap 321. No supplier cites this roadmap except in a downstream-consumers list.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the pull request's own roadmap folders: none (empty diffstat).
- Automatic checks: all passed. Elaboration with `lake env lean` from the repository root: seven `declaration uses sorry` warnings, nothing else; no `set_option`. The one-tactic probe and the `#check` comparison were not rerun: the Lean file is unchanged, and the elaborated signatures show 0 dropped binders.
- Downstream use: §9.5, the clauses the change touches, 6: orthogonal local multiplicity one → TwistedAutomorphicDescents §1.4; kernel expansion → AutomorphicSpectralTheory §4.21; restriction to [H] → §4.22; unitary polynomial Ξ-tail → GanGrossPrasadUnitaryGroups §2.7a; orthogonal polynomial Ξ-tail → gap:orthogonal-xi-polynomial-tail; polynomial count → gap:polynomial-eigenvalue-count (derivable, C03).

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups (the closest lists), plus TwistedAutomorphicDescents and GanGrossPrasadUnitaryGroups for the cited ids. The change introduces four shared objects, each cited from its owner: the kernel expansion and closed-orbit restriction (AutomorphicSpectralTheory §§4.21–4.22), the unitary exponent bound (AutomorphicFormsOnReductiveGroups §2.17), and orthogonal local multiplicity one (TwistedAutomorphicDescents §1.4, on `main`). AutomorphicSpectralTheoryPartII §4.5a counts Casimir eigenvalues at fixed K∞-types, not by infinitesimal character, and comes later in the order. Nothing is owned twice. The open pull requests #4352, #4628 and #4629 conflict with this one only outside this folder.

Source independence: changed passages only. 20 changed passages in 13 hunks, which add supplier citations and paraphrase supplier sections; they were compared with those supplier READMEs (no shared wording beyond formulas) and with 0 external sources. The only source locator in changed text (NV21 Lemma 19.8, (19.26)–(19.27), in §6.3) is unchanged. Largest share: nv21, 139 NV21 locators in the layers; every other source has a handful. Arrangement not compared, since no layer was added, removed or reordered. The nv21 text could not be read.

Research link: the roadmap formalizes Nelson and Venkatesh's microlocal calculus on unitary representations and their asymptotic formula for averaged Gan–Gross–Prasad periods (Acta Math. 226, 2021), resting on Rossmann's character formula (1978). This line rests on the README's summary and references.

## Not verifiable

- nv21 (the locator in §6.3's changed paragraph): the cached publisher PDF is encrypted, and the extractor on this machine fails on its AES encryption; the cached text has 0 pages. No other copy was sought.
- Seeded sample: none of its 15 targets lies in a changed or affected passage, so none was checked this round.

## Source issues

- none

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators (139). Its text could not be read here (encrypted publisher PDF, empty extraction), so its wording and table of contents were not compared in this round or the previous one.
