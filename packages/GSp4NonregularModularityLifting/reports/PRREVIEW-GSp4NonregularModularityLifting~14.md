# Review of GSp4NonregularModularityLifting (pull request #4856 at 8a7eb93)

**Verdict:** needs changes

**Summary.** An incremental re-review of 36 changed lines since `1fc8d0f`: four contracts on SmoothRepresentationsOfLocalGroups are now stated in this roadmap (§§2.2, 6.2, 10.6, 11.3). Three of the four are sound against their sources and suppliers; in §6.2 the new no-newforms route takes a GSp₄ local comparison from AutomorphicGaloisRepresentationsPartII AG2.5, which states it only for `GL_n` (one finding, repaired by citing AG2.6's GSp₄ construction). Three small corrections, none blocking, and no format note; one question on the description. Two earlier points stay deferred to AutomorphicGaloisRepresentationsPartII, and BCGP25's publication status is still for the human reviewers.

## R01 (P2) — §6.2 cites AutomorphicGaloisRepresentationsPartII AG2.5 for a comparison that layer states only for `GL_n`; the GSp₄ statement it uses is in AG2.6

The new route of §6.2 (line 818) says that "Assumption 7.1, through the semisimplified local comparison of AutomorphicGaloisRepresentationsPartII AG2.5, makes the four reductions distinct", and the *Needs:* line of §6.2 (line 828) and the Layer 6 dependencies (line 872) list AG2.5 alone. An implementer who opens AG2.5 finds no statement about a representation of GSp₄(ℚ_x): the step that ties the Frobenius eigenvalues of the parameter of π_x to the residual roots of Assumption 7.1 has no provider where it is cited, and the premise the true provider carries is lost.

AG2.5.2 of that roadmap is stated "for `E` totally real or CM and regular algebraic cuspidal `π` on `GL_n(A_E)`", and no unit of Layer AG2.5 (AG2.5.1–AG2.5.19) mentions GSp₄. The statement used here, local–global compatibility at every prime for the Galois representation of a regular-weight Siegel eigenform with absolutely irreducible `r_f` (CG20 Proposition 6.8(5), p.839), is the target `gsp4Construction` of AG2.6.42, "GSp₄ construction and normalization": it proves Proposition 6.8(1)–(2),(5), with the Iwahori comparisons, from the `GL₄` comparison of AG2.5 through the transfer, and it assumes the symplectic classification contract of EndoscopicTransferAndUnitaryTraceComparison §§11.0g–11.0h. This README's own §3.5 and its contract paragraph for that supplier already cite AG2.6 for Proposition 6.8.

The smallest change: in the route sentence of §6.2, on its *Needs:* line and in the Layer 6 dependencies, cite AutomorphicGaloisRepresentationsPartII AG2.6 (the GSp₄ construction, CG20 Proposition 6.8(5)) for the comparison at x, beside or in place of AG2.5, and say that the classification premise of that target is retained.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — Untouched text: the 12 remaining "What … must provide" paragraphs of Exact supplier contracts are inherited from `main` and still declared

Sections of this README rest on them: §11.3 still cites "SmoothRepresentationsOfLocalGroups SR.4.5 (the paramodular newvector contract)" and the monodromy clause of §2.9 the pure-monodromy uniqueness contract, neither of which SR.4.5 states at this head. In a separate change each would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited; or, as this round did for four of them, stated here when it is special to this roadmap.

## C02 — §11.3 uses the Jacquet module of a principal series, which its *Needs:* line does not list

The route at r (line 1399) uses that the semisimplified Jacquet module of a principal series is the sum of the Weyl conjugates of its character (BCGP21 Proposition 2.4.4). In SmoothRepresentationsOfLocalGroups that is the unit "Jacquet modules of principal series" of SR.2.2; the *Needs:* line (line 1410) lists SR.2.3 only, which gives the passage from Iwahori invariants to the Jacquet module. "SmoothRepresentationsOfLocalGroups SR.2.2–SR.2.3" would cover both. The Layer 11 dependencies (line 1476) name no section of that roadmap at all, though §11.3 cites two.

## C03 — §10.6 does not say what R is in the block comparison

The new sentence of §10.6 (line 1300) speaks of "the smooth GSp₄(ℚ_q)-module over R" and then reduces "to residue-field coefficients by Nakayama". BCGP25 Lemma 7.4.12 takes R complete Noetherian local over O with residue field k, which is what the Nakayama step and the residual roots in k need; elsewhere in Layer 11 the letter R is the regularity bound. Adding "for a complete Noetherian local O-algebra R with residue field k" fixes the generality.

## Questions for the author

- Does the description say that this pull request adds §2.9, "Ordinary local–global compatibility at p", to this roadmap (the one heading the folder gains against `main`, added with the AbelianSurfacesModularity repairs)? The sentences on this roadmap that I could read ("three contracts become citations … Its §§2.2, 6.2, 10.6 and 11.3 state four on SmoothRepresentationsOfLocalGroups; 12 stay declared") do not, but the description was available to me only up to the paragraph on ReductiveGroupsPartIII, so a later paragraph or table may. If none does, one sentence naming §2.9 and its consumer would complete it.

## Previous findings

- C01 (16 inherited contracts) — partly repaired: four are now this roadmap's own statements (§§2.2, 6.2, 10.6, 11.3); 12 "What … must provide" paragraphs remain (19 at the merge base); carried as C01 above (not blocking).
- The previous report had no finding (R-numbered); D01 and D02 are accounted for under Deferred findings.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.2 route: Steinberg Frobenius eigenvalues x^((w±3)/2), x^((w±1)/2), w=j+k−3; Ux,1 acts by the last | (2,2), (3,3), (4,2); δ_B on diag(x,x,1,1) | (2,2): w=1, values x², x, 1, x⁻¹; last = x^((j+k−6)/2) = x⁻¹. (3,3) and (4,2): exponent 0. Paired products x^w both ways. δ_B^(1/2)=x^(−3/2), times x^(w/2) gives x^((w−3)/2) | agrees with CG20 proof of Theorem 5.9 (CG20 line 1308–1311), the statement and the three Checks | none |
| §6.2: Klingen invariants, x≡1 mod p, four distinct reductions ⇒ irreducible unramified principal series | Ratios of σχ₁χ₂, σχ₁, σχ₂, σ; x=11, p=5; control x=7, p=5 | Ratios are χ₁, χ₂, χ₁χ₂, χ₁/χ₂: exactly the four of BCGP21 Prop. 2.4.6(1). Reducible ⇒ a ratio 11^(±1)≡1 mod 5, contradiction. x=7: ratio 7≡2, no contradiction, so x≡1 is needed | true as stated; the local comparison it invokes is miscited | R01 |
| §10.6: [GSp₄(ℤ_q)]=Σ_w w inverts pr_w, no division by 8 | Formal: x=Σx_w, w₁x_w₂=x_(w₁w₂). Toy: W=C₂ on k², char 2 | Σ_w′ w′x_w = Σ x_(w′w) = x; pr_w(Σ w′y)=y. Toy: pr(a,a)=(a,0), (1+s)(a,0)=(a,a) in characteristic 2 | agrees with BCGP25 Lemma 7.4.12 (BCGP25 line 7905–7946); hypotheses q≡1, distinct roots, projectivity all present | C03 (R unqualified) |
| §11.3 at p: R-regular ordinary ⇒ irreducible principal series, eigenspaces lines | Valuations 2−(k+l)/2, −(k−l)/2, 1+(k−l)/2, (k+l)/2−1 at (6,4) and (4,2) | (6,4): −3, −1, 2, 4, distinct, no ratio p, 8 distinct Weyl conjugates. (4,2): −1, −1, 2, 2, coincide: dimension 2, as Prop. 2.4.24(2) says | agrees with BCGP21 Props 2.4.24, 2.4.26 and BCGP25 Lemma 7.5.8 (line 8119–8126) | none |
| §11.3 at r: Jacquet module semisimplifies to Weyl conjugates; regular ⇒ line | 8 conjugates distinct; subquotient of a multiplicity-free sum | each character occurs at most once in π_U, so each simultaneous eigenspace on π^Iw has dimension ≤1; nonzero by the support hypothesis | agrees with BCGP21 Props 2.4.3–2.4.4 | C02 (Needs) |
| Description: "§§2.2, 6.2, 10.6 and 11.3 state four …; 12 stay declared" | Count at merge base and head | 19 and 12 paragraphs; 19−3−4=12 | true | none |
| Description: "changes 51 README files and fifteen Lean files"; title "187" | Files against the merge base; 140+47 | 51 `README.md`, 15 `.lean`, nothing else; 187 | true (the two summands not recounted) | none |

The rows for the untouched statements stand as in the previous review, of `1fc8d0f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | SmoothRepresentationsOfLocalGroups SR.3.4 | yes, unit "The Steinberg representation" | yes: normalised Jacquet module `r_B(St_G) ≅ δ_B^{1/2}` | also listed in the Layer 2 dependencies and the contract paragraph |
| §6.2 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes, "Iwahori invariants and the Jacquet module" | yes | SR.2.1–SR.2.3 on the Needs line |
| §6.2 | AutomorphicGaloisRepresentationsPartII AG2.5 | yes, layer exists | no: AG2.5.2 is for `GL_n` over totally real or CM fields; the GSp₄ comparison is AG2.6.42 | R01 |
| §10.6 | DeformationAndDerivedPatchingAlgebra §5.9 | yes | yes: coset trace onto invariants and arbitrary coefficient change for finite projective group modules | cites BCGP25 Lemma 7.4.11 itself |
| §10.6 | SmoothRepresentationsOfLocalGroups SR.4.1–SR.4.5 | yes | yes: Satake, and SR.4.5's identification of the Iwahori algebra at q=1 with the affine semidirect group algebra | unchanged citation |
| §11.3 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes for Iwahori invariants; the Weyl-conjugate Jacquet module is SR.2.2 | C02 |
| contract paragraph | SmoothRepresentationsOfLocalGroups, scope | yes | yes: its Scope and ownership says the Iwahori and Klingen computations for GSp₄ "belong to their own roadmaps" | supports "leaves to their consumers" |

- Source locators checked against the text this round: 7 (CG20 Theorem 5.9 and proof, p.832; CG20 Assumption 7.1 and Theorem 7.3, pp.846–848; CG20 Proposition 6.8, pp.838–839; BCGP21 Propositions 2.4.3–2.4.4 and 2.4.6, pp.20–21; BCGP21 Propositions 2.4.24 and 2.4.26, pp.26–27; BCGP25 Lemmas 7.4.11–7.4.12, pp.172–173; BCGP25 Lemma 7.5.8, pp.176–177). The seeded sample falls in no changed passage.
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved this round: the seven rows above, in the three supplier READMEs at this head. A tool lead that "IntegralHeckeAndGaloisDeterminants Layers 3" is missing is a misreading of "Layers 3a–3b", as before.
- Duplication by object: BCGP21 Propositions 2.4.24 and 2.4.26 are also used inside the proof route of PadicFamiliesPartII §5.9, as a step and not as a target; no other roadmap in the tree states the Steinberg eigenvalue, Klingen no-newforms, the Lemma 7.4.12 block comparison or the refinement lines.
- Record: 12 layers at the merge base, 12 at the head, none retitled; no heading removed, one added against `main` (§2.9, not this round); no Lean declaration added, removed or restated.
- Automatic checks: the worker's run passed every check at this head (12 supplier contracts inherited from `main`, C01). My own run without the list of the pull request's folders reports only the other roadmap folders of this pull request, which are its own. `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 43 roadmaps, 168 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Overlap check: read SmoothRepresentationsOfLocalGroups (scope and consumers), PadicFamiliesPartII (§5.9), AutomorphicGaloisRepresentationsPartII (AG2.5, AG2.6.42); the scopes of OrdinaryAutomorphicFormsAndModularityLiftingPartII, AbelianSurfacesModularity, GL2ModularityLiftingPartII and AlgebraicModularFormsAndSerreWeightsPartII as read by the earlier reviews; nothing shared: the four statements moved here are ones SmoothRepresentationsOfLocalGroups places outside itself. No id this README cites is dropped by an open pull request; the ids two pull requests both add are in other folders and this README cites none of them; the other open pull request that changes this folder merges cleanly with this one.
- Source independence: changed passages only; 4 passages compared with 3 sources (CG20, BCGP21, BCGP25), none shared beyond formulas and lists of hypotheses; largest share CG20, as in the earlier reviews; contents not compared again, since no layer is added, removed or reordered.
- Research link: §2.9 is the local–global compatibility at p for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remarks 1.8.15 and 1.8.20) use for modularity of abelian surfaces; the headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). Rests on the README Summary and BCGP25 §1.8.
- Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012) and BCGP (2021), read as author and arXiv versions, journals not verified; BCGP25 an arXiv preprint beside them. No cited author is the pull request's author.

## Not verifiable

- The journals of P12 and BCGP21: the copies read are an author's 2009 version and arXiv v3, which name no journal; the README's References give only the years.
- The description past the paragraph on ReductiveGroupsPartIII: not available to this review (see the question above).

## Source issues

- none

## For the human reviewers

- **Scope/licence.** §2.9 rests on BCGP25, as do the Layer 10–11 headlines; the README's References cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
