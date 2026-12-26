# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** The two repairs are sound: punctured-disc exactness now has the perfect-residue-field range used in §5.1, and the finite-image argument cites its supplier. No finding remains. There are two small corrections and one format note, none blocking; nothing additional is left for the human reviewers to decide.

## C01 — Untouched text: the README's exact supplier contracts retain twelve inherited gaps

In `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/README.md`, the contracts beginning at line 1611 still request relative crystalline constants, flattening descent, formal DVR point detection, punctured-disc patching, cutting tensors, parahoric purity, component reduction, ordinary-Levi fixers, scheme local-model representatives, Hodge immersions, perfect-residue period-torsor comparison and rational absolute-Hodge comparison. All twelve requests occur at the merge base; this change introduces none.

In a separate pull request, state each missing result in its supplier at the end of the appropriate layer and cite it, or state it here if special to this roadmap. This carries the previous review's C03 without asking this repair to alter untouched text.

## C02 — The pull request's description omits the broader residue-field range of §4.1

The description says only that “the route of §5.1 is rewritten in three steps”. The head also changes §4.1's statement, in README line 966, to every perfect k. Append: “Section 4.1 now states punctured-disc exactness for every perfect residue field; §5.1 cites PadicHodgeTheory §3.5 for the finite-inertia criterion.”

## N01 — Untouched text: README source locators still refer to extraction line numbers

There are 197 such locators, for example “KZ25 line 1183” in §2.0, and the References preamble at line 1673 explains them. In a separate correction, omit these extraction locators and that explanation; retain the accompanying theorem, section and printed-page locators.

## Previous findings

The previous review, of `ff00df2`, had no R finding. Its other remarks:

- C01 — repaired: §4.1 now explicitly says “this holds for every perfect k”, matching the range needed in §5.1.
- C02 — repaired: §5.1 cites PadicHodgeTheory §3.5 both at the finite-image argument and on its *Needs:* line.
- C03 — not repaired: the twelve inherited supplier requests remain in the exact supplier contracts; carried as C01 above.
- N01 — not repaired: the extraction locators and their References explanation remain; carried as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.1: perfect-residue exactness | k=𝔽₃ and k=𝔽₃(t)ᵖᵉʳᶠ; split sequence ℤ₃→ℤ₃²→ℤ₃ | After the functor: x↦(x,0), (x,y)↦y; kernel=𝔖×0=image, cokernel=0 for both k | agrees | residue restriction removed |
| §4.1: puncture matters | 𝔖=W(k)[[u]], maps a↦(−ua,pa), (x,y)↦px+uy | Composite=0; middle homology=0; final cokernel=k on Spec𝔖 and 0 on U, where p or u is invertible | no whole-ring exactness inferred | none |
| §5.1: finite crystalline component action | p=3, k algebraically closed; finite quotient C₂ | Γ_K/I_K=G_k=1; unramified component image={1}; the permutation matrix of the nonidentity element cannot occur | cited criterion gives factorization through G° | supplier citation added |
| §5.1: residue hypothesis retained | k=𝔽₃; unramified quadratic character | Inertia image={1}, Frobenius image=−1; over algebraically closed residue the unramified quotient and character become trivial | finite image alone does not imply triviality over finite k | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 | yes, README line 6344 | yes: fully faithful tensor functor over the perfect-residue Kummer frame | exactness on U is proved here |
| §4.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.25 | yes, line 6763 | yes: integral crystal comparisons for perfect k | dual Tate convention retained |
| §4.1 | SchemeAndStackFoundations §1.15 | yes, line 3563 | yes: geometric torsors | smooth affine groups satisfy its hypotheses |
| §4.1 | SchemeAndStackFoundations §2.3 | yes, line 4861 | yes: torsor classes and their functoriality | no changed hypothesis |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16 | yes, line 6344 | yes: crystalline-lattice tensor functor | same perfect-residue frame |
| §5.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.25 | yes, line 6763 | yes: φ-pullback integral crystal comparison | source and target agree |
| §5.1 | PadicHodgeTheory §3.5 | yes, line 659; criterion line 663 | yes: finite-inertia crystalline representations are unramified | also present on main, with perfect-residue convention |
| §5.1 | ReductiveGroupsPartII §RG2.3.3 | yes, line 3820 | yes: connected parahoric models | purity remains the inherited contract |
| §5.1 | ReductiveGroupsPartII §RG2.3.5 | yes, line 4334 | yes: integral stabilizer models | cutting tensors are assumed in §5.1 |
| §5.1 | ReductiveGroupsPartII §RG2.3.7 | yes, line 4871 | yes: H¹(𝔽_q,H)=1 for smooth connected H | finite-residue case |
| §5.1 | SchemeAndStackFoundations §0.6 | yes, line 461; Hartogs line 496 | yes: depth-two extension of sections | (p,u) is a regular sequence |
| §5.1 | SchemeAndStackFoundations §1.15 | yes, line 3563 | yes: pushforward of torsors and triviality by a section | applies to G°→G |
| §5.1 | SchemeAndStackFoundations §2.3 | yes, line 4861 | yes: nonabelian H¹ and change of group | compatible torsor convention |
| §5.1 | VectorBundlesAndIsocrystals §6.7 | yes, line 2033, “Integral group torsors and Frobenius” subsection | yes: scheme torsors versus exact integral tensor functors | applied to smooth connected G° |

- Changed passages: §4.1 and §5.1; 6 changed lines since `ff00df2`. No layer, id, source or Lean declaration added or removed; the residue-field clarification is the preceding review's requested repair.
- Source checks: seeded target §4.1 against KP18 Theorem 3.3.2 and proof, printed p.178 (lines 2359–2384); the support argument and flat Frobenius need perfectness, not algebraic closedness. Also read KP18 Lemma 3.3.5, p.179; Kisin17 §1.1.1 and Theorem 1.1.4, pp.6–7; Anschuetz22 Proposition 10.3, p.33. The other seeded targets are unchanged.
- Supplier checks: 14 citation rows above, resolved against main or the supplier folders in this pull request; §4.3's use of §4.1 retains its narrower hypotheses. No new ownership or dependency edge reverses supply.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check; no check set aside. Twelve inherited gaps, zero new gaps. Core metadata is `core = true`.
- Dependency check: `depcheck: 152 roadmaps, 794 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII/Suggested.lean` exited 0 without warnings. Zero named declarations: signature and one-tactic probes have no targets; the unchanged docstring records the missing headline carriers.
- Outside-folder scope: all 107 changed files belong to the folders assigned their own reviews or the declared fingerprint-change record; no additional file. The PR text needs C02; no heading or declaration removal is concealed.
- Filed text: none found.

Overlap check: read the scope of ShimuraVarietiesPartII and GeometricSatakeAndFusionPartII on main and the relevant PadicHodgeTheory contract on main and at this head. Integral tensor frames and adapted deformations belong here; Shimura model applications belong to ShimuraVarietiesPartII; scheme local models to GeometricSatakeAndFusionPartII; the finite-inertia criterion to PadicHodgeTheory. The repairs change none of these boundaries. The description states the rebase order for shared work with #5447; #6810 merges cleanly. No cited id is reported dropped; additions with colliding ids concern other folders' reviews.

Source independence: changed passages only; 2 passages compared with KP18 and the PadicHodgeTheory supplier statement, with Kisin17's perfect-residue setup checked. No copied expression or reused material added. KPZ26 has the largest share, 59 of 191 source-key/comma citation occurrences; no layer added, removed or reordered, so the previous arrangement check stands.

Research link: Layers 2–6 are the local tensor-display deformation theory (very-good embeddings, versal adapted deformations, ordinary lifts) behind the integral models of abelian-type Shimura varieties of Kisin–Pappas–Zhou (KPZ26, 2026) and the independence of ℓ of Kisin–Zhou (KZ25, 2025); rests on the README's summary and references and on KP18 §3.3 and KZ25 §3.3 as read here.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Kisin–Pappas–Zhou, Forum of Mathematics, Pi 14 (2026), Kisin–Pappas, Publ. Math. IHÉS 128 (2018), Lau, Algebra & Number Theory 8 (2014), each read from the article's own first page; Kisin, J. Amer. Math. Soc. 30 (2017), from the README only. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made at this head; the record's classifications were not assessed.
- The earlier limitation on Kisin17's journal venue remains: the author's version read does not print the JAMS venue.

## Source issues

- none

## For the human reviewers

- none
