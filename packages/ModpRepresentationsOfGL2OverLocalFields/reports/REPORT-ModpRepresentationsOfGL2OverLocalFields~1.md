Triage (claude) of REPORT-ModpRepresentationsOfGL2OverLocalFields~1 at 17c6c1f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/ModpRepresentationsOfGL2OverLocalFields/README.md`,
Layer 3, §3.5 (lines 1196–1198 at main, unchanged since the commit the reporter read): for a finite
set `𝒟` of pairwise nonisomorphic Serre weights, `D₀(𝒟)` is *defined* as the largest submodule of
`Inj_{GL₂(k_F)}(⊕_{σ∈𝒟} σ)` in which each `σ ∈ 𝒟` occurs with multiplicity one; that its socle is
`⊕_𝒟 σ` is then listed as something to prove. No condition on the socle is part of the definition.
`Suggested.lean` pins nothing about `D₀` (it only mentions `D₁(ρ̄)` in a comment), so the defect is
in the README only.

**The definition is not well posed (checked by hand).** Let `𝒟 = {σ, τ}` with `σ ≠ τ` and suppose
there is a nonsplit extension `N` with socle `σ` and cosocle `τ`. Then `N` embeds in `Inj(σ)`, a
summand of `E = Inj(σ ⊕ τ)`. Put `S = soc E = σ ⊕ τ`. Both `N` and `S` are submodules of `E` in
which `σ` and `τ` each occur exactly once. Since `soc N = σ` and `N` is uniserial of length 2,
`N ∩ S = σ`, so `N + S` has length `2 + 2 − 1 = 3` with constituents `σ, τ, τ`. A largest member of
the family would contain `N + S`, hence `τ` at least twice, so it would not be in the family. So no
largest submodule exists.

**Such `N` exists for sets the roadmap itself uses.** For `f = 1` and `0 < r < p − 3`, `Sym^r` has exactly two `Ext¹`-neighbours among the Serre weights
of `GL₂(𝔽_p)`, `Sym^{p−3−r} ⊗ det^{r+1}` and
`Sym^{p−1−r} ⊗ det^r`. With `p = 17`, `r = 5` these are `Sym^9 ⊗ det^6` and `Sym^{11} ⊗ det^5`.
Hence:

- `𝒟 = {Sym^5, Sym^9 ⊗ det^6}` (the set `W(ρ̄)` of the first Example of Layer 3, line 1235): the
  reporter's counterexample applies.
- `𝒟 = {Sym^5, Sym^{11} ⊗ det^5}` (the set used in the third Check of §3.5): the nonsplit extension
  with socle `Sym^5` and cosocle `Sym^{11} ⊗ det^5` gives the same failure.

The README's own Check states that the nonsplit extension with socle `Sym^5` and cosocle
`Sym^9 ⊗ det^6` exists, which is the input the reporter's case needs.

**Source.** BP12, Proposition 13.1 (p. 75), which §3.5 cites, characterises `D₀` by three
conditions: the socle is `⊕_𝒟 σ`; each `σ ∈ 𝒟` occurs once; and maximality among modules with the
first two properties. The roadmap's wording drops the first condition from the definition and moves
it to a consequence. The API item of §3.5 ("every finite module with socle `⊕_𝒟 σ` in which each
`σ ∈ 𝒟` occurs once embeds into `D₀(𝒟)`") already carries the socle condition and is the right
universal property, so only the defining sentence is wrong.

**From the reporter (read as data, in the diff of TauCeti pull request 72826).** The merged file
defines `LinearMap.diamondSubmodule` as the largest submodule of the envelope containing the image
of the socle embedding in which every member of the family occurs as often as in that image, and
states `TauCeti.not_isGreatest_jordanHolderMultiplicity_eq_one`: if some submodule `p` contains each
`T i` exactly once and does not contain the image of the socle embedding, then no submodule is
greatest in the set of submodules containing each `T i` exactly once. I read the statement and the
opening of its proof; its hypotheses match the hand argument above (`p = N`). I did not elaborate
the file; the verdict rests on the hand argument and on BP12, Proposition 13.1, not on that
declaration.

## Correction

Layer 3, §3.5 of `TauCetiRoadmap/ModpRepresentationsOfGL2OverLocalFields/README.md`, the defining
sentence (lines 1196–1198). It should say:

> For a finite set `𝒟` of pairwise nonisomorphic Serre weights define `D₀(𝒟)` as the largest
> submodule of the injective envelope `Inj_{GL₂(k_F)}(⊕_{σ∈𝒟} σ)` that contains the socle `⊕_𝒟 σ`
> and in which each `σ ∈ 𝒟` occurs with multiplicity one. Prove that such a largest submodule
> exists, that its socle is `⊕_𝒟 σ`, and that it decomposes as `⊕_{σ∈𝒟} D_{0,σ}(𝒟)` with
> `soc D_{0,σ} = σ`.

The citations (BP12, Proposition 13.1 and Corollary 13.2; BHHMS23, §6.3, §6.4) stay. Existence of
the largest submodule becomes a stated obligation, since with the socle condition it is a theorem
(the content of BP12, Proposition 13.1) and not automatic. That the socle equals `⊕_𝒟 σ` is then
immediate (it contains the socle of the envelope and lies in the envelope) and may stay in the
sentence as written.

Items affected:

- §3.5 defining paragraph: restated as above.
- §3.5 API, first item: unchanged; it already assumes socle `⊕_𝒟 σ`.
- §3.5 Checks: unchanged in content. A check may be added recording the failure without the socle
  condition: for `f = 1`, `p = 17`, `𝒟 = {Sym^5, Sym^{11} ⊗ det^5}`, the nonsplit extension with
  socle `Sym^5` and cosocle `Sym^{11} ⊗ det^5` and the socle `⊕_𝒟 σ` both contain each weight once,
  and their sum contains `Sym^{11} ⊗ det^5` twice.
- Layer 3 Examples, first item (line 1235, "the sum of the two largest multiplicity-free extensions
  with these socles"): consistent with the corrected definition (it describes the summands
  `D_{0,σ}`); "multiplicity-free" there should be read as "containing no member of `𝒟` other than
  the socle", and may be reworded so when the paragraph is corrected.
- `Suggested.lean`: no change. The name to cite for the object is now
  `LinearMap.diamondSubmodule` of Tau Ceti (merged after the pin), once the pin includes it.
- Consumers (§2.4, which refers to `D₀(W(ρ̄))` of §3.5, and Layer 7, §7.3): unaffected; they use the
  module with its socle, which is the corrected object.
