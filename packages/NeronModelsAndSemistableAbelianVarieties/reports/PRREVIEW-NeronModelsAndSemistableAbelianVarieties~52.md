# Review of NeronModelsAndSemistableAbelianVarieties (pull request #8864 at f01f9a3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 29 lines changed since `f679ba1`: accepted, with no finding. The widened base of §6.16 (local rings G-rings), its two new supplier citations and the three list entries were checked against the suppliers and the pinned Tau Ceti and hold; three of the previous review's four small corrections are repaired. Two small corrections and two format notes remain, none blocking, and nothing is left for a human to decide.

## C01 — The description's count of files changed outside the new roadmap's folder leaves out the fingerprint-change record

The description says "outside the roadmap's folder the diff changes only the supplier additions named above (five files)". At this head six files change outside `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/`: the five supplier files and `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml`, which classifies the 22 fingerprint changes of this roadmap's Layer 6 and §§6.0–6.15. The text would be right as "… only the supplier additions named above (five files) and the fingerprint-change record `goals/fingerprint-changes/GaloisActionOnEtaleCohomology-587d8633.toml`".

## C02 — The number SchemeAndStackFoundations §2.27, cited four times for §6.16, is also added by two pull requests that merge first

At this head §2.27 is "Cohomology of henselian local rings with arbitrary coefficients"; #7685 and #8268 each add a different §2.27 to that roadmap. The second to merge renumbers its addition and its citations: here the route and the *Needs:* line of §6.16 (lines 4152 and 4167), the sentence of Layer 6's Dependencies (line 4202) and the contract paragraph (line 4782). The description now says exactly this, so nothing is asked before the rebase.

## N01 — The heading of §6.16 names a narrower base than its statement

The heading reads "over a Dedekind scheme of finite type over `ℤ`", while the statement now takes any integral regular scheme of dimension one whose local rings are G-rings. The heading may stay (DivisorClassesOnSurfacesOverFiniteFieldsPartIII quotes it); a clause in the first sentence, or a Check on a base not of finite type over `ℤ` (for `B = Spec R`, `R` a complete discrete valuation ring, both groups are `0`: the first by SchemeAndStackFoundations §2.27, the second because `K_v = K`), would show the wider case is meant.

## N02 — A negative control would show that the direct image cannot be replaced by a model

Carried from the previous review: for `𝔾_(m,B)` in place of `η_*𝔾_m` and `B` a projective curve over a finite field, `H¹(B, 𝔾_m) = Pic B ≠ 0` maps to `H¹(Spec K, 𝔾_m) = 0`, so injectivity fails.

## Previous findings

The previous report had no finding (R); its small corrections and format note, at this head:

- C01 (§2.27 collision) — not repairable before the rebase: the description now names the two pull requests and every citation that follows the renumbering; written again as C02.
- C02 (Layer 6 lists) — repaired: "Section 6.16 also uses SchemeAndStackFoundations §§0.13–0.15, 0.21, 0.31, 2.2, 2.15 and 2.27 …" in Dependencies; a contract paragraph; a consumer entry for DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§2.1 and 2.3.
- C03 (separatedness clause) — repaired: "Smoothness of `A` does not enter."
- C04 (base wider than finite type over `ℤ`) — repaired: "an integral regular scheme of dimension one whose local rings are G-rings, for instance one of finite type over `ℤ` (SchemeAndStackFoundations §0.21)"; the heading is N01.
- N01 (negative control) — not added; N02.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier or library | Result |
|---|---|---|---|---|
| 6.16, widened base | `B = Spec R`, `R` a complete DVR | first group: classes of `H¹(R, η_*A)` trivial at `κ` = `0`; second: classes trivial over `K_v = K` = `0` | §2.27: restriction to the closed point is an isomorphism for henselian local `R` | agree |
| 6.16, "for instance one of finite type over `ℤ`" | `O_v = ℤ_(p)`; `𝔽_p[t]_(t)` | local rings of a finite-type `ℤ`-scheme are G-rings | §0.21: *IsGRing.of_finiteType*, `ℤ` a G-ring (`excellent_examples`), Tau Ceti instance `IsGRing.localization` | holds |
| 6.16 step "`O^h_v` is a G-ring and `O^h_v → Ô_v` is regular" | `O_v` a G-ring DVR, `I = m_v` | G-ring by henselization; completion map along `m_v O^h_v` regular; target is `Ô_v` | §0.31: *IsGRing.henselization* and *IsGRing.regularAlgebraMap_adicCompletion_of_ideal* for every G-ring and ideal; `completionEquiv : AdicCompletion I R ≃ₐ[R] AdicCompletion (extended I) (algebra I)` | holds |
| 6.16 Popescu step after widening | `O^h_v`, `Ô_v` Noetherian | filtered colimit of smooth `O^h_v`-algebras | §0.15: regular map between Noetherian rings | holds |
| 6.16 without smoothness | `A = μ_p`, char `p` | étale sheaf of points `0`: all groups `0`, statement true | fppf `H¹(K, μ_p) = K^×/K^×p ≠ 0`, so the fppf clause needs smooth `A`, as written | holds |
| Layer 6 Dependencies sentence | ids listed against §6.16's *Needs:* | §§0.13–0.15, 0.21, 0.31, 2.2, 2.15, 2.27; `completionEquiv` | same eight ids and declaration on the *Needs:* line | agree |
| Consumer entry | DivisorClassesOnSurfacesOverFiniteFieldsPartIII | "its §§2.1 and 2.3" | that README cites §6.16 in 2.1 and 2.3 (and in its contract lists) | agree |

Rows for the untouched statements stand as in the previous review, of `f679ba1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.16 | SchemeAndStackFoundations §0.13 | yes, on `main` | yes: *henselization_recognition* | |
| 6.16 | SchemeAndStackFoundations §0.14 | yes, on `main` | yes: *henselian_smooth_lifting* | |
| 6.16 | SchemeAndStackFoundations §0.15 | yes, on `main` | yes: `popescu_desingularization`, Noetherian rings | |
| 6.16 | SchemeAndStackFoundations §0.21 | yes, on `main` | yes: `IsGRing`, *IsGRing.of_finiteType*, `excellent_examples` | new citation |
| 6.16 | SchemeAndStackFoundations §0.31 | yes, on `main` | yes: G-ring under henselization; completion map of a G-ring regular along any ideal | now used in its G-ring form |
| 6.16 | SchemeAndStackFoundations §2.2 | yes, on `main` | yes: Leray five-term sequence | |
| 6.16 | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: `etale_cohomology_limits` | |
| 6.16 | SchemeAndStackFoundations §2.27 | yes, added by this pull request | yes: isomorphism for every abelian sheaf, no torsion hypothesis | number collides (C02); its text is unchanged in this round |

- Source locators: the change adds none; the three Milne locators stand as verified at `f679ba1`. No target of the seeded sample lies in a changed or affected passage.
- Library declarations opened at the pin: 1, `TauCeti.Henselization.completionEquiv` (`TauCeti/RingTheory/Henselization/Quotient.lean`).
- Cross-roadmap citations resolved: 8 (table), and the consumer's citations of §6.16.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 164 roadmaps, 896 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (unchanged): `sorry` warnings at lines 68, 83, 112, 124 only. No change outside the pull request's own folders and record.
- Fingerprints: 22 units of this folder (Layer 6, §§6.0–6.15) recorded and read as `editorial`; the only change to each is the sentence of Layer 6's Dependencies naming §6.16's suppliers, which asks nothing more of them. §6.16 is not on the base.
- Record: 6 layers at the merge base, 6 at the head; 57 insertions, 0 deletions against the base.
- Pull request text: the description states the supplier addition, the three list entries, the fingerprint changes and the §2.27 renumbering as the head has them; one count is off (C01).
- Filed text: none found.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared.

Source independence: changed passages only; the 4 changed passages of §6.16 and the 3 list entries cite no source of their own and were compared with SchemeAndStackFoundations §§0.21 and 0.31, none shared; the Milne passages were not compared again. No layer added, removed or reordered, so contents not compared.

Research link: Layers 1–3 are the Néron-model and semistable-reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and SGA 7 IX (1972) that Mazur (1977) uses in 6.4a–6.4c; §6.16 is the localization description of Ш (Milne, ADT, II Lemma 5.5, III Proposition 9.2) on which finiteness of Ш over global function fields builds. Rests on the README and Milne's text.

Scope: mainstream mathematics — Néron models: Bosch–Lütkebohmert–Raynaud (Springer, 1990), SGA 7 I (LNM 288, Springer, 1972), from the README's references; §6.16's abelian-variety case: Milne, Arithmetic Duality Theorems (Academic Press 1986; 2nd ed. 2006), II Lemma 5.5, III Proposition 9.2, venue read on its copyright page. No cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
