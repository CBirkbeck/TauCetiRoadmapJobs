Triage (claude) of REPORT-FiniteGroupInvariants~3 at b9292d7
Verdict: rejected

## Evidence

**What the roadmap asserts.** The anchor is the second half of the fourth bullet of §4.1 (Layer 4)
of `TauCetiRoadmap/FiniteGroupInvariants/README.md`. Read in place it is a statement about finite
groups, not about arbitrary groups:

- the Summary ends "Throughout, `G` is a finite group";
- Conventions, *Carrier*: "`G` is a finite group: `[Group G] [Finite G]` ... Every definition and
  theorem carries its finiteness binder in its own signature";
- Conventions, *Junk values*: invariants defined as `sInf` on `ℕ` are `0` on the empty set, and
  the theorems using such an invariant carry the hypothesis that excludes the junk case;
- the first bullet of §4.1 itself: "the `sInf` is attained for finite `G`".

The roadmap is a roadmap of invariants of finite groups, and the second factor `H` of the product
is a group of the same kind; so the product formula is asserted for finite `G` and finite `H`,
each theorem with its finiteness binders. The report's reading ("three clauses for an arbitrary
group") is not what the README says. Between the reporter's commit `674e109` and main `b9292d7`
the diff of `README.md` and `Suggested.lean` touches no line containing `commutatorLength`,
"Carrier", "Junk" or "Throughout": the text triaged is the text the reporter read.

**`Suggested.lean`.** `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` pins only the
definition `commutatorLength G := sInf {k | (commutator G : Set G) ⊆ commutatorSet G ^ k}` (for
`[Group G]`) and `commutatorLength_le_one_of_card_lt`, which carries `[Finite G]`. The product
formula is not pinned there, so no pinned statement lacks the finiteness binder. A definition
that typechecks for every group, with junk value `0`, is the announced convention, not a claim
that the clauses hold for every group.

**The product formula for finite groups, checked by hand.** Write `S_G = commutatorSet G` and
`A_G = {k | commutator G ⊆ S_G ^ k}`.

1. `1 ∈ S_G`, so `S_G^k ⊆ S_G^(k+1)` and `A_G` is upward closed.
2. `S_G` is closed under inverses (`⁅g, h⁆⁻¹ = ⁅h, g⁆`) and generates `commutator G`, so each
   element of `commutator G` lies in some `S_G^k`. For finite `G` the maximum of these finitely
   many exponents lies in `A_G` by 1, so `A_G ≠ ∅` and `sInf A_G = min A_G`.
3. `⁅(g,h),(g',h')⁆ = (⁅g,g'⁆, ⁅h,h'⁆)`, hence `S_{G×H} = S_G × S_H`,
   `S_{G×H}^k = S_G^k × S_H^k`, and `commutator (G × H) = commutator G × commutator H`. Both
   factors of the latter contain `1`, so a product of nonempty sets is contained in a product iff
   it is so factorwise: `A_{G×H} = A_G ∩ A_H`.
4. For two nonempty upward-closed subsets of `ℕ`, `A_G = [a, ∞)`, `A_H = [b, ∞)`, the
   intersection is `[max a b, ∞)`. So
   `commutatorLength (G × H) = max (commutatorLength G) (commutatorLength H)`.

The formula holds as written for finite `G` and `H`. The README's own checks agree
(`C₄ × C₄`: `max 0 0 = 0`; and `S₃ × C₂` gives `max 1 0 = 1`, with
`commutator (S₃ × C₂) = A₃ × 1` consisting of commutators).

**The reporter's counterexample.** `F₂ × S₃` with `F₂` free of rank 2: here `A_{F₂} = ∅` (taken
from the reporter; unbounded commutator width of free groups is standard, and I did not verify it
here since nothing depends on it), so `A_{F₂ × S₃} = ∅` by step 3 and both the left side and
`commutatorLength F₂` take the junk value `0`, while `commutatorLength S₃ = 1`. That is correct
mathematics about the junk value, but `F₂` is infinite and so outside the roadmap's carrier; by
step 2 no finite group has `A = ∅`. It does not contradict the statement about finite groups.

**The linked declaration (read as data).** The pinned Tau Ceti has no `commutatorLength`; I read
`TauCeti.commutatorLength_prod` in the diff of TauCeti pull request 55528
(`TauCeti/GroupTheory/Commutator/Length.lean`). Its statement is the README's equation under
hypotheses `∃ n, (commutator G : Set G) ⊆ commutatorSet G ^ n` and the same for `H`; the same file
has `exists_commutator_subset_pow`, which gives the bound from `[Finite (commutator G)]`. Its
proof is steps 3–4 above. For finite `G`, `H` both hypotheses are discharged and the README's
statement follows verbatim: the worker proved a generalisation of what the roadmap asks, not a
different statement.

**Conclusion.** The anchor is right as written under the roadmap's stated carrier and junk-value
conventions; the "missing" hypothesis (a uniform bound for each factor) is implied by the
finiteness the roadmap assumes throughout and restates in the first bullet of §4.1. This is the
same ground on which `packages/FiniteGroupInvariants/reports/REPORT-FiniteGroupInvariants~1.md`
rejected the report on the neighbouring bullet of §4.1.

Optional, not a defect: since two reports have now read §4.1 as unconditional, a later revision
could say "for finite `G` and `H`" in the bullets themselves, or record that they hold under a
uniform bound (in particular when the commutator subgroups are finite), matching the generality
now in Tau Ceti. That is a choice of wording and generality, not a correction.
