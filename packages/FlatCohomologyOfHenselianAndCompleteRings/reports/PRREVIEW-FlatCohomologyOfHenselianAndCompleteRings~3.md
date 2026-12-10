# Review of FlatCohomologyOfHenselianAndCompleteRings (pull request #2272 at 769a74a)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 18 lines changed since 78fa45e: the six small corrections of the previous review are all repaired, each repair agrees with the source or the pinned library at the place it names, and none introduces a new problem. The title and description agree with this head. Two format notes are carried, neither blocking; nothing is left for a human to decide.

## N01 — The supplier tables cite library declarations by file and line number

Carried; unchanged, and the two rows added under "From Tau Ceti" follow the same form (`TauCeti/RingTheory/Henselian/RootCriterion.lean:148`, `TauCeti/RingTheory/Henselian/Ideal.lean:41`). Line numbers drift with the next commit of the library; the declaration's name and file are enough.

## N02 — Two Tau Ceti supplier rows name declarations nothing in the roadmap uses

Carried; unchanged. `TauCeti.AffineGroupSchemeCat.algebraPointsFunctorIsoCoordinatePointsFunctor` and `TauCeti.smoothAffineGroupSchemeProperty_inverseImage` (lines 403–404) occur in no layer, *Needs:* line or supplier contract. Drop them, or say which target consumes them.

## Questions for the author

- Carried: the README states twenty supplier contracts of the form "What X must provide" (on SchemeAndStackFoundations, PrismaticCohomologyPartIII §6.0 and DerivedModuleAlgebra). I found no plan that carries these slugs, so I could not see how the three supplier roadmaps are told of them; is an announcement to the suppliers intended?

## Previous findings

The previous review, of 78fa45e, had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: the description now opens "This new roadmap builds … on top of SchemeAndStackFoundations, PrismaticCohomologyPartIII §6.0 and PurityForFlatCohomology"; no "Part II" remains.
- C02 — repaired: the two laws of §2.0 (lines 202–203) name `TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add` and `Ideal.henselianRing_of_le`; both are in the *Needs:* line, the Layer 2 Dependencies and the "From Tau Ceti" table.
- C03 — repaired: the route of 1.4 (line 97) reads "whose dimension bound holds when π₀ is p-henselian, for instance killed by a power of p (PurityForFlatCohomology §3.4)".
- C04 — repaired: the route of 1.6 (line 125) now treats the classically complete clause through the j-truncations of the r-truncated quotients; the *Needs:* line adds gap:cohomology-deformation and gap:flat-group-cotangent-amplitude.
- C05 — repaired: the route of 2.6 (line 292) reads "to compare the cohomology of U with supports in Z=U∩V(I), locally on U".
- C06 — repaired: `TauCetiRoadmap/PurityForFlatCohomology/README.md` (line 244) now says "the comparison its Conventions use for schemes with an ample invertible sheaf"; `TauCetiRoadmap/PerfectoidQuotientsPartII/README.md` (line 1652) describes the consumer by §§5.6–5.7, Q7.1–Q7.3 and Q9.6.
- N01 — not repaired: carried as N01 above.
- N02 — not repaired: carried as N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 2.0, pair (A,I) henselian ⇔ I henselian nonunital subring, as the Tau Ceti criterion (SP 09XI) | I=0; 3ℤ_(3)⊂ℤ_(3); I=ℤ⊂ℤ; x∈I with 1+x a unit | a=1 root, both true; I≤Jac but T(T−1)−3 has disc 13, both false; 2 not a unit ⇔ ℤ⊄Jac(ℤ)=0; y=−x(1+x)⁻¹∈I | README law = pinned theorem (n≥1, deg p≤n, a−1∈I) |
| 2.0, ideals of a henselian nonunital ring, as `Ideal.henselianRing_of_le` | J=p²ℤ_p⊂pℤ_p; J=0 | hypothesis J≤I with `[HenselianRing R I]`; conclusion `HenselianRing R J`; J=0 always henselian | covers the ideal case, as the README says |
| 1.4 route, dimension bound (CS24 proof of L5.6.5, p.74; CS24 line 3096) | π₀=ℤ/p²; π₀=𝔽_p | p≠0 in ℤ/p² so not characteristic p, but p nilpotent ⇒ p-henselian; PurityForFlatCohomology §3.4 gives Hⁱ=0, i≥3, for p-henselian π₀ | new wording covers every n |
| 1.6 route, classically complete clause (CS24 Ex 5.6.7, p.76; CS24 lines 3175–3180) | ℤ_p, a=p, μ_p; r generators | Koszul homology in degrees 0..r ⇒ r-truncated; ℤ_p/ᴸpⁿ=ℤ/pⁿ discrete, lim¹ μ_p(ℤ/pⁿ)=0; (aⁿ)⊃I^{rn}, Iⁿ⊃(aⁿ) cofinal | agrees with source; gaps on *Needs:* exist (lines 447, 463) |
| 2.6 route, supports (CS24 proof of Cor 5.6.13, p.77; CS24 lines 3249–3253) | R=ℤ_(p)^h, I=(p): U=D(p); U=Spec R | Z=U∩V(p)=∅, RΓ_Z=0 both sides; Z=V(p) while the complement of U is ∅ | new wording is the source's Z |
| 2.2, 2.3 Lean headlines | elaboration at this head | two `sorry` warnings (lines 102, 130), nothing else; six signatures unchanged | as before |

Every other statement stands as in the previous review, of 78fa45e; the diff changes no statement, no Check and no line of `Suggested.lean`.

- Source locators read at the text: 3 (CS24 proof of Lemma 5.6.5, Example 5.6.7, proof of Corollary 5.6.13), each against the changed route.
- Library declarations opened at the pin: 2. `TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add` (`TauCeti/RingTheory/Henselian/RootCriterion.lean`, namespace `TauCeti`) and `Ideal.henselianRing_of_le` (`TauCeti/RingTheory/Henselian/Ideal.lean`, root namespace `Ideal`, as the table says).
- Cross-roadmap citations resolved: PurityForFlatCohomology §3.4 (p-henselian π₀, Hⁱ=0 for i≥3) and §7.10 at this head; PerfectoidQuotientsPartII Q7.1–Q7.3 and Q9.6 as cited from here (lines 333, 359, 453); the ten supplier roadmaps are all on main.
- Dependency check: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning.
- Changes outside the folder: only the READMEs of the pull request's two other roadmap folders (12 and 9 changed lines); both rename or redescribe the consumer and change no layer or target.
- Title and description against this head: new roadmap, three files, 41 headings and 6 declarations added, none removed; the description's account of the two sibling READMEs matches their diffs sentence by sentence; the suppliers it names are those of the README; `TauCeti.Algebra.WeilRestriction` is in the supplier table as the summary says.

Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent, PrismaticCohomologyPartIII; nothing shared (as in the previous review: animated flat cohomology, p-adic continuity and principal excision are PrismaticCohomologyPartIII §6.0's, supports, nil-invariance, finite-ideal excision and fpqc hyperdescent PurityForFlatCohomology Layer 3's, arc hyperdescent ArcTopologyAndDescent's, all imported here; the change adds no object).

Source independence: changed passages only: 3 passages compared with 1 source (CS24), none shared beyond what the mathematics forces (longest run 6 words and a formula, "by its j-truncation for j=r−1,…,0", in the 1.6 route); largest share CS24, as in the previous review; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headlines are the continuity formula, henselian invariance, algebraization and adic descent with supports of Česnavičius–Scholze 2024 (§§5.6–5.7); the μ_n case of henselian invariance is an unpublished result of Gabber (CS24 p.76); algebraization rests on Bouthier–Česnavičius's Cauchy-net criterion, built for torsors on loop groups. Rests on the README summary and CS24 pp.76–77.

## Not verifiable

- None among the changed passages.

## Source issues

- none

## For the human reviewers

- none
