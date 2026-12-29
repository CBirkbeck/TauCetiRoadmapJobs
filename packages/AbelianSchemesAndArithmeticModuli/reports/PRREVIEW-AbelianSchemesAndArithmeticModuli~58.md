# Review of AbelianSchemesAndArithmeticModuli (pull request #9810 at 49522a4)
**Verdict:** accepted

**Summary.** The bibliography repair is correct and no blocking finding remains in this incremental re-review. There is one small correction about overlapping additions and three carried-forward format notes, none blocking. SGA 7 I remains cited by locator without verification of its text; no new decision is requested of the human reviewers.

## C01 — The shared-folder order omits the conflicting additions in #9941

The description's `merge-order` block does not place #9941, although it assigns two of this pull request's new identifiers to different subjects. In #9941, `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md` line 856 assigns A1.10 to Jacobson-radical rigidity, and line 1270 assigns A2.11 to polarized limit descent; here those identifiers name the isomorphism and duality loci (lines 856 and 1242). Add #9941 to the shared-folder paragraph with an explicit order: the second to merge renumbers its distinct additions and their citations. The existing order against #9836 already covers the shared A2.12 biextension section.

## N01 — Untouched text: the README's dependency and consumer summaries omit the additions

The A1 and A7 Dependencies lists (lines 911 and 4897) and Downstream consumers (line 4923) retain the omissions noted previously: the new sections' needs and AbelianDualityAndLifting's uses are not summarized there. These lists are unchanged from the base; any cleanup belongs in a separate change.

## N02 — “Biadditive class” in A2.11 is explained only in A2.12

At lines 1245–1246, “for instance one whose additivity bundles (A2.12) are trivial” would make the intended meaning explicit.

## N03 — The splitting example in A2.12 would benefit from a disconnected-base qualification

At line 1314, “one for each locally constant integer `a` on `S`” would include componentwise exponents; the displayed constant-integer splittings remain examples.

## Previous findings

The previous report contained no R-numbered findings.

- C01 — repaired: References, lines 5678–5685, now includes Stacks 054F, both EGA IV₄ corollaries with their printed pages, and SGA 7 I, Exposé VII.
- N01 — not repaired: the dependency and consumer summaries are unchanged; carried above only as a note on untouched text.
- N02 — not repaired: A2.11 still uses “biadditive” before the additivity bundles are described in A2.12.
- N03 — not repaired: A2.12 still lists constant integer exponents; the disconnected-base clarification remains a format note.

## Verified sound

| statement | instances tried | values computed on each side | result; change |
|---|---|---|---|
| A1.10; EGA IV₄ 17.9.5 | Identity over `k[ε]/(ε²)`; reduction `Spec k → Spec k[ε]/(ε²)` | Identity: fibre and total map invertible. Reduction: fibre invertible, total kernel `(ε) ≠ 0`; source is not flat. | Correct locator and flatness hypothesis; none |
| A1.10; EGA IV₄ 18.12.6 | `Spec k → Spec k[t]`, `t ↦ 0` | Closed immersion = true; proper monomorphism = true; fibres at 0 and elsewhere have ranks 1 and 0. | Correct equivalence and printed page; none |
| A1.10; Stacks 054F | `η ⇝ (t)` in `Spec k[t]` | `R = k[t]_(t)`; generic image `(0) = η`, closed image `(t)`; both prescribed images agree. | Correct DVR specialization locator; none |
| A1.10 isomorphism locus | `[2]` on an elliptic curve and the dimension-zero abelian scheme over two components | Fibre degrees `(4,1)`; isomorphism flags `(false,true)`; locus equals the second component, open and closed. | Holds; no statement changed |
| A2.11 duality locus | Poincaré bundle; trivial bundle with `dim A > 0` | `c_P = id`, locus `S`; `c_P = 0`, positive-dimensional kernel, locus empty. | Holds; N02 changes terminology only |
| A2.12 splitting example | Trivial row over `S = Spec k ⊔ Spec k`, `Y = 𝔾_m` | Exponents `(0,1)` give `(1,y)` and `(y,y)`; each preserves multiplication; no constant integer gives both. | N03; componentwise clarification |

The other adversarial rows stand as in the previous review of `0da11d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.10 | SchemeAndStackFoundations §0.9 | yes | yes | Noetherian approximation and descent of finitely presented schemes, morphisms and properties; applied affine-locally |
| A2.12 | SchemeAndStackFoundations §1.15 | yes | yes | Multiplicative group, torsors, and triviality equivalent to existence of a section |

- Source locators reopened: 3, in 2 sources: EGA IV₄ Corollaires 17.9.5, printed p. 80, and 18.12.6, printed p. 182; Stacks Tag 054F.
- Library declarations reopened: 2, Mathlib `Scheme.Hom.isOpen_quasiFiniteAt` and `IsFinite.of_isProper_of_locallyQuasiFinite`, `Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`, lines 291 and 373.
- Supplier citations re-resolved: 2 above; overlaps #9941 and #9836 read at their heads. The seeded sample contains no changed target.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; no failure set aside.
- Dependency check rerun: `depcheck: 170 roadmaps, 1175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration rerun: `lake env lean` on `Suggested.lean` exited 0, with 22 warnings, all `sorry`; no Lean signature changed since `0da11d3`.
- Record and PR prose: five added sections and one added theorem accurately described; no removed layer or declaration, no folder fingerprint requiring classification, `core = true`; outside-folder diff empty after the authorized exclusions.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory; the bibliography adds no owned object. General abelian-scheme duality and the Poincaré bundle remain owned here; the first two consume them. Distinct same-id additions in #9941 are C01; #9836 carries the shared A2.12 with an order already stated.

Source independence: changed passages only; 2 readable bibliography entries compared with 2 sources, including 3 locators; only bibliographic titles and standard names are shared. EGA IV₄ has the largest share of the added locators, 2 of 4. No layer was added, removed or reordered, so the previous arrangement check stands. SGA 7 I remains uncertified.

Research link: the roadmap develops abelian schemes over general bases (duality, the Poincaré biextension, isogenies, degenerations) as in Faltings–Chai 1990 and Deligne 1974. The added sections are the duality and biextension inputs that AbelianDualityAndLifting takes on its route to the Birch–Swinnerton-Dyer formula over global function fields. This rests on the README's Summary and references and on that roadmap's README.

Scope: mainstream mathematics — the added sections rest on EGA IV₄ (*Publ. Math. IHÉS* 32, 1967; read on Numdam, Corollaires 17.9.5 and 18.12.6), the Stacks project (Tag 054F) and SGA 7 I, Exposé VII (Springer LNM 288, 1972; not opened). The roadmap's subject is carried by Faltings–Chai (Springer Ergebnisse 22, 1990).

## Filed text

Filed text: none found.

## Not verifiable

- SGA 7 I, Exposé VII: its text remains paywalled and settled as uncertified; the bibliography explicitly cites it by locator alone.

## Source issues

- none

## For the human reviewers

- none
