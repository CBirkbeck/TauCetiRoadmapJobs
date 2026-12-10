# Review of PadicHodgeTheory (pull request #4856 at 0eb9d1b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `cc01c42`. I checked the new §§8.4–8.5, the seven added list lines and the new reference against Kisin–Madapusi Pera–Shin at its locators, against every supplier the sections cite, and against their consumers ShimuraVarietiesPartII and ReductiveGroupsPartIII. Three findings block. First, §§8.4–8.5 work over arbitrary perfect residue fields but call on §8.3's comparisons, which this roadmap states only for finite `K/ℚ_p` (R01). Second, §8.5's route rests on Faltings's comparison on semistable log models, which no roadmap states and which this roadmap's own Scope assigns to CohomologyComparisons (R02). Third, the Dieudonné crystal is credited to FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2, which takes it from another roadmap (R03). There are also two small corrections, one format note and one question for the author; nothing is left for a human beyond the final approval.

## R01 (P2) — §§8.4–8.5 use §8.3's comparisons over fields with arbitrary perfect residue field, but this roadmap states them only for finite `K/ℚ_p`

ShimuraVarietiesPartII applies §8.4 at lifts over finite extensions of `Q̆_p`. An implementer working there finds the de Rham and crystalline comparisons that §8.4 names stated only for `K` finite over `ℚ_p`.

The two sections and what they call on:

- §8.4 (line 1369) takes "a complete discretely valued field of characteristic zero with perfect residue field". It uses "the de Rham comparison … of §8.3" and, for good reduction, "the crystalline comparison of §8.3".
- §8.5 (line 1380) takes `K′` finite over `W(k)[1/p]` for any perfect `k`, and takes `D_cris(ξ*s)` from §8.3.

The range of §8.3:

- §8.3 rests on §8.1, which opens "Let `K/ℚ_p` be finite" (line 1302), and on the Conventions' default (line 19).
- Its abelian de Rham theorem is NeronModelsAndSemistableAbelianVarieties §5.3's `AbelianVariety.deRham`, which that section states for finite `K/ℚ_p`.
- CohomologyComparisons says the same in §3.4, under "Agreement with the finite-base maps" (its line 588), and in its Scope. PadicHodgeTheory §8.1 owns these maps for finite `K/ℚ_p`. CohomologyComparisons extends them to arbitrary perfect residue fields.

Where the source and the consumers work:

- Kisin–Madapusi Pera–Shin state (1.3.4.2) (p. 16) and Proposition 1.3.7 for points over finite extensions of `W(F̄_p)[1/p]`.
- ShimuraVarietiesPartII applies §8.4 to a lift over "a finite totally ramified extension of Q̆_p" (its line 187, *Needs:* at line 193).
- ShimuraVarietiesPartII applies §8.5 on a geometric special fibre (its §0.6).

The smallest repair is one of two.

(a) Limit the sections to the range of §8.3. State §8.4 for finite `K/ℚ_p` and §8.5 for finite `k`. Put the general-residue forms in CohomologyComparisons, which owns the general-base comparison in its §3.4. It is on `main` and comes before both consumers in the merge order.

(b) Keep the generality and cite providers that work at it:

- for the de Rham map, §7.2 with `X=A` (Layer 7 allows any complete discretely valued base with perfect residue field), with §8.1's algebraic/analytic agreement;
- for `D_cris` of `A[p^∞]` over `O_K` with any perfect `k`, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19;
- in §8.4 itself, a sentence asking for what §8.3 gives only for finite `K`: R07.4.19's `B_dR`-extension agrees with §7.2's map on `H¹` of an abelian scheme, with the tensor and Tate-line compatibilities of §8.2 at the same generality.

## R02 (P2) — §8.5's route rests on Faltings's comparison on semistable log models, which no cited section states and which the Scope assigns to CohomologyComparisons

Without that comparison there is no route from the étale section `s` to a Frobenius-invariant section of `E^⊗`, and the new section contradicts the roadmap's own Scope.

The route (line 1380) follows Kisin–Madapusi Pera–Shin, Lemma A.4 and the proof of Proposition A.6 (p. 38–39). Its inputs:

- the log Dieudonné crystal of the semi-abelian scheme over `S`;
- Faltings's association of `L` with that crystal's log `F`-isocrystal on proper semistable models, which turns a Galois-invariant `s` into a Frobenius-invariant parallel section;
- proper descent for convergent isocrystals;
- uniqueness from the values at the points `ξ`.

What the *Needs:* line provides and what is missing:

- The *Needs:* line (1382) cites CrystallineCohomology Layer CR.5 and §CR.7.1. These give log crystals, log crystalline cohomology and Frobenius coefficients on semistable models. They give no comparison with étale local systems.
- I searched every README on `main` and at the open heads. None states Faltings's association, and none constructs a log Dieudonné crystal.
- The Scope (line 1519, untouched) says "Full coefficient/family crystalline comparison, log period sheaves on semistable models … are downstream CohomologyComparisons work."
- Proper descent is PadicDifferentialEquationsAndRigidCohomology §RD.5.73, which the *Needs:* line does not name: it cites Layer RD.3 only.

Smallest repair: state §8.5 in CohomologyComparisons, which is on `main` and earlier than ShimuraVarietiesPartII.

- Put it at the end of CohomologyComparisons' Layer 6 (relative comparisons).
- Before it, add a unit for Faltings's comparison of log `F`-isocrystals with étale local systems on proper semistable schemes over `O_K`, including the log Dieudonné crystal of a semi-abelian scheme.
- Point ShimuraVarietiesPartII §0.6 there.

Keeping §8.5 here would need the same Faltings unit here, against the Scope sentence above. Wherever §8.5 goes, add §RD.5.73 and the uniqueness input to its *Needs:* line; Kisin–Madapusi Pera–Shin take that input from Ogus 1984, Theorem 4.1.

## R03 (P2) — The Dieudonné crystal of `A[p^∞]` is credited to FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2, which does not construct it

Three added lines make this claim:

- the *Needs:* line of §8.5 (line 1382);
- the Layer 8 Dependencies (line 1397);
- the contract line "§R07.2 supplies the Dieudonné crystal of the `p`-divisible group of an abelian scheme" (line 1549).

An implementer who looks there for the crystal over `U`, a normal and possibly singular base, does not find it. Layer R07.2 does Dieudonné theory over perfect fields, with extensions to smooth bases, `f`-semiperfect rings and perfect valuation rings. Its introduction (that README, line 2682) says those extensions use the crystalline Dieudonné crystal of AbelianSchemesAndArithmeticModuli §A4.CR.7.2. That section constructs `D(G)` for a `p`-divisible group over any base on which `p` is locally nilpotent, with `F`, `V` and base change.

Smallest repair:

- Cite AbelianSchemesAndArithmeticModuli §A4.CR.7.2, already a supplier of this roadmap, for the crystal.
- Cite PadicDifferentialEquationsAndRigidCohomology §RD.3.35 (Dwork's construction) for its convergent `F`-isocrystal.
- Name §R07.2 in these lines only for what it supplies.

## C01 — The polarization case of §8.5's first Check lies outside the statement

§8.5 is stated for "a global section `s` of the tensor algebra `L^⊗` (with duals)", with no Tate twists. The Check (line 1386) applies it to the pairing `L⊗L→ℚ_p(−1)`, which is a section of `L^∨⊗L^∨(−1)`. The value the Check gives is right: the Tate object `O(−1)` of PadicDifferentialEquationsAndRigidCohomology §RD.3.34 has Frobenius `p`, as `H²_cris` of an elliptic curve does. Kisin–Madapusi Pera–Shin's proof of Proposition A.6 already allows twists. Either allow Tate twists in the statement (`L^⊗` and `E^⊗` with duals and Tate twists), or restate the Check on an untwisted tensor.

## C02 — Another open pull request adds a different §8.4 to this README

Pull request #4811 adds its own §8.4, a relative crystalline comparison that MordellLawrenceVenkateshPartII cites. Whichever pull request merges second renumbers its addition and its citations. The description does not mention the collision. One sentence saying which of the two yields would settle it.

## N01 — In §8.4's second Check (line 1376), "with values in `H²_dR` of the Tate line" names no object. "With values in the de Rham realization of the Tate line of §8.2" says what is meant.

## Questions for the author

- Which text states §8.4 in its full generality: every abelian variety over every complete discretely valued `K` of characteristic zero with perfect residue field, and every absolute Hodge tensor?
  - Kisin–Madapusi Pera–Shin, (1.3.4.2), p. 16, state it only for points of a Hodge-type Shimura variety over finite extensions of `W(F̄_p)[1/p]`, with the tensors defining the group. They attribute it to Blasius 1994.
  - I could not open Blasius: AMS, *Motives*, Proc. Sympos. Pure Math. 55, refused with HTTP 403, and no other legal copy was reachable.
  - When the residue field is not algebraic over `F_p`, a reduction to their setting is not evident. If the general form is deduced, the section would say how.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.4, de Rham correspondence | endomorphism `f` | `t=f∈H¹⊗H¹∨`; comparison commutes with pullback: `f*_et⊗1↦f*_dR⊗1` | holds | none |
| §8.4, polarization Check | `c₁(L)`, `L^n=j*O(1)` | `c₁(L)=n⁻¹j*h`; `h` restricts to `P¹`'s class; rescaling `ℚ_p(1)` by `c` sends `t_p` to `c·t_dR` | holds; discriminates | N01 |
| §8.4, invariant tensors | `t_p∈V^{G_K}`; Weil pairing | `B_dR^{G_K}=K` ⇒ `t_dR∈H_dR(A/K)^⊗`; jumps `0,1` on `H¹`, `H²` jump 1, twist −1 ⇒ 0: in `Fil⁰` | holds | none |
| §8.4, generality | `K` finite over `Q̆_p` | §8.1: `K/ℚ_p` finite; CohomologyComparisons §3.4 agrees; §7.2 and §R07.4.19 cover any perfect `k` | cites §8.3 outside its range | R01 |
| §8.4, source | (1.3.4.2), p.16 | source: Shimura points over `L′/W(F̄_p)[1/p]`, defining tensors; README: every `A`, `K`, tensor | broader than locator | question |
| §8.5, identity Check | `s=id_L` | `s₀=id_E`; at each `ξ`, identity of `D(A_ξ,k′[p^∞])[1/p]` | holds | none |
| §8.5, polarization Check | `L⊗L→ℚ_p(−1)` | section of `L∨⊗L∨(−1)`, outside `L^⊗`; `O(−1)` has `Φ=p`; elliptic `det φ=p` on `H¹_cris` | value right, outside statement | C01 |
| §8.5, point Check | `S=U=Spec W` | `E=D(A_k[p^∞])[1/p]`; `ξ=id`, `K′=K₀`; `s₀=D_cris(s)`; infinite `k` ⇒ `K₀` not finite over `ℚ_p` | holds via §R07.4.19, not §8.3 | R01 |
| §8.5, degenerate cases | `S=Spec W[1/p]`; `p=2` | `U_k=∅`, `Isoc(∅)=0`, no `ξ`, `s₀=0` unique; §RD.3.35 needs `e≤p−1`: `e=1≤1` | holds | none |
| §8.5, route | Lemma A.4, Prop. A.6, Cor. A.7 | Faltings association: no provider in any README; descent §RD.5.73 not cited; alterations SchemeAndStackFoundations §4.20 | unowned input | R02 |
| §8.5, crystal | §R07.2 against §A4.CR.7.2 | R07.2 introduction: uses §A4.CR.7.2's crystal; §A4.CR.7.2: `D(G)` over any `p`-nilpotent base | wrong owner | R03 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged; one `sorry` warning; binders as at `main` | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.4 | ShimuraVarieties §7.0i | yes, on main | yes: absolute Hodge tensors with finite-adelic étale and de Rham realizations; descent of `t_dR` to `K̄` follows from transport by `Aut(ℂ/K̄)` | — |
| §8.4 | own §§8.2–8.3 | yes | only for finite `K/ℚ_p` | R01 |
| §8.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3 | yes, on main | yes: §§RD.3.33–RD.3.35; proper descent is §RD.5.73, not cited | R02 |
| §8.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2 | yes, on main | no: the crystal is AbelianSchemesAndArithmeticModuli §A4.CR.7.2's | R03 |
| §8.5 | CrystallineCohomology Layer CR.5, §CR.7.1 | yes, on main | log crystals and Frobenius coefficients yes; comparison with étale local systems no | R02 |
| §8.5 | SchemeAndStackFoundations Layer 4 | yes, on main | yes: §4.20, semistable alterations over a trait | — |
| §8.5 | own §§8.1, 8.3 | yes | only for finite `K/ℚ_p` | R01 |
| Layer 8 Dependencies (new line) | the suppliers above | yes | as for §§8.4–8.5 | R02, R03 |
| Downstream consumers (grown line) | ShimuraVarietiesPartII §§0.5–0.6; ReductiveGroupsPartIII §5.11 | yes, at this head | yes: their *Needs:* lines cite §8.4, §8.5 and §§8.3–8.4 | — |
| From PadicDifferentialEquationsAndRigidCohomology (grown) | Layer RD.3 | yes | yes | — |
| From FiniteFlatGroupsAndIntegralPadicHodgeTheory (grown) | §R07.2 | yes | no | R03 |
| From SchemeAndStackFoundations (grown) | Layer 4 | yes | yes | — |
| From ShimuraVarieties and CrystallineCohomology (new) | §7.0i; Layer CR.5, §CR.7.1 | yes | yes, as worded | — |

- Source locators checked against the text (Kisin–Madapusi Pera–Shin, author PDF, 41 pages): (1.3.4.2), p. 16; Proposition 1.3.7, pp. 17–18; §A.2, p. 37; Lemma A.4 and Proposition A.6, p. 38; Corollary A.7, p. 39. All five are at their pages. §8.5's hypotheses match §§A.1–A.2, A.5 and A.7, with the field of A.2 taken to be `K₀`.
- Cross-roadmap citations resolved, on `main` unless noted:
  - ShimuraVarieties §7.0i;
  - PadicDifferentialEquationsAndRigidCohomology §§RD.3.33–RD.3.35 and RD.5.73;
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.2 and §R07.4.19;
  - AbelianSchemesAndArithmeticModuli §A4.CR.7.2;
  - CrystallineCohomology Layer CR.5 and §CR.7.1;
  - SchemeAndStackFoundations §4.20;
  - CohomologyComparisons §3.4 and its Scope;
  - NeronModelsAndSemistableAbelianVarieties §5.3;
  - HodgeTateAndCanonicalSubgroups §1.3;
  - AutomorphicBundles §1.2;
  - at this head, ShimuraVarietiesPartII §§0.5–0.6, its §1 theorem at line 187 and its contract, and ReductiveGroupsPartIII §5.11.
- Record:
  - 10 layers at the merge base and at the head; none is removed or retitled.
  - The four changed old lines only grow at their ends.
  - Ids 8.4 and 8.5 are the next free ones. The base README's "§§8.4–8.5" (line 185) follows a source title, so it is not a bare citation.
- Automatic checks and dependencies:
  - All automatic checks passed. The note on the bare `import Mathlib` is not a remark.
  - Dependency check: `depcheck: 30 roadmaps, 163 edges, 0 problem(s)`.
  - Every supplier of the new sections is on `main` and earlier in the merge order: CrystallineCohomology 26, FiniteFlatGroupsAndIntegralPadicHodgeTheory 73, ShimuraVarieties 114 and PadicDifferentialEquationsAndRigidCohomology 130, all before 133. SchemeAndStackFoundations is on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`. The change touches no Lean file, and the new sections carry no signature. The module docstring's Layer 8 sentence covers them as not statable at the pins.
- Previous review: it read another pull request's §§4.6 and 8.4 (the Hodge–Tate cocharacter and the relative crystalline comparison). This head contains neither, so none of its R01–R02, C01–C03 or N01 applies. Its point about the Scope sentence at line 1519 recurs in R02. The seeded sample (§§0.2, 0.3, 0.4, 1.2, 1.3, 2.5, 2.6, 3.2, 3.6, 4.4, 5.3, 6.4, 7.1, 7.5, 9.1) lies in untouched text the change does not affect, and was not re-checked.
- Downstream use:
  - ShimuraVarietiesPartII §0.5, 2 clauses: the étale/de Rham tensor match at each lift over a finite extension of `Q̆_p` → §8.4 (R01); the Dieudonné module of the special fibre → AbelianSchemesAndArithmeticModuli §A4.CR.7.2.
  - Its §0.6, 3 clauses: global Frobenius-invariant tensors on the geometric special fibre → §8.5 (R01, R02); the convergent `F`-isocrystal of `A[p^∞]` → §A4.CR.7.2 with §RD.3.35 (R03); the tensor functor → MotivesAndAlgebraicCycles Layer 6.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology and CohomologyComparisons, and for the new objects HodgeTateAndCanonicalSubgroups and AutomorphicBundles.
  - The general-residue crystalline comparison is owned by CohomologyComparisons §3.4 for proper smooth formal schemes and by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 for `p`-divisible groups (R01).
  - HodgeTateAndCanonicalSubgroups §1.3, later in the order, states the Shimura-family form for finite `K` and can cite §8.4. AutomorphicBundles §1.2 states the complex absolute-Hodge transport only.
  - Nothing else states Kisin–Madapusi Pera–Shin's Corollary A.7. PhiGammaModulesAndIwasawaCohomology shares nothing with the new sections.

Source independence: changed passages only; 7 passages compared with 1 source (Kisin–Madapusi Pera–Shin): §8.4's statement and its two Checks, §8.5's statement, its route and its Checks, and the reference entry. The longest shared run is 11 words, the forced definition of `E` as the convergent `F`-isocrystal on `U` attached to `A[p^∞]` (KMPS line 1732–1733); otherwise only standard names, at most 6 words ("proper descent for convergent isocrystals", "a unique morphism of convergent F-isocrystals"). The largest share of the README's locators is BC (Brinon–Conrad), 34 abbreviated locators. Arrangement not compared: no layer is added, removed or reordered.

Research link: §8.4 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties. §8.5 is their Corollary A.7, the input to their `F`-isocrystals with `G`-structure (Proposition 1.3.12) and to non-emptiness of Newton strata. This rests on the README's sources and on the text read here.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): the AMS page refused access (HTTP 403) and no legal copy was reachable; this is behind the question for the author.
- Faltings 2002, Madapusi Pera 2019 and Ogus 1984, which Kisin–Madapusi Pera–Shin cite in §8.5's route: not opened. R02 rests on what the roadmaps state, not on these texts.
- The date "27 January 2021" of the author PDF: the extracted text carries no date.
- The description as I read it is cut off in its "Notes for review". C02 rests on its opening sections and its table of new units.

## Source issues

- **Misprint** in KMPS at §A.2, p. 37: the source defines the open subscheme as `U = D − S`; it should be `U = S − D`; affects nothing.
- **Misprint** in KMPS at §A.2, p. 37: the source places the local system `L` on `U_K` before §A.3 introduces `K`; it should name that field (a finite extension of `W[1/p]`) where `L` is defined; affects nothing.

## For the human reviewers

- none
