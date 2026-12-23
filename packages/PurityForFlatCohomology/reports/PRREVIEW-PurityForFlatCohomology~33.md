# Review of PurityForFlatCohomology (pull request #8224 at 0205b7e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `aac8359`. The change adds one section, §7.16 (twisted sheaves of a common rank on `𝔾_m`-gerbes with torsion classes over a scheme with an ample invertible sheaf). I checked its statement, route, *Needs* citations and three Checks against de Jong's note, the supplier sections it cites and computed instances: it is correct, in this roadmap's generality, and raises no finding. Accepted with four small corrections, none blocking: the supplier, Dependencies and consumer lists were not updated for §7.16; the *Needs* line cites a whole layer of HeightsRationalPointsAndObstructions; clause (c) restates that roadmap's §2.30; and one supplier gap is inherited from `main`. Nothing is left for a human to decide.

## C01 — The README's lists do not record what §7.16 uses or which roadmap uses it

A reader who looks up this roadmap's suppliers or consumers will not learn that §7.16 rests on HeightsRationalPointsAndObstructions and on AlgebraicModuliForArithmeticGeometry §4.20, or that TwistedBundlesAndHermitianPencilsPartIV now imports §§7.10 and 7.16. Those two suppliers are cited on the *Needs* line of §7.16 (line 3016), but the lists leave them out:

- Layer 7's Dependencies paragraph (lines 3036–3053) names AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and no HeightsRationalPointsAndObstructions section.
- `## Exact supplier contracts` has no HeightsRationalPointsAndObstructions subsection, and its AlgebraicModuliForArithmeticGeometry entry (line 683) lists §§4.1–4.3 as "used in §7.3 … and in §7.10".
- `## Downstream consumers` (line 3463) names only FlatCohomologyOfHenselianAndCompleteRings.

Four additions would complete the lists, all in places where a supplier addition may add lines:

- a sentence at the end of the Dependencies paragraph;
- a sentence at the end of the AlgebraicModuliForArithmeticGeometry entry naming §4.20 for §7.16;
- a `### From TauCetiRoadmap.HeightsRationalPointsAndObstructions` subsection naming §2.30;
- a consumer entry for TwistedBundlesAndHermitianPencilsPartIV, whose 7.5 uses §§7.10 and 7.16(b).

## C02 — §7.16 cites all of HeightsRationalPointsAndObstructions Layer 2 where it uses one section

The *Needs* line (line 3016) cites "HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on `𝔾_m`-banded gerbes)". The scheduler reads this as a need of every section of that layer, Brauer–Manin and adelic material included, and a reader has to search the layer for the section meant. At this head that section is HeightsRationalPointsAndObstructions §2.30, "Twisted modules on 𝔾_m-banded gerbes". Citing `HeightsRationalPointsAndObstructions §2.30` would be exact. Pull request #7685 also adds a §2.30 to that roadmap, so whichever of the two merges second renumbers its section and every citation of it, this one included.

## C03 — Clause (c) of §7.16 restates, as a target, the endomorphism statement of HeightsRationalPointsAndObstructions §2.30

When two roadmaps carry the same target, a later correction to one (of the sign, say) leaves the other behind. HeightsRationalPointsAndObstructions §2.30, added by this pull request, has an "endomorphismAzumaya" clause. It says that the endomorphism algebra of a locally free weight-one module of constant positive rank `r` descends to an Azumaya algebra of degree `r`, whose class is ± the class of the gerbe (AlgebraicModuliForArithmeticGeometry §4.20). §7.16(c) says the same for each `𝒢_i`, and its route derives (c) from that clause in one line. Writing (c) as a consequence quoted from the supplier ("by HeightsRationalPointsAndObstructions §2.30, for such `E` …") rather than as a clause to prove would leave one owner and keep the statement in front of the reader.

## C04 — Untouched text: the contract with PrismaticCohomologyPartII (Exact supplier contracts, line 810) is a supplier gap inherited from main

The paragraph that opens "What PrismaticCohomologyPartII must provide (gap:prismatic-dieudonne-perfectoid)" asks that roadmap for the prismatic Dieudonné equivalence over perfectoid rings ([ALB23] Theorem 5.4). PrismaticCohomologyPartII's Layer 4 on `main` (§§4.0–4.31, Cartier–Witt geometry to the absolute Nygaard filtration and Frobenius) does not state it. This pull request did not write that paragraph. A separate pull request would state the equivalence in PrismaticCohomologyPartII, as a new section at the end of its Layer 4, and cite it here; or it would state the equivalence in this roadmap if it is special to it.

## Questions for the author

- Does the "±" in §7.16(c) need to stay?
  - SchemeAndStackFoundations §2.22 builds `SchemeBrauerGroup.toH2` from the class of the gerbe of local splittings (`Azumaya.trivializationGerbeClass`).
  - A weight-one `E` identifies `𝒢_i` with the splitting gerbe of `End(E)` compatibly with the bands: an automorphism `t` acts on `E(T)` as on the tautological module.
  - So the class of `End(E)` would be `α_i` itself, as [dJ02] §2.13 says, provided the `H²` class that §2.22 attaches to that gerbe is the class of AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20.

  What stopped me from asserting the sign: SchemeAndStackFoundations does not say which class it uses, and AlgebraicModuliForArithmeticGeometry §4.20 fixes the orientation of the class of every banded gerbe but mentions no Azumaya algebra or gerbe of splittings.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.16(a) nonempty, closed under multiples | `X = Spec ℝ`, `𝒢` = splitting gerbe of `ℍ` | a rank-`r` twisted sheaf corresponds to an `ℍ`-module of `ℝ`-dimension `2r`; `ℍ`-modules have dimension `4k`, so `R = {2, 4, …}`; route: `deg ℍ = 2 ∈ R` | holds | none |
| 7.16(a), constant-rank step | `X = Spec(ℝ × ℂ)`, `α = ([ℍ], 0)` | `B = ℍ × ℂ` has degree `(2, 1)`; copies give `(2, 2)`, so `2 ∈ R`; rank `1` is impossible on the `ℝ`-piece, so `R = 2ℕ_{≥1}` | holds; the step is needed | none |
| 7.16(a), quasi-compactness | infinite `⊔_n Spec K_n`, `2α = 0`, index of `α|K_n` = `2^n` | constant rank `r` needs `2^n ∣ r` for all `n`, so `R = ∅`; this `X` has no ample sheaf (not quasi-compact) | hypothesis used | none |
| 7.16(a), empty base | `X = ∅` | every `r ≥ 1` vacuously, so `R = ℕ_{≥1}` | holds | none |
| 7.16(b) | `Spec ℚ_p`, invariants `1/2` and `1/3`; also `m = 0` | `R_1 = 2ℕ`, `R_2 = 3ℕ`, `r = 2·3 = 6` lies in both; for `m = 0` every `r`, so `r = 1` | holds | none |
| 7.16(c) | `Spec ℚ_p`, invariant `1/3`, `E` of rank `3` | `End(E)` = division algebra of degree `3`; claim: class in `{1/3, 2/3}`; [dJ02] §2.13 gives `1/3` | holds; weaker than source (Question) | none |
| Check 1 of 7.16 | `ℍ` over `ℝ`; neutral gerbe | `{2, 4, …}` as in row 1; neutral twisted sheaves are vector bundles, so `{1, 2, …}` | true | none |
| Check 3 of 7.16 | quasi-affine `U_R`, `R = S^{sh}⟦x, y⟧/(xy)` from the Segre cone (§7.12 Checks), class `β` of infinite order | twisted rank `r`: `[End E] = ±β` and `r·[End E] = 0` give `rβ = 0`, a contradiction | true, not vacuous | none |
| 7.10 (cited) | `X = Spec K` | `Br(K) → H²(K, 𝔾_m)_tors = H²(K, 𝔾_m)` bijective (classical); §7.16 uses surjectivity only | consistent | none |
| TwistedBundlesAndHermitianPencilsPartIV 7.5 (consumer) | its hypotheses against §7.16(b) | ample invertible sheaf, finitely many gerbes, `g_i^{n_i} = 1` match the scheme, the torsion classes and the finite `m` of §7.16 | fits | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.16 | HeightsRationalPointsAndObstructions Layer 2 (§2.30) | yes, at this head | yes: weight-`w` modules on `𝔾_m`-banded gerbes over any `X`, pullback, tautological module of rank `r`, endomorphismAzumaya with class ± | whole-layer citation (C02) |
| 7.16 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, on main | yes: `h2Classification` (band-preserving classes ↔ `H²(A)`) on a site with a terminal object | small étale site has terminal `X` |
| 7.16 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, on main | yes, generally: the orientation of `gerbeClass` and `gerbeClassification` | no Azumaya or splitting gerbe there (Question) |
| 7.16 | SchemeAndStackFoundations §2.22 | yes, on main | yes: `toH2` via `Azumaya.trivializationGerbeClass`, `Azumaya.degree`, `Azumaya.endomorphism`, `toCohomologicalBrauer` | none |

- Source locators checked against the text: [dJ02] Theorem 1.1 (p. 1), §2.13 (pp. 3–4), Lemma 2.14 (p. 4) and proof of Lemma 3.4 (p. 5), at dJ02 lines 8–11, 117–141, 169–181. [CS24] proof of Theorem 7.2.5 (p. 90) cites [dJ02], at CS24 line 3770. §7.16 shares no wording with them.
- Libraries opened at the pins: Tau Ceti has gerbes (`TauCeti/CategoryTheory/Sites/Descent/IsGerbe.lean`, `Neutralization.lean`, `NonabelianCohomology/LiftingGerbe/`) and sheaves of algebras (`TauCeti/AlgebraicGeometry/Modules/Algebra/SheafAlgebra.lean`). Neither it nor Mathlib has modules on a gerbe or twisted sheaves, so §7.16 is new and not statable at the pins.
- Cross-roadmap citations resolved: the four of the table, plus the consumer's 7.5. Neither HeightsRationalPointsAndObstructions, AlgebraicModuliForArithmeticGeometry nor SchemeAndStackFoundations cites §7.16 or anything that rests on it.
- Automatic checks: all passed at this head. The dependency check printed `depcheck: 89 roadmaps, 392 edges, 0 problem(s)` and the section check `sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check reports no new gap, only the inherited one (C04).
- Elaboration: `lake env lean` on `Suggested.lean`, which the pull request does not change, exits 0 with 15 `sorry` warnings and no error. The worker's elaborated signatures show no lost binder, so no `#check` pass was needed.
- Record: README at `aac8359` against this head: no layer or item removed, renumbered or retitled; 29 lines added after §7.15, before Layer 7's Examples; no fingerprint changes.
- Seeded sample: none of the 15 sampled targets lies in the changed or affected text, so none was re-checked; the README flags no locator as unverified.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartIV 7.5 (one common rank for finitely many torsion gerbes), 4 clauses: scheme with an ample invertible sheaf → §7.16's hypothesis (that of §7.10); `𝔾_m`-gerbes and their classes → AlgebraicModuliForArithmeticGeometry §4.3; twisted sheaf of weight one → HeightsRationalPointsAndObstructions §2.30; common `r` → §7.16(b), from §7.10.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity and SchemeAndStackFoundations (closest lists), and HeightsRationalPointsAndObstructions and AlgebraicModuliForArithmeticGeometry (suppliers of §7.16). Shared with §7.16: only clause (c), owned by HeightsRationalPointsAndObstructions §2.30 (C03). HeightsRationalPointsAndObstructions §§2.6c–2.6d (affine and quasi-projective Gabber) are narrower than §7.10, already named in Scope and ownership, and not used. The open #7897 also changes this roadmap; it merges cleanly and touches Layer 5 only.

Source independence: changed passages only, 5 passages of §7.16 (statement, route, three Checks) compared with 2 sources ([dJ02] §§2.13–2.14 and the proof of Lemma 3.4; HeightsRationalPointsAndObstructions §2.30's text), none shared beyond standard terms; largest share [CS24], 137 of 225 bracketed source citations; arrangement not compared (no layer added, removed or reordered).

Research link: §7.16 is the twisted-sheaf form (de Jong 2002, §2.13 and Lemma 2.14) of the Gabber–de Jong comparison that §7.10 states. Česnavičius–Scholze 2024 use that comparison to prove Gabber's conjecture on the local Brauer group of complete intersections (Theorem 7.2.5). Rests on README §§7.10 and 7.12 and [CS24] p. 90.

Scope: mainstream mathematics — §7.16 restates the twisted-sheaf form of Gabber's theorem in de Jong's note (author's page; §2.13, Lemma 2.14), which [CS24] (Ann. of Math. 199, 2024) invokes for Theorem 7.2.5; the headlines rest on [CS24] and [C19] (Duke Math. J. 168, 2019), venues read from the manifest's DOIs.

## Not verifiable

- none

## Source issues

- **Misprint** in dJ02 at the proof of Lemma 3.4, p. 5: the source says to make the rank of the twisted sheaf constant by taking suitable direct summands; it should be suitable direct sums (copies on each open and closed piece), which raise the rank; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none
