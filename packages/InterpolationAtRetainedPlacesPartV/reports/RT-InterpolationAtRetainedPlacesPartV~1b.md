<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46654#issuecomment-8099563794 -->
Red team round 1 pass b (claude) of 31d1c37

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources (6 of the manuscripts at the verified locators, 5 docstrings and definitions of the library files opened), none shared beyond standard terms of at most four words; largest share OAI26lib, 27 of 37 locator lines; contents compared with OAI26lib by its folders (Marina, Tide, Radio, Lighthouse, Foyer) as far as the opened files and the README's own paths show them: independent, the five layers each drawing on two or three folders and the order being forced by the *Needs:* lines (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 4.22); the library's full file list was not read.

**Research link:** The roadmap proves, from six named hypotheses, the collection's form of M2 Theorem 15.1 (interpolation at all retained places), which the formal assemblies behind OpenAI 2026 (zeros and rank of elliptic L-functions over ℚ; finiteness of Tate–Shafarevich groups) apply; README Summary, OAI26TSF Theorem 15.1 and Perform.lean, all read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the OpenAI collection's Lean carries the headline (Perform.lean opened), which meets published mathematics, personal mathematics, importance and fit; both manuscripts are unrefereed OpenAI Math Release preprints (running heads read). Field: number theory. No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed status "every theorem here is proved in the collection's Lean development" is carried for 5.27(c) only

   A reader of the README cannot tell that the sounding, the weight of a lock, the fair boat and the other statements of 1.1–5.26 have closed terms in the formal library: the status lines say T1, T2 or "T1 given cited", which describe how complete the written route is, not whether the statement is proved. The filed text (its paragraph "Statuses", board issue 41812) says more: every theorem there has a declaration with a closed term at its Source line, under the class arguments and hypotheses shown, and is proved in the collection's Lean development. In the README the phrase is defined in the Conventions ("Sources and status", line 31) and then used once, in the Status line of 5.27 (line 877); a search of the file for "collection's Lean development" returns these two lines and no other. The three other headlines of the Summary (1.6(b), 3.14, 5.23(a)) are among the statements that lost the status. I opened the library at the commit the README names for a sample that bears the filed status out: `sounding` (Marina/Soundings.lean), `Run.fair` and `Run.launch` (Lighthouse/CastOff.lean), `lock_sea` and `lock_earth` (Tide/Deadweight.lean), `virtuosity` and `schedule` (Foyer/Schedule.lean) and `perform` (Perform.lean) are declarations with terms, under the class arguments the README shows.

   The smallest repair is one sentence at the end of the "Sources and status" bullet, in the README's own words: every statement of 1.1–5.27 that the family numbers (that is, every clause except the ones this roadmap added to it: 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d)) has a declaration at its Locators line and is proved in the collection's Lean development in the sense just defined. The added clauses keep their own T1 statuses, which is true of them: the library does not state them.

2. **F02** (P2) The filed citations of where each of the six hypotheses is proved lost their sections

   The Boundaries paragraph of "Scope and ownership" (line 923) names the roadmaps that prove the six hypotheses but not the sections, so an implementer of the production theorem has to search seven roadmaps for seven statements. The filed text (its "Scope" paragraph and its paragraph "Hypotheses of the headline and their proofs", board issue 41812) gives each with its section: Audience in SimultaneousArithmeticRealizationPartV §24(c); Hospitality in SimultaneousArithmeticRealization §16(b), from ArithmeticTensorProductFormulaPartX §12(a); Uniform(K0) in SimultaneousArithmeticRealization §17(c); readiness in SimultaneousNearMinimizers §21; the delivery in GlobalAndLocalRegistersPartV §16(d); and NeedsSampling in SamplingFromExpandingNetsPartII §19(b). Citations of other roadmaps are carried with name and section; here the names stayed and the sections went. The sections exist where the texts are now: SimultaneousArithmeticRealizationPartV §5.24(c) ("Under WAPI and PrismAPI, every script whose theater has a house has a booking: Audience"), SimultaneousNearMinimizers §4.21 ("Readiness of the selection oracle"), SamplingFromExpandingNetsPartII §4.19(b) ("Theorem (sampling)"), all opened at their heads; InterpolationAtRetainedPlacesPartIII §3.12 carries the same list with these ids. ArithmeticTensorProductFormulaPartX numbers its sections differently from the family (its Conventions say so); the statement the filed text means is its 4.2, "The star scene has modular prices", by its title. The same filed paragraph gives the locator of the production theorem in the library (EllipticRank/Production.lean), which the README's consumer bullet for RestrictionToSynchronizedIntervalsPartVIII (line 894) also dropped.

   The smallest repair is to put the ids back in that one paragraph, in the signed form the README uses for these roadmaps: SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousArithmeticRealization §§4.16(b) and 4.17(c), ArithmeticTensorProductFormulaPartX §4.2, SimultaneousNearMinimizers §4.21, SamplingFromExpandingNetsPartII §4.19(b), and for GlobalAndLocalRegistersPartV the wording GlobalAndLocalRegisters §5.15 already uses ("the family's §16(d) of that Part"); and to name EllipticRank/Production.lean after the production theorem in the consumer bullet. All of these roadmaps are earlier in the order of supply or are not suppliers at all (the paragraph says the hypotheses are not proved here), so no *Needs:* line changes.

**Summary.** Two findings, both departures from the filed text and neither a mathematical error: the filed status of the theorems (proved in the collection's Lean development) is carried for one statement out of the whole roadmap, and the filed section citations of the roadmaps that prove the six hypotheses were reduced to roadmap names. Four small corrections and one format note, none blocking. The mathematics was recomputed section by section and every cross-roadmap citation was resolved against the suppliers' current texts; nothing false was found.

## C01 — "Inked" is cited to InterpolationAtRetainedPlacesPartII §5.28, which uses the word and does not define it

In 2.8(a) (line 272) the siren "is valid if P is inked (InterpolationAtRetainedPlacesPartII §5.28)", for an ordinary production P. That section defines OffBook, one of whose clauses is the transfer of "P is inked", and points to its own 1.5 for the notion; the definition ("A production is *inked* if its book admits every label its ink admits") is in InterpolationAtRetainedPlacesPartII §1.5, "Ink and performances". Cite §1.5 in 2.8(a) and add `InterpolationAtRetainedPlacesPartII 1.5` to the *Needs:* line and the Dependencies sentence of 2.8; the citation of §5.28 in the route of 3.13(a) (line 436) is right as it stands, since there the run has OffBook.

## C02 — The route of 1.6(a) adds payments of nonzero cost over the seats, and 1.1(d) states the sum only for free payments

The route of 1.6(a) (line 210) ends "The payment rules of 1.1(d) sum over j", where the summands cost mass(s(j))·charge(X, O^I, v), not 0. The rules listed in 1.1(d) (line 81) are enlargement, smaller paid tests, sums of payments at 0, u ≤ t, and the chain; the sum with costs is not among them. It is true and two lines from the definition: if t pays a at r and b at s, then rate(t + y + a + b) ≤ rate(t + (y + a)) + s ≤ rate(t + y) + r + s, the first step being the payment of b at the spectator y + a. The library has it as `Pays.add` (and `Pays.sum` for finite families), in the file the Locators line of 1.1 already names for `Pays.add`. Add the clause "if t pays a at r and b at s, t pays a + b at r + s, and likewise for a finite family" to 1.1(d); the free sum is its case r = s = 0. Recomputed on 1.6(a): with payer 0, the chain gives "0 pays scan_j(X) at c_j" for each j, the costed sum gives rate(klaxon) ≤ Σ_j c_j = stopMass(s)·charge(X, O^I, v), as stated.

## C03 — The route of 5.25(a) writes dim V(x) = mass·res x where the cited clause has unit·res x

RestrictionSpacesOfStationsPartII §3.8, clause (2) of the section page, reads "dim V(x) = unit·res x for widths x". The route of 5.25(a) (line 818) cites it as "dim V(x) = mass·res x"; "mass" is defined nowhere in this README for plates (the masses of 1.1 and 1.2 are of sectors and slabs), and the Conventions call the quantity unit. Write unit·res x, for widths x.

## C04 — 3.12(c) applies 2.7(b), stated for a plain bundle, to a cued one, and the step between the two is not on its *Needs:* line

2.7(b) (line 247) holds for x plain (the Bare of InterpolationAtRetainedPlacesPartIII §5.22(a)); 3.12(c) (line 402) is stated for Cued(x, r), that is for a feed. That a feed is bare, internally, is InterpolationAtRetainedPlacesPartIII §5.22(b), which the route of 3.12(c) (line 408) uses without naming it and the *Needs:* line of 3.12 (line 411) does not list. Name it in the route and add `InterpolationAtRetainedPlacesPartIII 5.22` to the *Needs:* line and the Dependencies sentence of 3.12.

## N01 — "Hall" is written as a name that InterpolationAtRetainedPlacesPartIII defines

In "Downstream consumers" (line 897), in the Scope list (line 918) and in the Boundaries (line 924), "Hall" stands among Launch, Virtuosity, Delivered and Premiere as defined in InterpolationAtRetainedPlacesPartIII, whose §5.26(c) calls the record Ledger and whose hall is the object of its §2.6. The Conventions (line 45) say so; "the hall (its Ledger)" at these three places would save the reader the search.

## Supplier citations

Every item of every *Needs:* line that cites another roadmap, resolved against that roadmap's text as it is now: the head of its open pull request in the content repository, or, for the roadmaps that are board packages only, the design on the board (InterpolationAtRetainedPlacesPartIV at the board's main branch). "Yes" in the fourth column means that I opened the section and found the object or clause this README uses there. SimultaneousArithmeticRealization has no design text I could read (see "Not verifiable").

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes |  |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes |  |
| 1.1 | RestrictionSpacesOfStationsPartIV §1.1 | yes (open head) | yes |  |
| 1.1 | RestrictionSpacesOfStationsPartIV §2.9 | yes (open head) | yes |  |
| 1.1 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes |  |
| 1.1 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 1.1 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | yes |  |
| 1.1 | InterpolationAtRetainedPlacesPartII 1.2 | yes (board design) | yes |  |
| 1.1 | SimultaneousArithmeticRealization 2.9 | not readable here | not checked | its filed text has the section in the layer the id names; no design text in this checkout |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes |  |
| 1.2 | PressureLawsAndTaggedPackets §1.2 | yes (open head) | yes |  |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes | (a) interior by strict inequalities, (b) null boundary, (c) polar formula; mass([−1,1]) = 1/√2 recomputed |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes |  |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes |  |
| 1.3 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes |  |
| 1.3 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes | cost clause of Sound at (k, m, a, b) = (m, m − 1, μ, 0) |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes |  |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | yes (open head) | yes |  |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes |  |
| 1.3 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | yes |  |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes |  |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 1.4 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes |  |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes |  |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | yes |  |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes (open head) | yes |  |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes |  |
| 1.4 | InterpolationAtRetainedPlaces 2.7 | yes (board design) | yes |  |
| 1.4 | SimultaneousArithmeticRealization 2.9 | not readable here | not checked | its filed text has the section in the layer the id names; no design text in this checkout |
| 1.5 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes |  |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (open head) | yes |  |
| 1.5 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes |  |
| 1.5 | ActivationOfProjectedProductsPartII §1.3 | yes (open head) | yes |  |
| 1.5 | InterpolationAtRetainedPlaces 2.7 | yes (board design) | yes | (b): |f| ≤ e^x, x ≥ 0 gives log #α ≤ #I·(x + 2) |
| 1.6 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes |  |
| 1.6 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes |  |
| 1.6 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 1.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes |  |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes (open head) | yes |  |
| 1.6 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes |  |
| 1.6 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 1.6 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | yes |  |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes |  |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 2.7 | GlobalAndLocalRegisters §2.6 | yes (open head) | yes |  |
| 2.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes |  |
| 2.7 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes |  |
| 2.7 | SimultaneousArithmeticRealization 2.9 | not readable here | not checked | its filed text has the section in the layer the id names; no design text in this checkout |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.3 | yes (board design) | yes |  |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes |  |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes |  |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes |  |
| 2.8 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes |  |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes |  |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 2.8 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes |  |
| 2.8 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes |  |
| 2.8 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 2.8 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | yes |  |
| 2.8 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | yes |  |
| 2.8 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | yes |  |
| 2.8 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | partly | see C01: "inked" is defined in its 1.5 |
| 2.8 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes |  |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes |  |
| 2.9 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes |  |
| 2.9 | PressureLawsAndTaggedPackets §2.2 | yes (open head) | yes |  |
| 2.9 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes (open head) | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | yes (board design) | yes |  |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | yes |  |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 2.10 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes |  |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | yes |  |
| 2.10 | SimultaneousArithmeticRealization 2.9 | not readable here | not checked | its filed text has the section in the layer the id names; no design text in this checkout |
| 2.10 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes |  |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes |  |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes |  |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes |  |
| 2.11 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes |  |
| 2.11 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes |  |
| 2.11 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | yes |  |
| 2.11 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes |  |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | yes |  |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes |  |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes |  |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes |  |
| 2.11 | InterpolationAtRetainedPlacesPartIV 1.3 | yes (board design) | yes |  |
| 3.12 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes |  |
| 3.12 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes |  |
| 3.12 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes | (iii), (iv), (v), (vi), (viii), (ix) as cited |
| 3.12 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes |  |
| 3.12 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes |  |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes |  |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 3.13 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes |  |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes |  |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes |  |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes |  |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook contains the transfer of "inked"; the definition is its 1.5 (C01) |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 3.14 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes |  |
| 3.14 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 3.14 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes | (a), (b), (h): vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar² |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes |  |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes |  |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes |  |
| 3.14 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes |  |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes |  |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes |  |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 3.15 | RestrictionSpacesOfStations §5.17 | yes (open head) | yes |  |
| 3.15 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes |  |
| 3.15 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes |  |
| 3.15 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes |  |
| 3.15 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes |  |
| 3.15 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes |  |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes |  |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes |  |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes |  |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes |  |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes |  |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes |  |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.23 | yes (board design) | yes |  |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes |  |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 3.16 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes |  |
| 3.16 | RestrictionSpacesOfStations §2.8 | yes (open head) | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | yes | (d): the two representatives, with freq, lo and tick |
| 3.16 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes |  |
| 3.16 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes |  |
| 3.16 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes |  |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes |  |
| 3.16 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (board design) | yes |  |
| 3.16 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes |  |
| 3.16 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes |  |
| 4.17 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes |  |
| 4.17 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes |  |
| 4.17 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes |  |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 4.17 | HyperfiniteLengthCategoriesPartIII 2.5 | yes (board design) | yes |  |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 4.19 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartV §2.8 | yes (open head) | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes |  |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | yes (board design) | yes |  |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | yes (board design) | yes |  |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | yes (board design) | yes |  |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | yes (board design) | yes |  |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.20 | GlobalAndLocalRegisters §5.14 | yes (open head) | yes |  |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | yes (open head) | yes |  |
| 4.20 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 4.20 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes |  |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 4.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes |  |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.16 | yes (board design) | yes |  |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.17 | yes (board design) | yes |  |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes |  |
| 4.21 | RestrictionSpacesOfStationsPartV §1.3 | yes (open head) | yes |  |
| 4.21 | RestrictionSpacesOfStationsPartV §1.4 | yes (open head) | yes |  |
| 4.21 | RestrictionSpacesOfStationsPartV §1.6 | yes (open head) | yes |  |
| 4.21 | RestrictionSpacesOfStationsPartV §3.10 | yes (open head) | yes |  |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes |  |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | yes |  |
| 4.21 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | yes |  |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartV §1.2 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartV §2.7 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartV §2.8 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartV §3.10 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartV §3.14 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartV §3.16 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes |  |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes |  |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes |  |
| 4.22 | InterpolationAtRetainedPlaces 3.14 | yes (board design) | yes |  |
| 4.22 | InterpolationAtRetainedPlaces 5.17 | yes (board design) | yes |  |
| 4.22 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes |  |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.23 | yes (board design) | yes |  |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes |  |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes |  |
| 4.22 | InterpolationAtRetainedPlacesPartIV 4.17 | yes (board design) | yes |  |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes |  |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes |  |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.1 | yes (open head) | yes |  |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.2 | yes (open head) | yes | the twenty fields compared one by one with the table of 5.23 |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | yes (board design) | yes |  |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes |  |
| 5.23 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes |  |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes |  |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes |  |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.26 | yes (board design) | yes | (a) boat, (b) Launch, (c) Ledger (the hall of this README) |
| 5.23 | InterpolationAtRetainedPlacesPartIV 2.6 | yes (board design) | yes | (d): Strip x gives Size x |
| 5.23 | InterpolationAtRetainedPlacesPartIV 5.26 | yes (board design) | yes |  |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.3 | yes (open head) | yes |  |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.4 | yes (open head) | yes |  |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | yes (open head) | yes |  |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | yes (open head) | yes |  |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes |  |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.26 | yes (board design) | yes |  |
| 5.25 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes |  |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes |  |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head) | yes |  |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head) | yes |  |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | clause (2) reads dim V(x) = unit·res x for widths (C03) |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes |  |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes |  |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes |  |
| 5.25 | InterpolationAtRetainedPlacesPartIII 2.10 | yes (board design) | yes |  |
| 5.25 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes |  |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes |  |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes |  |
| 5.26 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes |  |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.26 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes |  |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes |  |
| 5.26 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes |  |
| 5.26 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | yes |  |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes |  |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes |  |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes |  |
| 5.27 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes |  |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes |  |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes |  |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes |  |
| 5.27 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes |  |
| 5.27 | RestrictionSpacesOfStationsPartVI §1.4 | yes (open head) | yes |  |
| 5.27 | RestrictionSpacesOfStationsPartVI §5.31 | yes (open head) | yes |  |
| 5.27 | ObstructionToMixingPartIII 6.21 | yes (open head) | yes |  |
| 5.27 | SimultaneousArithmeticRealization 3.15 | not readable here | not checked | its filed text has the section in the layer the id names; no design text in this checkout |
| 5.27 | SimultaneousArithmeticRealization 4.16 | not readable here | not checked | its filed text has the section in the layer the id names; no design text in this checkout |
| 5.27 | SimultaneousArithmeticRealization 4.17 | not readable here | not checked | its filed text has the section in the layer the id names; no design text in this checkout |
| 5.27 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes |  |
| 5.27 | HyperfiniteLengthCategoriesPartV 1.2 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.18 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.19 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.12 | yes (board design) | yes | (b) Virtuosity, (c) the premiere theorem, six hypotheses as in 5.27(c) |
| 5.27 | InterpolationAtRetainedPlacesPartIII 5.26 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartIV 2.11 | yes (board design) | yes |  |
| 5.27 | InterpolationAtRetainedPlacesPartIV 5.26 | yes (board design) | yes |  |

## The adversarial pass

`Suggested.lean` declares nothing (its namespace is empty), so the table of declarations has no row; its module docstring was read whole against the four headlines of the Summary. One row per README section; values are mine.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (b), Checks | one stop [−1, 1], I a point, K = ℚ; T empty; bar = 0; I empty | mass = ∫ of (1/2)(1 + x²)^(−3/2) over [−1, 1] = 1/√2 ≈ 0.707107, taper 0.707107; empty T gives 0; bar = 0 gives k_A = 0, crates_0 = O^I, charge 0; index q^(#I·k_A·8·beat·[K:ℚ]) > 1 for bar > 0 | true | none |
| 1.1(d) payment rules | t pays t; t = 0; chain t, a, b; enlargement; costed sum | t + y + t ≤ t + y; rate(u) ≤ r at y = 0; r + s by spectators y and t + y; costed sum r + s holds and is not listed | true; one rule missing from the list | C02 |
| 1.2 | band (1, 2), k = [−1, 1]; a_b = 0 | μ = 1 − 1/2 = 1/2; Λ(scope) = 0.5·0.707107 = 0.353553, equality by null boundary; Λ = ∞ at a_b = 0; slab avoids 0, so cuts with constant 0 are cells | true | none |
| 1.3(a) | m = 0; m = 1; μ = 0 | m − (m − 1) = 0 at m = 0 (truncated), 1 at m = 1; Sound's cost clause at (k, m, a, b) = (m, m − 1, μ, 0) costs Λ(scope)·μ ≤ mass(k)·μ_b·μ | true | none |
| 1.4 | w = 1; w < 0; I empty | side(1) = 3, ent = 0.707107·log 3 = 0.776836 ≥ 0.707107; floor would give 0.490129 < 0.707107; side = 1 and x = 0 for w < 0 | true | none |
| 1.5 | w = 0, one coordinate | sums in {−2, …, 2}, log 5 = 1.609438 ≤ 3; 2e^w ≤ e^(w+1) as 2 ≤ e; box count at u = w + 1 gives w + 3 | true | none |
| 1.6 | X = O^I; X = Fl; w = 0 with ent(y) = 0 | fee ≤ 0 and ≥ 0 at O^I; first bound needs 3·taper ≤ 8·taper; second needs 2(w + 3) − w = w + 6 ≤ w + 8; at X = Fl the right side is ≥ scanTime·6·taper ≥ 0 since ent ≤ (w + 2)·taper | true | none |
| 2.7 | p outside P; [K:ℚ] = 2, a = 1 | earshot 0, fee 0; dialFee = 2·(1/2)/Z = 1/Z | true | none |
| 2.8(b), Check | a = 0, d = 0 | both inequalities read 0 ≤ 0; the inequalities are those of InterpolationAtRetainedPlaces §5.16(d) with t = a·n ≥ 0 | true | none |
| 2.9 | (w, p, j) = (0, 2, 3); (1, 2, 2) | 2 ≤ 2.079442, differences ≤ 2 < 8; 3 > 1.386294, −2 ≡ 2 mod 4 with |±2| ≤ e | true, the control fails as claimed | none |
| 2.10(a) | [K:ℚ] = 2, #L = 3, #I = 6, count = 2, n = 10, attendance a | rods = 6, par = 60, E = 60a, taper = 24a, taper/E = 0.4 = 2·2/10; Z = E·n; rent = rods·n² equals the [k:ℚ]·area of the volume, so tonnage transfers to vol | true | none |
| 2.11(b) | ω = 0, k = 6 | 4 ≤ 4.158883; log(2e) = 1.693147 < 4.158883 | true | none |
| 3.12(d) | t + u against t | meter(t + u) ≤ meter(t) gives dim mute(t) ≤ dim mute(t + u) ≤ dim mute(t), so equality of zones | true | none (C04 on the *Needs:* line) |
| 3.13(b) | p = 2, j = 3, 2; w = 0 | n·fare(2, j) = j·log 2: 2.079442 ≥ 2, 1.386294 < 2 | true | none |
| 3.14 | X = Fl; X = O^I; dimension count | lock(Fl) = ⊥ from master ≤ fare(p, K_p) and n·fold ≥ fader^10 ≥ 2; dim flood = (depth 2·bar)·S·multiple·bar² = S·vol(Fl, O^I); errors 16·bar·S·multiple/n ≈ 0 | true | none |
| 3.15 | Size x means 0 ≤ x ≤ master; identity; a map with kernel | dim cable(cubeKey x) = dim axis x = unit·res x; masts has 2·unit·res(master) = unit·res(multiple(twin))·res(master); kernel ≠ ⊥ lowers dim | true | none |
| 3.16 | X = Fl; X = O^L; d = 0 | vol(Fl, Fl) = 0 and raft = ⊥; vol(Fl, O^L) ≈ 2·bar³; ρ_0 = id; a₋ serves the forward and a₊ the reverse inclusion | true | none |
| 4.17, 4.18 | b = d; command 0 | Relay(id, t, t); mute(0) = flood contains the pin; mute(stereo(t, 0)) = mute(t) × flood | true | none |
| 4.19 | X whole; X = 0; loud = 1 | Same always; Same iff x = y; slacks 4 and 3 | true | none |
| 4.20(f) | ι empty; ι a two-point antichain; ι = ℕ, F constant | atTop = ⊥ in the first two (Mathlib's `Filter.atTop_neBot_iff`: proper iff nonempty and directed), conclusion True ⟺ False; for ℕ both sides equal | true; both hypotheses needed | none |
| 4.21(d), (e) | 𝒟 empty; 𝒟 = {∅}; ℓ = 1/2, t = 1/10, e = 1/100 | no set; the filter F; 0.51 − 0.28 = 0.23 = 0.2 + 0.03 | true | none |
| 4.21(c) | s rings; s does not ring | ell(core) = ell − 2·trim; (ell + err) − (ell − 2·trim − 2·err) = 2·trim + 3·err; else ell + err ≤ 2·trim + 3·err | true | none |
| 4.22 | r = 1, e = 0; i = j = 0; Y = pen(U^(e))^*(U^(8)·plain(s)) | hypotheses of the beam hold; 0 ∈ Y; ghost ⊔ Fl ≤ U^(8)·plain(s) and U^(e)·Fl ≤ Fl give the three conditions on Y | true | none |
| 5.23 | each of the twenty fields against its row; germ ⊥; all colours 0 | fields (1)–(20) of RestrictionSpacesOfStationsPartVI §1.2 match the rows; ⊥ makes (12) at X = Fl true on the right, false on the left; zero colours force fleet = ⊥ against 2·bar³ | true | none |
| 5.24 | h = t | stitch(plates t, t) = t | true | none |
| 5.25 | r = solo; r = big | unit = 1; dim Π = res(Ej_12)·res x = unit·res x | true | C03 on a name |
| 5.26 | solo rack | spliceEar = id, pull(cable k) = pin(v, k) | true | none |
| 5.27 | order ∃K0 ∀s; swapped order; s.K0 = ★(10^12) + ε | swapped form vacuous by choosing ★K0 ≠ s.K0; ★(10^12) + ε is no ★K; the library's `perform` has the six hypotheses in the README's order | true | none |

## Dependency and section checks

Dependency check (direction of supply):

```
depcheck: 158 roadmaps, 839 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at e7d3cee); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD or `moved:` line.

## Verified sound

- Read whole: the README (1003 lines), `Suggested.lean` (59 lines, 0 declarations), the filed text.
- Targets: 27 sections, every clause; 48 Checks recomputed (table above), none false, none vacuous against the wrong object it names.
- Headlines and `Suggested.lean`: the four headlines of the Summary (1.6(b), 3.14, 5.23, 5.27(c)–(d)) each need carriers that neither pinned library has (sceneries, runs, boats, Delivered); the docstring names each and what it lacks, and states nothing in their place. The three clauses that are statable against Mathlib (4.20(f), 4.21(d), 4.21(e)) are lemmas on arbitrary filters and measures, each a few lines from the Mathlib declarations the README names, and would be padding; leaving them out is right. No padding, no `set_option`, no sorry'd data, one Mathlib import.
- Mathlib at the pin: `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.inter_mem`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const` (needs a proper filter), `Filter.atTop_neBot` (an instance on a nonempty directed preorder), `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff` (s₂ ⊆ s₁, s₂ measurable, μ s₁ finite), `Chebyshev.tendsto_theta_div_atTop`: 12 names, all found with the hypotheses the README states.
- Sibling citations: 297 items of *Needs:* lines over 22 roadmaps (table above); every cited id is a heading of the cited text; 290 opened at the section, the 7 of SimultaneousArithmeticRealization (six ids) not readable. The supplier contracts and the prose citations use the same ids.
- Source locators: 9 of OAI26TSF (Definition 8.13 p. 173, Section 8.3 p. 184, Section 8.7 p. 219, Theorem 15.1 p. 399, Section 15.1.5 p. 402, Definition 15.15 p. 403, Section 15.2 p. 406, Section 15.2.2 p. 414, the second paragraph of Theorem 15.1) and 1 of OAI26BSD (Definition 3.42 p. 63), each at the printed page read from the running head, each supporting what the README says of it. Of OAI26lib, 15 files opened at the commit named (Perform, Marina/Sounding, Soundings, Klaxon; Tide/Deadweight, Floodgate, Cleat, Raft; Radio/DepthChart, MarkerBuoy; Lighthouse/CastOff, Shallows, DeepChart, Graves; Foyer/Schedule; RankCircuits/Rectangle/Probe/Pays): the 58 declaration names the README lists for them are there, and `Sounding`, `Focus`, `Pays`, `Checks`, `Laden`, `Run.fair`, `virtuosity`, `schedule` and `perform` have the hypotheses and class arguments the README gives.
- Ownership: the objects this roadmap owns (alarm fees, the payment relation, locks, rafts, the sonar, the deep filter, engagements, curtain calls) were searched in the suppliers' texts read above; each names them as this roadmap's. `additions.json` is empty and the README leaves no gap.
- Policy: no pull-request number, process word, machine path, `lemma` or line-of-extraction locator in the README or the Lean file.

Filed text: 34 sections compared (27 numbered sections and 7 unnumbered paragraphs); departures: R01, R02

Source independence: 11 passages compared with 3 sources (6 of the manuscripts at the verified locators, 5 docstrings and definitions of the library files opened), none shared beyond standard terms of at most four words; largest share OAI26lib, 27 of 37 locator lines; contents compared with OAI26lib by its folders (Marina, Tide, Radio, Lighthouse, Foyer) as far as the opened files and the README's own paths show them: independent, the five layers each drawing on two or three folders and the order being forced by the *Needs:* lines (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 4.22); the library's full file list was not read.
Research link: The roadmap proves, from six named hypotheses, the collection's form of M2 Theorem 15.1 (interpolation at all retained places), which the formal assemblies behind OpenAI 2026 (zeros and rank of elliptic L-functions over ℚ; finiteness of Tate–Shafarevich groups) apply; README Summary, OAI26TSF Theorem 15.1 and Perform.lean, all read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the OpenAI collection's Lean carries the headline (Perform.lean opened), which meets published mathematics, personal mathematics, importance and fit; both manuscripts are unrefereed OpenAI Math Release preprints (running heads read). Field: number theory. No cited author is the pull request's author.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.15, 4.16 and 4.17: that roadmap has no design in this checkout of the board (only its filed text and reviews). Its filed text puts §§7–11, 12–15 and 16–17 in its Layers 2, 3 and 4, which agrees with the ids cited, and InterpolationAtRetainedPlacesPartII and PartIII cite the same ids; the statements themselves (n ≥ 10^6, Z = E·n, Audience, Hospitality, Uniform) were not opened.
- The remaining files of OAI26lib (about 45 of the 60 the Locators lines name): not opened; Ambient/Delivered.lean could not be fetched (the host answered with an error once).
- The comparisons of scales marked T2 (the library's tactics close them): checked only for the direction and the two terms compared, not reproduced.
- Ownership against board packages whose pull requests are not checked out here: not checked beyond the packages named above.

## Source issues

- none

## For the human reviewers

- Licence: the README restates definitions and names of the Lean files of openai/math (Apache-2.0 per the filed text; copyright line not filled in) in its own words; `Suggested.lean` declares nothing, so no Lean text is reused.
- Not tested: OAI26lib has the largest share of the locators (27 of 37 lines); 15 of about 60 cited files were read, and its arrangement was compared through its folder names only.
- Suppliers: SimultaneousArithmeticRealization and InterpolationAtRetainedPlacesPartIV are cited on *Needs:* lines and are not in the merge order yet; the first has no accepted design, so its six cited ids rest on its filed text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "31d1c37a5467073470de47192abd405ec0996041", "job": "RT-InterpolationAtRetainedPlacesPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
