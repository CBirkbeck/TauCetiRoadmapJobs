# Review of DefectOfValuedFields (pull request #9181 at 078d2a2)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, it still elaborates, and the pull request's title and description agree with this head in everything they say of DefectOfValuedFields. One small correction and two format notes are carried, all on text this pull request did not write and all for a separate pull request; none blocks. D01 and D02 remain deferred, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — Untouched text: README supplier contracts, line 2002, name the former convex-subgroup module

In the entry for `TauCeti.ConvexSubgroup` under the Tau Ceti supplier contracts of `TauCetiRoadmap/DefectOfValuedFields/README.md` (line 2002), the file given is `TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`, which is not at the pin: the declaration is in `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean`, the module `Suggested.lean` imports on its line 4. A reader who follows the pointer finds a directory. A separate pull request should write the path with `/Basic.lean`; the declaration and the contract are unchanged.

## N01 — Untouched text: §5.6's Check could identify the assertions it refers to more explicitly

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1125–1128, "the second assertion of the second bullet" refers to §3.3 and "§5.6, Checks" to the computation just above. A separate pull request could make both pointers explicit.

## N02 — Untouched text: §1.5's Checks do not distinguish multiplication by the residual defect from omitting it

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 384–386, both residual defects are `1`. A separate pull request could add the composite valuation on `k₀((π))` over a henselian `k₀` with an immediate defect extension of degree `p`: then `d′ = 1`, `d̄ = p` and `d = p`.

## Previous findings

- C01 — not repaired: line 2002 still reads `TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`; untouched text, carried as C01.
- N01 — not repaired: §5.6, lines 1125–1128, is unchanged; carried as N01.
- N02 — not repaired: §1.5, lines 384–386, is unchanged; carried as N02.
- Earlier deferred points — not repaired: deferred (D01), (D02).

## Verified sound

| Statement | Instances tried | Claimed side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §2.7, first Check (cited by the description's "valuation-independent p-monomials") | `𝔽₂(t)`, t-adic; x = t and x = 1+t | t is a valuation p-basis; 1+t is a p-basis that is not | t: term values 2v(c₀), 2v(c₁)+1 differ mod 2, so v(sum)=min. 1+t: c₀=c₁=1 gives 1+(1+t)=t, value 1 > min(0,0)=0 | both hold | none |
| §2.7(b) bound, second Check | `𝔽_p(t,s)` ⊂ `𝔽_p((t))`, Γ=ℤ, κ=`𝔽_p` | largest m is log_p((Γ:pΓ)·[κ:κᵖ]) ≤ n | (Γ:pΓ)·[κ:κᵖ]=p·1, so m ≤ 1; [K:Kᵖ]=p², n=2; 1 < 2 | no valuation p-basis, as stated | none |
| §8.5 (the description's "interpretation … using transcendence defect") | `𝔽_p(t,s)/𝔽_p`; `𝔽_p(t)` t-adic; `𝔽_p(t)` trivial | no transcendence defect iff trdeg gr_v F = trdeg F | rr+trdeg κ: 1+0=1 < 2; 1+0=1=1; 0+1=1=1 | defect, none, none: both sides agree in each | none |
| C01: convex-subgroup file pointer | pinned Tau Ceti tree | `…/ConvexSubgroup.lean` | directory `ConvexSubgroup/` with `Basic.lean`, `Discrete.lean`, `Rank.lean`; no file of that name | pointer stale | separate pull request |

The rows for untouched statements stand as in the previous review, of `9dfa4a8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | LocalFieldsRamificationPartII §§5.1 and 5.7 | yes, at this head (README lines 1287, 1441) | yes: graded ring, principal symbols, equality of initial forms | §5.7 id shared with two other open pull requests (D01-type renumbering, stated in the description) |
| 2.7 | DerivedDeRhamCohomology §0.23 | yes, on main and at this head (line 296) | yes: p-bases through p-monomials | none |
| 2.7 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main (line 1461) | comparison only | none |
| 8.5 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations*, clause (c) | yes, §5.7(c) at the head of #9170 (`c21305b`), the declared dependency | yes: `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v` and the equality case | D01, D02 |

- Change since `9dfa4a8`: 0 lines in the folder; outside it, two lines of a leftover conflict marker deleted in `TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, a folder of this pull request with its own review; §0.23 there, which §2.7 cites, is untouched.
- Title and description read against the head, sentence by sentence for this folder: two new sections (§§2.7, 8.5) at the ends of Layers 2 and 8; `Suggested.lean` unchanged (0 Lean lines against the merge base); Dependencies of Layers 2 and 8, supplier contracts and downstream consumers extended; §8.5 attributed to clause (c) and its Checks kept; the id collisions (§8.5 here with #9170, LocalFieldsRamificationPartII §5.7 with #9170 and #8690) and the citations to renumber are listed as they are at the head; #9170's sections have the titles and layers the description gives (DefectOfValuedFields §8.5, LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.29 at its head); the pull request touches 10 files, all in the five declared folders and the fingerprint record. No sentence contradicted, no change left unstated.
- Library: `TauCeti.IsPBasis` opened in `TauCeti/FieldTheory/Frobenius/PBasis.lean`; `TauCeti/Algebra/Order/Group/ConvexSubgroup/Basic.lean` present, the path of C01 absent.
- Automatic checks, rerun: `depcheck: 160 roadmaps, 1127 edges, 0 problem(s)`; `sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD block)`. The worker's targeted build and supplier-gap check did not fail.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else.
- Fingerprints: 12 transitions of this folder, all recorded and read as editorial; each is a Dependencies sentence added for the new §2.7 or §8.5, with no statement changed. `core = true` stands.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (main, this head and #9170), LocalUniformization and AxKochenErshov as in the previous audit; the graded ring and its transcendence degree are owned by LocalFieldsRamificationPartII, valuation p-bases of function fields by #9170's section of Layer 8 (D01, D02); nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 new comparisons. Largest share remains K10a, 75 of 328 source-key mentions as previously counted; no layer changed, so the arrangement was not compared again.

Research link: the additions connect valuation independence (Blaszczok–Cubides Kovacsics–Kuhlmann, 2020) and Delon's inseparable-defect criterion (Kuhlmann, 2010, Theorem 3.5) to the Abhyankar equality used in local uniformization. This follows from the README's Summary, §§0.3, 2.5 and 8.1, and the opened sources BCK Proposition 3.1 and K10b §1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for §8.5(b)'s "only if" and count, carried by openai/math `OrthogonalPBasis.lean` (`OrthogonalPMonomials.isAbhyankar`, `IsAbhyankar.exists_orthogonal_pBasis`); §2.7(c) is K10a Theorem 3.5 (Illinois J. Math. 54, 2010) with BCK Proposition 3.1 (J. Algebra 555, 2020); field: mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- The numbering of the supplier additions after the rebases the shared folders need is not testable at this head; D01 and D02 record it.
- The `Scope:` and `Research link:` lines are carried from the previous report; the external formal development the first names was not reopened.
- The description's statement that #9143 takes the next free id in DerivedDeRhamCohomology was not checked: it concerns another folder.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged the README and `Suggested.lean` of SaturationAndQuantifierElimination, a roadmap this pull request carries as its own and whose changes have a review of their own.

## Source issues

- **Misprint** in KR23 at Lemma 2.1, proof of the forward implication, arXiv v5 p. 10: the source puts positive α/2 between the two cuts; it should be −α/2, as the preceding sentence explains; affects the proof.

## For the human reviewers

- none
