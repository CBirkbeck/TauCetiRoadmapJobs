# Review of LefschetzPencilsAndVanishingCycles (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `9c3f422`, of which 13 are the README's (the rest are the generated `PROGRESS.md` and `STATUS.md` that a merge of `main` brought in). §3.11 is now stated over a perfect field or an excellent henselian discrete valuation ring with perfect residue field, which is the setting of Kerz–Saito's Theorem 3.2 as I read it again (arXiv v3, §1 p. 6, §2 p. 10, p. 14); the new sentence on its sources and the two new references are exact. Accepted: no finding, no small correction, three format notes, none blocking. Nothing is left for a human to decide.

## N01 — §3.11 still writes most of its symbols as plain text

`L^{⊗N}` is now a code span (line 2634), but `S`, `X`, `T`, `Y`, `L`, `Z`, `N` stand unmarked where the rest of the README uses code spans, and the section is "a global section of `L^{⊗N}` over S" where "on `X`" is meant.

## N02 — The new supplier item and the new references still make their lists loose

Lines 4834 and 4903 are each separated from the list's last earlier item by a blank line, so Markdown renders the whole list with paragraph spacing. Placing each directly under the preceding item would keep the lists tight.

## N03 — Untouched text: README, "Scope and ownership", line 4612

`TauCeti.inertiaSubgroup` is taken from Tau Ceti there, but the "From Tau Ceti" list has an entry only for `TauCeti.inertiaTameCharacter`. The change neither touches nor affects this line; it is for a separate pull request.

## Deferred findings

- D01 — resolved: the record `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` now has an entry for this roadmap classifying the eight Layer LPV.3 transitions as editorial.

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: "Let S be the spectrum of a perfect field or of an excellent henselian discrete valuation ring with perfect residue field."
- C02 — repaired: "The theorem is taken from the source and is not derived in this section; the source states it without proof, citing for it Poonen 2004, Gabber 2001 and Jannsen–Saito 2012".
- C03 — repaired: deferred as D01, now resolved by the record's entry (eight sections, editorial).
- C04 — repaired: "Its §§1.3 and 1.4 use the Bertini theorem of 3.11 over finite fields and over excellent henselian discrete valuation rings with finite residue field."
- N01 — partly repaired (N01 above). N02 — not repaired (N02 above). N03 — not repaired, untouched text (N03 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.11: base | `𝔽_q`; `ℚ`; `ℤ_p`; `ℂ[[t]]`; `𝔽_p(t)` | KS §2 cases (G), (A) with §1 (excellent Dedekind): admit the first four, exclude the fifth. README: the same | agree | none |
| 3.11: conclusion over an infinite perfect field | `ℙ¹_ℚ`, `Y = {0, ∞}`, `L = O(1)`, `N = 1` | section `x − y`: `Z = [1:1]` regular, ample; `Y ∪ Z` three reduced points, SNC; KS Def. 3.1(2) satisfied | agree | none |
| 3.11: conclusion over a trait with infinite residue field | `ℙ¹` over `ℂ[[t]]`, `Y` the sections `0, ∞` | special fibre `ℙ¹_ℂ` reduced regular; `Z` the section `[1:1]`: regular, flat, transversal to the fibre, disjoint from `Y`; `Y ∪ Z ∪ X_s` SNC | agree | none |
| 3.11: "every sufficiently large N" on the wider bases | infinite perfect `k`; trait with infinite residue field | classical Bertini on the strata once `L^{⊗N}` is very ample; Jannsen–Saito Theorem 1 covers the infinite residue field (arXiv v1, p. 3) | consistent | none |
| 3.11: sentence on the source | KS p. 14 | the Bertini theorem is introduced with three references, keys P, Ga, JS3; Lemma 3.3 follows Theorem 3.2 with no proof between | agree | none |
| new references | KS bibliography; arXiv 0911.1470v1 title page | Gabber: GAFA 11 (2001), no. 6, 1192–1200; JS3: same title and authors, "to appear in J. of Alg. Geometry" | agree | none |
| consumer line 4573 | LogicAndDefinabilityInNumberTheoryPartII §§1.3, 1.4 and its supplier list at this head | both *Needs:* lines cite §3.11; bases there: finite field or excellent henselian trait with finite residue field, each an instance of 3.11 | true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `9c3f422`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.11 | SchemeAndStackFoundations §0.21 | yes, on main | yes | excellent rings and schemes |
| 3.11 | SchemeAndStackFoundations §4.13 | yes, on main | yes | regular schemes |
| 3.11 | SchemeAndStackFoundations §4.17 | yes, on main | yes | strict normal crossings divisors, no base-field hypothesis |
| 3.11 | StableReduction §2.5 | yes, on main | yes | line bundles, projective morphisms, relative ampleness |

- Source locators checked against the text: 5 in Kerz–Saito (§1 setting, `kerz_saito` line 288; cases (G), (A), lines 493–496; Definition 3.1, lines 687–696; the sentence before Theorem 3.2, line 697; Theorem 3.2, lines 699–702; bibliography lines 2280, 2320, 2344) and the title page of Jannsen–Saito. None of the fifteen sampled targets lies in a changed or affected passage.
- Library declarations opened: none needed; `Suggested.lean` is unchanged and 3.11 has no signature there.
- Cross-roadmap citations resolved: 4 on main (headings read at `68e1d65`); the consumer's two citations at this head.
- Record comparison with the merge base: 30 lines added, 0 removed; one heading added (3.11); no layer added, removed or renumbered.
- Fingerprints: 8 units of Layer LPV.3 change through the Dependencies sentence alone and are recorded editorial; the sentence names 3.11's suppliers and alters no hypothesis or conclusion of 3.1–3.6, 3.10 or the layer's introduction, so the kind is right. 3.11 is new and needs no entry.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1178 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 0e80dd520642`.
- Elaboration of `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/Suggested.lean`: five `sorry` warnings and nothing else.
- Pull request text against the head: "§§1.3–1.4 use its new §3.11, Kerz–Saito's Bertini theorem over the base", "appended to their respective layers" and the sentence that the record's entries for Layer LPV.3 are editorial all hold. Changes outside the pull request's own folders and record: none.

Filed text: none found.

Overlap check: read EtaleDualityAndPerverseSheaves, EtaleDualityAndPerverseSheavesPartII, EtaleCohomologyFoundations, DeligneWeightsAndPurity; nothing shared. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 2 changed passages of 3.11 compared with 1 source (Kerz–Saito §2 cases and the sentence before Theorem 3.2), none shared beyond forced terminology; largest share of the new locators Kerz–Saito; arrangement not compared (no layer added, removed or reordered).

Research link: Layers LPV.0–LPV.5 are the vanishing-cycle and Lefschetz-pencil theory of SGA 7 (1972–73) used in Deligne's Weil I (1974) and Weil II (1980); the added 3.11 is the Bertini input of Kerz–Saito (2012) for Kato's cohomological Hasse principle (their Lemma 3.3, Theorem 6.2). Rests on the README's summary and references and on Kerz–Saito pp. 14–15, 33.

Scope: mainstream mathematics — the added 3.11 is Kerz–Saito, Theorem 3.2, Publ. Math. IHÉS 115 (2012), 123–183 (arXiv v3 read; journal data as the README gives it); the roadmap's headline targets rest on SGA 7 (Springer LNM 288, 340) and Deligne, Publ. Math. IHÉS 43 (1974), 52 (1980), as accepted on main. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The journal data of Kerz–Saito (volume, pages) and of Jannsen–Saito (J. Algebraic Geom. 21 (2012), 683–705) were not read on the publishers' pages; the arXiv texts were read, and Kerz–Saito's bibliography lists the latter as to appear in that journal.

## Source issues

- **Misprint** in kerz_saito at Definition 2.5, p. 11: the source numbers two consecutive items (3), the category of log-pairs and the first fibre sequence; it should be (3), (4), with the last item (5); affects nothing.

## For the human reviewers

- none
