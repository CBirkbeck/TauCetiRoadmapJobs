# Review of SchemeAndStackFoundations (pull request #9840 at d3b83dd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `aac8f86`, with the pull request's title and description read against this head. The two repairs asked for in §4.27 (Jouanolou's device) are made and are correct: its *Needs:* line now names the three Tau Ceti declarations the statement is built on, and the citation of Asok's note now says that the note works with separated Noetherian schemes while the route does not. The description states the clash of the id §4.27 with another open pull request and who renumbers. No findings; one small correction, which records that clash and asks for no change now; no format notes; nothing is left for a human to decide.

## C01 — §4.27 is also the id that another open pull request adds to Layer 4, for a different section

TwistedBundlesAndHermitianPencilsPartII (#7915) adds its own §4.27 at the end of this roadmap's Layer 4 (*Connectedness of zero schemes of regular sections of ample line bundles*). The second to merge renumbers its addition and its citations. The description now says this, and says that the renumbering falls on this pull request (the shared-folder order puts #7915 first), with the places in CrystalsAndSyntomicWindows that follow the new id: 1.2(i), 1.2(j), the Dependencies of Layer 1, the Scope and ownership and the supplier contracts. I checked each of those five places at this head; they are the only citations of §4.27. Nothing is to be changed before the rebase.

## Previous findings

The previous report had no findings; its three small corrections at this head:

- C01 — repaired, as far as it can be before a rebase: the description names #7915's §4.27, the order and the citations that follow the renumbering; the remark is kept above as the one record of the shared id.
- C02 — repaired: "*Needs:* §0.1, §0.2, §2.3, §2.6; Mathlib …; Tau Ceti `AlgebraicGeometry.Scheme.Modules.nonvanishingLocus`, `TauCeti.AlgebraicGeometry.relativeSpecSymmetricAlgebraPullbackHomEquiv`, `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_finset_nonvanishingLocus_eq_of_dvd`."
- C03 — repaired: "Proposition 4.3 and Remark 4.4, stated there for separated Noetherian schemes; the route above uses neither hypothesis)."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.27 *Needs:* `AlgebraicGeometry.Scheme.Modules.nonvanishingLocus` | opened at the pin, `TauCeti/AlgebraicGeometry/LineBundle/NonvanishingLocus.lean` | `def nonvanishingLocus {U : X.Opens} (s : Γ(M, U)) : X.Opens` in namespace `AlgebraicGeometry.Scheme.Modules` (no `TauCeti.` prefix, as cited); it is the `X_{s_j}` of the statement | name and object agree | none |
| §4.27 *Needs:* `TauCeti.AlgebraicGeometry.relativeSpecSymmetricAlgebraPullbackHomEquiv` | opened at the pin, `TauCeti/AlgebraicGeometry/RelativeSpec/SymmetricAlgebra/Basic.lean` | takes `F : QuasicoherentSheaf X`, `T : Over X`; morphisms `T → Spec_X(Sym F)` over `X` ↔ maps `q^*F → O_T`; with `F = E` this is the first half of bullet 2 | name and object agree | none |
| §4.27 *Needs:* `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_finset_nonvanishingLocus_eq_of_dvd` | opened at the pin, `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean` | ample class ⇒ `D > 0`, finite set `S` of affine opens with `sSup S = ⊤`, each a non-vanishing locus of a section of `L^{⊗P}` for every `P > 0`, `D ∣ P`; gives the opening remark with `L_j = L^{⊗D}` | name and object agree | none |
| Scope clause on Asok09, Proposition 4.3 | Asok09 line 14 (printed p. 1); `ℙ¹` over a non-Noetherian `A` | the note's convention: "scheme" means separated Noetherian; the route uses `isAffine_of_isAffineOpen_basicOpen` (no hypothesis on `X`) and vanishing of `H¹` on affine `T` only; `f_0 + f_1 = 1` on `X̃` over any `A` | clause true | none |

The rows of the previous review for the untouched statements of §4.27 (its five bullets, the route, the three Checks) stand as in the previous review, of `aac8f86`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.27 | §0.1, §0.2, §2.3, §2.6 (this roadmap) | yes | yes, as in the previous review; the line's own-section part is unchanged | own sections |
| 4.27 | Mathlib `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen`, `AlgebraicGeometry.IsAffineOpen` | yes | yes | unchanged |
| 4.27 | Tau Ceti: the three declarations of the first table | yes, at the pin | yes | added by this change; no other roadmap is cited |

- Source locators checked against the text: 1 (the convention of Asok09 on its first page, which the new clause reports). None of the fifteen sampled targets lies in the changed passage or cites it.
- Library declarations opened at the pin: 3 in Tau Ceti (files in the first table), each under the fully qualified name the README writes.
- Cross-roadmap: the changed lines cite no other roadmap. The 5 places of CrystalsAndSyntomicWindows that cite §4.27 at this head (1.2(i), 1.2(j), Layer 1 Dependencies, Scope and ownership, supplier contracts) are unaffected by the change.
- Merge base against head: 48 lines added, 0 removed; one heading added (§4.27, after §4.26, the last unit of Layer 4); no layer or item removed or retitled; no fingerprint of an existing unit changes; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 168 roadmaps, 1180 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head.
- Elaboration of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` with `lake env lean`: exit 0, every warning "declaration uses sorry".
- Pull request's text against this head: the title names the roadmap the pull request adds; for this folder the description says it adds new sections at the end of a layer and nothing else (true: §4.27 only), that #7915 adds a different §4.27 and #7915, #8268 and #8589 each a §4.26 that `main` already has (checked at the three heads: true), and that outside the new folder the diff changes only this README (true: no other path differs from `main`). No sentence contradicts the head.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared (the only shared id is §4.27 with #7915, C01).

Source independence: changed passages only; 1 passage (the scope clause) compared with 1 source (Asok09), none shared; largest share of the locators the pull request adds: Asok09, 2 of 3; contents not compared (no layer added, removed or reordered); Jouanolou 1973 could not be read.

Research link: SchemeAndStackFoundations is the shared scheme, stack and cohomology foundation of the arithmetic roadmaps (README Summary). The added §4.27 is Jouanolou's device (Jouanolou 1973, in Thomason's form as Asok 2009 presents it), a standard tool of K-theory and A¹-homotopy theory (Asok09 §1); CrystalsAndSyntomicWindows 1.2(i)–(j) uses it to lift points along henselian pairs.

Scope: mainstream mathematics — §4.27 is Jouanolou's device: Jouanolou 1973, Lecture Notes in Mathematics 341 (*Higher K-Theories*), Springer, pp. 293–316, venue verified from its Crossref record (text paywalled); Thomason's form after Weibel 1989 as Asok's author-page note cites it. A repair-free addition of a published statement; no cited author matches CBirkbeck.

## Not verifiable

- Jouanolou 1973, Lemme 1.5: the Springer chapter is paywalled and recorded as uncertified; cited by its locator.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
