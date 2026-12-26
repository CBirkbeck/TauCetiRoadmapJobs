# Review of InterpolationAtRetainedPlacesPartIII (pull request #9349 at 87c8d4d)
**Verdict:** needs changes

**Summary.** Changes are needed because the premiere and the hall action still depend on an unavailable supplier, and unsigned references leave dependencies outside mechanical validation. The earlier corrections to the source-status statement and the entropy cap are repaired. There are two findings, one small description correction and no format notes; no additional question is reserved for human reviewers.

## R01 (P1) — SimultaneousArithmeticRealization still supplies definitions and hypotheses that are unavailable to this roadmap

The action in 2.7 and the premiere in 3.12 cannot be implemented from the permitted suppliers. In `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md`, the needs of 2.7, line 267, include “SimultaneousArithmeticRealization 1.2 and SimultaneousArithmeticRealization 3.15”; 3.12(c), line 414, needs that roadmap's Audience, Hospitality and Uniform. The same missing supplier defines the dial of 4.13, the voices of 2.5 and the normalization used in 4.16 and 5.22. Its Part I is absent from main, the available open roadmap heads and the merge order. Its board material contains a filed specification and design-review reports, but no accepted supplier README. Its Parts II–V do not provide these sections instead.

The description now says “This pull request waits for SimultaneousArithmeticRealization and cannot merge before that roadmap does”. That follows the previous review's offered repair, so the disclosure is repaired; the prerequisite itself is not. Under the standing requirement that a submitted roadmap leave no supplier gap, waiting cannot make this folder ready for final approval. Make the cited supplier available as an eligible earlier roadmap, with §§1.2, 2.7–2.10, 3.13–3.15, 4.16 and 4.17, and resolve the citations against that text before acceptance. Preserve the statements here; replacing their predicates by arbitrary assumptions would not supply their definitions.

## R02 (P2) — The unsigned supplier references prevent the dependency checks from validating all prerequisites

The prescribed citation convention loses dependency coverage, even for a supplier that now has an open roadmap. The Conventions in `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md`, line 32, require six supplier names to be followed by an id with “no section sign”. There are 71 such references on the needs lines: 35 to HyperfiniteLengthCategories and its Parts II, III and V, 11 to InterpolationAtRetainedPlaces, and 25 to SimultaneousArithmeticRealization. For example, the needs of 2.3, line 167, contain `HyperfiniteLengthCategoriesPartIII 3.11`; those of 4.16, line 548, contain `InterpolationAtRetainedPlaces 2.6`. Supplier citations must include a section sign so that every prerequisite is included in dependency validation; here only thirteen open suppliers are read and InterpolationAtRetainedPlaces is omitted, although PR #9373 provides §2.6 at `TauCetiRoadmap/InterpolationAtRetainedPlaces/README.md`, line 216.

Use signed references throughout the needs lines and Dependencies paragraphs, for example `HyperfiniteLengthCategoriesPartIII §3.11` and `InterpolationAtRetainedPlaces §2.6`, or `§§` for a list, and update the convention accordingly. Keep the supplier names explicit. Resolve any unavailable supplier exposed by that repair; the convention must not hide it. The previous N01 is partly repaired by signing the Part II references, but the remaining references affect supply validation and are a finding under the present citation rule.

## C01 — The description still says InterpolationAtRetainedPlaces has no pull request

The Dependencies paragraph groups InterpolationAtRetainedPlaces among roadmaps that “have no pull request yet”. PR #9373 now adds it, and its head contains the seven sections used here. Replace that part of the sentence with “InterpolationAtRetainedPlaces is supplied by PR #9373, which merges first”; retain the separate statements about the four HyperfiniteLengthCategories designs and the unavailable SimultaneousArithmeticRealization supplier.

## Verified sound

The tests below use ordinary finite-dimensional models for the algebraic clauses, exact boundary substitutions for the analytic inequalities, and the source's quantifiers for the internal constructions. A numerical specialization of one inequality is not claimed to instantiate an entire nonstandard soundstage or dial.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), integer table (sample) | ℚ(i), basis (1,i), one lane | table(i)=[[0,−1],[1,0]]; square=−I=table(−1) | column convention agrees | none |
| 1.1(a)–(c), integrality and junk | ℚ, A=B=1/2; M=0 | table(A)=0; table(A+B)=1≠0; table(2A)=1≠2·0; OK(A)=false | integrality and OK necessary | none |
| 1.1, block comparison | integral A, coordinate ((i,τ),(j,τ′)) | both entries=repr(Aᵢⱼbτ′)τ; empty lane set gives the unique 0×0 matrix | native regular representation | none |
| 1.2(a)–(c), racks (sample) | two copies of a line; diagonal | product dimension=2=2·1; diagonal dimension=1≠1+1; solo unit=1 | product restriction necessary | none |
| 1.2(b),(d), gauge | input depth 2·bar; δ=Ej₁₅⁻¹ | res(2·bar)=2B; δ·Ej₁₂ᵏ is tiny for every standard k; lip=res(Ej₁₆) | normalization agrees | none |
| 2.3(a)–(b), query (sample) | a=b=id,c=0; V=𝔽₂,𝔽₃,𝔽₅ | report ranks=5,6,6; threshold=5; defect=(0,2)=0 only over 𝔽₂ | both characteristic cases agree | none |
| 2.3(c)–(e) | X=0; a=0 on a line | twice(s)(0×0)=0; range(a)=0; ker(a)=1; hypothesis 1≤e gives conclusion 1≤e | zero and sharp cases agree | none |
| 2.4(a), links | f=0, a=0,b=id on K | f∘a=b∘f=0; (f×f)(graph a)=0, while dim graph b=1 | surjectivity needed | none |
| 2.4(b)–(c), repeat and restrict | empty I; zero stable subobject | dim ker many(a)=0=0·dim ker a; restricted kernel=0≤dim ker a | empty and restriction cases agree | none |
| 2.5(a)–(c), extras and audit (sample) | affine halfspaces; constant reader c | at midpoint L=(L(p)+L(q))/2≤b; both audit bounds give dim=c | affine argument and audit agree; supplier absent | R01 |
| 2.6, hall and booth | pad=2,width=3; pair projection | pair dimension=12; hall=6; booth=3; 2·3=6; pick₀∘poke₀=id | dimensions agree | none |
| 2.6(d), inverse direction | vector (0,1) in K² | poke₀∘pick₀ sends (0,1) to (0,0); id sends it to (0,1) | only stated inverse is valid | none |
| 2.7, gate/action headline (sample) | tol=0,1; invalid table | ker bound=0 or dim hall; invalid play=0; Ready(0) forces ker dimension 0 | validity not inferred from zero action | R01 |
| 2.8, echo transport | dim hall=1,dim line Y=1 | syndrome dimension=4; allowed report dimension=4+1=5 | coefficient 4 agrees with query | none |
| 2.9, operator laws (sample) | A=E₁₂,B=E₂₁ on K² | AB=diag(1,0), BA=diag(0,1); post acts on left, pre on right | composition order distinguished | R01 |
| 2.9(c), stable masks | zero and whole subobjects | (a×a)(0)=0; (a×a)(K²)⊆K² | boundary cases agree; Sharp retained | none |
| 2.10, concert/recital (sample, headline) | two equal booth blocks; kernel dimension k | hall kernel=2k; hall dimension=2d; 2k≤tol·2d gives k≤tol·d | positive pad cancels | none |
| 2.10(c), home | solo and two-copy model | home dimensions=d,2d; unit·width=1·d,2·d; roof height=0 | rack normalization agrees | none |
| 2.29, graph criterion (sample) | diagonal, vertical line, full K² | (dim R,dim X,dim dom R)=(1,1,1),(1,1,0),(2,1,1) | only diagonal meets both inequalities | none |
| 2.29, zero source | X=0 | dim R≤0 forces R=0; unique map 0→Y has graph 0 | degenerate case agrees | none |
| 3.11, target and scope | zero-width section; fixed K₀ | dim V(0)=unit·0=0; Delivered has ∃K₀∀s∃z,b, not ∀s∃K₀ | zero and quantifier order agree | none |
| 3.12, premiere (sample, headline) | predicate P=false, with a premises witness | Virtuosity(false)=true; Choreography(false) would demand ∃q False=false | hypothesis pair is not vacuous | R01 |
| 4.13(a)–(d), dial inequalities | N=10⁶ in intermediate estimates | 2N¹³=2·10⁷⁸; N¹⁰⁰⁰⁰=10⁶⁰⁰⁰⁰; 4≤N⁸⁸; n⁴n⁻¹⁰⁰=n⁻⁹⁶≤1 | inequalities agree; not a full dial instance | R01 |
| 4.13(e), logarithmic condition | ε≤1/4; negative control ε=e^(−N³) | 200·4⁻⁹⁷≈7.96546·10⁻⁵⁷≤1; without log bound, ε¹⁰³<100e^(−N²) | log bound necessary | none |
| 4.14/4.14′, strict entropy (sample, headline) | order 26 on (1,2); η=1/32,B=0,w=10 | ℓ=18.021827; breadth·η=.8125; ℓη=.563182; 17≤ℓ | stated inputs compatible | none |
| 4.14, strength and emptiness | same parameters; J empty; η=1/4 | cap=4.653493·#J versus harvest 387.165563·#J; empty J:0≤0; η=1/4 requires 17≤ℓ≤4 | constants and exclusions agree | none |
| 4.15(a)–(b), cores | band (1,2),trim=.1; band (1,1.2) | core=(1.105171,1.809675); length=.493147=log2−.2; log1.2<.2 | core requires ringed condition | none |
| 4.15(c), still bound | x<fold; x≥fold in proof | first case integer coordinates have magnitude<1, hence H=0; second B+7+N²≤nx−2nN²trim≤ℓ(e) | split closes without negative B | none |
| 4.16, seats (sample) | ℚ(i), three lanes, one slot | rods=2·3=6; attendance=2Nω; E=12nNω=attendance·par | normalization agrees; supplier absent | R01 |
| 4.17(a), replay | residues modulo 4 | replay=[0,1,2,−1]; record gives [0,1,2,3]; replay(record 3)=−1≠3 | right inverse only | none |
| 4.17(b)–(c), bounds and branch action | coordinates 1+1; branch scalars 1/2,2 | 2≤exp(1), but 2>exp(0); true branch product=1, coefficient-truncated product=0 | slack and actual field action needed | none |
| 4.18, release/cap/peak | span=0; pad=1,x₀=0 | coordinate bound exp(−n·fold)<1 forces zero; peak error=2/n+1/n=3/n | cap now available under Laws and Released alone | none |
| 4.19, sharp masks | cube(0) | total=0; limit=(2Ej₁₄+1)/n; its residue error=0 at either view | stated scale comparison retained | none |
| 4.28(a)–(b), offers (sample) | η=1/4 and 1/8 | a·μtube=1/17 and 1/65; rate denominator=a(1+η²+η/2) | area and sensor constants agree | none |
| 4.28(b), colour average | ℚ(i), inert prime p=3 | two embeddings: colour totals (2·coin,0); average=coin; weight=1/2 | average is over colours, not prime ideals | none |
| 4.28(c), collection of moves | empty J; m successive lanes | empty: y=x,entropy loss=height change=0; summed error=m·100e^(−w)/a | identity and telescoping agree | none |
| 5.20, panels/cues (sample) | T singleton; empty T | singleton Sock=Pair and spool tuple is identity reindexing; empty product has dimension 0 | inverse and empty cases agree | R01 |
| 5.21, run/feeds | solo and two-copy panel | unit=1,2; Sock volume=2vol,4vol; product zone dimension=d₁+d₂ | product and unit conventions agree | none |
| 5.22, reads | fine count<Γ≤M; Z=nE | count<M≤M⁵ for M>1; n·ent/Z=ent/E | slot count and normalization agree | R01 |
| 5.23, tapped | U=0; U≠0,f=0 | zero:dim f(U)=0=dim U; nonzero spool cannot equal g∘0=0 | wrong zero map excluded | none |
| 5.24, axes/Span | x<0; x>bar; widths in [0,bar] | clamp(x)=0,bar,x respectively; lower pair bound=unit·(x+y−μ) | clamping preserves specified widths | none |
| 5.25, cold contract (sample) | zero cart; q input columns | br(0)=0 under ColdPage; mask=V(x)^q×ker ev(y); floor=unit·(qx+y−μ) | page hypothesis essential | none |
| 5.26, hot contract (sample) | Colored plus proposed buoyant data | Fair=3 page classes+20 fields; Colored gives 3, Launch must supply 20 | same printing and quantifiers retained | none |
| manuscript comparison §27 | source scale/tape definitions | BSD scales=e₅₀,e₁₇,e₁₃,e₉; source tape width=1; roadmap levels=EjS₅₀,EjS₁₇ and canopy at rolls | differences explicitly stated | none |
| supplier references, R02 | cited versus machine-read open suppliers | 14 open suppliers present; section output reads 13; base InterpolationAtRetainedPlaces omitted | coverage incomplete | R02 |

### Earlier review

| earlier remark | passage at this head | disposition |
| --- | --- | --- |
| R01, unavailable supplier | Description: “cannot merge before that roadmap does” | Disclosure repaired exactly as requested; availability still unresolved, R01 above. |
| C01, suppliers called consumers | Description: “The README also rests on HyperfiniteLengthCategories and its Parts II, III and V” | Classification repaired; the later appearance of PR #9373 creates C01 above. |
| C02, empty Lean file described as targets | Description: “Suggested.lean declares nothing” and “elaborates with no message” | Repaired; the actual file and fresh elaboration agree. |
| C03, source-status exception | README line 35: “the clause table(A) = table(coeff A) of 1.1(a)” | Repaired: explicitly listed among statements written here. |
| C04, cap overhypothesized | README 4.18(d): “Laws, Released(f, p) and span(a) ≥ 0 give” | Repaired; the filed clause remains and the general cap is added. |
| N01, unsigned references | README line 32: “InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII and ObstructionToMixingPartIII are cited with the section sign everywhere” | Partly repaired; Part II is now read by the section check. Remaining six suppliers: R02. |
| N02, hall/ledger homonyms | README line 54: “the ledger of SimultaneousArithmeticRealizationPartIV §3.10(d) and hall(i, z) of SimultaneousArithmeticRealizationPartII §5.14(b)” | Repaired; the following clause also names Part V and distinguishes the hall of 2.6. |

### Source sample

ER means `lean/OAI/NumberTheory/EllipticRank`, Amb means ER/Ambient, Ar means ER/Arrow, Ac means Amb/Acoustics, Ga means Amb/Gallery, and DT means `lean/OAI/NumberTheory/RankCircuits/DeskTheory`. These are paths at OAI26lib commit 25d68c0, not pinned Tau Ceti modules. The formal sources have declaration locators rather than printed pages.

| sampled target | source opened at its locator | comparison |
| --- | --- | --- |
| 1.1 | ER/Dense/GridOps.lean: table_coord, table_eq, table_add, table_mul, represents_iff, strut_table | integral/OK restrictions retained; coefficient-idempotence addition separately attributed |
| 1.2 | Amb/Rack.lean: bank_one, bank_add, bank_mul, chassis; Gauge.lean: gauge, δ, lip; Tuning.lean: Playhouse.mesh | two racks, depth, units and scale indices agree |
| 2.3 | Ar/Chime.lean: Echo.mem; Alto.lean: adds, slides, squares, twice, isGraph, active | report, four syndrome coordinates and bound agree |
| 2.5 | ER/Gate/Unwrap.lean: convex_extra, unwrap; Ar/Broadcast.lean: voice, on_rate, on_chorus, on_plain; Audition.lean: dim_image_le, le_dim_image | affine predicates and both audit inequalities agree; R01 concerns their supplier |
| 2.7 | Ar/Solo.lean: gate_isGraph, play, play_active, button | Airy, Valid, Ready, nonnegative moderate tolerance retained |
| 2.9 | Ar/Round.lean: play_sum, play_square; Steps.lean: play_post, play_pre, play_lane, play_missing; Prelude.lean; Curtain.lean | validity/scalar hypotheses and composition order agree |
| 2.10 | Ar/Concert.lean: concert, strike; Recital.lean: recital, recital_active; Home.lean: dim_home, dim_roof | action fields, positive pad cancellation and rack units agree |
| 2.29 | Ar/Alto.lean: isGraph; HyperfiniteLengthCategoriesPartIII §§3.11–3.13 | general form derived from domain/vertical dimension identity; not falsely attributed to source |
| 3.12 | Amb/Rehearsal.lean: playhouse_veto, Virtuosity, premiere; Delivered.lean: Delivered | ∃K₀∀soundstage∃playhouse/showpiece, six inputs and predicate hypotheses agree |
| 4.14 | Ac/Mortality.lean: low_strict_sep, low_strict; DT/Soil.lean: soil_palette, area, fresh_tag; Offer.lean: Offer.collection | Galois, Laws, tags, width, pitch and room constants agree |
| 4.16 | Ac/CastingCall.lean: audience_par, audience_rent, audience_pos; HouseQuiet.lean: subadd, seating, Reach.quiet | attendance normalization and 1/n conclusion agree |
| 4.28 | DT/Soil.lean: floor_le, soil_palette, area; Offer.lean: Offer, Move, Offer.move, Offer.collection | degree-weighted averaging, eventual offer and move inequality agree |
| 5.20 | Ga/Panel.lean: Panel, spool, rewind, replay_spool; Cue.lean: Cue, call, Projects | coordinate inverse, packet injectivity and projections agree |
| 5.25 | Ga/ColorGuard.lean: Colored, Guard; Wheelhouse.lean: cart_print, tapped_cart, cartzone_dim, cartzone_price | three pages, Sale, four comparison fields and NilSale/Starry hypotheses agree |
| 5.26 | Ga/TicketHall.lean: boat, Launch, Hall | Provisions → Starry → ∀p, Colored(p) → ∃k, Fair; four record fields agree |

Additional wording comparisons: 2.4 Links against Ar/Legato.lean, 2.6 inscription/hall against Ar/Hall.lean, 3.11 scope/Ready against Amb/Showpiece.lean, 4.15 core against Ac/Whisper.lean, and 4.17 record/replay against Ac/Tape.lean. Manuscript comparisons were read at OAI26TSF Theorem 8.19, p. 175; §8.2.6, pp. 180–182; §15.1.1, p. 398; Theorem 15.1 and Definition 15.2, p. 399; Definition 15.8 and §15.1.4, p. 401; §15.2, p. 406; and OAI26BSD Definition 3.42 and Proposition 3.43, p. 63, Definition 3.44, p. 68. The printed running heads establish the page numbers.

### Supplier citations

Every needs-line citation is listed below, one row per section id. “Board” refers to the accepted design in the merge order, not a module available at the Lean pins. Open-head rows refer to `TauCetiRoadmap/<supplier>/README.md` at the indicated PR; board rows refer to `packages/<supplier>/design/README.md`. The number following the PR or “Board” is the heading's line. These are readings of the statements, not merely title matches. The missing supplier's rows remain unresolved.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.4 | PR #9131, line 134 | yes | Kits |
| 1.1 | RestrictionSpacesOfStations §1.7 | PR #9131, line 211 | yes | Roofs and the parameters of a station |
| 1.1 | RestrictionSpacesOfStations §1.21 | PR #9131, line 255 | yes | Coordinates in a basis against conjugates; the regular representation |
| 1.1 | RestrictionSpacesOfStationsPartII §1.2 | PR #9230, line 82 | yes | Matrices at a station |
| 1.1 | RestrictionSpacesOfStationsPartII §1.3 | PR #9230, line 111 | yes | Coordinates at a station |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | PR #9112, line 331 | yes | Grids and grid actions |
| 1.1 | HyperfiniteLengthCategories §2.5 | Board, line 204 | yes | Transfer and the quotation |
| 1.2 | RestrictionSpacesOfStations §5.17 | PR #9131, line 579 | yes | Reduction data and gauges |
| 1.2 | RestrictionSpacesOfStationsPartII §1.4 | PR #9230, line 137 | yes | Motors, chassis and sheets |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | PR #9230, line 269 | yes | The section page |
| 1.2 | RestrictionSpacesOfStationsPartIII §2.7 | PR #9112, line 331 | yes | Grids and grid actions |
| 1.2 | RestrictionSpacesOfStationsPartIII §2.12 | PR #9112, line 464 | yes | Rooted and watered plates, spans and rebased sheets |
| 1.2 | GlobalAndLocalRegisters §2.5 | PR #9167, line 181 | yes | Inputs |
| 1.2 | GlobalAndLocalRegisters §4.12 | PR #9167, line 413 | yes | Compilers |
| 1.2 | GlobalAndLocalRegisters §5.13 | PR #9167, line 465 | yes | The mill |
| 1.2 | GlobalAndLocalRegisters §5.15 | PR #9167, line 536 | yes | Yields, zooms, chutes and deliveries |
| 1.2 | HyperfiniteLengthCategories §4.12 | Board, line 475 | yes | Packing, quantifiers over testable types, sections, selection |
| 1.2 | HyperfiniteLengthCategoriesPartII §5.14 | Board, line 1470 | yes | The collection's sequences of scales; internal permutations |
| 1.2 | InterpolationAtRetainedPlacesPartII §1.1 | PR #9347, line 70 | yes | Views, stage data and soundstages |
| 1.2 | InterpolationAtRetainedPlacesPartII §1.6 | PR #9347, line 171 | yes | Pads and raw registers |
| 1.2 | InterpolationAtRetainedPlacesPartII §1.8 | PR #9347, line 208 | yes | Playhouses |
| 1.2 | HyperfiniteLengthCategoriesPartIII §2.22 | Board, line 348 | yes | Algebraic length categories |
| 1.2 | HyperfiniteLengthCategoriesPartIII §4.17 | Board, line 644 | yes | Weights and the dimension of a hyperfinite product |
| 2.3 | RestrictionSpacesOfStations §3.13 | PR #9131, line 459 | yes | Lucid and whole objects; zone images |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.4 | Board, line 191 | yes | Length categories at a scale |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.9 | Board, line 391 | yes | Objects, elements and subobjects |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.10 | Board, line 414 | yes | Wire maps that descend; binary products |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.11 | Board, line 435 | yes | Additive relations and graphs |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.12 | Board, line 463 | yes | Maps, images and kernels |
| 2.3 | HyperfiniteLengthCategoriesPartIII §3.13 | Board, line 498 | yes | Injective and surjective maps; isomorphisms |
| 2.3 | HyperfiniteLengthCategoriesPartIII §2.22 | Board, line 348 | yes | Algebraic length categories |
| 2.4 | RestrictionSpacesOfStations §3.13 | PR #9131, line 459 | yes | Lucid and whole objects; zone images |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.12 | Board, line 463 | yes | Maps, images and kernels |
| 2.4 | HyperfiniteLengthCategoriesPartIII §3.13 | Board, line 498 | yes | Injective and surjective maps; isomorphisms |
| 2.4 | HyperfiniteLengthCategoriesPartIII §4.15 | Board, line 580 | yes | Hyperfinite products and meets |
| 2.4 | HyperfiniteLengthCategoriesPartIII §4.17 | Board, line 644 | yes | Weights and the dimension of a hyperfinite product |
| 2.4 | ObstructionToMixingPartII §1.1 | PR #9331, line 60 | yes | Actions of a stock on an object |
| 2.5 | SimultaneousArithmeticRealization §2.7 | absent | unresolved | R01 |
| 2.5 | SimultaneousArithmeticRealization §3.13 | absent | unresolved | R01 |
| 2.5 | SimultaneousArithmeticRealization §3.14 | absent | unresolved | R01 |
| 2.5 | SimultaneousArithmeticRealization §3.15 | absent | unresolved | R01 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | PR #8975, line 220 | yes | The inventory contract |
| 2.5 | GlobalAndLocalRegisters §2.6 | PR #9167, line 212 | yes | Good worlds and evaluation |
| 2.5 | GlobalAndLocalRegisters §3.10 | PR #9167, line 337 | yes | Namings, commands and clearness |
| 2.5 | GlobalAndLocalRegisters §5.13 | PR #9167, line 465 | yes | The mill |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.6 | Board, line 883 | yes | The residue field and the residue map |
| 2.5 | InterpolationAtRetainedPlacesPartII §1.3 | PR #9347, line 123 | yes | Programs and productions |
| 2.5 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 2.6 | GlobalAndLocalRegisters §5.13 | PR #9167, line 465 | yes | The mill |
| 2.6 | RestrictionSpacesOfStations §3.13 | PR #9131, line 459 | yes | Lucid and whole objects; zone images |
| 2.6 | RestrictionSpacesOfStations §5.17 | PR #9131, line 579 | yes | Reduction data and gauges |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | Board, line 883 | yes | The residue field and the residue map |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.9 | Board, line 391 | yes | Objects, elements and subobjects |
| 2.6 | HyperfiniteLengthCategoriesPartIII §3.13 | Board, line 498 | yes | Injective and surjective maps; isomorphisms |
| 2.6 | HyperfiniteLengthCategoriesPartIII §4.17 | Board, line 644 | yes | Weights and the dimension of a hyperfinite product |
| 2.6 | InterpolationAtRetainedPlacesPartII §1.5 | PR #9347, line 155 | yes | Ink and performances |
| 2.6 | InterpolationAtRetainedPlacesPartII §1.6 | PR #9347, line 171 | yes | Pads and raw registers |
| 2.6 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 2.7 | SimultaneousArithmeticRealization §1.2 | absent | unresolved | R01 |
| 2.7 | SimultaneousArithmeticRealization §3.15 | absent | unresolved | R01 |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | Board, line 498 | yes | Injective and surjective maps; isomorphisms |
| 2.8 | SimultaneousArithmeticRealization §3.14 | absent | unresolved | R01 |
| 2.8 | GlobalAndLocalRegisters §5.13 | PR #9167, line 465 | yes | The mill |
| 2.9 | SimultaneousArithmeticRealization §1.2 | absent | unresolved | R01 |
| 2.9 | SimultaneousArithmeticRealization §3.14 | absent | unresolved | R01 |
| 2.9 | SimultaneousArithmeticRealization §3.15 | absent | unresolved | R01 |
| 2.9 | RestrictionSpacesOfStations §3.13 | PR #9131, line 459 | yes | Lucid and whole objects; zone images |
| 2.9 | InterpolationAtRetainedPlacesPartII §1.6 | PR #9347, line 171 | yes | Pads and raw registers |
| 2.9 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 2.10 | ObstructionToMixingPartII §1.1 | PR #9331, line 60 | yes | Actions of a stock on an object |
| 2.10 | HyperfiniteLengthCategoriesPartIII §4.17 | Board, line 644 | yes | Weights and the dimension of a hyperfinite product |
| 2.10 | InterpolationAtRetainedPlacesPartII §1.6 | PR #9347, line 171 | yes | Pads and raw registers |
| 2.10 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 2.10 | InterpolationAtRetainedPlacesPartII §1.2 | PR #9347, line 99 | yes | Sceneries |
| 2.29 | HyperfiniteLengthCategoriesPartIII §3.9 | Board, line 391 | yes | Objects, elements and subobjects |
| 2.29 | HyperfiniteLengthCategoriesPartIII §3.11 | Board, line 435 | yes | Additive relations and graphs |
| 2.29 | HyperfiniteLengthCategoriesPartIII §3.12 | Board, line 463 | yes | Maps, images and kernels |
| 2.29 | HyperfiniteLengthCategoriesPartIII §2.22 | Board, line 348 | yes | Algebraic length categories |
| 2.29 | HyperfiniteLengthCategoriesPartIII §3.23 | Board, line 543 | yes | The calculus in every algebraic length category |
| 3.11 | RestrictionSpacesOfStationsPartII §1.1 | PR #9230, line 51 | yes | Widths and live slots |
| 3.11 | RestrictionSpacesOfStationsPartII §1.2 | PR #9230, line 82 | yes | Matrices at a station |
| 3.11 | RestrictionSpacesOfStationsPartII §1.4 | PR #9230, line 137 | yes | Motors, chassis and sheets |
| 3.11 | RestrictionSpacesOfStationsPartII §2.7 | PR #9230, line 229 | yes | Printings and plates |
| 3.11 | RestrictionSpacesOfStationsPartII §3.16 | PR #9230, line 500 | yes | Pages, trials and factories |
| 3.11 | RestrictionSpacesOfStationsPartII §4.18 | PR #9230, line 558 | yes | Tensor units, universal orders and the gauge law |
| 3.11 | RestrictionSpacesOfStationsPartII §5.19 | PR #9230, line 624 | yes | Plus slots and air |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.7 | PR #9112, line 331 | yes | Grids and grid actions |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.8 | PR #9112, line 354 | yes | Column masks and bills |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.9 | PR #9112, line 371 | yes | Quotes, clients, carts and the raw sale |
| 3.11 | RestrictionSpacesOfStationsPartIII §2.12 | PR #9112, line 464 | yes | Rooted and watered plates, spans and rebased sheets |
| 3.11 | ObstructionToMixingPartIII §6.21 | PR #9311, line 761 | yes | The veto |
| 3.11 | InterpolationAtRetainedPlacesPartII §1.1 | PR #9347, line 70 | yes | Views, stage data and soundstages |
| 3.11 | InterpolationAtRetainedPlacesPartII §1.6 | PR #9347, line 171 | yes | Pads and raw registers |
| 3.11 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 3.11 | InterpolationAtRetainedPlacesPartII §1.8 | PR #9347, line 208 | yes | Playhouses |
| 3.11 | InterpolationAtRetainedPlacesPartII §1.9 | PR #9347, line 222 | yes | The canopy |
| 3.11 | InterpolationAtRetainedPlacesPartII §2.13 | PR #9347, line 310 | yes | The premises |
| 3.11 | HyperfiniteLengthCategories §3.6 | Board, line 248 | yes | Internal maps, predicates, finiteness, the index |
| 3.12 | InterpolationAtRetainedPlacesPartII §1.4 | PR #9347, line 141 | yes | Snapshots |
| 3.12 | InterpolationAtRetainedPlacesPartII §1.8 | PR #9347, line 208 | yes | Playhouses |
| 3.12 | InterpolationAtRetainedPlacesPartII §2.13 | PR #9347, line 310 | yes | The premises |
| 3.12 | InterpolationAtRetainedPlacesPartII §2.14 | PR #9347, line 328 | yes | Booking |
| 3.12 | InterpolationAtRetainedPlacesPartII §2.15 | PR #9347, line 342 | yes | Provisions |
| 3.12 | InterpolationAtRetainedPlacesPartII §3.19 | PR #9347, line 422 | yes | Finite menus |
| 3.12 | ObstructionToMixingPartIII §6.21 | PR #9311, line 761 | yes | The veto |
| 3.12 | SimultaneousArithmeticRealization §3.15 | absent | unresolved | R01 |
| 3.12 | SimultaneousArithmeticRealization §4.16 | absent | unresolved | R01 |
| 3.12 | SimultaneousArithmeticRealization §4.17 | absent | unresolved | R01 |
| 3.12 | HyperfiniteLengthCategoriesPartV §1.2 | Board, line 70 | yes | Observers, nearness, the specification, ready |
| 3.12 | GlobalAndLocalRegisters §5.15 | PR #9167, line 536 | yes | Yields, zooms, chutes and deliveries |
| 3.12 | HyperfiniteLengthCategories §2.5 | Board, line 204 | yes | Transfer and the quotation |
| 3.12 | PressureLawsAndTaggedPackets §2.1 | PR #7656, line 366 | yes | The world rules |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | PR #8415, line 412 | yes | Branch kernels, the tag rule and WAPI |
| 4.13 | SimultaneousArithmeticRealization §2.7 | absent | unresolved | R01 |
| 4.14 | PressureLawsAndTaggedPackets §1.6 | PR #7656, line 239 | yes | Reads, tests and recoverability |
| 4.14 | PressureLawsAndTaggedPackets §1.7 | PR #7656, line 256 | yes | Flows, contexts, dominance and rebates |
| 4.14 | PressureLawsAndTaggedPackets §1.8 | PR #7656, line 271 | yes | The flow laws |
| 4.14 | PressureLawsAndTaggedPackets §1.9 | PR #7656, line 287 | yes | Setups, desks and tags |
| 4.14 | PressureLawsAndTaggedPackets §2.1 | PR #7656, line 366 | yes | The world rules |
| 4.14 | PressureLawsAndTaggedPackets §2.3 | PR #7656, line 423 | yes | Grading |
| 4.14 | PressureLawsAndTaggedPackets §2.5 | PR #7656, line 475 | yes | Sensors and the pressure laws |
| 4.14 | PressureLawsAndTaggedPackets §2.6 | PR #7656, line 511 | yes | Harvest |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | PR #8415, line 335 | yes | Witt prisms |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §3.8 | PR #8415, line 373 | yes | The prism statement holds |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §4.9 | PR #8415, line 412 | yes | Branch kernels, the tag rule and WAPI |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §3.6 | PR #8422, line 288 | yes | The harvest |
| 4.15 | RestrictionSpacesOfStations §1.6 | PR #9131, line 180 | yes | Stamps, slots and cells |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | PR #9230, line 111 | yes | Coordinates at a station |
| 4.15 | PressureLawsAndTaggedPackets §2.6 | PR #7656, line 511 | yes | Harvest |
| 4.15 | InterpolationAtRetainedPlaces §1.3 | PR #9373, line 119 | yes | Saturation of tags; the hue |
| 4.15 | InterpolationAtRetainedPlaces §2.9 | PR #9373, line 302 | yes | The entropy ceiling of tagged trimmed signals |
| 4.15 | InterpolationAtRetainedPlacesPartII §1.2 | PR #9347, line 99 | yes | Sceneries |
| 4.16 | RestrictionSpacesOfStationsPartII §1.3 | PR #9230, line 111 | yes | Coordinates at a station |
| 4.16 | SimultaneousArithmeticRealization §2.8 | absent | unresolved | R01 |
| 4.16 | SimultaneousArithmeticRealization §2.9 | absent | unresolved | R01 |
| 4.16 | SimultaneousArithmeticRealization §2.10 | absent | unresolved | R01 |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | PR #7656, line 271 | yes | The flow laws |
| 4.16 | InterpolationAtRetainedPlaces §2.6 | PR #9373, line 216 | yes | Columns, sinks, envelopes and loads |
| 4.16 | InterpolationAtRetainedPlacesPartII §1.2 | PR #9347, line 99 | yes | Sceneries |
| 4.17 | ActivationOfProjectedProductsPartII §1.2 | PR #8982, line 91 | yes | Sector types on stations |
| 4.17 | ActivationOfProjectedProductsPartII §1.3 | PR #8982, line 118 | yes | Copying and capacity |
| 4.17 | SimultaneousArithmeticRealization §3.13 | absent | unresolved | R01 |
| 4.17 | InterpolationAtRetainedPlaces §1.1 | PR #9373, line 62 | yes | Marks |
| 4.17 | InterpolationAtRetainedPlaces §1.3 | PR #9373, line 119 | yes | Saturation of tags; the hue |
| 4.17 | InterpolationAtRetainedPlaces §1.4 | PR #9373, line 150 | yes | Wire marks, crayons and the dye mask |
| 4.17 | InterpolationAtRetainedPlaces §2.7 | PR #9373, line 248 | yes | Boxes of integers |
| 4.17 | InterpolationAtRetainedPlacesPartII §1.6 | PR #9347, line 171 | yes | Pads and raw registers |
| 4.17 | InterpolationAtRetainedPlacesPartII §3.16 | PR #9347, line 369 | yes | Letters on lanes |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | PR #7656, line 475 | yes | Sensors and the pressure laws |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | PR #8415, line 373 | yes | The prism statement holds |
| 4.17 | RestrictionSpacesOfStationsPartII §1.3 | PR #9230, line 111 | yes | Coordinates at a station |
| 4.18 | RestrictionSpacesOfStationsPartII §1.3 | PR #9230, line 111 | yes | Coordinates at a station |
| 4.18 | PressureLawsAndTaggedPackets §2.3 | PR #7656, line 423 | yes | Grading |
| 4.18 | PressureLawsAndTaggedPackets §2.5 | PR #7656, line 475 | yes | Sensors and the pressure laws |
| 4.18 | SimultaneousArithmeticRealization §2.7 | absent | unresolved | R01 |
| 4.18 | SimultaneousArithmeticRealization §3.13 | absent | unresolved | R01 |
| 4.18 | InterpolationAtRetainedPlaces §1.1 | PR #9373, line 62 | yes | Marks |
| 4.18 | InterpolationAtRetainedPlaces §1.4 | PR #9373, line 150 | yes | Wire marks, crayons and the dye mask |
| 4.18 | InterpolationAtRetainedPlaces §2.6 | PR #9373, line 216 | yes | Columns, sinks, envelopes and loads |
| 4.18 | InterpolationAtRetainedPlacesPartII §3.16 | PR #9347, line 369 | yes | Letters on lanes |
| 4.18 | InterpolationAtRetainedPlacesPartII §3.17 | PR #9347, line 386 | yes | Flyers |
| 4.19 | RestrictionSpacesOfStationsPartII §1.3 | PR #9230, line 111 | yes | Coordinates at a station |
| 4.19 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 4.19 | InterpolationAtRetainedPlacesPartII §5.28 | PR #9347, line 639 | yes | Working hypotheses |
| 4.19 | InterpolationAtRetainedPlacesPartII §5.29 | PR #9347, line 657 | yes | Adverts |
| 4.19 | InterpolationAtRetainedPlacesPartII §5.30 | PR #9347, line 675 | yes | Units |
| 4.19 | InterpolationAtRetainedPlacesPartII §5.33 | PR #9347, line 744 | yes | Cards, cubes and carts |
| 4.19 | InterpolationAtRetainedPlacesPartII §5.34 | PR #9347, line 766 | yes | Keys |
| 4.28 | PressureLawsAndTaggedPackets §1.5 | PR #7656, line 214 | yes | Worlds: hits, quietness, tags and carrying |
| 4.28 | PressureLawsAndTaggedPackets §1.9 | PR #7656, line 287 | yes | Setups, desks and tags |
| 4.28 | PressureLawsAndTaggedPackets §2.1 | PR #7656, line 366 | yes | The world rules |
| 4.28 | PressureLawsAndTaggedPackets §2.5 | PR #7656, line 475 | yes | Sensors and the pressure laws |
| 4.28 | PressureLawsAndTaggedPackets §2.6 | PR #7656, line 511 | yes | Harvest |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7 | PR #8415, line 335 | yes | Witt prisms |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §3.4 | PR #8422, line 227 | yes | Primes in windows |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §3.6 | PR #8422, line 288 | yes | The harvest |
| 5.20 | SimultaneousArithmeticRealization §2.8 | absent | unresolved | R01 |
| 5.20 | SimultaneousArithmeticRealization §3.13 | absent | unresolved | R01 |
| 5.20 | SimultaneousArithmeticRealization §3.15 | absent | unresolved | R01 |
| 5.20 | GlobalAndLocalRegisters §3.9 | PR #9167, line 311 | yes | Bundles, capacity, cost and entropy readers |
| 5.20 | InterpolationAtRetainedPlacesPartII §1.6 | PR #9347, line 171 | yes | Pads and raw registers |
| 5.21 | GlobalAndLocalRegisters §3.7 | PR #9167, line 258 | yes | Registers and arrows |
| 5.21 | GlobalAndLocalRegisters §3.9 | PR #9167, line 311 | yes | Bundles, capacity, cost and entropy readers |
| 5.21 | GlobalAndLocalRegisters §5.13 | PR #9167, line 465 | yes | The mill |
| 5.21 | HyperfiniteLengthCategories §2.5 | Board, line 204 | yes | Transfer and the quotation |
| 5.21 | InterpolationAtRetainedPlaces §6.21 | PR #9373, line 748 | yes | Pools, paints and product ores |
| 5.21 | InterpolationAtRetainedPlacesPartII §1.8 | PR #9347, line 208 | yes | Playhouses |
| 5.21 | InterpolationAtRetainedPlacesPartII §5.29 | PR #9347, line 657 | yes | Adverts |
| 5.21 | InterpolationAtRetainedPlacesPartII §1.7 | PR #9347, line 190 | yes | The stencil, chords and notes |
| 5.22 | SimultaneousArithmeticRealization §2.9 | absent | unresolved | R01 |
| 5.22 | SimultaneousArithmeticRealization §3.13 | absent | unresolved | R01 |
| 5.22 | GlobalAndLocalRegisters §2.5 | PR #9167, line 181 | yes | Inputs |
| 5.22 | GlobalAndLocalRegisters §2.6 | PR #9167, line 212 | yes | Good worlds and evaluation |
| 5.22 | GlobalAndLocalRegisters §5.13 | PR #9167, line 465 | yes | The mill |
| 5.22 | HyperfiniteLengthCategoriesPartII §1.2 | Board, line 697 | yes | The horizon and the scales |
| 5.23 | RestrictionSpacesOfStations §5.17 | PR #9131, line 579 | yes | Reduction data and gauges |
| 5.23 | RestrictionSpacesOfStations §5.18 | PR #9131, line 603 | yes | Reduction operations |
| 5.23 | HyperfiniteLengthCategoriesPartIII §2.7 | Board, line 278 | yes | Detection, length, rank–nullity and modularity for zones |
| 5.24 | GlobalAndLocalRegisters §5.13 | PR #9167, line 465 | yes | The mill |
| 5.24 | RestrictionSpacesOfStations §5.17 | PR #9131, line 579 | yes | Reduction data and gauges |
| 5.24 | RestrictionSpacesOfStationsPartII §1.4 | PR #9230, line 137 | yes | Motors, chassis and sheets |
| 5.24 | RestrictionSpacesOfStationsPartII §3.8 | PR #9230, line 269 | yes | The section page |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | Board, line 883 | yes | The residue field and the residue map |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.1 | PR #9347, line 70 | yes | Views, stage data and soundstages |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.2 | PR #9347, line 99 | yes | Sceneries |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.8 | PR #9347, line 208 | yes | Playhouses |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.9 | PR #9347, line 222 | yes | The canopy |
| 5.24 | InterpolationAtRetainedPlacesPartII §3.17 | PR #9347, line 386 | yes | Flyers |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.28 | PR #9347, line 639 | yes | Working hypotheses |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.29 | PR #9347, line 657 | yes | Adverts |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.33 | PR #9347, line 744 | yes | Cards, cubes and carts |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.34 | PR #9347, line 766 | yes | Keys |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | PR #8415, line 335 | yes | Witt prisms |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | PR #8415, line 373 | yes | The prism statement holds |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | PR #9230, line 269 | yes | The section page |
| 5.25 | RestrictionSpacesOfStationsPartII §3.9 | PR #9230, line 292 | yes | The cold page |
| 5.25 | RestrictionSpacesOfStationsPartII §3.13 | PR #9230, line 423 | yes | The mask page and the price page |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | PR #9230, line 624 | yes | Plus slots and air |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.8 | PR #9112, line 354 | yes | Column masks and bills |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | PR #9112, line 371 | yes | Quotes, clients, carts and the raw sale |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.28 | PR #9347, line 639 | yes | Working hypotheses |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.29 | PR #9347, line 657 | yes | Adverts |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.32 | PR #9347, line 726 | yes | Nil sales |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.33 | PR #9347, line 744 | yes | Cards, cubes and carts |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.34 | PR #9347, line 766 | yes | Keys |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.8 | PR #8415, line 373 | yes | The prism statement holds |
| 5.26 | RestrictionSpacesOfStationsPartVI §1.1 | PR #9166, line 67 | yes | Pixels, buoyant data and boats |
| 5.26 | RestrictionSpacesOfStationsPartVI §1.2 | PR #9166, line 88 | yes | The fairness hypothesis |
| 5.26 | RestrictionSpacesOfStationsPartVI §1.4 | PR #9166, line 168 | yes | The statement |
| 5.26 | RestrictionSpacesOfStationsPartVI §5.31 | PR #9166, line 1025 | yes | The headline |
| 5.26 | InterpolationAtRetainedPlacesPartII §2.15 | PR #9347, line 342 | yes | Provisions |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.28 | PR #9347, line 639 | yes | Working hypotheses |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | PR #7656, line 366 | yes | The world rules |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.8 | PR #8415, line 373 | yes | The prism statement holds |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §4.9 | PR #8415, line 412 | yes | Branch kernels, the tag rule and WAPI |

Downstream use: premiere, 12 clauses: world/tag rules → PressureLawsAndTaggedPackets §2.1; goal → ObstructionToMixingPartIII §6.21(d); Audience → SimultaneousArithmeticRealization §3.15(e), unavailable (R01); Hospitality → its §4.16(a), unavailable (R01); uniform K₀≥10¹² → its §4.17(a), unavailable (R01); oracle Ready → HyperfiniteLengthCategoriesPartV §1.2(d); delivery → GlobalAndLocalRegisters §5.15(d); Choreography → InterpolationAtRetainedPlacesPartII §3.19(c); Virtuosity → 3.12(b); soundstage and root condition → InterpolationAtRetainedPlacesPartII §1.1 and 3.11(f); premiered showpiece with Gauges → 3.11(b)–(f); quantified construction → 3.12(c). The missing definitions remain gaps even though their propositions occur as hypotheses.

Downstream use: strict entropy, 8 clauses: number field/Galois and finite lanes → Mathlib native fields and finite types; setup/Laws → PressureLawsAndTaggedPackets §2.5; finite separated entries and weighted length/breadth → its §2.6; tags and conjugate bound → its §§1.9 and 2.6 plus 4.14; pitch and room inequalities → 4.14; eventual tube offers → 4.28(b); tag-preserving moves → 4.28(c); entropy conclusion → 4.14 and its primed form, using PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9 and the pinned prime number theorem.

Downstream use: hall action, 8 clauses: performance/Airy → InterpolationAtRetainedPlacesPartII §§1.5–1.6; mill → GlobalAndLocalRegisters §5.13; whole hall → 2.6; signed tables/scalars/readiness → SimultaneousArithmeticRealization §1.2, unavailable (R01); graph and action maps → 2.7; add/square/post/pre/missing/lane laws → 2.9; action packaging → 2.10(a) and ObstructionToMixingPartII §1.1; kernel tolerance → 2.7(b), with the booth version in 2.10(b).

The README names exactly these three headlines. `Suggested.lean` names all three, their hypotheses and the missing carriers. Its empty namespace contains no substitute predicates, data admissions, theorem padding or overrides. A native matrix theorem cannot replace any of them. The pinned Tau Ceti `CategoryTheory.length` is ℕ∞-valued Krull dimension of subobjects, not the scale-dependent residue-valued dimension and internal universe needed here. With zero declarations, the binder-retention and one-tactic tests have zero subjects; no proposed signature was silently omitted from those tests.

- Sources: all 15 seeded targets checked at their formal locators or, for 2.29, against its stated derivation; 9 manuscript locator groups read with printed pagination; no unverified locator flag found.
- Libraries: 11 cited Mathlib declarations opened: `LinearMap.toMatrix'`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr` (LinearAlgebra/Matrix/ToLin.lean:377,1033,1056); `AlgHom.mapMatrix` (Data/Matrix/Basic.lean:698); `Matrix.compAlgEquiv` (Data/Matrix/Composition.lean:182); `convexHull_min` (Analysis/Convex/Hull.lean:66); `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61); `ZMod.valMinAbs` (Data/ZMod/ValMinAbs.lean:27); `Chebyshev.isEquivalent_theta_id` (NumberTheory/LSeries/WeakPNT.lean:104); `Real.tendsto_exp_atTop` (Analysis/SpecialFunctions/Exp.lean:212); `Asymptotics.IsEquivalent.comp_tendsto` (Analysis/Asymptotics/AsymptoticEquivalent.lean:473). Also opened `ge_of_tendsto`, generated by the dual declaration in Topology/Order/OrderClosed.lean:132, and Tau Ceti's CategoryTheory/Subobject/Length.lean and CategoryTheory/Abelian/Length.lean.
- Suppliers: 236 needs-line references in 109 groups; 211 references resolve to 99 distinct ids in 18 suppliers; 25 references to SimultaneousArithmeticRealization are unavailable. All located sections were read.
- Automatic checks: worker's text, dependency, section, supplier-gap and targeted-build checks passed; fresh dependency/section runs passed with the output below; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/Suggested.lean` exited 0 with no messages; the worker's targeted build also passed; 0 declarations, 0 admissions.
- Diff: new folder, 3 files, 1057 added lines; no change outside it, no deleted base items and no changed fingerprints; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Filed text: 27 sections compared, from board issue 41810; departures: none. §§1–26 retain their clause order, hypotheses, constants and statuses; §27 remains the manuscript comparison. The general cap is added beside the filed cap.

Dependency check output:

```text
depcheck: 167 roadmaps, 944 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlacesPartII (#9347 at 28ed0ab); ObstructionToMixingPartII (#9331 at b948f22); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); ObstructionToMixingPartIII (#9311 at d047899); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Beyond the filed text

The added targets are coefficient-idempotence and the native regular-representation comparison in 1.1, the general graph criterion 2.29, the separately stated tube offers/moves 4.28, the primed forms using supplied PrismAPI/WAPI and Mathlib's prime number theorem, and the standalone cap in 4.18(d). The additional Checks and explicit supplier contracts preserve the filed statements. Section 2.29 extends the source's whole-object case by the supplier's dimension identity; 4.28 exposes steps used inside PressureLawsAndTaggedPacketsPartIV §3.6. Neither addition duplicates a separately owned target found in the ownership search.

Overlap check: read InterpolationAtRetainedPlacesPartIV (#9382, scope at README:955), InterpolationAtRetainedPlacesPartV (#9376, scope at README:899), InterpolationAtRetainedPlacesPartII (#9347, scope at README:825), InterpolationAtRetainedPlaces (#9373, scope at README:788), and RestrictionSpacesOfStationsPartIII (#9112, scope at README:558); the closest-main list was empty. Part II owns performances, sceneries and playhouses; the base owns marks and flow subadditivity; RestrictionSpacesOfStationsPartIII owns grid motors and consequences of the page hypotheses; this Part III owns the hall action, strict entropy, Delivered and the run contracts; Parts IV and V prove the later contracts and Virtuosity. Part IV's second-isomorphism criterion is distinct from 2.29. No second copy or shared ownership was found. EntropyAndSourceCoding and RepresentationTheory on main were also read for context; Shannon entropy and finite-length categorical algebra do not supply this setup/scale interface.

Source independence: 22 passages compared with 3 sources, including the 14 source-backed sampled units, five further definition passages and three manuscript comparisons; no copied prose identified. Largest share: OAI26lib, 63 file locators in 28 of the 35 source-labelled locator groups on the Locators lines. The source directory organization and manuscript section headings were compared: the plan interleaves Dense, Gate, Arrow, Ambient, Acoustics and DeskTheory before Gallery. Needs force the hall from tables, the premiere from the hall/chassis, and run contracts from those objects and the analytic bounds; there is no unexplained one-to-one run of source chapters.

Research link: the README links these constructions through Parts IV–V to interpolation at retained places. OpenAI (2026), OAI26TSF Theorem 15.1 and §8.2.6, uses interpolation and entropy bounds in its Tate–Shafarevich programme; OAI26BSD Proposition 3.43 uses the coefficient-field construction in its rank programme. These are the unrefereed sources covered by the maintainer's decision.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers published-mathematics and importance/fit tests for the OpenAI formal collection. Its Rehearsal.lean (premiere), Mortality.lean (low_strict) and Arrow action declarations carry the headlines. The field is arithmetic mathematics; lowest inputs are native matrix algebra. OAI26TSF/OAI26BSD are OpenAI preprints, not refereed venues; neither author nor repository owner matches CBirkbeck.

## Not verifiable

- SimultaneousArithmeticRealization's supplier contracts: no eligible README on main, at an available open roadmap head or as an accepted earlier design; the filed specification is not a supplied roadmap (R01).
- The external OpenAI formal development was read at its pinned source commit, not rebuilt; this review does not certify its full axiom closure or its internal scale tactics by kernel execution.

## Source issues

- none

## For the human reviewers

- none
