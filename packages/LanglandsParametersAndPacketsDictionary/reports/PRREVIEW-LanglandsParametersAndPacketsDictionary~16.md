# Review of LanglandsParametersAndPacketsDictionary (pull request #9352 at 19f309c)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 78 lines changed since `9cae974` finds no finding. The one earlier finding is repaired: §8.1 now restricts the parametrization by S to tame inertia maps with semisimple value at τ, adds the evaluation of an arbitrary tame cocycle through the semisimple part, and carries the unipotent `GL₂` example as a Check; the new statements were recomputed and the two new source passages (Eteve, Definition 4.1.5 and Theorem 4.1.6; Fu, Lemma 5.1.1) read at their locators. Two format notes, none blocking; two facts for the human reviewers (sections resting on a preprint and on a doctoral thesis).

## N01 — The reference entry for Eteve's thesis links to a copy on another person's page

The entry in `## References` links to a file on the thesis supervisor's web page. The thesis is deposited on HAL as tel-04323431 (Sorbonne Université, 2023, NNT 2023SORUS285), whose numbering of Definition 4.1.5, Theorem 4.1.6 and Corollary 4.8.4 agrees with the entry; that deposit is the stable address to link.

## N02 — §8.4 cites a work by another paper's bibliography key

The opening paragraph of §8.4 says that Fu "invokes [DL25] there". The key is Fu's own and resolves nowhere in this README; it stands for J.-F. Dat and T. Lanard, *Depth zero representations over ℤ[1/p]*, arXiv 2202.03982. Name the work, or say "the tameness result of Dat–Lanard that Fu cites".

## Previous findings

- R01 — repaired: "Prove that S parametrizes the Ĝ-conjugacy classes of tame inertia maps with **semisimple** value at τ that extend to Weil cocycles"; the unipotent `GL₂` map is the Check of §8.1.
- The earlier small corrections and format notes are all taken up: `## Downstream consumers` now states which sections of SmoothRepresentationsOfLocalGroups use §§8.1–8.3; §8.4 opens with its locator in Fu and says what differs; the docstring of `Suggested.lean` names the §§8.5–8.6 statements and what they lack; the supplier sections are cited as SR.6a.5–SR.6a.7 and no other open pull request adds those ids; the description has a Dependencies paragraph; the guide to the build mentions the illustrative predicate; the two supplier subsections list their Layer 8 uses. No repair introduced a new problem.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.1 | ReductiveGroups §§4.1–4.3 | yes | yes | §4.1: Jordan decomposition of points over a perfect field, compatible with homomorphisms and with products of commuting points, which gives `(t^q)_s = (t_s)^q` and `σ(t)_s = σ(t_s)`; §§4.2–4.3 for the isogenies `q − wσ` |
| 8.1 | ReductiveGroups §§7.1–7.2 | yes | yes | maximal tori and their conjugacy over an algebraically closed field; root datum and `W = N(T)/T` |
| 8.1 | ReductiveGroups §7.5 | yes | yes | centralizers of semisimple elements over an algebraically closed field of any characteristic |
| 8.1 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes | yes | dual group with Galois action; L-group |
| 8.1 | ReductiveGroupsPartIII §0.3 | yes | yes | `C(G) ≅ O(T)^W`, stated with no assumption on the characteristic, so it covers `𝔽̄_ℓ` |
| 8.1 | ReductiveGroupsPartIII §0.5 | yes | yes | traces separate semisimple classes over any algebraically closed field; with §0.3, a semisimple class meets `T̂` in one W-orbit |
| 8.4 | ReductiveGroupsPartIII §§0.3, 0.5 | yes | yes | §0.5: semisimple points over an algebraically closed field are conjugate iff their traces agree on every representation, used after lifting to characteristic zero; §0.3: `C(G) ≅ O(T)^W`, a finitely generated algebra, so finitely many characters suffice |
| 8.6 | SmoothRepresentationsOfLocalGroups §§SR.6a.5–SR.6a.6 | yes, at this head | yes | `u_λ`, `χ_λ`, `π_λ`, and `[u_λ,π_λ] = [u_μ,π_μ]` iff `λ − μ ∈ (1−d)X` |
| 8.6 | SmoothRepresentationsOfLocalGroups §SR.6a.7 | yes, at this head | yes | reduction of the finite type away from p and the order of the finite quotient |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.1 S parametrizes extendable tame inertia maps with semisimple value at τ | `G_m` over `𝔽̄_3`, q = 7; `GL₂(𝔽̄_ℓ)`, τ ↦ u unipotent | `G_m`: S = `{s : s⁷ = s}` = `μ₆(𝔽̄_3)` = `{±1}`, 2 labels; semisimple extendable maps τ ↦ ±1, 2 classes. u: excluded by the hypothesis | holds | repaired R01 |
| 8.1 semisimple ⇔ image of order prime to ℓ | u; diag(a,b); −u (ℓ odd) | u: order ℓ, not semisimple. diag(a,b): order m, `X^m − 1` separable iff `ℓ ∤ m`. −u: order 2ℓ, not semisimple | holds | none |
| 8.1 evaluation in `T̂/W` is the orbit of the semisimple part, and lies in S | t = −u in `GL₂(𝔽̄_ℓ)`, p and ℓ odd, n = diag(q,1) | `n t n⁻¹ = −u^q`; `t^q = (−1)^q u^q = −u^q`; characteristic polynomial `(X+1)²` on both t and `t_s = −1`; label `{−1,−1}`, `(−1)^q = −1` | holds | none |
| 8.1 semisimple part has order prime to p | p = 2, t = −u | q even gives `t^q = u^q ≠ −u^q`: no extension, consistent with `t_s = −1` of order 2 not prime to p | holds | none |
| 8.1 Check (`GL₂`, u, n = diag(q,1)) | matrix product | `diag(q,1)·[[1,1],[0,1]]·diag(q⁻¹,1) = [[1,q],[0,1]] = u^q`; q invertible in `𝔽_ℓ` as ℓ ≠ p; `u_s = 1` | holds | none |
| 8.1 finiteness of S | `G_m`, σ = 1; `wσ` of order m | `ker(q − 1) = μ_{q−1}`; in general `s^{q^m} = s`, order divides `q^m − 1`, prime to p | holds | none |
| 8.1 Lean predicate | elaborated alone; commutative G | type `{G} → [Mul G] → [Pow G Nat] → Nat → (G → G) → G → G → Prop`; for commutative G it reads `σ s = s^q` | holds | none |
| 8.1 opening, Eteve Definition 4.1.5 and Theorem 4.1.6 | read at the locators | the definition: tame parameters and the image of `φ(τ)` in `Ĥ//Ĥ = T̂//W`; the theorem: parameters of depth-zero irreducibles are tame and evaluation agrees with the label map (eteve-thesis lines 4972–4999) | supports the sentence | none |
| 8.4 opening, Fu Lemma 5.1.1 | read at the locator | printed pp. 55–56, (5.1)–(5.11): points of the Frobenius-fixed locus of `T̂//W`, finite over `ℤ[1/p]`, compared after specialization at every `ℓ′ ∤ pm`; tameness quoted from the literature (fu-depth-zero-shtukas lines 2442–2507) | supports the paragraph | N02 |
| `## Downstream consumers`, new paragraph | SmoothRepresentationsOfLocalGroups at this head | SR.6a.2 needs §8.1; SR.6a.5 and SR.6a.6 need §§8.2–8.3; no section there needs §§8.4–8.6 | holds | none |

The rows for untouched statements stand as in the previous review, of `9cae974`.

- Source locators checked against the text: 2 (Eteve, Definition 4.1.5 and Theorem 4.1.6, with Corollary 4.8.4 of the reference entry located; Fu, Lemma 5.1.1 with equations (5.3)–(5.11), printed pp. 55–56). Of the seeded sample, §8.1 lies in the changed passages and was read in full; §8.3 is unchanged since `9cae974`.
- Cross-roadmap citations resolved: 8 rows above, 6 on main and 2 at this head; none missing.
- Library declarations: none added; `Suggested.lean` changes its module docstring only.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 963 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/Suggested.lean`: no error, no warning. Supplier-gap check: passed.
- Outside the folder the pull request changes only DeligneLusztigTheory, SmoothRepresentationsOfLocalGroups and its two record files.
- Fingerprints: 41 units of this folder change, each through the opening material only (the guide to the build changed again since `9cae974`); the record classes them `editorial`, and the diff against the merge base touches Layers 0–7 nowhere, so `editorial` stands.
- Overlap check: read KottwitzGerbsAndGlobalIsocrystals, LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups, GaloisParametersForLAlgebraicRepresentations; nothing shared. Pull request #6810 also changes this roadmap and the two heads merge cleanly.
- Filed text: none found.

Source independence: 3 passages compared with 2 sources (changed passages only), none shared beyond formulas; largest share among the added locators debacker-reeder, 5 of 13; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layer 8 states the parameter side of DeBacker–Reeder (2009), whose Theorem 4.5.3 is §8.6; §8.1 defines the evaluation on tame inertia of Eteve (2023, thesis), Theorem 4.1.6, and §§8.4–8.5 the uniqueness lemma Fu (2026, preprint) uses to compare Fargues–Scholze and DeBacker–Reeder parameters; rests on the three sources as read.

Scope: mainstream mathematics — Layer 8 is DeBacker–Reeder, Annals of Mathematics 169 (2009), 795–901, venue read on the journal's page in the previous review; the statements added to §8.1 follow from Jordan decomposition and Chevalley restriction, cited from supplier sections; Eteve's thesis and Fu's preprint carry no headline; no author matches.

## Filed text

Filed text: none found.

## Not verifiable

- DeBacker–Reeder §§2.7–2.8 and ReductiveGroupsPartII §RG2.3.2 beyond its opening paragraph, as in the previous review; neither is touched by this change.
- The pull request's description of its numerical tests ("91 pairs of q and ℓ", "32 finite support comparisons"): no artefact of them is in the pull request; the unipotent identity itself was recomputed by hand above.

## Source issues

- none

## For the human reviewers

- Licence: §8.5 (and the route of §8.4) rests on C. Fu, arXiv 2610.16445v1, an unpublished preprint of October 2026 whose main theorems are conditional on its Assumptions 2.4.1 and 4.3.1; Lemma 5.2.1 itself uses neither. README References, first list.
- Licence: the opening of §8.1 cites A. Eteve's doctoral thesis (Sorbonne Université 2023, HAL tel-04323431), not a refereed publication; the README links a copy on the supervisor's page. No target rests on it alone.
