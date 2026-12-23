Triage (claude) of REPORT-FiniteGroupInvariants~1 at e7ef914
Verdict: rejected

## Evidence

**What the roadmap asserts.** The anchor is the second bullet of §4.1 (Layer 4) of
`TauCetiRoadmap/FiniteGroupInvariants/README.md`. Read in place, it is a statement about finite
groups, not about arbitrary groups:

- the Summary ends "Throughout, `G` is a finite group";
- Conventions, *Carrier*: "`G` is a finite group: `[Group G] [Finite G]` ... Every definition and
  theorem carries its finiteness binder in its own signature";
- Conventions, *Junk values*: invariants defined as `sInf` on `ℕ` are `0` on the empty set, and the
  theorems that use such an invariant carry the hypothesis that excludes the junk case;
- the first bullet of §4.1 itself, immediately before the anchor: "the `sInf` is attained for
  finite `G`".

So the three clauses the report names (`= 0` iff abelian; `≤ 1` iff every element of
`commutator G` is a commutator; the product formula) are asserted for finite `G` (and finite `H`),
with `[Finite G]` in each theorem's signature. The report reads them as "three clauses for an
arbitrary group"; that reading is not what the README says. §4.1 is unchanged between the
reporter's commit `674e109` and main `e7ef914` (the diff of `README.md` and `Suggested.lean`
between them touches no line about `commutatorLength`, the Carrier or the Junk-values convention).

**`Suggested.lean`.** `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` pins only the
definition `commutatorLength G := sInf {k | (commutator G : Set G) ⊆ commutatorSet G ^ k}` (for
`[Group G]`) and `commutatorLength_le_one_of_card_lt`, which carries `[Finite G]`. None of the
three reported clauses is pinned there, so there is no pinned statement without the finiteness
binder. A definition that makes sense for every group, with the junk value `0`, is the convention
the README announces; it is not an assertion that the clauses hold for every group.

**The clauses for finite `G`, checked by hand.** Write `S = commutatorSet G`,
`A = {k | commutator G ⊆ S^k}`. Since `1 ∈ S`, `S^k ⊆ S^(k+1)`, so `A` is upward closed. `S` is
closed under inverses and generates `commutator G`, so every element of `commutator G` lies in
some `S^k`; for finite `G` the maximum of these finitely many exponents is in `A`, so `A ≠ ∅` and
`sInf A ∈ A`.

- `sInf A = 0` iff `0 ∈ A` (as `A ≠ ∅`) iff `commutator G ⊆ S^0 = {1}` iff `G` is abelian.
- `sInf A ≤ 1` iff `1 ∈ A` (nonempty, upward closed) iff `commutator G ⊆ S`.
- Product: `⁅(g,h),(g',h')⁆ = (⁅g,g'⁆, ⁅h,h'⁆)`, so `commutatorSet (G × H) = S_G × S_H`, its
  `k`-th power is `S_G^k × S_H^k`, and `commutator (G × H) = commutator G × commutator H`. Hence
  `k ∈ A_{G×H}` iff `k ∈ A_G` and `k ∈ A_H`; both sets are nonempty and upward closed, so the
  least element of the intersection is the maximum of the two least elements.

All three hold as written for finite groups. The README's Checks (`C₂` length `0`, `S₃` and `Q₈`
length `1`, `C₄ × C₄` length `0`) agree.

**The reporter's counterexample.** It is a nonabelian group with no uniform bound (the free group
of rank 2). Such a group is infinite, so it is outside the carrier of the roadmap; by the
argument above no finite group has `A = ∅`. The counterexample is correct mathematics about the
junk value of the definition (if `A = ∅` then `sInf A = 0` while the group is nonabelian), but it
does not contradict a statement about finite groups. The unbounded commutator width of the free
group is taken from the reporter; nothing here depends on it.

**The linked declarations (read as data).** `TauCeti/GroupTheory/Commutator/Length.lean` at the
merge commit `2cc2970` of TauCeti pull request 55528 (newer than the pin; the pinned Tau Ceti has
no `commutatorLength`). I read the statements: `commutatorLength_eq_zero_iff`,
`commutatorLength_le_one_iff` and `commutatorLength_prod` take the hypothesis
`∃ n, (commutator G : Set G) ⊆ commutatorSet G ^ n`; `exists_commutator_subset_pow` supplies it
from `[Finite (commutator G)]`; `commutatorLength_eq_one_iff` and `MulEquiv.commutatorLength_eq`
need no hypothesis. These are generalisations of the README's finite-group clauses: with
`[Finite G]` the hypothesis is discharged by `exists_commutator_subset_pow`, and the README's
statements follow verbatim. The worker proved more than the roadmap asks, not something different
from it.

**Conclusion.** The anchor is right as written under the roadmap's stated carrier and junk-value
conventions; the missing hypothesis the report names (a uniform bound) is implied by the
finiteness the roadmap assumes throughout and states again in the first bullet of §4.1.

Optional, not a defect: a later revision of §4.1 could record that the clauses hold under the
weaker hypothesis of a uniform bound (in particular when `commutator G` is finite), matching the
generality now in Tau Ceti. That is a choice of generality, not a correction.
