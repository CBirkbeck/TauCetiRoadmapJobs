# Review of RestrictionSpacesOfStationsPartIII (pull request #9112 at ada686a)
**Verdict:** needs changes

**Summary.** Changes are needed because the empty-purchase Check asserts a height bound for arbitrary quotes that holds only for clients. The headline signatures elaborate, and the sampled source statements support the stated hypotheses and constants. Two small corrections remain from the previous review; there are no format notes. The availability of the five family suppliers and the source-licence question remain for human reviewers.

## R01 (P2) — The empty-purchase Check needs a client hypothesis for its height bound

The Check in §2.9, line 396 of TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/README.md, extends the bound of (e) beyond its hypotheses: “A = 0 is bought at every quote, with OkB(0) and htB(0) = 0 ≤ c.y”. A quote is an unrestricted triple by (a), so take its slot to have band (1, 2) and thickness 1, c.x = 0 and c.y = −1. By (b), zero is bought there, while the displayed inequality is 0 ≤ −1, which is false. OAI26lib, EllipticRank/Rebase/Offer.lean, QuoteData and Buys, allows precisely these inputs; Rebase/Budget.lean, Buys.ht, explicitly assumes Client c.

Keep the Check and separate its two claims: “Zero is bought at every quote and satisfies OkB(0). At a client c, htB(0) = 0 ≤ c.y, as required by (e).” This changes no theorem or filed statement.

## C01 — The description omits five prerequisites from its account of dependencies

The previous C01 remains unresolved: “everything else named in the README is a consumer, not a prerequisite” contradicts the supplier contracts and the Dependencies paragraphs at lines 325 and 547. RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII supply the objects and laws used throughout Layers 1–2; they are absent from the description's merge-order paragraph.

Replace that sentence with: “Layers 1–2 also depend on RestrictionSpacesOfStations and its Part II, and HyperfiniteLengthCategories and its Parts II–III; their roadmaps must precede this one. The remaining named roadmaps are consumers.”

## C02 — The guide's description of Layer 0 should distinguish the Galois criterion from the general discriminant identity

The previous C02 remains unresolved. The guide at line 19 and the opening of Layer 0 at line 68 say “for every number field”; the description likewise says “Layer 0 is classical and holds for every number field.” The actual statement of 0.14(a), and both Lean theorems, correctly require Galois fields. Only 0.14(b) has the claimed generality; the existing non-Galois cubic Check already explains the distinction.

Use “for number fields, with the Galois hypothesis for the inertia criterion” in those passages and in Suggested.lean's introductory parenthesis at line 15.

## Verified sound

The preceding review read this identical head. It had no blocking findings. C01 and C02 are unrepaired, as quoted above. Its optional N01 (another homonym of toll) and N02 (overview length) remain unchanged; neither is retained as a required correction or a new format note. The earlier repair's settled treatment of family citations in Dependencies remains recorded; this review does not claim those designs are repository suppliers.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.14(a)(i), IsInertialAt | Identity; conjugation on ℚ(i), p = 2, 3 | Identity difference 0 < 1; at 2, difference norm ≤ 1/2; at 3, i gives norm 1 | Distinguishes inertia from decomposition | none |
| 0.14(a)(ii), cardinality headline | ℚ; ℚ(i), p = 2, 3, 5 | Inertia cardinalities 1; 2, 1, 1; ramification indices 1; 2, 1, 1 | Equal | none |
| 0.14(a)(iii), discriminant headline | ℚ(i), p = 2, 5; cubic discriminant −23 | At 2 both sides false; at 5 both true; cubic at 23: divisibility true, nonidentity automorphisms absent | Galois binder necessary and present | none |
| 0.14(b) | ℚ; ℚ(i), primes {2}, {3,5} | 0 = log 1; log 2 = log 4/2; incomplete sum 0 ≠ log 2 | Support hypothesis necessary | none |
| 1.1(a) | Scalar 0, 1, 1/2 in ℚ(i) | Scalar products 0·A = 0, 1·A = A; capped house(1/2) = 0 | Matrix and height conventions agree | none |
| 1.1(b), (b′) | x = 1/2, clearer b = 2 | bx = 1; house(b)/n = log 2/n = price; house(bx)/n = 0 | Fits every bound above price | none |
| 1.2(a)–(c′) | A(v,1)=1, A(v,c)=0; ℚ(i) at 2,5 | At 2 coherence demands 0 = 1; at 5 inertia is trivial, so compares each value with itself | Ramification restriction essential | none |
| 1.2(d) | ℚ(i), menu containing 2 | diff(2) = log 2; other terms 0; sum = log 2 = rd | Nonnegative local contributions | none |
| 1.3 | m = 1; composition on two-dimensional vectors | logSize(1)=0; A=[[1,1],[0,1]], A′=[[1,0],[1,1]]: AA′(1,0)=(2,1), A′A(1,0)=(1,1) | Product order is A after A′ | none |
| 1.4 | Zero branch; scalar 2 | br(0)=br(0)+br(0) forces 0; scalar 2 has inverse scalar 1/2 | Additivity and invertibility consistent | none |
| 1.5(a)–(d) | Same slot twice, positive unit and length 1 | Diagonal pair rank 1, proposed apart-slot expression at width 2 gives 2 | Apartness cannot be dropped | none |
| 1.5(e)–(g), evaluation headline | Two apart lengths 1,1; widths 0,2,3 | Rank 0,2,2 against source dimensions 0,2,3 and target dimension 2 | Injective below; surjective above | none |
| 1.5(e), empty and zero-unit cases | Empty index; unit = 0 | Empty target dimension 0; rank 0; zero unit gives both dimensions 0 | No hidden positive-unit hypothesis needed | none |
| 1.6(d), toll headline | n=10, t=1/4, ℚ(i), p=2 | ord=3; separation exponent=6; toll=0.623832; stated finite bound=1.213008 | Bound holds | none |
| 1.6(e)–(f), gap headline | Same data; shift difference −20 | X=−11 log 2/10; gap=0; fare=0; upper bound=log 2/10 | Natural-ceiling truncation and flight direction agree | none |
| 1.6(a)–(c) | p=2, exponent −1; shift then inverse shift | Norm(1/2)=2>1; p·p⁻¹=1 | Negative twist is not a same-mode integral flight | none |
| 2.7 | Identity and zero grids | Identity row sum 1 ≤ exp κ iff κ≥0; zero row sum 0≤exp κ always | Guard and action laws distinguish zero from identity | none |
| 2.8 | Empty columns; one scalar column A=2 with identity evaluations | Empty emit=v; one-column emit=v−2u; kernel v=2u | Minus sign and kernel direction agree | none |
| 2.9(a)–(d) | Quote y=−1; zero cart | Buys(c,0)=true and Filled(c,0)=true; Client(c)=false | Quote and client are different predicates | none |
| 2.9(e) and its Check | Same quote, A=0 | htB(0)=0; c.y=−1; 0≤−1 is false | The theorem's client hypothesis is lost in the Check | R01 |
| 2.10 | Zero cut, plain sheets; width 1 | restrict(0,x)=0; mass=0; dim=0=0·res x; at 1, mass=mass·1 | Six clauses consistent | none |
| 2.11 | Zero unit; positive wide quote | height/0=0; limit=yν+K0·self>0 | MeshSale degeneracy stated explicitly | none |
| 2.12 | Equal cuts U₀=U₁; x<0 and x>ledge | amount=0; mint positivity false; clamped widths 0 and ledge | Zero span and liner endpoints agree | none |
| 2.12(f) | G=EjS_17 | cardinality Ej_14≤Ej_17; bound by a moderate representative of G | Smallness route valid | none |
| 2.13 | Equal cuts; expand cashBound−floor | gain=C−C−0=0; difference=μν+target/10⁶; margin=99 target/10⁶ | Gain and mesh constants agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main, nested under ShortGRH | yes, (e) gives the prime and equivalent valuation | ℂ_p satisfies the normed-field assumptions |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | #8415, head 2c122f3 | yes, (a) gives Unram iff e_p=1 | Galois hypothesis retained |
| 0.14 | PressureLawsAndTaggedPackets, Conventions | #7656 | yes, R_K=log abs(d_K)/n_K | lines 47–50 |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | #8415, head 2c122f3 | yes, via 0.14 | also defines diffLog in Conventions |
| 1.2 | PressureLawsAndTaggedPackets, Conventions | #7656 | yes, root-discriminant normalization | transferred to station fields |

Downstream use: evaluation headline, 6 clauses: plates → RestrictionSpacesOfStationsPartII §2.7; pages and rank formula → its §§3.8–3.9; widths → its §1.1; slots/apartness → RestrictionSpacesOfStations §1.6; legal small families and sums → HyperfiniteLengthCategoriesPartII §§2.7, 4.12; dimension and injectivity/surjectivity → HyperfiniteLengthCategoriesPartIII §§3.13, 4.17. The decisive clauses were opened in the board designs; these carriers are not available at the pinned libraries, as the Lean docstring says.

Downstream use: toll and gap headline, 5 clauses: parameters and prime menu → RestrictionSpacesOfStations §1.7; orders → its §1.6; fare, step and modes → RestrictionSpacesOfStationsPartII §§1.2, 1.6; flight laws and separation exponent → its §3.10; nonnegative differents and their total → this roadmap §1.2(d). The source Gap.lean retains the menu hypothesis for the tiny-error toll bound and FlightPage for the flight conclusion.

Downstream use: inertia headline, 5 clauses: number field → Mathlib NumberField; Galois → IsGalois; prime → Fact p.Prime; embedding → ring map into PadicComplex; inertia condition → Suggested.lean IsInertialAt. Both conclusions are stated on these carriers; the elaborated signatures retain every hypothesis.

- Sources: all 14 seeded sections compared with their OAI26lib locators (16 files opened); Mil20 Theorems 3.35 and 7.58 and Proposition 8.10, OAI26TSF §16.1.3, Definitions 16.9 and 16.12 and Theorem 16.13, and OAI26BSD Definition 3.31 with its following paragraph opened at the cited printed pages.
- Pinned library comparison: Mathlib/NumberTheory/RamificationInertia/Galois.lean:354 and TauCeti/NumberTheory/RamificationInertia/Unramified.lean:59,65 give ideal-theoretic criteria, not the embedding comparison; the latter remains substantive work.
- Automatic checks: the supplied gate reports every check passed; independent dependency output: `depcheck: 139 roadmaps, 690 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`; `sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: Suggested.lean succeeds with exactly two sorry warnings; independent `#check @` on all three declarations succeeds with no lost binders; replacing both sorries by `simp [IsInertialAt]` leaves both substantive goals open.
- Filed text: 13 sections compared; departures: none. The numbering translation preserves §§1–13 as §§1.1–1.6 and §§2.7–2.13; §1.2(c) spells out the particular PlaceAPI clause used, alongside the unconditional added (c′).
- Beyond the filed text: Layer 0, arbitrary clearing bounds in 1.1(b′), unconditional coherence in 1.2(c′), derived smallness in 2.12(f), mesh-law reduction in 2.13(f), supplier contracts and Checks; R01 concerns an added Check.
- Repository checks: new folder, no base items removed; no outside-folder diff; metadata has math.NT and core=true; no fingerprint changes to existing units.

Overlap check: read SamplingFromExpandingNetsPartII (#9109), SimultaneousArithmeticRealizationPartIII (#8995), SimultaneousArithmeticRealizationPartII (#8905), PressureLawsAndTaggedPacketsPartII (#8410), PressureLawsAndTaggedPacketsPartIV (#8422); no shared owned construction. Their tolls, reels, grids and rebasing are distinct objects. The other two closest-roadmap lists are empty. Object searches across open work found no second owner of the embedding criterion or the station contracts.

Source independence: the 14 sampled sections and five further passages (Conventions, scalar route, coherence route, opening overview and Lean inertia docstring) were compared with four sources. No copied prose or reused tables identified. OAI26lib has the largest share: 18 of 33 source-key-bearing paragraphs (some paragraphs cite multiple sources). Its files group the same objects, but the order is forced by the stated dependencies: clearing before coherence, section and branch maps before evaluation, and bills before sales before rebasing contracts. The manuscript's §16.1 contents do not map to the roadmap's layers.

Research link: the README and OAI26TSF §16.1 and OAI26BSD §3.4.1 connect these conditional evaluation and rebasing statements to the OpenAI (2026) arithmetic programme on Tate–Shafarevich finiteness and BSD. The number-field foundation is classical ramification theory, represented by Milne (2020), Theorems 3.35 and 7.58.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the unrefereed OpenAI collection's published-mathematics, personal-mathematics and importance tests. The field is number theory; source ownership is OpenAI, not CBirkbeck. Place/Inertia, Rectangle/Eval and Rectangle/Gap carry the headlines. The lowest layer uses pinned Mathlib ramification and number fields.

## Not verifiable

- Five family suppliers are board designs, not roadmaps on main or at open heads; selected decisive clauses were inspected there, but repository resolution of all their cited sections remains unavailable.
- The downstream consumers listed as future uses have no supplied roadmap heads; their eventual interfaces were not verified.
- OAI26lib was inspected as source text, not rebuilt; the source library's entire transitive proof dependencies were not certified.

## Source issues

- none

## For the human reviewers

- The family suppliers named in README lines 612–630 are still board designs. The earlier repair records the reason their citations remain in Dependencies; the successful section check does not certify those supplier interfaces.
- Licence: the filed source description reports Apache-2.0 for openai/math. The present review inspected its statements and proofs but did not independently settle adaptation rights for the Lean signatures.
