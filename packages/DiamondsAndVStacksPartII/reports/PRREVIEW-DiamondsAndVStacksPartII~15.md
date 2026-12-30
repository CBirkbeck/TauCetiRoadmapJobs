# Review of DiamondsAndVStacksPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 67 changed lines since `5ec944d`, with no finding. The README's only change is the renumbering of its SchemeAndStackFoundations citations from §§0.32–0.34 to §§0.36–0.38, which follows the ids `main` has taken; every one of the citations resolves at this head to the section meant, and the description now names the same ids, so the previous small correction is repaired. There are no small corrections and no format notes; the two notes for a human on the References are unchanged.

## Previous findings

The previous report, of `5ec944d`, had no finding (no R0n) and no format note. Its one small correction:

- C01 — repaired: `main` has §§0.32–0.35 of SchemeAndStackFoundations; this head adds "0.36 G-rings under strict henselization", 0.37 and 0.38 after them, the README cites §§0.36–0.38 throughout, and the description says "§0.36 … §0.37 … §0.38" without #7690.

## Verified sound

**Adversarial pass** (statement | instances | values on each side | result | change). The diff changes no statement of this roadmap; the rows are for the statements its changed citations name.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| SchemeAndStackFoundations §0.36, as D10.11 (3) uses it: R a noetherian local G-ring ⇒ R^sh a G-ring | R = k a field; R = ℤ_p | k^sep is a field, a G-ring; ℤ_p^sh → W(𝔽̄_p): generic fibre a characteristic-0 field extension, closed fibre 𝔽̄_p, both geometrically regular | holds; STACKS line 5992 (Lemma 15.51.8, Tag 07QR) states it for R^h and R^sh | none |
| §0.37, as D11.20 uses it: one preimage over each closed point ⇒ universally injective, k algebraically closed | Spec k[t] → Spec k[t^p]; normalization of the node, char ≠ 2; Spec ℂ → Spec ℝ | 1 point per closed fibre, diagonal surjective; 2 points over the node; ℂ ⊗_ℝ ℂ ≅ ℂ × ℂ has 2 points although one closed-point preimage | true; algebraic closedness needed, and D11.20 assumes k algebraically closed | none |
| §0.38 (ii), (iv), as D11.20 cites them | A = k[t², t³]; ℓ^ℓ a = b^ℓ with x = b/ℓ | a = t², b = t³: a³ = t⁶ = b², c = t ∉ A, square–cube fails; x^ℓ = a and ℓx = b, so the two prime conditions translate into each other when ℓ is a nonzerodivisor | (iv) consistent; cusp excluded as it should be | none |
| D10.13: "Absolute weak normality (AGLR Definition 2.12) … are those of SchemeAndStackFoundations §0.38" | AGLR line 671–673 beside §0.38's definition | both: seminormal, and for every prime ℓ and ℓ^ℓ a = b^ℓ a unique c with a = c^ℓ, b = ℓc | same object | none |
| Description's counts | the record file at this head | 48 section entries, all strengthened; 85 roadmap entries, editorial, 2422 sections; 2422 + 48 = 2470; 86 roadmaps named | as the description says | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

**Supplier citations of the changed passages.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D10.11 | SchemeAndStackFoundations §0.36 | yes, at this head, "0.36 G-rings under strict henselization" | yes: R^sh of a noetherian local G-ring is a G-ring, so normality passes to (R^sh)^∧ | `main` ends at §0.35; no clash |
| D10.13 | SchemeAndStackFoundations §0.38 | yes, at this head, "0.38 Weakly normal and absolutely weakly normal rings" | yes: the definitions, X^awn with its universal property, (iii) finiteness, (v) regular maps | — |
| D11.20 | SchemeAndStackFoundations §0.38 | yes | yes: (ii) and (iv) give that a finite birational universal homeomorphism onto a weakly normal ℤ-torsion-free noetherian scheme is an isomorphism | — |
| D11.20 | SchemeAndStackFoundations §0.37 | yes, "0.37 Universal injectivity tested at closed points" | yes: finite surjective with one preimage over closed points, k algebraically closed, is a universal homeomorphism | — |
| D10.11, D10.13, D11.20 | SchemeAndStackFoundations §0.21 | yes, on `main` | yes | unchanged |
| D10.11 | DiamondsAndVStacks D6.9 | yes, on `main`, "D6.9 Seminormal rigid full faithfulness" | yes: the diamond functor is fully faithful on seminormal rigid varieties over a fixed field; the generic fibres are normal (D10.3) | unchanged |
| D10.11 | DiamondsAndVStacks D6.7 | yes, on `main`, "D6.7 The integral Galois quotient" | yes: Spd O_C → Spd O_K is a v-cover, used for the surjection Spd Ŏ → Spd O_E | unchanged |
| D10.11 | DiamondsAndVStacks D3.8 | yes, on `main`, "D3.8 Immersions, separated maps and 0-truncated maps" | yes: closed immersions and separated maps of v-stacks | unchanged |
| D10.11 | AdicSpacesPartIII F0.3 | yes, on `main`, "F0.3 formal schemes, ideals of definition and thickenings" | yes: the formal-scheme carrier and morphisms as compatible systems on thickenings | unchanged |
| D10.13 | DiamondsAndVStacks D6.9 | yes, on `main` | yes: fullness on the generic fibre needs a seminormal source, and A[1/π] is seminormal | unchanged |
| D10.13 | AdicSpacesPartIII F0.8 | yes, on `main`, "F0.8 morphisms and algebraization (formal GAGA)" | yes: formal morphisms between completions of proper schemes come from unique algebraic morphisms | unchanged; the Needs line reaches it through SchemeAndStackFoundations §4.10 |

- Source locators checked against the text: 2 in the changed passages (STACKS Tag 07QR at STACKS line 5992; AGLR Definition 2.12, printed p. 12, at AGLR line 671). The other targets of the seeded sample lie outside the changed passages and were not reopened.
- Library declarations opened at the pin: none; `Suggested.lean` is unchanged since `5ec944d` and its two elaborated signatures are as before.
- Cross-roadmap citations resolved: the 11 rows above; the headings of SchemeAndStackFoundations §§0.30–0.38 at this head and §§0.30–0.35 on `main`; AdicSpacesPartII R0.23 (`main` ends at R0.22), AdicSpacesPartIII R2.15 (`main` ends at R2.14), AdicSpacesPartIV R4.10 (on `main`); SchemeAndStackFoundations' own consumer sentence names D10.11, D10.13 and D11.20 with §§0.36–0.38, as this README cites them. The `§0.30` and `§0.32` of D10.15 are GeometricSatakeAndFusion GS0's and resolve there.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and is not raised. Dependency check output: `depcheck: 161 roadmaps, 1112 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean`; the only message is the `sorry` warning of the theorem at line 74.
- Changes outside the folder: beyond the 85 roadmap folders this pull request owns and its record file, the diff against `main` is empty. `PROGRESS.md` and `STATUS.md` of this folder changed since `5ec944d` only by the merge of `main` (generated text, not the pull request's).
- Pull request text: the title and the paragraph on this roadmap agree with the head (seven gaps closed, 0 `gap:` tokens left; §§0.36–0.38, R0.23, R2.15, D7.12; D7.3 strengthened; R4.10 in D9.7; R0.23 in D10.7). The two headings the change adds (D7.12 and the contract `From TauCetiRoadmap.AdicSpacesPartIV`) are named; no heading, layer or Lean declaration is removed.
- Two adders of one id: AdicSpacesPartII R0.23 is added by this pull request and by #9165; the second to merge renumbers its addition and its citations (the description says so).

Filed text: none found.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII; nothing shared. #6810 also changes this folder and merges cleanly with this head.

Source independence: changed passages only: 2 passages compared with 2 sources (STACKS, AGLR), none shared beyond a definition the mathematics forces; largest share GLE, 52 of 75 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used by Kisin–Pappas–Zhou (KPZ, 2024) for local models and by Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties; rests on the README Summary and AGLR §2.2.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Scholze–Weinstein, Annals of Mathematics Studies 207, Princeton University Press 2020; Gleason, Mathematische Annalen 391 (2024); Anschütz–Gleason–Lourenço–Richarz, Annals of Mathematics 204 (2026); venues verified in Crossref's records; no cited author is the pull request's author; D7.12 specialises SW20 §10.2.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made; the record's entries for this roadmap (D7.3 strengthened, the other 94 sections editorial) were read but not checked.

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`TauCetiRoadmap/DiamondsAndVStacksPartII/README.md`, References). This pull request does not change them.
- GLE and AGLR are cited in the References as arXiv preprints only; Crossref records them as Mathematische Annalen 391 (2024) and Annals of Mathematics 204 (2026). Whether the entries should carry the journal references is yours to decide.
