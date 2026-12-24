# DESIGN-SimultaneousArithmeticRealizationPartII

Design of SimultaneousArithmeticRealizationPartII: `packages/SimultaneousArithmeticRealizationPartII/design/README.md`, `design/plan.json` (70 targets in six layers, one gap entry) and `sources.toml` (two entries, `cited_for` updated to the README ids).

## What the design covers

- **All 22 filed sections** are carried, each as the section whose minor id is the filed number (the triage's recommended scheme, G1): §§1–2 → 1.1–1.2, §§3–5 → 2.3–2.5, §§6–9 → 3.6–3.9, §§10–13 → 4.10–4.13, §§14–17 → 5.14–5.17, §§18–22 → 6.18–6.22. The comparison §23 becomes the section "Comparison with the manuscript" after the layers (the PressureLawsAndTaggedPacketsPartV practice). Conventions carry the table from filed § to README id; filed clause letters are kept.
- **New, from the triage**: 1.1(f) (G7: Grading gives a good flow; hence the kit of every kit with traffic, and of a rolling theater, has a good flow) and 4.13(d) (G8: Forward(a, s^8·vol a) for every shape, Active(a, 2·vol(a)/N) for vol a ≤ H²; the filed 4.13(b), (c) are derived from it in the route).
- **New, from the backward chaining**: 2.24, the fresh desk of every kit (e = log #α, height 0). The filed null pile (§5(b)) is defined for every theater, with no traffic, but its filed citation (PL §5(b), i.e. PressureLawsAndTaggedPackets §2.3) gives fresh desks only under Grading. The library has the statement for every kit (DT/Grading.lean, Kit.fresh_desk, which `Gate/Ord/Pile.lean`'s nil uses); PressureLawsAndTaggedPacketsPartIV, the owner of kits, states it only inside its Grading route, and it is an open pull request, so the statement is planned here in a section of its own (gap `fresh-desk-every-kit`, supplier this roadmap, section 2.24) that says where it belongs.
- **Triage rulings applied**: G3 (traffic cited from PressureLawsAndTaggedPacketsPartIV §2.2, which defines Inlet, residual, flight and Traffic; "estate gives traffic" from its §2.3(a)); G4 fallback (PressureLawsAndTaggedPacketsPartIV states neither the merged-desk laws nor the reel-price laws, so 2.4(a), (c) are stated here, T2, and owned here); G5 (5.15(c) is a list of citations of ActivationOfProjectedProductsPartII §§3.12(d), 4.16(d), 3.13(c); 3.6(e) stays here; the openness of fresh sector stations is ActivationOfProjectedProductsPartII §4.16(c), whose filed text states it, PressureLawsAndTaggedPacketsPartIV §5.11 giving the station); G6 (packets: the definition of SimultaneousArithmeticRealization §3.12(b), read for every flow, with no third definition); G10 (one sentence: no statement uses that K is Galois); G11 (Conventions list the symbol choices and homonyms); G13 (statuses as filed; every scale inequality of a T1 route written out); G14 (manuscript cited by printed number and page, never by lines of build/main.tex; checked in the extraction: Definitions 8.5, 8.6 p. 169; 8.55, 8.56 and 8.7.2 p. 220; 8.61, 8.62, 8.63 p. 222; Theorem 8.64 p. 223; 8.7.5 p. 224; Theorem 9.27 p. 260; 9.29, 9.30 p. 262; the two passages p. 265, the third p. 266; Theorem 14.4 p. 391; 14.3.1 p. 392; "Bounding the rank…" p. 393; 14.3.2 and "Comparing the two compositions…" p. 394; 14.3.4 p. 395; OAI26TSF lines 8346, 8371, 10981, 10986, 10997, 11061, 11094, 11100, 11110, 11166, 12961, 13043, 13046, 13198, 13215, 13260, 19527, 19566, 19609, 19646, 19653, 19741).
- **G9 (optional generality)** was not adopted: ActivationOfProjectedProductsPartII and ActivationOfProjectedProducts have no design yet, so neither beams over ℤ/m nor the sum τ ⊕ σ of traces exist to cite.

### Symbol choices (G11)

Tables are 𝒯 (𝒯_a, …, 𝒯_d in 6.22); feet are A, B (3.6), U, U′ (3.7, 3.8, 4.11, 4.12, 5.14), A (5.17), Γ (frames); a kit is 𝒦; the repeat bound of Ready is Θ; the slack of Safe and of (grade) is η; the dial's ε, δ keep Part I's letters (the filed text spells them eps, delta); the hop problem is Hop(a); m copies in 2.4(c); r₀ in the route of 1.1(f).

## Library files read (OAI26lib at commit 25d68c0)

Fetched through the sources service, author-page class, without adding manifest entries (they are files of the one entry OAI26lib): Gate/Ord/Pile.lean, Flow/Pack.lean, Flow/Raw.lean, Gate/Wave/Festival.lean, Gate/Move/Free.lean, Gate/Song/Band.lean, Gate/Song/Echo.lean, Gate/Song/Response.lean, DT/Grading.lean, Gate/Ord/Family.lean, Gate/Ord/Lift.lean, Gate/Ord/Copy.lean, Gate/Drum/Return.lean, Gate/Cert/Use.lean, Gate/Hop/Cert.lean, Gate/Move/Thrust.lean, Gate/Wave/Basic.lean, Gate/Song/Gear.lean, Gate/Song/Center.lean, Gate/Song/Track.lean, Flow/Pi.lean, Gate/Lesson/Wings.lean, Gate/Cert/Common.lean, and the cached Gate/Move/Machine.lean. Checked against the filed statements:
- Flow/Raw.lean: Packet (desk, injective signal) and Good (fresh, pack, grade with the Grade structure: kernel packet, block packet on I → A, the budget inequality) match 1.1(c)–(d) exactly.
- DT/Grading.lean line 79: fresh_desk for every kit (section variable k, no traffic); line 223: Traffic.grading builds Grading from traffic with fresh := k.fresh_desk.
- Gate/Ord/Pile.lean: nil uses t.kit.fresh_desk on Unit with the zero signal; nil_ht from fresh_desk's height clause; copy_e, copy_ht use u.E, u.Z (E(s) = size·E(r)); Theater.Rolling = traffic plus e ≤ vol.
- Gate/Move/Thrust.lean: strokes = [(1 − s^10)v, (1 + s^10)v]; stroke_eq is the inequality d + b ≤ (d + (|d| + |b|)s^8)(1 − q) + (b/v)q; pass_fee gives the fee (|d| + |b|)·(s^8·vol a) with no hypothesis on vol a (so G8(i) holds for every shape).
- Gate/Move/Free.lean: loop_high needs vol a ≤ H² (through warmHop) and uses (2s² + 12v)·vol a ≤ vol a/N; pass_high gives 2·(vol a/N).
- Gate/Move/Machine.lean: Works has exactly the eleven clauses typed_pi, typed_map, capacity, dummy_rate, dummy_ht, dummy_typed, fuel_ht, translate, symmetry, known, linearity; forward assumes vol ≤ H and passes through pass_fee; active assumes the activation inequality and vol ≤ H and derives vol ≤ H² first.
- Gate/Wave/Festival.lean: fan, fan_output (entries of a Ready table forced to 1), festival with exactly the hypotheses of 5.17(b) (Hw at {root x} for seats off roots τ).

## Adversarial pass

Scale facts used: s ≤ 10^−6, ε ≤ s^(10^6), H ≤ s^(−1/10^4), G² ≤ H, N ≥ G^10000. Numbers like "10^(−11.9994)" are s^(2 − 10^(−4)) at s = 10^−6, the largest admissible s; every inequality below only improves as s decreases.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) budgets | empty context; point(a); prod of single d and single d′ | h(∅) = 0; h(point) = 0; h = ht d + ht d′; heights ≥ 0 under the flow laws so every budget ≥ 0 | holds | none |
| 1.1(b) preorder | x = point(a); x vs 0 for the fresh deck on 2 points | ent(map(point a, φ) + z) = ent(push(z, ·+φ(a))) = ent z, so point(a) ≤ x; x ≤ point(a) forces ent x ≤ 0, while the fresh deck has ent log 2 ≈ 0.693 | asymmetric, nontrivial | Check added |
| 1.1(c) packet decks | injective σ versus a constant signal | ent(mk(single d, 0, σ)) = ent(id) = e(d) for σ injective; for a constant signal ent = 0 ≠ e(d) when e(d) > 0 | injectivity needed for ent = e | none |
| 1.1(d) (grade) | f constant; f = id | constant: ent f = 0, e(q) = e(d), e(y) = 0, rebate Σ w_v(d_v·0 − Q(v, 0, exact(d_v, const))) = 0; id: e(q) = 0, ent(f∘σ_q) = ent(σ_q) = e(q) = 0 | consistent | none |
| 1.1(e) packing | #S = 1; abelian A needed for p̄ ≤ x | deck point(a), ent 0 = log 1; ≤ is defined only over abelian groups | second claim scoped to abelian A | scoped "for an abelian group A" |
| 1.1(e) first inequality | x = 0; y = 0 | x = 0: both sides ent(b + map(y, φ)) up to ent y − ent y + δ(y) ≥ 0; y = 0: ent(b + map(x, φ)) ≤ ent b + ent x, subadditivity (PressureLawsAndTaggedPacketsPartV §1.2(d)) | holds | none |
| 1.1(e) third inequality | φ = ψ; x = 0 | antidiagonal term map(x, 0) = 0, sides differ by 5δ(x) ≥ 0; x = 0 gives 0 ≤ 0 | holds | Check added |
| 1.1(f)(i) Grading ⇒ good | the three clauses against PressureLawsAndTaggedPackets §2.3 at the #7656 head | (grade): ht_q + r₀ + rebate ≤ liquid(exact(0, f)) ≤ liquid(0) = ht_d (ticket clause, exact(0, f) ≤ 0 + exact(0, id)); ht_y ≤ #I(r₀ + η) ⇒ ht_y/#I ≤ r₀ + η; total ≤ ht_d + η. (pack): ht_x ≤ Σ liquid_i(0) = h(c), ht_y ≤ ht_x. (fresh): desk with e = log #α, ht 0, signal id | holds, T1 | none |
| 1.1(f)(ii) | kits with traffic; with an estate | PressureLawsAndTaggedPacketsPartIV §2.3(a) states traffic ⇒ Grading and, under WAPI, estate ⇒ traffic | holds | "under WAPI" stated (estates are defined under WAPI) |
| 1.2(c), (d) products, blocks | I = ∅; I = a point; #I = 2 with ent x = log 2 | Πx = 0 with ent 0 = 0·ent x and budget 0; Πx ≅ x; ent(block) = 2 log 2 ≈ 1.386 against the diagonal push, log 2 | holds; block ≠ diagonal | Checks added |
| 2.3(a) common lifts | sizes 2 and 3; the empty family of lifts | fiber 2·3 = 6, E multiplies by 6 directly and as 3·(2·E(r)); empty family: Π over ∅ is a point, v = one(r) | holds | Check added |
| 2.3(b) E, Z | E(r) = n·#(r × rows)·W (SimultaneousArithmeticRealization filed §9) | E(s) = n·#I_u·#(r × rows)·W = size(u)·E(r); Z = n·E | holds | route cites the formula |
| 2.3(c) copies | u = one(r); x the deck of a packet on S with e = log #S | copy = x; ent(copy) = size(u)·log #S = log #(S^size(u)), the log of the support size; the diagonal gives log #S | holds | Check added |
| 2.4 joint packets | I a point; I empty | ⊗x ≈ x̄; empty family: Π = 0, ht(⊗) ≤ 0 and ≥ 0, so 0 | holds | Checks added |
| 2.24 fresh desks | α a point | e = log 1 = 0, ht 0 | holds; needed by 2.5(b) | section added (gap) |
| 2.5(b) null pile | a theater whose kit has no traffic | PressureLawsAndTaggedPackets §2.3 gives a fresh desk only under Grading; DT/Grading.lean fresh_desk gives it for every kit | filed citation does not cover the no-traffic case | 2.24 cited; PL §2.3 named for the traffic case |
| 2.5(c) copies of piles | rates and heights | e(copy) = size·e(d_x)/(size·E(r)) = e(x); ht(copy) ≤ size·ht(d_x)/(size·Z(r)) = ht(x) | holds | Check added |
| 3.6(c) wings | s = ∅ | wings(A, ∅) = A, τ + ∅ = τ, Hw = H_τ | holds | Check added |
| 3.6(a) fresh seat | seat of the fresh desk on a point | rate 0: H_(τ+{w})(A + w@0; (f, w)) = H_τ(A; f) | holds | Check added |
| 3.7(a) constants | activation inequality of ActivationOfProjectedProductsPartII filed §15(c) with g = w | xCap + yCap − (H_τ(U; f) + yCap) = xCap − H_τ(U; f) | holds | none |
| 3.7(b) Safe(a, b, 0, 0, 2b) | b = q = 1/2; b = q = 0.6; a = b = 0; η = 0 at q = 0.1; a > b | (1 + 1)(0.5) = 1 ≥ 1 (equality); (2.2)(0.4) = 0.88 < 1 (fails); 1 ≤ 1 and −1 ≤ −1; 1 ≤ 0.9 fails; a > b: empty interval, Safe vacuous | b ≤ 1/2 needed; η > 0 needed for a > 0 | Checks added (the η = 0 Check first said "only when a = b = 0", corrected to "[a, b] ⊆ {0}") |
| 3.7(c) | err with η = 2b | 3η·xCap = 6b·xCap | holds | none |
| 3.8(b) warm ⇒ Ready, value | ℓ = 0, μ = s²; ℓ = 1; ℓ = 2 | 3πk ≤ 3·s^(10^6)·s^(−2·10^(−4)) ≤ s²; val = (1 − s²)xCap (equality); ask = 0, val = 0 ≥ −s²·xCap; (1 − μ)(1 − 2) = −1 + μ ≥ −1 − s² | holds for every ℓ ≥ 0 | Checks added |
| 3.8(c) factor | a = π/2 | 2k + 1/a = 2k + 2/π (not 2k + π/2) | holds | Check added |
| 3.9(a) mixed point | worst case of each term | (1 − s^5)span/2 + s^5·span/10 + s^5·span/10 = span/2 − 3s^5·span/10 < span/2; ε·s^100/2 < s^5·ε/10 ≤ s^5·span/10; 10Mε² ≤ s^5·ε/10 ⇐ 100εM ≤ s^5 (F4: εM ≤ M^(−9999) ≤ s^(9999000)) | holds | Check (direction of the mix) added |
| 3.9(b) load and claim | 2H²ε³ vs s^18; s³ + 10^4·s^10 vs s² at s = 10^−6 | 2·s^(3·10^6 − 2·10^(−4)) ≤ s^18; 10^−18 + 10^−56 ≤ 10^−12 | holds | none |
| 3.9(c) count | #(D × rows)·hits | ≤ s^(−1)·2N·s^(−8), 2N ≤ 2s^(−10^(−4)) ≤ s^(−1), total ≤ s^(−10) | holds | none |
| 3.9(d) Bis and fee | 1/s integral; s^(−4) not integral; the constants | #Bis = s^(−4); ⌊x⌋ + 1 < x + 1 ≤ 2x; #Bis·k ≤ 2s^(−4)·s^(−2·10^(−4)) ≤ s^(−8); s²G² ≤ s^(2 − 2·10^(−4)) ≤ s/2; 2H² + 2kH²δ ≤ 2s^(−2·10^(−4)) + tiny ≤ s^(−3)/2 ≤ #Bis·s/2 | holds | Check corrected (an example claimed 4.2·10^28 non-integral; replaced) |
| 3.9(e) capacities | empty shape | W(a) = ∅, vol a = 0, xCap = 0 | holds | Check added |
| 4.10(a) wire coefficients | e = id; a colour-changing map | cf_id = identity matrix; a map with nonzero cf across colours is not in Hom | holds | Checks added |
| 4.11(c) strokes | q = v(1 ± s^10); d = 1, b = 0; d = −1, b = 0; q = v, d = 0, b = 1; delay v instead of 1/v | (1 + s^8)(1 − q) ≥ 1 + s^8/2 − s^16/2 ≥ 1; −(1 − s^8)(1 − q) ≥ −1; 1 ≤ s^8(1 − v) + 1; with depth b·v: s^8(1 − v) + v² < 1 | holds; delay 1/v pinned | convention Check added |
| 4.12(b) constants | 14s² vs 1/N | 14·10^(−11.9994) ≈ 1.4·10^(−11) ≤ 1 and N ≤ H ≤ s^(−10^(−4)) | holds | Check added |
| 4.13 fees | vol a ≤ H; empty shape | s^8·H² ≤ s^(8 − 2·10^(−4)) ≤ 1; 2G^64 ≤ G^10000 ≤ N; empty shape fees 0 < dust | holds | Check added |
| 4.13(d) G8(i) | vol a arbitrary | pass_fee has no hypothesis on vol a | Forward(a, s^8·vol a) for every a | none |
| 5.14(c) table fee | d = e; c = d − 2δ|d − e| | fee 0 at d = e; d − q(d − e) ≥ d − 2δ|d − e| on [0, 2δ]; 2δG²|d − e| ≤ Hδ|d − e|; leak ≤ s^(−10^(−4))·s^(10^6 + 20) ≤ s^5 | holds | Check added |
| 5.15(b) routed sums | V₁ = V₂ = V, w = c = 1 | left side 2·beam vs c·beam = beam | interior-disjointness needed | Check added |
| 5.16 algebra | −𝒯; identity scalar | O_𝒯 + O_(−𝒯) = O_0 = 0; post(id, 𝒯) = 𝒯 | holds | Checks added |
| 5.17 festival | L ≥ 1; fan sizes | trivial for L ≥ 1, ρ ≥ 0; #Bis·#(r × rows)·#(slots × D) = #r·#Bis·#(slots × D × rows) | holds | Checks added |
| 6.18 tracks | x ≡ y; s ⊲_d 0 | H(x − y) = H(0) = 0 for x ≡ y; s ⊲_d 0 forces H(s) ≤ d; 0 ⊲_0 s | pseudometric; listening asymmetric | Checks added |
| 6.19(c) crossing cost | Φ = Ψ | H(0) = 0 ≤ 3s³·vol a + 2d | holds | Check added; a Check on J = K dropped (it rested on an unverified transparency fact) |
| 6.20(a) slopes | fuel vs cell slopes; centre hop(i) instead of hop(i)/v | ratio ≥ s^(−10^6 + 10^(−5))/2; undivided centre has slope 2ε/s^100 ≤ 2 ≤ 2d | separation needs the division by v | Check added |
| 6.20(d) square identity | Square(𝒯, 𝒯′, 𝒯, 𝒯′); zero tables | SimultaneousArithmeticRealization filed §2(c): the second Vote is at (z, x, y, v), labels exchanged, so equal pairs need symmetric votes; Square(0, 0, 0, 0) with c = 0 | a first-draft Check claiming Square(𝒯, 𝒯′, 𝒯, 𝒯′) always holds was false | Check replaced by the label-exchange witness and the zero case |
| 6.21(c), (d) constants | 3sG² + 4s³; s^5 + s² vs 1/H | 3·10^(−5.9988) + 4·10^(−18) < 1; 2s² ≤ s^(10^(−4)) ≤ 1/H | holds | Check added |
| 6.22(a) render fee | the four columns | s^5 + s^5 + 2s^5 + 2s^5 = 6s^5; lines p = ua x etc. give zero syndromes | holds | Checks added |

Other points of the pass:
- **Context.** Every statement needing a standing hypothesis carries it in its sentence: the activation inequality in 3.7, 3.8(c), 4.12(b), 4.13(c)–(d), 5.17(b); vol a ≤ H² in 3.9(b), 4.12(b), 4.13(d); traffic for the carrying clause of 2.4(b) and for rolling; Ready in 3.7, 3.9(c), 5.17.
- **Generality.** 1.1 is stated for every flow, 1.1(f) for every setup with Grading, 2.24 for every kit; 3.7 for every studio; G8(i) for every shape. No statement is narrowed below the library's.
- **Interfaces.** The filed "the reverse estimate for this machine" is SimultaneousFeasibilityOfPricesPartIII's theorem and is named in prose only (G8).
- **Duplication by object.** Mathlib at the pin has `Equiv.piSplitAt` (`Mathlib/Logic/Equiv/Prod.lean:510`), `Nat.le_ceil` and `Nat.ceil_lt_add_one` (`Mathlib/Algebra/Order/Floor/Semiring.lean:179, 357`), `Equiv.prodAssoc` (`Mathlib/Logic/Equiv/Prod.lean:116`); none of the roadmap's objects (decks, flows, traces, signals of studios) is in Mathlib or the pinned Tau Ceti (Tau Ceti's "deck" is a deck transformation).
- **Two filed citations read as this part's own.** In the filed route of §11(b), "(AP-II §16(d), §10(b))", the §10(b) is this part's (ears; the filed Needs of §11 lists §§9–10 and no AP-II §10); in §16(a), "AP-II §16(d), §15(c)", the §15(c) is this part's (the filed Needs list §§14–15 and no AP-II §15). The README cites 4.10(b) and 5.15(c).

## Notions moved down from later roadmaps

None. Every supplier is earlier than this roadmap or not yet in the merge order; no later roadmap owns a notion this one needs.

## Proposed Part IIs and requests to other designs

- **PressureLawsAndTaggedPacketsPartIV** (open pull request): a "calculus of reels" clause would hold the laws this roadmap owns as 2.4(a), (c) and 2.24 (merged desks of every kit, cold prices of products, flights and factory outputs, the fresh desk of every kit). Per the triage's G4 they are owned here; a later revision of PressureLawsAndTaggedPacketsPartIV should cite them, not state them again.
- **SimultaneousArithmeticRealization (Part I)**, not yet designed: (G6) state packets of SimultaneousArithmeticRealization §3.12(b) for every flow, rate and height for the kit's flow, since 1.1(c) reads the definition for every flow; (G10) separate the Galois condition from theaters if possible; (G12) its mentions of this part (good flows, frames, the machine and table operator) must stay prose, as a *Needs:* line would be a cycle.
- **SimultaneousArithmeticRealizationPartIII, PartIV, PartV** (targets): their citations of "the traffic of a kit (Part II §4(b))", "the traffic that Part II §4(b) defines" and "which the estate has (Part II §4(b))" move to PressureLawsAndTaggedPacketsPartIV §2.2 (traffic) and §2.3(a) (an estate gives traffic); their citations of §4(b) for joint packets and carrying stay (2.4(b)). Their citations of this part by filed number map to the minor ids above.
- **ActivationOfProjectedProductsPartII** (target): its triage lists only §15 and §15(c) for this part; this design cites its filed §§1, 2, 6, 8, 9, 12–16 (ids 1.1, 1.2, 2.6, 2.8, 2.9, 3.12, 3.13, 4.14–4.16), and its §16(c) as the owner of the openness of fresh sector stations at mass(K)·log #A·D/Z.

## Gaps

One entry in `plan.json`: `fresh-desk-every-kit` (needed by 2.5(b)); supplier this roadmap, section 2.24 of Layer 2. It belongs with the kits of PressureLawsAndTaggedPacketsPartIV §2.2, which is an open pull request, so it is planned here, as the brief asks. The section says where it belongs.

## Sources

- OAI26TSF and OAI26lib, both certified in `sources.toml` (author-page, Apache-2.0). Every source needed was readable; no `needs-references.toml` was written.
- The OAI26lib manifest locator now names Flow/Raw.lean as restated (its Packet and Good are 1.1(c)–(d)) and drops DT/Estate.lean, which the README no longer cites (estate ⇒ traffic is cited from PressureLawsAndTaggedPacketsPartIV §2.3(a)).
- **Statements new with the collection.** The README cites no classical text: every object (flows, decks, packets, kits, traces, studios, beams, theaters, the translator, the table operator) and every statement of Layers 1–6 is the collection's own, from OAI26TSF and its library OAI26lib. The Shannon counterparts are cited to EntropyAndSourceCoding §1.1 and ProbabilisticAndMetricNumberTheory §5.1a on main, for comparison only.

## Dependency check

```
candidate: SimultaneousArithmeticRealizationPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 494 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf)
sections: 114 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 114 findings are `UNRESOLVED: … <Roadmap> §x.y: no roadmap has that name`, for roadmaps that are board texts only (neither on main nor in an open pull request). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line; every citation of PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV resolves at its head.

| Roadmap (board text only) | Lines | Distinct ids cited |
| --- | --- | --- |
| ActivationOfProjectedProductsPartII | 43 | §§1.1, 1.2, 2.6, 2.8, 2.9, 3.12, 3.13, 4.14, 4.15, 4.16 |
| SimultaneousArithmeticRealization | 36 | §§1.1, 1.2, 1.4, 1.6, 2.7, 2.8, 2.9, 2.10, 2.11, 3.12, 3.13, 3.14 |
| ActivationOfProjectedProducts | 23 | §§1.1, 1.2, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 |
| PressureLawsAndTaggedPacketsPartV | 6 | §§1.1, 1.2 |
| SimultaneousFeasibilityOfPrices | 3 | §§1.1, 1.5 |
| SimultaneousFeasibilityOfPricesPartIII | 3 | §§1.3, 2.4 |

- **Why they cannot be cleared.** PressureLawsAndTaggedPacketsPartV is an accepted design in the merge order whose README is not yet in a pull request; the other five have only a triage (no design). These are the citations the filed text makes; no edit of this README can clear them without hiding a prerequisite. This is the situation of PressureLawsAndTaggedPacketsPartV's own accepted design (five such lines), and the triage's R1.
- **Soundness of the ids.** A script checked every distinct id above against the supplier's text: each is (the layer that the supplier's triage assigns to the filed section).(the filed section number), and that filed section exists in `packages/<Supplier>/filed.md` (for PressureLawsAndTaggedPacketsPartV, the heading exists in its design README). 36 distinct ids, 0 mismatches.
- **A silent loss found and removed.** A first version of the Conventions said "Part I is SimultaneousArithmeticRealization, Parts II–V are …". With that sentence the section check reported no line at all for the 36 citations of SimultaneousArithmeticRealization, so those supplier edges would have been dropped without a trace. Removing that bullet restored them (bisected: without the bullet, 36 lines; with it, 0); the bullet was reworded ("The roadmap SimultaneousArithmeticRealization has five parts, the later ones named with the suffixes PartII to PartV"), and all 36 lines are now reported. Worth reporting to the tooling owners: an alias sentence of that form appears to make the tool treat the base roadmap's citations as this roadmap's own and drop them.
- **Merge order.** The dependency check places this roadmap after PressureLawsAndTaggedPacketsPartV. Its true place is after SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartIII, none of which is in the merge order; their designs must be accepted and ordered first.

## Ownership against open work

- Checked against the 110 open roadmap pull requests listed in `scratch/open-pull-requests.md`, the board's packages and main, with `roadmaps grep -i --readme-only`: "tuned signal", "joint packet", "good flow", "preorder on decks|entropy preorder", "budget of a (deck|context)", "festival", "return trip", "warm (problem|activation)", "independent product of decks|block\(x": no match anywhere. "translator", "table operator", "square identity", "shard", "piles … packet|rate": matches only as homonyms (stacks, modular forms, prose about other libraries).
- `roadmaps overlaps SimultaneousArithmeticRealizationPartII`: "no roadmap … on main or in an open roadmap pull request" (the roadmap is new); no second copy and no dropped id affects it.
- `roadmaps resolve` lists as found nowhere exactly the board-only suppliers above and the consumers named in prose (SimultaneousArithmeticRealizationPartIII/IV/V, SimultaneousFeasibilityOfPricesPartII/IV, ActivationOfProjectedProductsPartV); no Lean name is unresolved (the README backticks Mathlib names only).
- **Why this roadmap owns its objects**: decks' budgets, preorder, packing, products (no PressureLawsAndTaggedPackets part states them; PressureLawsAndTaggedPacketsPartV's filing covers decks, rank and data processing only, and it lists this part as a consumer); lifts, piles, the translator, the table operator, crossings (the collection's Gate files restated here and nowhere else on the board); the kit laws of 2.4(a), (c) and 2.24 (G4 fallback; PressureLawsAndTaggedPacketsPartIV states none of them).
- The comparison citations (PressureLawsAndTaggedPacketsPartXI §§1.2(b), 2.5(a); EntropyAndSourceCoding §1.1; ProbabilisticAndMetricNumberTheory §5.1a) are prose only. PressureLawsAndTaggedPacketsPartXI's ids were taken from the triage's map (its scheme); they appear in prose, not on a *Needs:* line.

## Beyond the filed text

- 1.1(f) (Grading gives a good flow), 4.13(d) (natural fees), 2.24 (fresh desks of every kit).
- The 2.5(d) sentence "the flow of the kit of a rolling theater is good", from G7(ii).
- Checks in every section (the table above), the examples and dependencies paragraphs, Downstream consumers, Scope and ownership, Exact supplier contracts.
- The symbol choices of G11 (tables 𝒯, feet U, kit 𝒦, Θ, η, Hop(a)).

## Doubts about the filed text

- None on the mathematics: every filed route I followed closes with the constants written, and the library statements I read match the filed ones.
- Plain readings, not corrections: the filed "AP-II §10(b)" in §11(b)'s route and "AP-II §16(d), §15(c)" in §16(a)'s route read as this part's §10(b) and §15(c) (see the adversarial pass); the filed null pile cites PL §5(b) for a fresh desk that PressureLawsAndTaggedPackets gives only under Grading, so the README cites 2.24 (for every kit) and names PressureLawsAndTaggedPackets §2.3 for the case with traffic.
- The filed status "every statement of §§1–22 has a Lean declaration with a closed term" is carried for the filed statements; I opened 24 of the library files and found the declarations named there (Machine.lean's works, forward, active; Festival.lean's fan_output, festival; Pile.lean's nil, copy_e, copy_ht, Theater.Rolling; Thrust.lean's stroke_eq, pass_fee; Free.lean's loop_high, loop_fee, pass_high; Raw.lean's Packet, Good).

## Suspicious passages

None found in the filed text, the triage, the suppliers' texts or the library files.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (family, chain to the realization theorem, the six layers) | Summary; Conventions (family); Scope and ownership (the chain, with ids); Comparison with the manuscript (the sentence on §8.7, §9.5, §14.3) | reworded, moved (G14) |
| Deep terms | Conventions, "What carries depth" | reworded |
| What the statuses mean (T1, T2, proved in the collection's development, inequalities from (F1)–(F5), Known comparisons) | Conventions, "Sources and status"; comparisons in 1.1, 1.2, 3.6, 6.18 | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; PL ids at #7656 head, PL-IV at #8422 head, PL-V, APP, APP-II, SFP, SFP-III, Part I at their triage-fixed ids |
| Notation | Conventions, "Notation", "Symbols inside this part", "Words with other meanings" | reworded (symbols renamed per G11) |
| Scale facts (F1)–(F5) | Conventions, "Scales" | same |
| §1 Budgets, the entropy preorder and packing | 1.1(a)–(e) | reworded; (e)'s second claim scoped to an abelian A (the preorder's domain); (f) added (G7) |
| §2 Independent products and powers of decks | 1.2(a)–(d) | reworded |
| §3 Lifts of shards and copies of decks | 2.3(a)–(c) | reworded |
| §4 Joint packets | 2.4(a)–(c) | reworded; the paragraph defining traffic: cited: PressureLawsAndTaggedPacketsPartIV §2.2 (Inlet, residual, flight and Traffic, the same three clauses), and "a kit with an estate has traffic": cited: PressureLawsAndTaggedPacketsPartIV §2.3(a), which states it under WAPI (estates are defined under WAPI); the remark that PL-IV's route names the class without stating it is dropped (G3) |
| §5 Piles | 2.5(a)–(d) | reworded; rolling's traffic cited from PressureLawsAndTaggedPacketsPartIV §2.2 (G3); the null pile's fresh desk cited from 2.24, PL §5(b) (PressureLawsAndTaggedPackets §2.3) named for the case with traffic |
| §6 Lessons on entropy at a foot | 3.6(a)–(e) | reworded |
| §7 The return trip | 3.7(a)–(c) | reworded (foot G → U, M → Θ, δ → η) |
| §8 Warm problems | 3.8(a)–(c) | reworded (foot G → U) |
| §9 The hop problem, warm tables and the table fee | 3.9(a)–(e) | reworded (hop(a) → Hop(a), table G → 𝒯, eps → ε, delta → δ) |
| §10 Wire coefficients and tuned signals | 4.10(a)–(b) | reworded |
| §11 The translator | 4.11(a)–(c) | reworded |
| §12 Full-rate sources; the translator keeps entropy | 4.12(a)–(b) | reworded |
| §13 The translation machine | 4.13(a)–(c) | reworded; (d) added (G8) |
| §14 The table operator | 5.14(a)–(c) | reworded |
| §15 Routed triple products | 5.15(a)–(b); (c) | (a), (b) reworded; (c) cited: ActivationOfProjectedProductsPartII §§3.12(d), 4.16(d) and 3.13(c), which state the same four facts (the first two for additive homomorphisms ℤ/m → ℤ/n, of which multiplication by a is one) (G5) |
| §16 Sums, lanes, slots and missing paths | 5.16(a)–(b) | reworded |
| §17 The festival | 5.17(a)–(b) | reworded |
| §18 Tracks and listening | 6.18(a)–(b) | reworded |
| §19 Cores and the cost of crossing | 6.19(a)–(c) | reworded |
| §20 The crossing identities on cores | 6.20(a)–(d) | reworded |
| §21 Gears, bands and absorption of graphs | 6.21(a)–(d) | reworded |
| §22 Reports and quiet responses | 6.22(a)–(b) | reworded (tables a, b, c, d → 𝒯_a, …, 𝒯_d) |
| §23 What the manuscript states | Comparison with the manuscript, items 1–9 | reworded; LaTeX line locators converted to printed pages (G14) |
| Why it matters for the library (end goals) | Summary, first two sentences | reworded |
| Known sources | References; `sources.toml` | reworded |
