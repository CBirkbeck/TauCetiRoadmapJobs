Triage (claude) of REPORT-KTheoryLowDegrees~1 at c848e7a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/KTheoryLowDegrees/README.md`, Layer 10, §10.2 (second
paragraph, "Conversely for a Dedekind `A` and a Mennicke symbol `s`, define `κ g=s(row₁ g)` on
`GL₂(A,I)`"), still reads at `c848e7a`: "Prove `κ([[a,b],[c,d]])=[b/a]=[c/d]⁻¹`, hence
`κ(gᵀ)=κ(g)⁻¹`". With the convention of §10.1 (`s(a,b)=[b/a]`, pairs `(a,b)` with `a−1, b∈I`,
`aA+bA=A`), the second equality says that the symbol of the second row `(d,c)` is the inverse of the
symbol of the first row `(a,b)`. `Suggested.lean` pins no statement of this identity.

**The second equality is false; the true identity is `[b/a]=[c/d]`.** Checked by hand, using only
the relations of §10.1 and, for Dedekind `A`, multiplicativity in the first entry (Lam's denominator
identity, which Layer 10 itself invokes later and which the pinned proof below uses; I did not
re-read its locator in BMS). Let `g=[[a,b],[c,d]]∈GL₂(A,I)`, `u=ad−bc` a unit.

1. `[b/a][c/a]=[bc/a]` (numerator multiplicativity), and `bc=ad−u≡−u mod a`, a unit of `A`, so by
   the near-unit reduction of §10.1 `[bc/a]=1`. Hence `[c/a]=[b/a]⁻¹`.
2. `[c/a][c/d]=[c/ad]=[c/(u+bc)]`, and `s(u+bc,c)=s(u,c)` by the move `a↦a+tb` (`t=−b∈A`), which
   is `1` by the near-unit reduction. Hence `[c/d]=[c/a]⁻¹`.
3. Together: `[c/d]=[b/a]`, and the inverse is carried by the first column, `[c/a]=[b/a]⁻¹`.

So the roadmap's `[b/a]=[c/d]⁻¹`, combined with the true `[b/a]=[c/d]`, would force `[b/a]²=1` for
every matrix, hence for every pair (every admissible pair is a first row). This fails: by the
roadmap's own §11.2 the power-residue symbol at a deep level of a totally imaginary field is a
Mennicke symbol onto `μ_{r(I)}`, of order greater than 2 for instance over `ℚ(ζ₃)`.

**The conclusion drawn is correct but follows from the corrected form.** The first row of `gᵀ` is
`(a,c)`, so `κ(gᵀ)=[c/a]=[b/a]⁻¹=κ(g)⁻¹` by step 1. No later item of the roadmap depends on the
false equality: the consequence bullet of §10.2 and the extension conditions of §10.3 use only the
transpose statement.

**Pinned library.** In pinned Tau Ceti, `TauCeti/RingTheory/MennickeSymbol/Matrix.lean` states
`Ideal.IsMennickeSymbol.map_ofGL_eq_of_row_one`: for `IsDedekindDomain A`, a Mennicke symbol `s`,
`g` in the kernel of `GL₂(A)→GL₂(A/I)` and a pair `p` with `p.fst = g 1 1`, `p.snd = g 1 0`,
`s (ofGL g) = s p`, i.e. `[b/a]=[c/d]` with no inverse. I read the statement and its proof, which reduces to
`map_eq_of_isUnit_mul_sub_mul` in `TauCeti/RingTheory/MennickeSymbol/Dedekind.lean` (`s p = s q`
whenever `p.fst * q.fst - p.snd * q.snd` is a unit, proved by the same two steps as above); the
`MennickeSymbol` folder contains no `sorry` at the pin, so the roadmap's form is
refuted in Lean unless all symbols have exponent 2.

**Independent corroboration on main.** `TauCetiRoadmap/QuasiRiemannHypothesis/README.md` (the
passage citing KTheoryLowDegrees §10.2) derives `[c/d] = [b/a] = [c/a]⁻¹` by the same two steps.

**Taken from the reporter:** only the pointer to the declaration name and the observation about
order two; both verified above. The name `kubotaGL_unop_transposeMulEquivKerMap` was not needed
and not checked.

## Correction

Layer 10, §10.2 of `TauCetiRoadmap/KTheoryLowDegrees/README.md`, second paragraph: replace the
sentence "Prove `κ([[a,b],[c,d]])=[b/a]=[c/d]⁻¹`, hence `κ(gᵀ)=κ(g)⁻¹`" by a statement of the form:

> Prove `κ([[a,b],[c,d]])=[b/a]=[c/d]` and `[c/a]=[b/a]⁻¹`, hence `κ(gᵀ)=κ(g)⁻¹`.

That is: the second row `(d,c)` gives the same symbol as the first row, and the first column
`(a,c)` gives the inverse; the transpose formula follows from the column identity. Nothing else in
§10.2, its consequence bullets, or `Suggested.lean` changes. The first identity is already in Tau
Ceti as `Ideal.IsMennickeSymbol.map_ofGL_eq_of_row_one`.
