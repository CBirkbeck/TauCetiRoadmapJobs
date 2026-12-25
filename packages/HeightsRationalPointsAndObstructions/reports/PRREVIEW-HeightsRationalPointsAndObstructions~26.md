# Review of HeightsRationalPointsAndObstructions (pull request #8224 at 8fbc132)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `aac8359`. Accepted: the head repairs both findings of the previous review of §2.30 (the direction of the morphisms of the gerbe of local splittings, and the uncited étale descent), and I recomputed the new convention, the class clause, the four Checks and the two added list sentences against the cited supplier sections, which hold. There are four small corrections (two on untouched text) and no format note, none blocking; nothing is left for a human to decide.

## C01 — Another open pull request adds a different §2.30 to this README, and the description does not say so

The open pull request #7685 (RankGapsOnThickCrosses) adds "### 2.30 Direct images of twisted modules" at the same place, the end of Layer 2, and the two heads conflict in this README. The second to merge renumbers its addition and its citations. The description's merge-order paragraph puts #7685 first, so this section becomes §2.31 and the nine citations of "HeightsRationalPointsAndObstructions §2.30" in TwistedBundlesAndHermitianPencilsPartIV follow it. The description states this for SchemeAndStackFoundations §3.9 only; one sentence of the same form for this id would tell the reader.

## C02 — The pull request carries no fingerprint-change record for this roadmap

The sentence appended to the SchemeAndStackFoundations entry of `## Exact supplier contracts` (line 108) stands before the first layer, so it changes the fingerprint of every unit of this README, and the Layer 2 Dependencies sentence (line 1458) changes those of Layer 2 again. Run against the merge base, `python3 .github/scripts/check_fingerprint_changes.py` reports 229 units of this roadmap unclassified and prints one entry for a new file under `goals/fingerprint-changes/`: `[[roadmap]]`, `roadmap = "HeightsRationalPointsAndObstructions"`, `fp_rule = 1`, `sections = 229`, `digest = "0c5bf9ebcbc86a98108eeb46b60eec73ec6abdd53d7d64af192e376fa314c463"`. The pull request has no such file. Add it, with the kind read from the change (the two sentences record what the new §2.30 uses; no existing section's statement or needs line changes).

## C03 — Untouched text: the Lieblich entry of `## References` (line 3100) has the wrong title

The entry reads "Moduli of twisted sheaves" but links arXiv math/0511244, which is *Twisted sheaves and the period-index problem*, Compositio Math. 144 (2008), 1–31; the locators of §2.6a are that paper's. A reader who searches for the title finds another paper. Correct the title and add the journal.

## C04 — Untouched text: three *Needs:* lines cite suppliers in forms the tools cannot read

In §2.6a (line 1020), "AM Layer 4's gerbes" is a shorthand that is not resolved to AlgebraicModuliForArithmeticGeometry, and "quasi-coherent descent and Azumaya splitting gerbes" names suppliers only in words; it would read "AlgebraicModuliForArithmeticGeometry Layer 4; SchemeAndStackFoundations §§1.1, 2.11 and 2.22". Line 398 writes "AbelianSchemesAndArithmeticModuli A1.4–A1.5" with no sign, and line 685 writes "ArakelovGeometryAndAbelianHeights §1.13, 1.6", a list after a singular sign, so the second id is dropped whenever this roadmap has a section of that number (it has a §1.6). They would read "§§A1.4–A1.5" and "§§1.13 and 1.6".

## Verified sound

Previous findings at this head: R01 repaired (line 1439: "a morphism (V, φ) → (V′, φ′) over U → U′ is an isomorphism ψ from the pullback of V′ to V", λ acting by multiplication on V; a fourth Check computes both directions; the class clause now reads "the same class"). R02 repaired (the *Needs:* line ends "SchemeAndStackFoundations §§1.1 and 2.22"). Earlier C02 repaired (sentences at lines 108 and 1458), C03 repaired ("of positive rank at every point … of degree r when that rank is a constant r"), N01 repaired (no proposed names remain in §2.30). Earlier C01, C04, C05 stand as C01, C03, C04 above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.30 morphisms of the gerbe of local splittings | Spec k, A = Mat_r(k), object (k^r, id), scalar λ | ψ = λ is an iso pullback V′ → V with φ = ψφ′ψ⁻¹; composite of ψ, ψ′ is ψ∘g*ψ′, again of that form | a category; automorphisms are scalars | none |
| 2.30 tautological module has weight one | same object; opposite direction | module convention wants pullback F(T′) → F(T): it is ψ, so λ acts by λ (weight 1); with V → V′ it is ψ⁻¹, λ⁻¹ (weight −1) | holds with the stated convention | none |
| 2.30 Check 4 | Mat_r(k), r = 1, 2 | centre units k^×; λ ↦ λ, and λ⁻¹ under the reversed direction | true; separates the two conventions | none |
| 2.30 T ↦ (E(T), descent iso) is band-preserving | E weight one on 𝒢; f : T → T′; t ∈ Aut(T) | E(f) is an iso pullback E(T′) → E(T), a morphism of the target in the stated direction; E(t) = t·id, the band element t | functor covariant, band preserved | none |
| 2.30 same class | gerbe of ℍ over Spec ℝ, r = 2; trivial gerbe | band-preserving ⇒ equivalence ⇒ equal classes; ℍ: 1/2 = 1/2; B𝔾_m: End(E) has class 0 | holds, sign now +, not ± | none |
| 2.30 End of weight one, rank positive at every point | Spec k ⊔ Spec k, ranks (1, 2); rank 0 | End = k × Mat₂(k), Azumaya of degree (1, 2); rank 0 gives End = 0, excluded | holds | none |
| 2.30 Check 1 | ℙ¹, E = O ⊕ O(2) | h⁰(End) = 1 + 1 + 3 + 0 = 5; h⁰(Mat₂(O)) = 4 | true | none |
| 2.30 Check 2 | Spec k[t], F = ⊕ O | (t⁻ⁱ)_i ∈ ∏k[t, t⁻¹], unbounded denominators, not in (∏k[t])[1/t] | true | none |
| 2.30 Hom(F, E) weight | v = w = 1; v = 1, w = 0 | t^w∘h∘t^(−v) = t^(w−v)h: 0 and −1 | holds | none |
| list sentence, line 108 | each cited section opened | AM §4.1 `IsGerbe`; §4.2 `AbelianBanding`, `BandPreserving`; §4.3 `Neutralization`; §4.20 `gerbeClass`; SF §1.1 descent; §2.22 Azumaya, splitting gerbe | true, names only what §2.30 needs | none |
| list sentence, line 1458 | same, and §2.6a | same six supplier sections and own §2.6a, as on the *Needs:* line | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.30 | §2.6a (own) | yes | yes | the μ_n statements whose route §2.30 follows |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, main | yes | `IsGerbe` on a site |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, main | yes | `BandPreserving`; `band_morphism_equivalence`: every band-preserving morphism of A-gerbes is an equivalence |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, main | yes | `Neutralization`, `neutralizationEquivalence`; band-preserving equivalence leaves the class unchanged |
| §2.30 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, main | yes | `gerbeClass` on arbitrary sites |
| §2.30 | SchemeAndStackFoundations §1.1 | yes, main | yes | descent of quasi-coherent modules, fpqc hence étale |
| §2.30 | SchemeAndStackFoundations §2.22 | yes, main | yes | Azumaya algebras, the gerbe of local splittings and its 𝔾_m band; §2.30 fixes the direction of its morphisms |

- Filed text: none found.
- Record: merge base against head, 0 layers removed or retitled, 0 items removed; 13 lines added, 2 old list lines grown at their end only.
- Automatic checks: all passed at this head. Rerun: `depcheck: 134 roadmaps, 661 edges, 0 problem(s)`; `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`. The sign check of the whole README reports 2 problems, both in untouched lines (C04); none in the added lines.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with 7 `sorry` warnings only.
- Supplier sections opened: 6 (the table above), on main; the pull request's own additions to SchemeAndStackFoundations do not touch §§1.1 or 2.22.
- Seeded sample: none of the 15 sampled targets falls in the changed or affected passages; the change adds no source locator.
- Duplication: the other §2.30 at the head of the open RankGapsOnThickCrosses pull request ("Direct images of twisted modules") is a different statement; twisted modules on 𝔾_m-gerbes over an arbitrary scheme are stated nowhere else.
- Downstream use: twisted sheaves on a 𝔾_m-gerbe on X_ét (TwistedBundlesAndHermitianPencilsPartIV, nine citations; PurityForFlatCohomology §7.16), 7 clauses: gerbe → AlgebraicModuliForArithmeticGeometry §4.1; band → §4.2 there; weight one → §2.30; locally free → §2.30 with SchemeAndStackFoundations §1.1; End Azumaya → §2.30 and SchemeAndStackFoundations §2.22; tautological module of weight one → §2.30, convention fixed; class → AlgebraicModuliForArithmeticGeometry §§4.2 and 4.20.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeightsPartII and ArakelovGeometryAndAbelianHeights; nothing shared with §2.30. The open RankGapsOnThickCrosses pull request adds another §2.30 here (C01).

Source independence: changed passages only; 7 passages of §2.30 (definition, module data, Hom clause, descent route, splitting-gerbe convention, class clause, Checks) compared with 1 source (Lieblich 2008, §§3.1.1–3.1.2), none shared; the change adds no locator; arrangement not compared (no layer added, removed or reordered).

Research link: §§2.6a–2.6d and 2.30 are the twisted-sheaf method behind Gabber's theorem Br = Br′ (Lieblich 2008, §3.1; de Jong, A result of Gabber), which the roadmap uses for Brauer–Manin evaluation; its headlines are Mordell–Weil, Faltings and the Brauer–Manin and descent comparisons. Rests on the README and on Lieblich §3.1, read.

Scope: mainstream mathematics — §2.30's twisted modules on 𝔾_m-gerbes, tensor and Hom weights and Azumaya endomorphism algebras are in Lieblich, Twisted sheaves and the period-index problem, Compositio Math. 144 (2008) 1–31, §3.1 (venue read from its arXiv journal reference), which the README cites; no source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made; the script run by hand gave the count in C02. The kinds are not judged here beyond what C02 says of the change.
- de Jong, *A result of Gabber* (cited by §2.6a, not by the change): not opened, as no changed passage rests on it.
- The relation of the convention §2.30 fixes to the sign of `SchemeBrauerGroup.toH2`: SchemeAndStackFoundations §2.22 names the band of the gerbe of local splittings without fixing the direction of its morphisms, so nothing there can be compared.

## Source issues

- none

## For the human reviewers

- none
