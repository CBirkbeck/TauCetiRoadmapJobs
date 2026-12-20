# Review of AlgebraicCobordismAndDegreeFormulas (pull request #7211 at 912e650)
**Verdict:** needs changes

**Summary.** Needs changes: the folder is unchanged since the previous review (of d9015e3), so its one finding (P2) stands. The Chern-number item of §4.1 pairs classes with the fundamental class of a stably complex manifold and uses the boundary identity for a null-bordism, and no cited section supplies either. The two small corrections and two format notes of that review stand as well; none blocks. For the humans: Levine–Morel, the most-cited source, could not be read, and this folder can only merge after the pull request that adds MotivicHomotopyAndCobordismDictionary.

## R01 (P2) — The Chern-number item of §4.1 uses the fundamental class of a closed stably complex manifold, and the boundary identity for a null-bordism, with no supplier cited for either

The item (lines 866–883) is a target this roadmap owns, and both its statement and its route stand on homology classes that an implementer cannot find from the text. The statement pairs `c_α(ν_M)` with "the fundamental class `[M]` of the orientation its stably complex structure defines"; the route says that `[M]` "is the boundary of the relative fundamental class of `W`".

The `*Needs:*` line of §4.1 (lines 885–886) still cites BordismFormalGroups §§2.1, 2.3, TangentialBordism §§2.2, 3.1, 5.4 and CharacteristicClasses §§3.2, 7.3. I opened each on main again: none constructs a fundamental class or states the boundary identity. The owners exist. TangentialBordism §3.4 ("Orientation maps") builds the image of the relative fundamental class and proves that, for a compact oriented witness `W`, the boundary map sends `[W, ∂W]` to `[∂W]`, whose image in the homology of `W` vanishes; it takes the classes from AlgebraicTopology §6.3 ("Homological orientation and fundamental classes"). TangentialBordism §3.4 is stated for oriented and unoriented bordism, so the orientation underlying a stably complex structure has to be named as well (TangentialBordism §5.4 compares stably complex tangent and complex normal structures).

The smallest change: add TangentialBordism §3.4 and AlgebraicTopology §6.3 to the `*Needs:*` line of §4.1, to the Dependencies of Layer 4 (lines 1114–1116) and to the supplier contracts, with one clause in the item saying which section gives the orientation of a stably complex manifold.

## C01 — The Corollary of §1.3 is stated "given §2.4", and §4.1 uses it, but the `*Needs:*` line of §1.3 does not list §2.4

The basis of `ω_*(k) ⊗ ℚ` by products of projective spaces (lines 374–375) rests on `Ω_*(k) ≅ 𝕃`, and the route of §4.1 takes its rational generators of `MU_{2*}` from it. The `*Needs:*` line (line 377) lists §§1.1, 1.2 and ResolutionOfSingularitiesCharacteristicZero §7.5 only, so the schedule read from those lines places the Corollary before the theorem it depends on. §2.4 needs §§1.1, 1.2, 2.1, 2.2, so adding §2.4 to line 377 creates no cycle.

## C02 — `metadata.toml` has the topic `math.AG` and no `core = true` line

The roadmap is algebraic geometry, a core area, and the content repository's README asks a core roadmap to say so after its topic. Without the line, workers that choose a roadmap for themselves pass this one over. Add `core = true` as the second line.

## N01 — The Chern-number item of §4.1 carries no source locator

The References already list Milnor–Stasheff §16 for the classes `s_d`; a locator for the bordism invariance of Chern numbers (there, or in Stong) at the item would let a reader check the statement without following the route.

## N02 — In the Check of §1.1 (lines 296–298) "two smooth fibres of a projective morphism `Y → X × ℙ¹`" leaves out that `Y` is smooth and that the fibres lie over regular values

The clause that follows ("zero schemes of transverse sections") fixes the meaning, but read literally the phrase admits `Y = E ⊔ ℙ¹` with one component over `0` and the other over `∞`. Levine and Pandharipande (§0.5) ask for `Y` smooth of pure dimension and smooth over `0` and `∞`; the same condition would do.

## Questions for the author

- §3.2 cites Levine–Morel Theorem 4.4.23 for Rost's degree formula and §3.3 cites Theorem 4.4.24 for the higher degree formula. Haesemeyer and Weibel give "Thm. 4.4.23" at both places (proof of Theorem 8.9, and the sentence before Theorem 8.12). Which number does the higher degree formula carry in the version the References describe? I could not read Levine–Morel.

## Previous findings

- R01 — not repaired: lines 885–886 read "*Needs:* §§1.3, 2.3, 2.4, 3.2, 3.3; BordismFormalGroups §§2.1, 2.3; TangentialBordism §§2.2, 3.1, 5.4; CharacteristicClasses §§3.2, 7.3." Written again as R01 above.

The small corrections C01, C02 and the format notes N01, N02 of the previous report are unchanged at this head (lines 377, `metadata.toml`, 866–883, 296–298) and are written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1 Chern numbers of stably complex manifolds | `M = ℂℙ¹`; reversal of structure; `[M]` without supplier | `c(T) = (1+h)²`, `s₁(T) = 2h`, `s₁(ν) = −2h`; `−⟨s₁(ν),[M]⟩ = 2 = ⟨s₁(TM),[M]⟩`; `[M] ↦ −[M]` flips the sign | holds; `[M]` and the boundary identity unsupplied | R01 |
| 1.3 Corollary (cited by the route of 4.1) | degree 1 | `ω₁ ⊗ ℚ` spanned by `[ℙ¹]`; `𝕃₁ = ℤ·a₁₁`, `[ℙ¹] = −a₁₁`: a basis only once `Ω_*(k) ≅ 𝕃` (§2.4) | holds; needs §2.4 | C01 |

The rows for the other statements stand as in the previous review, of d9015e3: the diff of the folder is empty.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | BordismFormalGroups §§2.1, 2.3 | yes, on main | yes | |
| 4.1 | TangentialBordism §§2.2, 3.1, 5.4 | yes, on main (lines 421, 741, 1296) | yes for what they are cited for | no fundamental class; that is §3.4 (line 827), not cited (R01) |
| 4.1 | CharacteristicClasses §§3.2, 7.3 | yes, on main | yes | |
| 0.1, 0.2, 1.1, 2.3 | MotivicHomotopyAndCobordismDictionary §§0.1, 0.2, 0.3, 1.1 | yes, at its open head 40a30eb (unchanged since the previous review) | yes | headings at lines 134, 181, 236, 354 |

- Change since d9015e3: 0 lines in the folder (`git diff --stat` empty); 15 files of the pull request's other roadmap folders changed, none outside the pull request's own folders.
- Consumer citations at this head: the sibling folders cite this roadmap's §§3.1, 3.2, 3.3 and 4.3 (13 citations); all four headings exist at lines 610, 660, 752, 1020.
- Cross-roadmap citations resolved again: the four rows above (TangentialBordism §3.4 and AlgebraicTopology §6.3 opened on main for R01).
- Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: six UNRESOLVED lines, all for MotivicHomotopyAndCobordismDictionary (README lines 161, 194 twice, 289, 501 twice), set aside below; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; the file is unchanged, so the signature comparison and the one-tactic probe of the previous review stand.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites, or adds the same id.
- Pull request text against this head: the paragraph on this roadmap (§4.1 Chern numbers, §4.2, §4.3, the dictionary's §§0.1–0.3 and 1.1) agrees with the head; the merge-order sentence is reported to the humans below.

Overlap check: read MotivicHomotopyAndCobordismDictionary, BordismFormalGroups, StringOrientation, VirtualFundamentalClassPartII. Oriented cohomology theories, their formal group laws, `CH^*`, `K₀[β, β⁻¹]` and the construction of `Ω_*`: owner MotivicHomotopyAndCobordismDictionary, cited here. The Lazard ring and height ideals: Tau Ceti and BordismFormalGroups, cited here. Nothing else is shared.

Source independence: changed passages only: none changed, so nothing was compared in this round; the previous review compared 16 passages with 4 sources, none shared; largest share Levine–Morel, about 75 of about 140 locators, text and table of contents not read; contents compared with Haesemeyer–Weibel Chapter 8: independent as far as checked.

Research link: Layers 3–4 are the degree formulas and the fixed-point theorem that Haesemeyer–Weibel (2019, Chapter 8) use in their Theorem 10.12 and Proposition 10.14 to show that norm varieties are `ν_{n−1}`-varieties, in the proof of the norm residue theorem of Rost and Voevodsky; this rests on the opening of their Chapter 8 and on the README.

Scope: mainstream mathematics — headline targets in Levine–Morel (Springer Monographs in Mathematics, 2007), Haesemeyer–Weibel (Annals of Mathematics Studies 200, Princeton, 2019), Levine–Pandharipande (Invent. Math. 176, 2009, Springer record), Merkurjev (Contemp. Math. 300, AMS, 2002), tom Dieck (Topology 9, 1970); listings checked by search; no cited author is the pull request's author.

## Not verifiable

- Levine–Morel, *Algebraic Cobordism* (Springer, 2007): paywalled, no legal copy found; about 75 locators unchecked, including those of the sample's 0.1, 0.2, 1.2, 2.1–2.5 and 3.1–3.3 (eight of its numbers were cross-checked against Haesemeyer–Weibel's citations in the previous review).
- tom Dieck's two papers (Topology 9, 1970), Floyd (Topology 10, 1971): paywalled; §4.2 was checked through Haesemeyer–Weibel Lemma 8.14 and Haution Theorem 7.1.3 and Proposition 6.2.6.
- Quillen 1971, Milnor–Stasheff, Ravenel, Landweber 1970: background citations, not fetched.

Automatic checks set aside as false positives: the section check reports the six citations of MotivicHomotopyAndCobordismDictionary as naming no roadmap. It reads main, where that roadmap is not yet; another author's open pull request adds it, it stands before this roadmap in the merge order, and its §§0.1–0.3 and 1.1 exist at its head and state what is used. The search for Lean names lists the five `HeightHom.*` names of §3.3 as found in no library; they are this roadmap's own and `Suggested.lean` declares them.

## Source issues

- **Error** in HaesemeyerWeibel at the proof of Theorem 8.12, p. 108 (authors' version of 27 June 2018): the source says the degree of the closed point η equals deg(f_i); it should be that deg(η) divides deg(f_i), since Z may map onto its image with degree greater than one; affects nothing.
- **Gap** in HaesemeyerWeibel at the proof of Lemma 8.14, p. 109: the source takes I(n) generated by ℓ and any manifolds M_i of dimension ℓ^i − 1 generating MU_* modulo decomposables; the M_i must also have all Chern numbers divisible by ℓ (Haution, 2.3.1 and Proposition 2.3.8) to generate the invariant ideal; affects nothing.

## For the human reviewers

- Not tested: Levine–Morel, *Algebraic Cobordism* (about 75 of about 140 locators, the largest share) could not be read legally; wording and arrangement were not checked against its text or its table of contents.
- Merge order: this README cites MotivicHomotopyAndCobordismDictionary §§0.1–0.3, 1.1, added by the open pull request #6633. The description's prose says that pull request merges first; its merge-order paragraph says no open pull request must.
