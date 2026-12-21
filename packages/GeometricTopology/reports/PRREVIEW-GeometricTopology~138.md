# Review of GeometricTopology (pull request #7237 at 25eeacc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `ae4b878`, with the title and description read against this head. The three small corrections the previous review made to this pull request's own text are repaired: the consumer entry is complete, §7.5 now states and cites the homotopy invariance of relative homology that its homotopy-equivalence clause uses, and the description no longer gives this roadmap the absolute seminorm. Accepted, with no finding; one small correction (an inherited gap in untouched text) and two format notes remain, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: *Scope and ownership* records a gap of FourManifolds addressed to this roadmap that nobody meets

The sentence at README line 10865 says FourManifolds' contract `gap:tangent-microbundle-stable-classifier`, addressed to this roadmap, is met neither here nor by Part II. This pull request did not write it, and it is for a separate pull request. The repair there: state the stable classifier of the tangent microbundle as a new section at the end of Layer 11 (triangulations and PL structures) and cite it from FourManifolds, or state it in FourManifolds if it is special to that roadmap; the sentence then names an owner instead of a gap.

## N01 — 7.5 cites no source, though the README already cites one that defines this norm

Thurston's notes §6.5, which Layer 7.3 already cites for Lemma 6.5.4, define this norm (the quotient of the chains of `M` by those of `A`, normed by the simplices off `A`). "(Thurston, §6.5)" at the definition would anchor it.

## N02 — Layer 7's *Dependencies* and the library contracts do not name the carriers 7.5 uses

Layer 7's *Dependencies* (lines 8336–8354) and the *From Tau Ceti* and *From Mathlib* contracts mention neither `TopPair.singularHomology`, nor `TopPair.Homotopy.congr_singularHomologyMap`, nor Mathlib's `TopPair` and `TopPair.Homotopy`; they occur only in 7.5 itself. One clause in each would keep them complete.

## Previous findings

The previous report had no finding (no R-numbered point). Its small corrections and format notes:

- C01 (consumer entry incomplete) — repaired: "with Layers 7.1, 7.2, 7.3 and 7.3.1 and Layers 8.1, 8.2, 8.3, 8.3.1, 8.4, 8.5, 8.5.1 and 8.6" (lines 10544–10546); equals the set the consumer cites.
- C02 (homotopy invariance uncited) — repaired: "Maps of pairs homotopic through maps of pairs induce the same map on `H_k(X, A; ℝ)`, so a homotopy equivalence of pairs (a map of pairs with a homotopy inverse of pairs …) preserves it"; *Needs:* names the lemma.
- C03 (description, ownership of the absolute seminorm) — repaired: "so it belongs to GeometricTopology, whose Layer 7 uses Tau Ceti's absolute `ℓ¹` seminorm and simplicial volume for the proportionality theorem and Mostow rigidity."
- C04 (inherited gap, untouched text) — not repaired: line 10865 unchanged; written again as C01 above.
- N01 (no source on 7.5) — not repaired: written again as N01.
- N02 (Dependencies and contracts) — not repaired: written again as N02, with the two names the repair added.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.5: maps of pairs homotopic through maps of pairs induce the same map on `H_k(X, A; ℝ)` | pinned `TopPair.Homotopy.congr_singularHomologyMap`; Mathlib `TopPair.Homotopy` | lemma: `singularHomologyMap f R n = singularHomologyMap g R n` for `H : Homotopy f g`, any `n : ℕ`; `Homotopy` = homotopies on `X` and on `A` in a commuting square | holds, as cited | none |
| 7.5: a homotopy equivalence of pairs preserves `‖·‖₁` | `g` an inverse of pairs with `g∘f ≃ id` through pairs; the inclusion `(D², S¹) → (D², D² ∖ 0)` | `‖α‖ = ‖g_* f_* α‖ ≤ ‖f_* α‖ ≤ ‖α‖`; the inclusion (equivalence on each space separately, no inverse of pairs) is excluded by the parenthesis | holds | none |
| 7.5: a map of pairs does not increase `‖·‖₁` (context of the changed sentence) | constant map `([0,1], {0,1}) → (pt, pt)`; `z ↦ z²` on `(D², S¹)` | `0 ≤ 1`; `2x ≤ x` forces `x = 0`, consistent with `‖[D², S¹]‖ = 0` | holds | none |
| Downstream entry, lines 10544–10546 | every citation of this roadmap in the consumer's README at this head | consumer cites §§7.1, 7.2, 7.3, 7.3.1, 7.5, 8.1, 8.2, 8.3, 8.3.1, 8.4, 8.5, 8.5.1, 8.6; entry names the same thirteen | true and complete | none |

The rows for the untouched statements stand as in the previous review, of `ae4b878`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.5 | Tau Ceti `TopPair.Homotopy.congr_singularHomologyMap` | yes, `AlgebraicTopology/Singular/Homotopy/Invariance.lean` | yes: homotopic maps of pairs induce equal maps on relative singular homology, every degree, any coefficients | library declaration |
| 7.5 | Mathlib `TopPair.Homotopy` | yes, `Mathlib/Topology/Category/TopPair.lean` | yes: a pair of homotopies compatible with the inclusions | library declaration |
| Downstream entry | ScalarCurvatureAndHyperbolicVolume §4.1 | yes, at this head | yes: defines `‖M, ∂M‖` by §7.5 and uses its monotonicity | the changed sections cite no other roadmap on a *Needs:* line |

- Library declarations opened at the pin (2 new): `TopPair.Homotopy.congr_singularHomologyMap` (Tau Ceti), `TopPair.Homotopy` (Mathlib). The other carriers of 7.5 were opened in the previous review and are unchanged.
- Cross-roadmap: the consumer's 30-odd citations of this roadmap read at this head and reduced to thirteen section ids, all present as headings here.
- Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 38 `sorry` warnings, nothing else. The file is unchanged by the pull request; the diff changes no Lean statement.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 66 roadmaps, 243 edges, 0 problem(s)` (no UPWARD or CYCLE line). Section check: `sections: 0 finding(s) against 992c940595bd`. No change outside the pull request's two roadmap folders.
- Record: against the merge base the folder has 25 insertions and 0 deletions; no layer or item removed, one heading added (7.5), no Lean declaration changed.
- Seeded sample: of the fifteen targets only 7.5 lies in the changed passages; it carries no locator (N01), and its statement was checked against the pinned declarations above. No source locator was added or changed.
- Title and description against the head: the paragraph on this folder (§7.5 at the end of Layer 7, every degree, monotonicity, the consumer entry, Layer 7's use of Tau Ceti's absolute seminorm, SuturedManifoldsAndTautFoliations §7.1 in degree two) agrees with the head; "geometrization of closed manifolds from GeometricTopology §8.6" agrees with the consumer's citations. Nothing to correct.
- Filed text: none found.

Overlap check: read GeometricTopologyPartII, SuturedManifoldsAndTautFoliations, DehnSurgeryIntersectionGraphs (open) and GraphManifolds, SurfacesInFourManifolds (main). One shared object, as before: SuturedManifoldsAndTautFoliations §7.1 (open) defines the relative `ℓ¹` seminorm in degree two; the owner is GeometricTopology §7.5, which that roadmap can cite. The open pull requests that also change this folder merge cleanly with this head in this folder; none adds an id 7.5.

Source independence: changed passages only; 2 passages (the homotopy sentence, the consumer entry) compared with 1 source (thurston-gt3m §6.5), none shared; neither carries a locator; no layer added, removed or reordered, so contents not compared.

Research link: 7.5 is the relative Gromov norm of Thurston's notes §6.5 (1980), after Gromov (1982); its measure form carries Layer 7.3's route to Mostow–Prasad rigidity, and ScalarCurvatureAndHyperbolicVolume §4.1 evaluates it on relative fundamental classes for the Agol–Storm–Thurston inequalities. Rests on the README (Layer 7.3) and thurston-gt3m §6.5.

Scope: mainstream mathematics — §7.5 is Gromov's `ℓ¹` seminorm (Publ. Math. IHÉS 56 (1982), 5–99, venue verified on Numdam) in the relative form of Thurston's notes §6.5 (read), with its absolute case in Löh, Math. Z. 253 (2006) (arXiv version read). The pull request's author is none of their authors.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
