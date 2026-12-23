Triage (claude) of REPORT-FiniteGroupInvariants~2 at 03ac9fa
Verdict: rejected

## Evidence

**What the roadmap asserts.** The anchor is the third bullet of §4.1 (Layer 4) of
`TauCetiRoadmap/FiniteGroupInvariants/README.md` (lines 671–674 on main; the text of §4.1 is the
same as at `674e109`). The report's premise is that §4.1 states its clauses "for an arbitrary
group". It does not. I read the following in the README:

- the Summary ends "Throughout, `G` is a finite group" (line 8);
- the Conventions bullet **Carrier** says "`G` is a finite group: `[Group G] [Finite G]`" and
  "Every definition and theorem carries its finiteness binder in its own signature" (lines 73–74);
- where the roadmap leaves finite groups it says so in the heading and the text (§7.3
  "Finite-index subgroups of an arbitrary group", for a group `Γ`); §4.1 has no such departure;
- the first bullet of §4.1 itself records that the `sInf` is attained for finite `G`, which is
  the fact the next three bullets rest on.

So the anchor asserts: for a finite group `G`, `commutatorLength G ≤ 1` iff every element of
`commutator G` is a commutator. The same reading applies to the `= 0` clause and to the product
formula (both factors finite).

**The statement so read is true.** Checked by hand. Put
`S = {k | commutator G ⊆ commutatorSet G ^ k}`. Since `1 ∈ commutatorSet G`, the powers increase,
so `S` is upward closed. `commutatorSet G` is closed under inverses and generates `commutator G`,
so every element of `commutator G` lies in some power; for finite `G` the maximum of finitely many
such exponents lies in `S`, so `S` is nonempty and `sInf S ∈ S`. Then `sInf S ≤ 1` gives `1 ∈ S`
by upward closure, i.e. `commutator G ⊆ commutatorSet G`; the converse is `Nat.sInf_le`. The same
argument with `0` gives the `= 0` clause (`commutatorSet G ^ 0 = {1}`), and for finite `G`, `H`
membership of `k` in `S` for `G × H` is membership for both factors, which gives the maximum.

**`Suggested.lean`.** `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` pins only the
definition `commutatorLength` (line 275, under `variable (G : Type u) [Group G]`) and
`commutatorLength_le_one_of_card_lt`, which carries `[Finite G]`. None of the three clauses the
report discusses is pinned there, so there is no pinned statement without a finiteness hypothesis.
A definition that needs no finiteness to be written down is not a claim about infinite groups.

**What I take from the reporter, and what is correct in it.** I read the diff of
TauCetiProject/TauCeti pull request 55528 (`TauCeti/GroupTheory/Commutator/Length.lean`) as data.
Its definition is the roadmap's. `TauCeti.commutatorLength_le_one_iff`,
`TauCeti.commutatorLength_eq_zero_iff` and `TauCeti.commutatorLength_prod` take the hypothesis
`∃ n, (commutator G : Set G) ⊆ commutatorSet G ^ n`, and `TauCeti.exists_commutator_subset_pow`
supplies it from `[Finite (commutator G)]`. That hypothesis is weaker than the roadmap's
`[Finite G]`, so these declarations prove the roadmap's clauses and more; they are a
generalisation, not a correction. The reporter's observation about the definition is accurate as
mathematics: for a group with no uniform bound the natural-number `sInf` of the empty set is `0`,
so the clauses fail outside the roadmap's stated scope (I did not verify the unbounded commutator
width of the free group of rank 2 beyond recognising it as the standard fact; the verdict does not
depend on it). That is a remark about infinite groups, which the roadmap excludes throughout.

**Not required, for the person closing the issue.** The bullets of §4.1 rely on the global
convention rather than repeating "for finite `G`" in each line, while the definition in
`Suggested.lean` is stated for every group. If the roadmap is next revised for another reason, a
half-line in §4.1 noting that the definition returns `0` when no bound exists, and that the
clauses hold under a uniform bound (in particular when `commutator G` is finite), would match
what Tau Ceti now proves. This is an optional clarification, not an error in the roadmap.
