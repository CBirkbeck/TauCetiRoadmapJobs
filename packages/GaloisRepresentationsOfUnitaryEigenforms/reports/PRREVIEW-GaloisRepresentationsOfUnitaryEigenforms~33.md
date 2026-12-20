# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #7291 at 6af7822)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 93 changed lines since `ead5979`. Accepted: the rerouting of 7.3 and 6.4 (d) through 10.4 is sound (10.4 with 10.2 and 10.3 gives `SphCompat` under the hypotheses of both statements, no section of the chain 7.3 → 10.4 → 10.2, 10.3 needs 6.4 or 7.3, and every supplier section cited exists on main and states what is used). There are five small corrections, mostly sentences that still describe the earlier route, and one format note; none blocks. Two questions of design are left for the human reviewers.

## C01 — The sentence of 5.9 on 6.4 (d) describes a route that 6.4 no longer takes

In the paragraph "In standard terms" of 5.9 (line 870) the change keeps "6.4 (d) applies 5.9 off `∅` to every form of odd rank, among them the theta lifts of 7.1". At this head the route of 6.4 (d) is "use 10.4 (d) directly in odd rank" (line 1300), its `*Needs:*` line no longer lists 5.9, and 7.3 no longer passes the theta lifts of 7.1 to 6.4. A reader who follows the sentence looks in 6.4 for a use of 5.9 that is not there. The smallest change: attribute it to the formal proof, for example "in [ShortProof] the proof of 6.4 (d) applies 5.9 off `∅` to every form of odd rank, among them the theta lifts of 7.1, …".

## C02 — The overview and the opening of Layer 6 still say that the route avoids Weil–Deligne representations and builds odd rank by steps and gluing

Three untouched passages are contradicted by the change. The Summary says "Weil–Deligne representations do not appear in the route" (line 28), while 7.3 now takes its killing clause at a split place above `ℓ` from the characteristic polynomial on `WD(r_A)` of 10.4 (c) (lines 1444–1445). The opening of Layer 6 says "quadratic steps and gluing on open subgroups remove this condition (6.4)" (lines 1196–1197), and the guide to the layers says "Layer 6 constructs the representations in odd rank" (line 98), while 6.4 (d) is now derived from 10.4 (d). The new sentence of the Summary (lines 35–36) names 7.3 only, not 6.4 (d). The smallest change: in the first two passages say "the formal proof" where "the route" is meant in the old sense (or add "in [ShortProof]"), and add "and 6.4 (d)" to the new sentence of the Summary.

## C03 — In 6.4 and 7.3 the text does not say which proof the `[ShortProof]` declarations carry

In the *Origin* of 6.4 the new sentence "The source proof uses quadratic steps between definite unitary groups and glues representations on open subgroups" (lines 1292–1293) follows the citations of Chenevier–Harris, Labesse and Barnet-Lamb–Gee–Geraghty–Taylor, so "the source proof" reads as theirs; the Summary uses the same words for the formal proof. And 6.4 and 7.3 now carry a `*Proof route:*` through 10.4 directly above the lines naming `New.GaloisRep.sphericalCompat_of_odd` and `New.GaloisRep.sphericalCompat_std` (lines 1359, 1449), which prove these statements by descent and gluing, and by theta lifts and cancellation; every other section pairs such a line with a `*Method of the formal proof:*`. Would you write "[ShortProof]" for "the source proof" in 6.4, and add one clause to each of the two sections saying that the named declarations prove the statement by the route the Summary describes, not by 10.4?

## C04 — "The Weil data include a primitive `5040`-th root of unity" is not what the Conventions say

In the route of 7.3 (line 1441). Weil data are a triple `(ȷ, α, υ)` on a stably unramified `E` (Conventions, line 142); it is `E` that contains the root of unity. The conclusion `[E⁺:ℚ] ≥ 2` is right (`[ℚ(ζ_5040)⁺:ℚ] = 576`). Suggested wording: "A field with Weil data is stably unramified, so it contains a primitive `5040`-th root of unity and `[E⁺:ℚ] ≥ 2`". The route then uses nothing else of the Weil data: 10.4 (d) gives `SphCompat(E, n, w)` for every `E` containing a primitive `5040`-th root of unity, and a sentence saying so beside the statement of 7.3 (which keeps its hypothesis, as the record of the formal proof) would tell a reader that the two statements differ in generality.

## C05 — The change conflicts with the open pull request #4629 in this README, and neither states an order

A trial merge of this head with the head of #4629 (commit `70f8b4d`) conflicts in `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/README.md`; that head merges cleanly with main. Both rewrite the `AutomorphicGaloisRepresentationsPartII` citations on the `*Needs:*` line of 10.4, and #4629 edits the "In standard terms" paragraph of 7.3 that this change removes. The two agree on the ids (AG2.0.6, AG2.0.7, AG2.2.3, AG2.3.1, AG2.5.1, AG2.5.12, AG2.6.3). Say in the description which of the two is rebased on the other.

## N01 — On the `*Needs:*` line of 10.4 only the first id of the list carries a section sign

Lines 2132–2134 write "§§AG2.0.6–AG2.0.7 (…), AG2.2.3 (…), AG2.3.1 (…), AG2.5.1 and AG2.5.12 (…), and AG2.6.3 (…)", with parentheses between the ids. Writing each as `§AG2.2.3`, `§AG2.3.1`, … (the form `AutomorphicGaloisRepresentationsPartII` itself uses, and the form #4629 gives the same line) leaves no doubt about how the list is read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.3 via 10.4 (d): hypotheses | Weil data ⇒ stably unramified ⇒ `ζ_5040 ∈ E` | 10.4 asks `ζ_5040 ∈ E`; `φ(5040) = 8·6·4·6 = 1152`, `[ℚ(ζ_5040)⁺:ℚ] = 576 ≥ 2` (supplier §16.1 asks `≥ 2`) | holds | C04 (wording) |
| 7.3 via 10.4: `SphCompat` clause by clause | (i) existence; (ii) good, jumps, killing at split `w` | (i) 10.4 (b); good: 10.4 (c) unramified / crystalline; jumps: 10.4 (c) with 10.3 (b); killing: char. poly. `ι(Q)` (10.4 (c)) kills by 10.3 (a), (b) | every clause provided | none |
| 7.3 jumps, `n = 1`, `κ_v = λ` | `Φ_v` and the other embedding | `J_κ(Φ_v) = {−λ}`, other `{λ}`; §16.1: `{i−1−λ_τ}` = `{−λ}` at `Φ_v`, and `λ_{τ∘c} = −λ` gives `{λ}` | agree | none |
| 7.3 Hecke polynomial at split `w` | `n = 1`, `n = 2` | `n=1`: `H = X − t_1`, `P_w = X − α`; `n=2`: `H = X² − t_1X + q t_2` with `t_1 = q^{1/2}(α_1+α_2)`, `t_2 = α_1α_2` equals `Π(X − q^{1/2}α_i)` | agree | none |
| 6.4 (d) via 10.4 (d) | `a` odd, `E` stably unramified | 6.4 (d) hypothesis `ζ_5040 ∈ E` = 10.4 hypothesis; `a` odd ⊂ `n ≥ 1` | special case of 10.4 (d) | C01, C02 |
| 6.4 (e) from (d) in rank one | infinity type against jumps | 1.6 (c): type `κ_v` at `Φ_v`, `−κ_v` at the other; jumps `{−n_τ}` = `{−κ_v}`, `{κ_v}` = `J_κ` in rank one | agree | none |
| no cycle: 7.3, 6.4 → 10.4 | needs of 10.4, 10.2, 10.3 | 10.4: 1.1, 1.5, 10.2, 10.3; 10.2: 1.2, 1.5, 1.6, 2.1; 10.3: 1.3, 2.2 — none is 6.4, 7.3 or needs them | acyclic | none |
| 10.4 (d) no longer cites 7.3 | route (a)–(d) read | route uses §7.5, §6.29, §16.1, 10.2 (b), 10.3 (c) only; 7.3 was on the old `*Needs:*` line with no use in the route | removal correct | none |
| 10.2 (b) as used by 7.3 | `r₀` attached at almost all places | 1.5-attached ⇔ conjugate of `r₀` (traces by 1.6 (b), conjugacy by 2.1 (b)) — gives "every `r` attached" in `SphCompat` (ii) | holds | none |
| 10.3 (c) as used by 7.3 | non-split `w ∤ ℓ`; split `w ∣ ℓ` | non-split: only "good" asked (jumps vacuous away from `ℓ`), given by unramified; split above `ℓ`: char. poly. on `WD(r_A)` kills (Cayley–Hamilton) | holds | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | IdelicReciprocityCountsAndCyclotomicClassGroups §§2.1, 7.5, 9.1 | yes | yes | unchanged items of a changed line |
| 6.4 | CrystallineRepresentationsAndKisinModules §§4.4, 4.5 | yes | yes | unchanged items |
| 5.1 | AdelicUnitaryGroupsAndAlgebraicModularForms §§1.4, 2.1, 2.4, 3.1 | yes | yes | unchanged *Needs:* line of a section the change touches; 1.4 Hecke operators of functions; 2.1 `Ô = ∏_w 𝒪_w`; 2.4 (e) `Ô → 𝓞_E/I` with kernel `IÔ`; 3.1 `G_f`, `K₀`, levels |
| 7.3 | RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 (in the route, through 10.4) | yes | yes | `[E⁺:ℚ] ≥ 2`; unramified with exact polynomial at every `w ∤ ℓ` where `BC(Π)_w` is unramified; crystalline at such `w ∣ ℓ`; weights `{i−1−λ}` |
| 10.4 | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes | yes | |
| 10.4 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes | yes | written `RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1`; heading "Galois representations of definite unitary groups"; hypotheses as in the 7.3 row |
| 10.4 | AutomorphicFormsOnReductiveGroups §7.5 | yes | yes | automorphic realisation |
| 10.4 | EndoscopicTransferAndUnitaryTraceComparison §6.29 | yes | yes | `[F:ℚ] ≥ 2`; property (*) holds in the compact case |
| 10.4 | EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30 | yes | titles match | unchanged items |
| 10.4 | AutomorphicGaloisRepresentationsPartII §§AG2.0.6, AG2.0.7 | yes | yes | Hodge–Tate multiset; integral Hecke polynomial |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.2.3, AG2.3.1 | yes | yes | unitary twist; existence |
| 10.4 | AutomorphicGaloisRepresentationsPartII AG2.5.1, AG2.5.12, AG2.6.3 | yes | yes | early polynomial; temperedness; admissibility at `ℓ` |
| 10.4 | AutomorphicSpectralTheory §§4.14a, 7.0b; AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | titles match | unchanged items |
| 10.4 | PotentialAutomorphyInfrastructurePartII §3.6 | yes | title matches | unchanged item |

- Source locators checked against the text: 0 external (the change adds no locator; of the seeded sample, 10.2 and 10.3 fall in affected text and their supplier headings were resolved: AG2.0.8, ArithmeticGaloisRepresentations §§2.1, 2.4, PadicHodgeTheory §5.3, CrystallineRepresentationsAndKisinModules §§3.1, 3.4, 3.5, 3.7).
- Library declarations opened: 0 (`Suggested.lean` is unchanged and declares nothing).
- Cross-roadmap citations resolved on main (`18206f1`): 22 section ids in 9 roadmaps.
- Dependency check: `depcheck: 52 roadmaps, 186 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- The worker's automatic checks and the targeted build passed at this head; elaboration was not rerun (no Lean line changed).
- Record at the merge base: 10 layers, none removed or retitled; no heading and no statement removed; the removed text is two `*Method of the formal proof:*` paragraphs and the "In standard terms" paragraphs of 7.3, whose content stands in 10.4.
- Downstream use: 7.3 (`SphCompat(E, n, w)`), 4 clauses: attached `r` → 10.4 (b) with 10.2; good → 10.4 (c), 10.3 (a), (b); jumps `J_κ` → 10.4 (c), 10.3 (b); `ι(Q)` kills at split `w` → 10.4 (c), 10.3 (c). Consumers CongruencesOfTwistedThetaLifts (§§1.5, 6.4, 7.3) and IdelicReciprocityCountsAndCyclotomicClassGroups (§6.4) cite statements the change leaves as they were.
- Overlap check: read RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups, CongruencesOfTwistedThetaLifts, IdelicReciprocityCountsAndCyclotomicClassGroups; the Galois representation of an automorphic representation of a definite unitary group is owned by BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 and cited here; nothing else shared.

Source independence: changed passages only; 6 changed passages compared with 0 external sources (they cite none anew) and with the supplier text of §16.1, none shared; largest share of the locators `[ShortProof]`; contents not compared (the change adds, removes and reorders no layer).

Research link: 7.3 is the existence and local compatibility of Galois representations of automorphic forms on definite unitary groups, after Chenevier–Harris (2013), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), used here for Selmer bounds at Taylor–Wiles places; README Summary and the *Origin* of 7.3.

Scope: mainstream mathematics — the change adds no section, target or source; the headline 7.3 is stated by Chenevier–Harris, Camb. J. Math. 1 (2013), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), venues as the README's References give them, not opened again in this review.

## Not verifiable

- The proofs of `New.GaloisRep.sphericalCompat_of_odd` and `New.GaloisRep.sphericalCompat_std` in `[ShortProof]` were not opened; C03 rests on the README's own description of them at the merge base.
- Seeded sample targets 1.3, 1.4, 2.1, 4.2, 5.1, 5.7, 5.10, 5.11, 7.2, 8.1, 8.4, 10.5, 10.7 lie in untouched text the change does not affect and were not checked against sources.

## Source issues

- none

## For the human reviewers

- After the change no section of this roadmap needs 6.2, 6.3, 7.1 or 7.2 (nor 2.4, 3.3, 4.3–4.5 except through them); they stay as targets "particular to this proof". Whether they remain targets is yours.
- The headline 7.3 and 6.4 (d) now rest on AutomorphicGaloisRepresentationsPartII, EndoscopicTransferAndUnitaryTraceComparison §6.29 and BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1, not on the self-contained route of `[ShortProof]` (README lines 1299–1301, 1438–1447).
