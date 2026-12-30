# Review of BiserialAlgebras (pull request #9357 at ad099e2)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 641 changed lines since `83b55e7`. Accepted, with no findings. I checked the statements added since the last reviewed head (the Kupisch counts of §1.2, §§1.4–1.5, the Nakayama comparison of §4.7, the infinite radical of §4.9, §6.3, §7.3 and the Layer 10 additions) by hand on small instances, the 22 new Lean declarations, the supplier citations and four of the newly cited sources at their locators; every statement held. There are two small corrections and two format notes, none blocking. Three facts are left for the human reviewers.

## C01 — `TauCeti.DyckArea.equivDyckWord` and `TauCeti.DyckArea.card_eq_catalan` are not in the Tau Ceti this branch pins

A reader who looks up the declaration that §1.2 composes with (README line 75, and the supplier table row at line 725) finds nothing: the pinned Tau Ceti (`f98bd9c`) has no `DyckArea` namespace. The table row itself says "The prototype uses `DyckWord.card_dyckWord_semilength_eq_catalan` at the earlier pin", which describes the state of the branch and not the mathematics. Nothing is unsupplied: MacdonaldParkingFunctions §1.1 on `main` states the reconstruction bijection between area sequences and Mathlib's `DyckWord`, and the `*Needs:*` line of §1.2 cites it.

The smallest change: in §1.2 say "compose with the area-sequence bijection of MacdonaldParkingFunctions §1.1", and in the table row name the two declarations as that section's realisation without the clause about an earlier pin (or keep the names once the pin has them).

## C02 — Three new Lean statements are about arbitrary polynomials and matrices and name none of the roadmap's objects

`primary_radical_bound` (`Suggested.lean` line 482, proved), `incidenceGram_ker` (line 533) and `incidenceGram_det_tree` (line 540) are true, and none closes with one tactic, but as acceptance tests they do not test §4.9 or §7.3: the first is a divisibility statement about a product of polynomials, the other two are linear algebra on a free integer matrix. `incidenceGram_det_tree` moreover takes as a hypothesis that every row-deleted minor has determinant ±1, which is the step the Trees paragraph of §7.3 (README line 563) asks to prove by leaf removal, so the README's attribution of det C = me+1 to that name claims more than the declaration states.

Would you mark the three in their docstrings as auxiliary steps, as `TreeOverlap.componentCoordinates` already is, and say in §7.3 that the declaration is the Cauchy–Binet half? A statement on the roadmap's side is available for the tree case: for a `SimpleGraph` tree, with `SimpleGraph.incMatrix` over ℤ, the determinant formula can be stated without the unimodularity hypothesis.

## N01 — [MRS20] is cited by its arXiv version only

The reference at README line 755 gives arXiv:1811.05846v2. A later paper's reference list gives J. Pure Appl. Algebra 225 (2021), no. 3; I did not open the publisher's page. Adding the journal reference would match the other entries.

## N02 — Five lines use TeX-style subscripts outside code spans

`S_{σ(i)}` (README line 118), `c_{σ(i)}` (line 126), `Hom_{Dⱼ}` (line 149), `S_{σᵗ(i)}` (line 161) and `⋂_{q≥1}` (line 397). Put them in code spans or write them in Unicode.

## Previous findings

- R01 (of the review of `d130ecf`) — repaired and unchanged: the `*Needs:*` line of §4.3 reads "QuiverRepresentations §§1.1 and 3.2 supply the path-algebra equivalence and admissible presentations, respectively".
- C01 (of the review of `a0a809e`) — repaired at this head as well: the record `goals/fingerprint-changes/biserial-tree-meshes.toml` classifies all 72 transitions, 8 strengthened and 64 editorial, and the description says so.
- The review of `84970ba` left no finding, small correction or format note open.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 linear count and bijection; `LinearKupisch`, `exists_linearKupisch_equiv_dyckWord` | m = 0; n = 3 | m = 0: one series, catalan 0 = 1. (2,2,1) ↦ areas (0,0) = UDUD; (3,2,1) ↦ (0,1) = UUDD; 2 = C₂. Lean: D-count + c = j + 2 is height c − 2 | holds | none |
| 1.2 cyclic count; `CyclicKupisch`, `card_cyclicKupisch` | n = 1,…,5; n = 2, h = 2 by hand | Burnside sums 2, 8, 24, 80, 260 over 2n give 1, 2, 4, 10, 26; by hand (2,2), (2,3): 2 classes; uᵢ ≥ 0, Σuᵢ = n | holds | none |
| 1.4 the sequence 0 → rad U → U ⊕ rad X → X → 0; `serialMesh` | ℓ(U) = 2; ℤ/p³; lift through q | kernel {(v,q(v)) : v ∈ rad U}; lengths ℓ, ℓ−2 against ℓ−1, ℓ−1 exclude splitting; lift kills JᵈP as d ≥ ℓ(U) | almost split | none |
| 1.4 upper boundary and periodic boundary | (3,2,1), (2,2,1); general y | b(1),b(2) = 0,0 gives NNEE; 0,1 gives NENE; height y−1−b(y) = c(n−y)−2; run b(y+1)−b(y) = uᵢ₋₁ | agrees with 1.2 | none |
| 1.4 six criteria; `isNakayama_tfae` | 𝕜(1→2←3); 𝕜(2←1→3); Kronecker; 𝕜[x,y]/(x,y)²; zero ring | τS₁ = P₃, τ⁻¹S₂ = I₂ (lengths 2, 3); τS₁ = P₁ (3); τI₁ = (2,1); dim τS = 5; all six hold vacuously for 0 | each non-Nakayama case fails 2, 3 and 6 | none |
| 1.4 proof of 6 ⇒ 1 | blocks Bⱼᵢ = eⱼ(J/J²)eᵢ | Ext¹(Sᵢ,Sⱼ) ≅ Hom over Dⱼ of Bⱼᵢ; one orbit under Aut gives dimension 1 on each side; bDᵢ = Dⱼb | both sides uniserial | none |
| 1.5 Hom filtration, brick test, `serial_hom_lift` | n-cycle, X = Y = M(i,r); ℤ/p³ | layers t with n ∣ t, t < r: brick iff r ≤ n; lift exists as JʳY = 0 for ℓ(Y) ≤ r | holds | none |
| 1.5 coKupisch, Ω, Ω⁻¹, global dimension | two-cycle (3,2); ℤ/p³ | P₁ = 1,2,1, P₂ = 2,1: (d₁,d₂) = (3,2); ΩS₁ = P₂, ΩS₂ = S₁; pd 1, 2; lengths 1, 2 alternate | Check true | none |
| 1.4–1.5 elementary model; `exists_elementary_valued_quiver` | zero ring; ℤ/p³ against 𝕜[t]/(t³) | A = 0 is elementary (Fin 0), both dimensions ⊥; three vertices, τ fixes 1, 2, valuations (1,1), Ω swaps 1, 2 on both sides | holds | none |
| 4.7 Nakayama comparison | M(i,r), r < cᵢ; r = cᵢ | right extension gives q from M(i,r+1); deletion gives rad M(i,r); sign −1 on the shorter summand matches 1.4; projective: radical inclusion only | agrees with 1.4 | none |
| 4.9 rad∞ = rad^(r+s−1) = O(r,s); `primary_radical_bound` | steps U up, D down, E level; Kronecker; loops a, b | steps ≤ 2(U+E)+r−s ≤ r+s−2; path r→1→s has r+s−2 steps and gives f^(s−1) ≠ 0 in Vₛ; Kronecker O = 0; top→socle map in O | holds, bound sharp | C02 |
| 6.3 transfer and extra sequences; both Lean theorems | 𝕜[x]/(x³); semisimple; length-two P | B = 𝕜[x]/(x²): one inflated sequence ending at length 1, extra one at length 2; none; U/S = 0. Lift: ψ(S) ≠ 0 forces ψ iso, else h splits | holds | none |
| 7.3 C = Nᵀ diag(m) N | single edge; loop, m = 1; path with 2 edges; 2 parallel edges | (2); 2·1·2 = 4 = dim 𝕜[a,b]/(a²,b²); [[2,1],[1,2]]; [[2,2],[2,2]] singular | agrees with the algebras | none |
| 7.3 brick finite ⇔ tree or one odd cycle ⇔ C nonsingular | rank of N for connected G | rank V−1 bipartite, V otherwise; full column rank iff E = V−1 (tree) or E = V non-bipartite; loop algebra local, one brick | holds | none |
| 7.3 trees, `incidenceGram_det_tree`, Layer 10 item 1 | Cauchy–Binet; e = 2, m = 1; E = ∅; m = 0 | Σ over deleted v of ∏ of other weights = 1 + e·m; 3 = det [[2,1],[1,2]]; 1; 1; me+1 = |D| for m = (|D|−1)/e | holds | C02 |
| 4.3–4.5 (sample) | Kronecker string a b⁻¹ | dimension vector (2,1) = I₂; Hom(S₂,M) = 1, Hom(M,S₂) = 0 (top is S₁²); End = 𝕜 | agrees | none |
| 4.11, 4.12 (sample) | Kronecker I₂; band a b⁻¹; 𝕜[x]/(x²) | Hom(I₂,τI₂) = Hom((2,1),(4,3)) = 0: rigid; brick band, infinitely many bricks; no band, one brick | agrees | none |
| 1.1, 6.2, 7.1–7.2 (sample; untouched, used by 1.4, 6.3, 7.3) | ℤ/p³; 𝕜[x]/(x³); single edge; tree with two weights > 1 | 3 = Σcᵢ classes; soc kills lengths 1, 2; 𝕜[x]/(x²); representation-infinite and brick-finite | consistent with the new Checks | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | MacdonaldParkingFunctions §1.1 | yes | yes | area sequence with a₁ = 0, 0 ≤ aⱼ₊₁ ≤ aⱼ+1 and the bijection with `DyckWord` |
| 1.4 | ArtinAlgebras §§0.3, 0.6, 3.1, 3.3 | yes | yes | stated for categories, not only Artin algebras: decomposition uniqueness, radical ideal, Ext¹, uniqueness of almost-split sequences |
| 1.4 | ArtinAlgebras §§4.1–4.3 | yes | yes | used only for the Artin-algebra identification of the endpoints with the translates |
| 1.4 | ArtinAlgebras §§5.1–5.3 | yes | yes | Irr bimodules over residue rings with k = ℤ allowed; valued translation quivers |
| 1.5 | ArtinAlgebras §7.2 | yes | yes | `TauCeti.globalDimension` and the semiprimary formula |
| 4.3 | QuiverRepresentations §§1.1 and 3.2 | yes | yes | as in the earlier review |
| 4.5 | ArtinAlgebras §§0.1–0.6 | yes | yes | local endomorphism rings and radicals |
| 4.6 | ArtinAlgebras §§4.1–4.2 | yes | yes | covers, transpose |
| 4.7 | ArtinAlgebras §§3.3 and 4.1–4.3 | yes | yes | almost-split sequences and their uniqueness |
| 4.8 | ArtinAlgebras §§3.3 and 4.1–4.3 | yes | yes | same |
| 4.9 | ArtinAlgebras §§0.6 and 5.1–5.3 | yes | yes | powers of `TauCeti.jacobsonRadicalIdeal`; valuations |
| 4.10 | ArtinAlgebras §§3.1 and 4.1–4.2 | yes | yes | Ext¹ and the Auslander–Reiten formulas |
| 4.11 | ArtinAlgebras §4.2 | yes | yes | stable duality formula |
| 6.3 | ArtinAlgebras §§0.3, 3.3 and 4.3 | yes | yes | decomposition, uniqueness, existence over an Artin algebra |
| 7.3 | QuiverRepresentations §3.3 | yes | yes | row and column Cartan conventions; C is symmetric here, so both agree |
| 10.1 | ModularCharactersAndBlocks Layers 4, 6 and 7 | yes | yes | blocks, defect groups, Brauer's theorems; unchanged from `main`'s layer-level line |

- Downstream use: `isNakayama_tfae`, 7 clauses: two-sided Artinian → Mathlib `IsArtinianRing` on R and Rᵐᵒᵖ; serial → `IsNakayama` (§1.1); almost split → `ShortComplex.IsAlmostSplit` (pinned Tau Ceti); simple, length → Mathlib; projective, injective → categorical in `FGModuleCat`; nonsplit → `IsSplitEpi`.
- Downstream use: `exists_elementary_valued_quiver`, 6 clauses: elementary → `IsElementary` (§0.1); valued quiver → `TauCeti.IrreducibleMorphismQuiver.valuationMatrix`; translation → almost-split sequences; resolution steps → `IsCoverKernel`, `IsEnvelopeQuotient` over `TauCeti.IsProjectiveCover`, `TauCeti.IsInjectiveEnvelope`; dimensions → Mathlib `projectiveDimension`, `injectiveDimension`; global dimension → `TauCeti.globalDimension`.
- Source locators checked against the text: [MRS20] Propositions 2.4, 2.8, 2.9, Corollary 2.10, equation (2.6), §§2.1.1–2.1.2, printed pp. 4–9; [Kl24] Theorem 2.10 and proof of Corollary 2.11 (p. 6), Proposition 4.7 and proof (pp. 12–13), right modules; [EG71] Theorem 1.2 (p. 392), Criterion 4.2 (p. 397); [STV] Lemmas 5.2, 6.2, 6.4, Theorems 5.1, 6.1 (pp. 7–10); [CPS] Theorems A–E present.
- Library declarations opened at the pin: `TauCeti.jacobsonRadicalIdeal`, `TauCeti.socle`, `TauCeti.cartanMatrix_apply`, `TauCeti.globalDimension_eq_projectiveDimension_quotient_jacobson`, `ShortExact.isAlmostSplit_iff_isRightAlmostSplit`, the two residue multiplicity formulas, `valuationMatrix`, `TauCeti.IsValuedTranslationQuiver`, Mathlib `MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group`, `SimpleGraph.incMatrix`; `TauCeti.DyckArea` absent (C01).
- Elaboration of `Suggested.lean`: 21 `sorry` warnings, no error, no `set_option`. `#check` of the 19 new declarations: every binder is in the signature; `weightedIncidenceGram` keeps `Fintype V` and `DecidableEq V`. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the 21 admitted theorems.
- Automatic checks: `depcheck: 169 roadmaps, 1164 edges, 0 problem(s)`; `sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD block)`; the targeted build and the supplier-gap check did not fail.
- Record against `main`: 12 layers, none removed or renumbered; Layer 4 keeps its id and sections 4.1–4.2 under a new title with the old anchor kept; no item removed. Fingerprints: the 64 editorial units change only through the Summary, a layer introduction, the anchor or a bibliography locator; the 8 units that gained requirements are recorded as strengthened.
- Pull request text: title and description agree with this head (five layers extended, numbering kept, 8 strengthened and 64 editorial, the new supplier MacdonaldParkingFunctions §1.1 named). No change outside the folder other than the record file; the family's `metadata.toml` keeps `core = true`.
- Filed text: none found.

Overlap check: read QuiverRepresentations, ArtinAlgebras and SpeciesAndHereditaryArtinianRings on `main`; nothing shared. MacdonaldParkingFunctions owns the area-sequence bijection, which §1.2 cites. No other roadmap on `main` or among the open new roadmaps states Kupisch series, Brauer graph algebras or brick finiteness; "Brauer graph" in ModularCharactersAndBlocksPartII and SymmetricGroupBlocks is the linkage graph of characters, another object.

Source independence: changed passages only; 11 passages compared with 4 sources ([MRS20], [Kl24], [EG71], [STV]), none shared; largest share [BR87], 6 of about 90 locators, not read this round; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §1.2 counts Nakayama algebras as Marczinzik–Rubey–Stump (2020) do; §1.4 extends the simple-orbit criterion of Auslander–Reiten–Smalø as used by Klapproth (2024); §7.3 restates the brick-finiteness criterion for Brauer graph algebras of Schroll–Treffinger–Valdivieso (2021). Rests on the README's references and the four texts read.

Scope: mainstream mathematics — Eisenbud–Griffith, J. Algebra 17 (1971), from the paper's running head; Klapproth, J. Pure Appl. Algebra 228 (2024) and Schroll–Treffinger–Valdivieso, Math. Z. 299 (2021), as the README gives them; Marczinzik–Rubey–Stump, arXiv 2020, J. Pure Appl. Algebra 225 (2021) by a later paper's citation only.

## Filed text

Filed text: none found.

## Not verifiable

- [CB25] §2.5, pp. 66–67 (cited in §1.4 for the finite-dimensional arrow description): the Bielefeld URL was not accepted as an author's page and no other legal copy was found.
- [BR87] pp. 162–173 (cited in §§4.7 and 4.9): the Bielefeld deposit refused the request this round; an earlier review read the text, and the citing sentences are unchanged since.
- [Kr91] pp. 187–193 and [CB89M] pp. 259–263 (cited in §§4.3–4.4): paywalled, as before.
- Auslander–Reiten–Smalø, Theorem IV.2.10 and Proposition IV.2.6(c), named in the [Kl24] entry: read only through Klapproth's quotation.

Automatic checks set aside as false positives: the scan for anchor tags flags README line 246; it is the kept anchor of the renamed Layer 4 heading, placed directly before that heading, and is not process residue.

## Source issues

- none

## For the human reviewers

- Licence: [Kr91] links a Paderborn University Library record and PDF, and [BR87] a Bielefeld deposit and a German National Library scan (README references); neither host could be classified this round.
- Sources: these statements are given as the roadmap's own deductions, with no locator: sufficiency of τ or τ⁻¹ alone and the ring-level sequences (§1.4), the elementary comparison (§§1.4–1.5), rad∞ = rad^(r+s−1) = O(r,s) (§4.9), the socle-quotient transfer (§6.3), C = Nᵀ diag(m) N and its nonsingularity criterion (§7.3). I verified each on the instances in the table.
- Licence: [MRS20] is cited by its arXiv version; its journal publication was not confirmed on the publisher's page.
