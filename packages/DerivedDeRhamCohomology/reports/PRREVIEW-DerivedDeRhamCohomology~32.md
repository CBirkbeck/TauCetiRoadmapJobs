# Review of DerivedDeRhamCohomology (pull request #9181 at 135ae01)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and the previous description correction is repaired. The 47 changed lines are generated progress and status text inherited from main; the README and Lean targets are unchanged since the previous review. One small correction concerns an inherited status formula and belongs in a separate pull request; there are no format notes or questions for human reviewers.

## C01 — Untouched text: STATUS.md line 20 needs the finiteness qualification in the degree formula

The p-basis entry in `TauCetiRoadmap/DerivedDeRhamCohomology/STATUS.md`, line 20, asserts “[k : kᵖ] = p^(dim Ω¹)” without the former finiteness qualification. For `k = F_p(t₁,t₂,…)`, the finitely supported p-monomials form a countably infinite basis over `kᵖ`, and the differentials have countably infinite dimension. Thus the left side is `ℵ₀`, whereas cardinal exponentiation on the right gives `p^ℵ₀ > ℵ₀`. README §0.23, lines 302–304, correctly restricts the formula to the finite case; the pinned `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential`, in `TauCeti/RingTheory/Kaehler/PBasis.lean`, lines 268–273, also assumes finite dimension. Restore “when either side is finite” in a separate change. This generated line is identical at the merge base and head, so this pull request's repair leaves it alone.

## Previous findings

- C01 (previous report; it had no findings) — repaired: the validation paragraph now explicitly includes the edits to existing lines of SaturationAndQuantifierElimination §§1.3 and 2.2 and its supplier contracts, alongside the supplier additions and fingerprint-change record.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.20, cited by the inherited Künneth update | `B=A[t]`, `C=A[u]`; degrees 0, 1, 2; `dt⊗u` | Both sides: `A[t,u]`, `A[t,u]²`, `A[t,u]`; both differentials give `−dt∧du`, also in characteristic 2. | agrees | none |
| §0.18, cited by the inherited André–Quillen update | identity; `A→A[t]`, coefficient module `N` | Identity: both sides zero. Polynomial line: `L=B dt[0]`; `D₀=N`, higher `D_n=0`, agreeing with `N⊗Ω¹`. | agrees | none |
| §0.24, cited by the inherited finiteness update | `S=F_p[t]`, prime `(t)` | Frobenius rank `p`; `Ω¹=S dt` has rank 1; residue `F_p` has Frobenius rank 1. | agrees | none |
| Degree formula in STATUS.md line 20 | `k=F_p(t₁,t₂,…)`; control `F_p(t)` | Infinite: degree `ℵ₀`, dimension `ℵ₀`, but `p^ℵ₀>ℵ₀`. Finite control: degree `p=p¹`. | false without finiteness | C01; separate change |

The rows for untouched roadmap statements stand as in the previous review, of `2a39658`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | DerivedDeRhamCohomology §0.23 | yes, main | yes: p-bases and differential bases | unchanged own section |
| 0.27 | DerivedDeRhamCohomology, p-bases of local rings and regularity over a perfect field | yes, #7897, README §0.27, lines 410–468 | yes: definition and clauses (a)–(c) | title and merge order remain declared |
| 0.27(b), (d), (f) | DerivedDeRhamCohomology, p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases | yes, #9170, README §0.27, lines 410–454 | yes: Jacobians, lifts and separating transcendence bases | clause (c) retains the perfect-base hypothesis |
| 2.20 | DerivedModuleAlgebra §0.2 | yes, main, README lines 719–747 | yes: derived tensor and K-flat filtered colimits | polynomial complexes use these inputs |

- Filed text: none found.
- Incremental scope: 47 generated lines, all inherited from main; 0 changed README or Lean lines since `2a39658`. Against the merge base: 143 README insertions, no deletion, one new section, no removed or retitled layer, no changed Lean declaration. No fingerprint classification is due for this folder; `core = true` is present.
- Sources: 0 seeded targets fall in a changed README passage; reopened Bhatt12 Proposition 2.7 and its proof, printed p.6, for the polynomial Künneth statement cited by the progress update.
- Pinned library: opened `TauCeti/RingTheory/Kaehler/PBasis.lean`, lines 107–112, 251–263 and 268–277: differential basis, finiteness equivalence and finite-dimensional degree formula.
- Cross-roadmap citations: the four rows above resolved; #9143's distinct §0.27 remains present. The description states the shared-folder order and that later mergers renumber additions and citations. No new ownership or dependency is introduced by this incremental change.
- Automatic checks: targeted build and supplier-gap check passed in the supplied run. The rerun dependency check says `depcheck: 179 roadmaps, 1067 edges, 0 problem(s)`; the rerun section check says `sections: 0 finding(s) against 7b4807105a16 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` succeeded with 8 `sorry` warnings only. No signature changed, so no new binder or one-tactic probe was due.
- Pull-request text and scope: previous C01 repaired; title and description accurately describe this folder's §0.27 addition and unchanged Lean file. The diff outside the five named folders and the named fingerprint record is empty.

Overlap check: read the scopes of CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII on main; cotangent complexes and K-flat models belong to DerivedModuleAlgebra, crystalline sites to CrystallineCohomology, prism constructions to PrismaticCohomology, and Nygaard/prismatic comparisons to Part II. Derived de Rham constructions remain here. No new object is added in this re-review; the open §0.27 additions in #7897, #9170 and #9143 have the stated order and distinct subjects.

Source independence: changed passages only. No PR-authored README or Lean passage changed since `2a39658`, and no source locator was added; the inherited degree-formula wording was compared with the pinned p-basis statements. No layer was added, removed or reordered, so the arrangement comparison stands from the previous review.

Research link: the roadmap's headline comparisons are the derived de Rham results of Bhatt (2012) and Bhatt–Morrow–Scholze (2019) in integral p-adic Hodge theory; the added §0.27 supplies p-bases of rings to ResolutionInPositiveCharacteristicPartII's graded affine route to resolution in positive characteristic. Rests on the README's Summary and references and on the consumer's Needs lines.

Scope: mainstream mathematics — derived de Rham cohomology rests on Bhatt–Morrow–Scholze (Publ. Math. IHÉS 129, 2019), Avramov (Ann. of Math. 150, 1999) and Illusie (Springer LNM 239, 1971). The added p-bases of rings are classical: Matsumura, Commutative Ring Theory (Cambridge UP, 2nd ed., 1989), §26, cited in §0.23. Venues are from the reference list and well-known; I did not reopen them.

## Filed text

Filed text: none found.

## Not verifiable

- Matsumura, *Commutative ring theory*, §26: the previous review had no legal copy; no new passage requires it this round.
- The inherited progress records describe library revision `f4d86a5`; completion claims at that revision were not certified against the different pinned revision `f98bd9c`. They are not this pull request's changes.

Automatic checks set aside as false positives: the rule restricting changes to the roadmap folders carried by the pull request flagged edits to existing text in SaturationAndQuantifierElimination; that roadmap is expressly part of this pull request, has its own review, and its existing-text edits are named in the description.

## Source issues

- none

## For the human reviewers

- none
