# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at 0aacbae)
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `79dc593`: the opening sentence of the contract "From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors" now names sections in place of the layers AL.0–AL.1, AL.4 and AL.5. All ten sections it names exist at this head and state what the sentence attributes to them. Accepted: no finding, five small corrections (two about the new sentence, two carried from the previous review, one about the description) and two format notes, none blocking. Nothing new is left for a human to decide.

## C01 — The rewritten contract sentence names six sections that no section of the roadmap lists among its needs

The sentence (line 1592) now reads "Use AnalyticNumberTheoryPartII §5.3g for self-dual Fourier measures and AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2 and AL.1.4.3 … §§AL.4.2.1, AL.4.2.4 and AL.4.2.5 … and §§AL.5.1.2, AL.5.3.2 and AL.5.3.3". Of these, AnalyticNumberTheoryPartII §5.3g and §§AL.1.3.2, AL.4.2.1, AL.4.2.4, AL.5.1.2 and AL.5.3.2 occur nowhere else in the README: no `*Needs:*` line and no Dependencies paragraph cites them. For two of them the subject is absent as well: the README never speaks of a motivic normalization (§AL.4.2.4) nor of a finite Euler correction (§AL.5.1.2; the "leading coefficient" of §6.1a is the residue of the Flicker–Rallis integral, which is §AL.5.1.3). A reader of the contract is told the roadmap rests on sections that its layers do not use, which is what the change set out to remove.

Smallest change: keep in the sentence the sections the layers cite (§§AL.1.3.1, AL.1.4.3, AL.4.2.5, AL.4.2.6, AL.5.1.3, AL.5.3.3) and, for each of the other six, either drop it or add it to the `*Needs:*` line of the section that uses it (AnalyticNumberTheoryPartII §5.3g, for instance, to §§2.1a, 3.1 and 3.2a, which fix self-dual measures for the chosen additive character).

## C02 — The contract no longer names AutomorphicLFunctionsAndLocalFactors §AL.0.3.1, which §§2.1a and 3.2a need

On `main` and at `79dc593` the sentence began "Consume AL.0–AL.1", which covered the local Schwartz–Bruhat space and its tempered distributions. The `*Needs:*` lines of §2.1a (line 267) and §3.2a (line 528), and the Dependencies of Layers 2 and 3, cite §AL.0.3.1; after the change no line of "Exact supplier contracts" mentions any section of AL.0.

Smallest change: add "§AL.0.3.1 for the local Schwartz–Bruhat spaces and their tempered distributions in §§2.1a and 3.2a" to the sentence.

## C03 — The contract still cites §§AL.3.3.5–AL.3.3.7 for "global unfolding", which is §AL.3.5.3

Carried from the previous review (its C02); the clause "§§AL.3.1.2, AL.3.2.1–AL.3.2.3 and AL.3.3.5–AL.3.3.7 for Whittaker realizations, Rankin–Selberg integrals, test realization and global unfolding" (line 1592) is unchanged. None of the listed sections is global; the unfolding is §AL.3.5.3 and the continuation §AL.3.6.1, both used by the route of §6.1.

Smallest change: "… for Whittaker realizations, Rankin–Selberg integrals and test realization, and §§AL.3.5.3 and AL.3.6.1 for global unfolding and continuation".

## C04 — The route of §6.1 uses §§AL.3.5.3 and AL.3.6.1, and its `*Needs:*` line does not list them

Carried from the previous review (its C01); lines 1120 and 1132 are unchanged. The order of work is unaffected, since §AL.5.1.3, which the line lists, itself needs both.

Smallest change: add `AutomorphicLFunctionsAndLocalFactors §§AL.3.5.3 and AL.3.6.1` to the `*Needs:*` line of §6.1.

## C05 — The description does not say that this roadmap gains a supplier

The description says the change replaces "whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses". For this roadmap one replacement leaves AutomorphicLFunctionsAndLocalFactors: self-dual Fourier measures are now taken from AnalyticNumberTheoryPartII §5.3g, a roadmap this README did not cite before. A sentence would do: "Where a cited layer only passed on another roadmap's section (self-dual measures, AnalyticNumberTheoryPartII §5.3g), the citation now names that roadmap."

## N01 — Three citations rewritten earlier in this pull request still read oddly

Unchanged from the previous review: line 1598 opens "In §AL.3.2.2 import …" for three sections; line 1451 has a stray comma in "§§AL.3.1.2 and AL.R.1, own"; the form "§AL.3.2.2 Local convergence and continuity (AL.3.2.2)" gives the id twice.

## N02 — Some sections of the same supplier still stand without a sign

Unchanged from the previous review: for example "AutomorphicLFunctionsAndLocalFactors AL.5.3.3" and "AL.5.1.3" on the `*Needs:*` line of §6.1, and, inside the changed sentence itself, "are AL.4.2.5 (…), AL.4.2.6 (…), AL.5.3.3 (…) and AL.5.1.3". They could take `§`.

## Questions for the author

- The two questions of the earlier reviews stand as asked; the passages are untouched: the conjugation of the additive character in the third comparison of §3.8 (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a.

## Previous findings

The previous review (at `79dc593`) had no finding. Its small corrections and format notes:

- C01 — not repaired: the `*Needs:*` line of §6.1 still lacks §§AL.3.5.3 and AL.3.6.1 (C04 above).
- C02 — not repaired: "AL.3.3.5–AL.3.3.7 for … test realization and global unfolding" stands (C03 above).
- N01 — not repaired (N01 above).
- N02 — not repaired (N02 above).

## Verified sound

The diff changes no statement; the rows are for statements the changed sentence cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §AL.1.3.2: `Z(f̂,χ⁻¹,1−s)=γ(s,χ,ψ)Z(f,χ,s)`, γ=ε·L(1−s,χ⁻¹)/L(s,χ) | χ trivial, ψ of conductor 0, f=1_O, vol(O^×)=1 | Z(f,s)=(1−q^(−s))⁻¹; f̂=f; Z(f̂,1−s)=(1−q^(s−1))⁻¹; γ=(1−q^(−s))/(1−q^(s−1)), ε=1 | agree | none |
| §AL.4.2.4: motivic factor at s is unitary factor at s−(w₀+w₁)/2 | Sym^(n−1)H¹⊗Sym^nH¹: w₀=n−1, w₁=n; n=1 | weight 2n−1; centre n ↦ n−(2n−1)/2=1/2; n=1: 1 ↦ 1/2 | agree; not used by this roadmap | C01 |
| §AL.5.1.2: E(s)=1−a·q^(−s), a·q^(−s₀)=1 gives E′(s₀)=log q | q=2, a=2^(s₀) | E′(s)=a·q^(−s)·log q; at s₀: log 2 >0, so (EL)′(s₀)=log 2·L(s₀) | agree; not used by this roadmap | C01 |
| AnalyticNumberTheoryPartII §5.3g: standard character, self-dual measure | F_v=ℚ_p, V=F_v, B(x,y)=xy | ψ trivial exactly on ℤ_p=𝔇⁻¹; dual lattice of ℤ_p is ℤ_p, so the self-dual measure gives ℤ_p mass 1; AL's own conventions name §5.3g as owner | agree | none |
| §AL.5.3.2: Λ(s)=−Λ(1−s), holomorphic at 1/2 ⇒ Λ(1/2)=0 | s=1/2; sign +1 | Λ(1/2)=−Λ(1/2) ⇒ 0; with +1 no constraint | agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `79dc593`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts | AnalyticNumberTheoryPartII §5.3g | yes (on `main`, unchanged by this pull request) | yes: standard characters, self-dual measures and Fourier inversion at every place of a number field, with the law for `ψ(a·)` | no section's needs cite it (C01) |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes: ε- and γ-factors of characters, all local fields | cited by §§3.1, 3.2 |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes: rank-one zeta integral and functional equation | no section's needs cite it (C01) |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.1.4.3 | yes | yes: the archimedean standard epsilon factor | cited by §§3.1, 3.2 |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: transport of supplied parameter comparisons through duals and Frobenius conventions | no section's needs cite it (C01) |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.2.4 | yes | states the motivic-to-unitary shift; the roadmap uses no motivic normalization | C01 |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes: conjugate-dual parameters and signed Asai factors | cited by §§3.1, 3.2, 4.3, 5.1, 5.3, 6.5 |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.5.1.2 | yes | states the leading term of a finite Euler correction; the roadmap uses none | C01 |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.5.3.2 | yes | yes: the sign at the centre and the parity of the first nonzero term | no section's needs cite it (C01) |
| Supplier contracts | AutomorphicLFunctionsAndLocalFactors §AL.5.3.3 | yes | yes: central and edge values of conjugate-self-dual isobaric sums | cited by §§4.4, 5.1, 6.1, 6.1a, 7.2 |

- Source locators checked against the text: 0; the diff changes no source locator and no statement, and no target of the seeded sample falls in the changed sentence.
- Cross-roadmap citations resolved: 10 (the rows above), each a heading at this head; AnalyticNumberTheoryPartII is on `main` and earlier in the merge order (line 58 against 283).
- Library declarations opened: 0; `Suggested.lean` is unchanged and declares no theorem.
- Revision record: no heading, layer or Lean declaration removed, added or retitled against the merge base.
- Automatic checks: all passed in the worker's run. Dependency check rerun: `depcheck: 50 roadmaps, 183 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 7bd439154ab7`. `lake env lean` on `Suggested.lean`: exit 0, no diagnostic. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with the head for this folder except for the unstated new supplier (C05); nothing changes outside the roadmap folders the pull request names.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.

Overlap check: read TwistedAutomorphicDescents, AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the change adds no object).

Source independence: changed passages only; the changed sentence holds citations of roadmap sections and no prose taken from a source (1 passage compared, 0 sources, none shared). Largest share ggp, about 54 of 236 locators, not recounted. Arrangement not compared: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — automorphic representation theory. Venues read from the manifest's records: Aizenbud–Gourevitch–Rallis–Schiffmann, Annals of Mathematics 172 (2010); Sun–Zhu, Annals 175 (2012); Beuzart-Plessis, Compositio 151 (2015); Xue, Duke Mathematical Journal (2023, DOI); Jiang–Sun–Zhu, GAFA 20 (2010). No cited author is the pull request's author; the diff adds no target.

## Not verifiable

- xue-real Proposition 3.6: the extraction loses overbars, so the conjugation of the additive character could not be read (first question; untouched text).
- Rodier's and Mœglin–Waldspurger's papers behind bp-arch Proposition 4.8.1(i) are not in the manifest; xue-bessel is waived.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
