# Review of AutomorphicLFunctionsAndLocalFactors (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `0aacbae`. The previous review had no findings; its three small corrections are repaired or, for the Dependencies paragraph of AL.4, partly repaired, and the two new `*Needs:*` items and the two library names the change writes are correct. No statement, heading or Lean declaration changes. Accepted, with one small correction and one format note, none blocking; nothing is left for a human to decide.

## C01 — The Dependencies paragraph of AL.4 opens with this roadmap's own sections under a sentence that announces external suppliers, and still differs from what its sections cite

A reader of the paragraph (line 2471) is told "The individual targets cite their local prerequisites within this roadmap. External suppliers include the following." and then reads "§§AL.2.1.4, AL.3.2.3 and AL.3.3.2 for local factors and their functional equation", which are sections of this roadmap. As at the previous head, no `*Needs:*` line of AL.4 cites §AL.3.3.2 (lines 2348–2461 cite §§AL.2.1.4, AL.3.2.3, AL.3.3.6, AL.3.3.8, AL.3.3.11, AL.1.4.2 and AL.R.2 from outside the layer). The section-level lines carry every edge, so nothing is lost.

The smallest repair is to delete the clause "§§AL.2.1.4, AL.3.2.3 and AL.3.3.2 for local factors and their functional equation;" so that the paragraph reads as those of AL.1 to AL.3 now do, or to replace it by the sections the `*Needs:*` lines of AL.4 cite.

## N01 — Two Tau Ceti inputs of AL.5.2.2 are still named in words

The `*Needs:*` line of AL.5.2.2 (lines 2549–2551) now names the level-raising declarations; "the good-prime Hecke recurrence and the `U_p` coefficient criterion" could be named too: `HeckeRing.GL2.qExpansion_coeff_prime_mul_of_heckeRingHomCharSpace_heckeTCompositeGamma0_eq_smul` (`TauCeti/NumberTheory/ModularForms/HeckeSlash/Nebentypus/Eigenvector.lean`) and `HeckeRing.GL2.heckeUNat_eq_smul_iff_forall_qExpansion_coeff_prime_mul` (`TauCeti/NumberTheory/ModularForms/HeckeSlash/BadPrime/Eigenvector.lean`).

## Previous findings

The previous report (of `0aacbae`) had no finding; its small corrections and format note are accounted for here.

- C01 (Dependencies of AL.1–AL.4) — partly repaired: AL.1, AL.2, AL.3 now open "The individual targets cite their local prerequisites within this roadmap. External suppliers include the following."; AL.4 has the same sentence before a list of internal sections (C01 above).
- C02 (sections named in text but not in the needs) — repaired: AL.2.1.5 has "§AL.1.3.1 for the Tate normalization"; AL.5.2.1 has "*Needs:* §AL.3.15.1 for the conditional cohomological-period comparison; Tau Ceti’s modular L-function API and the stated critical-value algebraicity hypothesis."
- C03 (no stated order with #3027) — repaired: the description's merge-order paragraph says to land this pull request before #3027 and #4629.
- N01 (Tau Ceti inputs in words) — partly repaired: "`TauCeti.CuspForm.levelRaise` and `TauCeti.CuspForm.qExpansion_levelRaise`" are named; the Hecke recurrence and the `U_p` criterion are not (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| AL.2.1.5 at `n=1` against §AL.1.3.1 (new need) | unramified ω, conductor-zero ψ, `f°=1_O`, self-dual `vol(O)=1` | `f̂°=1_O`; (3.27): `ε=⟨z₀(1−s,ω⁻¹),1_O⟩=L(1−s,ω⁻¹)/L(1−s,ω⁻¹)=1`; Check of AL.2.1.5 says `ε=1` | agree | none |
| AL.2.1.5 "ε a nonzero monomial in `q^(−s)`" against (3.29) of §AL.1.3.1 | `β=ϖ`, ω unramified | `ε(s,ω,ψ_ϖ)=|ϖ|^(s−1/2)ω(ϖ)·1=q^(1/2)ω(ϖ)·q^(−s)` | monomial, nonzero | none |
| AL.5.2.2 `a_α(n)=a(n)−β·1_(p∣n)a(n/p)` against the named `qExpansion_levelRaise` | pinned: `qExpansion(V_d f)=(qExpansion f).expand d`, so coefficient n is `a(n/d)` if `d∣n`, else 0 | `n=1`: `a(1)`; `n=p`, `a(1)=1`, `α+β=a(p)`: `a(p)−β=α`; `n` prime to p: `a(n)` | the named declarations give the coefficient formula; hypothesis `1∈strictPeriods` holds at `Γ₁` | none |
| AL.5.2.1 need of §AL.3.15.1 | `n=2` in the twisting relation | Gauss exponent `n(n−1)/2=1`, so `[p(Π⊗ξ)]=[G(ξ_f)·p(Π)]`; AL.5.2.1 divides by one `G(χ)` | consistent | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0aacbae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| AL.2.1.5 | AnalyticNumberTheoryPartII §5.3g | yes, `**§5.3g Local characters, self-dual measures and Fourier inversion.**` on main | yes: self-dual measure and inversion for a finite-dimensional `F_v`-space with a nondegenerate pairing, at completions of number fields, as the line says | item untouched; the line gained an internal item |
| AL.5.2.1 | (no other roadmap; §AL.3.15.1, Tau Ceti) | yes | yes | new line |
| AL.5.2.2 | (no other roadmap; §AL.5.1.1, Mathlib, Tau Ceti) | yes | yes | N01 |

- Intra-roadmap citations the change writes: §§AL.1.3.1 and AL.3.15.1, 2 of 2 exist and state what is used; neither needs the citing section (AL.1.3.1 needs AL.1.2 and AL.0.3.1; AL.3.15.1 needs AL.3.3.5, AL.3.3.7, AL.1.3.4, AL.4.2.1).
- Library declarations opened at the pin: `TauCeti.CuspForm.levelRaise` and `TauCeti.CuspForm.qExpansion_levelRaise` in `TauCeti/NumberTheory/ModularForms/Degeneracy.lean` (both inside `namespace TauCeti`), with `CuspForm.qExpansion_levelRaise_coeff` and its `Γ₁` form.
- Source locators checked: none fall in the changed passages; the seeded sample (the Check for the theta-Mellin formula, AL.3.5.1) is untouched and stands as verified at `0aacbae`.
- Dependency check: `depcheck: 55 roadmaps, 202 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 14 `sorry` warnings, nothing else; the file is unchanged. The worker's automatic checks all passed.
- Record: against the merge base no layer, heading, item or Lean declaration is removed, renamed or renumbered. Fingerprints: the 158 units of this folder are recorded `editorial`; the whole diff against the base was read word by word and changes only citations, `*Needs:*` lines and Dependencies paragraphs, no hypothesis or conclusion.
- No file outside the pull request's own roadmap folders and its fingerprint record changes. `metadata.toml` has `core = true`.
- Pull request text against the head: title and the six bullets still describe the change; the merge-order paragraph names #7285, #3027 and #4629.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer; nothing shared (the change adds no object).

Source independence: 3 passages compared with 0 sources (changed passages only: the lead-in sentence of the Dependencies paragraphs and the two new `*Needs:*` items, which cite no source and are the roadmap's own bookkeeping), none shared; largest share Cogdell's Fields lectures, 21 of 138 source lines; contents not compared (the change adds, removes and reorders no layer).

Research link: the roadmap states Tate's local and global theory, the Godement–Jacquet standard L-functions (Godement–Jacquet 1972), Rankin–Selberg convolutions and converse theorems (Jacquet–Piatetski-Shapiro–Shalika 1983; Cogdell 2004) and Lafforgue's function-field realization (2002), used by p-adic L-function and Euler-system roadmaps; from the README's purpose and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. Headline sources as the README's references give them (venues not re-verified here): Godement–Jacquet, Springer LNM 260 (1972); Jacquet–Piatetski-Shapiro–Shalika, Amer. J. Math. 105 (1983); Lafforgue, Invent. Math. 147 (2002).

## Not verifiable

- Rodrigues Jacinto–Williams, Appendix B (the source of AL.5.2.1 and AL.5.2.2): not among the texts held; the change alters no locator into it.

## Source issues

- none

## For the human reviewers

- none
