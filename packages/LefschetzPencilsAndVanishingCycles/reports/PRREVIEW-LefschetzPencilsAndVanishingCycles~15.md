# Review of LefschetzPencilsAndVanishingCycles (pull request #7211 at 9c3f422)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `18206f1`. I checked the new §3.11 against Kerz–Saito's Definitions 2.1–2.5 and 3.1 and Theorem 3.2 (arXiv v3, pp. 10–14), and found its statement correct and its locator exact. I also checked its four supplier citations on main, the three added list lines, the fingerprint record and the description. The verdict is accepted, with no finding, four small corrections and three format notes, none blocking:
- the statement covers less than its source does;
- it gives no proof route, and the source states the theorem without proof;
- eight Layer LPV.3 units are missing from the fingerprint record;
- the list of downstream consumers does not name the new use.

Nothing is left for a human to decide.

## C01 — §3.11 covers only finite fields and henselian traits with finite residue field, but Kerz–Saito's Theorem 3.2 holds over every perfect field and every excellent henselian discrete valuation ring with perfect residue field

A section added to a supplier should be as general as the supplier would state it. As written, 3.11 covers only the case its consumer needs, so a later user working over an infinite perfect field finds nothing in it. The source is more general:
- Kerz–Saito's §2 sets out two cases (p. 10): S the spectrum of a perfect field, or of a henselian discrete valuation ring with perfect residue field.
- Their §1 adds the standing hypothesis that S is a field or an excellent Dedekind scheme (p. 6).
- Theorem 3.2 (p. 14) is stated in that setting.

The extra cases would cost little. Over an infinite perfect field, once `L^{⊗N}` is very ample, a general member is transverse to each of the finitely many strata, by the Bertini theorem of SchemeAndStackFoundations §4.13 applied stratum by stratum.

The repair would be to the first sentence (line 2628): "Let S be the spectrum of a perfect field or of an excellent henselian discrete valuation ring with perfect residue field". The finite cases, which LogicAndDefinabilityInNumberTheoryPartII §§1.3–1.4 use, could then be named as the ones it needs.

## C02 — §3.11 gives no proof route, and its only source states the theorem without proof

Someone implementing 3.11 gets neither a route nor a text that proves it. Kerz–Saito introduce Theorem 3.2 (p. 14) as a Bertini theorem due to Poonen, Gabber and Jannsen–Saito (their references [P], [Ga], [JS3]), and Lemma 3.3 follows directly with no proof in between. The trait case is Jannsen–Saito's *Bertini theorems and Lefschetz pencils over discrete valuation rings, with applications to higher class field theory*.

A proof sketch would name the route:
- **Finite field.** Apply Poonen's Bertini theorem over a finite field to the strata of `Y` and of the reduced special fibre.
- **Flat trait case.** Lift over the base a good section of the special fibre. The locus where `Z` fails to be regular, or `Y ∪ Z` fails to be admissible, is closed. Since `X` is proper over S, that locus is empty once it misses the special fibre.

Its *Needs:* line would then add Poonen 2004 (already in the references) and the trait-case source, with their locators. Alternatively, the sentence that the first theorem of 3.10 uses ("taken from the source and not derived in this section"), together with the primary sources, would do.

## C03 — Eight units of Layer LPV.3 whose fingerprints change are missing from the fingerprint record

The sentence added to the Layer LPV.3 Dependencies (line 2661) is part of the fingerprint of the layer and of each of its sections. So the layer itself, 3.1–3.6 and 3.10 all change fingerprint. The record `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` has no entry for this roadmap, as the description itself says, and the goals workflow fails while these units are unclassified.

To repair, run `tauceti-roadmap fingerprints --pr 7211 --kinds FILE`. For 3.1–3.6 and 3.10 the change is editorial, because the added sentence concerns 3.11 alone. The kind for the layer's own entry is the author's to decide: it is strengthened if the layer's fingerprint covers 3.11's new statement.

## C04 — The list of downstream consumers does not say that LogicAndDefinabilityInNumberTheoryPartII uses 3.11

A reader of 3.11 cannot see who depends on it. Its consumer's §§1.3 and 1.4 cite it on their *Needs:* lines and in their supplier contract. The fix is to add a sentence to the end of the existing entry (line 4570), such as "Its §§1.3–1.4 use Kerz–Saito's Bertini theorem of 3.11."

## N01 — §3.11 writes its mathematics as plain text where the rest of the README uses code spans

The symbols S, X, T, Y, L, Z and N are plain text, and `L^{⊗N}` has a TeX-style brace superscript outside a code span (line 2634). The rest of the README puts symbols in code spans. Backticks would match: `S`, `L^{⊗N}`, `Y ∪ Z`.

## N02 — The new supplier item and the new reference render their whole lists loose

The new supplier item (line 4830) and the new reference (line 4899) each follow the old blank line that closes their list. The blank line between items makes Markdown render the whole list as loose, with paragraph spacing. Putting each new item directly under the list's last old item, before that blank line, would keep the lists tight.

## N03 — Untouched text: README, "Scope and ownership", line 4612

`TauCeti.inertiaSubgroup` is taken from Tau Ceti there, but "From Tau Ceti" lists only `TauCeti.inertiaTameCharacter`. An entry would fix it: `TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`, the subgroup of the absolute Galois group that fixes the maximal unramified extension. This is the previous review's format note, on a line this change does not touch.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.11: positive relative dimension over the image `T` | `Spec 𝔽_{q²}` over `𝔽_q`; `ℙ¹_{ℤ_p}`; `ℙ¹_{𝔽_p}` in the closed fibre | KS: `dim_S X = trdeg(k(X)/k(T)) + dim T > dim T` iff trdeg `> 0`; first excluded (no ample divisor), others trdeg 1 | agree | none |
| 3.11: admissibility | `X` flat over a trait; `X` inside the closed fibre | KS Def. 2.2: flat components of `Y` with `X^{fl}_{s,red}` SNC; non-flat `X`: `X^{fl} = ∅`, vacuous. README: same, "no extra condition" | agree | none |
| 3.11: conclusion | `ℙ¹_{𝔽₂}`, `Y = {0, ∞}`, `L = O(1)`, `N = 1`; `ℙ¹_{ℤ_p}`, `Y = ∅` | `Z = V(x + y)`: `Y ∪ Z` three reduced rational points, SNC, `Z` regular ample. `V(x − a y)` over `ℤ_p` meets `X_s` transversally in one point | agree with Thm 3.2 and Def. 3.1(2) | none |
| 3.11: "every sufficiently large N" | Poonen 2004 Thm 3.1 surfaces in `ℙ³_{𝔽_q}` (3.10's Check), `Y = ∅`, `L = O(1)` | no smooth section of degree `≤ e`, so `N₀ > e` depends on `X`; 3.11 fixes `X, Y, L` before `N` | agree | none |
| 3.11: base | `𝔽_q`; `ℤ_p`; `𝔽_q[[t]]`; infinite perfect `k`; imperfect `𝔽_p(t)` | KS §§1–2: all but the imperfect field; README: the first three only | narrower than source | C01 |
| 3.11: locator | KS arXiv v3 pp. 10–14 | Def. 2.1 p. 10, 2.2 pp. 10–11, 2.4–2.5 p. 11, 3.1 and Thm 3.2 p. 14; printed numbers equal page positions | agree | none |
| added list lines 2661, 4830–4831 | the four cited sections on main | 0.21 excellent rings and schemes; 4.13 `IsRegular`; 4.17 SNC on a Noetherian regular `X`; StableReduction 2.5 `L^⊗n`, relative ampleness | true, only 3.11's needs | none |
| reference 4899–4900 | Numdam record; arXiv listing | Publ. Math. IHÉS 115 (2012), 123–183; arXiv v3 dated 6 Dec 2011 | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.11 | SchemeAndStackFoundations §0.21 | yes, on main (`### 0.21 Regular maps, G-rings, J-2 rings, excellent rings and schemes`) | yes | excellent rings and schemes, for the henselian trait |
| 3.11 | SchemeAndStackFoundations §4.13 | yes, on main | yes | `IsRegular` for `X` and for the divisor |
| 3.11 | SchemeAndStackFoundations §4.17 | yes, on main | yes | SNC on any Noetherian regular scheme (strata regular of codimension `|J|`), so traits are covered |
| 3.11 | StableReduction §2.5 | yes, on main | yes | tensor powers, relative ampleness, projective morphisms over a general base |
| Layer LPV.3 Dependencies; supplier list | the same four | yes | yes | lines 2661 and 4830–4831 |

- Source locators checked against the text: 7 in Kerz–Saito (§1 p. 6; §2 setting p. 10; Defs. 2.1, 2.2, 2.4, 2.5, 3.1; Thm 3.2 p. 14; its use in Lemma 3.3 and Thm 6.2); venue verified on Numdam. None of the fifteen sampled targets lies in a changed or affected passage.
- Library declarations opened: none needed (`Suggested.lean` is unchanged; 3.11, like 3.10, has no signature there).
- Cross-roadmap citations resolved: 4 on main. The consumer's citations of 3.11 (LogicAndDefinabilityInNumberTheoryPartII §§1.3 and 1.4 and its contract) were read at this head; their bases (finite field, and excellent henselian trait with finite residue field) are covered.
- Record comparison with the merge base: 9 layers before and after; 0 headings removed and 1 added (3.11, the next free id after 3.10); 0 lines removed.
- Automatic checks: dependency check `depcheck: 57 roadmaps, 206 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s) against 18206f1ca23f`; the TeX-superscript hit is N01.
- Elaboration of `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/Suggested.lean`: five `sorry` warnings and nothing else.
- Previous review (of another pull request's head): no finding and no small correction; its format note stands as N03.
- Pull request text against the head: "§§1.3–1.4 use its new §3.11, Kerz–Saito's Bertini theorem over the base" and "appended to their respective layers" hold; the missing Layer LPV.3 classification is stated.

Overlap check: read EtaleDualityAndPerverseSheaves, EtaleDualityAndPerverseSheavesPartII, EtaleCohomologyFoundations, DeligneWeightsAndPurity, WeightsInEtaleCohomology and LefschetzPencilsAndVanishingCyclesPartII. None of them states Kerz–Saito's Bertini theorem or a finite-field or trait Bertini theorem with a normal-crossings boundary; their Bertini lemmas (Katz's, generic Bertini curves) are different statements. Nothing shared. The only other open head that mentions the statement (LogicAndDefinabilityInNumberTheoryPartII in another pull request) still requests it and owns nothing.

Source independence: changed passages only: 4 passages of 3.11 compared with 1 source (Kerz–Saito Defs. 2.1, 2.2, 3.1(2), Thm 3.2); the longest shared run is 5 words of forced terminology ("is a simple normal crossing(s) divisor"); largest share Kerz–Saito, 1 of 1 new locator; arrangement not compared (no layer added, removed or reordered).

Research link: Layers LPV.0–LPV.5 are the nearby-cycle and Lefschetz-pencil theory of SGA 7 (1972–73) behind Deligne's Weil I (1974) and Weil II (1980), which DeligneWeightsAndPurity consumes. The added 3.11 is the Bertini input of Kerz–Saito's (2012) proof of Kato's cohomological Hasse principle (their Lemma 3.3 and Theorem 6.2). Sources: README summary and references; Kerz–Saito pp. 14, 33.

Scope: mainstream mathematics — the added 3.11 is Kerz–Saito, Theorem 3.2, Publ. Math. IHÉS 115 (2012), 123–183, venue verified on Numdam. The headline targets rest on SGA 7 (Springer LNM 288, 340) and Deligne's Weil I–II (Publ. Math. IHÉS 43, 52), as accepted on main. No cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- **Misprint** in kerz_saito at Definition 2.5, p. 11: the source numbers two consecutive items (3), the category of log-pairs and the fibre sequence; the second should be (4), and the following one (5); affects nothing.

## For the human reviewers

- none
