Triage (claude) of REPORT-HabiroCohomologyFoundations~1 at de9f15a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/HabiroCohomologyFoundations/README.md`, Layer 1, §1.7 (unchanged between `bf9de10` and `de9f15a`; only `STATUS.md` and `PROGRESS.md` differ). With the envelope data of §1.5 (P↠S, kernel J, p-completed PD envelope D), h=q−1 and γ_q(x)=φ(x)/[p]_q−δ(x), it states that for x∈J and n≥1

    γ_q^(n)(x) = y_0 + Σ_{i≥1} p^(−2(1+p+⋯+p^(i−1))) h^(p−2+i) y_i   in (D⊗ℚ)[[h]],

"where y_i∈D and y_0 admits ordinary divided powers". So every y_i, including y_0, is a constant (an element of D, not of D[[h]]), and the first power of h that can occur with a nonzero coefficient is h^(p−1). For odd p the statement therefore forces the coefficients of h, …, h^(p−2) of γ_q^(n)(x) to vanish. The statement is not pinned in `Suggested.lean`.

**Counterexample, worked by hand (n=1, every odd p).** Take A=ℤ, P=(ℤ_p[x])^∧_p with δ(x)=0 (so φ(x)=x^p), S=ℤ_p, P↠S by x↦0, J=(x). P is a p-completely smooth δ-ℤ_p-algebra, S is p-completely smooth, and D is the p-completed divided-power polynomial algebra ℤ_p⟨x⟩, which is p-torsion free. Then

    γ_q(x) = x^p/[p]_q = (x^p/p)·(p/[p]_q),   [p]_q = Σ_{k=0}^{p−1} C(p,k+1) h^k = p + (p(p−1)/2) h + ⋯,

so p/[p]_q = 1 − ((p−1)/2) h + O(h²) and the coefficient of h in γ_q(x) is −((p−1)/2)·x^p/p. For odd p this is a nonzero element of D (for p=3 it is −x³/3). The roadmap's right-hand side has coefficient 0 at h^1 when p≥3, since y_0∈D is constant and the sum starts at h^(p−1)≥h². Hence no choice of y_i∈D satisfies §1.7 as written, for any odd p. At p=2 the sum starts at h^1 and there is no obstruction of this kind.

The general form of this coefficient, −((p−1)/2)·φ(x)/p, agrees with what the reporter states. The reporter's own numerical instance (p=3, x=3 over ℤ, γ_q(3)=3/[3]_q+8=9−h+⋯) I recomputed and it is arithmetically right (δ(3)=−8, 3/(3+3h+h²)=1−h+⋯), but 3 is not in the kernel of a surjection onto a p-completely smooth algebra, so it lies outside the setting of §1.5; the example above is inside it.

**The source.** QH Remark A.7, §A, p.72 (QH lines 3324–3330 and 3337–3340) says the same thing as the roadmap: a sequence y_0, y_1, … ∈ D with y_0 admitting divided powers, the identity holding in (D⊗ℚ)[[q−1]]. The roadmap restates the source faithfully; the source's remark is imprecise. Its sketched proof multiplies by p/[p]_q = u^(−1)Σ_{i≥0} p^(−i)u^(−i)(q−1)^((p−1)i) with u a unit of ℤ_p[[q−1]], u≡1 mod (q−1), and the factor u^(−1) alone already produces the terms in h^1,…,h^(p−2) with coefficients in D. In QH Lemma A.6, §A, p.71 (QH lines 3270–3276) the analogous terms are absorbed because there y_i∈qD and qD contains q−1; in the reversed statement D does not contain h, so the coefficients must be allowed to depend on h.

**From the reporter.** The corrected statement was read as data in the merged Tau Ceti commit `584544f` named by the job (`QCrys.exists_iterate_gamma_eq_add`, in `QDividedPower/DenominatorSeries.lean`): y_0 is a polynomial in h over D of degree less than p−1 with constant coefficient in the ideal, and y_i∈D for i≥1. I did not elaborate that declaration (it is newer than the pin). I checked its shape for n=1 by hand: γ_q(x)=(x^p/p − (([p]_q−p)/p)·δ(x))·p/[p]_q; the coefficients C(p,k+1)/p of [p]_q/p are integers for k≤p−2 and 1/p at k=p−1, so the coefficients of h^j for j<p−1 lie in D, the constant coefficient is x^p/p, and a denominator p^(−m) first appears at h^(m(p−1)), within the allowed p^(−2(1+⋯+p^(i−1))) at h^(p−2+i). At p=2 the corrected form coincides with the roadmap's.

**What is not affected.** The consequence drawn in §1.7 (the p-completed map from qdR to (dR)^∧_p[1/p][[h]]/h^n lands in p^(−N)(dR)^∧_p[[h]]/h^n, N depending on p and n) only uses the bound on denominators, which the corrected expansion still gives. §§1.5, 1.6 and 1.8 are not touched: in §1.6 the y_i lie in qD, which contains h. The uses of the bound cited in §1.7 (QH Lemma 3.29, Lemma 4.27) need only the consequence.

## Correction

One item changes: `TauCetiRoadmap/HabiroCohomologyFoundations/README.md`, Layer 1, §1.7, the first sentence. The rest of §1.7, its locators and its "This uses" line stay; `Suggested.lean` is unchanged.

The sentence should say: for x∈J and n≥1 there is an h-adically convergent expansion in (D⊗ℚ)[[h]]

    γ_q^(n)(x) = y_0 + Σ_{i≥1} p^(−2(1+p+⋯+p^(i−1))) h^(p−2+i) y_i,

where y_i∈D for i≥1 and y_0 is a polynomial in h with coefficients in D of degree less than p−1 whose constant coefficient lies in the divided-power ideal of D (so the constant coefficient admits ordinary divided powers; for p=2, y_0 is that constant). The terms in h,…,h^(p−2) have coefficients in D and no denominators.

A short note should follow, since the roadmap's locator remains QH Remark A.7: the remark as printed takes all y_i in D, which fails for odd p because the coefficient of h in γ_q(x) is −((p−1)/2)·φ(x)/p; the roadmap's statement is the corrected one. A check worth adding to §1.7: for P=(ℤ_p[x])^∧_p with δ(x)=0 and J=(x), γ_q(x)=(x^p/p)(1−((p−1)/2)h+⋯), so at p=3 the coefficient of h is −x³/3, and requiring y_0∈D constant fails.
