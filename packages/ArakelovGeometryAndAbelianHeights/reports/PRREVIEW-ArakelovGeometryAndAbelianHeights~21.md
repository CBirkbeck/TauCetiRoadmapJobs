# Review of ArakelovGeometryAndAbelianHeights (pull request #4811 at 2af33df)

**Verdict:** accepted

**Summary.** An incremental re-review of the 27 lines changed since `fac0236`: the new §5.10 (cubist models of symmetric ample line bundles), one sentence of Layer 5's Dependencies and one of Downstream consumers. The statement of §5.10 agrees with Bost's Théorème 4.2 and Pazuki's Theorem 3.4 in the normalisation it names, both Checks compute as written, and every supplier section it cites exists and states what is used. There is no finding; two small corrections (a sentence of SlopesOfHermitianVectorBundles that the new section makes out of date, and the citation for the uniqueness of the cubist extension) and four format notes, none blocking. Nothing is left for the human reviewers to decide.

## C01 — SlopesOfHermitianVectorBundles still calls the cubist models a gap addressed to §5.8

With §5.10 in place, a reader of SlopesOfHermitianVectorBundles is told that the statement has no owner and is sent to the wrong section. Its Scope and ownership (line 1170 at this head) says that Bost's semistability of the bundles `π_*ℒ^{⊗n}` "is `gap:cubist-model-symmetric-ample` of FaltingsFinitenessAndIsogenyTheoremsPartII, addressed to ArakelovGeometryAndAbelianHeights §5.8". At this head the consumer no longer declares that gap: it cites §5.10 for the model, the section lattice and the isometric theta-group action, and reads the semistability off SlopesOfHermitianVectorBundles §3.4 (ii).

The sentence would read: the model, the section lattices and the isometric irreducible theta-group action are ArakelovGeometryAndAbelianHeights §5.10, and the semistability follows from them by 3.4 (ii) in FaltingsFinitenessAndIsogenyTheoremsPartII. The sentence is in the other folder; nothing in this one changes.

## C02 — In the route of §5.10, the uniqueness of the cubist extension is credited to a section about abelian schemes

The route (line 1589) says the cubist hermitian extension `ℒ` is "unique up to isometry by the theorem of the cube (**AbelianSchemesAndArithmeticModuli** §A1.5)". §A1.5 states the cube theorem for an abelian scheme `A/S`; the model of §5.10 is a semistable group scheme whose fibres may be disconnected and non-proper, which §A1.5 does not cover. The claim itself is true there (two cubist extensions differ by a vertical divisor whose multiplicities on the fibre components form a function `a` on the finite component group with vanishing third difference and `a(0) = 0`; its second difference is a bilinear map to `ℤ`, hence zero, so `a` is a homomorphism to `ℤ`, hence zero), and it is what §5.8 already sets as a target ("independence up to the induced integral isometries", Pazuki, Theorem 3.4(iii)).

Cite §5.8's independence target (Theorem 3.4(iii)) for the uniqueness on the semistable model, and keep §A1.5 for the generic fibre and the good-reduction case.

## N01 — In §3.7, line 1000, "the modules `Sym^n_{O_{K′}}`" lacks its argument

Read "the modules `Sym^n_{O_{K′}} Lie(𝒜′)` and `Sym^n_{O_{K′}} ω_{𝒜′}`".

## N02 — The dependency lists leave out sections that §§3.7 and 5.10 use

As before for §3.7: its *Needs:* line omits §2.1, §3.1 and §3.6, and Layer 3's Dependencies and the supplier contract for AbelianSchemesAndArithmeticModuli do not name §A5.2. New with §5.10: that supplier contract names neither §A2.4 nor §A5.2, which §5.10 consumes (Layer 5's Dependencies does name §§A1.5 and A2.4). NeronModelsAndSemistableAbelianVarieties §3.10 is stated over a discrete valuation ring; §5.10 uses it at the finitely many places of bad reduction, and a clause saying so would help.

## N03 — The name "semistable hermitian tangent bundle" can be read as a slope-semistability claim

Bost (Appendice A.3–A.4) and SlopesOfHermitianVectorBundles use "semistable hermitian bundle" in the slope sense, and in that sense the bundle of §3.7 is not semistable in general: for `E₁ × E₂` with the product principal polarization it is the orthogonal sum of two lines of normalized slopes `−h_st(E₁)` and `−h_st(E₂)`. A name such as "the hermitian tangent bundle of `(A, L)` after semistable reduction" would avoid this; the consumer's wording would change with it.

## N04 — §5.3 uses two notations in one sentence

The sentence (line 1379) writes `ω̄_G|_S` and then "the extension `ω_G`". One notation would do.

## Deferred findings

- D01 — stands (§3.7 is unchanged, and the other open revision of this README still adds §1.2a and has no §3.7).

## Previous findings

The previous report had no finding (no R-numbered point). Its other remarks:

- C01 (the description's counts) — repaired in the pull request's text as it stands now: title and opening paragraph both say 75, the first bullet 27 supplier roadmaps, and the table has 27 rows.
- N01–N04 — not repaired: the passages are unchanged; restated above (N02 extended to §5.10).

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §5.10, degree identity `deg^(π_*ℒ)/(χ[K′:ℚ]) = −½h_F + ¼ log(χ/(2π)^g)`, Deligne normalisation | Pazuki Thm 3.4(v) with `ρ = χ`; `χ = 1`; Bost (4.4) | Pazuki's metric `i^{g²}(2π)^{−g}∫α∧ᾱ` is §2.7's Deligne metric; `χ = 1` gives `−½h_F − (g/4)log 2π`, as Pazuki (16) | agrees |
| §5.10, "for `n = 1` or `n = r²` this is the degree identity of §5.8" | principal `L`, `n = r²` | rank `(r²)^g·1 = r^{2g}`; value `−½h_F + ¼ log(r^{2g}/(2π)^g)`; §5.8's identity at `ρ = r^{2g}` is the same | agrees |
| §5.10, rank `χ(L^{⊗n}) = n^g χ(L)` | A2.4: `χ = c₁^g/g!`; `g = 1, L = O(2[0]), n = 3` | `c₁(L^n)^g = n^g c₁(L)^g`; degree 6 on `E`, `h⁰ = 6 = 3·2` | agrees |
| §5.10, first Check | `E₁ × E₂`, `pr₁^*O(0) ⊗ pr₂^*O(2[0])` | `χ = 1·2 = 2`; `χ(L^n) = 2n²`; difference of the two values `¼ log(2n²) − ¼ log(n²) = ¼ log 2`; `2n² ≠ 1` for all `n` | agrees |
| §5.10, second Check | `E`, `L = O(2[0])` | `deg φ_L = χ² = 4`, `K(L) = E[2]`; commutator pairing is nondegenerate on `E[2]`, so lifts with `e₂ = −1` anticommute; two anticommuting invertible operators share no eigenline | agrees |
| §5.10, isometric `t_x^*ℒ ≅ ℒ` "after a further finite extension" | `x` of order `m` | `t_x^*ℒ ≅ ℒ ⊗ π^*(x^*ℒ)`; `[m]^*ℒ ≅ ℒ^{m²}` gives `(x^*ℒ)^{m²}` trivial; an `m²`-th root of the generator trivialises `x^*ℒ` over an extension | agrees with Bost, proof of Thm 4.2 |
| §5.10, uniqueness of the cubist extension (route) | component group `ℤ/2`, `a(1) = 1` | third difference at `(1,1,1)`: `a(1) − 0 + 3a(1) = 4 ≠ 0`; in general `a = 0` | true; citation see C02 |

The rows for the untouched statements stand as in the previous review, of `fac0236`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.10 | AbelianSchemesAndArithmeticModuli §A1.5 | yes (cube theorem, `[n]^*L ≅ L^{n²}`) | yes, for abelian schemes | semistable case: C02 |
| §5.10 | AbelianSchemesAndArithmeticModuli §A2.4 | yes | yes: `h⁰ = χ = c₁^g/g!`, `π_*L` locally free of rank `h⁰` | gives `n^g χ(L)` |
| §5.10 | AbelianSchemesAndArithmeticModuli §A3.6 | yes | yes: `K(L) = ker φ_L`, `G(L)`, central extension, commutator, order `χ²` | irreducibility is §5.10's own statement, sourced to Mumford through Bost |
| §5.10 | AbelianSchemesAndArithmeticModuli §A5.2 | yes | yes: Riemann form and its hermitian form | — |
| §5.10 | NeronModelsAndSemistableAbelianVarieties §3.10 | yes | yes, over a discrete valuation ring | applied at finitely many places (N02) |

- Change since `fac0236`: 25 insertions and 2 deletions, all in the README: §5.10 after §5.9 and before Layer 5's Examples, with the next free id; one sentence at the end of Layer 5's Dependencies; one at the end of the FaltingsFinitenessAndIsogenyTheoremsPartII paragraph of Downstream consumers. No layer added, removed or retitled; no Lean change.
- Source locators checked against the text: Bost1996 §4.2 and Théorème 4.2 with the remarks after it (Bost1996 lines 398–466; printed pp. 128–130, the file's pages 15–17 after its cover sheet); Pazuki, §2.2, Definition 3.1 and Theorem 3.4 (arXiv v2 pp. 6, 10–13). The slope formula (4.4) is lost in the extraction of Bost1996 and was read from Pazuki's Theorem 3.4(v), which refers to Bost for the proof. The seeded sample lies wholly in untouched text.
- Library declarations opened: none (the changed text names none).
- Cross-roadmap citations resolved: the five of §5.10 (table); the consumer's citations of §5.10 in FaltingsFinitenessAndIsogenyTheoremsPartII (§2.3 *Needs:*, its Check on `E₁ × E₂`, Layer Dependencies, supplier contract) agree with what §5.10 states.
- Duplication: cubist models occur on main and at this head only in this README, in the consumer, and in three roadmaps of the RiemannHypothesisForDirichletLFunctions family that cite them; none states the model for a general symmetric ample line. §5.8 states it for the principal case only.
- Automatic checks: all passed in the worker's run. Dependency check: `depcheck: 31 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArakelovGeometryAndAbelianHeights/Suggested.lean` gives no output; the file declares nothing, so there is no `#check` comparison and no one-tactic probe.
- Pull request text: the table row "ArakelovGeometryAndAbelianHeights | §3.7, §5.10" and the sentence that the cubist models and their section lattices become §5.10, with semistability read off SlopesOfHermitianVectorBundles §3.4 (ii) in the consumer, agree with the head. The copy quoted to this review has title 64 against 70 in its first paragraph; the text as it stands now has 75 in both.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems (main), FaltingsFinitenessAndIsogenyTheoremsPartII (this head), SlopesOfHermitianVectorBundles (this head) and this roadmap's revision at #3027 with ArakelovGeometryAndAbelianHeightsPartII; nothing shared beyond the hermitian symmetric powers recorded in D01; the cubist models of §5.10 have this roadmap as their only owner.

Source independence: changed passages only; 4 passages of §5.10 (statement, route, two Checks) compared with 2 sources (Bost1996 §4.2, Pazuki §§3.1–3.2), none shared; largest share Deligne (Bourbaki 616), as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers 3–6 are the height inputs to Faltings' finiteness theorems (Faltings 1983; Deligne 1985). §3.7 and §5.10 are the tangent lattice and the theta-function lattices of Bost's slope-method account of the Masser–Wüstholz period theorem (Bost 1996, §§4.2, 5.1.1; Pazuki 2012, §3), used by FaltingsFinitenessAndIsogenyTheoremsPartII. Rests on the README and on Bost1996.

## Not verifiable

- Bost's precise statements for bad reduction, which his exposé defers to another text of his (§4.3.1–4.3.2 there): not read; the semistable case was checked against Pazuki's Theorem 3.4 and by the computations in the table.
- Mumford's irreducibility theorem at its own locator: read only as Bost cites it in the proof of Théorème 4.2.
- The end of the quoted description beyond where the copy is cut: read in the pull request's text as it stands now, which belongs to a later head.

## Source issues

- none

## For the human reviewers

- none
