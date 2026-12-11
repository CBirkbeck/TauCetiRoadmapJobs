# Review of StableReductionPartII (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `88b1f7a`. The folder is unchanged since the previous review, so I re-examined its one finding against the supplier's text, and re-checked both gap closures, the sources they rest on, the supplier order, the overlap with open pull requests and the elaboration. Accepted: the citation of FaltingsFinitenessAndIsogenyTheorems §R28.5.14 for Torelli uniqueness is sound, because that section writes the three facts out and the supplier's own contract list records that it owns them; what remains of the earlier finding is a small correction. There are four small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The Torelli uniqueness that §§4.4, 6.6 and 6.14 use is stated in FaltingsFinitenessAndIsogenyTheorems §R28.5.14 only inside its proof route

The previous review raised this as a blocking finding; the text is unchanged, and I hold it as a small correction instead. The three facts used here (two strong-Torelli triples with the same sign are equal; opposite signs occur only on a hyperelliptic curve; an automorphism acting trivially on the Jacobian is the identity) are each written out in §R28.5.14 with their hypotheses (`g ≥ 2`, over `k̄`), under the sentence "This target owns the rest", and the supplier's own list of contracts says "R28.5.14 adds the uniqueness of `(α, ε, c)` and the descent to a perfect field" (`TauCetiRoadmap/FaltingsFinitenessAndIsogenyTheorems/README.md`, lines 2490–2491). So the supplier does own them, and the contract here says truthfully that they are "the *Uniqueness* step of its proof route" (line 7349). They also match Milne, Theorem 12.1(b), pp. 38–39. Moreover the descent step of rational Torelli needs the uniqueness of `α` on any route from §B4.1, so the facts are not incidental to that section.

What a reader loses is small: the headline sentence of §R28.5.14 is rational Torelli, followed by "Only injectivity … is used", so someone tracking that section by its headline would not see that this roadmap depends on the uniqueness. Would the author consider a supplier unit at the end of Layer R28.5 stating Milne's Theorem 12.1(b) and its two consequences as a statement of their own, and citing that unit here? It is not required for acceptance.

## C02 — §6.19 uses AbelianSchemesAndArithmeticModuliPartII §B4.1 in its proof route but does not list it

The changed proof route of §6.19 (line 6805) derives finite smooth Torelli fibres from "the strong Torelli of AbelianSchemesAndArithmeticModuliPartII §B4.1". Its *Needs* line (line 6811) names JacobianChallengePartII §§1.1–1.4 but not §B4.1, and the §B4.1 contract paragraph (line 7383) says "Used by §§6.6 and 6.14". The dependency reaches §6.19 only through §6.14. Add §B4.1 to the *Needs* of §6.19 and §6.19 to that "Used by" list.

## C03 — Open pull requests #4172 and #4628 conflict with this change in this README, and no order is stated

A trial merge of this head with the head of #4172 conflicts in `TauCetiRoadmap/StableReductionPartII/README.md`: #4172 rewrites the Layer 6 Dependencies line to which this change appends FaltingsFinitenessAndIsogenyTheorems §R28.5.14. The head of #4628 conflicts in the same file. (#4186, #4189, #4349, #4355, #4396 and #4629 are reported as conflicting too; I trial-merged only the two.) The edits are compatible in content, but whichever merges second must keep both. A sentence in the description saying which is rebased on which would settle it.

## C04 — Twenty-five supplier gaps inherited from `main` remain declared

Twenty-five `gap:` declarations that this README already had on `main` remain, for example `gap:cm-duality-arbitrary-base`, which the changed sentences of §§1.2–1.3 still cite. This pull request did not introduce them and they do not block. The repair is as for any gap: state each in its supplier as a new unit at the end of the relevant layer and cite it, or state it here if it is special to this roadmap.

## N01 — Untouched text: `Suggested.lean`, the stable-reflexivity definitions (lines 87–115), use an `Ext` that the pinned Mathlib has deprecated

The file elaborates with four deprecation warnings ("`Ext` has been deprecated: Use `Abelian.Ext`", lines 87, 89, 113, 115) besides the five `sorry` warnings. No statement is affected. When the file is next revised, the Ext-vanishing clauses could be restated through `CategoryTheory.Abelian.Ext`.

<details><summary>What was checked</summary>

- Previous review (head `bcc3230`): R01 (the §R28.5.14 citation) is not repaired, the folder being unchanged; it is held as C01 above, for the reasons given there. Its C01, C02, C03 and N01 are unchanged and appear as C02, C03, C04 and N01.
- Checks: the supplier-order check (every supplier earlier in the merge order, no two roadmaps citing each other) read 28 roadmaps and 137 citation edges and found no problem. Elaboration of `Suggested.lean` exits 0 with five `sorry` warnings and the four deprecation warnings of N01; the file is unchanged by this pull request.
- Seeded sample: none of the fifteen seeded targets (§§2.14–2.204, 3.3, 4.3) lies in a changed or affected passage. The locators of the changed passages were checked instead: Deligne–Mumford, Theorem 1.2, p. 77; Milne, Theorem 12.1(a)–(b), pp. 38–39, and Corollary 12.2, p. 39.
- The pull request's text: its sentence that `gap:strong-torelli-faithfulness` is closed on AbelianSchemesAndArithmeticModuliPartII §B4.1 and FaltingsFinitenessAndIsogenyTheorems §R28.5.14, and its table row for StableReduction §8.8, agree with this head.
- Not verifiable: none in the changed passages.

</details>

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | StableReduction §8.8 | head, heading 8.8 | yes: `H¹(ω^n)=0` for n≥2, `ω³` very ample, any characteristic, reducible curves and self-nodes | added by this pull request; agrees with dm Thm 1.2 |
| §1.2 | EnhancedDerivedSheaves §E1.9 | head | exists; item unchanged from main | |
| §1.2 | StableReduction Layers 2, 3; AlgebraicModuliForArithmeticGeometry §§7.2–7.3, 7.6, 1.1–1.7; SchemeAndStackFoundations §§0.9, 5.4 | main | exist; items unchanged | |
| §1.3 | StableReduction §8.8 | head | yes: very ampleness of `ω³` | |
| §1.3 | StableReduction Layers 2, 3, 8; AlgebraicModuliForArithmeticGeometry §§1.1–1.7 | main | exist; items unchanged | |
| §4.4 | FaltingsFinitenessAndIsogenyTheorems §R28.5.14 | main, heading R28.5.14 | yes: "an automorphism acting trivially on `J` is the identity", g≥2, over `k̄` | in the proof route, owned per its contract list: C01 |
| §4.4 | AbelianSchemesAndArithmeticModuli §A6.18; PELModuli §§M6.9–M6.10; StableReduction Layer 3; JacobianChallenge Layer D | main | exist; items unchanged | |
| §6.6 | AbelianSchemesAndArithmeticModuliPartII §B4.1 | main, heading B4.1 | yes: "Retain the stronger map statement", algebraically closed k, g≥2 | |
| §6.6 | FaltingsFinitenessAndIsogenyTheorems §R28.5.14 | main | yes: same-sign uniqueness, opposite signs only hyperelliptic, no −1 automorphism on a nonhyperelliptic curve | C01 |
| §6.6 | JacobianChallenge Layer D | main | exists; unchanged | |
| §6.14 | AbelianSchemesAndArithmeticModuliPartII §B4.1 | main | yes | |
| §6.14 | FaltingsFinitenessAndIsogenyTheorems §R28.5.14 | main | yes, as for §6.6 | C01 |
| §6.14 | JacobianChallengePartII §§1.1–1.4 | main | yes: relative Jacobian, base change, canonical polarization | |
| §6.19 (route) | AbelianSchemesAndArithmeticModuliPartII §B4.1 | main | yes | absent from the *Needs* of §6.19: C02 |
| §6.19 | JacobianChallengePartII §§1.1–1.4 | head, headings 1.1–1.4 (unchanged from main; this pull request only appends §2.8 there) | yes: `Pic⁰` proper (1.1), the relative Jacobian (1.2), base change for every `T → S` including infinitesimal ones (1.3), the canonical principal polarization (1.4) | in the *Needs* of §6.19 |

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.2 / StableReduction §8.8: `ω³` very ample, `H¹(ω^n)=0`, n≥2 | g=2; n=1; rational bridge | g=2: deg 6, `h⁰=6+1−2=5`, image in ℙ⁴ (README: same). n=1: `h¹(ω)=h⁰(O)=1`. Bridge E: `deg ω|_E=−2+2=0`, contracted | Holds; stability and n≥2 needed |
| §1.3 rank, degree, Hilbert polynomial | general g; g=2, t=1 | `χ(ω^{3t})=3t(2g−2)+1−g=(6t−1)(g−1)`; rank `5g−5`; g=2: 5 | Holds |
| §4.4 rigidity of full level | genus 2 with ι; N=2 and N=3 | ι acts as −1 on J; on J[2], −1=+1 (not rigid); on J[3], −1≠+1 | Holds; N≥3 needed |
| §6.6 new sentence: ι induces −1 | `Q+ιQ ∼ P+ιP` (fibres of C→ℙ¹) | `ι_*[Q−P]=[ιQ−ιP]=−[Q−P]`; no characteristic assumption used | Holds |
| §6.14 fibres of τ_N | nonhyperelliptic genus 3, N=3; genus 2; char 2, N odd | no σ with `σ_*=−1`, so `(C,α)≇(C,−α)`: 2 points. Genus 2: ι identifies them: 1 point. Char 2: −1≠1 on `(ℤ/3)^{2g}` | Holds |
| Faithfulness from §R28.5.14 uniqueness | `C=C′`, `β=id`, `P=P′`, σ trivial on J | `f_P∘σ=f_P+[σP−P]`: triples `(σ,+,c)` and `(id,+,0)` share the sign, so `σ=id` | Holds for g≥2 |
| No −1 automorphism (nonhyperelliptic) | σ with `σ_*=−1` | `f_P∘σ=−f_P+c` against `(id,+,0)`: opposite signs, so C is hyperelliptic | Holds |
| §B4.1 contract: `j′∘α=εβ∘j+c` | Milne Thm 12.1(a) | both sides map `C→Jac(C′)`; Milne (a) gives α, the sign and c over algebraically closed k | Holds |
| §6.19 route | isotrivial family over 𝔸¹ | Torelli fibres finite on the smooth locus; isotrivial: h constant, not generically finite (README agrees) | Holds; C02 |

- Source locators checked against the text: 3 (dm Theorem 1.2, p. 77, dm line 105; milne Theorem 12.1(a)–(b), pp. 38–39, milne lines 1713–1764; milne Corollary 12.2, p. 39, milne line 1765).
- Library declarations: neither pinned library has a Torelli statement (searched both for the word); the deprecated `Ext` of N01 is reported by the elaboration itself.
- Cross-roadmap citations resolved: 14 rows above; StableReduction §8.8 at this head, the rest on main. FaltingsFinitenessAndIsogenyTheorems §R28.5.14 is identical at this head and on main.
- Supplier order: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`. StableReduction, FaltingsFinitenessAndIsogenyTheorems and AbelianSchemesAndArithmeticModuliPartII do not cite this roadmap.
- Elaboration: exit 0; 5 `sorry` and 4 deprecation warnings; `Suggested.lean` unchanged, its 13 elaborated signatures lose no binder.
- Record: the head removes or retitles no layer or item of the README at the merge base; no Lean declaration is removed or added.
- Overlap: trial merges with the heads of #4172 and #4628 both conflict in this README (C03).
- Downstream-use check: not required in a review of the change; no headline statement changed.

Overlap check: read JacobianChallengePartII, FunctionFieldArithmeticPartII, MotivicStructuresInModuliOfCurves; nothing shared with the changed text. MotivicStructuresInModuliOfCurves defers full-level Torelli to this roadmap (§§6.3, 6.12, 6.17) and owns only the genus-two identification of `M₂^{ct}` with `A₂`. The results-and-headings list is empty, and no id this README cites is dropped by an open pull request.

Source independence: changed passages only; 8 passages compared with 2 sources (dm Theorem 1.2 and its proof, p. 77; milne Theorem 12.1 and its proof, pp. 38–39): the §§1.2–1.3 route sentences, the §6.6 and §6.14 routes, the §B4.1, §R28.5.14 and §8.8 contract paragraphs and the Scope bullet. None shared beyond forced formulae. Among the changed passages' locators dm and milne have 2 each. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 6's full-level Torelli fibres and the nef and big Hodge line under maximal variation are inputs that Dimitrov–Gao–Habegger (2020, §6.1) and Yuan (2024) use for uniform Mordell–Lang and Bogomolov; Layers 1–5 build the Deligne–Mumford (1969) and Knudsen (1983) foundations of `M̄_{g,n}`. Basis: the README's summary and sources dgh, yuan-author-http.

## Not verifiable

- None in the changed passages. `blr-relative-picard-LwkQQl` and `mc6-fc1990` are settled as uncertified and lie outside them.

Automatic checks set aside as false positives: the check that the Lean files build with `sorry` as the only warning reported four hits, all the deprecation warning "`Ext` has been deprecated: Use `Abelian.Ext`" at lines 87, 89, 113 and 115 of `TauCetiRoadmap/StableReductionPartII/Suggested.lean`. The build does not fail: the module compiles and elaboration exits 0, with no error. These are warnings on a name the pinned Mathlib still provides, in text this pull request does not touch, and no statement changes meaning; they are recorded as the format note N01 for a later revision.

## Source issues

- none

## For the human reviewers

- none
