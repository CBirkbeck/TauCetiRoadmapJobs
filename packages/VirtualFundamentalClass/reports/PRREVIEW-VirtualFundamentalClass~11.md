# Review of VirtualFundamentalClass (pull request #10408 at 2f36feb)
**Verdict:** accepted

**Summary.** Accepted: the added comparison between the vertex square and the action-groupoid square is correct under the stated cone and fppf-epimorphism hypotheses. There are no findings, one small correction about the library attribution, and no format notes. The implementation claimed in the linked Tau Ceti pull request remains unverified; no scope or licence question needs a human decision.

## C01 — The library attribution does not identify a criterion available at the pin

A reader cannot locate the asserted implementation from “Tau Ceti states the criterion” in `TauCetiRoadmap/VirtualFundamentalClass/README.md`, §4.1, line 662. At pin `9843f4f`, `TauCeti/AlgebraicGeometry/Cone/Action.lean`, lines 34–43, supplies invariant-subcone actions and the vertex orbit map; `TauCeti/CategoryTheory/Sites/Descent/Action/Quotient/Map.lean`, lines 44–69, constructs quotient maps but states no equivalence criterion. The related `Quotient/Cartesian.lean`, lines 14–26, identifies the self-fibre-product of a quotient projection, a different statement. The linked implementation could not be read.

The mathematical comparison can stand independently: replace that attribution with “Equivalently, the criterion can use the square of …”, retaining the rest of the comparison. Alternatively, identify the implementing declaration when it is available at the pin. This affects the attribution, not the criterion's truth.

## Previous findings

- The previous report had no findings. Its question about which square is meant is answered by §4.1, lines 662–664; the separate implementation-status question remains unverified, as recorded in C01.

## Verified sound

Write `a:E→F` and `v:C→D`, and use source-first arrows `(e,c)↦(c,e·c)`. All products are over the base.

| Statement | Instances tried | Left value | Right/comparison value | Result; change |
|---|---|---|---|---|
| §4.1 restriction to the vertex | Arbitrary equivariant cone map; first coordinate `c=0` | Top arrow becomes `e↦e·0`; bottom becomes `f↦f·0` | Pullback is `{(f,c′): f·0=v(c′)} = F ×_D C` | Exactly the original vertex square |
| §4.1 equivalence of square conditions | `E=𝔸¹`, `F=0`, `C=𝔸²`, `D=𝔸¹`, `v(x,y)=y`, translation in `x` | Vertex fibre is `𝔸¹=E`; full relation is `C ×_D C ≅ 𝔸³` | `E × C→C ×_D C`: `(e,x,y)↦((x,y),(x+e,y))`; inverse has `e=x′−x` | Both squares cartesian; action map smooth surjective |
| §4.1 converse for general cones | Vertex square cartesian; `F × C→D` fppf-sheaf epimorphism | Cone quotient `Q=(F × C)/E` has vertex fibre `E/E=X`; its positive-degree fibre algebra is zero | Degree-one generation makes `Q→D` a closed immersion; sheaf epimorphism makes its defining ideal zero | `Q=D`; quotient map fully faithful, hence full square cartesian |
| §4.1 zero-rank boundary | `E=F=0`, `C=D`, identity map | Vertex pullback `X`; full pullback `C` | `E=X`; `E × C=C` | Both comparisons are identities |
| §4.1 library attribution | Tau Ceti pin `9843f4f`; cone and action-quotient modules | Two cone modules; quotient-map construction in `Quotient/Map.lean` | No declaration there states the attributed equivalence criterion | C01; mathematical comparison unaffected |

Rows for untouched statements stand as in the previous review, of `6ce1b3b`.

For the general-cone row, the vertex square embeds `E` as a closed linear subcone of `F × C`. Locally split its inclusion into the abelian hull; translation invariance then presents `F × C` as `E × Q` with `Q` a cone. The vertex fibre of `Q→D` is the zero cone, so the map on degree-one algebras is surjective. This proves the closed-immersion step without assuming that a surjective morphism of schemes is an fppf cover.

- Sources: four locators reread for the changed §4.1 passage and its comparison: BehrendFantechi1997, E-cones p. 9, Proposition 1.4 p. 10, quotient p. 12, Proposition 1.7 p. 13; §4.1 is the only affected seeded target.
- Pinned library: opened `Cone/Basic.lean` (lines 160–218), `Cone/Action.lean` (lines 34–43, 178–186), `Descent/Action/Quotient/Map.lean` (lines 44–69), `Cartesian.lean` (lines 48–54), and `AlgebraicGeometry/Stack/ActionQuotient.lean` (lines 14–29), all under `TauCeti/` with their full namespaces as discussed above.
- Dependencies: §4.1 still needs only §§0.1 and 1.4; neither citation changed. No changed section cites another roadmap, so no supplier-citation table is required; the comparison changes no use in §§4.2–4.5.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; none set aside. Fresh dependency output: `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)`.
- Fresh section output: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. Fresh `lake env lean` elaboration of `TauCetiRoadmap/VirtualFundamentalClass/Suggested.lean` exited successfully without diagnostics; zero declarations, hence no signature or one-tactic probes.
- Record and scope of change: no section, target, source, supplier or Lean declaration added or removed; no outside change except the own fingerprint record. Its one transition, §4.1, is read as `strengthened`, correctly reflecting the changed hypothesis against main; `core = true` is present.
- Pull-request text: title and description describe the §4.1 revision and its two square formulations; no material change is omitted. The linked implementation remains unverified.
- Filed text: none found.

Overlap check: read the scopes of VirtualFundamentalClassPartII, EquivariantIntersectionTheory and SchemeAndStackFoundations; shared quotient-stack foundations belong to SchemeAndStackFoundations, the cone criterion to VirtualFundamentalClass. The object search found no new competing owner of the comparison; the unchanged overlap with pull request #6810 remains cleanly mergeable.

Source independence: changed passages only; one passage compared with one source, BehrendFantechi1997, and the pinned action-quotient modules; no copied expression or reused material found. BehrendFantechi1997 retains the largest locator share, unchanged from the previous review. No layer was added, removed or reordered, so the contents comparison was not repeated.

Research link: the end goals are the main results of Behrend–Fantechi (1997), built on Vistoli's (1989) rational Chow theory of Deligne–Mumford stacks and Kresch's (1999) cycle groups; they are the input of algebraic Gromov–Witten theory. Rests on the README's Summary and references and on BehrendFantechi1997.

Scope: mainstream mathematics — Behrend–Fantechi, Invent. Math. 128 (1997); Vistoli, Invent. Math. 97 (1989); Kresch, Invent. Math. 138 (1999); venues as the README's DOIs and the pinned library's references give them, publisher pages not opened. The change adds no target and no source: a correction.

## Not verifiable

- The implementation attributed to Tau Ceti pull request 23277: its linked page could not be opened; the pinned modules do not contain the stated criterion.

## Source issues

- **Error** in BehrendFantechi1997 at Proposition 1.7, p. 13: the source says a cartesian vertex square and surjective action map suffice for a quotient equivalence; it should require fppf-sheaf epimorphy, since the zero-bundle map `Spec k[t] → Spec k[t,u]/(u²,tu)` is surjective and not an isomorphism; affects a stated result.

## For the human reviewers

- none
