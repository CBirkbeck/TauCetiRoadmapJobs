# Review of TiltingTheory (pull request #3310 at 7dfb933)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired, since T3.1 now takes the derived bimodule tensor–Hom adjunction, its unit and counit and the degree-zero comparison from DGAInfinity §5.1 and keeps only the transport to left modules, the resolution computations and the amplitude bounds; the two restated signatures elaborate, are true on the instances computed below, and close under no single tactic. There is one small correction (the link for Weibel's book points at a copy on another person's page), one format note and one question, none blocking. Of the new locators only Krause's Theorem 4.2 could be read; Bass, Weibel and Happel's contents page could not, which is recorded for the human reviewers together with the two unread primary sources of the previous review.

## C01 — The reference [W94] links a scan of Weibel's Chapter 2 on a third person's course page

The link in the References entry for [W94] (README line 177) is to a file under another mathematician's personal directory, not to the author or the publisher, so the roadmap would direct readers to a copy whose right to be there nobody here can vouch for; it is also the reason the two theorem numbers could not be checked for this review. The locator itself (Theorems 2.7.2 and 2.7.6, balancing of Tor and Ext) needs no link. Replacing the link with the publisher's page for the book (Cambridge University Press, DOI 10.1017/CBO9781139644136) keeps the citation and removes the question.

## N01 — The entry [KRS] gives no year or place of publication

Every other entry has them. The text read for this review is arXiv:1410.2822v1 (2014), where the uniqueness theorem is Theorem 4.2 as cited; if the published version (Expositiones Mathematicae, 2015) is meant, its numbering should be confirmed, or the arXiv version cited.

## Questions for the author

- T0.3 cites the definition of the little finitistic dimension as [Bass, §5, before Proposition 5.1]. Is the definition there, or among the definitions of the paper's introduction? The publisher's page refused the request, so the locator could not be opened.
- [Ha88] gives Chapter III, §2 as pp. 103–112. Does §2 end at p. 112? The publisher's contents file is on a host that could not be read here.

## Previous findings

- R01 — repaired: "Over the commutative ground ring `R`, transport the derived bimodule tensor–Hom adjunction of DGAInfinity §5.1, including its unit and counit, along its degree-zero comparison for `Bᵒᵖ` and `Aᵒᵖ`"; §5.1 is in the *Needs* lines of T3.1 and T3.3 and in the contract.
- C01 — repaired: both theorems take `[IsNoetherianRing A]` as a binder; `boundedTiltingEquivalence` takes `[HasDerivedCategory.{v} (FGModuleCat.{u} A)]` and the instance for the opposite endomorphism ring; `isNoetherianRing_opEnd` proves the latter's Noetherian property.
- C02 — repaired: T0.1 cites [KRS, Theorem 4.2], T0.3 [Bass, §5], T3.1 item 3 [W94, Theorems 2.7.2 and 2.7.6]; T3.3 cites [Ha88, Chapter III, §2] and [CPS86] as history only.
- N01 — repaired: "Its `Suggested.lean` names the adjunction target `TauCeti.BalancedTensorProduct.nonempty_bimodLeftHomAdjunction`."
- N02 — repaired: "`README.md` is the roadmap. This file states its headline targets against the pinned libraries."

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| T0.1 basic representative, [KRS, Thm 4.2] | `M = S ⊕ S`; KRS line 451 | `add M = add S`, basic representative `S`; source: two decompositions into objects with local endomorphism rings agree up to permutation | holds; locator supports | N01 |
| T0.3 duality for the injective counterpart | `A = k[ε]/(ε²)` | finite injective dimension ⇒ injective = projective, supremum 0; `findim Aᵒᵖ = 0` | holds; Bass not read | question |
| T3.1 item 2, sides of the transport | left `B`-module as right `Bᵒᵖ`-module; DGAInfinity §5.1 Check (main, lines 1076–1077) | `D(Bᵒᵖ)` of right DG modules ≃ `DerivedCategory (ModuleCat B)`; `N ↦ N ⊗_{Bᵒᵖ} U` is `U ⊗_B N`, right `Aᵒᵖ` = left `A` | consistent with supplier | none |
| T3.1 item 2, supplier statement | DGAInfinity §5.1 (main, lines 1062–1064) | supplier: derived tensor of bimodules by semi-free resolutions, derived Hom, units, counits, over commutative `k`; here `k = R`, `U` `R`-central | cited, not restated | none |
| T3.1 item 3 amplitudes | `A = B = U = k`, `X = k`; `ℤ/2 ⊗ᴸ ℤ/2` of the supplier's Check; `X = Hʲ[−j]` | `d = e = 0`: `[0,0]` both; `d = 1`: degrees `−1, 0` ⊆ `[a−1,b]`; shift by `j`: `[j−d,j]`, `[j,j+e]`, union over `a ≤ j ≤ b` gives `[a−d,b]`, `[a,b+e]` | holds | none |
| T3.2 / `isNoetherianRing_opEnd` | `A = 0`; `T = A`; `T` not f.g. (`k^(ℕ)`) | zero ring Noetherian; `End_A(A)ᵒᵖ ≅ A`, Noetherian; `End_k(k^(ℕ))` not Noetherian, excluded by `FGModuleCat` | proved in the file; hypothesis needed | none |
| T2.3 / `boundedTiltingCorrespondence` (binder form) | `n = 0`, `A = k`; `A = 0` | `{add k}` ↦ `⊥(k^⊥)` = all of `FGModuleCat k`, the only resolving class; singleton ↔ singleton | same statement as before; `IsNoetherianRing A` is a proposition, no instance clash | none |
| T3.3 / `boundedTiltingEquivalence` (binder form) | `T = A`; `A = 0`; two universes `v`, `w` for the derived categories | `B = End_A(A)ᵒᵖ ≅ A`, identity equivalence, `B ↦ A`; zero categories; derived-category instances independent | true for every choice of instances | none |
| T3.3 route through §5.1 and §6.4 | right `E`-modules against left `B`-modules; `t · op(f) = f(t)` | `m·f = op(f)·m`; `(t·op(f))·op(g) = g(f(t)) = t·op(g∘f)`: `T` is an `(A,B)`-bimodule, as T3.1 requires | consistent | none |

The rows for the untouched statements stand as in the previous review, of `4a6f6c3`.

- Source locators checked against the text: 1 (KRS line 451, Theorem 4.2, arXiv v1); 3 not readable (Bass, W94, Ha88).
- Library declarations opened at the pin: `Module.Finite.linearMap_of_isNoetherian` (`TauCeti/Algebra/Module/LinearMap/Finite.lean`, line 34: `P` finite over `A`, `M` Noetherian over `R`, commuting actions, conclusion `Hom_A(P,M)` finite over `R`); `IsNoetherianRing.of_finite` (`Mathlib/RingTheory/Noetherian/Basic.lean`, line 339).
- Cross-roadmap citations resolved on main: DGAInfinity §5.1 (lines 1046–1079) and §6.4 (lines 1241–1250), NoncommutativeFlatness §0.7 (line 343; the named target at line 364 and in its `Suggested.lean`, line 1002), DerivedModuleAlgebra §0.I.1 (line 643).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head; none set aside. Elaboration of `Suggested.lean`: six `sorry` warnings and nothing else.
- Elaborated types of the three changed declarations compared with the README: the Artin binders and the instance binders are all present; nothing changed. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) on the two restated sorried theorems: neither closes; `infer_instance` does not find the instance that `isNoetherianRing_opEnd` proves.
- Pull request text: the title and description agree with this head (new roadmap, §5.1 and §6.4 reused, caller's derived-category instances, separate Noetherian lemma, six `sorry` warnings); changes outside the folder: none.
- Overlap check: read ArtinAlgebras, NoncommutativeFlatness, GrothendieckEulerForms and QuiverRepresentations as in the previous review, and DGAInfinity §§5.1, 6.4 again; the derived tensor–Hom adjunction of bimodules is owned by DGAInfinity §5.1 and is now cited; nothing else shared. The tilting modules of QuantumGroupsAtRootsOfUnity (open) are those of a highest weight category, which this roadmap's scope excludes.

Source independence: changed passages only; 1 passage compared with 1 source (KRS), none shared; Bass, W94 and Ha88 not readable; largest share AR, 5 of 27 locators (the 22 counted before and the 5 this change adds), its text not readable; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: Layer 2 is the correspondence of Auslander–Reiten (1991, Theorem 5.5) that Iyama–Zhang (2019, Theorem 2.1) restate and build on; Layer 4 is Iyama's rejective-chain interface used by Tsukamoto (2020); Layer 3 is the Cline–Parshall–Scott, Happel, Rickard tilting equivalence. Rests on the README's references and the three texts read.

## Not verifiable

- [Bass] §5, before Proposition 5.1: the publisher's page refused the request.
- [W94] Theorems 2.7.2 and 2.7.6: no legal copy; the README's link is a third person's page and was not opened.
- [Ha88] Chapter III, §2, pp. 103–112: the publisher's contents file is on a host that could not be read here.
- [CPS86]: paywalled; cited as history, without a locator.
- [AR], [AS], [Miy86], [Ri]: as in the previous review (paywalled or refused); [IZ] read as arXiv:1801.04738v3.
- [KRS] was read as arXiv:1410.2822v1, not the published version.

## Source issues

- none

## For the human reviewers

- **Not tested.** Auslander–Reiten 1991, the source with the largest share of locators (5 of 27), could not be read: wording and arrangement were not compared with it.
- **Not tested.** Auslander–Smalø 1981, Theorem 2.4, the only source of the headline T1.4, could not be read; the statement in the README is the standard one.
- **Licence.** README line 177 links Chapter 2 of Weibel's book as a file under another person's directory on a university host; the status of that copy could not be settled (C01 proposes the publisher's page).
