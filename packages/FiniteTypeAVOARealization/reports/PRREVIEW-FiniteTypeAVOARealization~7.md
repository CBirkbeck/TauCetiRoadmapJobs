# Review of FiniteTypeAVOARealization (pull request #6778 at 0c236c6)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review; the roadmap's folder is unchanged since f2b3b7c (0 lines), and the only change is in the companion roadmap, whose §1.6 this roadmap cites from §0.5 and which still states what §0.5 uses. The previous review's small correction to the description is repaired. There is one small correction, again to the description's validation paragraph, and no format note. Left for a human: the induction of §6.1 corrects its preprint source in two places, and the English page numbers of Nikulin's paper could not be read.

## C01 — The description's validation paragraph reports the fingerprint record as clean, which holds against the previous commit only

The description says "The fingerprint checker reports four editorial scheduling transitions with 0 unclassified changes or record problems" and "the fourteen earlier companion-roadmap changes are correctly classified as eleven editorial layer changes plus three strengthened interfaces". The first is a check against the parent commit f2b3b7c. Run against the pull request's base (its merge base with main, eb98a10), `python3 .github/scripts/check_fingerprint_changes.py` ends with "14 sections of 1 roadmap change fingerprint against eb98a10: 0 editorial, 2 strengthened, 12 unclassified; 6 problems with the record files". The cause is that the two record files chain through the intermediate head: for the companion roadmap's §7.3 one file records `2e3d60de947d → a0c0f564dc5b` and the other `a0c0f564dc5b → deee7fbdef6e`, while the change from the base is `2e3d60de947d → deee7fbdef6e`, which neither classifies; the `[[roadmap]]` entry's digest was computed for 11 sections and the check now asks for one over 12; and the entries for §§1.6, 1.6b and 4.0d start from fingerprints the base does not have.

A reader of the description concludes that the record classifies every change of the pull request, and it classifies two. No unit of this roadmap's folder changes fingerprint, so nothing here depends on it; the record itself belongs to the companion roadmap's part of the pull request. The description would be right if it said that the self-check is against the parent only and gave the result against the base, or, once the record is one file of base-to-head transitions, the result of the check with `--base main`.

## Previous findings

The previous review (at f2b3b7c) had no finding; its one small correction is accounted for here.

- C01 (validation paragraph described head 281ec1c and "all 14 editorial"; folder changes unstated) — repaired: "Self-check of 0c236c6…", "eleven editorial layer changes plus three strengthened interfaces (§§4.0a, 5.3a and 7.3)", and a bullet naming the §0.2, §1.2, §2.2 and reference changes. The repair's new claim is C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.5 extension field from the multiplication intertwiner (cites the changed companion §1.6) | A = V, the unit algebra, V simple | multiplication intertwiner is Y_V, log degree 0; by companion §1.6a `I(V,V;V) ≃ Hom_V(V,V) = ℂ`; extension is V | §1.6 at this head still builds ordinary intertwiners, their spaces and composition; the comparison moved to §1.6b is not used by §0.5 | none |
| `signed_adjacent_pair_sums` (unchanged; rechecked on elaboration) | t=1, i=1, u=1 | `(−1)³·1 + (−1)⁴·2 + ((−1)⁴·2 + (−1)⁵·3) = −1+2+2−3 = 0` | true | none |
| `signed_endpoint_residues` (unchanged) | p=5, u=3, N=2, t=1 (`t·u = 3 = −2`) | `(−1)³·3 = 2 = N`; `(−1)⁴·6 = 1 = u−N` in ℤ/5 | true | none |

The rows for the untouched statements stand as in the previous review, of f2b3b7c.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | VertexOperatorAlgebrasAndTensorCategories §1.6 | yes (this pull request; heading now "Intertwining operators and transformations") | yes | ordinary intertwiners, linear spaces, pre/postcomposition are built there; only the ordinary-into-logarithmic comparison moved to §1.6b |

- Source locators checked against the text: none in this round; the folder has no changed passage, and the seeded sample falls in no changed text.
- Library declarations opened at the pin: none new; the Lean file is unchanged.
- Cross-roadmap citations resolved: 1 row above (the only citation of a changed companion section; §§1.6b, 4.0d and 7.3 of the companion are not cited by this roadmap).
- Dependency check: `depcheck: 164 roadmaps, 884 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against eb98a10cfc45`, with the three open suppliers read at 831061e, 6ce8110 and f341d9f. All automatic checks passed at this head; the supplier-gap check reported none. No change outside the two roadmap folders and the two fingerprint record files.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 19, 34, 46) and nothing else.
- Description read against the head: 21 sections counted (6+4+2+2+2+2+3); hypotheses `N≥2, u≥N, v≥1, gcd(v,uN)=1` as in the Summary; the Nikulin paragraph agrees with §4.1 and the References (pp. 108–109, 110, 117; Corollary 1.10.2 at signature (r,0), r>l(G)); companion §§4.0d and 7.3 need §§4.0c and 7.2 at this head; supplier heads as the section check read them.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read AffineConformalEmbeddings, AffineLieAlgebraTensorCategories, TypeAFusionReconstruction, BraidedFusionWittAndCores, TensorGroupActionsAndEquivariantization, VertexOperatorAlgebrasAndTensorCategories, BraidedFusionAndModularData as in the previous review; the folder is unchanged; nothing shared beyond what is cited.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share CGY, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline is Theorem 4.3.2 of Creutzig–Gannon–Yang (preprint, 2026), reconstruction of type-A modular categories by VOAs; it uses Arakawa (2015) and Arakawa–van Ekeren (2019) for W-algebras, Creutzig–Huang–Yang (2018) and Creutzig (2019) for admissible levels, Creutzig–Kanade–McRae (2022, 2024) for extensions and gluing, Ostrik–Sun (2014). Rests on the README's references and CGY §1.

Scope: mainstream mathematics — headline carried by the preprint arXiv:2611.41450v2 (unpublished) together with refereed literature stating its notions: Arakawa, Ann. Math. 182 (2015); Arakawa–van Ekeren, CMP 370 (2019); Creutzig–Huang–Yang, CMP 362 (2018); Creutzig–Kanade–McRae, Adv. Math. 396 (2022). Venues read from the preprint's bibliography; its authors are not the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Nikulin, the printed pages 108–110 and 117 of the English translation: not read in this round either; the passage is untouched.
- The description's count of "76 formerly unlabelled prerequisite statements" in the companion roadmap: the companion README has 9 `*Needs:*` lines at the base and 87 at the head; how the author counts 76 could not be reconstructed.
- The author's own runs of the section check and of `gen_goals.py --validate` were not reproduced as reported; the dependency check, the section check, the elaboration and the fingerprint check against the base were run here.

## Source issues

- **Error** in CGY at §4.3, p. 17: the source says the categories for v and v+ℓNu are braided equivalent for every integer ℓ, citing a "Proposition 2.5.3"; it should be for odd N, and for even N only for even ℓ (Corollary 2.5.3(ii)); affects the proof.
- **Error** in CGY at §4.3, pp. 17–18: the source says t is u⁻¹N mod p with ranks of sign (−1)^(t+i) for i up to t; it should be t ≡ −u⁻¹N, signs (−1)^(t+i+1) and i up to t+1, since otherwise the last numerator is p−u; affects the proof.
- **Misprint** in CGY at the proof of Theorem 4.2.1, p. 17: the source says the Hom space is one-dimensional when two greatest common divisors of weight labels agree; it should be when the label pairs are equal; affects nothing.
- **Misprint** in CGY at equations (4.6) and (4.8), p. 15: the source says the dimension of the right-factor simple is evaluated with exponent v/u and the sign uses the degree of λ; it should be exponent u/v, as in (4.4), and the degree of λ′; affects nothing.

## For the human reviewers

- The headline's source is a preprint of December 2026. The README departs from it in two places recorded in its References (the even-N modulus, the sign and range of the rank sequence); both were recomputed in an earlier review, and the corrected induction is in no published text.
- Not tested: the English translation of Nikulin's paper could not be read, so its page numbers in §4.1 and the References are unchecked; the statements agree with the Russian original.
