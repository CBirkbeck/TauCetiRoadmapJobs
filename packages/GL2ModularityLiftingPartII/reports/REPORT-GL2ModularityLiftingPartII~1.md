Triage (claude) of REPORT-GL2ModularityLiftingPartII~1 at 6bce0bb
Verdict: confirmed

## Evidence

What the roadmap asserts. The anchor occurs once, in `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md`, section "Exact supplier contracts", subsection "From Tau Ceti", second paragraph: "Use `HeckeRing.GL2.IsEigenformAwayFromLevel` in `TauCeti/NumberTheory/ModularForms/Eigenform.lean` for simultaneous classical Hecke eigen-equations away from N; this predicate alone does not require nonzeroness." The roadmap does not define the predicate. The clause is a description of a Tau Ceti declaration the roadmap imports; the predicate is named again only in the *Needs* lines of §§6.3, 6.4 and 7.1 and in the gap lists, always beside `HeckeRing.GL2.Newform`. `Suggested.lean` does not mention it. The file is unchanged between the commit the reporter read (`7d94085116c3`) and main, as far as this sentence goes.

Checked myself, at the pinned Tau Ceti (`f98bd9c3c208` in `lake-manifest.json`):

- `TauCeti/NumberTheory/ModularForms/Eigenform.lean` defines `IsEigenformAwayFromLevel k f` as `∃ a : ℕ+ → ℂ, ∀ n : ℕ+, Nat.Coprime n.val N → heckeTCuspNat k n.val f = a n • f`, with no nonzeroness clause.
- `heckeTCuspNat k n` is a `Module.End ℂ (CuspForm …)` (`TauCeti/NumberTheory/ModularForms/HeckeSlash/Operators.lean`), so it sends 0 to 0 and `a n • 0 = 0`: by hand, the zero cusp form satisfies the pinned predicate at every nonzero level and every weight, with every function `a`. So the roadmap's clause is a true description of the declaration at the pin, and the reporter's consequence (zero is an eigenform under that definition, with any eigenvalue system) is correct.
- `HeckeRing.GL2.Newform` (`TauCeti/NumberTheory/ModularForms/Newforms/Newform.lean`) carries `isNorm : (qExpansion 1 toCuspForm).coeff 1 = 1`, so every newform is nonzero; the roadmap's uses in §§6.3, 6.4 and 7.1 go through newforms and normalised forms, so no statement of the roadmap becomes false because of the zero form.

Checked myself, after the pin:

- The file `TauCeti/NumberTheory/ModularForms/Eigenform.lean` on Tau Ceti's default branch now reads `f ≠ 0 ∧ ∃ a : ℕ+ → ℂ, ∀ n : ℕ+, Nat.Coprime n.val N → heckeTCuspNat k n.val f = a n • f`. The diff of TauCetiProject/TauCeti#71350 makes exactly this change (definition, `isEigenformAwayFromLevel_def`, one `obtain` pattern in the consumer theorem, docstrings); GitHub reports the merge commit `6ea64fb36904` as strictly ahead of the pin.
- The roadmap pull request the reporter cites, TauCetiProject/TauCetiRoadmap#9241, is closed and unmerged; main still has the clause.

Taken from the reporter, not re-verified: that `IsEigenformAwayFromLevel k 0` was proved in a scratch file (the hand argument above replaces it), and the convention that an eigenform is an eigenvector and hence nonzero (standard; Mathlib's `Module.End.HasEigenvector` requires a nonzero vector).

What decides it. The report's kind is imprecise: the roadmap makes no definition, and its clause was accurate for the pinned library. But the clause is a statement about `HeckeRing.GL2.IsEigenformAwayFromLevel`, and the declaration of that name in Tau Ceti now requires `f ≠ 0`. The supplier contract therefore contradicts the supplier as merged and becomes false in the README at the next pin bump; it also tells a consumer of §§6.3, 6.4 and 7.1 to supply nonzeroness separately, which the corrected predicate already gives. The substance of the report (the roadmap's description of the predicate must change to the nonzero one) stands.

Nothing in the report, the two pull requests or their bodies asked for any action outside this job.

## Correction

One item changes: `TauCetiRoadmap/GL2ModularityLiftingPartII/README.md`, section "Exact supplier contracts", subsection "From Tau Ceti", the sentence on `HeckeRing.GL2.IsEigenformAwayFromLevel`. No layer statement, no *Needs* line and nothing in `Suggested.lean` changes.

The sentence should say: `HeckeRing.GL2.IsEigenformAwayFromLevel` in `TauCeti/NumberTheory/ModularForms/Eigenform.lean` is the predicate on a Γ₁(N) cusp form of nonzero level N and integer weight that the form is nonzero and is a simultaneous eigenvector of the Hecke operators T_n for all n coprime to N, for some system of eigenvalues; for a form with first q-coefficient 1 the eigenvalue at a prime not dividing N is its p-th q-coefficient. The clause "this predicate alone does not require nonzeroness" is replaced, not kept.

Because the roadmap's pin (`f98bd9c3c208`) predates the corrected definition (Tau Ceti `6ea64fb36904`), the new wording is true only once the pin includes that commit. Either make the change together with the pin bump, or, if it is made before, word it for both: the predicate requires a nonzero form from Tau Ceti `6ea64fb36904` on, while at the older pin the zero form satisfies it; in §§6.3, 6.4 and 7.1 it is applied only to forms with first q-coefficient 1 (as every `HeckeRing.GL2.Newform` is), which are nonzero under either definition.
