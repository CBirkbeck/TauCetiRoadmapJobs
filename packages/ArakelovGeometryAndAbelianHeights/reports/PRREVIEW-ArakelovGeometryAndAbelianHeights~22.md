# Review of ArakelovGeometryAndAbelianHeights (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `2af33df`, with the pull request's title and description read against this head. The one changed sentence, in the route of §5.10, now credits the uniqueness of the cubist extension to the cube theorem only where that theorem applies and takes the semistable case from the independence statement of Pazuki's Theorem 3.4(iii), which says what the sentence claims. There is no finding; one small correction (a sentence of SlopesOfHermitianVectorBundles that still calls the cubist models a gap, which the description itself reports) and four format notes carried over, none blocking. The title and description agree with this folder at this head, and nothing is left for the human reviewers to decide.

## C01 — SlopesOfHermitianVectorBundles still calls the cubist models a gap addressed to §5.8

A reader of SlopesOfHermitianVectorBundles is told that the statement has no owner and is sent to the wrong section. Its Downstream consumers (line 1170 at this head) says that Bost's semistability of the bundles `π_*ℒ^{⊗n}` "is `gap:cubist-model-symmetric-ample` of FaltingsFinitenessAndIsogenyTheoremsPartII, addressed to ArakelovGeometryAndAbelianHeights §5.8". At this head the consumer declares no such gap: it cites §5.10 for the model, the section lattices and the isometric theta-group action, and reads the semistability off SlopesOfHermitianVectorBundles §3.4 (ii). The description says as much, and that the paragraph is left as on `main`.

The sentence would read: the model, the section lattices and the isometric irreducible theta-group action are ArakelovGeometryAndAbelianHeights §5.10, and the semistability follows from them by 3.4 (ii) in FaltingsFinitenessAndIsogenyTheoremsPartII. The sentence is in the other folder; nothing in this one changes.

## N01 — In §3.7, line 1000, "the modules `Sym^n_{O_{K′}}`" lacks its argument

Read "the modules `Sym^n_{O_{K′}} Lie(𝒜′)` and `Sym^n_{O_{K′}} ω_{𝒜′}`".

## N02 — The dependency lists leave out sections that §§3.7 and 5.10 use

The *Needs:* line of §3.7 omits §2.1, §3.1 and §3.6, and Layer 3's Dependencies and the supplier contract for AbelianSchemesAndArithmeticModuli do not name §A5.2; that contract names neither §A2.4 nor §A5.2, which §5.10 consumes. NeronModelsAndSemistableAbelianVarieties §3.10 is stated over a discrete valuation ring; §5.10 uses it at the finitely many places of bad reduction, and a clause saying so would help.

## N03 — The name "semistable hermitian tangent bundle" can be read as a slope-semistability claim

Bost (Appendice A.3–A.4) and SlopesOfHermitianVectorBundles use "semistable hermitian bundle" in the slope sense, in which the bundle of §3.7 is not semistable in general: for `E₁ × E₂` with the product principal polarization it is the orthogonal sum of two lines of normalized slopes `−h_st(E₁)` and `−h_st(E₂)`. A name such as "the hermitian tangent bundle of `(A, L)` after semistable reduction" would avoid this; the consumer's wording would change with it.

## N04 — §5.3 uses two notations in one sentence

The sentence (line 1379) writes `ω̄_G|_S` and then "the extension `ω_G`". One notation would do.

## Deferred findings

- D01 — stands (§3.7 is unchanged, and the other open revision of this README still conflicts with this one; the description names the order, this pull request then #3027).

## Previous findings

The previous report had no finding (no R-numbered point). Its other remarks:

- C01 (SlopesOfHermitianVectorBundles' sentence) — not repaired: the sentence stands at line 1170 of that README; restated above as C01.
- C02 (uniqueness of the cubist extension credited to §A1.5) — repaired: "On the generic fibre, and on `𝒜` when it is an abelian scheme (good reduction), `ℒ` is unique up to isometry by the theorem of the cube"; the semistable case cites §5.8's independence target and Pazuki's Theorem 3.4(iii).
- N01–N04 — not repaired: the passages are unchanged; restated above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §5.10 route: `ℒ` unique up to isometry on the generic fibre and on an abelian scheme, by the cube theorem | two cubist metrics on `L_σ`; two extensions over an abelian scheme | invariant curvature fixes the metric up to `c`; the cube bundle's norm scales by `c^(−3+3−1) = c^(−1)`, so norm one forces `c = 1`; irreducible fibres allow no vertical twist | true; §A1.5 covers it |
| §5.10 route: on a semistable model `π_*ℒ` is independent of the model up to the induced isometry | Pazuki Thm 3.4(iii); component group `ℤ/2`, twist by `a(1) = 1` | 3.4(iii) is stated for `L` symmetric ample, any finite `F`, semi-stable group schemes; third difference of `a` at `(1,1,1)`: `4a(1) − 4a(0) = 4 ≠ 0`, so the twist is not cubist | true; source states it |
| §5.10 route: "as in the independence target of §5.8" | §5.8, line 1518 | §5.8 lists existence, independence up to induced integral isometries, for the principal line; cites Pazuki Definition 3.1 and Theorem 3.4(i), (iii)–(iv) | agrees |

The rows for the untouched statements stand as in the previous review, of `2af33df`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.10 | AbelianSchemesAndArithmeticModuli §A1.5 | yes | yes: the cube theorem for an abelian scheme `A/S`, now used only for the generic fibre and good reduction | the repair of the earlier C02 |
| §5.10 | NeronModelsAndSemistableAbelianVarieties §3.10 | yes (semistable reduction after a finite separable extension) | yes, over a discrete valuation ring | applied at finitely many places (N02) |
| §5.10 | AbelianSchemesAndArithmeticModuli §§A2.4, A3.6, A5.2 | yes (headings present at this head) | as in the previous review; the *Needs:* line is unchanged | — |

- Change since `2af33df`: one sentence of the route of §5.10 replaced by two (1 insertion, 1 deletion in the README). No statement, Check, layer, heading or Lean line changed.
- Source locators checked against the text: Pazuki, Definition 3.1 and Theorem 3.4(i)–(iv) (arXiv v2, printed pp. 11–12; Pazuki2012 lines 504–558), and the characterization of cubist hermitian lines on an abelian scheme before Definition 3.1 (Pazuki2012 lines 483–486). The seeded sample lies wholly in untouched text.
- Library declarations opened: none (the changed text names none).
- Cross-roadmap citations resolved: the five of §5.10 (table), at this head.
- Automatic checks: all passed in the worker's run. Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArakelovGeometryAndAbelianHeights/Suggested.lean` gives no output; the file declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Pull request text, read in full as it stands now: the title and the opening paragraph both say 78; the table of new sections has 27 rows, as the first bullet says, with the row "ArakelovGeometryAndAbelianHeights | §3.7, §5.10", the two headings this folder gains against `main`. The sentence that the cubist models and their section lattices become §5.10 agrees with the head. The note on sources lists §3.7's Bost locators as new to this README, which holds; §5.10's locators (Bost §4.2, Théorème 4.2; Pazuki Definition 3.1 and Theorem 3.4) were given before by the consumer's README and by §5.8 on `main`, so §5.10 is rightly not among the exceptions. The merge-order line gives this pull request before #3027 for this folder. No removal, renumbering, Lean change or new supplier of this folder is left unstated: there is none.
- Change outside roadmap folders against `main`: none.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems (main), FaltingsFinitenessAndIsogenyTheoremsPartII (this head), SlopesOfHermitianVectorBundles (this head) and this roadmap's revision at #3027 with ArakelovGeometryAndAbelianHeightsPartII; nothing shared beyond the hermitian symmetric powers recorded in D01; the cubist models of §5.10 have this roadmap as their only owner.

Source independence: changed passages only; 1 passage (the two new sentences of the route of §5.10) compared with 1 source (Pazuki, §§3.1–3.2), none shared; largest share Deligne (Bourbaki 616), as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers 3–6 are the height inputs to Faltings' finiteness theorems (Faltings 1983; Deligne 1985). §3.7 and §5.10 are the tangent lattice and the theta-function lattices of Bost's slope-method account of the Masser–Wüstholz period theorem (Bost 1996, §§4.2, 5.1.1; Pazuki 2012, §3), used by FaltingsFinitenessAndIsogenyTheoremsPartII. Rests on the README and on Bost1996.

## Not verifiable

- Bost's precise statements for bad reduction, which his exposé defers to another text of his: not read; the semistable case was checked against Pazuki's Theorem 3.4.
- Moret-Bailly's proof of the independence that Pazuki's Theorem 3.4(iii) summarizes: not read; the statement was read in Pazuki, and the vertical-twist computation in the table supports it.

## Source issues

- none

## For the human reviewers

- none
