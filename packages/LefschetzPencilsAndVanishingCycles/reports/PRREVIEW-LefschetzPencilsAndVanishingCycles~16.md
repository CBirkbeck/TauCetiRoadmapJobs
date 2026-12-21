# Review of LefschetzPencilsAndVanishingCycles (pull request #7211 at 9c3f422)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `18206f1`. I read the new §3.11 against Kerz–Saito's §1 setting, Definitions 2.1–2.5 and 3.1 and Theorem 3.2 (arXiv v3, pp. 6, 10–14), opened its four supplier citations on main, read the three added list lines and the consumer's use, and ran the dependency check, the section check and the elaboration. The statement is true as written and its locator is exact: accepted, with no finding, four small corrections and three format notes, none blocking. The head is the one the previous review read, so its remarks stand unchanged. Nothing is left for a human to decide.

## C01 — §3.11 is stated only for finite fields and traits with finite residue field, while Kerz–Saito's Theorem 3.2 is stated over every perfect field and every excellent henselian discrete valuation ring with perfect residue field

A section of this roadmap should have the generality a text on Bertini theorems would give it; as written it has exactly the bases of its one consumer, so a later user over an infinite perfect field finds nothing here. The source's setting is: the base is a field or an excellent Dedekind ring (§1, p. 6), and either a perfect field or a henselian discrete valuation ring with perfect residue field (§2, cases (G) and (A), p. 10); Theorem 3.2 (p. 14) is stated in that setting.

The smallest change is to the first sentence (line 2628): "Let S be the spectrum of a perfect field or of an excellent henselian discrete valuation ring with perfect residue field." The finite cases that LogicAndDefinabilityInNumberTheoryPartII §§1.3–1.4 use are then instances.

## C02 — §3.11 names no route, and its only source states the theorem without proof

An implementer gets neither a route nor a text that proves the statement. Kerz–Saito introduce Theorem 3.2 (p. 14) as a Bertini theorem with three references (Poonen; Gabber; Jannsen–Saito), and Lemma 3.3 follows it with no proof between.

A two-sentence sketch would do: over a finite field, Poonen's Bertini theorem applied to the finitely many strata of `Y`; over a trait, the same on the strata of `Y` together with the reduced special fibre, then a lift of the section to `X` for large `N`, the locus where `Z` is singular or `Y ∪ Z` fails to be admissible being closed and missing the special fibre, hence empty because `X` is proper over the base. The *Needs:* line would then carry Poonen 2004 (already in the references) and the primary source of the trait case with its locator. Alternatively, the sentence the first theorem of 3.10 uses ("taken from the source and is not derived in this section") with the primary sources named.

## C03 — Eight units of Layer LPV.3 change fingerprint and the pull request's fingerprint record classifies none of them

The sentence added to the Layer LPV.3 Dependencies (line 2661) enters the fingerprint of the layer and of 3.1–3.6 and 3.10. The record `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` has no entry for this roadmap; the description says so itself ("the changes to LefschetzPencilsAndVanishingCycles Layer LPV.3 require classification").

The repair is `tauceti-roadmap fingerprints --pr 7211 --kinds FILE`. For 3.1–3.6 and 3.10 the change is editorial: the added sentence is about 3.11 alone and alters no hypothesis or conclusion of theirs. The kind of the layer's own entry is the author's to read.

## C04 — The downstream consumers list does not record that LogicAndDefinabilityInNumberTheoryPartII uses 3.11

The entry for that roadmap (line 4570) names only its §5.4 and 3.10, while at this head its §§1.3 and 1.4 cite §3.11 on their *Needs:* lines and in its supplier list. A sentence at the end of that entry would fix it, for example "Its §§1.3–1.4 use the Bertini theorem of 3.11."

## N01 — §3.11 writes its symbols as plain text, with a TeX-style superscript outside a code span

`S`, `X`, `T`, `Y`, `L`, `Z`, `N` stand unmarked and line 2634 has `L^{⊗N}` in running text, where the rest of the README uses code spans. In the same sentence, "a global section of L^{⊗N} over S" would read more exactly as "a global section of `L^{⊗N}` on `X`".

## N02 — The new supplier item and the new reference make their lists loose

Each (lines 4830 and 4899) is separated from the list's last old item by a blank line, so Markdown renders the whole list with paragraph spacing. Placing each new item directly under the list's last old item, before that blank line, would keep the lists tight.

## N03 — Untouched text: README, "Scope and ownership", line 4612

`TauCeti.inertiaSubgroup` is taken from Tau Ceti there, but the "From Tau Ceti" list has an entry only for `TauCeti.inertiaTameCharacter`. An entry for the subgroup would complete it. The change does not touch or affect this line.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.11: "positive relative dimension over its image T" | `Spec 𝔽_{q²}` over `𝔽_q`; `ℙ¹_{ℤ_p}`; `ℙ¹_{𝔽_p}` inside the closed fibre | KS: `dim_S X = trdeg(k(X)/k(T)) + dim T`; `> dim T` iff trdeg `> 0`: 0, 1, 1. README excludes the first, admits the others | agree | none |
| 3.11: admissibility | `X` flat over a trait; `X` in the closed fibre; `S` a field | KS Def. 2.2: flat components of `Y` with `X_{s,red}` SNC; `X^{fl} = ∅` or field: no condition. README: the same three cases | agree | none |
| 3.11: conclusion | `ℙ¹_{𝔽₂}`, `Y = {0, ∞}`, `L = O(1)` | `N = 1`: the only other rational point `[1:1]`, `Z` regular ample, `Y ∪ Z` three reduced points; Def. 3.1(2) asks a regular relatively ample divisor inside | agree with Thm 3.2 | none |
| 3.11: "every sufficiently large N" | smooth surfaces in `ℙ³_{𝔽_q}`, `Y = ∅` (Poonen Thm 3.1, the Check of 3.10) | no good section of degree `≤ e`, so the threshold depends on `X`; README fixes `X, Y, L` before `N`. KS: "a sufficiently large N" | consistent | none |
| 3.11: base | `𝔽_q`; `ℤ_p`; `𝔽_q[[t]]`; `ℚ`; `ℂ[[t]]` | KS §§1–2 admit all five; README the first three | true, narrower | C01 |
| 3.11: locator | KS arXiv v3 | Def. 2.1 p. 10; 2.2 pp. 10–11; 2.4, 2.5 p. 11; Def. 3.1, Thm 3.2 p. 14 (printed heads read) | agree | none |
| list lines 2661, 4830–4831 | four cited sections on main | 0.21 excellent rings and schemes; 4.13 `IsRegular`; 4.17 SNC on Noetherian `X`; StableReduction 2.5 `L^⊗n`, relative ampleness, projective morphisms | true, only 3.11's needs | none |
| reference 4899–4900 | arXiv 1010.5930v3 title page and running heads | authors, title, page numbers match | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.11 | SchemeAndStackFoundations §0.21 | yes, on main | yes | excellent rings and schemes |
| 3.11 | SchemeAndStackFoundations §4.13 | yes, on main | yes | regular schemes (`IsRegular`) |
| 3.11 | SchemeAndStackFoundations §4.17 | yes, on main | yes | strict normal crossings on a Noetherian scheme, strata regular of codimension `|J|`; no base-field hypothesis |
| 3.11 | StableReduction §2.5 | yes, on main | yes | tensor powers, relative ampleness, projective morphisms over a general base |
| Layer LPV.3 Dependencies; supplier list | the same four | yes | yes | lines 2661, 4830–4831 |

- Source locators checked against the text: 8 in Kerz–Saito (§1 p. 6; §2 cases p. 10; Defs. 2.1, 2.2, 2.4, 2.5, 3.1; Thm 3.2 p. 14), `kerz_saito` lines 288–292, 493–545, 687–702. None of the fifteen sampled targets lies in a changed or affected passage.
- Library declarations opened: none needed; `Suggested.lean` is unchanged and 3.11, like 3.10, has no signature there.
- Cross-roadmap citations resolved: 4 on main; the consumer's use (LogicAndDefinabilityInNumberTheoryPartII §1.3 and its supplier list, at this head) has bases covered by 3.11.
- Record comparison with the merge base: 9 layers before and after; 0 lines removed; one heading added, 3.11, the next free id after 3.10, placed after the last unit of Layer LPV.3 and before its Examples.
- Dependency check: `depcheck: 64 roadmaps, 239 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18206f1ca23f`.
- Elaboration of `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/Suggested.lean`: five `sorry` warnings and nothing else.
- Previous review (same head): no finding; its four small corrections and three format notes are not repaired and stand as C01–C04 and N01–N03.
- Pull request text against the head: "§§1.3–1.4 use its new §3.11, Kerz–Saito's Bertini theorem over the base" and "appended to their respective layers" hold; the unclassified Layer LPV.3 units are stated.

Overlap check: read EtaleDualityAndPerverseSheaves, EtaleDualityAndPerverseSheavesPartII, EtaleCohomologyFoundations, DeligneWeightsAndPurity, WeightsInEtaleCohomology; nothing shared. A search of every roadmap on main and at the open heads for the statement finds it only here and, as a request on main, in LogicAndDefinabilityInNumberTheoryPartII, which this pull request turns into a citation.

Source independence: changed passages only: 4 passages of 3.11 compared with 1 source (Kerz–Saito Defs. 2.1, 2.2, 3.1(2), Thm 3.2), none shared beyond forced terminology (longest run 5 words); largest share Kerz–Saito, 1 of 1 new locator; arrangement not compared (no layer added, removed or reordered).

Research link: Layers LPV.0–LPV.5 are the vanishing-cycle and Lefschetz-pencil theory of SGA 7 (1972–73) used in Deligne's Weil I (1974) and Weil II (1980); the added 3.11 is the Bertini input of Kerz–Saito (2012) for Kato's cohomological Hasse principle (their Lemma 3.3, Theorem 6.2). Rests on the README's summary and references and on Kerz–Saito pp. 14–15, 33.

Scope: mainstream mathematics — the added 3.11 is Kerz–Saito, Theorem 3.2, Publ. Math. IHÉS 115 (2012), 123–183 (arXiv v3 read; journal data as the README gives it); the roadmap's headline targets rest on SGA 7 (Springer LNM 288, 340) and Deligne, Publ. Math. IHÉS 43 (1974), 52 (1980), as accepted on main. No cited author is the pull request's author.

## Not verifiable

- The journal's volume and page range for Kerz–Saito were not read on the publisher's page; the arXiv v3 text was read.

## Source issues

- **Misprint** in kerz_saito at Definition 2.5, p. 11: the source numbers two consecutive items (3), the category of log-pairs and the first fibre sequence; it should be (3), (4), with the last item (5); affects nothing.

## For the human reviewers

- none
