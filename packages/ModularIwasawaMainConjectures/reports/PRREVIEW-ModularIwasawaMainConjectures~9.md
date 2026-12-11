# Review of ModularIwasawaMainConjectures (pull request #5337 at 1f9774c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `45dc7df`. The change re-points two ownership sentences (the Kato bullet of Scope and ownership and the first paragraph of the KatoEulerSystems contract) from PadicFamilies §§4.0.1–4.0.3 to KatoEulerSystems §§0.0, 3a.3–3a.4 and 4.0; I read those sections at this head, compared their hypotheses with Kato Theorems 12.5 and 17.4, and checked every untouched passage that cites PadicFamilies §4.0. Both new sentences are true and there is no finding. Accepted with four small corrections, none blocking: two for sentences and citations the change leaves pointing at the old owner, two on untouched text; one fact is left for the human reviewers.

## C01 — Three sentences beside the changed ones still give the old owner and the old order

The change makes KatoEulerSystems §§0.0, 3a.3–3a.4 and 4.0 the owner of the geometric classes, the reciprocity law and the single-form bounds, but the paragraph directly under the changed one still ends "The geometric class and reciprocity constructions remain owned by PadicFamilies §4.0" (line 1966), so the contract subsection names two owners two lines apart. At this head PadicFamilies §§4.0.1–4.0.2 construct nothing: each says "Use KatoEulerSystems §0.0" or "§§3a.3–3a.4" and has a *Needs:* line citing it.

Two more sentences are out of date for the same reason. The next paragraph says the ordinary divisibility is "rational in PadicFamilies §4.0.3" (line 1968); the rational ordinary bound is now the second paragraph of KatoEulerSystems §4.0. The opening of Scope and ownership gives "The supply order is PadicFamilies and the other arithmetic foundations → KatoEulerSystems" (line 1909); at this head PadicFamilies §§4.0.1–4.0.3 need KatoEulerSystems, and KatoEulerSystems names PadicFamilies only as a consumer, so the arrow is reversed. Smallest repair: in line 1966 write "remain owned by KatoEulerSystems §§0.0 and 3a.3–3a.4" (or drop the sentence, since the paragraph above now says it); in line 1968 "rational in KatoEulerSystems §4.0"; in line 1909 take PadicFamilies out of the head of the chain. The bullet's label "PadicFamilies and the Kato extension contract" (line 1917) now heads a bullet that no longer mentions PadicFamilies; "KatoEulerSystems and the Kato extension contract" would match it.

## C02 — Seven layer citations still reach the single-form results through PadicFamilies §4.0.1–4.0.3, which now only forward

A reader who follows these citations lands on a section that states none of what is used and is sent on to KatoEulerSystems; an implementer reading the *Needs:* lines is told to wait for PadicFamilies Layer 4 when the statement lives in KatoEulerSystems Layer 0, 3a or 4. The places: §0.3, proof note and *Needs:* (lines 145, 153: torsion of the ordinary Selmer dual, cited to §4.0.3; now KatoEulerSystems §4.0, second paragraph); §0.10 (line 449: "using PadicFamilies §4.0.2 for the geometric construction"; now KatoEulerSystems §§3a.3–3a.4); Layer 0 Dependencies (line 580: §§4.0.1–4.0.3; now KatoEulerSystems §§0.0, 3a.3–3a.4, 4.0); §1.3, text and *Needs:* (lines 720, 728: rational divisibility, §4.0.3; now KatoEulerSystems §4.0); §4.1 *Needs:* (line 1598: geometric reciprocity, §4.0.2; now KatoEulerSystems §§3a.3–3a.4).

Nothing is unsupported: the three PadicFamilies sections keep their ids and name the new owner, and the owner states each result with the hypotheses these passages use (p ∤ N and a_p a unit for the torsion statement and the rational ordinary bound). The repair is the substitution above in each of the seven places, so that the layers agree with the two sentences this change corrected.

## C03 — Untouched text: KatoEulerSystems and AutomorphicCongruences are still called "proposed"

Scope and ownership (line 1909) says every interface of these two roadmaps is "not an interface asserted to be present on main", and the word "proposed" stands in the overview (line 15), the contract headings (line 1962 and the AutomorphicCongruences heading) and in the bullet this change edits (line 1917, "The proposed KatoEulerSystems contract requires"). Both roadmaps are on main. Dropping "proposed" and the publication clause is the repair; it belongs in a separate pull request, apart from line 1917, which this one already rewrites.

## C04 — Untouched text: nine supplier contracts are still written as "must provide" gaps

The README carries, from main, nine contracts that ask a supplier for a statement instead of citing one: modular-zeta-extensions and central-critical-specialization (KatoEulerSystems), signed-regulators (PadicHodgeRegulators), tate-twisted-components and central-critical-equality (AutomorphicCongruences), manin-period-comparison (GrossZagierAndArithmeticHeights), approximant-period-units and general-exceptional-zero-families (PadicFamilies), global-flat-duality (ArithmeticGaloisDuality). The change adds none; the two it quotes in line 1917 were already in that sentence. For each, the repair is to state the result in the supplier as a new section at the end of the layer named in the contract and cite it, or to state it here if it is special to this roadmap. Not part of this pull request.

## Previous findings

The previous review of this folder read another pull request and left no finding. Its one small correction (the word "proposed", C03 above) is not repaired; it lies in untouched text, except for the clause in line 1917.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Scope bullet (line 1917): KatoEulerSystems §§0.0, 3a.3–3a.4, 4.0 "owns geometric modular zeta classes, explicit reciprocity and the rational bounds" | The four sections at this head | §0.0: theta units, Beilinson symbols, Chern-moment classes, norm factors; §3a.3: two-index law, Euler operators of degree 0, 1, 2; §3a.4: labelled and eigenform formula; §4.0: rational height-one bound | Each named object is stated in a cited section | None |
| Same bullet: "The integral bounds in §4.0 retain the full integral SL₂(ℤ_p)-image hypothesis" | Kato Theorem 12.5(4); p=2; CM form | Kato: p≠2 and (12.5.2), image of G_{ℚ(ζ_{p^∞})} ⊇ SL₂(ℤ_p). §4.0: "p odd and … contains SL₂(ℤ_p)". p=2: excluded both sides. CM: image abelian-by-finite, integral clause empty, rational clause kept | Agree | None |
| Contract paragraph (line 1964): classes, "moment and norm relations", reciprocity, "rational cohomological and ordinary bounds" | Weight 2, r=1, ℓ∤N and ℓ∣N | §0.0 norm factor 1 − A_ℓ/ℓ + B_ℓ/ℓ (ℓ∤N), 1 − A_ℓ/ℓ (ℓ∣N); cohomological bound in §4.0 first paragraph, ordinary Selmer bound in its second | Supplied as written | None |
| Same paragraph: free rank-one coinvariant witness does not give the integral assertions of §4.0 | σ=[[1,1],[0,1]] in GL₂(ℤ_p) | coker(σ−1)=ℤ_p, rank one, yet the group generated by σ is ≅ ℤ_p, not ⊇ SL₂(ℤ_p) | The two hypotheses differ; sentence true | None |
| Same paragraph: "local degree-two correction at exceptional characters" | Kato Theorem 12.5(3), (12.5.1) | Kato: H²_loc term nonzero only for k=2, not potentially good, exceptional character. §4.0: "weight-two potentially multiplicative exceptional character … retained" | Agree | None |
| §0.3(2) (affected; cites PadicFamilies §4.0.3): X is Λ-torsion if p∤N, ordinary | Kato Theorem 17.4(1); 11a1 at p=7 | Kato: good ordinary at λ ⇒ X(T) torsion. KatoEulerSystems §4.0: p∤N, a_p unit ⇒ torsion. 11a1: a₇=−2, 7∤11: in range | Statement supported; citation indirect (C02) | C02 |
| §0.2 Check (seeded sample, affected): "torsion is the theorem of Kato (17.4(1))" | Kato Theorem 17.4(1) | Kato line 6071–6073: torsion of X(T) is assertion (1) of 17.4 | Locator right | None |
| Line 1966, last sentence (affected): constructions "remain owned by PadicFamilies §4.0" | PadicFamilies §§4.0.1–4.0.2 at this head | Both sections: "Use KatoEulerSystems §0.0 / §§3a.3–3a.4"; no construction | Out of date | C01 |
| Line 1909 (affected): supply order PadicFamilies → KatoEulerSystems | *Needs:* lines of PadicFamilies §§4.0.1–4.0.3; KatoEulerSystems consumer list | PadicFamilies needs KatoEulerSystems §§0.0, 3a.3–3a.4, 4.0; KatoEulerSystems cites PadicFamilies only as consumer | Reversed at this head | C01 |
| Headline `ellipticImage_of_residual_surjective` (file unchanged) | u=[[1,1],[0,1]], u=1 over ℤ₅ | cokernel of u−1: ℤ₅ (rank one); of 0: ℤ₅² | Unchanged, consistent | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, Kato bullet (changed) | KatoEulerSystems §0.0 | yes, at this head | yes: classes, moments, norm relations | added by this pull request |
| Scope and ownership, Kato bullet (changed) | KatoEulerSystems §§3a.3–3a.4 | yes, at this head | yes: two-index law and eigenform formula | added by this pull request |
| Scope and ownership, Kato bullet (changed) | KatoEulerSystems §4.0 | yes, at this head | yes: rational bounds; integral under odd p and SL₂(ℤ_p) image | added by this pull request |
| Contract paragraph (changed) | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.0 | yes | yes, as above; exceptional local H² term in §4.0 | — |
| §0.3 (affected) | PadicFamilies §4.0.3 | yes | forwards to KatoEulerSystems §4.0, which states it | C02 |
| §0.10 (affected) | PadicFamilies §4.0.2 | yes | forwards to KatoEulerSystems §§3a.3–3a.4 | C02 |
| Layer 0 Dependencies (affected) | PadicFamilies §§4.0.1–4.0.3 | yes | forward to KatoEulerSystems §§0.0, 3a.3–3a.4, 4.0 | C02 |
| §1.3 (affected) | PadicFamilies §4.0.3 | yes | forwards to KatoEulerSystems §4.0 | C02 |
| §4.1 (affected) | PadicFamilies §4.0.2 | yes | forwards to KatoEulerSystems §§3a.3–3a.4 | C02 |
| Passages citing KatoEulerSystems §§2.2, 4.2, 4.3, 4.6, 5.1–5.4, 6.2–6.6, 7.2–7.9 (untouched) | those sections | yes | unchanged in statement: the pull request alters only their own citations of PadicFamilies §4.0 | not affected |

- Source locators checked against the text: Kato Theorem 12.5(3),(4) with (12.5.1), (12.5.2) (Kato line 4077–4095, printed p. 222) and Theorem 17.4(1) (Kato line 6071–6073). Of the fifteen seeded targets only §0.2 touches affected text; its Kato locator is right.
- Cross-roadmap citations resolved: KatoEulerSystems §§0.0, 3a.3, 3a.4, 4.0 and PadicFamilies §§4.0.1–4.0.3 at this head; the KatoEulerSystems sections this roadmap cites elsewhere change only in their own citations.
- Record: 0 headings removed or added; 7 layers at the merge base, all kept with their titles; no Lean declaration changed.
- Dependency check: `depcheck: 28 roadmaps, 142 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all pass; nine inherited supplier gaps (C04). No file changes outside the pull request's five roadmap folders.
- Elaboration of `TauCetiRoadmap/ModularIwasawaMainConjectures/Suggested.lean`: three `declaration uses sorry` warnings (lines 53, 68, 87), nothing else. The four elaborated signatures were compared with README §§1.2, 3.6, 3.7; none lost a section binder; the file is unchanged.
- Pull request text: "Update the ownership note in `ModularIwasawaMainConjectures`" agrees with the head (two sentences re-pointed, no heading, layer or declaration changed); "The sections in `PadicFamilies` keep their IDs and point to the new owner" agrees with PadicFamilies §§4.0.1–4.0.3 at this head.

Overlap check: read KatoEulerSystems and PadicFamilies (at this head), AutomorphicCongruences and ModularIwasawaMainConjecturesPartII (main); nothing shared: KatoEulerSystems owns the geometric classes, reciprocity and single-form bounds that this roadmap only consumes, PadicFamilies keeps the family Euler-system bound, AutomorphicCongruences the reverse bounds, Part II the CM forms.

Source independence: changed passages only; 2 changed passages compared with 2 texts (Kato Theorems 12.5 and 17.4, KatoEulerSystems §4.0), none shared beyond the forced hypothesis "image contains SL₂(ℤ_p)"; largest share FW, 32 of 181 linked locators (count of an earlier full review, locators unchanged); arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 transport the cyclotomic main conjectures of Skinner–Urban (2014), Fouquet–Wan (2022) and Burungale–Castella–Skinner (2025) for modular forms and elliptic curves, with Kato's (2004) Euler-system divisibility as the other inclusion; Schneider's leading-term theorem (1985) and p-adic BSD consequences build on them. Rests on the README overview and Kato §§12, 17.

## Not verifiable

- Nothing in the change. BSDGP, Kobayashi, Silverman and GS stay settled as uncertified, Serre and Jones as waived; no source was requested.

## Source issues

- none

## For the human reviewers

- The merge order lists PadicFamilies before KatoEulerSystems; at this head PadicFamilies §§4.0.1–4.0.3 take their single-form inputs from KatoEulerSystems, reversing that supply. The dependency check reports no problem for either roadmap.
- Not tested: source independence was checked on the changed passages only; the wording and arrangement comparisons of the earlier full reviews were not repeated.
