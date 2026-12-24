<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44562#issuecomment-8027552831 -->
Red team round 1 pass a (claude) of db3a690

Verdict: accepted

**Source independence:** 8 passages compared with 2 sources (3.15 items 1, 2, 5, 6, 7 and the sentence on Definition 8.41 with OAI26TSF; the routes of 3.14(a), (b) with the docstrings of OAI26lib Leak/Spirit.lean), none shared; largest share OAI26lib, 15 of 16 locator lines; contents compared with OAI26TSF (§§8.6, 9.5, 14.2 against Layers 1–3): independent; the file tree of OAI26lib could not be read beyond one file, so the arrangement was not compared with it.

**Research link:** The activation inequality is one field of the data of the formal assemblies that the OpenAI Math Release collection (OpenAI, 2026) builds for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF §§8.6, 9.5 and 14.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection, the only source (preprint and Lean library, unrefereed, read at openai/math commit 25d68c0). Field: mathematics. Personal: sources' author OpenAI, no match with the pull request's author. Fit: the lowest rung is five unmerged roadmaps above the libraries.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; two small corrections and three format notes, none blocking. Every statement, route inequality, Check and worked example of the README was recomputed (table below) and none failed. The citations of PressureLawsAndTaggedPackets and its Parts II–IV, of ArithmeticTensorProductFormulaPartX and of the pinned libraries were opened and hold. The citations of the family's Parts I, II and IV could be checked only against a first design (Part I) and against the filed texts (Parts II and IV): those three roadmaps have no text on main, in an open pull request or in the merge order, which is the point the last repair report settled as not actionable in this package (its F01); I do not raise it again, and it stands under "Not verifiable" and for the human reviewers.

## C01 — "The world rules" is used as a name for WAPI, which the supplier defines as the world rules together with the tag rule

A reader who opens the supplier to see what hypothesis 2.9(d) and 3.14(d) carry finds two different things under the two names. PressureLawsAndTaggedPackets §2.1 (open head) lists the world rules (i)–(ix), then the tag rule, and then defines WAPI as "the conjunction of the world rules and the tag rule at every scene and every prime". The README writes "the world rules WAPI" (Conventions, *Sources and status*, the bullet on deep terms; Scope and ownership, the last "cites" bullet), "The world rules are a deep term of (d)" (2.9, after the route; 3.14, the paragraph "What (d)–(f) do not say"), "the theorem that the world rules hold" (Summary, fourth paragraph) and "with and without the world rules" (Scope and ownership, second and third bullets). The statements themselves say "Under WAPI" and are right; only the prose name is short by the tag rule. The smallest change: write "WAPI (the world rules and the tag rule)" once in the Conventions bullet and "WAPI" in the other places.

## C02 — The comparison paragraph of 2.7 describes a section of ConvexAnalysisAndDuality that no readable text contains

In the "Known" paragraph of 2.7 (and under "Compared only" in the supplier contracts) the README says that the section ActivationOfProjectedProductsPartII adds at the end of ConvexAnalysisAndDuality Layer 1 "gives the statement directly". ConvexAnalysisAndDuality on main has Layer 1 with §§1.1–1.4 and further sections, none on cuts of a convex body by hyperplanes (searched for "cut", "cells P_ε" and "hyperplane"), and Part II has no package text here, so a reader who follows the pointer finds nothing and cannot check what the section "gives". Nothing depends on it: the route of 2.7 is complete without it, as the paragraph says. The smallest change: say that the section is the one Part II's text plans there, with the statement the paragraph already paraphrases, so that the sentence reads as a comparison with a planned section and not with an existing one.

## N01 — In 1.5(c) the order of the quantifiers is not said

"A scalar certificate valid at 1 works at some h, for every family σ of interior slopes" can be read with h independent of σ. The route gives an ε that depends on σ (through the map (s₁, s₂, s₃, u, u′) ↦ s₂·dir(u) + s₃·dir(u′) − s₁·dir(σ_i)), and 1.5(e) needs only one σ. Wording: "for every family σ of interior slopes it works at some h for σ".

## N02 — In step (0) of the route of 3.12(f) the depth t′ is not introduced

"G@0 + exact(t′, wire f) and strike(d, ρ) are feet of τ": t′ occurs nowhere else; "for every real t′" would do.

## N03 — 3.15 compares with sections of other roadmaps that its needs line does not list

Items 1, 5 and 7 of 3.15 name ActivationOfProjectedProductsPartII §4.15(c) and ActivationOfProjectedProductsPartIV §§3.9(e), 3.11 and 3.13; the `*Needs:*` line of 3.15 lists this roadmap's sections only. The comparison states nothing that rests on them beyond their names, so this is form.

## Verified sound

Counts: 0 Lean declarations (the file declares nothing; its docstring and two imports read, both modules exist at the pin); 16 README sections read whole (1.1–1.5, 1.16, 2.6–2.9, 3.10–3.15) with the Conventions, Downstream consumers, Scope and ownership, Exact supplier contracts and References; 11 manuscript locators verified (all of 3.15); 5 library declarations verified in the one library file the cache holds (Leak/Spirit.lean: cap, glow, play, Call.spirit, and the import of ACT/Light and Hop/Light); 37 Checks and convention witnesses recomputed; 91 supplier citations on `*Needs:*` lines tabled below; 17 pinned library names opened.

### Running table of the pass

`Suggested.lean` declares nothing, so the table has README targets only. "II-f §n" and "IV-f §n" mean the filed text of that part of the family, the only text of it readable here.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, digits | 6 ∈ ℤ/8 | 0·1 + 1·2 + 1·4 = 6; read from the top, 0·4 + 1·2 + 1 = 3 | holds | none |
| Conventions, top bit | k = 3 | lift(1) = 4; 4 + 4 = 8 = 0 = lift(0) | holds | none |
| Conventions, knots | N = 2, w = 2, z = 0.3 | knots −1/2, 1/2; tangents 2·(1/2)·0.3 − 1/4 = 0.05 and −0.3 − 1/4 = −0.55 | holds | none |
| Conventions, polar form | ι = ∅ | c₀ = Γ(1)/π⁰ = 1 (supplier §5.10(g)); ∫₁² p⁻² dp = 1/2; supplier §1.2 Check: band (1, 2) has mass 1/2 | holds | none |
| 1.1(a)–(c) | R, W singletons; W = ∅; R = ∅; shared multipliers (wrong model) | load at (r, y): #W·Σ mass ≤ M·Σ mass ≤ q·mass/δ; W = ∅: claim 0 = #R·0·c, needs M ≥ 0 = #W; shared: load #R·#W·Σ mass; column clause P²⁰⁰·#W·#Lane ≤ P²⁰⁰·#Lane·M ≤ #Col; claim(B^(r,W)) = #W·claim(B); select of the repeated certificate returns equal shards, repeats, blocks and (i, r, j) | holds | none |
| 1.2 existence of a good grid | q = 10⁻⁶, P = 10⁶, t = 1; Lane = ∅; general | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸ ≤ 10⁴⁸; (H + U)U = 4·10¹⁸ + 4·10¹² > 4·10¹⁸ ≥ (1 − 3q)(H + U)U ≈ 4·10¹⁸ − 8·10¹²; (i): (1 − q)U ≤ (1 + t)V ⇔ 1 − q ≤ q(1 + t)V; (1 − q)(V + 1) ≤ V ⇔ 1 − q ≤ qV; (ii) P⁹⁶ ≤ (qP)³P¹⁰⁰ = q³P¹⁰³ ≤ q³P²⁰⁰; (iii) (1 − q)(1 − 36q) = 1 − 37q + 36q² ≥ 1 − 50q; (iv) l ≥ (1 − 100q)x₀ − 1 ≥ (1 − 200q)x₀ as 100q·x₀ ≥ 1, q²(1 − 200q) ≥ q³, (1 + load)l ≤ (1 − 50q)(1 + load)x₀ − 1 < m | holds | none |
| 1.2 Check, exponent | ι = ∅ | n = 1: (rad_Y/rad_X)²/t; II-f §14(c) row clause has (R_y/R_x)^(d+2)/t^(d+1), d = 0 | agrees | none |
| 1.3(a) | (H, U, V) = (1, 2, 3), λ = (0, 5); general | kx = 1, kz = 2, left = (0, 2), right = (1, 1); knots 1/4 and 1/3, 1/12 apart ≤ 5/12; slope 1/2; knot_U(a′) − knot_UV(λ₂) = (r/UV)(V/2 − b′ − 1/2), absolute value ≤ (r/UV)(V − 1)/2 < r/(2U); slope = 2((right₁ + 1/2)r/U − r/2) | holds | none |
| 1.3(a), intercept (wrong model: no intercept) | U = 3, r = 1, p = 0.05 | with: 0, −0.0778, −0.1444; without: 0, 0.0333, −0.0333, so the knot 1/3 wins | Check separates | none |
| 1.3(b) | all p, p′ | wX + wY = (1 + t)wX = wZ; centres add; slope·(p − ξ) − i + slope·(p′ − η) + i = slope·(p + p′ − ξ − η) | holds | none |
| 1.3(c) | axis and off-axis | PX: r·w/(2U) < w/(2U); PZ: (1 + t)r·w/(2U) < w/(2V) by (1 + t)V ≤ U; PY: w/(2U) + w/(2V) + t·r·w/(2U) ≤ 3w/(2P), by has half-width 3w/P (II-f §14(c): wy = 6w/P on axes) | holds | none |
| 1.3(d) | chain of the route | left equal ⇒ φX(ν′) ≤ φX(ν) termwise with equality only at ν = ν′; then p + p′ ∈ PZ(ν, j) ∩ PZ(ν″, j) ⇒ kz equal, with right equal ⇒ ν′ = ν″ | holds | none |
| 1.3(e) | clauses of IV-f §9(c) at w = 0 | x: ‖p_∗ − 1‖ ≤ h/2; y: ‖p_∗ − δ‖ ≤ qδ, ‖χ − 1‖ ≤ h/8 ≤ h/2; z: ‖p_∗ − (1 + δ)‖ ≤ h/2 and δ + h/2 ≤ 2q; Wet (II-f §14(d)): rate_X/rate_Y = (rad_Y/rad_X)^(n+1)/t^n = load, l(α + β) = (1 + load)·l·β ≤ m·β, #Lane ≤ q²l | holds | none |
| 1.3(f) | Lane = ∅; ι = ∅; general | keys (HUV)^n_ax; U^n_ax·Π wX = r^n·Π w; (1 − 1000q)(1 − 200q)(1 − q)² ≥ (1 − 1200q)(1 − 2q) ≥ 1 − 1202q ≥ 1 − 10⁴q; ι = ∅: U·wX(∗) = r·h | holds | none |
| 1.4 | no blocks | c·h ≤ 0 with h > 0 gives c ≤ 0 (IV-f §9, Check) | holds | none |
| 1.5(a) | h = 1; h = 0; h < 0 | ℓ − ℓh/2 ≥ ℓ/2 > 0; interior empty for h ≤ 0, and Mom ∩ {0 < −1} = ∅ is a momentum cell by IV-f §10(a) (form f = 0, a = −1 ≠ 0) | holds | none |
| 1.5(b) | K = [−1, 1], ℓ = 1, h = q = 1/10 | exact 0.0707107/0.9975 = 0.070888; lower bound 0.0707107/1.1025 = 0.064137; asked 0.042426; (1 − 4q)(1 + q/2)² = 1 − 3q − 3.75q² − q³ < 1; "offers" is max(e₀, 0) < Λ(interior) (IV-f §9(b)) | holds | none |
| 1.5(c), (d) | cuffs at 1 − δ and δ | sum of verticals within (1 − δ)h/2 + δh/2 = h/2 of 1; ‖χ − w‖ = ‖p_∗ − (1 − δ)‖/δ ≤ wh/2; ‖χ − 1‖ ≤ h/2; Σ_(F_y) rx = (1 − 4q)h·Σ mass ≤ (1 − 4q)h·q·mass(s_Y(y))/δ = q·ry(y) ≤ 4q·ry(y); (1 − 1000q)(1 − 4q) = 1 − 1004q + 4000q² ≥ 1 − 10⁴q; F_y = ∅: chunk (1, 1, 0) is wet with ry > 0 | holds | none |
| 1.16 | ι = ∅, (1, 2); K = [0, 1], d = 1; wrong model: length for mass | 1 − 1/2 = 1/2; mass = (1/2)·[x/√(1 + x²)]₀¹ = 0.353553, value 0.176777; with length 1 the value 1/2 is the whole slab; cuff: (h/ℓ)/(1 − h²/4), 4/3 at ℓ = h = 1 | holds | none |
| 2.6(c), (d) | no wires; ι = ∅ with one input, one multiplier | cap = 0, activation = 0, Light only for c ≤ 0 (a spot on the empty set offers no rate: max(r, 0) < 0 fails); cap = 2·log 2·D/Z; stitch: ρ·activation ≤ −d·cap + p(high(d, ρ)) | holds | none |
| 2.7 | K = [−1, 1], L₁ = [0, 2], L₂ = [−3, −1/2]; no L_z | faces at dir(x): −x, x − 2, x + 1/2, −x − 3; pieces [−1, −1/2], [−1/2, 0], [0, 1]; each faces both; no L_z: {K} | holds | none |
| 2.8, guard | face −p_∗, d > 0; e_i = 0 | dab = (log 2/d)·(−p_∗), value −log 2/d on dir(x); a record at core(0) when e_i = 0 (see the line on the filed text) | holds | none |
| 2.8(c), (d), direction | In and Out of IV-f §16 | In = records of wire_i at core(depth i), Out = records of air_j at core(beat); far is In, near is Out; Radar: H(c + In) + ρ ≤ H(c + Out) | agrees | none |
| 2.8 Check, no wires | chunks (l, m, n) with no slots | l = 0 and n > 0: neither l = m = 1 nor n ≤ q²·0, not wet; n = 0 or (l > 0, m = n = 0): no entries | holds | none |
| 2.9(a) | one edge | raw = f_x·f_y; both orders would give 2·f_x·f_y = 0 | holds | none |
| 2.9(c), (d) | beat = (log 2)/8 | 0.0866434; toll/Z ≤ ρ·act − (credit − toll)/Z ⇔ credit/Z ≤ ρ·act; (beat/D)·c·(D/Z) ≤ credit/Z ≤ (beat/D)·act; value of deep(crew Γ): Σ (depth/D)·mass·log 2·(D/Z) = toll/Z with toll of IV-f §16 | holds | none |
| 3.10(a)–(d) | x = 5 ∈ ℤ/8; 7 ∈ ℤ/9; k = 0; unshifted lift | 2·5 = 2 = 2 + 0; 4·5 = 4 = 0 + 4; 7 = 1 + 2·3, 6 + 6 = 3 = lift(1), 2 + 2 = 1 in ℤ/3; ℤ/N⁰ is the zero ring; 1 + 1 = 2 ≠ 0 in ℤ/8; i > j: N^(k−1+i−j) ≡ 0 modulo N^k | holds | none |
| 3.11(c) | share a; depth d + 1 instead of d + 1/a; ρ > 1 | f_x f_y − g_x g_y = f_x(f − g)_y + (f − g)_x g_y; d + q_∗/a ≥ d + 1; with d + 1: d + a; second term d + p_∗/a with p_∗ ≥ a | holds | none |
| 3.12(d)–(f) | a = 1/2, d = 0, ρ = 1 | (d + D′)H + (d + D′)cap + ρ·act ≤ β + d·cap + 2D′·cap gives ρ·act ≤ β + D′·cap − (d + D′)H; activation ≤ β + 2cap − 2H | holds | none |
| 3.13(b) | k = 3; b = 1/2 and 3/4; a = b | times 6, 4, 2; (time + 2)(1 − b) ≥ (1 − b)·time + 1 ⇔ b ≤ 1/2; at b = 3/4, time = 2: 1 < 1.5; carry: 1 + (1 − b)·time + 2k − (1 − a)·time = 2k + 1 − (b − a)·time | holds | none |
| 3.14(a), (b) | a = b = 1/4, k = 2; (b − a)·2k = 1; ι = ∅, k = 3 | factor 1, loss 8; ρ ∈ [0, 1] by Ready ((b − a)·2k ≤ 1, II-f §15(b)); cap = (3 + 1)·log 2·D/Z; settle at d = 2k and exchange give ρ·act ≤ H(output) + (2k + 1/a)(cap − H(bits)) | holds | none |
| 3.14(c) against the library | Leak/Spirit.lean | play and Call.spirit have the hypotheses of (b), (c): Ready, #I·k ≤ M, live, foot; the range [a, 1 − a] from a ≤ b ≤ 1/2 (OAI26lib lines 57–84) | agrees | none |
| 3.14(e), (f) | F = ℚ(2^(1/3)) | x³ − 2 separable, three roots in ℂ₂; `IsAlgClosed.lift` with `PadicComplex.isAlgClosed`, `PadicComplex.charZero`; IV-f §8(b) has no further hypothesis; supplier Part III §4.9(d) reads "WAPI holds" | holds | none |
| 3.15 items 1–7 | manuscript | Proposition 8.43: activation ≥ (1 − (b − a)(k − 1)/(1 − b))₊·(standalone activation − L/a)/N (OAI26TSF lines 10121–10124); depths (k − i)/(1 − b) (line 10250, p. 206); kN copies (line 10114); hA(1 − A/M) (line 11093); §9.5 from p. 262, the check on p. 264 (lines 13170–13177); U = ⌊(1 + t)S⁴⌋, V = ⌊S⁴⌋, ⌊S⁷⌋ (lines 19418–19440, pp. 389–390); proof ends p. 391 (line 19515) | agree | none |

### Pinned library names

Opened at the pins: `finFunctionFinEquiv` and `finFunctionFinEquiv_apply` (Mathlib/Algebra/BigOperators/Fin.lean; (Fin n → Fin m) ≃ Fin (m ^ n)), `finProdFinEquiv` (Mathlib/Logic/Equiv/Fin/Basic.lean), `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt` (Mathlib/Data/ZMod/Basic.lean), `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `one_add_mul_le_pow` (Mathlib/Algebra/Order/Ring/Pow.lean, −2 ≤ a), `Function.Embedding.nonempty_of_card_le` (Mathlib/Data/Fintype/EquivFin.lean), `IsCompact.eventually_forall_of_forall_eventually` (Mathlib/Topology/Compactness/Compact.lean), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean), `IsAlgClosed.lift` (Mathlib/FieldTheory/IsAlgClosed/Basic.lean), `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply` (TauCeti/Data/ZMod/AddMulEquiv.lean, (a, b) ↦ a + m·b). The two imports of `Suggested.lean` exist. Neither pinned library has activation problems, sectors of slopes, studios, scenes, traces or cabins (searched by object), so no headline is statable and nothing is duplicated; no elaboration was run, the file having no declaration.

### Headline theorems and padding

Headlines: light from certificates (1.1, 1.4, 1.5(e)); calls from a bank (2.9(d), (e)); the activation inequality (3.14(c)–(f)). None is statable at the pins, and the module docstring names each with the carriers it lacks. No declaration, hence no padding.

### Supplier citations

"open head" is the head of the open pull request that adds the roadmap. For ActivationOfProjectedProducts (Part I) the text read is the first design of its board package; for Parts II and IV no README is readable here and the filed text of each part was read at the family section with the same minor number (II-f, IV-f).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones and faces, (b) 0 < mass ≤ 1 and null boundaries, (c) density and polar form, (f) charts |
| 1.1 | ActivationOfProjectedProductsPartII §4.14 | no README readable; filed text only | yes, in the filed text | II-f §14: problems, both certificates, blocks, Wet, knots |
| 1.2 | ActivationOfProjectedProductsPartII §4.14 | no README readable; filed text only | yes, in the filed text | II-f §14: problems, both certificates, blocks, Wet, knots |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones and faces, (b) 0 < mass ≤ 1 and null boundaries, (c) density and polar form, (f) charts |
| 1.3 | ActivationOfProjectedProductsPartII §4.14 | no README readable; filed text only | yes, in the filed text | II-f §14: problems, both certificates, blocks, Wet, knots |
| 1.3 | ActivationOfProjectedProductsPartIV §3.9 | no README readable; filed text only | yes, in the filed text | IV-f §9: tints, spots, facets, prisms, Light |
| 1.3 | ActivationOfProjectedProductsPartIV §3.10 | no README readable; filed text only | yes, in the filed text | IV-f §10: momentum cells (a), box spots (b) |
| 1.4 | ActivationOfProjectedProductsPartII §4.14 | no README readable; filed text only | yes, in the filed text | II-f §14: problems, both certificates, blocks, Wet, knots |
| 1.4 | ActivationOfProjectedProductsPartIV §3.9 | no README readable; filed text only | yes, in the filed text | IV-f §9: tints, spots, facets, prisms, Light |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones and faces, (b) 0 < mass ≤ 1 and null boundaries, (c) density and polar form, (f) charts |
| 1.5 | ActivationOfProjectedProductsPartII §4.14 | no README readable; filed text only | yes, in the filed text | II-f §14: problems, both certificates, blocks, Wet, knots |
| 1.5 | ActivationOfProjectedProductsPartIV §3.9 | no README readable; filed text only | yes, in the filed text | IV-f §9: tints, spots, facets, prisms, Light |
| 1.5 | ActivationOfProjectedProductsPartIV §3.10 | no README readable; filed text only | yes, in the filed text | IV-f §10: momentum cells (a), box spots (b) |
| 1.16 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones and faces, (b) 0 < mass ≤ 1 and null boundaries, (c) density and polar form, (f) charts |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | open head | yes | the fresh sector station on a finite nonempty alphabet |
| 2.6 | ActivationOfProjectedProducts §1.2 | first design of its board package; heading present | yes | charts, sound charts, support, rates; clause (ii) present |
| 2.6 | ActivationOfProjectedProducts §3.7 | first design of its board package; heading present | yes | (c): feet survive retiming, value 0 at depth 0 |
| 2.6 | ActivationOfProjectedProducts §3.8 | first design of its board package; heading present | yes | (a) bids and stitching, (d) live signals, (e) feet |
| 2.6 | ActivationOfProjectedProducts §4.9 | first design of its board package; heading present | yes | (b) start values, (c) liveness on roots, (d) independent parts |
| 2.6 | ActivationOfProjectedProducts §4.11 | first design of its board package; heading present | yes | (a) p = d·H for d ≥ 0, (c) H under functions |
| 2.6 | ActivationOfProjectedProducts §5.12 | first design of its board package; heading present | yes | (c) seats and batches, (d) fresh batches |
| 2.6 | ActivationOfProjectedProducts §5.13 | first design of its board package; heading present | yes | (d) values of rosters |
| 2.6 | ActivationOfProjectedProductsPartII §1.18 | no README readable; filed text only | not checkable | no counterpart in the filed text of Part II (its §6(c) has the statement: type K, e = mass(K)·log #A, height 0) |
| 2.6 | ActivationOfProjectedProductsPartII §2.6 | no README readable; filed text only | yes, in the filed text | II-f §6: studios (a), typed signals and their closure (b) |
| 2.6 | ActivationOfProjectedProductsPartII §3.12 | no README readable; filed text only | yes, in the filed text | II-f §12: proj_J, (b) colorful, (d) additivity, support, agreement |
| 2.6 | ActivationOfProjectedProductsPartIV §3.9 | no README readable; filed text only | yes, in the filed text | IV-f §9: tints, spots, facets, prisms, Light |
| 2.6 | ActivationOfProjectedProductsPartIV §3.13 | no README readable; filed text only | yes, in the filed text | IV-f §13: beacons, beat = (log 2)/8, shine theorem; used by no clause of 2.6 (carried from the filed needs) |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones and faces, (b) 0 < mass ≤ 1 and null boundaries, (c) density and polar form, (f) charts |
| 2.7 | ActivationOfProjectedProductsPartII §3.11 | no README readable; filed text only | yes, in the filed text | II-f §11(a): the three cases of a split |
| 2.7 | ActivationOfProjectedProductsPartII §3.13 | no README readable; filed text only | yes, in the filed text | II-f §13: facing (a), product rule (b), apart families (c) |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.2 | open head | yes | configurations, records, shifts, pull-backs; heading read |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.3 | open head | yes | the cost class; heading read |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | clocks, horizon, reels, trials, stations, labs, kits; label sets finite and nonempty where prices are taken |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones and faces, (b) 0 < mass ≤ 1 and null boundaries, (c) density and polar form, (f) charts |
| 2.8 | ActivationOfProjectedProducts §1.2 | first design of its board package; heading present | yes | charts, sound charts, support, rates; clause (ii) present |
| 2.8 | ActivationOfProjectedProducts §2.4 | first design of its board package; heading present | yes | raw prices on a chart |
| 2.8 | ActivationOfProjectedProducts §3.6 | first design of its board package; heading present | yes | clocks, traces, bills |
| 2.8 | ActivationOfProjectedProducts §3.8 | first design of its board package; heading present | yes | (a) bids and stitching, (d) live signals, (e) feet |
| 2.8 | ActivationOfProjectedProducts §4.10 | first design of its board package; heading present | yes | (a) manifested configurations, (b) value at a mode at most the cold value |
| 2.8 | ActivationOfProjectedProductsPartII §1.1 | no README readable; filed text only | yes, in the filed text | II-f §1: booths (a), offers (c) |
| 2.8 | ActivationOfProjectedProductsPartII §1.2 | no README readable; filed text only | yes, in the filed text | II-f §2: types on a station; clause (a) not read in full |
| 2.8 | ActivationOfProjectedProductsPartII §2.6 | no README readable; filed text only | yes, in the filed text | II-f §6: studios (a), typed signals and their closure (b) |
| 2.8 | ActivationOfProjectedProductsPartIV §3.13 | no README readable; filed text only | yes, in the filed text | IV-f §13: beacons, beat = (log 2)/8, shine theorem |
| 2.8 | ActivationOfProjectedProductsPartIV §4.14 | no README readable; filed text only | yes, in the filed text | IV-f §14: dab forms (a), coasts (c) |
| 2.8 | ActivationOfProjectedProductsPartIV §4.16 | no README readable; filed text only | yes, in the filed text | IV-f §16: cabins on α, Shield, Back, toll, Radar over finite nonempty α |
| 2.9 | PressureLawsAndTaggedPackets §2.1 | open head | yes | WAPI defined there as the world rules with the tag rule (C01) |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes | Definition (b): arena for C at v |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (d): "WAPI holds" |
| 2.9 | ActivationOfProjectedProducts §3.8 | first design of its board package; heading present | yes | (a) bids and stitching, (d) live signals, (e) feet |
| 2.9 | ActivationOfProjectedProducts §4.10 | first design of its board package; heading present | yes | (a) manifested configurations, (b) value at a mode at most the cold value |
| 2.9 | ActivationOfProjectedProducts §5.13 | first design of its board package; heading present | yes | (d) values of rosters |
| 2.9 | ActivationOfProjectedProductsPartII §2.6 | no README readable; filed text only | yes, in the filed text | II-f §6: studios (a), typed signals and their closure (b) |
| 2.9 | ActivationOfProjectedProductsPartII §2.8 | no README readable; filed text only | yes, in the filed text | II-f §8: realms, the six rules, held signals |
| 2.9 | ActivationOfProjectedProductsPartII §2.9 | no README readable; filed text only | yes, in the filed text | II-f §9: free deductions |
| 2.9 | ActivationOfProjectedProductsPartII §3.12 | no README readable; filed text only | yes, in the filed text | II-f §12: proj_J, (b) colorful, (d) additivity, support, agreement |
| 2.9 | ActivationOfProjectedProductsPartII §3.13 | no README readable; filed text only | yes, in the filed text | II-f §13: facing (a), product rule (b), apart families (c) |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | no README readable; filed text only | yes, in the filed text | II-f §14: problems, both certificates, blocks, Wet, knots |
| 2.9 | ActivationOfProjectedProductsPartIV §1.1 | no README readable; filed text only | yes, in the filed text | IV-f §1(d): the bank class |
| 2.9 | ActivationOfProjectedProductsPartIV §1.2 | no README readable; filed text only | yes, in the filed text | IV-f §2: chords |
| 2.9 | ActivationOfProjectedProductsPartIV §3.13 | no README readable; filed text only | yes, in the filed text | IV-f §13: beacons, beat = (log 2)/8, shine theorem |
| 2.9 | ActivationOfProjectedProductsPartIV §4.14 | no README readable; filed text only | yes, in the filed text | IV-f §14: dab forms (a), coasts (c) |
| 2.9 | ActivationOfProjectedProductsPartIV §4.16 | no README readable; filed text only | yes, in the filed text | IV-f §16: cabins on α, Shield, Back, toll, Radar over finite nonempty α |
| 2.9 | ActivationOfProjectedProductsPartIV §4.17 | no README readable; filed text only | yes, in the filed text | IV-f §17: the radar theorem under WAPI |
| 3.11 | ActivationOfProjectedProducts §3.8 | first design of its board package; heading present | yes | (a) bids and stitching, (d) live signals, (e) feet |
| 3.11 | ActivationOfProjectedProductsPartII §2.6 | no README readable; filed text only | yes, in the filed text | II-f §6: studios (a), typed signals and their closure (b) |
| 3.11 | ActivationOfProjectedProductsPartII §2.8 | no README readable; filed text only | yes, in the filed text | II-f §8: realms, the six rules, held signals |
| 3.11 | ActivationOfProjectedProductsPartII §2.9 | no README readable; filed text only | yes, in the filed text | II-f §9: free deductions |
| 3.11 | ActivationOfProjectedProductsPartII §3.12 | no README readable; filed text only | yes, in the filed text | II-f §12: proj_J, (b) colorful, (d) additivity, support, agreement |
| 3.11 | ActivationOfProjectedProductsPartII §3.13 | no README readable; filed text only | yes, in the filed text | II-f §13: facing (a), product rule (b), apart families (c) |
| 3.11 | ActivationOfProjectedProductsPartII §4.16 | no README readable; filed text only | yes, in the filed text | II-f §16: cheap (a), sums and liveness (b), pads (c), depth rule (e) |
| 3.12 | ActivationOfProjectedProducts §3.7 | first design of its board package; heading present | yes | (c): feet survive retiming, value 0 at depth 0 |
| 3.12 | ActivationOfProjectedProducts §3.8 | first design of its board package; heading present | yes | (a) bids and stitching, (d) live signals, (e) feet |
| 3.12 | ActivationOfProjectedProducts §4.9 | first design of its board package; heading present | yes | (b) start values, (c) liveness on roots, (d) independent parts |
| 3.12 | ActivationOfProjectedProducts §4.11 | first design of its board package; heading present | yes | (a) p = d·H for d ≥ 0, (c) H under functions |
| 3.12 | ActivationOfProjectedProductsPartII §2.9 | no README readable; filed text only | yes, in the filed text | II-f §9: free deductions |
| 3.13 | ActivationOfProjectedProducts §3.8 | first design of its board package; heading present | yes | (a) bids and stitching, (d) live signals, (e) feet |
| 3.13 | ActivationOfProjectedProducts §4.11 | first design of its board package; heading present | yes | (a) p = d·H for d ≥ 0, (c) H under functions |
| 3.13 | ActivationOfProjectedProductsPartII §2.9 | no README readable; filed text only | yes, in the filed text | II-f §9: free deductions |
| 3.13 | ActivationOfProjectedProductsPartII §3.12 | no README readable; filed text only | yes, in the filed text | II-f §12: proj_J, (b) colorful, (d) additivity, support, agreement |
| 3.13 | ActivationOfProjectedProductsPartII §4.15 | no README readable; filed text only | yes, in the filed text | II-f §15: outputs, xCap, yCap, Ready, the inequality |
| 3.13 | ActivationOfProjectedProductsPartII §4.16 | no README readable; filed text only | yes, in the filed text | II-f §16: cheap (a), sums and liveness (b), pads (c), depth rule (e) |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | open head | yes | WAPI defined there as the world rules with the tag rule (C01) |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.13 | open head | yes | (e): modular prices of a scene |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes | Definition (b): arena for C at v |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (d): "WAPI holds" |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | open head | yes | recalls PressureLawsAndTaggedPacketsPartII §1.13(e) |
| 3.14 | ActivationOfProjectedProducts §3.8 | first design of its board package; heading present | yes | (a) bids and stitching, (d) live signals, (e) feet |
| 3.14 | ActivationOfProjectedProductsPartII §4.15 | no README readable; filed text only | yes, in the filed text | II-f §15: outputs, xCap, yCap, Ready, the inequality |
| 3.14 | ActivationOfProjectedProductsPartII §4.16 | no README readable; filed text only | yes, in the filed text | II-f §16: cheap (a), sums and liveness (b), pads (c), depth rule (e) |
| 3.14 | ActivationOfProjectedProductsPartIV §1.1 | no README readable; filed text only | yes, in the filed text | IV-f §1(d): the bank class |
| 3.14 | ActivationOfProjectedProductsPartIV §2.8 | no README readable; filed text only | yes, in the filed text | IV-f §8(b): costs with bank arenas at every prime and embedding |

### Dependency check

```
depcheck: 112 roadmaps, 511 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

### Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 0a9b0c94ceb4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Supplier additions, ownership, policy

- The one planned statement (the Λ-mass of a sector between two levels) is written as 1.16 of this roadmap, with the sentence that it belongs in PressureLawsAndTaggedPacketsPartIV Layer 5; that roadmap is an open pull request, so this is the place the rules give it. It is not stated already: PressureLawsAndTaggedPacketsPartIV §5.10 has the polar form and no mass of a truncated cone, PressureLawsAndTaggedPackets §1.2 the whole slab (1/a − 1/b), and the family's Part IV (IV-f §14(b)) the first moment. No `gap:` token and no "must provide" line remain in the README; the plan's one entry has its record.
- Ownership against open work, by object: "activation inequality", "scalar certificate", meshing of a sector and trays occur in no roadmap on main or open pull request; `finFunctionFinEquiv` is used by RankTestsAndBlockApproximation, BooleanCircuitsAndBitArithmetic §4.1 and NoPatchRuleByDiagonalizationPartV for binary numerals, none stating the digits of ℤ/N^k with lift, scale and low. The compared sections exist and say what 2.7 and 3.10 report of them (ScatteringDiagrams §1.1: rational functionals; TuttePolynomialAndArrangements §3.1: regions as components of the complement; BooleanCircuitsAndBitArithmetic §4.1: the numeral bijection onto [0, 2^n)).
- Policy: the pull request changes only the package folder; no `lemma`, no `set_option`, no machine path, no pull-request number and no line number of a source or library file in the README or the Lean file; every section has locators and a status.

Filed text: 15 sections and the four preamble paragraphs compared; departures: none. Three places differ and are no departure by the rules: the remark of §8 (board issue 41539) that the guard "has no record at core(0)" is not carried, and it is false as filed (for e_i = 0, which the radar allows, the record of wire_i sits at core(−0) = core(0)); the citations of ConvexAnalysisAndDuality in §7 and of BooleanCircuitsAndBitArithmetic in §10 stand in the "Known" paragraphs and under "Compared only" rather than on the `*Needs:*` lines, the filed routes using neither; the filed citation of Part II §6(c) for the fresh sector station follows that text to Part II §1.18. 1.16, 2.9(e), 3.10(d), 3.14(e) and 3.14(f) are additions, each checked above.

Source independence: 8 passages compared with 2 sources (3.15 items 1, 2, 5, 6, 7 and the sentence on Definition 8.41 with OAI26TSF; the routes of 3.14(a), (b) with the docstrings of OAI26lib Leak/Spirit.lean), none shared; largest share OAI26lib, 15 of 16 locator lines; contents compared with OAI26TSF (§§8.6, 9.5, 14.2 against Layers 1–3): independent; the file tree of OAI26lib could not be read beyond one file, so the arrangement was not compared with it.

Research link: The activation inequality is one field of the data of the formal assemblies that the OpenAI Math Release collection (OpenAI, 2026) builds for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; README Summary and OAI26TSF §§8.6, 9.5 and 14.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the OpenAI collection, the only source (preprint and Lean library, unrefereed, read at openai/math commit 25d68c0). Field: mathematics. Personal: sources' author OpenAI, no match with the pull request's author. Fit: the lowest rung is five unmerged roadmaps above the libraries.

## Not verifiable

- The citations of ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV (50 rows of the table): neither has a README on main, in an open pull request or in this checkout, and neither is in the merge order. The statements used were compared with the filed texts of those parts and agree; the section ids with their layer prefix (2.6, 4.14, 3.9, …) and the section 1.18 of Part II, which has no counterpart in its filed text, could not be checked.
- The citations of ActivationOfProjectedProducts (23 rows): checked against the first design of its board package, where every cited heading and clause exists; later revisions of that design were not readable.
- The library locators other than Leak/Spirit.lean (the declarations named in the Locators lines of 1.1–1.5, 2.6–2.9, 3.10–3.13 and AX/Spirit.lean, AX/Hospitality.lean): the cache holds one file of OAI26lib. The statuses "proved in the collection's Lean development" are carried as filed.
- The claims about the downstream roadmap SimultaneousArithmeticRealization and its Parts III and V: only their filed texts are readable; they name this roadmap's §14(d), as the README says.

## Source issues

- none

## For the human reviewers

- **Merge order.** Parts I, II and IV of the family, cited on 13 `*Needs:*` lines, are on no branch the checks read and are absent from the merge order; this roadmap can merge only after them. The last repair report records the same.
- **Not tested.** OAI26lib has the largest share of the locators (15 of 16 locator lines); only Leak/Spirit.lean is cached. The roadmap's layers group its folders (ACT and Hop; Relay; Leak) and its sections its files; arrangement and wording were not compared with it.
- **Licence.** Both sources are machine-written, unrefereed and Apache-2.0 (sources manifest, version notes); the library has no declaration for 3.14(d)–(f), which the README says are compositions written here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "db3a690d637944d85383f59161f6b1d9913908c5", "job": "RT-ActivationOfProjectedProductsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
