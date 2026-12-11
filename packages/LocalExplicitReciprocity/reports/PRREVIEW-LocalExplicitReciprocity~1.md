# Review of LocalExplicitReciprocity (pull request #5337 at 1f9774c)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both about what the roadmap states rather than about a false formula. The comparison maps that define the regulator `λ_m^s` are given only as equation numbers of Kato 1999, so the map whose value the headline formula computes (with its sign `(−1)^(h−1)`) is not determined by the text; and the Milnor K-groups, their norms and the degree-`h` Galois symbol are cited to supplier sections that state only Steinberg symbols in `K₂`. There are three small corrections and two format notes. Kato 1999 could not be read from a legal place, so every locator into it is unverified; the humans are asked about the linked copy.

## R01 (P2) — The comparisons that define the regulator are named by equation numbers of Kato 1999 and never stated, so `λ_m^s` and the sign of the headline formula are not determined by the roadmap

§LER.2.2 is an identity with an explicit sign and constant, `(−1)^(h−1) · p^(−m(h+r)) / r!`. Its left side is the map of §LER.2.1, which is built from "the comparisons (2.2.6), (2.3.3) and (2.3.4) of Kato 1999" (§LER.1.2, line 52), from the de Rham Tate module "as in §2.4" (line 56), and from "the inverse of the comparison to the displayed target by the determinant of the connection isomorphism and Kato's comparison (4.2.7)" (lines 90–92). None of these is written out: the text does not say between which groups each comparison runs, for which filtration range, in which category the cohomology of the period quotients is taken, or which class and which order of cup product normalise the degree-one comparison. An implementer holding only the roadmap cannot tell `λ_m^s` from `−λ_m^s` or from a unit multiple of it, and the roadmap's own third Check of §LER.2.2 says the sign changes with the normalisation. The same holds for two objects §LER.2.1 uses as known: `D_dR` of a representation of `Gal(K̄/K)` for imperfect residue field, with its filtration and connection, is never defined, and the theorem that `V_pG` is de Rham with `D/Fil⁰D = K ⊗ Lie(G)` (which the hypothesis `Fil⁰D^♯ → Ω̂¹_K ⊗_K (D/Fil⁰D)` and the count `h − 1` rest on) is not a stated target.

How I know: I read Kato 2004 §§10.2–10.5 (pp. 191–194), which review the same material. There the statements are explicit: `D_dR(V) = H⁰(K, B_dR ⊗ V)` with its filtration and connection (10.2); the comparison `D_dR(V_pG) ≅ K ⊗ D(G)` with `D⁰ = coLie(G*)` and `D/D⁰ = Lie(G)` (10.3); vanishing in degrees `≥ 2` and the two isomorphisms out of `D^i/D^j`, the second by product with `log χ_cyclo` (10.4.1–10.4.2); and the dual exponential as a map from `H^(e+1)(K, V)` to the cokernel of `∇ : Ω̂^(e−1) ⊗ D^(1−e) → Ω̂^e ⊗ D^(−e)`, where `p^e = [κ : κ^p]` (10.5). The README states none of these.

The smallest change: in §LER.1.2 state, in the roadmap's own words, (a) `D_dR` with its filtration and connection and the de Rham property; (b) the comparison for `V_pG` with the two graded pieces named; (c) each of the three comparisons as a statement with source, target, filtration range and the class it is normalised by; (d) the dual exponential with its source and its cokernel target. In §LER.2.1 state the comparison "(4.2.7)" as an isomorphism between two named objects, with the orientation of the determinant. Keep the equation numbers as locators. Add one Check that pins the normalisation, for example the value at `h = 1`, `G = μ_(p^∞)`, `r = 0` against PadicHodgeRegulators §1.4 (`dualExp(log χ_cyclo) = 1`).

## R02 (P2) — §LER.2.1 cites K2SymbolsBrauer §§6.4, 6.7–6.9 for the Milnor groups `K_h^M(Y_n)`, their norm limit and the Galois symbol, and those sections state none of the three

§LER.2.1 (lines 84–87, needs line 96) uses the degree-`h` Milnor K-group of `Y_n` for every `h ≥ 1`, the inverse limit along norms, and "the ordered mod-`p^n` Galois symbol" into degree-`h` Galois cohomology. K2SymbolsBrauer §6.4 defines the Steinberg symbol of two commuting units in `K₂` of a ring, and §§6.7–6.9 are the identities `{r, 1−r} = 1`, `{r, −r} = 1` and skew-symmetry there. They give no group in degree `h ≠ 2`, no transfer, and no map to Galois cohomology. So for `h = 1` (the case NonordinaryCMSpecialValues uses) and for `h ≥ 3` the cited sections supply nothing, and for `h = 2` they supply the symbols but not the norms or the Galois symbol.

What exists: K2SymbolsBrauer §§5.4–5.8 define the Milnor ring of a field in all degrees with its symbols and functoriality, and §§10.6–10.25 the transfers for finite extensions with projection and degree formulas. The Galois symbol exists only in degree two (K2SymbolsBrauerPartII §5.0a, the adic Tate symbol with its Steinberg relation in continuous cohomology). SelmerIwasawaCohomology §0.11 gives `cor(κ_L(a) ∪ res x) = κ_K(N a) ∪ x`, which is the projection-formula case and not compatibility of a degree-`h` symbol with the Milnor transfer.

The smallest change: cite K2SymbolsBrauer §§5.4–5.8 and §§10.6–10.25, applied to each field factor of `Y_n`; and state here, as a target of §LER.2.1 with its own needs line, that the ordered cup of Kummer classes factors through `K_h^M(F)/p^n` for a field `F` of characteristic zero and commutes with transfer and corestriction for finite extensions (or cite a supplier section that states it in degree `h`, if one is added in this pull request). Say whether `K_h^M(Y_n)` means the product over the field factors.

## C01 — The folder has no `Suggested.lean`, and neither the README nor the description says which headline is not statable and why

A reader looking for the acceptance statement finds no file. The headline is §LER.2.2. At the pins it is not statable: the pinned libraries have `B_dR` only over a perfectoid base (Tau Ceti `RingTheory/Perfectoid/BDeRham`), no period ring with connection for imperfect residue field, and no regulator on norm-compatible Milnor symbols. A file consisting of the module docstring, naming §LER.2.2 and these missing carriers and stating nothing, would say so; the description would then mention that the roadmap carries no Lean statements.

## C02 — The proof route of §LER.2.2 is an itinerary through §§5.1–5.5 of Kato 1999 rather than a list of stated steps

"Follow Kato 1999 §5.1 to construct the maps from closed differential forms to filtered period cohomology" (lines 113–114) and the sentences after it name five source subsections in order but not what each proves: the source and target of the maps, the "signed compatibility", the "one-dimensional uniqueness calculation". A roadmap states the steps and cites the source for each. One sentence per step saying what is proved (for instance: which forms, on which scheme, map to which cohomology group, and what the uniqueness statement is unique among) with the subsection as its locator would do; "Follow" can go.

## C03 — The link labelled "author manuscript" for Kato 1999 points to an archived copy on another person's seminar page

The first reference (line 154) links a web-archive capture of a file under a Columbia course page that is not Kato's. A reader is told it is the author's manuscript, but the host does not show that, and section numbers such as §§2.1.7–2.1.10 and (4.2.7) are then numbers of that copy, which may differ from the printed article. Cite the journal article alone (Adv. Stud. Contemp. Math. (Pusan) 1 (1999), 57–126), and say which version the section and equation numbers refer to.

## N01 — Two code spans are opened and never closed

"`p)-divisible group" at lines 56 and 70 has a backtick where "`p`-divisible" is meant; on the rendered page the code font runs on to the next backtick (through "with an injected endomorphism order" at line 70).

## N02 — Brinon 2006 is in the references but no section cites it

Either give it a locator where it is used (the period rings of §LER.1.1 would be the natural place) or drop the entry.

## Questions for the author

- Does Theorem 4.3.1 of Kato 1999 carry the factor `(−1)^(h−1)` and `1/r!` exactly as in §LER.2.2, with `r = Σ s_i`? I could not read the paper. At `h = 2` the formula agrees in the power of `p`, the factorial and the derivative orders with Kato 2004 Proposition 10.12 (p. 198), whose sign the extraction I read does not show legibly.
- Are the hypotheses of §LER.2.1 (`Λ` a domain, finite free over `ℤ_p`; `T_pG` free of rank `h` over `Λ`; the connection map an isomorphism) exactly those of Kato 1999 §4.1, and is the isomorphism assumed there or proved? Same obstacle.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: `Ω̂^i_K`, dimension | κ perfect; κ = `F_p(q)`; κ = `F_p(ζ_N)((q^(1/M)))` | `dim Ω̂¹ = log_p[κ:κ^p]` = 0; 1; 1 (Kato04 line 2884, 3011) | agrees with both Checks of LER.1.1 | none |
| LER.1.1 construction of `B_dR^+` | read against Kato04 §10.1 | limit in n of algebra and PD ideals, rationalise each quotient, limit over cutoffs: same as Kato04 lines 2842–2844 | supported | none |
| LER.1.1 filtered Poincaré lemma | i-th filtered piece | terms `Ω̂^q ⊗ Fil^(i−q) B_dR`, shift −1 per degree (Kato04 (10.1.1), line 2895) | supported | none |
| LER.1.2 comparisons | Kato04 (10.4.1)–(10.4.2), 10.5 | source states them explicitly; README gives equation numbers only | not stated | R01 |
| LER.2.1 rank count | `dim_K D^♯ = h`, `dim Lie = 1` | `dim Fil⁰D^♯ = h−1`; target `dim = e·1`; so `e = h−1`; h=2 gives e=1, h=1 gives e=0 | consistent with Kato04 §10.6 and the Lubin–Tate Check | none |
| LER.2.1 coefficient twist | h = 2, r = k−2 | `Sym^r(T^∨) ⊗ det(T^∨)(h)` = `Sym^(k−2)(T)(3−k)`; Kato04 `Ch_m(k,k−1,j)` lands in `Sym^(k−2)(H¹)(1)` = `Sym^(k−2)(T)(3−k)` | agree | none |
| LER.2.1 Milnor groups, norms, Galois symbol | K2SymbolsBrauer §§6.4, 6.7–6.9 opened | only `K₂` Steinberg symbols of a ring; h=1, h=3: nothing supplied | not supplied | R02 |
| LER.2.2 formula | h=1, r=0; h=1, s=r_c−1; h=2, r=k−2, s=(k−j−1, j−1) | `+p^(−m)·(dθ/θω)(e_m)·ω`; `p^(−m r_c)/(r_c−1)!`; `−p^(−mk)/(k−2)!` with orders `k−j`, `j` | matches classical law and Kato04 Prop. 10.12 up to the sign the README flags | question |
| LER.2.2 Check 1 (rescale ω by unit c) | general s | product scales by `c^(−(h+r))`, `ω^(⊗(h+r))` by `c^(h+r)` | invariant, Check true | none |
| LER.2.2 Check 3 (h=2, r=0) | formula | `(−1)^(2−1) = −1` | Check true to the formula | none |
| PadicHodgeRegulators §1.4 convention | opened | section says "In the traditional indexing this is `exp*_{K,V^*(1)}`" | README's sentence true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| LER.1.1 | DerivedDeRhamCohomology §0.23 | yes | yes | p-bases and `dim Ω¹ = log_p[k:k^p]` |
| LER.1.1 | PadicPeriodRings §§3.1–3.3 | yes | yes | `B_dR^+`, topology, `t`, filtration, used for the perfect-residue comparison |
| LER.1.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.8–R07.1.9, R07.1.12–R07.1.14 | yes | yes for Tate module, connected–étale sequence, formal Lie group, dimension | the de Rham comparison for `V_pG` is not there: R01 |
| LER.1.2 | PadicHodgeRegulators §1.4 | yes | yes | dual exponential and its indexing convention |
| LER.2.1 | SelmerIwasawaCohomology §§0.8–0.11 | yes | yes for Kummer classes, limits, cup and corestriction | not the degree-h symbol: R02 |
| LER.2.1 | K2SymbolsBrauer §§6.4, 6.7–6.9 | yes | no | R02 |
| Downstream consumers | KatoEulerSystems §3a.1 | yes (this pull request) | yes | specialises LER.2.2 at `Λ = ℤ_p`, `h = 2` |
| Downstream consumers | NonordinaryCMSpecialValues §2.5 | yes (this pull request) | yes | height-one case |

- Source locators checked against the text: Kato 2004 §§10.1–10.5 and Proposition 10.12 (6 places); Kato 1999: 0 of 14 (unreadable).
- Library declarations opened: none needed; the pinned Tau Ceti was searched for `B_dR` and Milnor K carriers (`RingTheory/Perfectoid/BDeRham`, `FieldTheory/MilnorK`).
- Cross-roadmap citations resolved: 8 of 8 exist; 1 does not state what is used.
- Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. All six suppliers are on main and earlier in the merge order.
- Elaboration: no Lean file in the folder, nothing to elaborate (C01). The `#check` comparison was not run for the same reason.
- Duplication: no roadmap on main or open states period rings for imperfect residue field or Kato's 1999 theorem; KatoEulerSystems and NonordinaryCMSpecialValues cite it from here.
- Downstream use: Kato 2004 Proposition 10.12 via LER.2.2 (from "Downstream consumers" and KatoEulerSystems §3a.1), 7 clauses: K with finite p-basis → Conventions; G, Λ, T_pG → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.8, R07.1.14; connection isomorphism → LER.2.1 hypothesis, but `D_dR`, Fil, ∇ → no provider (R01); frame tower `Y_n` → LER.2.1; norm-compatible symbols in `K_h^M(Y_n)` → no provider (R02); `λ_m^s` → LER.2.1, comparisons unstated (R01); right-hand side → LER.2.2.
- Downstream use: height-one law of NonordinaryCMSpecialValues §2.5, same clauses at `h = 1`: `K_1^M` and its norm → no provider in the cited sections (R02).

Overlap check: read ModularIwasawaMainConjecturesPartII, KatoEulerSystems, NonordinaryCMSpecialValues; nothing shared (KatoEulerSystems §3a.1 owns the modular specialisation and the comparison with Proposition 10.12, NonordinaryCMSpecialValues §2.5 the CM specialisation, both citing §LER.2.2; ModularIwasawaMainConjecturesPartII states neither the period rings nor the local law). Ownership against the open revisions of KatoEulerSystems other than this pull request was not checked.

Source independence: 6 passages compared with 1 source (Kato 2004 §§10.1, 10.3, 10.4, 10.5, 10.9, Proposition 10.12), none shared; largest share Kato 1999, 14 of 17 locators; contents compared with Kato 1999: not possible, text and table of contents unreadable. From the locators alone the four sections run §2.1, §§2.2–2.4, §§3–4, Theorem 4.3 with §5, an order the needs lines LER.1.1 → LER.1.2 → LER.2.1 → LER.2.2 force.

Research link: §LER.2.2 is Theorem 4.3.1 of Kato (1999); Kato (2004), §10, uses its `h = 2` case (Proposition 10.12) to prove the explicit reciprocity law Theorem 9.5 for the zeta elements of modular forms. Rests on Kato 2004 pp. 189, 198 as read, and on the README's Downstream consumers.

## Not verifiable

- Kato 1999, every locator (§§2.1.1–2.1.12, 2.1.7–2.1.10, (2.2.6), (2.3.3), (2.3.4), §§2.2–2.4, §§3.1–3.2, 4.1–4.2, 4.1.2, 4.4, (4.2.7), Theorems 4.3.1 and 4.3.4, §§5.1–5.5, 5.1.11–5.1.13): the sources service finds no legal copy, and the linked copy is on a third party's page.
- The sign in Kato 2004 Proposition 10.12: the text extraction of p. 198 garbles the leading factor and no page image was available.
- Brinon 2006 is readable (Numdam) but the README cites it for nothing, so there was no locator to check.

Automatic checks set aside as false positives: none. The one check that failed (the folder lacks its Lean file) is real and is C01.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's first reference links a web-archive capture of Kato 1999 hosted on a Columbia seminar page that is not the author's, labelled "author manuscript" (`TauCetiRoadmap/LocalExplicitReciprocity/README.md` line 154). Whether that link may stand is yours to decide.
- **Not tested.** Kato 1999 carries 14 of the 17 source locators and could not be read: wording and arrangement were not compared with it, and the sign and constant of the headline formula were not checked against it.
- **Scope.** The journal of the main source (Adv. Stud. Contemp. Math. (Pusan)) is not openly archived; the theorem is restated and used in Kato 2004 (Astérisque 295, §10), which was read.
