# Review of PresentationsOfMonoidalCategories (pull request #3299 at 228ff74)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 188 changed lines since `699d335`. I checked the new items 1.4 and 4.4, the `PreFSymbols` split in 0.1 and 1.2, the untouched passages they affect, the four new `Suggested.lean` declarations and the description, and recomputed every new statement. The associahedron lemma, both slot reductions, the unit-index cases and the two hexagon lemmas are correct, so there is no finding. There are eight small corrections and two format notes, none blocking. The main ones: 1.4 defines `S(G)` by right multiplication but argues twice with left multiplication; a Layer 0 example now credits the triangle alone with what also needs the pentagon; and the Lean reduction is narrower than the README's. Nothing new is left for a human to decide.

## C01 — Item 1.4 defines `S(G)` by right multiplication, but the first-slot sketch and the unit criterion use left multiplication

Lines 274–276, and `FusionRules.Reach`, close `S(G)` under `d ↦ e` with `N_{dv}^e ≠ 0`, where the generator `v` is on the right. The first-slot sketch (line 281) goes through the face `Pent (v ⊗ a) b c d`. That face closes the set of good first objects under left multiplication by generators. That set is `S(G)` because `N` is associative over a nontrivial ring (0.3), but the *Needs:* line does not list 0.3. The face `Pent (a ⊗ v) b c d` works directly. Take `a ∈ S(G)` and `v ∈ G`: the other five faces of `K₅` on `(a, v, b, c, d)` have first object `a` or `v`.

The same applies to the unit criterion on line 289, `N_{vv̄}^u ≠ 0` with `v̄ ∈ S(G)`. Read with `v̄` as the two-sided dual of the Conventions, the sentence is true. Read with `v̄` as any index, it fails for non-associative rules. Take `ι = {u, x, y}` with `x⊗x = y`, `y⊗x = y`, `x⊗y = u` and `G = {x}`. Then `S(G) = {x, y}` and `N_{xy}^u = 1`, but `u ∉ S(G)`. These rules carry pre-F-symbols only over the zero ring, so nothing downstream breaks. Still, `N_{v̄v}^u ≠ 0` makes the sentence true by the definition alone. I would write `Pent (a ⊗ v) b c d` and `N_{v̄v}^u ≠ 0`, or cite 0.3 in both places.

## C02 — The Layer 0 example "The triangle forces `F^{ubc}_d = F^{abu}_d = 1`" (line 208) now reads as a statement about `PreFSymbols`, for which it fails

This change adds `PreFSymbols`, a structure with the triangle and no pentagon. A counterexample on `ι = ℤ/2` over `ℚ`: set `F^{u11}_u = 2` with inverse `1/2`, and every other entry `1`. This satisfies the inverse laws and the triangle, since every block with middle index `u` is `1`. In an `FSymbols`, the pentagon at `(u, u, 1, 1)` reads `f = f²` and forces `f = 1`. The derivation cited through 1.3, [EGNO] Prop. 2.2.4, p. 24, uses the pentagon axiom (EGNO2015 line 1624). Item 1.4 takes `F^{abu}_d = 1` as a separate hypothesis precisely because the triangle alone does not give it, so the two passages now seem to contradict each other. I would write "The triangle and the pentagon force …".

## C03 — The Lean reduction is a special case of the README's fourth-slot statement

`PreFSymbols.pentagonAt_of_generators` (`Suggested.lean` lines 117–119) assumes `∀ d, N.Reach G d`, so the unit must be reachable too, and it concludes every pentagon. The README's fourth-slot bullet (lines 277–279) concludes `PentagonAt P a b c d e` for each `d ∈ S(G)` and puts no hypothesis on the other indices. Its `FSymbols.ofGenerators` (line 284) needs only `S(G) ∪ {u} = ι`, while the Lean declaration of that name needs `S(G) = ι`. The docstring admits the gap, so nothing is false. But the per-index form is just as statable:

    (h : ∀ a b c e, ∀ v ∈ G, P.PentagonAt a b c v e) {D : ι} (hD : N.Reach G D) :
      ∀ A B C E, P.PentagonAt A B C D E

It says what the README says and gives the present form in one line. Together with the unit computation of 1.4, it also gives the `u ∉ S(G)` case. I would state that form, or say in 1.4 that the Lean constructor covers only `u ∈ S(G)`.

## C04 — `FSymbols.ofGenerators` asks nothing beyond `PreFSymbols.pentagonAt_of_generators`

Its body (lines 122–125) is the structure literal whose `pentagon` field is the theorem, and no headline needs it to be stated. As a target it asks an implementer for nothing, and the README already names it as a constructor. I would keep it only in the README, or mark its docstring as a check that the theorem's conclusion is exactly the `pentagon` field.

## C05 — The hexagon reduction of 4.4 is statable like the pentagon's, but `Suggested.lean` neither states it nor says why it is left out

The module docstring (lines 12–22) says the headlines that need only the data are stated below, and its list of what is not stated covers only statements about `Model P`. The data-level consequence in 4.4 (lines 473–480) is also about the data. Stating it needs only two things, both with real bodies, as `PreFSymbols` and `PentagonAt` have:

- a structure of R-matrices with their inverse laws (`RSymbols P` without the hexagons);
- a predicate for the indexed `hexagon_forward` at fixed outer indices.

I would state the third-slot forward reduction, or name 4.4 in the docstring with the reason it is omitted.

## C06 — "How to read the build" (lines 66–68) no longer lists what `Suggested.lean` states

It says the file states extraction (2.2). After this change the file also states the fourth-slot reduction of 1.4. It already stated R-symbol extraction (4.2, `existsUnique_rSymbols`). I would write "… and states the fourth-slot reduction (1.4) and extraction of F- and R-symbols (2.2, 4.2)".

## C07 — The Yetter–Drinfeld Checks of 1.4 and 4.4 do not say which `G` they use (lines 300–303 and 486–488)

`S(G)` depends on `G`. Over `S₃`, for instance, the invertible sign object generates only itself and the unit, so it does not satisfy `S(G) ∪ {u} = ι`. As written the Checks cannot be reproduced. I would name `G`, as the `FDRep ℂ A₄` Checks do with `G = {3}`.

## C08 — Untouched text: the supplier contracts ("From PivotalSpherical, as targets", line 635) name dual bases `b.homDual`, which PivotalSpherical calls `IsSplitSimpleFamily.exists_homDual`

The name is at line 160 of PivotalSpherical §3.3 on main. A reader searching for `homDual` as written finds nothing. For a separate pull request: use PivotalSpherical's name.

## N01 — The README and Lean names of 1.4 and 4.4 do not match

`PreFSymbols.pentagonAt_of_generators` is declared but the README does not name it. `FSymbols.ofGenerators'` (line 284) and `RSymbols.ofGenerators` (line 480) are in code font but declared nowhere. I would add "Lean: `PreFSymbols.pentagonAt_of_generators`" to the fourth-slot bullet and mark the other two as proposed names.

## N02 — Line 15 of `Suggested.lean` is 124 characters long; the rest of the file stays within 100.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.1: `FSymbols` extends `PreFSymbols` by `pentagon`; `ext` | Old and new field, `ι = ℤ/2` | Old `pentagon` sums equal the body of `PentagonAt` term by term; `Finv` is a two-sided inverse, hence determined by `F` | Equivalent; `ext` holds for both | none |
| 1.2: model's `MonoidalCategoryStruct` for any `PreFSymbols` | Kitaev2006 lines 5815–5860 | (259) tensor, (260) functoriality, (261) associator, naturality p. 100 use no pentagon; `α` invertible from `F·Finv = Finv·F = 1` | Correct | none |
| 1.4: associahedron lemma | `K₅` | 14 vertices, 21 edges, 6 pentagons + 3 squares (14 − 21 + 9 = 2); sphere minus a face is a disc, all edges iso | Correct; whiskered faces give whiskered equations | none |
| 1.4: `Pent` at simples ⇔ `PentagonAt` for all `e` | `ℤ/2`, 1×1 blocks | `PentagonAt A B C D E` is `f(A+B,C,D)f(A,B,C+D) = f(A,B,C)f(A,B+C,D)f(B,C,D)`, the inverted Mathlib `pentagon` | Correct | none |
| 1.4 fourth slot and Lean `pentagonAt_of_generators` | `ℤ/2`, `G = {1}`, any ring | `D = 1` pentagons force `f(0,1,0) = f(0,1,1) = f(1,1,0) = 1`, `f(1,1,1)² = 1`; then all `D = 0` pentagons hold | Consistent | none |
| 1.4 induction through `Pent a b c (d ⊗ v)` | `K₅` on `(a,b,c,d,v)` | Other faces: `Pent abcd ▷ v` (induction), `a ◁ Pent bcdv`, `Pent (ab)cdv`, `a(bc)dv`, `ab(cd)v` (fourth slot `v`) | Correct | none |
| 1.4 first slot through `Pent (v ⊗ a) b c d` | `K₅` on `(v,a,…)` and `(a,v,…)` | `(v⊗a)` closes under left, `(a⊗v)` under right multiplication; equal when `N` associative (0.3) | True | C01 |
| 1.4 `u ∉ S(G)` with `F^{abu}_d = 1` (resp. `F^{ubc}_d = 1`) | `PentagonAt A B C u E`, `PentagonAt u B C D E` | Both sides `F^{ABC}_E[(p,i₁,i₂),(s,m,n)]`; both sides `F^{BCD}_E[(q,i₂,i₃),(r,k,m)]` | Holds identically | none |
| 1.4 criterion `u ∈ S(G)` | `ι = {u,x,y}`, `x²=y`, `yx=y`, `xy=u`, `G={x}` | `S(G) = {x,y}`, `N_{xy}^u = 1`, `u ∉ S(G)`; with two-sided dual `N_{v̄v}^u = 1` gives `u ∈ S(G)` | True under the Conventions' `v̄` | C01 |
| 1.4 Check: slots 1 and 4 together insufficient | `PentagonAt v b c w e`; `FDRep ℂ A₄`, `G = {3}` | Blocks `F^{pcw}, F^{vbr}, F^{vbc}, F^{vtw}, F^{bcw}` all have first or third index in `G`; `F^{x3z}_3` is 1×1, gauge factor `g^{x3}g^{3z}/(g^{3z}g^{x3}) = 1` | Correct; rescaling not a gauge | none |
| 1.4 Check on `A₄` | `3 ⊗ 3` | `= 1 + 1′ + 1″ + 2·3`, so `S({3}) = ι`, `u ∈ S(G)` | Hypothesis met | none |
| 4.4 `HexF` lemma | Mathlib `Braided/Basic.lean:61` | Given `HexF XAB`, `HexF XBC`: sides ⇔ `β_{X,(AB)C} = Ψ₁`, `β_{X,A(BC)} = Ψ₂`; related by `braiding_naturality_right` and coherence | Correct both ways | none |
| 4.4 `HexR` lemma | `Braided/Basic.lean:67` | Mirror: `β_{A⊗B,Z}` in terms of `β_{A,Z}`, `β_{B,Z}` | Correct | none |
| 4.4 forward, generator in slot 3 / slot 2 | `c ∈ c′⊗v`; `b ∈ b′⊗v` | Lemma on `(b,c′,v)`: `HexF a(b⊗c′)v` known gives `HexF ab(c′⊗v)`; on `(b′,v,c)`: `HexF ab′(v⊗c)` known gives `HexF a(b′⊗v)c` | Correct | none |
| 4.4 reverse, generator in slot 1 / slot 2 | `a ∈ a′⊗v`; `b ∈ b′⊗v` | `(a′,v,b;c)`: `HexR a′(v⊗b)c` known gives `HexR (a′⊗v)bc`; `(a,b′,v;c)` gives `HexR a(b′⊗v)c` | Correct | none |
| 4.4 unit instances | forward at `(a,b,u)` and `(a,u,c)` | `R^{ab}_d[i,o]` vs `R^{ab}_d[i,o]·R^{au}_a`; `R^{ac}_d[j,n]` vs `R^{au}_a·R^{ac}_d[j,n]` | Needs `R^{au}_a = 1` (reverse: `R^{ua}_a`) | none |
| Layer 0 example "the triangle forces …" (affected) | `ℤ/2` over `ℚ`, `F^{u11}_u = 2`, inverse `1/2` | Inverse laws and triangle hold; pentagon at `(u,u,1,1)`: `f = f²`, so `f = 1` | False for `PreFSymbols` | C02 |
| Lean generality of the reduction | unit reachable? | `hG : ∀ d, Reach G d` includes `u`; README needs `S(G) ∪ {u} = ι` | Narrower, documented | C03 |
| Lean `FusionRules.Reach` | `ℤ/2`, `G = {1}`; `G = ∅` | `Reach 1` by `gen`, `Reach 0` by `step` (`N_{11}^0 = 1`); `G = ∅`: nothing reachable, `hG` false | Matches README recursion | none |
| Sample 0.1: [Kitaev] §E.1 (177) p. 68, Fig. 17a p. 69 | Kitaev2006 lines 3647–3660, 3696 | F-matrix (177) on p. 68; pentagon figure 17a on p. 69 | Supports | none |
| Sample 1.2: [Kitaev] §E.7.2 (259)–(261) p. 99 | Kitaev2006 lines 5800–5848 | Tensor (259), functoriality (260), associator (261), all on p. 99 | Supports | none |
| Sample 1.3: [EGNO] Prop. 2.2.4 p. 24 | EGNO2015 lines 1589–1630 | Derived unit triangles, printed p. 24; proof uses the pentagon (line 1624) | Supports, with the pentagon | C02 |
| Sample 2.3, 3.2: [EGNO] §4.10 p. 78 | EGNO2015 lines 4199–4227 | Categorifications as solutions modulo gauge (4212–4215), printed p. 78 | Supports (field case) | none |
| Sample 3.1: [Kitaev] §E.6.1 (239)–(242) pp. 90–91 | Kitaev2006 lines 5190–5228 | Gauge change (239) and (242) on p. 90; subsection continues on p. 91 | Supports | none |
| Sample 3.3: [EGNO] Prop. 4.14.3 p. 84 | EGNO2015 line 4496 | `Aut⊗(id_C) ≅ Hom(U_C, k×)`, printed p. 84 | Supports (field case) | none |
| Sample 3.4: [EGNO] Ex. 2.3.8 p. 28, Prop. 2.6.1 p. 33 | EGNO2015 lines 1795, 2086 | `Vec^ω_G` with cocycle (2.18) p. 28; isomorphisms of monoidal functors p. 33 | Supports | none |
| Sample 4.1: [Kitaev] Def. E.29 p. 103 | Kitaev2006 lines 6057–6094 | Natural braiding with both hexagon diagrams, p. 103 | Supports | none |
| Sample 5.3: [EGNO] Prop. 4.8.1 p. 76 | EGNO2015 line 4087 | Semisimple: `*V ≅ V*`, printed p. 76 | Supports (field case) | none |
| Sample 6.3: [EGNO] Def. 4.7.14 p. 75 | EGNO2015 line 4046 | Spherical: `dim V = dim V*`, printed p. 75 | Supports | none |
| Sample 0.2, 2.1, 4.3, 5.1, 5.2 | README | No source locator (0.2, 4.3, 5.1; 5.2 the roadmap's own); 2.1 cites PivotalSpherical §3.3, on main at line 149 | Resolved | none |
| Headlines `existsUnique_fSymbols`, `existsUnique_rSymbols` | elaborated types | `P.F`, `P.Finv` now reached through `extends`; binders and conclusions otherwise unchanged | Stand as before | none |

- Earlier findings: none to re-check. The previous review, of the folder as it merged, had no finding.
- Source locators checked against the text: 13. These are 6 in Kitaev2006 ((177), Fig. 17a, (259)–(261), (239)–(242), §E.7.3, Def. E.29) and 7 in EGNO2015 (Prop. 2.2.4, §4.10, Prop. 4.14.3, Ex. 2.3.8, Prop. 2.6.1, Prop. 4.8.1, Def. 4.7.14).
- Library opened at the pin:
  - Mathlib `Mathlib/CategoryTheory/Monoidal/Category.lean`: `MonoidalCategoryStruct` (:86), `MonoidalCategory` (:161), `pentagon` (:199), `ofTensorHom` (:227).
  - Mathlib `Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`: `BraidedCategory` (:49) and its hexagons (:61, :67).
  - `Monoidal/Free/Coherence.lean` exists. No "associahedron" or "Stasheff" appears anywhere in the pinned Mathlib.
  - The pinned Tau Ceti has no `FSymbols` or `FusionRules`. Tau Ceti `main`, after the pin, has `TauCeti/CategoryTheory/Monoidal/FSymbols/`, as the description says.
- Cross-roadmap citations resolved on main: PivotalSpherical §§3.3 and 8.1 (lines 149, 365). OcneanuRigidity cites `FSymbols` and Layers 0–6, all kept. The change drops no id.
- Automatic checks rerun at this head: every check 0, `OK`. Nothing is changed outside the folder.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Lean:
  - `Suggested.lean` elaborates with exactly three `sorry` warnings (lines 117, 166, 183).
  - `#check @` on `Reach`, `PentagonAt`, `pentagonAt_of_generators` and `ofGenerators` matches the README apart from C03.
  - One-tactic probes on `pentagonAt_of_generators` all fail: `simp [PentagonAt]`, `aesop`, `grind`, and induction followed by `aesop`.
- Pull-request text: I read the title and the five prose paragraphs against the head and the diff. No sentence is contradicted, and no removal, renumbering or supplier change goes unstated. There is no summary block.

Overlap check: read OcneanuRigidity, PivotalSpherical and TemperleyLieb (main) and QuantumGroupsAtRootsOfUnity (open); none states pre-F-symbols, indexed pentagon predicates, generator sets or slot reductions; OcneanuRigidity consumes `FSymbols` and its pentagon, which this roadmap owns and keeps; nothing shared.

Source independence: changed passages only; 7 passages compared with 2 sources, none shared beyond standard terms. The passages are the 0.1 bullets, the 1.2 sentence, the 1.4 opening and the associahedron bullets, the 4.4 hexagon lemmas, and the `PentagonAt` and `PreFSymbols` docstrings; the sources are Kitaev2006 and EGNO2015. Largest share Kitaev2006, 17 of 28 locators. No layer is added, removed or reordered (1.4 and 4.4 are new subsections at the ends of Layers 1 and 4), so the earlier contents comparison stands.

Research link: Layers 1–3 are the skeletal (6j-symbol) presentation of fusion categories and their classification as solutions modulo gauge. These are Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015, §§4.9–4.10, which the Ocneanu rigidity roadmap consumes. Items 1.4 and 4.4 cut down the pentagon and hexagon systems that EGNO §4.10 calls over-determined. Sources: README overview, EGNO2015 lines 4212–4219.

## Not verifiable

- The numerical Checks of 1.4 and 4.4 on `FDRep ℂ A₄` and on Yetter–Drinfeld modules over `S₃` have no artifact. I checked them only for consistency with the reduction theorems.
- The description's statement about the F-symbols of `C(F₄, 4)` and of the extended Haagerup categories has no source to check against.
- JoyalStreet1993, Kelly1964 and Bonderson2007 are settled as uncertified, and the changed text cites none of them.

Automatic checks set aside as false positives: the signature scan says `existsUnique_fSymbols` and `existsUnique_rSymbols` lost seven instance binders, but the binders are present, unnamed, in the elaborated types. The citation scan flags `FSymbols.toPreFSymbols` as found nowhere, but it is the projection Lean generates from `extends`.

## Source issues

- none

## For the human reviewers

- **Licence.** EGNO2015's cached text says it is the authors' final version, made available with the publisher's permission and subject to redistribution restrictions (EGNO2015 line 1583). The change uses only statements and locators from it.
