# Review of PresentationsOfMonoidalCategories (pull request #3299 at f645425)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 268 changed lines since `699d335`. I checked that this head repairs each remark of the previous review, then recomputed every statement the change adds or alters: the `PreFSymbols` and `PreRSymbols` splits of 0.1, the per-index fourth-slot and first-slot pentagon reductions of 1.4, the two hexagon lemmas and the four slot reductions of 4.4, the new Layer 0 counterexample, and the three sorried reduction theorems of `Suggested.lean`. All are correct, so there is no finding. There is one small correction, in untouched text, and one format note; neither blocks. Nothing new is left for a human to decide.

## C01 — Untouched text: the supplier contracts ("From PivotalSpherical, as targets", `README.md` line 649) name dual bases `b.homDual`, which PivotalSpherical calls `IsSplitSimpleFamily.exists_homDual`

A reader who searches for `homDual` as written finds nothing; the name PivotalSpherical §3.3 uses on main is at its line 160. This is outside the change and is for a separate pull request: use PivotalSpherical's name.

## N01 — In 4.4 the letter `d` stands for two things three lines apart

"through `HexF a b (d ⊗ v)`" and "through `HexR (d ⊗ v) b c`" (lines 486 and 489) use `d` for an element of `S(G)`, and it is not introduced there; line 491 then says "the indices `d` and `g` of the Conventions are always arbitrary", where `d` is the total index of the hexagon. Another letter for the element of `S(G)` (say `c′`, with `c` occurring in `c′ ⊗ v`) would remove the clash.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1: `FSymbols` extends `PreFSymbols` by `pentagon`; `RSymbols` extends `PreRSymbols` by the hexagons | Fields at the merge base against bodies of `PentagonAt`, `HexagonForwardAt`, `HexagonReverseAt` | Sums identical term by term, `R` replaced by `X.R`; quantifiers `A B C D E` (resp. `a b c`) moved outside | Same structures as on main | none |
| Layer 0 example: triangle alone does not force `F^{ubc}_d = 1` | `ι = ℤ/2`, `ℚ`, `f(0,1,1) = 2`, others `1` | Triangle touches only `f(a,0,c)`; pentagon at `(0,0,1,1)`: `f(0,1,1)·f(0,0,0) = f(0,0,1)·f(0,1,1)²`, i.e. `2 = 4` | Correct (`f = f²`) | none |
| 1.4 fourth slot; Lean `pentagonAt_of_generators` (per-index) | `K₅` on `(A,B,C,d,v)`, `e` in `d ⊗ v` | Other five faces: `Pent ABCd ▷ v` (induction), `A ◁ Pent BCdv`, `Pent (AB)Cdv`, `Pent A(BC)dv`, `Pent AB(Cd)v` (fourth object `v`) | Correct; no hypothesis on the unit needed | none |
| 1.4 fourth slot on `ℤ/2`, `G = {1}` | scalars `f(a,b,c)`, any ring | `D = 1` pentagons give `f(0,1,0) = f(0,1,1) = f(1,1,0) = 1`, `f(1,1,1)² = 1`; then every `D = 0` pentagon holds | Consistent | none |
| 1.4 first slot through `Pent (a ⊗ v) b c d` | `K₅` on `(a,v,b,c,d)` | Other faces `Pent avbc ▷ d`, `a ◁ Pent vbcd`, `Pent a(vb)cd`, `Pent av(bc)d`, `Pent avb(cd)`: first object `a`, `v`, `a`, `a`, `a` | Correct, by right multiplication as `S(G)` is defined | none |
| 1.4 criterion `u ∈ S(G)` | `Reach.step` with `d = v̄`, `v`, `e = u` | Needs `v̄ ∈ S(G)`, `v ∈ G`, `N_{v̄v}^u ≠ 0`: exactly the stated hypothesis; self-dual `v`: `v̄ = v ∈ G` | True by the definition | none |
| 1.4 Check: slots 1 and 4 together insufficient | `PentagonAt v b c w e`; `A₄`, `x, z, z′` one-dimensional | Blocks used: `F^{pcw}`, `F^{vbr}`, `F^{vbc}`, `F^{vtw}`, `F^{bcw}`. Pentagon `(x,3,z,z′)`: `F^{x3(zz′)} = F^{x3z}F^{x3z′}`; scaling one by `λ` forces `λ = 1` | Correct | none |
| 1.4, 4.4 Checks: `G` generates | `A₄`: `3⊗3`; `D(S₃)`, `G = {D}` or `{E}` (dimension 3) | `3⊗3 = 1+1′+1″+2·3`. `D⊗D = A+C+F+G+H`, `C⊗D = D+E`, `E⊗D ∋ B`: all eight simples; same from `E` | `S(G) = ι`, "either one generates" true | none |
| 4.4 `HexF` lemma | Mathlib `hexagon_forward X Y Z` | Given `HexF XAB`, `HexF XBC`: both sides say `β_{X,ABC}` is the threefold composite; related by naturality of `β` along `α_{A,B,C}` and coherence | Correct both ways | none |
| 4.4 forward, third slot; Lean `hexagonForwardAt_of_generators` | lemma on `(a; b, d, v)`, `e` in `d ⊗ v` | Inputs: `HexF a b d` (induction), `HexF a d v` and `HexF a (b⊗d) v` (hypothesis); output `HexF a b (d⊗v)` | Correct | none |
| 4.4 forward, second slot | lemma on `(a; b′, v, c)` | Inputs `HexF a b′ v` (induction, all third indices), `HexF a v c` (hypothesis), `HexF a b′ (v⊗c)` (induction); output `HexF a (b′⊗v) c` | Correct | none |
| 4.4 reverse, first slot; Lean `hexagonReverseAt_of_generators` | lemma on `(d, v, b; c)` | Inputs `HexR d v c`, `HexR d (v⊗b) c` (induction), `HexR v b c` (hypothesis); output `HexR (d⊗v) b c` | Correct | none |
| 4.4 reverse, second slot | lemma on `(a, b′, v; c)` | Inputs `HexR a b′ c` (induction), `HexR b′ v c`, `HexR (a⊗b′) v c` (hypothesis); output `HexR a (b′⊗v) c` | Correct | none |
| 4.4 on `ℤ/2`, `F = 1`, `G = {1}` | forward: `R(a,b+c) = R(a,b)R(a,c)` | Hypothesis at `c = 1`: `b = 0` gives `R(a,0) = 1`, `b = 1` gives `R(a,1)² = R(a,0)`; conclusion at `c = 0`: `R(a,b) = R(a,b)R(a,0)` | Holds | none |
| Indexed hexagons against Mathlib | `Braided/Basic.lean` `hexagon_forward`, `hexagon_reverse` | Forward at `(a,b,c)`: `R^{af}_d`, `f` in `b⊗c`, so `a` passes `b ⊗ c`; reverse: `R^{ec}_d`, `e` in `a⊗b`, so `a ⊗ b` passes `c` | Slots as 4.4 says | none |
| Sample 0.1: [Kitaev] (177) p. 68, Fig. 17a p. 69, (207) and Fig. 20 pp. 80–81 | Kitaev2006 lines 3660, 3696, 4551, 4602 | Printed pages 68, 69, 80, 81 | Supports | none |
| Sample 2.3: [EGNO] §4.10 p. 78; [Kitaev] §E.7.3 p. 100 | EGNO2015 line 4199; Kitaev2006 line 5871 | Printed 78; page 100 | Supports | none |
| Sample 3.1, 3.3: [Kitaev] (239)–(242) p. 90; [EGNO] Prop. 4.14.3 p. 84 | Kitaev2006 lines 5210, 5228; EGNO2015 line 4496 | Page 90; printed 84 | Supports | none |
| Sample 3.4: [EGNO] Ex. 2.3.8 p. 28, Prop. 2.6.1 p. 33 | EGNO2015 lines 1795, 2086 | Printed 28 and 33 | Supports | none |
| Sample 4.1: [Kitaev] Def. E.29 p. 103 | Kitaev2006 line 6058 | Page 103, braiding with naturality | Supports | none |
| Sample 5.3, 6.2, 6.3: [EGNO] Prop. 4.8.1 p. 76, Def. 4.7.1 pp. 73–74, Def. 4.7.14 p. 75 | EGNO2015 lines 4087, 3982–3990, 4046 | Printed 76; left trace p. 73 and right trace p. 74; 75 | Supports | none |
| Sample 0.2, 2.1, 2.4, 4.2, 4.4, 5.1 | README | No source locator: 4.4 is the roadmap's own; 2.1 cites PivotalSpherical §3.3 (main, line 149) | Resolved | none |
| Headlines `existsUnique_fSymbols`, `existsUnique_rSymbols` | elaborated types | Unchanged apart from `P.F` and `Q.R` reached through `extends` | Stand as on main | none |

- Previous review (no finding; eight corrections, two notes), each against this head. Repaired: the first-slot face is now `Pent (a ⊗ v) b c d` and the unit criterion `N_{v̄v}^u ≠ 0` (lines 288, 299); "The triangle and the pentagon force …" with the counterexample (lines 212–215); the Lean reduction is per-index (`Suggested.lean` lines 116–118); the docstring of `FSymbols.ofGenerators` marks it as packaging; the hexagon reductions are stated (lines 168–175); "How to read the build" lists 1.4, 4.4, 2.2, 4.2; the Checks name `G`; names matched or marked proposed; line 15 within 100 characters. Not repaired, untouched text: `b.homDual` (C01).
- Source locators checked against the text: 14 (7 in Kitaev2006, 7 in EGNO2015).
- Library opened at the pin: Mathlib `CategoryTheory/Monoidal/Braided/Basic.lean` (`hexagon_forward`, `hexagon_reverse`), `CategoryTheory/Monoidal/Category.lean` (`pentagon`, `ofTensorHom`); no "associahedron" or "Stasheff" in the pinned Mathlib; no `FSymbols` or `FusionRules` in the pinned Tau Ceti.
- Cross-roadmap citations resolved on main: PivotalSpherical §§3.3 and 8.1 (lines 149, 365). OcneanuRigidity cites `FSymbols`, `RSymbols` and Layers 0–6, all kept. The change removes no layer, item or id.
- Automatic checks: one hit, set aside below. Nothing is changed outside the folder.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` elaborates with five `sorry` warnings only (lines 116, 168, 173, 200, 217). The elaborated types of the three reductions and of `FSymbols.ofGenerators` match the README (the constructor in the case `S(G) = ι`, as the README says). One-tactic probes on the three reductions all fail: `simp` with the predicates unfolded, induction on `Reach` followed by `aesop`, and `grind`.
- Pull-request text: title and prose read against the head and the diff. Every sentence agrees with the head, including the list of what `Suggested.lean` states; no removal, renumbering or supplier change goes unstated. There is no summary block.

Overlap check: read OcneanuRigidity, PivotalSpherical and TemperleyLieb (main) and QuantumGroupsAtRootsOfUnity (open); none states pre-F-symbols, indexed pentagon or hexagon predicates, generating sets or slot reductions; OcneanuRigidity consumes `FSymbols` and `RSymbols`, which this roadmap owns and keeps; nothing shared. The other open pull request on this folder merges cleanly with this head and the description gives the order.

Source independence: changed passages only; 6 passages compared with 2 sources (the 0.1 bullets, the Layer 0 example, the 1.2 sentence, the 1.4 opening, the 4.4 hexagon lemmas and the `PreRSymbols` docstrings, against Kitaev2006 lines 3655–3660, 4548–4551, 6058–6062 and EGNO2015 lines 1589–1592), none shared beyond standard terms; largest share Kitaev2006, 16 of 26 locators; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 are the skeletal (F-symbol) presentation of fusion categories and their classification as solutions modulo gauge, as in Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015, §4.10; the Ocneanu rigidity roadmap consumes them. Items 1.4 and 4.4 shrink the pentagon and hexagon systems to be verified. Rests on the README overview and EGNO2015 line 4199.

## Not verifiable

- The numerical Checks of 1.4 and 4.4 (every corruption tried is detected) have no artifact; I checked only that the named `G` generate and that the Checks agree with the reduction theorems.
- The description's statements about the F-symbols of `C(F₄, 4)` and the extended Haagerup categories, and about what Tau Ceti's main branch implements after the pin, have no source here to check against.
- JoyalStreet1993, Kelly1964 and Bonderson2007 are settled as uncertified; the changed text cites none of them.

Automatic checks set aside as false positives: the first-slot reduction's name in 1.4 is in code font without a declaration, but the same sentence marks it "Lean (proposed name)", so no reader takes it for a declaration; the signature scan reports seven instance binders lost from the two extraction theorems, but they are present, unnamed, in the elaborated types; the citation scan reports `FSymbols.toPreFSymbols` as found nowhere, but it is the projection Lean generates from `extends`.

## Source issues

- none

## For the human reviewers

- **Licence.** EGNO2015's cached text is the authors' final version, made available with the publisher's permission and subject to redistribution restrictions (EGNO2015 line 3985). The change uses only statements and locators from it.
