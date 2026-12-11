# Review of CongruenceSpectralGap (pull request #4856 at a1a2867)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `146eab3` (0 lines), so this round read the pull request's title and description against this head. What they say of this roadmap holds: the four contracts it closes are cited under the ids the new-units table lists, the counts of files and new units are right, and trial merges with the nine open pull requests that touch this README agree with the conflict sentences. No finding; one small correction (a supplier contract inherited from `main`) and two format notes carried over, none blocking. For the humans: the most-cited source (lrs95) is paywalled and was not compared, and an untouched reference links a third party's copy of rs96.

## C01 — One supplier contract inherited from `main` is still declared rather than cited

The contract paragraph for UnboundedOperators (README.md line 876) still asks that roadmap for the form-core and Rayleigh-infimum statement that §0.4 applies: for a densely defined closed nonnegative Hermitian form, the operator domain is a form core, and the operator-domain, form-domain and spectral Rayleigh infima agree on every nonzero reducing orthogonal complement. UnboundedOperators §4.7 (UO-D06, closed forms and the Friedrichs extension) does not state it, so an implementer of §0.4 has no section to cite. The text is as on `main` and this pull request does not touch it, so it does not block. The repair is the same as for the four contracts closed here: state it as a new section at the end of Layer 4 of UnboundedOperators and cite it from §0.4, or state it in this roadmap if it is judged special to it.

## N01 — README.md still cites sources by extraction line numbers in 30 lines

§2.0 (lines 327 and 329), the AL.3.6.4/AL.3.3.9 contract paragraph (line 908), the Conventions (line 25), §§0.2–0.4, 0.7, 1.2, 4.2a–4.2b and 5.3–5.5, three supplier-contract subsections and the References (lines 945–950) cite teschl, bms02, gj78, katz-gkm, laumon-swan and rs96 by "line N". A reader holding the published text cannot use these; the theorem, equation and page locators beside them are enough, so the "line N" parts can go. Unchanged since the previous review.

## N02 — §0.5 is realised at the pin and could name its declarations

The pinned Tau Ceti has `Set.clippedBottom` with `Set.clippedBottom_eq_sInf_insert`, `Set.clippedBottom_le_of_mem`, `Set.le_clippedBottom` and `Set.clippedBottom_empty` (in `TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/ClippedBottom.lean`): the definition, the three API facts and the first Check of §0.5. An `*In Tau Ceti:*` line after the statement of §0.5 would tie the README to them; the statement and Checks stay as they are. Unchanged since the previous review.

## Previous findings

- none: the previous report (of `146eab3`) had no finding (R) and no small correction. Its other remarks:
- N01 — not repaired: the 30 "line N" citations are unchanged (the README is byte-identical to `146eab3`); written again above.
- N02 — not repaired: §0.5 carries no *In Tau Ceti:* line; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 route: twisted epsilon at q is τ(χ)^d·q^(−ds), d=m² ↔ AutomorphicLFunctionsAndLocalFactors AL.3.3.10(iii)–(iv) | general m, π′=π^∨, χ_q(q)𝔤=q^(−1/2)τ(χ) | (q^(−1/2)τ)^(m²)·q^(m²(1/2−s)) = τ^(m²)·q^(−m²s) | agree | none |
| same | m=1, s=1/2; m=2, s=1/2 | abs(τ)·q^(−1/2)=√q·q^(−1/2)=1; q²·q^(−2)=1 | agree with AL.3.3.10's second Check | none |
| §2.0/§2.1 unramified transport "multiplies epsilon by χ(p^a)" ↔ AL.3.3.10(i) | η=χ_p unramified, η(p)=χ(p), exponent f=a | η(ϖ)^f·ε₀T^f = χ(p)^a·ε₀T^a = χ(p^a)·ε₀T^a | agree | none |
| Description: "each of those heads conflicts with this one there" (§2.0 *Needs:*; §2.1 for #4628, #4629) | three-way merge of this README, the merge-base README and the README at each of #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629, #2772 | one conflict each at line 348 (§2.0 *Needs:*) for the first six; two for #4628 and #4629 (§2.0 and §2.1 *Needs:*); #2772 merges cleanly | description true | none |
| Description: "README files (48) and six Lean files" | file list of the change against the merge base | 48 `README.md`, 6 `Suggested.lean`, in 48 folders, 0 files outside `TauCetiRoadmap/` | description true | none |
| Description: "82 new units in 23 supplier roadmaps" | sum of the new-units table | 23 rows; 3+2+3+14+11+1+5+1+1+8+7+2+1+2+4+1+1+1+1+7+2+2+2 = 82 | description true | none |
| Description: 94 closed = 88 citations + 6 consumer statements; 88 = 80 + 8 | arithmetic of the stated counts | 88+6=94; 80+8=88 | consistent | none |

The rows for the untouched statements stand as in the previous review, of `146eab3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5a | AutomorphicFormsOnReductiveGroups §4.7 | yes, "4.7 Principal-level Maass forms and the adelic Casimir" | yes, as earlier reviews read it | §4.7 unchanged since `146eab3` (that README gained §7.8 and list lines only) |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.9 | yes | yes, as earlier reviews read it | unchanged since `146eab3`; the Summary and Conventions now note that it is stated in characteristic zero, which covers ℚ_p |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.3.10 | yes | yes: parts (i), (ii), (iv) read this round; (i) covers ramified pairs, (iv) is for even χ of prime conductor q and unramified π_q | values in the table above |
| §2.0 | AutomorphicLFunctionsAndLocalFactors AL.3.6.4 | yes | yes, as earlier reviews read it | unchanged since `146eab3` |
| §2.1 | AutomorphicLFunctionsAndLocalFactors AL.3.9.7 | yes, "The Rankin–Selberg analytic card" | yes, as earlier reviews read it | unchanged since `146eab3`; #3027 adds another AL.3.9.7, which the description states |

- Change read: 0 lines in the folder since `146eab3`; against the merge base 38 lines of `README.md` (19 in, 19 out), no heading, layer or Lean declaration removed, retitled or added.
- Supplier READMEs changed since `146eab3`: AutomorphicFormsOnReductiveGroups (§7.8 added), AutomorphicLFunctionsAndLocalFactors (AL.3.1.4 added, two sentences of Summary and Conventions), AutomorphicSpectralTheory (§§0.52, 2.26, 2.27 added, a route in Layer 4): none is a section this roadmap cites. AdelicAlgebraicGroups and ArithmeticLocallySymmetricSpaces are unchanged.
- Pull request text: title and live description (158 lines, same head) read against the folder's change. The sentences that name this roadmap (its own conflict bullet, the #4628 and #4629 bullets) checked by nine trial merges; the new-units table lists §4.7, AL.3.3.9–AL.3.3.11, AL.3.6.4 and AL.3.9.7, all present under those ids at this head. No section, headline theorem or declaration of this roadmap is removed and no supplier is added or dropped, so nothing the text must state is missing. The description has no summary block.
- Cross-roadmap citations resolved: 5 (table above); the citation resolver lists none as found nowhere.
- Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: every check passed; one contract inherited from `main` stays declared (C01).
- Elaboration of `TauCetiRoadmap/CongruenceSpectralGap/Suggested.lean`: three `sorry` warnings only (lines 52, 63, 79).
- Source locators: none in changed lines (there are none); the sampled targets fall in no changed passage.

Overlap check: read AutomorphicSpectralTheory, SchrodingerOperatorsAndSpectralTypes and MaassForms as in the previous review; nothing changed in what they share with this roadmap. The principal-level isometry, its constant and its component action are owned by AutomorphicFormsOnReductiveGroups §4.7 and cited in §0.5a; the measure match with §0.1 and the closed-operator domains are owned here.

Source independence: changed passages only, 0 compared (the folder has no changed passage since `146eab3`). Largest share: lrs95, 28 of 82 source mentions above the References, uncertified with no text held. Contents not compared (no layer added, removed or reordered).

Research link: Layers 1–5 prove Luo–Rudnick–Sarnak's bound (lrs95, 1995), λ′₁(Γ)≥21/100 for congruence Γ, through the Gelbart–Jacquet adjoint lift (gj78, 1978), Rudnick–Sarnak's self-pair positivity (rs96, 1996) and Deligne's hyper-Kloosterman bound as Katz gives it (katz-gkm, 1988). This rests on the README's summary and References.

## Not verifiable

- lrs95 (uncertified, paywalled): the locators of §0.5 (Theorem 1.1 p.387, pp.389–390) and §3.3 (Lemma 3.1 p.396); both sentences are untouched.
- The description's count of 26 consumer roadmaps and its sentences about other roadmap folders of this pull request were not checked here; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- **Not tested.** lrs95 has the largest share of the locators (28 of 82 source mentions in `TauCetiRoadmap/CongruenceSpectralGap/README.md`). It is paywalled and recorded as uncertified, so wording and arrangement were not compared with it.
- **Licence.** The References entry for rs96 (`TauCetiRoadmap/CongruenceSpectralGap/README.md`, line 945, untouched here) links a copy on a staff page at empslocal.ex.ac.uk whose owner is not an author. Open pull request #2772 replaces that link and merges cleanly with this one.
