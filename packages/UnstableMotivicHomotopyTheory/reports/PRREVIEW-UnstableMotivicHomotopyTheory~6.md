# Review of UnstableMotivicHomotopyTheory (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the 56 changed lines introduce no new defect. The scope section now says how `H•(S)` and the Grassmannians here relate to the construction of SchemeKTheoryOperations §6.9, the false consumer sentence is gone, the proof of §4.2 target 3 covers every closed embedding, and the descent spectral sequence of §1.2 target 4 has its construction, its fringe and its locators. There are no small corrections and no format notes; the missing `core = true` stays deferred, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: the consumer sentence is removed; the scope bullet now reads "Its §6.9 constructs, over a regular Noetherian separated base … takes nothing from this roadmap, and owns that construction over such a base", with the equivalence by §2.1 target 3.
- C01 — repaired: "For `GL_n`, `𝔾_m` and `μ_ℓ` in their tautological representations … For any `ρ`, an `m`-tuple spanning `𝔸ⁿ` has stabilizer `ker ρ = 1`".
- C02 — not repaired: deferred (D01)
- N01 — repaired: target 4 now cites Morel–Voevodsky §2.1, Definitions 1.29 and 1.31, Propositions 1.26 and 1.36, Theorems 1.34 and 1.37, and states the fringe: "`E_2^{p,q}` is defined for `0 ≤ p ≤ q`".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 target 4, descent spectral sequence as the Postnikov tower sequence | fibre index `n`, `π_i` of sections; `X = Spec k`; `X = ℙ¹_k`, `F = K(𝔾_m, n)` | fibre pointed by `x`, so it is `K(π_n, n)` and `π_i = H^{n−i}`; `p = n − i`, `q = n` gives `π_{q−p}`; `dim 0`: only `p = 0`, `π_q F(k)`; `ℙ¹`: `π_n = k^×`, `π_{n−1} = ℤ` | agrees | none |
| §1.2 target 4, fringe sentence | `(p, q) = (0, 0), (1, 1), (0, 1), (1, 2)` | `H⁰(π_0)` pointed set; `H¹(π_1)` non-abelian `H¹`, pointed set; `H⁰(π_1)` group; `H¹(π_2)` abelian group | true | none |
| §1.2 Check, sharpness of `p ≤ dim X` | `ℙ¹` over a field, `K(𝔾_m, n)`, `n ≥ 1`; `n = 0` | `E_2^{1,n} = Pic(ℙ¹) = ℤ ≠ 0`, `dim = 1`; for `n = 0` the term `(1, 0)` has `p > q`, undefined, so `n ≥ 1` is needed | true | none |
| §2.1 target 3, pointed comparison | `h_t` on `U`, `∅`, `U ⨿ V`; negative control `G`-sets (Check of §0.1) | `h_t(U) = pt`; `pt` at `∅`; `pt = pt × pt`: radditive sheaf, representable so cofibrant by §0.1 target 6; for `G ≠ 1` the point is not cofibrant and the argument would fail | holds; hypothesis used | none |
| §4.2 target 3, free locus for any `ρ` | `𝔾_m → GL_2`, `t ↦ diag(t, t²)`; tuple `(e₁, e₂)`; vector `(0, 1)` | stabilizer of `(e₁, e₂)`: `t = 1`; `(0, 1)` has stabilizer `μ_2` and does not span, so it is outside the spanning tuples; point exists for `m ≥ n = 2` | true | none |
| Scope bullet on SchemeKTheoryOperations §6.9 | its README at this head | 0 occurrences of this roadmap's name; §6.9: regular Noetherian separated finite Krull dimension, pointed simplicial Nisnevich sheaves localized at `𝔸¹`-equivalences, "No later motivic roadmap is a prerequisite"; here `S` Noetherian of finite Krull dimension | each clause true | none |
| Downstream consumers paragraph | this README | 1 occurrence of SchemeKTheoryOperations left, in the scope bullet; consumers name MotivicSteenrodOperations only | true | none |

The rows for the other statements stand as in the previous review, of `96c6482`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | KanQuillen §1.4.3 | yes, at the head of the open pull request that adds it | yes; the line is only rewrapped | |
| §0.5 | BousfieldLocalization §§1.1.1, 1.1.2, 1.1.3, 2.1.1, 2.1.3, 2.2.1, 2.2.3 | yes, at the head of the open pull request that adds it | yes; the line is only rewrapped | |
| §0.5 | WeakFactorizationSystems §2.1.1; ModelCategories §§4.1, 3.3, 2.1, 2.2 | yes, on main | yes, unchanged citations | |
| §1.2 | SchemeAndStackFoundations §§2.13, 2.14; GeneralizedCohomology §2.1 | yes, on main | yes: §2.14 is the section on Nisnevich points and cohomological dimension that the convergence in target 4 uses | |
| §2.1 | SchemeAndStackFoundations §§2.3 and 2.6 | yes, on main | yes, unchanged citations; the line gained this roadmap's own §§0.1, 0.3, which the new pointed argument uses | |
| §4.2 | SchemeAndStackFoundations §§1.17, 1.15 | yes, on main | yes: §1.15 gives torsors, torsor classes and representability of torsors, §1.17 the geometric-quotient predicate for `U_m/G`; the line is unchanged, and the changed sentences of target 3 (the stabiliser of a spanning tuple is `ker ρ = 1`) use linear algebra only | the twist `(E × 𝔸ⁿ)/G` of the untouched text is the contracted product of SchemeAndStackFoundations §1.16, which the line does not name |
| Scope | SchemeKTheoryOperations §6.9 | yes, this pull request and main | yes: constructs the pointed category and the Grassmannian itself over a regular base | |

- Incremental re-review of 56 changed lines since `96c6482`: seven hunks of the README; `Suggested.lean` and `metadata.toml` unchanged. No layer, section, target or source is added.
- Source locators checked against the text: 6, all in Morel–Voevodsky §2.1 (Definition 1.29, MV99 line 470; Definition 1.31, line 493; Proposition 1.26, line 446; Theorem 1.34, line 539; Proposition 1.36, line 552; Theorem 1.37, line 557), each stating what target 4 takes from it. Of the seeded sample only §1.2 falls in the changed text.
- Cross-roadmap citations resolved this round: 7 rows above. No id of this roadmap is dropped or renamed.
- Dependency check: `depcheck: 56 roadmaps, 191 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s)`; the citations of KanQuillen and BousfieldLocalization are read at the head of the open pull request that adds them.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 55, 68, 87) and nothing else; the file is unchanged, so the signature comparison and the one-tactic probes of the earlier reviews stand.
- Pull request text against this head: the paragraph on this roadmap and the paragraph on SchemeKTheoryOperations agree with the README, which no longer contradicts the latter; the description now lists the pull request that adds the two ModelCategoryTheory Parts as merging first. Changes outside the pull request's fifteen roadmap folders and its fingerprint record: none. The fingerprint report lists no unit of this folder.
- `metadata.toml` still has only `topic = "math.AG"` (D01).

Overlap check: read SchemeKTheoryOperations (this pull request), BousfieldLocalization, KanQuillen and MotivicHomotopyAndCobordismDictionary (open), ModelCategories and GeneralizedCohomology (main); model-categorical `H•(S)` and the Grassmannians over a regular base: SchemeKTheoryOperations §6.9 owns its construction there, this roadmap owns the general one and states the equivalence; left Bousfield localization and the diagonal lemma: BousfieldLocalization and KanQuillen, cited; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (target 4 of §1.2 against Morel–Voevodsky §2.1, pp. 57–60), none shared; the arrangement is unchanged and was not compared again (previous result: largest share HW19 and MV99, 49 locators each of about 125; independent).

Research link: Layers 0–2 and 5 are the model-categorical foundations that Haesemeyer–Weibel (2019, Chapters 12–13) set up for the proof of the norm residue theorem; Layers 3–4 are Morel–Voevodsky's (1999) purity and classifying-space theorems, which Voevodsky (2003) uses to construct reduced power operations. Rests on the README Summary and on the sources read.

Scope: mainstream mathematics — headline targets in Morel–Voevodsky, Publ. Math. IHÉS 90 (1999); Haesemeyer–Weibel, Princeton University Press (2019); Voevodsky, Publ. Math. IHÉS 98 (2003) and J. K-Theory 5 (2010); venues verified by Crossref DOI records and the Numdam and arXiv texts at the previous head; no source author matches kim-em.

## Not verifiable

- Blander, *Local projective model structures on simplicial presheaves* (K-Theory 24, 2001): paywalled, not read; §1.2 target 6 cites it without a theorem number (untouched text).
- Quillen, *Homotopical Algebra*, Chapter II §4 (Springer LNM 43), cited in §0.3 target 7: not read (untouched text).
- The numbering of the printed Haesemeyer–Weibel book: only the authors' version of 27 June 2018 was read at the earlier heads, whose numbers the README says it uses.

## Source issues

- none

## For the human reviewers

- none
