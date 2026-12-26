<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46713#issuecomment-8101496897 -->
Red team round 2 pass b (claude) of 3622c67

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources (9 at the printed locators of OAI26TSF; 10 docstrings and statements of OAI26lib in its files Headroom, ThroughSlot, Hem, Chair, Backrow, AllCast and Guard), none shared beyond formulas and the collection's names; largest share OAI26lib, 28 of 28 Locators lines (OAI26TSF is cited in the Comparisons only); contents compared with OAI26lib (two folders, Sections and Blues, 45 files, grouped here many to one into 26 sections in five layers whose boundaries are not the folders') and with OAI26TSF §§15.1–15.2: independent.

**Research link:** The sections theorem (2.11) and the cold-slot theorem (5.26) are two fields of the hall from which InterpolationAtRetainedPlacesPartV proves interpolation at all retained places (OAI26TSF Theorem 15.1; OpenAI, 2026), which the collection applies to zeros and ranks of elliptic L-functions and to Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF §15.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0) and OAI26TSF (OpenAI Math Release preprint, 2026), both unrefereed. Field: mathematics. No cited author matches the pull request's author. Lowest rung far above the pins.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

Accepted; two small corrections and one question for the author, none blocking. Every correction of round 1 is repaired at this head and no repair introduced an error. The full pass was run again: all 28 sections of the README and the whole of `Suggested.lean` were read, every statement and Check was recomputed (table below), all 244 supplier citations of the `*Needs:*` lines were resolved and the 85 distinct supplier sections they name were opened, the seven Mathlib declarations were opened at the pin, and the statements of 2.5, 2.8, 5.22 and 5.26 were compared with the library's declarations.

**Source independence:** 19 passages compared with 2 sources (9 at the printed locators of OAI26TSF; 10 docstrings and statements of OAI26lib in its files Headroom, ThroughSlot, Hem, Chair, Backrow, AllCast and Guard), none shared beyond formulas and the collection's names; largest share OAI26lib, 28 of 28 Locators lines (OAI26TSF is cited in the Comparisons only); contents compared with OAI26lib (two folders, Sections and Blues, 45 files, grouped here many to one into 26 sections in five layers whose boundaries are not the folders') and with OAI26TSF §§15.1–15.2: independent.

**Research link:** The sections theorem (2.11) and the cold-slot theorem (5.26) are two fields of the hall from which InterpolationAtRetainedPlacesPartV proves interpolation at all retained places (OAI26TSF Theorem 15.1; OpenAI, 2026), which the collection applies to zeros and ranks of elliptic L-functions and to Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF §15.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0) and OAI26TSF (OpenAI Math Release preprint, 2026), both unrefereed. Field: mathematics. No cited author matches the pull request's author. Lowest rung far above the pins.

## The corrections of round 1, one by one

Round 1 raised no finding. Its six small corrections, one format note and one question stand as follows at this head.

| Round 1 remark | Status | Witness at this head |
| --- | --- | --- |
| pass a, C01: the integer box of InterpolationAtRetainedPlaces is its §2.7, not §2.8 | repaired | Conventions, line 46: "Box(w, x) of 1.1 is not the integer box of InterpolationAtRetainedPlaces §2.7". That design's §2.7 is headed "Boxes of integers". |
| pass a, C02: 2.7 uses the dial's k and 2.10 uses Pass without citing their sections | repaired | 2.7 Needs, line 326: "InterpolationAtRetainedPlacesPartII 2.11"; that section defines k = logUnit(n)·rolls and W = k·log 2/n. 2.10 Needs, line 409: "RestrictionSpacesOfStationsPartII §1.2"; its (b) defines Pass and its (c) gives ht(natMat m) ≤ logSize m. |
| pass b, C01: definitions by cases, the vector-space Checks and the Check of 3.13 used sections their Needs lines did not list | repaired | 2.10 and 5.20 Needs: "HyperfiniteLengthCategories 4.11" (its (b): a definition by cases with plot condition and branches is a plot). 0.27, 2.9 and 5.24 Needs: "HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only)". 3.13 Needs: "PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 (for the Checks only)"; §1.3 has the unit law e_(F,U)(1) = 0 when 0 ∉ U. |
| pass b, C02: two homonym entries named words the cited roadmaps do not have | repaired | Line 51: "RestrictionSpacesOfStationsPartVI (clip, as in its clipHull, not the clips of 2.5; …)"; the entry for SimultaneousArithmeticRealizationPartIV is gone. |
| pass b, C03: the six conclusions of 5.26 against the five clauses of the supplier | repaired | Line 904: "InterpolationAtRetainedPlacesPartIII §5.25(b) numbers these conclusions in five clauses: (1) and (2) together are its clause 1, and (3)–(6) are its clauses 2–5." Checked against that design: its clause 1 is the three pages and Sale; clauses 2–5 are the zones of ev, of br, of maskCols, and the bound of MM. |
| pass b, C04: the descent of the identity from Y to (Y ⊔ T)/T was said to need Y ⊓ T = ⊥ | repaired | 0.27, line 64: "carries Y into Y ⊔ T, and both Y ⊓ T and ⊥ into T, so it descends from Y/(Y ⊓ T) to (Y ⊔ T)/T and, for all Y and T, from Y to (Y ⊔ T)/T". Recomputed on K²: for Y = T a line the map Y → Y/Y is the zero map of a line, defined and not injective, as the second Check says. |
| pass b, question: which section defines the internal sum Σ_i μ(s_i) | answered | 4.18, line 644, and 5.22(b), line 785: "the hyperfinite sum over all of I (HyperfiniteLengthCategoriesPartII §4.10(b))"; that clause reads hsum_s f = ∫f d count(s). Both Needs lines list HyperfiniteLengthCategoriesPartII 4.10. |
| pass a, N01: the six suppliers that are board designs are cited without the section sign | settled as not actionable in this package | The reason given holds: those six roadmaps are not yet in the roadmap repository, the Conventions (line 33) describe the form, each id carries its roadmap's full name, and the section check reports no finding (output below). Not raised again. |

No repair introduced an error: the thirteen citations the repair added were each opened again (rows of the citation table below), and the two sentences it added to statements (0.27 opening, 5.26 numbering) were recomputed.

## Findings

None. No statement, Check, route or citation was found false, unowned or overclaimed.

## C01 — The record of the contracts at InterpolationAtRetainedPlacesPartIII §5.26(c) is called Ledger there, and "hall" names another object of that roadmap

A reader who follows the second bullet of the Downstream consumers (line 952: "the hall that records them (its §5.26(c))") into InterpolationAtRetainedPlacesPartIII finds no hall at §5.26(c). That section defines *Ledger* ("Ledger, under WAPI, means: Regatta … and, for every run with OffBook, Span(run), Guard(run) and Launch(run)"), and in that roadmap the hall is the whole object of the performance's pair register (its Summary and §2.6). InterpolationAtRetainedPlacesPartV says so itself in its Conventions: its hall "is the record of the contracts of its §5.26(c), which it writes Ledger, its hall being the object of its §2.6".

The smallest change: in that bullet, write "and the record Ledger of them (its §5.26(c)), which InterpolationAtRetainedPlacesPartV calls a hall". The Summary and the first bullet speak of the hall of InterpolationAtRetainedPlacesPartV and are right as they stand.

## C02 — The route of 3.13(c) does not say why benches exist, and the Needs line lacks the section that gives a ticket

Section 3.13 has status T1 (the route is complete), and (c) ends "With PrismAPI and OffBook, benches exist", yet the route of (c) only treats the first sentence and then uses the nonemptiness (it cites `Filter.atTop_neBot`, which needs a nonempty preorder). An implementer has to find the witness. It is the bench (Sock, lot(cubeKey 0), 0): cubeKey 0 is a ticket under PrismAPI and OffBook (InterpolationAtRetainedPlacesPartII §5.34; the tickets are nonempty by the cube stock of its §5.33), Feed(lot k) holds for every ticket (InterpolationAtRetainedPlacesPartIII §5.21(d)), and 0 lies in every zone. The library does exactly this (OAI26lib Bl/Chair.lean, the instance of nonemptiness).

The smallest change: add to the route of (c) the sentence "Benches exist: the lot of the ticket cubeKey 0 with the pin 0 is one", and add InterpolationAtRetainedPlacesPartII 5.29 (tickets, which the statements of (c) and (d) name) and InterpolationAtRetainedPlacesPartII 5.34 to the Needs line and the Layer 3 Dependencies. Both are sections of a roadmap 3.13 already cites, so no edge between roadmaps changes.

## Questions for the author

- Comparison 1 of the Scope (line 980) says the manuscript's section B_w has length vw "by its §8.2.3 (p. 177)". Definition 15.2 itself states the length and the height with no reference. On p. 177 the sentence that announces the computation of Section 15.1 is the last sentence of §8.2.2 (OAI26TSF line 8757, two lines above the heading of §8.2.3), and §8.2.3 says that a fresh sector input attains the nominal entropy with height zero without using the word length. Is §8.2.3 the intended locator, or the end of §8.2.2? I could not decide which of the two the manuscript's proof relies on, so this is a question and asks for no change.

## The running table: `Suggested.lean`

The file declares nothing: one module docstring, one import (`Mathlib.LinearAlgebra.Isomorphisms`), an empty namespace. There is therefore no declaration, binder, instance context or universe to compare, and no `#check` comparison to make (no Lean was run in this pass, which is read-only).

| Headline theorem (README) | Statable at the pins? | Named in the docstring with what it lacks? |
| --- | --- | --- |
| Sections theorem, 2.11 and 5.28(a) | no: runs, axes, Bound, Span, Starry, the scale relations and R_G exist in no pinned library | yes |
| Cold-slot theorem, 5.26 and 5.28(b) | no: Guard, Colored, the pages, printings, NilSale are absent | yes |
| Coloured printing, 5.28(c) | no: same carriers | yes |
| Second isomorphism theorem for zones, 0.27 | no: length categories at a scale are absent; the pinned Tau Ceti has finite-length abelian categories (`TauCeti/CategoryTheory/Abelian/Length.lean`) and the submodule form (`TauCeti/LinearAlgebra/Submodule/Quotient.lean`, over Mathlib `LinearMap.quotientInfEquivSupQuotient`), neither of which carries a scale or residue-valued lengths | yes |

No headline is forced through a stand-in, nothing is padding, there is no `set_option`, no sorry'd data and no `lemma`.

## The adversarial pass: README targets

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.27(a)–(c) | K²: Y, T distinct lines; Y = T a line; Y = ⊥; T = ⊥; Y ≤ T | distinct: dim((Y ⊔ T)/T) = 2 − 1 = 1 = dim Y − 0. Y = T: both sides of (a) have dim 0; Y → Y/Y is 1 → 0, not injective, so (c) needs Y ⊓ T = ⊥. Y ≤ T: source Y/Y and target T/T both 0. T = ⊥: identity of Y | true; route uses only §2.7(d), §3.9(c), §3.13(a) of the supplier, each opened | none |
| 1.1(a) | u = 0, coordinates 1 + 1; u < 0 | 2 > e^0, 2 ≤ e^1; integer with abs. value ≤ e^u < 1 is 0 | true | none |
| 1.1(b) | k = 2: coordinate −1 at w = 0; coordinates 2 and −2 at w = log 2 | 2e^0 = 2 < 4, −1 ≡ 3, least absolute residue −1; at w = log 2, 2e^w = 4 = 2^k and 2 ≡ −2 mod 4 | true; strictness needed, as its Check says | none |
| 1.1 conventions | residue of 2 at k = 2 | least absolute: 2·2 = 4 ∈ (−4, 4], value +2; two's complement of 10: −2; they agree when 2\|c\| < 2^k | true | none |
| 1.2(c), Check | 1 and 2·1 | row weights 1 = e^0 and 2 = e^(log 2); Budgeted(2·1, 0) fails on the coordinate 1 | true | none |
| 1.3(a), (b) | u = w = 0, m = 55, k = 12 and k = 11; m = 2 | log 55 = 4.007 ≥ 4; 8.007 ≤ 12·log 2 = 8.318; 11·log 2 = 7.62 < 8.007; route: log 2 + v + 1 ≤ v + 2 < v + 4 ≤ k·log 2, u + 1 − log m ≤ −3. m = 2: 1 + 2·0 = −1 + 2·1 | true; hypothesis u + 4 ≤ log m needed | none |
| 1.3(d) | span_f(a) = 0, u < 0 | W ≥ span_f(a) ≥ 0, so nW + 1 ≥ 0 and 1.1(c) applies at radius nW + 1: #T·(nW + 3)/n | true | none |
| 1.3(f) | the three inequalities of its route | n·x − n·fold + 4 ≤ log m − 6; ≤ k·log 2 − 6; n·y + log m − n·fold + 4 ≤ k·log 2 + 1 − 6 = k·log 2 − 5 | (e) applies | none |
| 2.4(d) | x = 0 | (b) with k = cubeKey 0, M = 1: dim axis(0) ≤ unit·res 0 = 0, so ⊥ | true | none |
| 2.5(a), (b) | (0, x) at m = 1 | 0 ≤ logSize 1 = 0; x + 0 ≤ master ≤ widthTape; conclusion unit·res x ≤ dim(⊥ ⊔ axis x) | (b) follows with 2.4(d) | none |
| 2.5(a) hypotheses | fader = Ej_75 ≥ 2 | fader^10 ≥ 1024 ≥ 10, so 10 ≤ n·fold from tix + fader^10 ≤ n·fold | true (supplier §5.28 opened) | none |
| 2.5(c) | bar = v(R) ≥ 2 | 12·bar² + 4 ≤ bar^6 (52 ≤ 64 at bar = 2); bar^6 moderate at R, below rolls = Q_(5·10^8); rolls ≤ 2·widthTape; so 6·master + 2 < widthTape | true | none |
| 2.6(g) | w = min(x, logSize m) | 0 ≤ w (m ≥ 1), w ≈ x; y + logSize m ≤ master + master + 1 ≤ widthTape | 2.5(a) applies at (w, y) | none |
| 2.7(b) | n = 3; base^rolls in place of base^(rolls−1) | L = ⌊4.328⌋ = 4, 3 ≤ 4·log 2 + 1 = 3.773; with base^rolls the inequality is n ≤ 1 | true; rolls − 1 is the last seat | none |
| 2.7(c) | 2.5(a) at (0, 1, base^(rolls−1)) | 0 ≤ logSize; 1 + logSize ≤ widthTape + 1/n by (b); image of axis(1) has dim ≥ dim axis(1); kernel 0 | true | none |
| 2.8(b) | (y, bar − y, bar) | unit·res y + unit·res(bar − y) = unit·B; meet has dim ≤ 0 | true | none |
| 2.8(c), Pass → Ready | x = y a width, A = 2·1; the wrong variant "x + ht A ≤ y" | ht(2·1) = log 2/n tiny: Pass(x, x, 2·1) holds, x + log 2/n > x; widths are moderate at d (supplier §1.1) and bar is not, so y + 1 < bar | true; Ready must compare with bar | none |
| 2.9, Check | X = B = K², Y = ⟨e₁⟩, T = ⟨e₂⟩ and T = ⟨e₁ + e₂⟩ | (a, b) ↦ (a, 0); (a, b) = (a − b)e₁ + b(e₁ + e₂) ↦ (a − b, 0) | baste depends on T | none |
| 2.10(b) | m = 1 | logSize 1 = 0 forces x ≈ 0, dim V(x) = 0; vx(y, w, 1) bijective for y ≈ w | agrees with the Check of the supplier's §3.8 | none |
| 2.10(d) | clauses (1)–(9) of the supplier's §3.8 | each matched to Bound(1)–(4), den = ⊥, (a), the crop, (b) | all nine covered | none |
| 2.11(a) | x < 0, x > bar | clamp gives width 0 or bar: dim ≤ unit·res(bar) = unit·B | field (2) holds for every x | none |
| 3.12(b) | g = 0; classical check with φ = id and φ = 0 | g = 0: heardEnt(id) ≤ crowd. Classical: H(X) + H(φZ) ≤ H(X + Z) + H(φX) follows from H(X + Z) ≥ H(φZ) + H(X \| φX) | true; equals the supplier's (e) at b = 0 | none |
| 3.13(a), (b) | f = 0; two basic sets | basic set of 0 is {Late}; the set of (f, g) lies in both; each basic set is nonempty by 3.12(a) (Vanish and Steps for the same d) | filter proper | none |
| 3.14(b) | g = 0 | listen = 0 ≲ 0, ZeroCue(0) | consistent; route: ker(f, g) ⊆ ker f with equal dimensions | none |
| 4.16(b), Check | w ≤ 6·loud | 6·master·n + 2n ≤ widthTape·n = k·log 2; 5·loud + 1 ≤ 6·loud as loud ≥ 2 | true; radius 6·loud for readers would leave differences outside (b) | none |
| 4.16(g) | Pass(x, y, A), y ≤ bar | n·ht A ≤ n·(bar + 1) ≤ n·master = loud; loud + rowHt A + 2·surcharge ≤ 5·loud | Mild | none |
| 4.18(c), (d) | I empty; one slot t | Σ = 0 forces x = 0 and a ∈ axis(0) = ⊥; one slot: u = μ_t ≤ Σ = μ_t, Size(μ_t) from Spot | true | none |
| 5.19, Checks | band (1, 2) with t = 1; with t = 2·bar | μ = log 2 = 0.6931 < 1; 2·bar ≤ bar² but 2·bar > bar | Lamp strictly stronger than Spot | none |
| 5.20(c), Check | y = μ_s | dim ribbon ≥ dim V(x) + dim X(s) − dim X(s) = dim V(x) = dim of a graph | consistent | none |
| 5.21(b), Check | A = B = 0 | br(s, 0) = 2·br(s, 0) = 0, not bijective when unit·res(log 2) > 0 | Full needed | none |
| 5.22(b), (c) | I empty; one lamp, x = μ_s; one lamp, res x > res μ_s, y = x | 0 = unit·min(res x, 0); rank id = unit·res μ_s; rank = unit·res μ_s < unit·res x, so both clauses of (b) fail without x ≤ Σ μ | true as corrected; the library's reach_rank carries the hypothesis | none |
| 5.23(a), Check | fore, aft at a notch x | t·(log(x/a) + log(b/x)) = t·log(b/a); fore.b = x = aft.a, so apart | 5.22(d) applies at μ_s | none |
| 5.24(a), Checks | graph of 2x on K against itself and against K × K; X = 0, Y = K, R = 0 × K, T = ⊥, sample never true | 0 + 1 ≤ 1; 1 + 1 > 1; 0 + 0 ≤ 1 with R ≠ T | true; sample(0) needed | none |
| 5.25(c), Check | the zero cart | the supplier's "bought at c" allows A = 0, so the zero cart is filled at every client; targetCart = castBox × ker ev | consistent | none |
| 5.26 | clauses (1)–(6) against 5.23(c), 5.25(c), 5.20(d), 5.24(c) and the library's colored_jazz | eight fields of the library's structure against six conclusions (three pages count as one) | all covered | none |
| 5.28 | (a)–(c) | PrismAPI and WAPI are proved in the supplier's §§3.8 and 4.9(d); NilSale under OffBook and PrismAPI | follows | none |

Counts: 28 sections read, 0 Lean declarations, 31 Checks and the 3 conventions with witnesses recomputed (all true, none vacuous, none a restatement), 7 Mathlib declarations opened at the pin with their files, 15 printed locators of OAI26TSF verified, 7 library files opened and their declarations compared, 244 supplier citations resolved (85 distinct sections opened).

## Supplier citations of the sections

The pull request adds every section, so every `*Needs:*` citation of another roadmap has a row. "open head" is the head of the open pull request that adds the roadmap; "board design" is the accepted design on the board. A note "as above" means the note of the first row that cites the same section: the same clauses are used.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | length categories at G; axiom (Z) gives ker(U, f); (RN) |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) U ≤ V with dim V ≤ dim U gives U = V, dim U = 0 iff U = ⊥; (c) rank–nullity, products; (d) modularity |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | algebraic length categories, with vector spaces as an instance; Checks only |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (a) objects (wire, num, den); (c) dim X = dim num − dim den; (d) hull(Y) = (Y ⊓ num) ⊔ den |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | (a) descent: f(num) ≤ num and f(den) ≤ den; (b) dim(X × Y) = dim X + dim Y |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injective iff f x = 0 forces x = 0 at ⊤; injective with dim Y ≤ dim X is bijective; surjective with dim X ≤ dim Y is bijective; (b) inverses |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | (a) a zone Y as the object (A, Y, ⊥); quotients X/U with dim X − dim U; it does not state the second isomorphism theorem |
| 1.1 | InterpolationAtRetainedPlaces 2.6 | yes (board design) | yes | (a) ent_c(f) ≤ Σ_i ent_c(f(·)(i)) for finite I, under the flow laws |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | (d) the quiet bound H_d(f)/E ≤ 1/n |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | (a) record, replay by least absolute residues; (b) Within and its laws, Timbre; (c) sing, drive, shades |
| 1.1 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a) panels, record∘replay = id, spools; (b) floor, call, hear, the tuner |
| 1.1 | InterpolationAtRetainedPlacesPartII 2.11 | yes (board design) | yes | k = logUnit(n)·rolls, W = k·log 2/n, rolls/2 ≤ W ≤ rolls |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, contexts, Dom with a spectator |
| 1.1 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 1.2 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | (c) strut(table A) = track A for OK A; slide(d) = track(natMat d) |
| 1.2 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | as above |
| 1.2 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | as above |
| 1.2 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (a) act; (b) surcharge, third bound; (c) overhead moderate at u |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes | rowHt(A) = log⁺ N(A) |
| 1.2 | RestrictionSpacesOfStations §1.3 | yes (open head) | yes | u-guarded matrices; (c) the bound on integer vectors |
| 1.2 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes | (b) a function of maps of type K has type K |
| 1.3 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | yes | flyers, fold = N^(−10), tix = (n + 1)^(−2), Print |
| 1.3 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit, tickets = ★U |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | as above |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | yes | (a) Curtained; (b) Released with Within(n(span(a) − fold)); (c) flickers |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | as above |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | (b) the size–image law: val dim(zone(x).image f) ≈ heard(x, f) |
| 1.3 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | (a) projection along an arrow; (c) ores and fineness |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | as above |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | as above |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook; bar, master = bar², fader = Ej_75; rolls/2 ≤ widthTape ≤ rolls; tix + fader^10 ≤ n·fold |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | as above |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey, cardKey, cartKey |
| 2.4 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | yes | (a) the high scenery is Curtained |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a) unit = res(strings) > 0, volume strings·width; (c) lots, cables, pull, push, both; (d) Feed, combine |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | as above |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its bounds |
| 2.4 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | (a) grids, gloss, κ-scoped; (b) grid motors, strut(M) = track(A) when M represents A; (c) grid actions |
| 2.4 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | (iv) dim U ≤ res vol; (v) zones of ores, images along projections, products |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of propositions and quantifiers |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | as above |
| 2.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes | (a) R = QS_(3·10^8), rolls = QN_(5·10^8); bar = v(R) |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | yes | logUnit, base, slide, Canopy (five clauses) |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | as above |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | as above |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap; (d) step, fare(p, step(p, x)) ≈ x |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | as above |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | (a) ≼, ≺, ≤ₐ, =ₐ; (b) their laws |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (b) scales, v(G) ≥ 2; (d) moderate and tiny elements and their closure |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | (b) 1 ≺ Q_j at Q_i for i < j; (c) v(QS_i) equivalent to Q_i; (e) Ej_j ≥ 2 |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | as above |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | as above |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 2.6 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | as above |
| 2.6 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes | (a) scope laws; a scope law makes a grid action |
| 2.6 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 2.6 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes | (c) settings: u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n at v(sharp) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | as above |
| 2.6 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | as above |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | as above |
| 2.6 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) means 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | as above |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | as above |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | as above |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes | as above |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | yes | as above |
| 2.7 | InterpolationAtRetainedPlacesPartII 2.11 | yes (board design) | yes | as above |
| 2.7 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | as above |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | as above |
| 2.7 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | as above |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | as above |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | as above |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | as above |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | widths (≥ 0, moderate at d), live slots; (b) 1 ≺_v(d) bar |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | as above |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | (b) liners, plain sheets, V(x), X(s); (c) V₂, Vy |
| 2.8 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | as above |
| 2.8 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes | (a) f(red_p U) ≤ red_p(f U), red_p monotone |
| 2.8 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | heights of a gauge |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | as above |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | (a) val and the order of R_G; (b) res additive, res x ≤ res y iff x ≤ₐ y |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps, pairings, copair; (b) images, kernels, rank |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | as above |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | (b) a definition by cases with plot condition and branches is a plot |
| 2.10 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | as above |
| 2.10 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | as above |
| 2.10 | RestrictionSpacesOfStationsPartII §1.5 | yes (open head) | yes | (a) crop and crop(f) |
| 2.10 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | (a) printings, permit |
| 2.10 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | SectionPage, clauses (1)–(9) |
| 2.10 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | as above |
| 2.10 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | as above |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | as above |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | as above |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | as above |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | as above |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 2.11 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | as above |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | as above |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | as above |
| 3.12 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | as above |
| 3.12 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | as above |
| 3.12 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | setups, desks, H_x, e_x, Carries, Vanish |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | Grading, clauses (merge) and (kernel) |
| 3.12 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | as above |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | as above |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | (a) the flow of the setup of every kit satisfies the flow laws |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes | decks over a flow |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (open head) | yes | (d) ent(x) ≤ ent(x + z); (e) Ruzsa, case b = 0 |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | as above |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | as above |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | as above |
| 3.13 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | as above |
| 3.13 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | as above |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | as above |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | (a) vert, dom; (b) dim vert R + dim dom R = dim R; (c) lifting; (d) graphs |
| 3.13 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | as above |
| 3.13 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes | positive cells; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.3 | yes (open head) | yes | (unit) e_(F,U)(1) = 0 when 0 ∉ U; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | yes | ghost sequences; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | proj_(F,U)(g) = e^W_(F,U)(wval g); Checks only |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | as above |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | as above |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | as above |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | as above |
| 3.14 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | the flow laws; invariance under reindexing contexts |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | as above |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | as above |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | as above |
| 4.15 | InterpolationAtRetainedPlaces 1.4 | yes (board design) | yes | spectrum wires v : Gal × L → K |
| 4.15 | InterpolationAtRetainedPlaces 2.6 | yes (board design) | yes | as above |
| 4.15 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | yes | as above |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | yes | (b) Reach(s, x) |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | as above |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | as above |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | yes | as above |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | as above |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | as above |
| 4.15 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | as above |
| 4.15 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | as above |
| 4.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | the world rules and WAPI |
| 4.15 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | as above |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | as above |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | as above |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | as above |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | as above |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 4.16 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | as above |
| 4.16 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | as above |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | as above |
| 4.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | as above |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | as above |
| 4.17 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | yes | as above |
| 4.17 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 4.17 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | as above |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | as above |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | as above |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | as above |
| 4.18 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | yes | as above |
| 4.18 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 4.18 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots with b ≤ 2a; (b) 0 < ℓ < 1; apart; (d) restrictions |
| 4.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | (d) types small at G: internally finite, moderate cardinality |
| 4.18 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | yes | (b) hsum_s f = ∫f d count(s) |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | as above |
| 5.19 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 5.19 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 5.19 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | as above |
| 5.19 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | as above |
| 5.19 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | (a) plus slots; PlusPage, clauses (1)–(3) |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | as above |
| 5.19 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | as above |
| 5.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 5.20 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | as above |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | as above |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | as above |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | as above |
| 5.20 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | as above |
| 5.20 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | as above |
| 5.21 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 5.21 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | as above |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | as above |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | as above |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | as above |
| 5.22 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | as above |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | yes | as above |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | (b) residue sums; Σ_s(res∘g) = res hsum_s g for g moderate on s |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | as above |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | as above |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | (b) products of objects; (c) tuple maps |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | (d) dim Π_i A_i = Σ_i dim A_i for G-small I |
| 5.22 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | as above |
| 5.22 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | as above |
| 5.23 | InterpolationAtRetainedPlaces 4.15 | yes (board design) | yes | notches, fore and aft, wise restriction systems |
| 5.23 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 5.23 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | as above |
| 5.23 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | as above |
| 5.23 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | as above |
| 5.23 | RestrictionSpacesOfStationsPartII §3.9 | yes (open head) | yes | ColdPage, clauses (1)–(13) |
| 5.23 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes | MM(s, x, y, A) |
| 5.24 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | as above |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | as above |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | as above |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | as above |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | as above |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | as above |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | as above |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | NilSale; theorem under OffBook and PrismAPI |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | (a) cartzone; (b) Colored, five clauses; (c) Guard; (d) cart floor and price |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.8 | yes (open head) | yes | emitCols, maskCols |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | (a) Quota, quotes; (b) clients, bought (A = 0 allowed), filled carts, cashBound; (c) costCart, Sale |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | as above |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | as above |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | as above |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | as above |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | (b) codiag, Σ of single lanes |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | as above |
| 5.25 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | as above |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | as above |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | as above |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | as above |
| 5.26 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | as above |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | as above |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | as above |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes | PrismAPI holds |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes | (c) WAPI under PrismAPI; (d) WAPI holds |
| 5.28 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | as above |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | as above |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | as above |

All 244 citations resolve; none is of a roadmap later in the merge order, and none is of a roadmap the brief forbids as a supplier. The seven Mathlib declarations of the Needs lines and of the supplier contracts exist at the pin with the statements the README gives: `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean), `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Filter.eventually_atTop` and `Filter.atTop_neBot` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean), `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean).

## Verified sound

- Dependency check, run at this head:

      depcheck: 161 roadmaps, 856 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Section check, run at this head:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); GlobalAndLocalRegisters (#9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
      sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- The supplier addition. The plan's one entry, the second isomorphism theorem in a length category, is written as section 0.27 of this roadmap, with the record the package keeps for it naming this roadmap as supplier and Layer 0 as its layer. That is the right place: its owner by subject, HyperfiniteLengthCategoriesPartIII, is not on main, and 0.27 says where it belongs ("with HyperfiniteLengthCategoriesPartIII Layer 3, beside its §3.14"). It is general (any two zones of any wire of any length category at a scale), its derivation from the cited sections is visible in its route, it carries no record line and no gap. No roadmap on main, no open roadmap, no board package, and neither pinned library states it: HyperfiniteLengthCategoriesPartIII §3.14(a) has quotients X/U and their dimension but not the comparison of Y/(Y ⊓ T) with (Y ⊔ T)/T; the pinned libraries have the submodule form only. The README has no `gap:` token and no "must provide" line.
- Ownership against open work, by object: runs, axes, Bound, Span, Guard, Colored, the pages, printings, Pass, Strip, slots, the flow, desks, WAPI, PrismAPI, decks and Ruzsa's inequality are all cited to their owners, not restated; the objects this roadmap owns (Box, Blend, mix, Budgeted, zip, smash, the strip package, baste, the stub printing, benches, swabs, echoes, lamps, ribbons, castLine, jazz, club, duetMask, castCart) are stated by no other roadmap I could read. The homonyms in other roadmaps are listed in the Conventions and were checked there in round 1.
- Policy: the pull request changes only this package's folder (README, `Suggested.lean`, the additions record, `metadata.toml`, two reports); no pull-request number and no process narrative in the README or the docstring; no machine path; every section has Locators, a status and a Needs line; no computational algorithm.
- The library against the statements (OAI26lib, read in the sources cache): Bound opens with the fields the README numbers (1)–(3), and track_pass, dim_weld, weld, apart, pad_pos, pad_size, ready and reserve are there under the hypotheses of 2.8 (Sec/Hem.lean); masterFits is 2·master ≤ widthTape and head_clear and pair_through have the hypotheses of 2.5(a) (Sec/ThroughSlot.lean); reach_only, reach_rank, concert and split_bijective have the hypotheses of 5.22(b)–(d), with the reach hypothesis on both clauses of (b) (Bl/AllCast.lean); colored_jazz and blues are 5.26 under PrismAPI, WAPI and OffBook (Bl/Guard.lean).
- OAI26TSF locators: Theorem 15.1 and Definitions 15.2 and 15.3 on printed p. 399; Definitions 15.5 and 15.6 and §15.1.3 on p. 400; §15.1.4 and Definition 15.8 on p. 401; §15.2 on p. 406; the three named paragraphs on pp. 407, 408 and 409; §15.1 on p. 398; §8.2 on p. 171; §8.2.3 on p. 177 (running heads read). The nine differences of the Comparisons agree with the text at those places (for the first, see the question above).
- Arrangement: the library's two folders hold 14 and 31 of the restated files; the roadmap's five layers cut each folder (Layers 1–2 inside Sections, Layers 3–5 inside Blues) and put the second isomorphism theorem first. The order inside the layers is forced by the Needs lines (2.4 needs 1.2 and 1.3; 2.5 needs 2.4; 2.6 needs 2.5; 2.10 needs 2.8 and 2.9; 4.16 needs 3.13 and 4.15; 5.20 needs 5.19; 5.26 needs 5.23–5.25), and Layer 3 does not use Layer 2. The manuscript's §§15.1–15.2 state the theorem first and prove the width rule, the implication rule and the evaluation afterwards; no run of the roadmap's sections follows that sequence.
- Filed text: 26 sections and 7 preamble paragraphs compared (board issue 41811); departures: none. §22(b) is carried as corrected by the third design review's F01, and the correction is right: for one lamp s and Strip x with res x > res μ_s the filed second clause at y = x would give unit·res x ≤ rank ev(s, x) = unit·res μ_s. The slips recorded by the package (the home of step at RestrictionSpacesOfStationsPartII §1.2(d), the BooleanCircuitsAndBitArithmetic §4.2 number, the homes of slide, logUnit and base) were checked at the suppliers and are slips. §9 is carried with its statement unchanged and its route passing through 0.27, the general statement the plan asked for. The end goal of the filed "Why it matters" is in the Summary, in the README's words.

## Not verifiable

- The T2 steps: the comparisons among scales that the README attributes to the library's tactics (for example s.t ≤ bar for live and plus slots in 5.19(a), and the scale steps inside 2.4(b), 2.7(a) and 4.17) were not recomputed beyond the instances in the table; they rest on the library, which was read and not built.
- The claim of the Conventions that every statement of 1.1–5.26 other than 2.5(c) has a declaration with a closed term: checked for the seven library files opened, by declaration name for the others (round 1), and not by building the library.
- The six suppliers that are board designs (InterpolationAtRetainedPlaces and its Parts II and III, HyperfiniteLengthCategories and its Parts II and III) were read in their accepted designs; their packages may renumber, and the Conventions say the citations follow.
- No Lean was run in this pass; that `Suggested.lean` elaborates is the repair report's statement (exit 0, no output), consistent with a file that imports one existing Mathlib module and declares nothing.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are machine-written and unrefereed, from the repository openai/math at commit 25d68c0 (the manifest records Apache-2.0). The README restates statements of 45 library files in its own words; `Suggested.lean` declares nothing, so no declaration is adapted from that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3622c67edcca9e5888575ff5ac47b789c0b96c81", "job": "RT-InterpolationAtRetainedPlacesPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x75"} -->
