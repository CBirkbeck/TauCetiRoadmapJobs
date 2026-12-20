# Review of AutomorphicLFunctionsAndLocalFactors (pull request #7284 at 0aacbae)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 36 changed lines since `7bd4391`. The change rewrites fourteen citations of whole layers as citations of sections and gives AL.5.2.2 a `*Needs:*` line; every section it now cites exists and states what is used, the library declarations behind the new `*Needs:*` line exist at the pin, and no statement, layer, heading or Lean declaration changes. Accepted, with three small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The Dependencies paragraphs of AL.1 to AL.4 no longer agree with the `*Needs:*` lines of their own sections

A reader who takes a layer's Dependencies paragraph as the summary of what the layer rests on is now told that AL.1, AL.2 and AL.3 use nothing from the earlier layers, and gets a list for AL.4 that differs from what its sections cite. The change deletes `AL.0;` from the paragraph of AL.1 (line 1000), `AL.0–AL.1;` from that of AL.2 (line 1291) and `AL.0–AL.2;` from that of AL.3 (line 2315) and puts nothing in their place, while the `*Needs:*` lines of those layers cite: in AL.1, §§AL.0.3.1, AL.0.3.6 and AL.0.3.7; in AL.2, §§AL.0.3.1, AL.0.6.1, AL.1.2.4 and AL.1.4.2; in AL.3, §§AL.0.3.1, AL.0.6.1, AL.1.1.1, AL.1.2.3, AL.1.2.5, AL.1.3.1, AL.1.3.4, AL.1.3.5, AL.1.4.2, AL.1.4.4, AL.1.6.1, AL.2.1.2, AL.2.1.4, AL.2.2, AL.2.4.1 and AL.2.6.1. The paragraph of AL.4 (line 2463) now names §§AL.2.1.4, AL.3.2.3 and AL.3.3.2; no `*Needs:*` line of AL.4 cites §AL.3.3.2, and four sections that they do cite are missing (§AL.1.4.2 in AL.4.2.5 and AL.4.2.6, §AL.3.3.6 in AL.4.2.4, §AL.3.3.8 in AL.4.1.3, §AL.3.3.11 in AL.4.2.6).

The section-level lines carry every edge, so no dependency is lost. The smallest repair is either the list of sections in each paragraph, or the sentence the change already writes for AL.5 ("The earlier analytic targets are cited under the individual results."), and for AL.4 the list its sections actually cite.

## C02 — Two sections now name a section in their text that their stated needs do not list

An implementer cannot tell whether the named section is a prerequisite. In the hypotheses of AL.2.1.5 (line 1079) the change writes "conventions agree with the local Tate normalization in §AL.1.3.1", and the `*Needs:*` line of AL.2.1.5 lists AL.2.1.4 and the Fourier suppliers only. In AL.5.2.1 (line 2529) it writes "The rational-period comparison in §AL.3.15.1 provides the cohomological period class"; AL.5.2.1 has no `*Needs:*` line, the sentence for it in the Dependencies of AL.5 (line 2629) names Tau Ceti's modular APIs and the algebraicity input only, and the sentence before it, "The earlier analytic targets are cited under the individual results", does not hold for this one section.

Both read as conventions or comparisons and not as prerequisites (AL.5.2.1 takes its periods as an input). Say so in a clause, or list the section: for AL.5.2.1, a `*Needs:*` line, or a clause in the Dependencies sentence that §AL.3.15.1 is a comparison and no prerequisite.

## C03 — Pull request #3027 changes the same Dependencies line of AL.3 and no order is stated

A trial merge of this head with the head of #3027 (RiemannHypothesisForDirichletLFunctions: published theory to the general roadmaps) conflicts in `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`: both rewrite the Dependencies paragraph of AL.3 (line 2315 here). That head conflicts with `main` in this file already, so it is the one to be rebased; a sentence in the description saying that this pull request merges first would settle it.

## N01 — The new `*Needs:*` line of AL.5.2.2 names the Tau Ceti inputs in words only

"Tau Ceti's modular-form coefficient and L-function APIs, level raising, the good-prime Hecke recurrence and the `U_p` coefficient criterion" (lines 2539–2541) all exist at the pin and could be named: `ModularForm.qExpansion_levelRaise_coeff` in `TauCeti/NumberTheory/ModularForms/Degeneracy.lean`; `HeckeRing.GL2.qExpansion_coeff_prime_mul_of_heckeRingHomCharSpace_heckeTCompositeGamma0_eq_smul` in `TauCeti/NumberTheory/ModularForms/HeckeSlash/Nebentypus/Eigenvector.lean`; `HeckeRing.GL2.heckeUNat_eq_smul_iff_forall_qExpansion_coeff_prime_mul` in `TauCeti/NumberTheory/ModularForms/HeckeSlash/BadPrime/Eigenvector.lean`; the L-function files under `TauCeti/NumberTheory/ModularForms/LFunction/`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AL.5.2.2 factor relation `L(f_α,χ⁻¹,s)=(1−βχ⁻¹(p)p⁻ˢ)L(f,χ⁻¹,s)` (new `*Needs:*`) | termwise, `a_α(n)=a(n)−β·1_(p∣n)a(n/p)` | second sum reindexed `n=pm`: `βχ⁻¹(p)p⁻ˢ·L`; left = `L−βχ⁻¹(p)p⁻ˢL` | holds | none |
| AL.5.2.2 `U_p f_α=α f_α` | recurrence `a(pn)=(α+β)a(n)−αβ·a(n/p)` | `a_α(pn)=αa(n)−αβa(n/p)`; `α·a_α(n)=αa(n)−αβa(n/p)` | equal; pinned recurrence has `p^(k−1)` in weight k, `p^(k+1)` in weight `k+2` | none |
| AL.5.2.2 negative control | level 32, `a(3)=0`, `ε(3)=1`, `α=1,β=3` | `αβ=3` ✓, `α+β=4≠0`; `a_α(3)=0−3·1=−3≠1` | Check true | none |
| AL.5.4.1 second factor from §AL.5.2.2 at `s=j+1` | `β=ε(p)p^(k+1)/α` | `1−βχ⁻¹(p)p^(−j−1)=1−χ⁻¹(p)ε(p)p^(k−j)/α` | agrees with `E_p(χ,j)` | none |
| AL.5.1.1 (cited by the new line) | `E=(1−p⁻ˢ)²` at 0 | `E′=2(1−p⁻ˢ)p⁻ˢlog p`, `E″(0)=2(log p)²`; correction of AL.5.2.2 has `P(T)=1−βχ⁻¹(p)T`, `P(0)=1` | fits the definition | none |
| AL.3.5.1 Check for the theta-Mellin formula (sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | `3·5·2²=60`; without n: `3·5·2=30`; `z`-equivariance: `|z|^(ns)·|z|^(−ns)η(z)⁻¹` | Check true; source formula has `|a|^(ns)` | none |
| AL.3.16.1 (changed `*Needs:*`), completed value at 1 | `Γ_R(1)Γ_R(1+2ir)Γ_R(1−2ir)` | `1·π⁻¹·Γ(1/2+ir)Γ(1/2−ir)=π⁻¹·π/cosh(πr)` | `1/cosh(πr)` as stated; factors are those of §AL.1.4.2 with `a=0` | none |
| AL.2.1.5 hypothesis citing §AL.1.3.1 | (3.29) at `β=ϖ`, `ω=1` | `|ϖ|^(s−1/2)=q^(1/2−s)`; §AL.1.3.1 fixes self-dual `dx`, positive kernel, conductor of ψ | the cited section fixes the conventions | C02 |
| AL.3.9.5, AL.3.9.6 hypotheses citing §§AL.2.1.4, AL.3.2.3, AL.3.3.2 | Satake roots `(2,3)`, `β=5` | `(1−10T)(1−15T)`; ε monomial `c·q^(−fs)` and duals in §AL.3.3.2; archimedean normalisation in §AL.2.1.4 | each convention named is fixed in a cited section | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| AL.2.1.5 | AnalyticNumberTheoryPartII §5.3g | yes, `**§5.3g Local characters, self-dual measures and Fourier inversion.**` | yes: for a finite-dimensional `F_v`-space with a nondegenerate pairing it gives the positive transform, the one self-dual measure and `f̂̂(x)=f(−x)` for a symmetric pairing; the trace pairing on `Mat_n(F_v)` is such a pairing; number-field completions only, as the line says | untouched `*Needs:*` line of a section whose hypotheses sentence the change rewrites |
| AL.2.2.4 | SmoothRepresentationsOfLocalGroups SR.3 | yes, `## Layer SR.3: admissible complex representations` | yes | untouched item of a changed line |
| AL.2.2.4 | SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*) | yes, `### SR.2.3`, label *whittaker-functionals* | yes | untouched item of a changed line |
| AL.3.16.1 | AnalyticNumberTheoryPartI §2.3a | yes, `### 2.3a Hecke continuation and functional equation` | yes, at the trivial character | untouched item of a changed line |
| AL.5.2.2 | (no other roadmap; §AL.5.1.1, Mathlib, Tau Ceti) | yes | yes | N01 |

- Intra-roadmap citations the change writes, each opened at its heading and read: §§AL.0.6.1, AL.1.3.1, AL.1.4.2, AL.2.1.2, AL.2.1.3, AL.2.1.4, AL.3.2.3, AL.3.3.2, AL.3.5.3, AL.3.6.1, AL.3.15.1, AL.5.1.1, AL.5.1.3, AL.5.2.1, AL.R.2: 15 of 15 exist and state what is used.
- Source locators checked against the text: 1 (Cogdell, Columbia lectures, §1.1.3, printed pp.4–5; `CogdellColumbia` lines 251–290).
- Library declarations opened at the pin: Mathlib `LSeries`, `LSeriesSummable` (`Mathlib/NumberTheory/LSeries/Basic.lean`); Tau Ceti: the three declarations of N01 and the `LFunction` files.
- Record: README at the merge base against the head: no layer, heading, item, tag or Lean declaration removed, renamed or renumbered; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 52 roadmaps, 191 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 14 `sorry` warnings, nothing else. The worker's automatic checks all passed. No file outside the roadmap folders of the pull request changes. `metadata.toml` has `core = true`.
- Pull request text against the head: the four bullets describe the folder's change; the first ("Replace … with the specific results") is true of nine places and is a plain removal in three (C01).
- Downstream use: not repeated (a review of a change; no statement changes). The consumer ModularSymbolsPadicLFunctions in this pull request cites §§AL.5.2.2 and AL.5.4.1, which exist with the statements it uses.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer; nothing shared (each names this roadmap as owner of AL.0–AL.4 and the representation prerequisites; the change adds no object).

Source independence: 3 passages compared with 1 source (changed passages only: the new `*Needs:*` line, the rewritten hypotheses sentences, and the sampled AL.3.5.1 against Cogdell's Columbia lectures), none shared; largest share Cogdell's Fields lectures, 21 of 138 source lines; contents not compared (the change adds, removes and reorders no layer).

Research link: the roadmap states Tate's local and global theory, the Godement–Jacquet standard L-functions (Godement–Jacquet 1972), Rankin–Selberg convolutions and converse theorems (Jacquet–Piatetski-Shapiro–Shalika 1983; Cogdell 2004) and Lafforgue's function-field realization (2002), used by p-adic L-function and Euler-system roadmaps; from the README's purpose and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. Headline sources as the README's references give them (venues not re-verified here): Godement–Jacquet, Springer LNM 260 (1972); Jacquet–Piatetski-Shapiro–Shalika, Amer. J. Math. 105 (1983); Lafforgue, Invent. Math. 147 (2002).

## Not verifiable

- Rodrigues Jacinto–Williams, Appendix B (the source of AL.5.2.1 and AL.5.2.2): not among the texts held; the change alters no locator into it, and the identities of AL.5.2.2 were recomputed above.

## Source issues

- none

## For the human reviewers

- none
