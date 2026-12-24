<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44562#issuecomment-8026137811 -->
Review (claude) of db3a690

Verdict: accepted

**Source independence:** 17 passages compared with 2 sources (10 docstrings of OAI26lib in Cloning, Grid, Cuff, Crowd, Apart, Roll, Tray, Stagger, Radar/API and Spirit; 7 passages of OAI26TSF: Definitions 8.41, 8.42 and 8.61, Proposition 8.43, Assumption 8.62, the digit depths of §8.6.1 and Theorem 14.1), none shared beyond 5 consecutive words (the sentence of 1.1 on repeats sharing the multipliers, against the docstring of `Problem.repeatOn`; the description of Definition 8.41 in 3.15); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26lib (its folders ACT, Hop, Relay and Leak under EllipticRank/Apex, which carry no order): Layer 1 joins two folders and adds 1.16, the sections group two to six files each and split Ping and Crowd between 2.6 and 2.9, and the orders 1.2 → 1.3 → 1.4, 2.6–2.8 → 2.9 and 3.10–3.13 → 3.14 are forced by the Dependencies lines: independent.

**Research link:** the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to analytic rank, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 3.14(c), (d) and the notions Call, crowd, light are carried by openai/math (Leak/Spirit.lean, Relay/Call.lean, Relay/Crowd.lean, read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; the field is mathematics; no refereed source exists (OAI26TSF is an unrefereed preprint).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the small correction and the format note of round 1 are repaired, the six lines the repair changed are true against the supplier's text and the library, and a fresh computed pass over the fifteen sampled sections and 1.16 found no false statement, no missing hypothesis and no departure from the filed text. The one finding of round 1 (the 73 citations of Parts I, II and IV of the family carry no section sign) was answered "not actionable in this package"; I checked the reason and it holds, so the finding is settled and not raised again, and what remains of it is a question of porting order for the human reviewers. There is no finding, no small correction and one format note.

Source independence: 17 passages compared with 2 sources (10 docstrings of OAI26lib in Cloning, Grid, Cuff, Crowd, Apart, Roll, Tray, Stagger, Radar/API and Spirit; 7 passages of OAI26TSF: Definitions 8.41, 8.42 and 8.61, Proposition 8.43, Assumption 8.62, the digit depths of §8.6.1 and Theorem 14.1), none shared beyond 5 consecutive words (the sentence of 1.1 on repeats sharing the multipliers, against the docstring of `Problem.repeatOn`; the description of Definition 8.41 in 3.15); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26lib (its folders ACT, Hop, Relay and Leak under EllipticRank/Apex, which carry no order): Layer 1 joins two folders and adds 1.16, the sections group two to six files each and split Ping and Crowd between 2.6 and 2.9, and the orders 1.2 → 1.3 → 1.4, 2.6–2.8 → 2.9 and 3.10–3.13 → 3.14 are forced by the Dependencies lines: independent.

Research link: the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to analytic rank, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 3.14(c), (d) and the notions Call, crowd, light are carried by openai/math (Leak/Spirit.lean, Relay/Call.lean, Relay/Crowd.lean, read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; the field is mathematics; no refereed source exists (OAI26TSF is an unrefereed preprint).

## The remarks of round 1

**F01 (P2), the family citations without the section sign: not repaired, settled as not actionable; the reason holds.** The `*Needs:*` lines and Dependencies paragraphs still read "ActivationOfProjectedProductsPartII 4.14; ActivationOfProjectedProductsPartIV 3.9" (for example the `*Needs:*` line of 1.3, line 155). The repair report says the sign cannot be added from this folder, because Parts I, II and IV have no text the checks read. I checked each part of that reason.

- The suppliers stand where they stood. ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are designs on the board whose reviews ask for changes; their heads are the ones the repair report names. None is on the content repository's main branch, none is among the open roadmap pull requests, and the merge order has only ActivationOfProjectedProductsPartIII and this roadmap of the family.
- The signed form fails the section check. On a copy of the README with the sign written into every family citation of the `*Needs:*` lines and Dependencies paragraphs (thirteen `*Needs:*` lines and three paragraphs), the section check reports 23 lines of the form "UNRESOLVED: … ActivationOfProjectedProducts §4.9: no roadmap has that name", one for each citation of Part I; on the README as it is, it reports none.
- The bare form loses no edge. The content repository's reader of these lines has a form of its own for an id that follows a roadmap's name directly with no sign (its comment gives `Name 1.4, 4.4` as the example), and here the full name stands before every id, so no id is a second member of a list that could be taken for a section of this roadmap. The defect the round 1 finding feared arises for the later ids of such a list, of which there are none.
- No repair inside the folder remains: stating the 31 cited family sections here would plan three roadmaps a second time and re-point filed citations, which the filed text of board issue 41539 and the principles both forbid.

So the finding is settled. When Parts I, II and IV have text the checks resolve, each family citation on those lines takes the sign (`ActivationOfProjectedProductsPartII §4.14`); nothing else in the text changes. The order of porting is under "For the human reviewers".

**C01, a cabin on an arbitrary set: repaired.** 2.8 (line 324) now reads: "Part IV §4.16 defines a cabin on a finite nonempty set α as bits wire_i : α → ℤ/2 for the wires and echo_(j,K) : α → ℤ/2 for the entries j and K ∈ sea(j) … Here a cabin on any set α is the same data with the same formulas, and its pull-back along a map β → α composes every bit with that map. Radar(H, v, C) of that section speaks of cabins on finite nonempty sets only". Route (d) (line 340) names the pull-back along emb_c, the opening of 2.9 (line 357) says "for a cabin on Ω_E (2.8) with wire bits f", and the ownership entry (line 614) and the contract line of §4.16 (line 667) say the same. Against ActivationOfProjectedProductsPartIV 4.16 at its design head: the definition is on a finite nonempty α, air_j = chord − Σ_K echo, In and Out are sums over the wires and the entries, and Radar quantifies "for every finite nonempty α, cabin on α and valid c". Against the library: `Cabin (C : B.Coast) (α : Type)` has no finiteness (AX/Radar/Surface.lean), `Radar` binds `[Finite α] [Nonempty α]` (AX/Radar/API.lean), `station_price` takes any `Cabin C α` and `relay` a `Cabin C E.Ω` (AX/Relay/Station.lean, AX/Relay/Bid.lean).

**N01, the letters of the faces in the Check of 2.7: repaired.** Line 320 reads "the face −p₁ of L₁ splits K at 0, and the face p₁ + p_∗/2 of L₂ splits [−1, 0] at −1/2".

The repaired pattern elsewhere: no other section takes a family object on a wider class of sets than its supplier defines (the cabin of 2.9(b) is on Ω_E and now cites 2.8; stations, booths and galleries are used as their sections define them), and no other Check writes a momentum coordinate with a letter other than p.

## N01 — In 2.8(c) the set α is finite and nonempty as soon as a station on α exists

2.8(c) is stated for "a cabin on α" and "a station on α", after the paragraph that allows any set α, while PressureLawsAndTaggedPacketsPartIV §2.2 takes prices on finite nonempty label sets. A reader may wonder which α are meant. By that section a station on α is a ready reel on a finite nonempty Ω, and a ready reel is a stock, whose port Ω → α is onto; so α is finite and nonempty in (c), and the arbitrary sets are needed only for the cabin on Ω_E of (d) and of 2.9(b). A clause saying so in 2.8 would help; nothing in the statement changes.

## Supplier citations of the changed sections

Parts I, II and IV ("I", "II", "IV") were read in their designs on the board at the heads the repair report names; "PL" abbreviates PressureLawsAndTaggedPackets, read with its Parts II–IV at the heads of the open pull requests that add them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8 | PLPartII §§1.2 and 1.3 | yes | yes | pull-backs of configurations along maps of labels; the law shift, C_v(shift_r x) = C_v(x) for valid x |
| 2.8 | PLPartIV §§2.2 and 5.10 | yes | yes | trials, prices as infima over quotes, stations as ready reels on a finite nonempty Ω, kits; 5.10(f) charts; −p_∗ is a face of every sector (5.10) |
| 2.8 | I 1.2 | design | yes | (a) charts are finite sets of spots, emb_c; (c) sound charts |
| 2.8 | I 2.4 | design | yes | q_c(v, u, T) on a chart |
| 2.8 | I 3.6 | design | yes | (i) the bill as q_c of prolog plus test, less an offset |
| 2.8 | I 3.8 | design | yes | bids |
| 2.8 | I 4.10 | design | yes | (a) q_c = (P_v(M_c(u, X)) − P_v(0))/Z with records at core(D(d − u)) |
| 2.8 | II 1.1 | design | yes | (a) q_b(u) = price_v(u + man(t)) without probes; (c) offers add, record offered at 0 where held |
| 2.8 | II 1.2 | design | yes | (a) an offer of tap(f, p) gives one of tap(f, q) for q ≤ p on dir(K) |
| 2.8 | II 2.6 | design | yes | (b) f∘emb_c has type K on gallery(c) eventually along charts |
| 2.8 | IV 3.13 | design | yes | (a) beacons, credit(B) = credit(J) |
| 2.8 | IV 4.14 | design | yes | (a) dab(f)(dir y) ≤ 0 for y ∈ K and d > 0; (c) coasts |
| 2.8 | IV 4.16 | design | yes | cabins on finite nonempty α, Shield, Back, In, Out, toll, Radar; 2.8 now says how it uses the formulas on every set |
| 2.9 | PL §2.1 | yes | yes | WAPI |
| 2.9 | PLPartIII §§1.2 and 4.9 | yes | yes | Definition (b), arenas for C at v; 4.9(d) "WAPI holds" |
| 2.9 | I 3.8 | design | yes | (a) Bid(v, T, x) with T valid gives q_τ(v, T) ≤ x |
| 2.9 | I 4.10 | design | yes | (b) q_τ(v′, A) ≤ p_τ(A) for a foot |
| 2.9 | I 5.13 | design | yes | (d) q_start(taps(s)) = Σ_i s_i·rate(d_i) |
| 2.9 | II 2.6 | design | yes | (b) |
| 2.9 | II 2.8 | design | yes | ≡ and its compatibility with sums |
| 2.9 | II 2.9 | design | yes | what every realm with Y has may be appended to Y at fee 0 |
| 2.9 | II 3.12 | design | yes | (d) proj_J additive up to ≡ |
| 2.9 | II 3.13 | design | yes | (c) x ≡ Σ_i proj_(R_i)(x) over an apart cover |
| 2.9 | II 4.14 | design | yes | (c) a grouping is valid when edge holds exactly when E holds of the groups |
| 2.9 | IV 1.1 | design | yes | (d) the bank class at v : K → ℂ_p |
| 2.9 | IV 1.2 | design | yes | (a) chord_e(x) = Σ over the pairs with e(i, i′) of x_i·x_i′ |
| 2.9 | IV 3.13 | design | yes | (b) Light(A, c) gives a good beacon with beat·c ≤ credit(B) |
| 2.9 | IV 4.14 | design | yes | (c) sea(j), joins, depth(i) = 2·beat/minima(i) |
| 2.9 | IV 4.16 | design | yes | air_j, toll(B) = Σ_i depth(i)·log 2·mass(color i) |
| 2.9 | IV 4.17 | design | yes | under WAPI a bank arena at v : K → ℂ_2 and a good beacon give Radar at every coast |

The other sections are unchanged since round 1, whose table has a row for each of their citations; every id it lists is still a heading of the cited text at the heads read now.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.8, cabin on any set (changed) | α = Ω_E; pull-back along β → α; α finite nonempty | air_j is a pointwise sum of products of bits minus #sea(j) echoes, so (Ψ∘g).air_j = air_j∘g; In has one record per wire, Out one per entry; for a station on α the port from a finite nonempty Ω is onto, so α is finite nonempty | true | N01 |
| 2.8(c), (d) (route changed) | direction of the inequality; the library | price(x + In) + (credit − toll) ≤ price(x + Out) turns a bid β for shore + near (Out) into β − (credit − toll)/Z for shore + far (In); `station_price`: good x, each send held at core(m), `Hue` for the types; `relay`: `Cabin C E.Ω`, `P.Legal` | true | none |
| 2.8 Checks | face −p_∗, d > 0 | −f(tip) = d, dab = −(log 2/d)·p_∗, value −log 2/d < 0 on dir(x) | true | none |
| 2.9(c), (d) | arithmetic | value of deep(crew Γ) = Σ_i (depth(i)/D)·mass·log 2·(D/Z) = toll/Z; toll/Z ≤ ρ·act − (credit − toll)/Z ⇔ credit/Z ≤ ρ·act; beat = 0.0866434 | true | none |
| 2.7 Check (changed) | K = [−1, 1], L₁ = [0, 2], L₂ = [−3, −1/2] | faces at dir(x): −x, x − 2, x + 1/2, −x − 3, −1; cuts at 0 and at −1/2; pieces [−1, −1/2], [−1/2, 0], [0, 1]; side(p_∗) is empty, so the face −p_∗ never excludes a piece | true | none |
| 1.1(b), (c) | load; column clause; W empty | #W·Σ mass ≤ M·Σ mass ≤ q·mass(s_Y)/δ; P²⁰⁰·#W·#Lane ≤ P²⁰⁰·#Lane·M ≤ #Col; claim 0 = #R·0·c | true | none |
| 1.2 | every inequality of (i)–(iv) | (1 − q)U ≤ (1 + t)V + 1 − q(1 + t)V − q ≤ (1 + t)V; (1 − 3q)U²(V + 1) ≤ (1 − q)U·(1 − q)(V + 1)·U ≤ (1 + t)HV; P⁹⁶·#Lane ≤ q³P¹⁰³·#Lane; (1 − q)(1 − 36q) = 1 − 37q + 36q² ≥ 1 − 50q; l ≥ (1 − 100q)x₀ − 1 ≥ (1 − 200q)x₀ as 100q·x₀ ≥ 1 | true; specification valid means 0 < q ≤ 10⁻⁶, P ≥ 1/q, at most 12 axes (II 4.14(c)) | none |
| 1.3(a) | (H, U, V) = (1, 2, 3), λ = (0, 5); U = 3, p = 0.05 | 5 = 2 + 3·1: kx = 1, kz = 2, left = (0, 2), right = (1, 1); knots 1/4 and 1/3; slope 1/2 by both formulas; scores 0, −0.0778, −0.1444 with intercepts, 0, 0.0333, −0.0333 without | true | none |
| 1.3(f), 1.4 | constants | (1 − 1000q)(1 − 200q)(1 − q)² ≥ 1 − 1202q ≥ 1 − 10⁴q; c·h ≤ (1 − 10⁴q)·log 2·Σ claim·h ≤ (1 − 1000q)·log 2·Σ fuel | true | none |
| 1.5(b), (d) | K = [−1, 1], ℓ = 1, h = q = 1/10 | 1/α − 1/α′ = (h/ℓ)/(1 − h²/4); 0.0707107/0.9975 = 0.070888; /1.1025 = 0.064137; asked 0.042426; (1 − 4q)(1 + q/2)² = 1 − 3q − 3.75q² − q³; Σ rx = (1 − 4q)h·Σ mass ≤ q·ry; \|χ − w\| ≤ wh/2 | true; `spot_offers` has 0 < c, 0 < h ≤ q ≤ 1/10 | none |
| 1.16 | ι empty at (1, 2); K = [0, 1]; length in place of mass | 1 − 1/2 = 1/2; mass = (1/2)·[x/√(1 + x²)]₀¹ = 0.353553, times 1/2 = 0.176777; length 1 would give 1/2, the whole slab | true; the polar form and the null boundaries are PLPartIV §5.10(c), (b) | none |
| 2.6(d) | d < 0 | reads at −d and d add to 0, at −d and d + ρ to ρ: ρ·act ≤ −d·cap + p(high(d, ρ)) | true; `high_bound` has 0 ≤ ρ and every d | none |
| 3.10 | 5 ∈ ℤ/8; 7 ∈ ℤ/9; k = 0 | 2·5 = 2 = 2 + 0; 4·5 = 4 = 0 + 4; 7 = 1 + 2·3, 6 + 6 = 3 = lift(1); ℤ/1 | true | none |
| 3.11(c) | q_∗ = a; q_∗ = 1 − a | d + q_∗/a ≥ d + 1; second cross term d + p_∗/a with p_∗ ≥ a | true | none |
| 3.12(f) | bookkeeping | bids β + d·cap, + D′·cap, + D′·cap; value ≥ (d + D′)(H + cap) + ρ·act; so ρ·act ≤ β + D′·cap − (d + D′)·H | true | none |
| 3.13(b) | b = 1/2, 3/4; k = 3 | (time + 2)(1 − b) ≥ (1 − b)·time + 1 iff b ≤ 1/2; 1 + (1 − b)·time + 2k − (1 − a)·time = 2k + 1 − (b − a)·time; times 6, 4, 2 | true | none |
| 3.14(a)–(f) | a = b = 1/4, k = 2; ℚ(2^(1/3)) | factor 1, loss 8; settle with d = 2k gives β = H(out) + 2k·cap, exchange gives ρ·act ≤ H(out) + (2k + 1/a)(cap − H(bits)); three embeddings into ℂ_2 | true; `glow`, `play`, `Call.spirit`, `Spirit.lower`, `Ready` (0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1, 0 < k) read | none |
| 3.15 | the locators | Definitions 8.41, 8.42, Proposition 8.43 at OAI26TSF lines 10089, 10107, 10117 (p. 203); Theorem 8.45 at 10139 (p. 204); depths (k − i)/(1 − b) at 10250 (p. 206); Definition 8.61 at 11061, Assumption 8.62 at 11094 (p. 222); the check at the prime two at 13170 (p. 264); Theorem 14.1 at 19329 (p. 387), proof from 19345 (p. 388) | every locator and page right | none |
| Conventions | the five witnesses | 6 = 0 + 2 + 4 and 3 read backwards; knot_2(2, ·) = ∓1/2; tangents 0.05 and −0.55; Λ({1 ≤ p ≤ 2}) = 1/2 | true | none |
| Summary headlines | against 1.1, 1.4, 1.5(e), 2.9(e), 3.14(c), (e), (f) | same hypotheses in each | agree | none |

## Verified sound

- **Elaboration.** `lake env lean` on `packages/ActivationOfProjectedProductsPartV/Suggested.lean` from the content repository: no output, no warning. The file declares nothing: no `sorry`, no `set_option`, no sorry'd data, nothing for the one-tactic probe, no signature to compare.
- **Headline theorems.** Light from certificates (1.1, 1.4, 1.5(e)), calls from a bank (2.9(d), (e)), the activation inequality (3.14(c)–(f)). None is statable at the pins: neither pinned library has a structure for sectors with their angular measure, activation problems, studios, beacons or cabins (searched by object; the one hit, `Prism` in Tau Ceti's prismatic files, is another notion). The module docstring names each headline with the carriers it lacks. Nothing is padding.
- **Library names at the pin.** Mathlib: `finFunctionFinEquiv`, `finFunctionFinEquiv_apply` (Algebra/BigOperators/Fin.lean), `finProdFinEquiv` (Logic/Equiv/Fin/Basic.lean), `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt` (Data/ZMod/Basic.lean), `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one` (Algebra/Order/Floor/Semiring.lean), `one_add_mul_le_pow` with −2 ≤ a (Algebra/Order/Ring/Pow.lean), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean), `IsCompact.eventually_forall_of_forall_eventually` (Topology/Compactness/Compact.lean), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (NumberTheory/Padics/Complex.lean), `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean). Tau Ceti: `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply` (TauCeti/Data/ZMod/AddMulEquiv.lean). All exist; no backticked name is presented as this roadmap's own.
- **Source locators.** The 30 library files the Locators lines name were read at commit 25d68c0; all 199 declaration names listed after them are declared in those files, and none of the files contains `sorry`. Statements compared with the README for `Activates.repeatOn` (both), `spot_offers`, `mesh_sector`, `high_bound`, `Call`, `station_price`, `relay`, `call`, `carry`, `time`, `glow`, `play`, `Call.spirit`, `Spirit`, `Ready`: hypotheses and conclusions agree. The author flagged no locator as unverified.
- **Duplication.** No roadmap on main or open states the Λ-mass of a cone between two levels, crowds or calls (searched by object in every roadmap on main and at the open heads). 1.16 is stated here with the sentence on where it belongs (PressureLawsAndTaggedPacketsPartIV Layer 5, a roadmap still in a pull request), as the package's one supplier record says. ActivationOfProjectedProductsPartIV 4.18 states the radar without the world rules; 2.9(e) and 3.14(e) reach the same end through PressureLawsAndTaggedPacketsPartIII §4.9(d) and state Call and the activation inequality, which that section does not.
- **Dependency check.** `depcheck: 110 roadmaps, 506 edges, 0 problem(s)`: no UPWARD, CYCLE or moved line. The family's edges are not among those read (see the remarks of round 1).
- **Section check.** Citations of PressureLawsAndTaggedPackets, its Parts II, III and IV and ArithmeticTensorProductFormulaPartX read at the heads of the open pull requests that add them; `sections: 0 finding(s)`.
- **Completeness and form.** Every section has its hypotheses, a locator, a status and a `*Needs:*` line; each layer ends with Examples and Dependencies; no machine path, pull-request number, process word or LaTeX delimiter in the README, the Lean file or the manifest; both cited works are in the manifest; `metadata.toml` has `core = true` for a number-theory roadmap.
- Overlap check: read PressureLawsAndTaggedPacketsPartIV (owner of sectors, mass, the polar form and stations, cited and not restated), PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartV (its cabins and Digits are other objects, as the README says), PressureLawsAndTaggedPacketsPartXII and ArithmeticTensorPrices on main; nothing shared.
- Downstream use: 3.14(e), the activation inequality for a studio with a bank arena at an embedding into ℂ_2, 6 clauses: studio → II 2.6(a); costs → PLPartII §1.3; embedding into ℂ_2 → Mathlib `PadicComplex`; arena → PLPartIII §1.2(b); bank → IV 1.1(d); "satisfies the activation inequality" → II 4.15(c), proved by 3.14(c) with 2.9(e).
- Downstream use: 3.14(f), costs for a scene with modular prices and a number field, 5 clauses: modular prices → PLPartII §1.13(e); number field → Mathlib `NumberField`; the costs → IV 2.8(b); an embedding into ℂ_2 → Mathlib `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`; the conclusion → 3.14(e).
- Downstream use: 2.9(e), Call(E), 4 clauses: crowd → 2.6 with I 5.12(c) and PLPartIV §5.11; Light → IV 3.9(e); activation → 2.6 with I 4.11; the bank hypothesis → as above. In Lean none of the three can be written at the pins (every carrier but the number field and ℂ_2 is absent), so no test statement was written.
- **Beyond the filed text.** 1.16, 2.9(e), 3.10(d), 3.14(e) and (f), the Checks, the Conventions' witnesses and, since the repair, the definition of a cabin on every set in 2.8 with the pull-back step of its route (d): each recomputed above and true.
- Filed text: 15 sections compared; departures: none. §§8, 9 and 14 of the filed text of board issue 41539 were set beside 2.8, 2.9 and 3.14 clause by clause this round (the repair reworded the first two: "P a cabin on a set α (Part IV §16) … α = Ω" is carried with the definition written out, and "a cabin with wire bits f" became "a cabin on Ω_E (2.8) with wire bits f"; the filed back(f) is deep(f) here and the filed "legal" cabin is "its port bits typed"); the other twelve are unchanged since round 1, which compared them.

## Not verifiable

- Parts I, II and IV of the family have no accepted text: their sections were read in designs on the board whose reviews ask for changes, so the ids and clauses of the table are those of texts that may still change.
- Nothing was built from the collection's library: "proved in the collection's Lean development" was checked as the presence of the named declarations, with proofs and without `sorry`, in the files read.
- The display of Proposition 8.43 (OAI26TSF line 10124) is flattened in the text extraction; I read it as the README and the filed text do, the difference of the standalone activation and L/a divided by N.

## Source issues

- none

## For the human reviewers

- Order of porting: 73 `*Needs:*` citations are of ActivationOfProjectedProducts and its Parts II and IV, which are board designs under review, absent from the merge order; Part IV's design also cites PressureLawsAndTaggedPacketsPartV, listed after this roadmap. The section signs go on when those are readable.
- Licence: both sources are in openai/math under Apache-2.0 with the copyright placeholder of the licence's appendix unfilled (the filed text of board issue 41539 says so); the manifest records them as author pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "db3a690d637944d85383f59161f6b1d9913908c5", "job": "REV-PKG-ActivationOfProjectedProductsPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
