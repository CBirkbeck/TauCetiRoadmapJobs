<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46654#issuecomment-8099492819 -->
Red team round 1 pass a (claude) of 31d1c37

Verdict: needs_changes

**Source independence:** 15 passages compared with 3 sources (the 9 manuscript locators, the counterpart and comparison sentences of 1.4, 2.8, 2.9, 5.23 and 5.27, and the module docstring of `Suggested.lean` against the docstring of `perform`), none shared beyond section titles and technical terms; largest share OAI26lib, 79 of 88 locators; contents compared with OAI26lib through its folders as the locator lines give them: independent (Marina serves Layers 1–3, Tide 2–3, Radio 2 and 4, Lighthouse 4–5, Foyer 5; the order of the sections is that of the *Needs:* lines). The library's own file listing could not be read.

**Research link:** The performance is the formal counterpart of Theorem 15.1 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and supplies the interpolation data used in OpenAI (2026), "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; README Summary and OAI26TSF Theorem 15.1, OAI26BSD Definition 3.42.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published mathematics, personal mathematics and importance and fit: the headline is `perform` of the OpenAI collection (Perform.lean, read), unrefereed preprints of 2026. Field: number theory, mathematics. No cited author matches the pull request's author. Lowest rung far above Mathlib: only its filters are used.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed status "proved in the collection's Lean development" is carried for 5.27(c) alone, although the filed text gives it to every theorem of §§1–27

   A reader who wants to know which statements have a formal proof finds the phrase defined in the Conventions (*Sources and status*, line 31) and then applied once, in the status line of 5.27 (line 877); every other status line reads T1, T2 or "T1 given cited", which grade the written route and say nothing about the library. The filed text (its paragraph "Statuses", board issue 41812) says that every theorem of the entry has a declaration with a closed term at its source line, under the class arguments and hypotheses shown, and is proved in the collection's Lean development; the README does not say it. This is a departure from the filed text (a status dropped for the theorems of 1.1–5.26), graded P2 because nothing is made conditional or conjectural.

   Smallest repair: one sentence at the end of *Sources and status*, for example: "Every theorem of 1.1–5.27 has such a declaration at the locators of its section and is proved in the collection's Lean development, except the clauses this roadmap adds to the family's numbering (1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d)), which are derived here." The repair should check the excepted list against the library (for instance whether 3.15(e), which the filed §15 states with the definition of SpanIso, and 5.23(a)–(b) are library declarations) before writing it. I opened only Perform.lean, where `perform` is a closed term under the two class arguments and the six hypotheses, as 5.27(c) says.

2. **F02** (P2) The crank of 5.26(b), the bull of 2.11(b) and the halyard of 2.11(c) are defined through four words that neither this roadmap nor any roadmap it cites defines

   An implementer cannot write down a poster, and so cannot state "a poster t gives Signed(piece(d), t)" (5.26(b), line 838), because t.out = crank = wheel(high, solo)∘resonate(high) and neither factor has a definition, a source or a target here. I searched the README and the twenty-one supplier texts it cites (the thirteen at open heads and the eight board designs):

   - *resonate* occurs only in 5.26 (lines 836 and 838) and in no supplier. Line 836 gives one property of it ("resonate maps traceMask(v, k) onto the solo cable(k)"), which is not a definition.
   - *wheel* is, by the Conventions of InterpolationAtRetainedPlacesPartIII (its list "roof, box, wheel, audience, pin, Plain, Range"), the library's name for the carousel of its §5.25(a). This README's list of library names written otherwise (Conventions, line 45, "Five names") does not include it, and 5.26 does not cite §5.25(a) for it. (InterpolationAtRetainedPlaces §3.13 has other wheels.)
   - *winding* ("cast the winding", 2.11(b), line 360) occurs nowhere else. InterpolationAtRetainedPlacesPartIII §5.20(a) builds the inverse of the spools under the name rewind, which may be what is meant.
   - *music* ("its music along the path a", 2.11(c), line 362) occurs nowhere else.

   The filed text uses the same words (its §§11 and 26), so they are the library's; a filed statement given by an undefined name is carried by stating it precisely. Smallest repair: in 5.26(b) define resonate(high) with its source and target and the property that fixes it, and write "wheel(high, solo), the carousel of InterpolationAtRetainedPlacesPartIII §5.25(a) at the run (z, high, solo)"; add wheel to the Conventions' list of library names; in 2.11(b) and (c) say what the cast of the bull and the music of a point along a path are in the terms of InterpolationAtRetainedPlacesPartIII §5.20(a) (rewind, replay, spool). The library files to read are Foyer/Autograph.lean, Foyer/Splice.lean and Tide/Bullhorn.lean, Tide/Rigging.lean; I could not open them.

**Summary.** Two findings (both P2), three small corrections and one format note. The stated mathematics agreed with every instance I computed and with every supplier clause I opened; the findings are a filed status that the README no longer carries and four library words used undefined in definitions this roadmap owns.

## C01 — The route of the enlargement rule in 1.1(d) names two inequalities that do not use the hypothesis t ≤ a

The route (line 88) says "for enlargement, t + y + u ≤ a + (t + y) + u and a + y ≤ a + (t + y)". Both hold for all tests (S ≤ S + T), so they cannot be what turns "t pays u at r" into "a pays u at r". The rule itself is true; the chain is rate(a + y + u) ≤ rate(t + (a + y) + u) ≤ rate(t + (a + y)) + r ≤ rate(a + y) + r, where the first step is a + y + u ≤ t + (a + y) + u, the second is the payment of t at the spectator a + y, and the third is t + (a + y) ≤ a + y, which is where t ≤ a enters (S + T ≤ U exactly when S ≤ U and T ≤ U, PressureLawsAndTaggedPacketsPartIV §1.1(o)). Replace the two inequalities by a + y + u ≤ t + (a + y) + u and t + (a + y) ≤ a + y.

## C02 — The Boundaries name the roadmaps that prove the six hypotheses without the sections the filed text gives

The filed scope (board issue 41812) cites SimultaneousArithmeticRealizationPartV §24(c), SimultaneousArithmeticRealization §§16(b) and 17(c), SimultaneousNearMinimizers §21, GlobalAndLocalRegistersPartV §16(d), SamplingFromExpandingNetsPartII §19(b) and ArithmeticTensorProductFormulaPartX §12(a); the first Boundaries bullet (line 923) keeps the roadmaps and drops every section. These roadmaps are not suppliers, so no edge is lost, but a reader cannot find the statements. InterpolationAtRetainedPlacesPartIII §3.12 already writes them in the layer numbering (SimultaneousArithmeticRealizationPartV §5.24(c), whose heading "5.24 The realization theorem" I found at its open head; SimultaneousArithmeticRealization §§4.16(b) and 4.17(c); SimultaneousNearMinimizers §4.21; SamplingFromExpandingNetsPartII §4.19(b), as ObstructionToMixingPartIII §6.21 cites it). Adding them in that form restores the filed citations.

## C03 — The contract list for SimultaneousArithmeticRealization omits §2.7, which the Conventions and a Check use

The Conventions (line 33) take n ≥ 10^6 from SimultaneousArithmeticRealization §2.7 and the Check of 1.1 (line 102) uses n ≥ 1, but "From TauCetiRoadmap.SimultaneousArithmeticRealization and ObstructionToMixingPartIII" (line 993) lists §§2.8, 2.9, 3.15, 4.16 and 4.17 only. Add §2.7 (dials, n ≥ 10^6) there. The filed text of that roadmap has the bound in its §7 ("N, n, H, M, L, G ≥ 10^6").

## N01 — The scope list cites InterpolationAtRetainedPlacesPartII §§5.28–5.34 where the contract list has §§5.28 and 5.32–5.34

Line 918 against line 997; no section uses 5.29–5.31. One of the two ranges should be written in both places.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (its module docstring read whole); 27 sections with all their clauses read; 9 manuscript locators and 1 library declaration verified; 47 Checks read, each one with numbers recomputed, none false or vacuous; 297 supplier citations on the *Needs:* lines checked for existence, 203 of them opened at the cited section.

- **Suggested.lean.** It declares nothing and says why. The four headlines (sounding, weight of a lock, fair boat, performance) each need carriers of roadmaps that are not in the pinned libraries; I found no `PrismAPI`, `WAPI` or `Delivered` in the pinned Tau Ceti. Nothing is padding: the three statements that are statable against Mathlib (4.20(f), 4.21(d), 4.21(e)) are, as the docstring says, short consequences of `Filter.eventually_bind`, `Filter.inter_mem` and `MeasureTheory.measureReal_sdiff`, and are rightly left in the README. No `set_option`, no sorry'd data, no `lemma`. No signature comparison was possible or needed (no declaration).
- **Mathlib names at the pin.** `Filter.atTop`, `Filter.bind` (Order/Filter/Defs), `Filter.map`, `Filter.eventually_bind` and `Filter.eventually_map` (Order/Filter/Map), `Filter.eventually_congr` and `Filter.eventually_const` (Order/Filter/Basic, the latter with `[NeBot f]`), `Filter.atTop_neBot` (an instance under nonempty directed preorders, Order/Filter/AtTopBot/Basic), `Filter.inter_mem`, `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff` (hypotheses s₂ ⊆ s₁, s₂ measurable, μ s₁ ≠ ∞: those of 4.21(e)), `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT): all present with the stated content.
- **Dependency check.** `depcheck: 158 roadmaps, 839 edges, 0 problem(s)`: no UPWARD, CYCLE or moved line.
- **Section check.** `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all absent); it read the thirteen suppliers that are open pull requests at their heads.
- **Sources.** OAI26TSF: Definition 8.13 on p. 173, Section 8.3 on p. 184, Section 8.7 on p. 219, Theorem 15.1 on p. 399 (running head read), Section 15.1.5 on p. 402, Definition 15.15 on p. 403, Section 15.2 on p. 406, Section 15.2.2 on p. 414; each supports the comparison made of it (the second paragraph of Theorem 15.1 has the equality of kernels at locally sufficient width; 15.2.2 derives the aperture condition from 8.3; 15.1.5 takes digits modulo p^l). OAI26BSD: Definition 3.42 on p. 63 names e_50, e_17, e_13, e_9. OAI26lib: Perform.lean, `perform` under `[PrismAPI] [Spectrum.WAPI]` with the six hypotheses in the order of 5.27(c) (OAI26lib lines 19–28).
- **Ownership.** No object of the scope list is stated by a roadmap on main or at an open head: a search of all roadmaps for citations of this roadmap's sections and for its objects found only the prose mentions in RestrictionSpacesOfStationsPartVI and in the family's Parts I–IV, which agree with what 5.23 and 5.27 prove. The overlap listing has no second copy, no dropped id and no shared addition. The package makes no supplier addition (`additions.json` is empty) and its pull request changes only this folder.
- **Policy.** No pull-request number, process narrative, machine path, `lemma` or `set_option` in the README or the Lean file; every section has a *Needs:* line, a locator line and a status.

Source independence: 15 passages compared with 3 sources (the 9 manuscript locators, the counterpart and comparison sentences of 1.4, 2.8, 2.9, 5.23 and 5.27, and the module docstring of `Suggested.lean` against the docstring of `perform`), none shared beyond section titles and technical terms; largest share OAI26lib, 79 of 88 locators; contents compared with OAI26lib through its folders as the locator lines give them: independent (Marina serves Layers 1–3, Tide 2–3, Radio 2 and 4, Lighthouse 4–5, Foyer 5; the order of the sections is that of the *Needs:* lines). The library's own file listing could not be read.

Research link: The performance is the formal counterpart of Theorem 15.1 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and supplies the interpolation data used in OpenAI (2026), "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; README Summary and OAI26TSF Theorem 15.1, OAI26BSD Definition 3.42.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published mathematics, personal mathematics and importance and fit: the headline is `perform` of the OpenAI collection (Perform.lean, read), unrefereed preprints of 2026. Field: number theory, mathematics. No cited author matches the pull request's author. Lowest rung far above Mathlib: only its filters are used.

### The adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) taper, scanTime ≥ 0 | T = ∅; bar = 0; bar = 3, n = 10^6 | stopMass = 0, taper = 0; scanTime = 0; 6·10^6 | true | none |
| 1.1(b) charge | Y ≤ X; X = Y; bar = 0 | len = 0 termwise; 0; k_A = ⌈0⌉ = 0 so C(0, d) = O and Fl = O^I, charge 0 | true; agrees with the negative control | none |
| 1.1(d) payment rules | u = t; t = 0, y = 0; chain t, a, b; enlargement with t ≤ a | t + y + t ≤ t + y; rate(u) ≤ r; rate(t+y+b) ≤ rate(a+t+y+b) ≤ rate(a+t+y) + s ≤ rate(t+y) + r + s; chain of C01 | rules true; one route line wrong | C01 |
| 1.1(d) Checks ⇒ Pays, probe checked by Hit | k = m in the cost clause of Sound | (k − m)(mass·a + moment·b) = 0 | true | none |
| 1.2(a)–(c) | band (1, 2), k = [−1, 1]; a_b = 0; j = interior(k) | ∫₁² r⁻² dr = 1/2; (1/2)(1/√2) = 0.353553; Λ({0 < q₁ < b}) = ∞; interior of cutOut(A) is the strict system, so equality | true | none |
| 1.3(a) | m = 0; m = 1, μ = 0 | truncated m − 1 = 0, factor 0, cost 0; cost 0 | true | none |
| 1.4 | w = 1, one stop [−1, 1], I a point, K = ℚ; w = −1; ⌊e^w⌋ variant | side = 3, ent = 0.776836 ≥ 0.707107; side = 1, ent = 0 ≥ −taper; (1/√2)·log 2 = 0.490129 < 0.707107 | true; the ceiling is needed | none |
| 1.5(a), (b) | w = 0 | entries in {−2..2}, log 5 = 1.609438 ≤ 3; 2e^w ≤ e^(w+1) as 2 ≤ e; data processing at d = 0, bound scanTime | true | none |
| 1.6(b) | ent(y) = w·taper | first: (w+3)τ − wτ = 3τ ≤ 8τ; second: 2(w+3)τ − wτ − ent(x) = (w+6)τ − ent(x) ≤ (w+8)τ − ent(x) | true | none |
| 1.6 Checks | X = O^I; X = Fl | charge(O^I, O^I) = 0 so fee = 0; 0 ≤ scanTime·((w+8)τ − ent), ent ≤ (w+2)τ | true | none |
| 2.7 | p not a prime of P; [K:ℚ] = 2, a ≡ 1 | earshot 0, fee 0, every Bonus; 2·(1/2)/Z = 1/Z | true | none |
| 2.8(a), (b) | a = 0, d = 0; depth bookkeeping | (0 + D)·n = 2·bar·n = scanTime (frame depth 2·bar, InterpolationAtRetainedPlacesPartII §1.3(c)); delayed depth scanTime − a·n; 0 ≤ 0 both ways | true | none |
| 2.9(b) | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2; T = ∅ | 2 ≤ 2.079442, 2 < 8; 3 > 1.386294, −2 ≡ 2 mod 4 with 2 ≤ e; Ω a point, every g constant | true; hypothesis needed | none |
| 2.10(a) | [K:ℚ] = 2, #L = 3, #I = 6, count = 2, n = 10 | taper/E = 24a/60a = 0.4 = 2·2/10; dialFee = 2·bar·n·y/(E·n); count·tonnage | true | none |
| 2.11(b) | ω = 0, k = 6 | 4 ≤ 4.158883; 1 + log 2 = 1.693147 < 4.158883 | true | none |
| 3.12(b)–(d) | t = 0; u = 0 | mute(0) = flood, meter ≈ 0; mute(t) ≤ flood; dim mute(t) ≤ dim mute(t+u) with mute(t+u) ≤ mute(t) gives equality | true | none |
| 3.13(b) | p = 2, j = 3, w = 0; j = 2 | n·fare = j·log p: 2.079442 ≥ 2; 1.386294 < 2 | true | none |
| 3.14(a), (b) | X = Fl; X = O^I; error terms | rangeLog(master) + 2 = n·master − n·fold + 2 ≤ n·fare(p, K_p) as n·fold ≥ fader^10 + 1 ≥ 2; (rangeLog + 8)/n = master − fold + 8/n ≈ master; L(Fl) = 0, L(O^I) ≈ F | true | none |
| 3.15(b), (e) | mast on L, masts on L ⊔ L; f = id; f killing a nonzero pin | unit·1·res(master), 2·unit·res(master) with multiple 1 and 2; SpanIso(X, id, X); dim image < dim X | true | none |
| 3.16(c), (d) | X = O^L; raft₂ at O^(L⊔L); d = 0 | vol ≈ 2·bar·1·bar² = 2·bar³; 4·bar³ = dim(fleet × fleet)/unit; ρ_0 = id, tautology | true | none |
| 4.17(b) | b = d; prod(b, d) | Access(b, b, id); mute(stereo(t, 0)) = mute(t) × flood | true | none |
| 4.19(d) | loud = 1 | loud ≤ 5·loud, loud + 1 ≤ 5·loud; slacks 4 and 3 | true | none |
| 4.20(f) | ι = ∅; ι a two-point antichain; ι = ℕ, F constant, P = Q | atTop = ⊥, True ⟺ False fails; 𝓟{a} ⊓ 𝓟{b} = ⊥, same; both sides Q | true with both hypotheses | none |
| 4.21(d), (e) | 𝒟 = ∅; 𝒟 = {∅}; ℓ = 1/2, t = 1/10, e = 1/100 | no set, not a filter; the family is F; μ(L∖L′) = 0.51 − 0.28 = 0.23 = 2t + 3e | true | none |
| 4.21(c) | s rings; s does not ring | (ℓ + e) − (ℓ − 2t − 2e) = 2t + 3e; ell + err ≤ 2·trim + 3·err; (1 + err)·ell ≤ ell + err as ell ≤ 1 | true | none |
| 4.22(a) | X = Fl; a dry f | forward by deep ≤ sonar; Y = widen(X, f), hot(X) ≤ hot(Y) of ≈ equal dimension, equal | true | none |
| 5.23 table | each of the fields (1)–(20) of RestrictionSpacesOfStationsPartVI §1.2 | (4) Strip x gives Size x as bar ≤ bar² for bar ≥ 1; (14) is 4.20(c) at +; (17) is stated here without the membership of track(A)(i), which is stronger | every field is covered | none |
| 5.23 Checks | germ ⊥; all colours 0 | (12) at X = Fl: false ⟺ true; fleet = ⊥ against 2·bar³ ≠ 0 | true | none |
| 5.25(d) | r = solo; r = big | unit = 1, dim = res x; res(Ej_12)·res x | true | none |
| 5.27 Delivered | K0 = 10^12; s.K0 = ★(10^12) + ε; swapped quantifiers | admissible; ★K for no real K; hypothesis falsified by the other real | as InterpolationAtRetainedPlacesPartIII §3.11(f) | none |

### Supplier citations of the *Needs:* lines

"Open head" is the head of the open pull request that adds the roadmap; "board design" is the accepted or latest design on the board, which is all that exists of that roadmap. A row "subject matches" means that I read the heading and the opening of the section and not each clause used.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes | read: Scenes, frames and cells |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | read: Worlds: hits, quietness, tags and carrying |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes | read: Reads, tests and recoverability |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | read: Flows, contexts, dominance and rebates |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | read: The flow laws |
| 1.1 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes | read: Probing |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | read: Slope sectors and their mass |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes | read: Sector types on stations |
| 1.1 | RestrictionSpacesOfStationsPartIV §1.1 | yes (open head) | subject matches | heading read only: Relative indices, lengths and gaps |
| 1.1 | RestrictionSpacesOfStationsPartIV §2.9 | yes (open head) | subject matches | heading read only: Crates |
| 1.1 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes | read: Atlases, chips and cells |
| 1.1 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 1.1 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | subject matches | heading read only: Hearing, coefficient modules and blends |
| 1.1 | InterpolationAtRetainedPlacesPartII 1.2 | yes (board design) | yes | read: Sceneries |
| 1.1 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | filed §9 read: E, Z = n·E, Z > 0; the layer digit is the family's expectation |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes | read: Scenes, frames and cells |
| 1.2 | PressureLawsAndTaggedPackets §1.2 | yes (open head) | yes | read: The measure Λ, masses and moments |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | read: Slope sectors and their mass |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | read: Worlds: hits, quietness, tags and carrying |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes | read: Reads, tests and recoverability |
| 1.3 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | read: The flow laws |
| 1.3 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes | read: Probing |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | read: Slope sectors and their mass |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | yes (open head) | subject matches | heading read only: Relative indices, lengths and gaps |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes | read: Atlases, chips and cells |
| 1.3 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | subject matches | heading read only: Hearing, coefficient modules and blends |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | read: Worlds: hits, quietness, tags and carrying |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 1.4 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes | read: Probing |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | read: Sensors and the pressure laws |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes | read: Kits, estates and the theorem |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | read: Slope sectors and their mass |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes (open head) | yes | read: Fresh sector desks |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes | read: Sector types on stations |
| 1.4 | InterpolationAtRetainedPlaces 2.7 | yes (board design) | yes | read: Boxes of integers |
| 1.4 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | filed §9 read: E, Z = n·E, Z > 0; the layer digit is the family's expectation |
| 1.5 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | read: Sensors and the pressure laws |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes | read: Decks |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (open head) | yes | read: Rank, entropy, data processing and the Ruzsa inequality |
| 1.5 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes | read: Sector types on stations |
| 1.5 | ActivationOfProjectedProductsPartII §1.3 | yes (open head) | yes | read: Copying and capacity |
| 1.5 | InterpolationAtRetainedPlaces 2.7 | yes (board design) | yes | read: Boxes of integers |
| 1.6 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes | read: Probing |
| 1.6 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | read: Grading |
| 1.6 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | read: Sensors and the pressure laws |
| 1.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes | read: Kits, estates and the theorem |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes (open head) | subject matches | heading read only: Relative indices, lengths and gaps |
| 1.6 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes | read: Atlases, chips and cells |
| 1.6 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 1.6 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | subject matches | heading read only: Hearing, coefficient modules and blends |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes | read: Reads, tests and recoverability |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 2.7 | GlobalAndLocalRegisters §2.6 | yes (open head) | yes | read: Good worlds and evaluation |
| 2.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | read: Bundles, capacity, cost and entropy readers |
| 2.7 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes | read: Namings, commands and clearness |
| 2.7 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | filed §9 read: E, Z = n·E, Z > 0; the layer digit is the family's expectation |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.3 | yes (board design) | yes | read: Programs and productions |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | read: Panels and cues |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | subject matches | heading read only: Bare reads and the size of images |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | read: Worlds: hits, quietness, tags and carrying |
| 2.8 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes | read: Reads, tests and recoverability |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes | read: Probing |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | read: Sensors and the pressure laws |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 2.8 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes | read: Namings, commands and clearness |
| 2.8 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes | read: Atlases, chips and cells |
| 2.8 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 2.8 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | yes | read: Pulses, heights and plays |
| 2.8 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | subject matches | heading read only: Rods and pens |
| 2.8 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | subject matches | heading read only: Hearing, coefficient modules and blends |
| 2.8 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | read: Working hypotheses |
| 2.8 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | read: Panels and cues |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes | read: Reads, tests and recoverability |
| 2.9 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | read: The flow laws |
| 2.9 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes | read: Probing |
| 2.9 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | read: Sensors and the pressure laws |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes (open head) | subject matches | heading read only: Crates |
| 2.9 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes | read: Atlases, chips and cells |
| 2.9 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | yes (board design) | yes | read: Boxes of integers |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | subject matches | heading read only: Hearing, coefficient modules and blends |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 2.10 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | read: Sensors and the pressure laws |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes | read: Kits, estates and the theorem |
| 2.10 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | filed §9 read: E, Z = n·E, Z > 0; the layer digit is the family's expectation |
| 2.10 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | read: Seats and quiet songs |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | read: Panels and cues |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | subject matches | heading read only: Bare reads and the size of images |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | read: Consequences of the flow laws |
| 2.11 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes | read: Namings, commands and clearness |
| 2.11 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | read: The mill |
| 2.11 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | subject matches | heading read only: Flyers |
| 2.11 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | read: Working hypotheses |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | subject matches | heading read only: Released albums, the shortfall and the peak |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | read: Panels and cues |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | subject matches | heading read only: Runs, cables and feeds |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | subject matches | heading read only: Bare reads and the size of images |
| 2.11 | InterpolationAtRetainedPlacesPartIV 1.3 | yes (board design (main of the board)) | yes | read: Radix packing and the entropy of a zip |
| 3.12 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes | read: Namings, commands and clearness |
| 3.12 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | read: The mill |
| 3.12 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes | read: The plant |
| 3.12 | RestrictionSpacesOfStations §5.18 | yes (open head) | subject matches | heading read only: Reduction operations |
| 3.12 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | read: The residue field and the residue map |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | read: Detection, length, rank–nullity and modularity for zones |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | subject matches | heading read only: Runs, cables and feeds |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 3.13 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes | read: The plant |
| 3.13 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes | read: Atlases, chips and cells |
| 3.13 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 3.13 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes | read: Density and volume |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | read: Matrices at a station |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | read: Spaces, laws, plots, legal elements |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | read: Legality on internal types |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | subject matches | heading read only: Provisions |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | read: Working hypotheses |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 3.14 | RestrictionSpacesOfStations §5.18 | yes (open head) | subject matches | heading read only: Reduction operations |
| 3.14 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 3.14 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes | read: Density and volume |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | read: Matrices at a station |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | subject matches | heading read only: Laws of orders of magnitude |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | read: The residue field and the residue map |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | read: Detection, length, rank–nullity and modularity for zones |
| 3.14 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | subject matches | heading read only: Provisions |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | read: Working hypotheses |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | subject matches | heading read only: Bare reads and the size of images |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 3.15 | RestrictionSpacesOfStations §5.17 | yes (open head) | subject matches | heading read only: Reduction data and gauges |
| 3.15 | RestrictionSpacesOfStations §5.18 | yes (open head) | subject matches | heading read only: Reduction operations |
| 3.15 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes | read: Density and volume |
| 3.15 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | subject matches | heading read only: Walls, the raise, digits, prunings and bows |
| 3.15 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | read: Spaces, laws, plots, legal elements |
| 3.15 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | read: Closure rules of legality |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | read: Length categories at a scale |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | read: Detection, length, rank–nullity and modularity for zones |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | read: Working hypotheses |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | read: Cards, cubes and carts |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | subject matches | heading read only: Keys |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | subject matches | heading read only: Runs, cables and feeds |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.23 | yes (board design) | subject matches | heading read only: Tapped reads |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | read: Axes and the section contract |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 3.16 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes | read: The plant |
| 3.16 | RestrictionSpacesOfStations §2.8 | yes (open head) | subject matches | heading read only: Rolls |
| 3.16 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | yes | read: Pulses, heights and plays |
| 3.16 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | subject matches | heading read only: Rods and pens |
| 3.16 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | subject matches | heading read only: Walls, the raise, digits, prunings and bows |
| 3.16 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | read: Spaces, laws, plots, legal elements |
| 3.16 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | read: Closure rules of legality |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | read: The residue field and the residue map |
| 3.16 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (board design) | yes | read: Signatures |
| 3.16 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | read: Length categories at a scale |
| 3.16 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | subject matches | heading read only: Provisions |
| 4.17 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | read: Bundles, capacity, cost and entropy readers |
| 4.17 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes | read: Namings, commands and clearness |
| 4.17 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes | read: The plant |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 4.17 | HyperfiniteLengthCategoriesPartIII 2.5 | yes (board design) | subject matches | heading read only: Pins |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 4.19 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes | read: The plant |
| 4.19 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 4.19 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | subject matches | heading read only: Rods and pens |
| 4.19 | RestrictionSpacesOfStationsPartV §2.8 | yes (open head) | subject matches | heading read only: Winds: gusts, ballasts, strokes, jibs and nibs |
| 4.19 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | subject matches | heading read only: Walls, the raise, digits, prunings and bows |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | read: Matrices at a station |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | subject matches | heading read only: Hearing, coefficient modules and blends |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | yes (board design (main of the board)) | yes | read: Benches and late desks |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | yes (board design (main of the board)) | yes | read: Colours at a desk |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | yes (board design (main of the board)) | yes | read: Colours on a bench |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 4.20 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes | read: The plant |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | yes (open head) | yes | read: Pixels, buoyant data and boats |
| 4.20 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 4.20 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | subject matches | heading read only: Walls, the raise, digits, prunings and bows |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | read: Matrices at a station |
| 4.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | read: Cards, cubes and carts |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.16 | yes (board design (main of the board)) | yes | read: Colours on a bench |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.17 | yes (board design (main of the board)) | yes | read: Readings along benches |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes (open head) | subject matches | heading read only: Stamps, slots and cells |
| 4.21 | RestrictionSpacesOfStationsPartV §1.3 | yes (open head) | yes | read: The mesh measure, clipping and fogs |
| 4.21 | RestrictionSpacesOfStationsPartV §1.4 | yes (open head) | yes | read: Integrals of native integrands; the cloud |
| 4.21 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes | read: Density and volume |
| 4.21 | RestrictionSpacesOfStationsPartV §3.10 | yes (open head) | subject matches | heading read only: Rooms, ghosts and berths |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | subject matches | heading read only: Laws of orders of magnitude |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | subject matches | heading read only: Internal finitely supported measures |
| 4.21 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | subject matches | heading read only: Cores, reach and the still bound |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 4.22 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes | read: Lands |
| 4.22 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | subject matches | heading read only: Rods and pens |
| 4.22 | RestrictionSpacesOfStationsPartV §2.8 | yes (open head) | subject matches | heading read only: Winds: gusts, ballasts, strokes, jibs and nibs |
| 4.22 | RestrictionSpacesOfStationsPartV §3.10 | yes (open head) | subject matches | heading read only: Rooms, ghosts and berths |
| 4.22 | RestrictionSpacesOfStationsPartV §3.14 | yes (open head) | subject matches | heading read only: Exchanging p against U on a berth |
| 4.22 | RestrictionSpacesOfStationsPartV §3.16 | yes (open head) | subject matches | heading read only: Notes, taxes and visas |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | subject matches | heading read only: Widths and live slots |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | read: Matrices at a station |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes | read: The mask page and the price page |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | subject matches | heading read only: Plus slots and air |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | read: The residue field and the residue map |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | read: Detection, length, rank–nullity and modularity for zones |
| 4.22 | InterpolationAtRetainedPlaces 3.14 | yes (board design) | subject matches | heading read only: Common denominators and twists |
| 4.22 | InterpolationAtRetainedPlaces 5.17 | yes (board design) | subject matches | heading read only: Posted tags; dispatch, solo and duo |
| 4.22 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | subject matches | heading read only: Provisions |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.23 | yes (board design) | subject matches | heading read only: Tapped reads |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | read: Axes and the section contract |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | read: The cold contract |
| 4.22 | InterpolationAtRetainedPlacesPartIV 4.17 | yes (board design (main of the board)) | yes | read: Readings along benches |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes | read: The prism statement holds |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes | read: Branch kernels, the tag rule and WAPI |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.1 | yes (open head) | yes | read: Pixels, buoyant data and boats |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.2 | yes (open head) | yes | read: The fairness hypothesis |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (board design) | yes | read: Zones and their lattice |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | read: Detection, length, rank–nullity and modularity for zones |
| 5.23 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | subject matches | heading read only: Provisions |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | read: Axes and the section contract |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | read: The cold contract |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.26 | yes (board design) | yes | read: The hot contract and the record of the contracts |
| 5.23 | InterpolationAtRetainedPlacesPartIV 2.6 | yes (board design (main of the board)) | yes | read: The width rule and the scope law |
| 5.23 | InterpolationAtRetainedPlacesPartIV 5.26 | yes (board design (main of the board)) | yes | read: The cold-slot theorem |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.3 | yes (open head) | yes | read: Hoisting a printing |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.4 | yes (open head) | yes | read: The statement |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | yes (open head) | subject matches | heading read only: Pages, trials and factories |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | yes (open head) | subject matches | heading read only: Tensor units, universal orders and the gauge law |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | subject matches | heading read only: Plus slots and air |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | subject matches | heading read only: Views, stage data and soundstages |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | subject matches | heading read only: The canopy |
| 5.24 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | subject matches | heading read only: Provisions |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | subject matches | heading read only: Nil sales |
| 5.24 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes | read: Showpieces and the target |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | read: Axes and the section contract |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | read: The cold contract |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.26 | yes (board design) | yes | read: The hot contract and the record of the contracts |
| 5.25 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | read: The mill |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | read: Quotes, clients, carts and the raw sale |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | subject matches | heading read only: Synchronised cuts |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | subject matches | heading read only: Rooted and watered plates, spans and rebased sheets |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | subject matches | heading read only: The section page |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | subject matches | heading read only: Plus slots and air |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | subject matches | heading read only: The collection's sequences of scales; internal permutations |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | read: Detection, length, rank–nullity and modularity for zones |
| 5.25 | InterpolationAtRetainedPlacesPartIII 2.10 | yes (board design) | subject matches | heading read only: The concert, the recital and the home objects |
| 5.25 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes | read: Showpieces and the target |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | subject matches | heading read only: Runs, cables and feeds |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | read: Axes and the section contract |
| 5.26 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | read: The mill |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 5.26 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | read: Cards, cubes and carts |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | subject matches | heading read only: Keys |
| 5.26 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes | read: Showpieces and the target |
| 5.26 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | subject matches | heading read only: Sharp masks |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | subject matches | heading read only: Runs, cables and feeds |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | read: Axes and the section contract |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | read: The cold contract |
| 5.27 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | read: The world rules |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | read: Witt prisms |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes | read: The prism statement holds |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes | read: Branch kernels, the tag rule and WAPI |
| 5.27 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes | read: Yields, zooms, chutes and deliveries |
| 5.27 | RestrictionSpacesOfStationsPartVI §1.4 | yes (open head) | yes | read: The statement |
| 5.27 | RestrictionSpacesOfStationsPartVI §5.31 | yes (open head) | yes | read: The headline |
| 5.27 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes | read: The veto |
| 5.27 | SimultaneousArithmeticRealization 3.15 | no accepted text; its filed text only | as filed | filed §15(e) read: Audience; the layer digit is the family's expectation |
| 5.27 | SimultaneousArithmeticRealization 4.16 | no accepted text; its filed text only | as filed | filed §16 read: hosts, Hospitality under WAPI; the layer digit is the family's expectation |
| 5.27 | SimultaneousArithmeticRealization 4.17 | no accepted text; its filed text only | as filed | filed §17(a) read: Uniform(K0); the layer digit is the family's expectation |
| 5.27 | HyperfiniteLengthCategories 2.5 | yes (board design) | subject matches | heading read only: Transfer and the quotation |
| 5.27 | HyperfiniteLengthCategoriesPartV 1.2 | yes (board design) | yes | read: Observers, nearness, the specification, ready |
| 5.27 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | subject matches | heading read only: Views, stage data and soundstages |
| 5.27 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | subject matches | heading read only: Provisions |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.18 | yes (board design) | subject matches | heading read only: Retail |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.19 | yes (board design) | subject matches | heading read only: Finite menus |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | read: Working hypotheses |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | subject matches | heading read only: Nil sales |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes | read: Showpieces and the target |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.12 | yes (board design) | yes | read: The premiere |
| 5.27 | InterpolationAtRetainedPlacesPartIII 5.26 | yes (board design) | yes | read: The hot contract and the record of the contracts |
| 5.27 | InterpolationAtRetainedPlacesPartIV 2.11 | yes (board design (main of the board)) | yes | read: The sections theorem |
| 5.27 | InterpolationAtRetainedPlacesPartIV 5.26 | yes (board design (main of the board)) | yes | read: The cold-slot theorem |

The filed text's opening paragraphs (scope, suppliers, hypotheses, statuses, ownership, notation) were compared as well as its 27 numbered sections; apart from R01, each section is carried with its hypotheses, constants and quantifier order, the clauses the README adds being listed in its Conventions. C02 concerns citations that lost their section numbers; none is re-pointed.

Filed text: 27 sections compared; departures: R01

## Not verifiable

- **SimultaneousArithmeticRealization.** No design or package text of it is on the board, only its filed text; the seven citations of its §§2.9, 3.15, 4.16 and 4.17 (and §§2.7 and 2.8 in the Conventions) follow the layer numbering that the family's Parts II and III use for it. Their content agrees with its filed §§7, 9, 15(e), 16 and 17(a); the layer digit cannot be confirmed until that roadmap has a text.
- **InterpolationAtRetainedPlacesPartIV.** Its text is a design on the board's main branch that has not been accepted, and it is not in the merge order; the eleven citations were checked against that design.
- **The seven board designs** (InterpolationAtRetainedPlaces and its Parts II and III, HyperfiniteLengthCategories and its Parts II, III and V): section ids and clauses can still move when their packages are written.
- **OAI26lib beyond Perform.lean.** The other library files (Marina, Tide, Radio, Lighthouse, Foyer, RankCircuits/Rectangle/Probe) are not in the sources cache, so the declaration names on the locator lines, the T2 routes ("the library's steps") and the filed claim that every theorem is proved there were not checked.
- **The T2 steps themselves** (for example the passage from cone hits to band hits in 1.3(a), the identity meter = fee at good worlds in 2.7(b), the panel letter of 4.22(b)): the README gives the library's steps in order and no complete argument, as its status T2 says.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are machine-written, unrefereed, in a repository under Apache-2.0 whose copyright line is not filled in (the manifest's version notes); `Suggested.lean` declares nothing, so no formalisation is reused.
- Not tested: OAI26lib carries 79 of 88 locators; only Perform.lean was readable, so wording and arrangement were compared with the manuscripts and with the library's folder names alone.
- Two suppliers this roadmap cites, InterpolationAtRetainedPlacesPartIV and SimultaneousArithmeticRealization, are absent from the merge order (this roadmap stands directly after InterpolationAtRetainedPlacesPartIII); the dependency check reports no problem for them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "31d1c37a5467073470de47192abd405ec0996041", "job": "RT-InterpolationAtRetainedPlacesPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
