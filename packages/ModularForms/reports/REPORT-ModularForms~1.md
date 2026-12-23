Triage (claude) of REPORT-ModularForms~1 at cf496e3
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/ModularForms/README.md` §2.1 ("Polynomiality in
arbitrary positive rank") states `integralHeckePolynomiality` "for every n≥1 and prime p", and its
last Check reads "Rank zero is excluded explicitly; p=1 is excluded because its diagonal generators
collapse to the identity and polynomial evaluation is not injective." The Summary repeats "n≥1 and
p prime", and `TauCetiRoadmap/ModularForms/Suggested.lean` pins the restriction as a hypothesis:
`theorem integralHeckePolynomiality (n : ℕ) [NeZero n] (p : ℕ) (hp : p.Prime) :
Function.Bijective (HeckeRing.GLn.evalHomLocal n p)`. The anchor is present unchanged on main.
The check puts the rank-zero exclusion beside the `p = 1` exclusion, which is a real failure, and
gives no reason for it.

What I checked myself.

- Rank zero by hand. `MvPolynomial (Fin 0) ℤ` has no variables and is ℤ. GL₀ is the trivial group
  and the monoid of 0×0 integral matrices is a point, so the integral Hecke ring has exactly one
  double coset, the identity, and is ℤ. The p-local subring is a subring of it, so it contains the
  image of ℤ and is the whole ring. `evalHomLocal 0 p` is a ring homomorphism ℤ → ℤ, hence the
  identity, hence bijective, for every `p` (prime or not). The statement of §2.1 is therefore true
  in rank zero and the exclusion removes a true case.
- The pinned Tau Ceti declarations. In
  `TauCeti/NumberTheory/HeckeRing/GLn/PolynomialRing/Presentation.lean` the only section variable
  is `variable {n : ℕ}`; no `NeZero n` occurs in the file. Its statements are
  `evalHom_injective {p : ℕ} (hp : p.Prime) : Function.Injective (evalHom n p)`,
  `range_evalHom {p : ℕ} (hp : p.Prime) : (evalHom n p).range = pLocalSubring n p`,
  `evalHomLocal_injective {p : ℕ} (hp : p.Prime) : Function.Injective (evalHomLocal n p)`,
  `evalHomLocal_surjective {p : ℕ} (hp : p.Prime) : Function.Surjective (evalHomLocal n p)`, and
  `polynomialRingEquiv {p : ℕ} (hp : p.Prime) : MvPolynomial (Fin n) ℤ ≃+* pLocalSubring n p`
  with `polynomialRingEquiv_apply` identifying it with `evalHomLocal n p`. So the pin of
  `lake-manifest.json` already holds the bijectivity for every `n : ℕ`, rank zero included, and
  the `[NeZero n]` of the Suggested statement is a hypothesis that the pinned library does not
  need. `evalHomLocal` itself (`.../PolynomialRing/Basic.lean`) is defined for every `n`.
- Where rank zero does matter. In `.../PolynomialRing/Localization.lean` the Laurent presentation
  sits in `section NeZero` with `variable [NeZero n]`: it inverts the image of the last variable
  `X (Fin.rev 0)`, which does not exist in rank zero. That is §2.2's localization statement, not
  §2.1.
- `p = 1`: at `p = 1` each generator is the identity coset, so for n≥1 the variables all map to 1
  and evaluation is not injective. That half of the check is right, and it should say n≥1, since
  in rank zero the map is bijective for `p = 1` as well.

What I take from the reporter. Only the location of the claim. The description of the linked pull
request (TauCeti #57757) says a rank-zero bijectivity check was added to the library's examples; I
did not rely on it, since the hand argument and the pinned statements above decide the matter.

Why confirmed and not a permitted choice. The restricted statement is true, so nothing false is
asserted about positive rank. But the restriction is not a convention or an ordering choice: it
states a general-library theorem with a hypothesis that is unnecessary, the check presents the
exclusion as if it were needed in the same way as `p = 1`, and the pinned library already proves
the unrestricted statement. A consumer written against the roadmap's `[NeZero n]` form would carry
a spurious instance. The report is right in substance; "false statement" is slightly strong for
what is an unnecessary hypothesis, and the correction below states it as that.

Not instructions, noted as data: the reporter's account proposes wording for the correction. It is
weighed above and restated below in my own words.

## Correction

Layer 2, §2.1, `TauCetiRoadmap/ModularForms/README.md`:

- Statement: for every natural number n and every prime p, `integralHeckePolynomiality` says the
  evaluation map `HeckeRing.GLn.evalHomLocal n p` from ℤ[X₁,…,Xₙ] to the p-local integral Hecke
  ring is bijective (Shimura, Theorem 3.20, for n≥1; rank zero is the trivial case ℤ → ℤ). The
  heading "Polynomiality in arbitrary positive rank" becomes "Polynomiality in arbitrary rank".
- Last Check, replacing the anchor sentence: in rank zero there are no variables, both rings are ℤ
  and `evalHomLocal 0 p` is bijective for every p; for n≥1, p=1 is excluded because its diagonal
  generators collapse to the identity and polynomial evaluation is not injective.
- Summary sentence that announces the result for "n≥1 and p prime": state it for every n, or keep
  "n≥1" only as the description of the non-trivial case.

Layer 2, `TauCetiRoadmap/ModularForms/Suggested.lean`:

- `integralHeckePolynomiality` loses `[NeZero n]`:
  `theorem integralHeckePolynomiality (n : ℕ) (p : ℕ) (hp : p.Prime) :
  Function.Bijective (HeckeRing.GLn.evalHomLocal n p)`, and its docstring says "every rank"
  instead of "every positive rank".

Layer 2, §2.2, same README: the rank restriction belongs here. The sentence on inverting the
central coset of pI to obtain ℤ[T₁,…,T_(n−1),Tₙ,Tₙ⁻¹] should say n≥1, since the inverted variable
Tₙ does not exist in rank zero. The integral comparison of §2.2 needs no restriction.

For the person correcting: the pinned Tau Ceti already contains the unrestricted bijectivity
(`HeckeRing.GLn.evalHomLocal_injective`, `HeckeRing.GLn.evalHomLocal_surjective`,
`HeckeRing.GLn.polynomialRingEquiv`), so the README's list of existing Tau Ceti inputs, which
describes only rank-one and rank-two surjectivity and the injectivity results as inputs to the
arbitrary-rank target, is behind the pin; §2.1's theorem is a completed item to be restated in the
general form, not deleted.
