# Review of FiniteTypeAVOARealization (pull request #6778 at 6f6331f)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review; the roadmap's folder is unchanged since 0c236c6 (0 lines), and the round checked the pull request's title and description against this head, which they describe correctly. The previous small correction, on the fingerprint record reported in the description, is repaired: the record now classifies all fourteen changes from the base. Left for a human: the induction of §6.1 corrects its preprint source in two places, and the English page numbers of Nikulin's paper could not be read.

## Previous findings

The previous review (at 0c236c6) had no finding; its one small correction is accounted for here.

- C01 (the description reported the fingerprint record as clean, which held against the parent commit only) — repaired: "The cumulative fingerprint record classifies all fourteen base-to-head transitions as eleven editorial layer changes and three strengthened interfaces"; the check against the base confirms it (below).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.5 extension field from the multiplication intertwiner (cites companion §1.6, whose needs line changed) | A = V, the unit algebra, V simple | multiplication intertwiner is Y_V, log degree 0; companion §1.6a gives `I(V,V;V) ≃ Hom_V(V,V) = ℂ`; extension is V | §1.6's statement is unchanged; its new needs (§§1.3, 1.3a, 1.3b, 1.6a) make no cycle: §1.6a needs §1.2 only | none |
| `signed_adjacent_pair_sums` (unchanged; recomputed) | p=7, t=2, i=3, u=2 | exponents 6, 7, 7, 8: `6 − 8 − 8 + 10 = 0` | true | none |
| `signed_endpoint_residues` (unchanged; recomputed) | p=7, u=2, N=3, t=2 (`t·u = 4 = −3`) | `(−1)⁵·4 = 3 = N`; `(−1)⁶·6 = 6 = u−N = −1` in ℤ/7 | true | none |

The rows for the untouched statements stand as in the previous review, of 0c236c6.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | VertexOperatorAlgebrasAndTensorCategories §1.6 | yes (this pull request) | yes | only the `*Needs:*` line of §1.6 changed since 0c236c6; ordinary intertwiners, their spaces and composition are stated as before |

- Source locators checked against the text: none in this round; the folder has no changed passage, and the seeded sample falls in no changed text.
- Library declarations opened at the pin: none new; the Lean file is unchanged.
- Cross-roadmap citations resolved: 1 row above. The change outside the folder since 0c236c6 is two `*Needs:*` lines of the companion roadmap (§1.6 and §1.6b) and its two fingerprint record files; this roadmap cites §1.6 (from §0.5) and not §1.6b.
- Dependency check: `depcheck: 169 roadmaps, 951 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against eb98a10cfc45`, with the three open suppliers read at 831061e, 6ce8110 and f341d9f. All automatic checks passed at this head; the supplier-gap check reported none. No change outside the two roadmap folders and the two fingerprint record files.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 19, 34, 46) and nothing else.
- Fingerprints: `python3 .github/scripts/check_fingerprint_changes.py` against the merge base eb98a10 ends "14 sections of 1 roadmap change fingerprint against eb98a10cfc45: 11 editorial, 3 strengthened, 0 unclassified; 0 problems with the record files". No unit of this folder changes fingerprint.
- Title and description read against the head: the title says the roadmap is added, and it is new to main (810 lines, 33 headings, 3 declarations); 21 numbered sections counted; hypotheses `N≥2, u≥N, v≥1, gcd(v,uN)=1` as in the Summary; the companion's §1.6 needs §§1.3, 1.3a, 1.3b, 1.6a and §1.6b needs §§1.6, 1.6a, as stated; its §§4.0d and 7.3 need §§4.0c and 7.2; §10.4 is "Moderately rational conformal VOAs"; the Nikulin paragraph agrees with §4.1 and the References (pp. 108–109, 110, 117; Corollary 1.10.2 at signature (r,0)); supplier heads as the section check read them; no Lean file or pin differs from f2b3b7c; the three suppliers are named in the dependency list. `metadata.toml` has `topic = "math.QA"` and `core = true`.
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
- The author's own run of the section check against f248789 and of `gen_goals.py --validate` were not reproduced as reported; the dependency check, the section check, the elaboration and the fingerprint check against the merge base were run here.

## Source issues

- **Error** in CGY at §4.3, p. 17: the source says the categories for v and v+ℓNu are braided equivalent for every integer ℓ, citing a "Proposition 2.5.3"; it should be for odd N, and for even N only for even ℓ (Corollary 2.5.3(ii)); affects the proof.
- **Error** in CGY at §4.3, pp. 17–18: the source says t is u⁻¹N mod p with ranks of sign (−1)^(t+i) for i up to t; it should be t ≡ −u⁻¹N, signs (−1)^(t+i+1) and i up to t+1, since otherwise the last numerator is p−u; affects the proof.
- **Misprint** in CGY at the proof of Theorem 4.2.1, p. 17: the source says the Hom space is one-dimensional when two greatest common divisors of weight labels agree; it should be when the label pairs are equal; affects nothing.
- **Misprint** in CGY at equations (4.6) and (4.8), p. 15: the source says the dimension of the right-factor simple is evaluated with exponent v/u and the sign uses the degree of λ; it should be exponent u/v, as in (4.4), and the degree of λ′; affects nothing.

## For the human reviewers

- The headline's source is a preprint of December 2026. The README departs from it in two places recorded in its References (the even-N modulus, the sign and range of the rank sequence); both were recomputed in an earlier review, and the corrected induction is in no published text.
- Not tested: the English translation of Nikulin's paper could not be read, so its page numbers in §4.1 and the References are unchecked; the statements agree with the Russian original.
