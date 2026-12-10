# Review of ToroidalEmbeddings (pull request #4801 at cff639b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 75 lines changed since 1bc3ad5: the four supplier gaps are replaced by citations of CrystallineCohomology CR.5:log-algebra.7–10, which this pull request adds, and each citation agrees with the statement made there, with the same hypotheses; the earlier small correction on 9.2 is repaired. There are two small corrections (a scope sentence that still places these statements in CR.5:log-algebra.3–4, and a description that does not mention the change to CrystallineCohomology) and no format note. One fact is left for the human reviewers.

## C01 — The scope paragraph still says that the four log-regularity statements belong to CR.5:log-algebra.4 and .3, with their actual sections only in a parenthesis whose role is not said

A reader looking for the owner of Kato's structure theorem is sent first to CR.5:log-algebra.4, which does not state it. In "Scope and ownership", under "Owned elsewhere and cited" (README lines 1583–1586): "belong with log regularity, CrystallineCohomology CR.5:log-algebra.4; the cancellation property of log étale morphisms with CR.5:log-algebra.3 (CR.5:log-algebra.8–10 and .7)". At this head CrystallineCohomology states the structure theorem in CR.5:log-algebra.8, generization in .9, Tor-independence in .10 and cancellation in .7; the sentence was written when these were gaps asked of .4 and .3.

The smallest repair: "Kato's structure theorem for completed local rings of log regular schemes, the generization of log regularity and the Tor-independence of log regular charts are CrystallineCohomology CR.5:log-algebra.8, .9 and .10; the cancellation property of log étale morphisms is CR.5:log-algebra.7."

## C02 — The description says the change touches nothing outside the folder and names no revision of CrystallineCohomology, but the pull request now adds four sections to that roadmap, and this roadmap cites them

A reader of the description does not learn that merging this pull request revises a roadmap on main. The validation paragraph ends by saying that the diff outside the roadmap folder has no paths, a statement that matters because a change beyond the one folder a pull request names is a revision its readers must be told of; the head adds 321 lines to `TauCetiRoadmap/CrystallineCohomology/README.md` (a supplier contract with SchemeAndStackFoundations §0.12 and the new sections CR.5:log-algebra.7–10), and the README of ToroidalEmbeddings cites those sections in 4.4, 5.3, 9.1, 9.2 and its supplier contracts. The title, "ToroidalEmbeddings: roadmap", names one roadmap only.

Text that would be right, added to the description: "The pull request also revises CrystallineCohomology (on main): it adds CR.5:log-algebra.7 (cancellation for log étale morphisms), .8 (Kato's structure theorem for completed local rings of log regular schemes), .9 (log regularity on a chart and its generization) and .10 (Kato's Tor-independence), which ToroidalEmbeddings 4.4, 9.1–9.2, 9.1 and 5.3 consume; no existing section of CrystallineCohomology is changed or renumbered." The validation sentence would then read "the diff outside the two roadmap folders has 0 path(s)".

## Previous findings

The previous report (of 1bc3ad5) had no finding; its one small correction is accounted for here.

- C01 of the previous report — repaired: "(Thuillier §3; Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.1, and Włodarczyk 2003, §1.1, define the simple ones over an algebraically closed field, of characteristic 0 in the former)" (9.2, lines 1372–1373).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 4.4 route step 2, citing CR.5:log-algebra.7 (Log étale cancellation) | `h : 𝔸¹ → Spec k`, g the origin; in 4.4 `h = X_τ → X`, `h∘g = f` | h∘g = id log étale, g not (no lift of `x ↦ ε`); lifts `x ↦ λε` not unique, so h only log smooth; in 4.4 h is log étale | citation carries the hypotheses used (fine, locally of finite presentation, h log étale) |
| 5.3 integral closure route, citing CR.5:log-algebra.10 | `A = k[x,y]`, `P = ℕ²`, `I = P ∖ {0}`; `A = k[t]/(t²)`, `1 ↦ t` | Koszul on x, y: `Tor₁ = 0`, `A ⊗ Iℤ[P] = (x,y)`, so `A ⊗ ℤ[P′] = ⊕ Iⁿ`; second: `Tor₁ = tA ≠ 0`, not log regular (0 ≠ 0 + 1) | holds; affine open chart of 5.3 is a case of the étale affine V there; P fs on both sides |
| 9.1 route, citing CR.5:log-algebra.8 (Kato's structure theorem) | A₁ vertex over k = k̄; `xy = 0` on 𝔸² at `(a,0)` | `k[[u,v,w]]/(uw − v²)`, dim 2, n = 0; `k[[ℕ]][[T₁]]`; k algebraically closed and x closed, so strict local ring and local ring have the same completion | holds as cited |
| 9.1 route, citing CR.5:log-algebra.9 (Generization of log regularity) | `k[x,y]_(x,y)`, chart `e_i ↦ x, y`; chart `1 ↦ xy` | at `(y)`: 1 = 0 + 1; `xy`: log regular at `(x)`, not at the closed point, so only closed ⇒ all, the direction 9.1 uses | holds; chart on an étale neighbourhood on both sides |
| 9.2 route, citing CR.5:log-algebra.8, equal characteristic | closed x with `k(x) ≠ k`, k perfect | strict completions both `k(x̄)[[P]][[t]]`; "every coefficient field" gives the isomorphism for the image field of the chart map | holds as cited |
| 9.2 parenthetical (previous C01) | AKMW Definition 1.5.1; Włodarczyk 2003 §1.1 | open neighbourhood `V_p` with étale toric chart (akmw2002 lines 531–536); as read in the previous round for Włodarczyk | repaired |
| Supplier contracts, four bullets against CR.5:log-algebra.7–10 | each hypothesis and conclusion set side by side | .8: X locally noetherian, section c lifting the identity, θ ≡ p, Cohen ring; .9: local noetherian, fine chart étale locally; .10: fs P, every ideal, i ≥ 1; .7: fine, lfp | agree; nothing claimed that the supplier does not state |

The rows of the previous review for the untouched statements stand as in the previous review, of `1bc3ad5`; the diff changes no statement of this roadmap and no line of `Suggested.lean`.

- Source locators checked against the text in the changed passages: 6 (abramovich-temkin2017 Lemma 2.3.9 at line 335 and Theorem 2.3.11 at line 362, with §2.3.10 at line 355; niziol2006 proof of Proposition 4.3, lines 538–554; illusie-temkin2014-viii Lemma 3.4.3 and §3.4.5, lines 1261–1279; illusie2014-vi §1.6, line 87; akmw2002 Definition 1.5.1). Kato (3.2), (6.1), (7.1) are uncertified.
- Cross-roadmap citations resolved: CrystallineCohomology CR.5:log-algebra.7 (*Log étale cancellation*), .8 (*Kato's structure theorem*), .9 (*Generization of log regularity*), .10 (*Kato's Tor-independence*), all at this head in `TauCetiRoadmap/CrystallineCohomology/README.md`, each named item present; no other open pull request defines or changes these ids, and main has CR.5:log-algebra.1–6 unchanged.
- Sampled targets falling in the diff: 4.4 (Needs line and route step 2), checked as in the first row.
- Automatic checks: the worker's all passed on this head. Dependency check output: `depcheck: 31 roadmaps, 146 edges, 0 problem(s)`. The only change outside the folder is `TauCetiRoadmap/CrystallineCohomology/README.md`, the pull request's own second folder.
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only (lines 96 and 112); the file is unchanged since 1bc3ad5, so the one-tactic probes of the previous review stand.
- Declared gaps: none remains in the README; each of the four earlier contracts is now a citation of a section that exists where cited.

Overlap check: read ConeComplexesAndSubdivisions, ToricWeakFactorization, NormalizedLinksAndModelFunctions, ToroidalSemistableReduction, WeakFactorizationOfBirationalMaps (open), AdicCoefficientsAndComparisonsPartII, AnalyticToricGeometry, GroebnerGeometry (main), as in the previous review; the change adds one shared object class, the four log-regularity statements, owned by CrystallineCohomology CR.5:log-algebra.7–10 (cited here, stated nowhere else among the open pull requests). The other shared objects and owners are as recorded for 1bc3ad5.

Source independence: changed passages only; 6 passages compared with 5 sources, none shared (the contract bullets are statements of hypotheses, longest common run under 6 words); largest share niziol2006, 36 of about 180 locators; no layer added, removed or reordered, so the comparison of contents with niziol2006 stands: independent.

Research link: Layers 4–6 are the toroidal dictionary, blow-ups and resolution used by Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2019) for weak factorization; Layer 7 states the cone criteria of Abramovich–Karu (2000) for weak semistable reduction; 1.3 and 5.3 are the saturation thresholds of Abramovich–Temkin (2017). Rests on those sources, read, and the README's consumers.

## Not verifiable

- kato1994 ((3.2), (6.1), (7.1) in the changed passages): uncertified in the manifest, no legal copy; the numbers agree with the citations of the same results in Abramovich–Temkin 2017, Nizioł and Illusie–Temkin.

Automatic checks set aside as false positives: a run of the checks without the second folder named reports the change to the CrystallineCohomology README as a change outside the roadmap folder; that folder is this pull request's own.

## Source issues

- **Error** in abramovich-temkin2017 at the proof of Lemma 5.3.5, pp. 43–44: the source says the Rees monoid of an ideal I of a toric monoid P is saturated when P and I are; it should be when every multiple nI is saturated, failing for the lattice points of ℕ³ with 21a + 14b + 6c ≥ 42; affects the proof.
- **Error** in abramovich-temkin2017 at the proof of Corollary 5.3.6, p. 44: the source says the monoid ⊕ nJ is saturated because J is; it should pass to its saturation, as the corrected argument for Lemma 5.3.5 does; affects the proof.
- **Error** in abramovich-karu2000 at the proof of Lemma 5.2, p. 12: the source says the fibre ideal of the local model is saturated exactly when lattice points of σ map onto those of τ; it should ask this of σ and each face, since t = x²y fails; affects the proof.
- **Error** in denef2013 at §1 (last paragraph), with Proposition 2.1, pp. 1–2: the source says its material up to 2.5 holds over any field; it should be over perfect fields, since A¹ with D = V(t^p − a), a ∉ k^p, has no étale chart at D; affects a stated result.

## For the human reviewers

- Scope of the merge: this roadmap now cites CrystallineCohomology CR.5:log-algebra.7–10, which exist only in this pull request's revision of that roadmap (on main); the board's plan still lists them as four gaps against CR.5:log-algebra.3–4.
