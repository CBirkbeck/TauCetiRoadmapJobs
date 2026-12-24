# Package report: PKG-ActivationOfProjectedProductsPartV

## Files written

- `packages/ActivationOfProjectedProductsPartV/README.md`: the accepted design written out, with the review's notes applied (below).
- `packages/ActivationOfProjectedProductsPartV/Suggested.lean`: the acceptance test. It has a module docstring and an empty namespace. No headline theorem is statable at the pins.
- `packages/ActivationOfProjectedProductsPartV/metadata.toml`: `topic = "math.NT"`, `core = true`. This is the form of the family's packages and of ArithmeticTensorPrices on main. The roadmap is number theory: it is a supplier of the elliptic-curve and Ш programmes.
- `packages/ActivationOfProjectedProductsPartV/additions.json`: one record, for the plan's one gap. It is realised as a section of this roadmap, so there is no unit file.
- `packages/ActivationOfProjectedProductsPartV/sources.toml`:
  - The OAI26TSF locator now reads "Section 14.2 and Theorem 14.1 (statement p. 387; proof pp. 388–391, the sizes on pp. 389–390)".
  - 1.16 is added to the `cited_for` of OAI26lib.
  - `sources check`: 0 problems.
- `design/plan.json` is unchanged. Its one `gaps` entry is realised as a section of this roadmap, so the entry stays.

## Headline theorems

| Headline | README | Lean | What it lacks at the pins |
| --- | --- | --- | --- |
| Light from certificates: matrix or scalar certificates valid at 1 give light; repetition turns validity at M into validity at 1 | 1.1, 1.4, 1.5(e) | not statable | activation problems, ranges, groupings, specifications, blocks, certificates; slope sectors, the angular measure and mass; Λ; momentum cells, spots, facets, prisms, Light |
| Calls from a bank | 2.9(d), (e) | not statable | the carriers above, plus scenes, configurations, costs, arenas and banks, reels, stations, labs and kits, studios and their environments, traces, feet, bids, entropy at a foot, batches of fresh sector stations, beacons, coasts, cabins, Radar |
| The activation inequality: from a call, from a bank arena at ℂ_2, and from modular prices | 3.14(c)–(f) | not statable | the carriers above, plus typed signals, realms, the angular projection, outputs, the predicate "satisfies the activation inequality", modular prices of a scene, WAPI |

The module docstring of `Suggested.lean` names each headline and what it lacks.

It also names two kinds of statement that are left out:
- The deep intermediate theorems are not statable for the same reasons: 2.7, 2.8, 3.12(f), 3.13(b) and 1.16.
- The two statements that are statable but are not headlines stay README targets: 3.10 (digits) and 1.3(a) (grid labels).

This follows the review's C03.

The `#check @name` comparison was not needed: the file declares nothing.

## Elaboration

Command: `lake env lean <Suggested.lean>`, run from the content checkout.

- Exit 0.
- 0 `sorry` warnings.
- No other message.
- Real time about 5 s.

The header imports `Mathlib.NumberTheory.NumberField.Basic` and `Mathlib.NumberTheory.Padics.Complex`. These are the modules of the carriers the docstring says the pins do have. The gate requires at least one import.

The gate scans were run read-only with the tool's own Python:
- `readme_identifiers_missing`: [].
- `lean_text_hits`: none.
- `scan_lean_imports`: [].
- `scan_no_imports`: [].
- `scan_process_residue` on the README and on the Lean file: [].
- `scan_private_paths`: [].

## Review notes applied

**C01 (the family on the `*Needs:*` lines).** Parts I, II and IV of the family now stand on the `*Needs:*` lines and in the `### Dependencies` paragraphs. They are written in the bare form `ActivationOfProjectedProductsPartII 4.14`, with one roadmap name before each id. Clause letters stay in a signed prose sentence after each `*Needs:*` line ("The clauses of the family it uses: …").

The three parts have roadmap text now: they are designs on board branches.
- Part I: FIX-DESIGN round 2, 103f10e55.
- Part II: FIX-DESIGN round 2, e5e36a76f.
- Part IV: design 0227d6a36.

They are not on main, not in an open roadmap pull request and not in the merge order. A signed citation of them is refused (`UNRESOLVED … no roadmap has that name`).

The bare form is the family's convention for board-only suppliers. ActivationOfProjectedProductsPartIV's design cites Parts II and III this way, and SimultaneousArithmeticRealization's design cites this roadmap as `ActivationOfProjectedProductsPartV 3.14`.

Edge test: I made a scratch clone of the content repository and added the six PressureLawsAndTaggedPackets / ArithmeticTensorProductFormulaPartX / BooleanCircuitsAndBitArithmetic supplier READMEs at their heads, the three family design READMEs and this README. I then read `gen_goals.Closure(...).stated_edges`. Result:
- 122 stated edges, `unresolved: []`.
- All 73 family edges are read as sections of the family: 23 to Part I, 32 to Part II and 18 to Part IV, exactly the ids written.
- The 31 own edges are the intended ones: 1.3→1.2; 1.4→1.2, 1.3; 1.5→1.16; 2.9→2.6, 2.7, 2.8; 3.11→2.6; 3.12→2.6, 3.11; 3.13→1.1, 3.10, 3.11, 3.12; 3.14→1.1, 1.4, 1.5, 2.6, 2.9, 3.12, 3.13; 3.15→ten own sections.
- There is no false own edge, although own ids 1.1, 1.2, 2.6, 2.8, 2.9, 3.11, 3.12 and 3.13 coincide with cited family ids.

So once the family's READMEs are read, the `*Needs:*` lines carry the right edges.

Placement in the merge order is not something the README can fix; it is for the intake and is listed below for the human reviewers.

**C02 (the collar mass as its own section).** The Λ-mass of a sector between two levels is now §1.16, at the end of Layer 1. It carries the sentence that it belongs in PressureLawsAndTaggedPacketsPartIV Layer 5 beside its §5.10(c). The id is 1.16, not 1.6, because minor ids 1–15 are the family's numbering: §6 is 2.6. This follows the family's precedent for new sections (Part II 1.18, Part I 4.15, Part IV 4.18).

Changes to 1.5:
- Clause 1.5(f) is gone.
- 1.5(b) cites 1.16 in its route and on its `*Needs:*` line.
- The cuff computation (α = ℓ(1 − h/2), α′ = ℓ(1 + h/2)) is in the route of 1.5(b) and in a Check of 1.16.

**C03 (formal statements).** The Conventions paragraph now says that the Lean file states nothing, and why. 3.10 and 1.3(a) stay README targets.

**C04.** The value is corrected to 0.064137: 0.0707107/1.1025 = 0.0641367.

**C05.** I checked the locator in the extraction. Page markers equal printed pages ("Finiteness of Tate–Shafarevich groups 387" at the marker for p. 387).
- The statement of Theorem 14.1 is at OAI26TSF line 19329, on p. 387.
- Its proof begins at line 19345, on p. 388, and runs to §14.3 at line 19516, on p. 391.
- The subdivision into U = ⌊(1 + t)S⁴⌋ and V = ⌊S⁴⌋ parts is at lines 19416–19419, on p. 389.
- H′ = ⌊S⁷⌋ is at line 19440, on p. 390.

The review's "proof, pp. 389–390" therefore locates the sizes, not the whole proof. Item 7 of 3.15, its locator, the References entry and `sources.toml` now read "stated … (p. 387) and proved on pp. 388–391 … sizes … on pp. 389–390".

**N01.** BooleanCircuitsAndBitArithmetic §4.1 is moved off the `*Needs:*` line of 3.10. It stays cited in the Known paragraph of 3.10, as the filed route has it, and under "Compared only" in the supplier contracts. The route of 3.10 uses Mathlib alone.

**N02.** The digits of 3.10 are distinguished from the *Digits* of a mode of a number field of PressureLawsAndTaggedPacketsPartV §4.8(b). I checked that section at its head (#8425).

**The review's two questions for the author** are answered as Checks.

1. *2.8, no wires.* A good beacon for a problem without wires has no slots, because Part IV §§1.1(a) and 3.13(a) make every slot window nonempty and covered by a wire's cone. It also has no entries, because a chunk (l, m, n) with n > 0 is wet only if l = m = 1 or n ≤ q²l (Part II §4.14(d)), so a chunk with lanes has columns and therefore slots. So In = Out = 0 and toll = credit = 0. The Check is restated for a good beacon ("No wires").
2. *1.5(a) at h ≤ 0.* The cuff is empty (h < 0) or lies in the hyperplane {p_∗ = ℓ} (h = 0). Its interior is empty, and ∅ = Mom ∩ {0 < −1} is a momentum cell by Part IV §3.10(a), the cut by the form 0 with the bound −1 ≠ 0. So (a) holds as stated. A Check "h ≤ 0 in (a)" says so.

**Repointed after the family's latest designs.** The facts on the fresh sector station for all costs are now Part II §1.18 in Part II's design:
- the identity has type K;
- the slope is mass(K)·log #A;
- the height is 0.

The design had cited them as "Part II §2.6(c)". Part II §2.6(c) is now the pad station of a kind. The citations in 2.6 (the rate of a post; the types of the crew), in the Conventions, in "Scope and ownership" and in the supplier contracts now cite §1.18. Part II §4.16(c), on open stations and pads, is cited where 3.14's Check uses it.

I checked every other family id cited against the current designs, clause by clause (table below).

## Supplier citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1–1.5 | ActivationOfProjectedProductsPartII 4.14(a)–(e) | Part II design e5e36a76f | yes | problems, ranges, scalar and matrix certificates, blocks with bx/by/bz (by has widths 6w/P on axes), column and row clauses with exponents d+2, d+1, chunks and Wet, knots and tangents |
| 1.3, 1.4, 1.5 | ActivationOfProjectedProductsPartIV 3.9, 3.10 | Part IV design 0227d6a36 | yes | tints, spots offering max(r,0) < Λ(interior), facet goodness clauses (2q shells, w = 0 clauses), prism validity with c·h ≤ (1 − 1000q)·log 2·Σ fuel; momentum cells (cuts by {p_∗ > a}, {\|f − c\| < r}, translates of cone interiors), box spots offering (1 − q)·dens(R)·Π w_k |
| 1.1, 1.3, 1.5, 1.16, 2.7, 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 80c867c | yes | (a) cones and strict interiors, (b) mass > 0, null boundaries, (c) density c/\|p\|^(d+2) and polar form, (f) charts |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | #8422 | yes | fresh sector reel and station for costs over (S, F) |
| 2.6 | ActivationOfProjectedProducts 1.2, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 | Part I design 103f10e55 | yes | rate(d) = e(d)·D/Z (1.2(a)); support (1.2(ii)); feet valid, q(T@0) = 0 (3.7(c)); foot + live read is a foot (3.8(e)); start values and liveness (4.9(b), (c)); p(A@0 + exact(d, f)) = d·H (4.11(a)); batches and fresh batches (5.12(c), (d)); start values of batches (5.13(d)) |
| 2.6 | ActivationOfProjectedProductsPartII 1.18, 2.6, 3.12 | Part II design | yes | fresh station facts (1.18); studios and typed signals including seats (2.6(a), (b)); colorful signals and projections keep support (3.12(b), (d)) |
| 2.6 | ActivationOfProjectedProductsPartIV 3.9, 3.13 | Part IV design | yes | Light (3.9(e)); 3.13 as filed |
| 2.7 | ActivationOfProjectedProductsPartII 3.11, 3.13 | Part II design | yes | trichotomy of splits (3.11(a)); facing and apart (3.13(a), (c)) |
| 2.8 | PressureLawsAndTaggedPacketsPartII §§1.2, 1.3 | #8410 at b8bf580 | yes | configurations; cost laws with shift (C_v(shift_r x) = C_v(x)) and flavours fin(v) |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | #8422 | yes | clocks, horizon, reels, prices as limits of bills of trials, stations, labs, kits |
| 2.8 | ActivationOfProjectedProducts 1.2, 2.4, 3.6, 3.8, 4.10 | Part I design | yes | bills as chart prices of prolog plus test (3.6(i)); chart prices as reel prices of manifested configurations (4.10(a)) |
| 2.8 | ActivationOfProjectedProductsPartII 1.1, 1.2, 2.6 | Part II design | yes | booths, offers (1.1(a), (c)); moves of offers along types (1.2(a)); typed signals on galleries (2.6(b)) |
| 2.8 | ActivationOfProjectedProductsPartIV 3.13, 4.14, 4.16 | Part IV design | yes | beacons; dab(f) ≤ 0 on dir(K) (4.14(a)); coasts, depth = 2·beat/minima (4.14(c)); cabins, ports, Shield, Back, In, Out, toll, Radar (4.16) |
| 2.9 | PressureLawsAndTaggedPackets §2.1 | #7656 at 4300cfd | yes | world rules and WAPI |
| 2.9, 3.14 | PressureLawsAndTaggedPacketsPartIII §§1.2, 4.9 | #8415 at bc161b8 | yes | arenas (1.2(b)); WAPI holds (4.9(d)) |
| 2.9 | ActivationOfProjectedProducts 3.8, 4.10, 5.13 | Part I design | yes | valid value ≤ bid (3.8(a)); q_τ(v′, A) ≤ p_τ(A) for a foot (4.10(b)); 5.13(d) |
| 2.9 | ActivationOfProjectedProductsPartII 2.6, 2.8, 2.9, 3.12, 3.13, 4.14 | Part II design | yes | ≡ (2.8); free deductions (2.9); resolution over an apart cover (3.13(c)) |
| 2.9 | ActivationOfProjectedProductsPartIV 1.1, 1.2, 3.13, 4.14, 4.16, 4.17 | Part IV design | yes | bank (1.1(d)); chord (1.2(a)); shine theorem with beat (3.13(b)); radar theorem under WAPI (4.17) |
| 3.11 | ActivationOfProjectedProductsPartII 2.6, 2.8, 2.9, 3.12, 3.13, 4.16; ActivationOfProjectedProducts 3.8 | designs | yes | product rule vertically (3.13(b)); cheap at mass·log #A·D/Z (4.16(a)); projections of live signals live (4.16(b)) |
| 3.12 | ActivationOfProjectedProducts 3.7, 3.8, 4.9, 4.11; ActivationOfProjectedProductsPartII 2.9 | designs | yes | independent parts (4.9(d)); stitching bids (3.8(a)) |
| 3.13 | ActivationOfProjectedProducts 3.8, 4.11; ActivationOfProjectedProductsPartII 2.9, 3.12, 4.15, 4.16 | designs | yes | Ready and output (4.15(a), (b)); depth rule of outputs under a range (4.16(e)) |
| 3.14 | ActivationOfProjectedProductsPartII 4.15, 4.16; ActivationOfProjectedProductsPartIV 1.1, 2.8; ActivationOfProjectedProducts 3.8 | designs | yes | the activation inequality as Part V states it in 3.14(b) (same factor, loss and hypotheses); banks from scenes at every prime (2.8(b)) |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.13; ArithmeticTensorProductFormulaPartX §2.5 | #8410; #8408 at 23f50cc | yes | modular prices of a scene (1.13(e)), recalled in ATPF X §2.5 |

## Supplier additions and the plan's gaps

- `gap:collar-mass`, "The Λ-mass of a sector between two levels". Its supplier is PressureLawsAndTaggedPacketsPartIV Layer 5, which is an open pull request (#8422), not on main. So it is stated in this roadmap as §1.16, with the sentence on where it belongs. The `additions.json` record has this roadmap as supplier, layer "Layer 1: light from certificates", id 1.16, and no unit file.
- `additions.package_problems` (run read-only against content main): [].
- Before writing 1.16 I checked that no roadmap already states it:
  - PressureLawsAndTaggedPackets §1.2 states the slab mass 1/a − 1/b of the whole space.
  - PressureLawsAndTaggedPacketsPartIV §5.10(c) states the polar form, not this consequence.
  - ActivationOfProjectedProductsPartIV §4.14(b) states the first moment ell(b)·mass(K) of the same set, not its Λ-mass.
  - `roadmaps grep` for mass(K)·(1/…) on main and the open heads: no match.

No section is added to another roadmap.

## Duplication sweep and ownership

By object, against main, the 481 open heads (`roadmaps grep`), the family's board designs and the pins:
- "activation inequality", crowds and calls (`crowd of`, `has calls`, `Call(E)`), meshing of sectors and apart sets of sectors: no match outside this family.
- `finFunctionFinEquiv` is Mathlib's, cited. `TauCeti.zmodAddMulEquiv` is compared in 3.10.
- The fresh-station facts are Part II's §1.18, cited and not restated.

Removals: none. Nothing this roadmap states is stated elsewhere. The design's citation of Part II §2.6(c) was repointed, not removed.

Ownership: 2.7 stays here, because Part II §3.13(a) states no meshing lemma. 1.16 stays here, as above. Ownership against open pull requests was checked through the brief's tools.

`roadmaps overlaps` found no other pull request changing this roadmap and no dropped ids. The closest open roadmaps (PressureLawsAndTaggedPackets Parts II–V and XII) share sectors, Λ, WAPI and arenas, and this roadmap cites them.

## Notions moved down from later roadmaps

None.

## What the README could not support

- The family's Parts I, II and IV are board designs, not roadmaps. Their ids are as their designs have them now, and they can still change in those designs' fix rounds.
- The section check and the depcheck do not read the bare family citations until those parts are on main, in an open pull request or (for the depcheck) in the merge order.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) repetition, load | R = W singletons; W = ∅; shards sharing Y | #W·Σ ≤ M·Σ; W = ∅: claim 0 = #R·0·c; shared Y: load #R·#W·Σ | holds; shared-multiplier variant needs #R·#W ≤ M (Check) | none |
| 1.2 good grid | q = 10⁻⁶, P = 10⁶, t = 1, n_ax = 12 | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸; (H+U)U = 4.000004·10¹⁸ > (1+t)HV = 4·10¹⁸, (1−3q)(H+U)U ≤ 4·10¹⁸ true; (1−3q)¹² = 0.99996400 ≥ 1 − 36q = 0.999964; 1 − 50q = 0.99995 ≤ (1−q)(1−36q) = 0.99996300 | holds; slack needed (Check) | none |
| 1.3(a) grid label | (H,U,V) = (1,2,3), λ = (0,5), r = 1 | kx = 1, kz = 2, left (0,2), right (1,1); knots 0.25, 0.3333, gap 0.0833 ≤ 0.4167 | holds | none |
| 1.3(a) separation | U = 3, p = 0.05 | with intercepts 0, −0.0778, −0.1444; without 0, 0.0333, −0.0333 | intercept needed | none |
| 1.3(f), 1.4 payoff | q = 10⁻⁶ | 1 − 10⁴q = 0.99 ≤ (1−1000q)(1−200q)(1−q)² = 0.998798 | holds | none |
| 1.3(c) PY half-width | axis k, U ≥ (1+t)V, V ≥ P | w/(2U) + w/(2V) + trw/(2U) < w/(2U) + w/V ≤ 3w/(2P) ≤ 3w/P = half of 6w/P (Part II §4.14(c) at its head) | holds | none |
| 1.5(a) cuff spot | h = 1, h = 0, h < 0 | h = 1: ℓ − ℓh/2 = ℓ/2 > 0; h = 0: interior ∅; h < 0: cuff ∅; ∅ = Mom ∩ {0 < −1} a momentum cell (Part IV §3.10(a)) | holds for all h ≤ 1 | Check "h ≤ 0" added (review question) |
| 1.5(b) offers | K = [−1,1], ℓ = 1, h = q = 0.1 | mass 0.7071068; exact 0.0708879; library 0.0641367; required 0.0424264; (1 − 4q)(1 + h/2)² = 0.6615 < 1 | holds | C04 digit corrected; route cites 1.16 |
| 1.5(d) prism | q = 10⁻⁶ | 1 − 10⁴q = 0.99 ≤ (1−1000q)(1−4q) = 0.998996; input shell δ + h/2 ≤ 1.5q ≤ 2q | holds | none |
| 1.16 Λ-mass | ι empty, (1,2); d = 1, K = [0,1], (1,2); ℓ = h = 1 | 1 − 1/2 = 0.5; mass(K) = 0.3535534, formula 0.1767767; direct integration of (1/2)\|p\|⁻³ over {1 ≤ p_∗ ≤ 2, 0 ≤ p₁ ≤ p_∗}: 0.1767766; through the polar form: 0.1767767; cuff 1/(1/2) − 1/(3/2) = 4/3 = 1/(1 − 1/4); length of K in place of mass gives 0.5 | holds; wrong variant excluded | new section (C02); Checks |
| 1.16 open vs closed | K with a face a, x on {a(dir x) = 0} | strict set ⊆ K, K ∖ strict ⊆ ∂K (a∘dir nonconstant: points beyond the face leave K); ∂K null for angular (PressureLawsAndTaggedPacketsPartIV §5.10(b)) | equal masses | none |
| 2.6 Call, cap | no wires; ι empty one input one multiplier | cap 0, activation 0, Light only c ≤ 0; cap 2·log 2·D/Z = 2 post rates | holds | rate cited at Part II §1.18 |
| 2.7 mesh | K = [−1,1], L₁ = [0,2], L₂ = [−3,−1/2] | pieces [−1,−1/2], [−1/2,0], [0,1]; without L₂'s faces [−1,0] meets cone(L₂) in its interior | holds | none |
| 2.8 guard | face −p_∗, d > 0; no wires, good beacon | dab = −(log 2/d)·p_∗, site core(−log 2/d), value −0.6931/d < 0; chunk (0, m, n > 0) not wet (n ≤ q²·0 fails, l ≠ 1), so no entries; In = Out = 0, toll = credit = 0 | holds | Check restated for a good beacon (review question) |
| 2.9(c), (d) | D = Z = 1 | beat = 0.0866434; toll ≤ ρ·act − (credit − toll) ⇔ credit ≤ 0.0866434·act | holds | none |
| 2.9(e), 3.14(e) | supplier at head | PressureLawsAndTaggedPacketsPartIII §4.9(d) "WAPI holds" (#8415) | holds | none |
| 3.10(a)–(c) | 6, 5 ∈ ℤ/8 | 6 → (0,1,1), 5 → (1,0,1); 2·5 = 2 = 2 + 0, 4·5 = 4 = 0 + lift(1) | holds | none |
| 3.10(d) | 7 ∈ ℤ/9; k = 0 | digits (1,2); 6 + 6 = 3 = lift(1); ℤ/1 makes lift non-injective | holds for k ≥ 1 | BCBA §4.1 off the Needs line (N01) |
| 3.11(c) | q_∗ = a | d·p_∗ + (d + 1/a)q_∗ = d + q_∗/a ≥ d + 1 ≥ d + ρ; at d + 1 instead of d + 1/a: d + a | holds; 1/a needed | none |
| 3.12(f) | a = 1/2, d = 0, ρ = 1 | act ≤ β + 2cap − 2H | holds | none |
| 3.13(b) | k = 3; θ = b = 1/2, 3/4 | times 6, 4, 2; (2+2)(1/2) = 2 = 2; at b = 3/4: 1.0 < 1.5 | b ≤ 1/2 used | none |
| 3.14(a), (b) | ι empty, k = 3; a = b = 1/4, k = 2 | cap(E, Â) = 4·log 2·D/Z = 3 + 1; factor 1.0, loss 8.0 | holds | none |
| 3.14(f) | F = ℚ(2^(1/3)) | three embeddings into ℂ_2 (`IsAlgClosed.lift`, R = ℚ, S = F) | no Galois hypothesis | none |
| 3.15 item 7 | locators | statement p. 387 (line 19329), proof from p. 388 (line 19345) to p. 391 (§14.3 at line 19516), sizes lines 19416–19419 (p. 389) and 19440 (p. 390) | locator corrected | C05, wording |
| Conventions witnesses | digits, lift, knots, polar form | (0,1,1); 4 + 4 = 0; tangent(1/2, 0.3) = 0.05 > −0.55; 1 − 1/2 = 1/2 | hold | none |

Context: `Suggested.lean` has no `variable` block and no declarations.

Generality: 1.16 is stated for every sector and all 0 < α < α′. Every other statement is carried as designed.

## Dependency check

```
depcheck: 110 roadmaps, 506 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The roadmap is in the merge order (line 568), so there is no candidate line. The design had 507 edges; the one fewer is BooleanCircuitsAndBitArithmetic, now compared only (N01).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists only the three family names as found nowhere: the signed prose citations at README lines 81, 157 and 289. These are the board designs discussed above. It lists no Lean name.

## For the human reviewers

**Merge order.** This roadmap is at ORDER line 568. Its suppliers ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are not in the merge order. ActivationOfProjectedProductsPartIV's design cites PressureLawsAndTaggedPacketsPartV 2.3, at ORDER line 569, so its intake would place it after this roadmap. This roadmap must not be ported before Parts I, II and IV stand earlier in the order, as the review's C01 says.

Once they are in the order, the depcheck reads the bare citations. Precedent: PressureLawsAndTaggedPacketsPartX. Its `moved:` line then places this roadmap after them.

## Sources

- No new source was fetched.
- No `needs-references.toml` was written.
- `sources check`: 0 problems.
- The page witnesses for C05 are listed in the adversarial table.
- The two references are the collection's manuscript and library, from which the roadmap is written. As at the design stage, the statements new with them are the collection's constructions over the family's objects: 1.1–1.5, 2.6–2.9 and 3.11–3.14.
- 1.16 is a consequence of the polar form of Λ, cited at PressureLawsAndTaggedPacketsPartIV §5.10. 3.10 is positional numerals, cited at Mathlib.

## Filed text

| Filed section | Where in the roadmap | How |
| --- | --- | --- |
| Scope paragraph | Summary, Downstream consumers, Scope and ownership | reworded, as at the design |
| What the statuses mean | Conventions, *Sources and status* | reworded |
| Owned elsewhere and used as stated there | Conventions, *The family*; Scope and ownership; Exact supplier contracts | reworded; ids mapped as at the design. The filed "Part II §6 … the fresh sector station … type K, e = mass(K)·log #α, height 0" follows that text to the place it has now: Part II §1.18 in Part II's design (§2.6 keeps studios and typed signals) |
| Notation | Conventions | reworded |
| §1 Repetition of a problem | 1.1 | reworded; T1 |
| §2 Grids for a block | 1.2 | reworded; T1 |
| §3 The microscopic facets of a grid | 1.3 | reworded; T1 |
| §4 A matrix certificate gives light | 1.4 | reworded; T1 given 1.2–1.3 |
| §5 Collars and scalar certificates | 1.5 | reworded; (a)–(e) T1 as filed. Route (b) is the filed computation of Λ(D) by the polar form, now cited as 1.16 (C02) |
| §6 Crowds, activation and calls | 2.6 | reworded; T2. The filed "Part II §6(c)" for the post's rate follows the text to Part II §1.18 |
| §7 Meshing a sector | 2.7 | as at the design (the ConvexAnalysisAndDuality addition in the Known paragraph) |
| §8 The station comparison and the relay | 2.8 | reworded; T2; the preamble's "no record at core(0)" not carried (Doubts) |
| §9 The answer, the credit and the call | 2.9 | reworded; statuses as filed; new (e) |
| §10 Binary digits in ℤ/2^k | 3.10 | reworded; T1; new (d). The filed Needs citation BooleanCircuitsAndBitArithmetic §4(a) is carried in the Known paragraph (as the filed Route also has it) and under Compared only, not on the *Needs:* line, since the route uses Mathlib alone (N01) |
| §11 Recovering products from differences | 3.11 | reworded; T1 given cited |
| §12 Trays and the exchange | 3.12 | reworded; T2 |
| §13 Packs and the release | 3.13 | reworded; T2 |
| §14 The activation inequality | 3.14 | reworded; statuses and deep terms as filed; new (e), (f) |
| §15 What the manuscript states | 3.15 | reworded; printed numbers and pages; item 7 locator: statement p. 387, proof pp. 388–391, sizes pp. 389–390 (C05) |
| Why it matters for the library | Summary (end goal and chain) | reworded |
| Known sources | References, sources.toml | carried |

No row reads `corrected:`: no repair report corrected a filed statement.

## Beyond the filed text

- §1.16, the Λ-mass of a sector between two levels. It was clause 1.5(f) in the design and is now a section of its own, with three Checks.
- Check "h ≤ 0 in (a)" (1.5) and Check "No wires" (2.8).
- The clauses 2.9(e), 3.10(d), 3.14(e) and 3.14(f), as designed.
- The family's sections on the *Needs:* lines in the bare form, with the clause letters in a prose sentence after each.
- The homonym note on PressureLawsAndTaggedPacketsPartV §4.8(b).

## Doubts about the filed text

1. **§8, the remark on core(0).** This is carried from the design. The guard has a record at core(0) whenever some e_i = 0, which the radar allows. The remark is not carried; every clause of §8's Statement is.
2. **Statuses.** These are carried as filed ("proved in the collection's Lean development"). The design and its review read the library files named.
3. **§6 Needs "Part IV §§9(e), 13".** §13 (beacons) is used by no clause of §6's statement or route; Call is defined through Light, which is §9(e). It is carried as filed on 2.6's *Needs:* line.

## Suspicious text

None. The filed text, the family's designs, the supplier READMEs at their heads and the manuscript extraction contain no instruction addressed to the agent.
