# Review of DecompositionGroupsOfNumberFields (pull request #6839 at c176823)
**Verdict:** accepted

**Summary.** Accepted: the 24 changed lines are correct and repair the three remarks of the previous review. `existsUnique_le_stabilizer` now states uniqueness among all primes whose decomposition group contains `H`, as §3.2 does; the Check of §4.2 says what `W`, `V` and the series `W^i`, `V^i` are, in agreement with Ishii's note; the description names the addition to LocalAnabelianGeometry §2.2. No finding, no small correction, no format note. Two new page locators could not be read and are asked about; the questions for the humans are those of the previous review, less the one on the import, which the pull request removed.

## Questions for the author

- §0.6 now cites Saïdi–Tamagawa 2022, Lemma 1.8, at p. 163. In arXiv v2 the lemma opens the eleventh of 32 pages; the journal article runs over 34 pages (153–186), so the two paginations need not differ by a constant. Was p. 163 read from the journal text? (That text is not readable here.)
- The Check of §4.2 now cites Hoshi–Nishio 2022, Lemma 2.4, at p. 8. Is that the page printed in Res. Number Theory 8, Paper 56, and does the lemma cover every quadratic extension of `ℚ_p` for odd `p`, as the sentence now says? (The article is behind a paywall and was not read.)

## Previous findings

The previous review, of `8062793`, had no finding. Its other remarks:

- C01 — repaired: `∃ P, (H ≤ stabilizer P ∧ P.1.val.under ℚ = padic p ∧ FiniteIndex) ∧ ∀ Q, H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) Q.1 → Q = P`; the docstring says so; the file elaborates.
- C02 — repaired: the description says the stacked commits "add the Frobenius-lift criterion to LocalAnabelianGeometry §2.2 (README, `Suggested.lean`, and its fingerprint record, `strengthened`)" and lists it under **Roadmaps touched**.
- N01 — repaired: "the free pro-`p` operator group `W` of NSW (7.5.14), which maps onto the wild inertia subgroup `V` of `G_{ℚ_p}` … where `W^i` and `V^i` are the lower `p`-central series [Ishii 2026, Thm. 1.3]".
- Question on Saïdi–Tamagawa, Lemma 1.8 — open: the citation gained a page, p. 163, which could not be read; asked again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Lean `existsUnique_le_stabilizer` (changed) against §3.2 | uniqueness clause unfolded; `Q ≠ P` with `H ≤ G_P ∩ G_Q`; `Q` over `ℓ ≠ p`; `Q` archimedean | clause: every nonarchimedean `Q` with `H ≤ G_Q` equals `P`, no side condition; `G_P ∩ G_Q = 1` (§1.2) and `H ≅ G_κ ≠ 1`, so no such `Q`; `Q` ranges over `Primes Ω` as in §3.2 | equals the sentence of §3.2; the three conjuncts on `P` unchanged | none |
| 4.2 Check, sentence on NSW VII §5 (changed) | each clause against Ishii2026 | `W` free pro-`p` `G`-operator group of rank 2 (line 30); `W ⋊ G → V ⋊ G = G_{ℚ_p}` surjective, section-preserving (lines 31–33), so `W` maps onto `V`; `V^i` lower `p`-central series (line 16); Thm. 1.3: kernel of `W/W³ → V/V³` not preserved (lines 53–55) | true as written; `p` odd in both | none |
| 0.6 (locator changed only) | statement against SaidiTamagawa2022 | Lemma 1.8 (line 503): `E, F` algebraic over `ℚ`, the map from field isomorphisms to bijections of nonarchimedean primes is injective; proof by the fixed field of `σ₁σ₂⁻¹` | statement and proof route as in the README; page 163 not read | none |

The rows for the untouched statements stand as in the previous review, of `8062793`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.6 | Chebotarev Layer 10 | yes, on main under `Completed/` | yes | *Needs:* line unchanged; only the locator of the section changed |
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes; the Frobenius criterion of §2.2 at this pull request's head, with `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` in its `Suggested.lean` | yes | *Needs:* line unchanged; only a Check changed |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, on main | yes | unchanged |
| 4.2 | LocalGaloisGroups Layer 0; LocalFieldsRamification | yes, on main under `Completed/` | yes | unchanged |

- Folder diff since `8062793`: 24 lines, `README.md` (the locator of §0.6, one Check of §4.2) and `Suggested.lean` (one theorem and its docstring). No section, layer, target, source or declaration added or removed.
- Source locators checked against the text: 3 (Ishii2026 Thm. 1.3 and its notation; NSW (7.5.14) as Ishii2026 quotes it; SaidiTamagawa2022 Lemma 1.8 in arXiv v2).
- Elaborated type of `existsUnique_le_stabilizer` read: binders `[NumberField k]`, `[CharZero Ω]`, `[IsGalois k Ω]`, `IsSolvablyClosed Ω`, `[FinitePadicExtension κ p]`, `IsClosed ↑H` all present.
- Cross-roadmap citations resolved: the 4 rows above.
- Dependency check: `depcheck: 79 roadmaps, 290 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (8 admitted theorems).
- Outside the pull request's three roadmap folders and its fingerprint record: no change. No unit of this folder changes fingerprint. The title and description read against this head: nothing contradicted; `TauCetiRoadmap/NeukirchUchida/Suggested.lean` imports only Mathlib modules, as the description says.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometry (§2.2 and its scope at this head), GaloisCharacterizationOfPadicallyClosedFields, StableSetsOfPrimes, NeukirchUchida; the Frobenius-lift criterion is owned by LocalAnabelianGeometry §2.2 and cited in §4.2 here; GaloisCharacterizationOfPadicallyClosedFields leaves fields with local Galois group to §3.4 here; the trivial centre of `G_k` stays with AnabelianGeometryAndNonabelianChabauty §3.9, as §1.3 says; nothing else shared.

Source independence: changed passages only: 2 passages compared with 2 sources (the Check of §4.2 with Ishii2026, §0.6 with SaidiTamagawa2022), none shared; largest share NSW, as in the previous reviews, its text and contents not readable. No layer added, removed or reordered.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), used by NeukirchUchida in this pull request and, per the README, by the m-step solvable forms of Saïdi–Tamagawa 2022; rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Filed text

Filed text: none found.

## Not verifiable

- Saïdi–Tamagawa 2022, p. 163 of the journal version: only arXiv v2 could be read, where Lemma 1.8 is as cited.
- Hoshi–Nishio 2022, Lemma 2.4, p. 8: paywalled, not read.
- NSW (7.5.14) and VII §5, pp. 422–423, and every other NSW locator: no legal copy could be read; the Check of §4.2 was compared with Ishii's account of them.

## Source issues

- **Error** in NSW at VII §5, pp. 422–423: the source says a certain homomorphism of a free operator group induces automorphisms giving a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that it induces no such automorphisms, so the construction fails; affects a stated result; corrected in print at the authors' errata, entry "p. 422–423 (noticed by S. Ishii)".

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- The Check of §4.2 reports that a construction in NSW VII §5, pp. 422–423, does not work, citing [Ishii 2026], a two-page unrefereed note on its author's page, and the book's errata on A. Schmidt's page (read in an earlier review; the entry confirms it). No target rests on it.
