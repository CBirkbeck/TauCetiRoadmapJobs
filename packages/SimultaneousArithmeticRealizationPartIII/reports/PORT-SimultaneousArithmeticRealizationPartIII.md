# PORT-SimultaneousArithmeticRealizationPartIII

Port of the accepted package `packages/SimultaneousArithmeticRealizationPartIII` (accepted review REV-PKG-SimultaneousArithmeticRealizationPartIII~2, followed by red-team rounds ~1 and ~2 and their repairs) into `TauCetiRoadmap/SimultaneousArithmeticRealizationPartIII/{README.md,Suggested.lean,metadata.toml}`.

- **Branch:** `roadmap/simultaneous-arithmetic-realization-part-iii`, from main at b74ab0a.
- **Head commit:** `dd7e1ca3eae4cfdc377828bae485893cf8514ebe` "SimultaneousArithmeticRealizationPartIII: roadmap (README, Suggested.lean, metadata)". The diff against origin/main is three new files in the folder (803 insertions); nothing outside the folder changed.
- **Build:** `lake build TauCetiRoadmap.SimultaneousArithmeticRealizationPartIII.Suggested` printed
  `✔ [1665/1666] Built TauCetiRoadmap.SimultaneousArithmeticRealizationPartIII.Suggested (2.8s)` on the first run and `Build completed successfully (1666 jobs).` after the commit, with **0 warnings**. The file declares nothing, so it has no `sorry`.
- **Gate (after the commit):**
  `gate SimultaneousArithmeticRealizationPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  with the note `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ActivationOfProjectedProductsPartII (#8982 at 29bf8e5); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)`.
  The run before the commit failed on `dirty` (the folder was untracked) and on `no-imports` while I had tried the file without its import line (below).
- **Fingerprint check:** `check_fingerprint_changes.py --base origin/main` printed `0 sections of 0 roadmaps change fingerprint against origin/main: 0 editorial, 0 strengthened, 0 unclassified; 0 problems with the record files.` The roadmap is new, so it needs no `goals/fingerprint-changes` file.

## Draft pull request body

This roadmap is the third of five parts of SimultaneousArithmeticRealization. That family's realization theorem says that, under the world rules and the prism statement, every script whose theater has a house has a booking. It is stated in the planned SimultaneousArithmeticRealizationPartV and reached through SimultaneousArithmeticRealizationPartIV and this part. It is one step of the source collection's formal assemblies of three results:
- every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

This part supplies three steps of that proof. It builds:
- a calculus of reels: scripts and plays, extensions, attaching, rebasing, promotion and upgrades;
- grafted clocks, multi-scale attachments, screens, echoes and mirrors of charts, and an explicit cash-out script;
- integer letters read through the Witt projections of the worlds of a desk: haze, walls and broadening, lit and washed letters and costumes, tags on subcells, tags through a projected product, shades, and short integer representatives with peeling and dressing;
- pallets, sources, flights and pools for the items of a theater.

From these it proves:
- **Realization of a live signal.** If f is live at a foot X of a trace τ, then for all large sound charts some station on the range of f realizes f at X. Its rate is the entropy H_τ(X, f), its cold tariffs are bounded by the test values of τ, also beside spectators, and its height plus the weighted savings of τ is at most the sum of the heights of the roots. Its cold prices are at most those of the chart's rig.
- **The dye theorem.** Take a studio on the axes of a dial, over a field Galois over ℚ, whose kit has an estate. Let x be a clear letter on K and y a flake on L, both live at a foot, with K and L grazing a rectangle J at ε. Then the projected product proj_J(x·y mod m) is shaded: the trim grows by 2ε, the side grows by e^(N/2), and the fee is ε^100000·D/Z.
- **The initial stock.** In a theater with a house, every item has a starter pile on Pair(r). Its height and rate lie within 1/(4N) of the item's, and its integer lifts carry costumes.

None of the three headlines can be stated at the pins: reels, traces, studios, worlds and theaters belong to other roadmaps, not to Mathlib or Tau Ceti. So `Suggested.lean` declares nothing, and its docstring names what each headline lacks.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets (§§1.1, 1.3, 1.4, 1.5, 1.6, 1.9, 2.1, 2.3, 2.4)
- PressureLawsAndTaggedPacketsPartII (§§1.1, 1.2, 1.3)
- PressureLawsAndTaggedPacketsPartIII (§§3.7, 3.8, 4.9)
- PressureLawsAndTaggedPacketsPartIV (§§1.1, 2.2, 2.3, 5.10, 5.11)
- ActivationOfProjectedProductsPartII (§§1.1–1.4, 2.6, 2.8, 2.9, 3.10–3.12, 4.14–4.16). It is a draft. It appeared in the index of open roadmap pull requests during this port (index of 2026-12-25T14:48:00Z) and was not in the sibling list the brief gave.
- SimultaneousArithmeticRealizationPartII (§§2.3, 2.5, 3.7)

On main: ConvexAnalysisAndDuality (§1.4) and TateShafarevichFiniteness (named only as an end goal).

Two more suppliers have no text on main or in any open roadmap pull request: ActivationOfProjectedProducts and SimultaneousArithmeticRealization. Their sections are cited at the claims and in the Dependencies paragraphs, not on the Needs lines (Conventions, "Needs lines and Dependencies"). ActivationOfProjectedProducts is in the merge order (line 550). SimultaneousArithmeticRealization is not in the merge order at all. See Unresolved.

No section cites a revision's numbering, so nothing is listed under "only an open revision defines".

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:
- it has the module docstring "Simultaneous arithmetic realization, part III: target signatures";
- the docstring says that the README is the roadmap and names the three headline theorems, each with the carriers it lacks;
- it has the namespace `TauCetiRoadmap.SimultaneousArithmeticRealizationPartIII`, no declaration and no `set_option`.

It is ported unchanged. I tried removing its one import, `Mathlib.Basic.Real.Basic`, since the file uses nothing from it, but the gate refuses a file with no import line (`no-imports`). So I restored it. The module exists at the pin (`Mathlib/Basic/Real/Basic.lean`).

There is no declaration, so the `#check @name` comparison had nothing to run on.

## Supplier replacements and duplication removals

None in this port.

**Library declarations.** Every library declaration the README names exists at the pins:
- Mathlib: `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point` in `Analysis/LocallyConvex/Separation.lean`;
- Mathlib: `IsClosed.add_left_of_isCompact`, the `to_additive` form of `IsClosed.mul_left_of_isCompact` in `Topology/Algebra/Group/Pointwise.lean`;
- Mathlib: `ZMod.valMinAbs` and `ZMod.valMinAbs_spec` in `Data/ZMod/ValMinAbs.lean`;
- Mathlib: `Real.add_one_le_exp` in `Analysis/Complex/Exponential.lean` and `Real.log_le_sub_one_of_pos` in `Analysis/SpecialFunctions/Log/Basic.lean`;
- Mathlib: `Nat.ceil`, `Nat.floor`, `ZMod.val` and the filter names;
- Tau Ceti: `Matrix.exists_nonneg_mulVec_eq_iff` in `Geometry/Convex/Cone/Farkas.lean`.

**Duplication sweep.** I swept main and the open roadmap pull requests by object, with `roadmaps grep` on these terms: scripted over, multi-scale attachment, graft, hazy on, dye, costume, pallet, initial supply, credit floor, echoes, promotion, upgrade, subcell, graze, shim, spillage, peel, tilt, realizes, cash-out, mirror, minting, washed, flake, stroke, shaded, inked, crisp on, live signal, tags on subcells, starts, cheap source and echo. The only hits on this roadmap's objects are these:
- **SimultaneousArithmeticRealizationPartII §2.4(c)** states the flight case of the cold bound of 0.18(c). The Scope already records this, and I confirmed it at 31ebd7a.
- **SimultaneousArithmeticRealizationPartIV** uses costumes, the realization of a live signal, starters and the initial supply as this roadmap's (1.4(a), (b), (d); 2.7(c); 2.12(a); 3.13(a), (b); 3.16(b)). This matches the Downstream consumers.
- **SimultaneousFeasibilityOfPricesPartII §2.6** "Minting one layer" mints stamps for tasks of a wallet bank, which is a different object.
- **ActivationOfProjectedProductsPartII** at #8982:
  - its §3.10(c) sandwich separates by a face at level 1, which is not the separation of compact slices in 2.8(b) (the Scope says so);
  - its §1.3(c) is the special case of 2.6(a) where 𝒩 is the faces of K (the Check of 2.6 says so);
  - its §1.2(c) transports types along isomorphisms, products and renamings but not along cold descent, which is 2.12(a) here;
  - its Scope says explicitly that the library's Haze, Shade, Dye, Paint and Spill files and the manuscript's §§8.3.4–8.3.5 are not treated there.
- Every other hit is an unrelated use of the word (perfectoid tilts, peeling in other subjects, Galois representations that realize, snowflakes, and the file DT/Graft.lean in a route of PressureLawsAndTaggedPacketsPartIV).

**Ownership.**
- Layer 0 (0.18, 0.19) belongs with PressureLawsAndTaggedPacketsPartIV Layer 2.
- 2.20 belongs with PressureLawsAndTaggedPacketsPartIII Layer 4.

Both suppliers are still pull requests, so these statements stand here in sections of their own, each saying where it belongs (`additions.json` names this roadmap as their supplier). This roadmap owns the rest, and no other roadmap I could read states it. I checked ownership against open work with the tools, which cover all 504 open roadmap pull requests at the index above, and against the sibling checkouts.

## README changes made in the port

1. **3.17, item 2:** "(pp. 196–197)" → "(p. 196)". This is the accepted review's N01: the paragraph "Realization" ends on p. 196. Its other two non-blocking remarks were already applied in the package. C01 put the SimultaneousArithmeticRealizationPartII sections on the Needs lines. C02 changed "#I·k ≤ M" to "#I·k ≤ Θ".
2. **The guide to the layers** ("Below, Layer 0 develops …") now stands under `## How to read the build`, directly after the overview, moved whole. The overview proper falls from about 800 to 691 words.
3. **ActivationOfProjectedProductsPartII onto the Needs lines.** The accepted review (C01) said those entries move "at the port once those roadmaps have a text". ActivationOfProjectedProductsPartII now has one at #8982, so:
   - its sections are added to the Needs lines of 1.4, 2.6, 2.7, 2.9, 2.10, 2.11, 2.12, 3.14, 3.15 and 3.16, exactly as each layer's Dependencies paragraph already listed them;
   - the Conventions bullet "Needs lines and Dependencies" now keeps only ActivationOfProjectedProducts and SimultaneousArithmeticRealization off the Needs lines.

   I read each cited section at 29bf8e5 against the use made of it (table below).
4. **Contract under ActivationOfProjectedProductsPartII, §2.6.** "(…; fresh sector stations and pads for all costs)" → "(studios, E.lex, galleries and typed signals, among them the functions of a typed map read through a seat; the pads of a kind, whose slope is at least mass(K)·log m for a split of K)". At the head, fresh sector stations for all costs are its §1.18, which this roadmap does not use, and §2.6 has the seat clause (b) and the pads with the mass bound (c).

The supplier citations that change 3 added, checked at #8982 (29bf8e5):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | 1.2(c): types along products of contexts and rigs; the rig of a product of contexts is isomorphic to the product of the rigs in its route (T2) |
| 1.4 | ActivationOfProjectedProductsPartII §2.6 | yes | yes | 2.6(a): gallery(c) is the rig station of c's context |
| 2.6 | ActivationOfProjectedProductsPartII §1.1 | yes | yes | 1.1(b): solo ≥ 0, solo(f, s·p) = s·solo(f, p) for s ≥ 0, and the push inequality at u = 0 gives subadditivity |
| 2.6 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | Type_x(K, f): solo price 0 at every face ≤ 0 on K |
| 2.7 | ActivationOfProjectedProductsPartII §2.6 | yes | yes | studios, galleries, Typed (clear letters, flakes) |
| 2.7 | ActivationOfProjectedProductsPartII §3.12 | yes | yes | proj_J in the stroke |
| 2.9 | ActivationOfProjectedProductsPartII §2.6 | yes | yes | typed signals |
| 2.9 | ActivationOfProjectedProductsPartII §2.8 | yes | yes | realms, held, ≡ |
| 2.9 | ActivationOfProjectedProductsPartII §3.12 | yes | yes | colorful signals; (d) additivity of proj_K up to ≡, proj of held signals held |
| 2.10 | ActivationOfProjectedProductsPartII §1.1 | yes | yes | taps and solo prices in the tilt |
| 2.10 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | Type_d |
| 2.10 | ActivationOfProjectedProductsPartII §1.3 | yes | yes | rise_K |
| 2.10 | ActivationOfProjectedProductsPartII §1.4 | yes | yes | 1.4(a) rise ≤ 2‖f̂‖ gives rise_K(p) ≤ 2(η + 1) ≤ 4η; 1.4(b) with f = t·q ≤ 0 on K′ gives rise_K′(p) ≤ 2/η |
| 2.10 | ActivationOfProjectedProductsPartII §2.6 | yes | yes | 2.6(c): mass(K)·log m ≤ e(pad) |
| 2.10 | ActivationOfProjectedProductsPartII §3.10 | yes | yes | 3.10(b): the hull of sectors |
| 2.10 | ActivationOfProjectedProductsPartII §3.11 | yes | yes | 3.11(a) the trichotomy; 3.11(b) the split pad, L(x) typed on L, R(x) on R, the declaration of the first name in all large sound charts |
| 2.10 | ActivationOfProjectedProductsPartII §3.12 | yes | yes | colorful, proj |
| 2.11 | ActivationOfProjectedProductsPartII §2.6 | yes | yes | studios |
| 2.11 | ActivationOfProjectedProductsPartII §3.11 | yes | yes | splits along the peel |
| 2.11 | ActivationOfProjectedProductsPartII §3.12 | yes | yes | 3.12(d): proj_J transparent on signals typed on a sector whose interior misses J's |
| 2.12 | ActivationOfProjectedProductsPartII §1.1 | yes | yes | solo prices are cold prices of records |
| 2.12 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | types |
| 2.12 | ActivationOfProjectedProductsPartII §2.6 | yes | yes | 2.6(b): a function of type K on a station read through a seat is typed |
| 2.12 | ActivationOfProjectedProductsPartII §2.9 | yes | yes | soundness of free deductions |
| 2.12 | ActivationOfProjectedProductsPartII §4.16 | yes | yes | 4.16(c): multiplier pads, seated coordinates typed |
| 3.14 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | types on the desk's station |
| 3.15 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | 1.2(c): a coordinate of a finite product |
| 3.15 | ActivationOfProjectedProductsPartII §2.6 | yes | yes | 2.6(b) along the tray |
| 3.15 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | activation problems and certificates |
| 3.15 | ActivationOfProjectedProductsPartII §4.15 | yes | yes | (a) xCap and output, (b) Ready with 0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1, k > 0, (c) the activation inequality |
| 3.15 | ActivationOfProjectedProductsPartII §4.16 | yes | yes | (c) multiplier pads open, so of height 0, and input-typed; (e) the output live where f and g are |
| 3.16 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | 1.2(c): tones from types on a product |

The other citations of ActivationOfProjectedProductsPartII in the Conventions, the Scope and the contract also resolve, each to the subject named:
- §1.3(c), the "if" half that the Check of 2.6 names;
- §3.10 (the sandwich in the Scope);
- §§4.14–4.16 (Ready, xCap, open stations, input-typed).

Both the Summary and the head of ActivationOfProjectedProductsPartII state the same end goal and say that ActivationOfProjectedProductsPartV proves the activation inequality for bank arenas.

## Checks of direction and sections

Dependency check (after the edits):

    depcheck: 133 roadmaps, 643 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check (after the edits):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ActivationOfProjectedProductsPartII (#8982 at 29bf8e5); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
    sections: 0 finding(s) against b74ab0a8c9d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citation resolver (`roadmaps resolve` on the ported README, index of 2026-12-25T14:48:00Z):
- `37: ActivationOfProjectedProducts §4.11: no roadmap ActivationOfProjectedProducts on main or in an open pull request`
- `37: SimultaneousArithmeticRealization §3.15: no roadmap SimultaneousArithmeticRealization on main or in an open pull request`
- Lean names found nowhere: none.

The third lead in the brief's list (ActivationOfProjectedProductsPartII §4.15) now resolves at #8982.

The supplier sections cited on the Needs lines exist at the heads named:
- **PressureLawsAndTaggedPackets** (4300cfd): §§1.1, 1.3, 1.4, 1.5, 1.6, 1.9, 2.1, 2.3, 2.4;
- **PressureLawsAndTaggedPacketsPartII** (b8bf580): §§1.1–1.3;
- **PressureLawsAndTaggedPacketsPartIII** (2c122f3): §3.7 "Witt prisms", §3.8 "The prism statement holds", §4.9 "Branch kernels, the tag rule and WAPI";
- **PressureLawsAndTaggedPacketsPartIV** (9924448): §§1.1, 2.2, 2.3, 5.10 and §5.11 "Fresh sector desks";
- **SimultaneousArithmeticRealizationPartII** (31ebd7a): §2.3, §2.4 "Joint packets", §2.5 "Piles", §3.7 "The return trip";
- **ConvexAnalysisAndDuality** (main): §1.4 "Linear alternatives".

These are the heads the accepted review and the red-team rounds checked line by line, so their tables stand for the Needs lines the port did not touch.

The citations in the prose also resolve: SimultaneousFeasibilityOfPricesPartII §0.12 and §5.17(e) "The inventory theorem" (#8496), and ActivationOfProjectedProductsPartV §3.14 "The activation inequality" (#8490).

## Unresolved

- **ActivationOfProjectedProducts and SimultaneousArithmeticRealization have no text** on main or in any open roadmap pull request. SimultaneousArithmeticRealization is not in the merge order either.
  - Their sections are cited throughout, at the claims and in the Dependencies paragraphs, including the two leads of the resolver above. They could not be checked in this port, and the accepted review could not re-read them either.
  - The review left the sequencing (whether this roadmap waits for them) to the maintainers, and I keep that decision.
  - When they gain a text, their entries move onto the Needs lines as ActivationOfProjectedProductsPartII's did here, and each cited clause should be checked then.
  - The Layer 1 opening cites ActivationOfProjectedProducts §5.14 (items 8 and 10), as filed ("ActivationOfProjectedProducts §14"). It is also unverifiable for now.
- **ActivationOfProjectedProductsPartII is a draft pull request** that the brief's sibling list did not include. If its numbering changes before it merges, the Needs lines added here must follow it.
- **The overview is long.** It runs to 691 words, which is above the guide of about 500, even with the guide to the layers moved to `## How to read the build`. Most of it is the three headline theorems with their real hypotheses and the definitions they need, which I did not shorten.
- **Planned roadmaps.** SimultaneousArithmeticRealizationPartV and ActivationOfProjectedProductsPartIV are named as "planned". The first is the roadmap that states the end goal. Neither has a text.

## Adversarial pass

This covers the passages the port changed, the three headlines, every Convention with a witness, and one computed instance per section. The rows of the package's reviews with computed values stand for the rest.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, flank fee witness | face ±e_i − u·e_∗ at u = 1; u = 0.1 | Riesz vector (−u, ±1), norm √(u² + 1); fee (1 − 1/√2)/2 = 0.146447 ≤ 1; at u = 0.1 fee = (1 − 0.0995037)/2 = 0.450248 ≤ 1/(4u) = 2.5 | true | none |
| Conventions, tariff of a tap | stock x, g, D = Z; D = 2, Z = 1 | manifest of D∗exact(1, g) is rec(D, g); price_c = D·H_x(g) by cold scaling; tariff = H_x(g) at D = Z, 2·H_x(g) at D = 2, Z = 1 | true; the division by Z is what makes it H at D = Z | none |
| Conventions, spillage witness | L = log 2, η = 2 | (2·0.693147 + 8)/2 = 4.693147 | true | none |
| Conventions, least absolute residue | ℤ/4: classes of 3, 2; z = −2 | valMinAbs = −1, 2 (2·2 = 4 ∈ (−4, 4]); −2 ↦ 2 ≠ −2; 3.13(c) needs 2\|z\| < 2^k = 4, so \|z\| ≤ 1 | true; excludes \|z\| = 2^(k−1) | none |
| 0.18, zero script | x scripted over itself along id | play κ → κ adds A = 0, fee 0, depth 0; bound of (b): price_v(x, T) ≤ price_v(x, T) − 0 | equality | none |
| 0.19, promotion keeps the slope | stock with e(x) = log 2 | residual along id: H(id) = 0; promotion (0 attached, rebased by −κ(1)): e = 0.693147 by (c) | Check true | none |
| 1.1(a), grafts | n = 0; n = 1, σ = (3, …), κ = (5, 7, …) | graft_0(σ, κ) = κ; graft_1 = (3, 5, 7, …), drop_1 = (5, 7, …) = κ; P = {κ(1) ≥ κ(0)²} at graft_1 reads κ(0) ≥ 9, eventual in κ | true | none |
| 1.2(f), credit floor | R = ℕ, B = 0, μ = −1, r = 0 (not tight); B additive, μ = B | induction: (n+1)r + μ(z) ≤ r + B(nx + z) ≤ B((n+1)x + z); untight case: 0 ≤ 0 holds, r = 0 > −1 = μ(x), and tightness asks 0 < n(−1 + ε) − 1, false for ε < 1; additive case: B(nx + y) = nB(x) + B(y) < n(B(x) + ε) + B(y) | the theorem holds, the hypothesis of tightness is needed | none |
| 1.3, the tap Check | T = exact(1, id) | tariff(d₀, exact(1, id)) = H_(d₀)(id)·D/Z = rate(d₀) ≤ p_τ(X@0 + exact(1, f)) = H_τ(X, f) (definition of H_τ in the Conventions) | the inequality half of (ii) | none |
| 1.4(b), headline 1 | f constant; f = sym_r of one root, e(r) > 0 | constant: H = 0, range a point, station height 0 by 1.2(b), rate 0; root: H = e(r), the root's station has rate e(r), height clause at V = ∅ reads ht(d)/Z ≤ ht(r) | consistent with the Summary's statement | none |
| 2.5, constants hazy | positive cell; cell whose closure avoids cone(K) | neither contains 0 ∈ cone(K), so p^j·U ∌ 0 and e_(G, p^j U)(c·1) = 0 by the unit law | true | none |
| 2.6(a) against ActivationOfProjectedProductsPartII §1.1(b) | p, r faces, u = 0 | solo(f, p + r) = price_cold(tap(f, p + r) + 0) ≤ solo(f, p) + solo(f, r); solo(f, 2p) = 2·solo(f, p) | subadditive and homogeneous, as the route asks | Needs line gains the section |
| 2.6(d), broadening | ι = {1}, u = 1; u = 0.1, 10 | two fees 0.146447, total 0.292893 ≤ 2#ι/u = 2; 1/(2√(u²+1)(√(u²+1)+u)) at u = 10: 0.002475 ≤ 0.025 | true | none |
| 2.8(e), shims | δ = 1/2; δ = 0.9, a′ = 1, r = 0, a_j = 6.1 | (1 − δ)e^(2δ) = 0.5·e = 1.359141 ≥ 1; at 0.9: e^1.8 = 6.049647 < 6.1, but a_i < 0.61 and a_i > 1 are incompatible; (0.1)e^1.8 = 0.604965 < 1 | (e) true for δ ≤ 1/2, false at 0.9, as the Check says | none |
| 2.9, zero shade | x = fog = 0 | typed, side 0, H_τ(X, 0) = 0, 0 − 0 ≡ proj_K(0), and proj_K(0) ≡ 0 by ActivationOfProjectedProductsPartII §3.12(d) | true | none |
| 2.10(a), range bound | m = 4, η = 2 | x − ȳ ∈ [−4, 1], 6 integers; log 6 = 1.791759 ≤ log 4 + 1/2 = 1.886294 | true | none |
| 2.10(c), rise bounds via ActivationOfProjectedProductsPartII §1.4 | p = t·q + e_∗, t‖q̂‖ = η = 2 | 1.4(b) with f = t·q ≤ 0 on K′, g = e_∗: η·rise_K′(p) ≤ 2, so rise_K′(p) ≤ 1 = 2/η; 1.4(a): rise_K(p) ≤ 2‖p̂‖ ≤ 2(η + 1) = 6 ≤ 4η = 8 | true | Needs line gains the section |
| 2.10(g), modulus | w_i = 1, η = 2 | q = ⌈4⌉ = 4: 2 < 4 ≤ 4 ≤ 5 ≤ 8 | true | none |
| 2.11(c), headline 2 | d = 10^6; η = ε^(−100100), Λ = 2/ε | 2#Axis = 2000012 ≤ 3d = 3000000; 2#Axis·300300 ≤ 900900·d ≤ 10^6·d; (4/ε + 8)ε^100100 ≤ ε^100098 for ε ≤ 1/N ≤ 10^(−6); times (1/ε)² gives ε^100096 ≤ ε^100000; 1/ε + N/2 ≤ 3/(2ε) ≤ 2/ε | true | none |
| 2.11, Check "trim grows by 2δ" | ε ∈ (0, 1) | d/dε[(1 − ε)e^ε] = −ε·e^ε < 0, value 1 at 0, so (1 − ε)e^ε < 1 and no shim exists at trim r + ε | Check true | none |
| 2.12(c), minting at #I = 1 | fee 0 | H_τ(X, f) − 1·0 ≤ rate(d) | the fee is the only loss | none |
| 2.20, subcells | V ⊆ U; n = 0 | e_V e_U = e_(V∩U) = e_V; z with e_U(z) ∈ branch^n gives e_V(z) = e_V(e_U(z)) ∈ branch^n by linearity over the image of A_inf ⊗ O_F; at n = 0 the ideal is the whole ring | true | none |
| 3.13(b) | b = 1, i = 2N − 1; b = N^10, i = 0; N = 10^6 | room(1, 2N − 1) ≤ N^10/4 + 2·10^54 + 1 < N^10 = 10^60; room(N^10, 0) = 1.25·N^10 > N^10 | b ≤ 1 needed, as the Check says | none |
| 3.14, broadening fee | u = s^(−20); u = 1 | 2·#Axis·s^20·log #Ω ≤ 2·s^(−1)·s^20·#I·s^(−3) = 2s^16·#I ≤ s^10·base·#I; at u = 1: 2s^(−4)·#I > s^10·base·#I since s^10·base ≤ s^(9 − 1/10000) < 1 | true | none |
| 3.15(b), narrow range | k ≤ s^(−2) | b₀ − a₀ = 2s^20·ε^6; (b₀ − a₀)·2k ≤ 4s^18·ε^6 ≤ s^10; a₀ = (1 − s^20)ε^6 > 0 as Ready (ActivationOfProjectedProductsPartII §4.15(b)) asks | true | none |
| 3.15(d), fee of the trail | mass(J) ≥ ε^100 | λ ≤ ε^(−4000) + 1, m_J ≤ 2ε^(−4100) + 1 ≤ ε^(−5000); #r·m_J·λ·ε^100000 ≤ #r·λ·ε^95000 ≤ s^5·#r·λ (ε ≤ s^10) | true | none |
| 3.16(a), units add | one colour c, one slot, #𝔇 = 1 | Σ_p unit = (n/ρ)·#r·2N·ω(c); E(r) = n·#r·2N·W, W = ω(c)/ρ; equal | true | none |
| 3.16(c), headline 3 | the Summary's wording against 3.13(a) | height ≤ h + 1/(4N), rate ≥ e − 1/(4N) (A.e ≤ e(x) + 1/(4N)), costumes at every row label and slot | the Summary and 3.13(a) agree | none |
| 3.17, item 2 | OAI26TSF, the paragraph "Realization" | lines 9769–9772, p. 196 (the review's reading); p. 197 begins at line 9778 | locator corrected to p. 196 | "(pp. 196–197)" → "(p. 196)" |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Opening paragraph "Scope" | Summary; Conventions "Numbering"; Layer 1 opening; Downstream consumers | reworded. "ActivationOfProjectedProducts §14" follows that text to its §5.14 (minor id 14), which cannot be checked here because ActivationOfProjectedProducts has no text |
| Opening paragraph "Deep terms" | Conventions "The field and the hypotheses" | reworded. "PL §4" is PressureLawsAndTaggedPackets §2.1. "PL-III §7, §8, §9(c)" follow the texts to PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9(d), where "WAPI holds" stands at its head. "Part II §4(b)" for traffic follows to PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3(a), as the suppliers' numbering table says |
| Opening paragraph "What the statuses mean" | Conventions "Sources and status" | same |
| Opening paragraph "Owned elsewhere and not restated" | Scope and ownership; Exact supplier contracts | reworded. The ids follow the suppliers' texts. The family's AP-II §§1–16 are ActivationOfProjectedProductsPartII 1.1–4.16, now confirmed at #8982 (its own numbering table) |
| Opening paragraph "Notation" | Conventions "The letter supply", "Letters", "Words with other meanings" | reworded. The letters are renamed: K → F for the field, Z → J, H → η, m → θ, s → V. "ActivationOfProjectedProductsPartIV §1(d)" becomes "the planned ActivationOfProjectedProductsPartIV". "SimultaneousFeasibilityOfPrices §12(e)" is kept as owner, located at SimultaneousFeasibilityOfPricesPartII §0.12(e) |
| Opening paragraph "Reel vocabulary" | 0.18, 0.19; Conventions "Reels and stations" | moved and made precise. This is the planned addition "a calculus of reels", stated here because PressureLawsAndTaggedPacketsPartIV is still a pull request |
| §1 | 1.1 | reworded; (a) for every horizon, the fixed one included |
| §2 | 1.2 | same in (a)–(e); (f) added beside them |
| §3 | 1.3 | reworded (wt_K → wt_F, s → V) |
| §4 | 1.4 | same; its Needs line gains ActivationOfProjectedProductsPartII §§1.2 and 2.6 (port) |
| §5 | 2.5 (a)–(d), with (e) in 2.20 | moved: (e) is unchanged in a section of its own, and 2.5(e) points to it |
| §6 | 2.6 | same; its Needs line gains ActivationOfProjectedProductsPartII §§1.1 and 1.2 (port) |
| §7 | 2.7 | reworded (side w, costume ℓ); its Needs line gains ActivationOfProjectedProductsPartII §§2.6 and 3.12 (port) |
| §8 | 2.8 | reworded (Z → J) |
| §9 | 2.9 | same; its Needs line gains ActivationOfProjectedProductsPartII §§2.6, 2.8 and 3.12 (port) |
| §10 | 2.10 | reworded (H → η). The route of (g) is corrected: REV-PKG-SimultaneousArithmeticRealizationPartIII/F01. Filed: "per coordinate, modulus ⌈wH²⌉ ≤ wH³". Now: a constant coordinate takes y = z = 0, and otherwise w_i ≥ 1 and q = ⌈w_i·η²⌉ ≤ w_i·η³. The statement of (g) is unchanged. Its Needs line gains the ActivationOfProjectedProductsPartII sections (port) |
| §11 | 2.11 | (a) is stated for a studio on any nonempty ι, and the filed studio on Axis(d) of a dial is stated as its particular case. (b) and (c) are the same. (d) is added. Its Needs line gains ActivationOfProjectedProductsPartII §§2.6, 3.11 and 3.12 (port) |
| §12 | 2.12 | reworded; (a) says what the image of a station is; (d) keeps the filed scoping. Its Needs line gains ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 2.9 and 4.16 (port) |
| §13 | 3.13 | same |
| §14 | 3.14 | same; its Needs line gains ActivationOfProjectedProductsPartII §1.2 (port) |
| §15 | 3.15 | the statements (b)–(d) are the same. The route of (c) is corrected: RT-SimultaneousArithmeticRealizationPartIII~1a/C03 (= ~1b/C01) and RT-SimultaneousArithmeticRealizationPartIII~2a/C01. Filed: "Ready and #I·k ≤ M … live at a foot G … H_τ(G, f) ≤ H_(τ+{root})(G + exact(0, sym), …)". Now: "#I·k ≤ Θ, Θ the bound in Ready, here ε^(−100)", and "a foot X of a trace τ₀ … H_τ₀(X, f) ≤ H_(τ₀+{root})(X + exact(0, sym), …)", with the instance τ₀ = start({root of tray}), X = exact(0, χ). Its Needs line gains the ActivationOfProjectedProductsPartII sections (port) |
| §16 | 3.16 | same; (c) added; its Needs line gains ActivationOfProjectedProductsPartII §1.2 (port) |
| §17 | 3.17 | reworded (item 1 as a formula). Items 3 and 4 name the paragraphs after "Realization". Item 2's locator is corrected to p. 196, a plain slip (REV-PKG-SimultaneousArithmeticRealizationPartIII~2/N01, applied in the port) |
| Why it matters for the library (end goal) | Summary, first two sentences | reworded |

No filed statement is NOT CARRIED. The rows marked "corrected" correct routes; no statement changed.

## Beyond the filed text

- **Layer 0** (0.18, 0.19): the calculus of reels, the filed reel vocabulary made into statements. It is the planned addition `gap:calculus-of-reels`, stated here because its home, PressureLawsAndTaggedPacketsPartIV Layer 2, is still a pull request.
- **2.20**, tags on subcells: the filed §5(e) in a section of its own (`gap:tags-on-subcells`). Its home is PressureLawsAndTaggedPacketsPartIII Layer 4.
- **Added statements beside the filed ones:**
  - 1.1(a) for every horizon;
  - 1.2(f), the credit floor in general;
  - 2.11(a) on any nonempty ι;
  - 2.11(d) and 3.16(c), which state the headlines without the hypotheses WAPI and PrismAPI, both being theorems of PressureLawsAndTaggedPacketsPartIII.
- **Additions to the Conventions:**
  - the witnesses;
  - the product of reels and the slope law of products of stations of a kit, from PressureLawsAndTaggedPacketsPartIV §§1.1(f), 2.2 and 2.3(a);
  - the two numbering tables.
- **The rest of the apparatus:** the Checks and the Examples of each layer, the supplier contracts with their Mathlib and Tau Ceti declarations, and the Downstream consumers.
- **In this port:**
  - the heading `## How to read the build`;
  - ActivationOfProjectedProductsPartII on the Needs lines;
  - the corrected contract entry for its §2.6;
  - the page of 3.17 item 2.

## Doubts about the filed text

- **The status "proved in the collection's Lean development".** Most sections carry it, and I did not open the formal library (OAI26lib at 25d68c0) in this port. The accepted review read about forty of its files at the Locators lines and found the declarations, hypotheses and constants as stated. The statuses stay as filed.
- **Citations of ActivationOfProjectedProducts and SimultaneousArithmeticRealization.** They are carried as filed, but they cannot be checked against any text (Unresolved).
- **The one plain slip corrected:** the page of 3.17 item 2. I found no filed statement I believe false.

## Suspicious passages

None. No text I read asked for anything outside the job.


Pull request: #8995 (roadmap/simultaneous-arithmetic-realization-part-iii at dd7e1ca)
