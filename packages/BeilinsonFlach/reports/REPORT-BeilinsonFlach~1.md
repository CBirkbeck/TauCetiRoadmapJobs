Triage (claude) of REPORT-BeilinsonFlach~1 at 2ebd1c3
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/BeilinsonFlach/README.md` §0.1 (Layer 0, "Symmetric
tensors, pairings and Clebsch–Gordan maps") fixes the integral map
CG^[k,k′,j]: TSym^(k+k′−2j)H → TSym^kH ⊗ TSym^k′H ⊗ det(H)^(−j) by the single sentence "Retain the
full normalization of KLZ15 Definition 5.1.1", and then asks for "the explicit basis formula". The
anchor is still present at main (README line 89). The normalization is therefore pinned to the
construction preceding KLZ15 Definition 5.1.1, not to an explicit formula.

**What KLZ15 Definition 5.1.1 says (read myself, KLZ15 §5.1, KLZ15 lines 844–858).** The
construction is: the inclusion TSym^(k+k′−2j)H ⊆ TSym^(k−j)H ⊗ TSym^(k′−j)H; the map ∧²H → H⊗H,
x∧y ↦ x⊗y − y⊗x; from it a map TSym^j(∧²H) → TSym^jH ⊗ TSym^jH "by raising to the j-th power";
then multiplication in TSym^•H (the symmetrised product, KLZ17 (2.2.1), KLZ17 lines 432–434).

**The source wording does not determine one map; its literal reading disagrees with the source's own
formulas by j!. Worked by hand**, with H free on u, v, a = u⊗v − v⊗u, e_1 = u∧v, and
w[r,s] = u^[r]v^[s]:

1. The plain tensor power a^{⊗j}, regrouped in H^{⊗j} ⊗ H^{⊗j}, is invariant only under the
   diagonal S_j, not under S_j × S_j. For j = 2 it is uu⊗vv − uv⊗vu − vu⊗uv + vv⊗uu, whose first
   factor is not symmetric in the terms uv⊗vu, vu⊗uv taken separately. So it does not lie in
   TSym^jH ⊗ TSym^jH and cannot be what "raising to the j-th power" means.
2. Literal reading: the j-th power of a in the ring TSym^•H ⊗ TSym^•H. Since u^j = j!·u^[j] and
   u^[a]v^[b] = w[a,b], this is
   a^j = Σ_i (−1)^i · j! · i!(j−i)! · w[j−i,i] ⊗ w[i,j−i],
   with coefficient (j!)² at u^{⊗j}⊗v^{⊗j}.
3. Single-block reading: symmetrise a^{⊗j} over S_j acting on one of the two blocks only (this
   already lands in the S_j × S_j-invariants, because a^{⊗j} is diagonally invariant). This gives
   Σ_i (−1)^i · i!(j−i)! · w[j−i,i] ⊗ w[i,j−i],
   with coefficients j! at u^{⊗j}⊗v^{⊗j} and (−1)^j j! at v^{⊗j}⊗u^{⊗j}. Reading 2 is exactly j!
   times reading 3 (a common permutation of both blocks fixes a^{⊗j}, so the double sum repeats
   each term j! times).

**Which one the sources' explicit formulas use.**

- KLZ15 Proposition 5.1.2 (KLZ15 lines 879–893): the displayed expansion in its proof, at
  k = k′ = j and s = 0 (so r = r′ = 0), has coefficients (−1)^i i!(j−i)!, i.e. magnitude j! at the
  constant words — reading 3, not reading 2.
- I recomputed the value of Proposition 5.1.2 from reading 3: the coefficient of w[0,k]⊗w[k′,0] in
  CG(w[k′−j,k−j]) forces i = j in the antisymmetric factor and gives
  (−1)^j · j! · binom(k,j) · binom(k′,j) = (−1)^j · k! k′! / (j!(k−j)!(k′−j)!).
  The magnitude is the proposition's k!(k′)!/(j!(k−j)!(k′−j)!). Reading 2 would give j! times that.
- KLZ17, proof of Theorem 6.2.4, observation (1) (KLZ17 lines 1986–1989): CG^[j] is cup product
  with Σ_i (−1)^i i!(j−i)! x^[i]y^[j−i] ⊗ y^[i]x^[j−i] — again reading 3.
- The roadmap itself, in the cyclotomic twist paragraph of Layer 3 (README line 318), uses the factor
  "(−1)^j j! binomial(k,j) binomial(k′,j)", which is the reading-3 value computed above. So §0.1
  as worded (literal Definition 5.1.1) is inconsistent by a factor j! with the roadmap's own later
  denominator statement; over ℤ or ℤ_p-lattices with p ≤ j this is not a unit, and the roadmap's
  conventions demand exact integral factors.

**Sign / strand order (checked myself).** With the displayed map u∧v ↦ u⊗v − v⊗u and
e_j = e_1^{⊗j}, the coefficient of v^{⊗j}⊗u^{⊗j} (the term that pairs with w(0,k)⊗w(k′,0)) is
(−1)^j j!, so the value in KLZ15 Proposition 5.1.2 holds with the sign (−1)^j, not +1 as displayed
there; equivalently the proposition's display is for the opposite strand order. The displayed
sums in KLZ15 Proposition 5.1.2 (proof) and KLZ17 Theorem 6.2.4 (proof, (1)) put the i = 0 term
on w[0,j]⊗w[j,0], resp. y^[j]⊗x^[j], with sign +, which is reading 3 with the two strands
exchanged. The roadmap's (−1)^j at README line 318 agrees with the order x∧y ↦ x⊗y − y⊗x.

**Taken from the reporter, not relied on.** That the Lean code of the linked Tau Ceti pull request
uses the single-block sum, and the statement of approval by a coauthor of the sources. I did not
read the pull request's declarations; the verdict rests on the source text at the locators above
and the computations above. One locator in the account is imprecise: "KLZ17 Theorem 6.2.4(1)" is
observation (1) in the proof of Theorem 6.2.4, not a part of the theorem.

**Why confirmed rather than a convention choice.** The roadmap may choose a normalization, but
here it names a definition whose literal wording gives a map differing by the non-unit j! from
the explicit formulas the same roadmap relies on (and from the factor it states in Layer 3). The
statement is right in intent and wrong/ambiguous as a specification.

## Correction

Layer 0, §0.1 of `TauCetiRoadmap/BeilinsonFlach/README.md`: replace the sentence "Retain the full
normalization of KLZ15 Definition 5.1.1." by a specification of the map itself, along these lines:

- The antisymmetric factor is fixed by the binary map ∧²H → H⊗H, x∧y ↦ x⊗y − y⊗x, with the first
  tensor slot going to the weight-k strand and the second to the weight-k′ strand. The degree-j
  map det(H)^{⊗j} → TSym^jH ⊗ TSym^jH sends (x∧y)^{⊗j} to the symmetrisation of (x⊗y − y⊗x)^{⊗j}
  over the symmetric group acting on **one** block of j slots (not the j-th power in the ring
  TSym^•H ⊗ TSym^•H, which is j! times this). In a basis u, v it is
  Σ_{i=0}^{j} (−1)^i i!(j−i)! · u^[j−i]v^[i] ⊗ u^[i]v^[j−i], with coefficients j! and (−1)^j j! at
  the two constant words. No factorial is inverted.
- CG^[k,k′,j] is the inclusion TSym^(k+k′−2j)H ⊆ TSym^(k−j)H ⊗ TSym^(k′−j)H tensored with this
  map, followed by multiplication in TSym^•H on each strand. This is the normalization of the
  explicit formulas in KLZ15 Proposition 5.1.2 (proof) and KLZ17 Theorem 6.2.4 (proof, observation
  (1)), read with the strand order above; cite those in place of Definition 5.1.1 for the
  normalization, keeping KLZ15 §5.1 as the locator for the construction.
- State the explicit value the section already asks for: the contraction of
  CG^[k,k′,j](w[k′−j,k−j]) against w(0,k)⊗w(k′,0) is
  (−1)^j k! k′! / (j!(k−j)!(k′−j)!) = (−1)^j j! binom(k,j) binom(k′,j) times e_1^{⊗(−j)}, noting
  that this carries the sign (−1)^j relative to the display of KLZ15 Proposition 5.1.2 for the
  strand order fixed here.

No other item needs to change: the Layer 3 factor "(−1)^j j! binomial(k,j) binomial(k′,j)"
(cyclotomic twist paragraph citing KLZ17 §§6.1–6.3) already agrees with this normalization, and
`TauCetiRoadmap/BeilinsonFlach/Suggested.lean` is not affected by the report as far as the anchor
goes (the anchor is README prose only).
