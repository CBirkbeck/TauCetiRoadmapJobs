<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47350#issuecomment-8110413117 -->
Review (codex) of f617a27

Verdict: needs_changes

**Source independence:** 19 passages compared with 2 sources, OAI26lib and OAI26BSD; no copied prose found. Largest share OAI26lib, 52 of 52 plan-target locators. Its module/import organisation and OAI26BSD's contents were compared with the four layers: independent grouping with dependency-forced order. Serre1981 was additionally checked for the discriminant formula, not counted as a prose-comparison passage.

**Research link:** OpenAI (2026), OAI26lib ER/Desk/Result and Finale, uses the arrangement in its elliptic-curve programme; OAI26BSD Theorem 3.82 supplies the manuscript comparison. The README connects this interface through Part VIII to zeros, rank and Tate–Shafarevich finiteness. Serre (1981), Proposition 6, supplies the imported discriminant estimate.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection's formal statements here and their role in the new-results programme. The objects are algebra, number theory and nonstandard rank geometry; source declarations carry the central notions. Native matrix/group carriers and named earlier frameworks supply the library connection. No uncovered subject extension was found.

1. **F01** (P2) The approximation clause must require targets to agree at places with the same absolute value.

   The description of PlaceAPI in §3.8, line 297 of `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, would let an implementer prescribe incompatible targets at conjugate embeddings. The source explicitly excludes these targets: OAI26lib, RC/Place/API.lean, PlaceAPI.approx, lines 24–27, requires finite support and equality of the targets whenever the two absolute-value functions agree. RC/Place/Complete.lean, AdFrame.approx, lines 66–80, retains and uses this hypothesis. These are embedding-indexed places: RC/Place/Frame.lean, arch_abs_star, lines 46–47, identifies the absolute values at conjugate complex embeddings.

   For a concrete failure take K = ℚ(i), its two complex embeddings σ and σ̄, and the divisor a = Divisor.arch(300). RC/Place/Divisor.lean, arch_arch and deg_arch, lines 240 and 247–249, give a(σ) = a(σ̄) = deg(a) = 300. The required lower bound is 100(1 + log 2)² + log 2 = 287.3678846843692 < 300. Prescribe b(σ) = 0, b(σ̄) = N = 10^131 and zero elsewhere. This has finite support. The promised inequalities would give |x| ≤ exp(300) and |x − N| ≤ exp(300), hence N ≤ 2exp(300), whereas N/exp(300) = 5.148200222412302 > 2. The smallest repair is to replace the first item of the seven-field synopsis by: “for every divisor a of degree at least the adelic cost and every finitely supported family b_v ∈ K with b_v = b_w whenever the absolute-value functions at v and w agree, there is x ≠ 0 satisfying |x − b_v|_v ≤ exp(a(v)) at every v.” This excludes the displayed counterexample and matches the source; it changes neither the restored hypotheses of (c)–(e) nor their two-field variants.

**Summary.** The five earlier findings are repaired. One added sentence describing PlaceAPI omits the compatibility hypothesis on approximation targets and consequently describes a false approximation property. There is one P2 finding, no small corrections and no format notes; the remaining sampled statements, restored filed clauses and supplier interfaces passed this review.

## Earlier findings and correction

The previous report labels its findings F01–F05; its references to R01–R05 denote those same findings. All five are closed here. The new R01 above concerns the newly added synopsis, not the restoration of the filed PlaceAPI hypothesis.

| Earlier remark | Result | Repaired passage and independently checked evidence |
| --- | --- | --- |
| F01: Part I supplier sections | Repaired | The Part I contract, README line 555, now says “§4.12 (pocket scales … anchorages and stations …), §5.15 (scopes … renders …), §6.18 (albums of a station for a concert).” Board main's `packages/RestrictionToSynchronizedIntervals/design/README.md` has these at lines 467, 539 and 615, and the rendering contract §6.17 at line 595. Its accepted design and board-main merge order put it before this design's final supplier. Its needs do not point back here. |
| F02: internally infinite types passed the cardinality test | Repaired | Conventions, line 33: “an internally finite type is testable if and only if its internal cardinality is ≼_H 1”; “an internally infinite type … is never testable”. The routes in §§1.3(b), 1.3(e), 3.9(d) now establish finiteness. HyperfiniteLengthCategories §3.8(b) and HyperfiniteLengthCategoriesPartII §1.2(e) say precisely this. The new negative control has cardinality 0 ≤ 1 but fails finiteness. |
| F03: filed PlaceAPI clauses strengthened | Repaired | §3.8(c), (d), (e), lines 299–303, again say “Given PlaceAPI”, with Calibrates in (e); line 329 retains “T1 given PlaceAPI”. The former weaker-hypothesis forms remain separately as (g)–(i). RC/Archive/Field.lean, job_unram, field_rd, field_ram and staffed, has the restored instance arguments. R01 concerns only the new explanatory sentence. |
| F04: unsigned supplier section lists | Repaired | The needs line at line 70 now uses “HyperfiniteLengthCategories §§2.4, 2.5, 3.6 and 3.7”; line 468 uses “RestrictionToSynchronizedIntervals §§5.15 and 6.18”. All fourteen needs lines, the four layer dependency paragraphs and the corresponding plan prerequisites were reread. The repaired pattern is used throughout. |
| F05: general discriminant bound owned twice | Repaired | The route of §3.8(c′)–(e′), line 323, now cites “ExplicitNumberFields §0.7 with ground field ℚ”. Its README on main, line 730 onward, supplies the stronger relative root-discriminant bound. The plan has no target 3.8.f and no supplier addition. The conventions leave the letter unused; the numerical Checks compare the imported bound with (R). |
| C01: one-ray rank Check | Repaired | §4.12, line 440: “two identity rays k → k … rank 1 … sum … 2”; the two coordinate projections instead have joint rank 2. This distinguishes joint rank from the sum of individual ranks. |

## Verified sound

Reviewed the four layers, fourteen sampled sections, 52 plan targets, their routes and Checks, the conventions, the eight manuscript comparisons, the supplier contracts and the fifteen numbered sections of the filed text. The plan has no gaps or supplier additions. The pins match the plan: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. This is a design, with no `Suggested.lean`; the formal-statements paragraph is a package-stage plan.

The design extends Part I's stations and rendering interfaces without replacing that roadmap. Fixed-size constructions are accompanied by the general block action, arbitrary-ring payload statement and general matrix action. There is no computational algorithm, copied source passage, sorry-defined data, `set_option`, machine path or supplier edit in the design. No second copy of a roadmap on main was found.

### Source sample and status

All fourteen seeded sections were read against the named declarations at OAI26lib commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. In this table RC and ER have the README's meanings. Source line numbers identify the supplied extraction, not a Lean checkout or a printed page. The manifest contains all three cited works, with no new fetch required. No locator flagged unverified remains separately outstanding.

| Sample | Source statements opened | Comparison |
| --- | --- | --- |
| 1.1 Internal residues, grids and matrices | RC/HZMod.lean, HZMod, finite, card (19–43); RC/HGrid.lean (20–41); RC/Grid/Matrix.lean, HMatrix through hmvec_mul (24–156); RC/Grid/GL.lean, HGL and hm laws (25–60) | Nonzero modulus for finiteness, index data for contracted indices, coefficient structures and GL inclusion match. Modulus zero remains an infinite carrier. |
| 1.2 Fixed sizes | RC/Igneous/Numbers.lean, constants and gaps (28–193); RC/Igneous/Giant.lean, topS and spire_cloud (23–32) | Exponents, indices, strict growth hypotheses and topS = QS_1260000 match. The extended exponential-gap route explicitly requires y infinite. |
| 1.3 Rack, master grid and deck | RC/Igneous/Rack.lean (16–199), Job.lean (19–83), Deck.lean (21–152); RC/Frames/Size.lean (14–23), RC/Freeze/Tile.lean (47–119) | Counts, clamped stride, auxiliary point, depth, radius and information bounds match. The finite precursor to the internal job uses max(C,j^8). |
| 1.4 Packets, action and cells | RC/Igneous/Packet.lean (30–276); ER/Oscillator/Radio.lean (17–97); ER/XTR/AEP/Act.lean, copies, Block, place, act, hact (22–61) | Finite/infinite branches, floor copies, product direction, observation and reconstruction laws match. |
| 1.5 Information and testability | RC/Ramp/Size.lean, info and its laws, bounds and instances (27–234) | Product logarithm requires nonempty finite factors; function counts require finite domain. The logarithmic bounds and separate finiteness in the testability route agree. |
| 2.6 Block matrices and payloads | RC/Marker/Panels.lean, Payload, panels, mat and group laws (19–91) | General ring in the block formula; integral payloads in the source; the additional arbitrary-ring image statement follows by multiplying both inverse identities. |
| 2.7 Integer matrices, paints, moves and actors | RC/Marker/Packet.lean (19–181), Move.lean (19–143), Col.lean (18); RC/Archive/Actor.lean (17–118) | Additive-group coefficients, pullback order, source-indexed wreath coordinates, actor action and cardinal bounds match. |
| 3.8 Field and staff | RC/Archive/Field.lean (16–77); RC/Place/API.lean (19–52); RC/Place/Complete.lean (66–97) | Field and staff statements retain their source assumptions. The approximation synopsis alone drops an assumption: R01. The source itself retains it. |
| 3.9 Camp and lane layout | RC/Archive/Bands.lean (17–91), Frequency.lean (19–52), Pack.lean (19–131); RC/Leaf/Platform.lean (16–21) | Camp constants, high-slot parameters, singleton EPR, ceiling factor and lane counts match. |
| 3.10 Filings | RC/Archive/Foundation.lean, Filing, paramsAt, lanes, params and lanes_card (20–83); RC/Analytic/PNT.lean, Effective (29–30) | Nonempty even Spect, effective prime-count input, staff and bounded positive K0 are data. The fits do not assume Calibrates anew. |
| 3.11 Docks and archives | RC/Archive/Record.lean, Shell, Moor, Dock, station, ofStation, Archive, pocket and box (20–71) | Fieldwise station conversion and inherited compactness/box assertions match Part I's actual station interface. |
| 4.12 Fluency and scan | ER/Down/Fluency.lean, ray, legality, fluency (20–29); ER/Down/SoundScan.lean (20 onward) | Joint product-map rank; c,d precede all slot and family choices; the Flies condition includes every rebased span. |
| 4.13 Stage | ER/Down/Stage.lean, stage and finish_stage (17–40) | Threshold 10^12, lane cutoff and the equality of finished parameters match. |
| 4.14 History and arrangement | ER/Desk/History.lean (19–27), Result.lean, Arranges (20–23); Finale.lean, arranges (25–54) | History keeps all witnesses. Arranges is a defined proposition with order ∃k ∀filing ∀concert ∃dock. Finale proves it with flux, music, luxury, rolling and delivery inputs; this design does not claim that proof unconditionally. |

The manuscript comparison was checked at OAI26BSD Definition 3.63 and Definition 3.64, printed p. 87; Theorem 3.80, p. 102; Theorem 3.82, p. 107, including its references to Proposition 3.43 and the range of Theorem 3.26. In particular, the formal sound scan is not asserted to be a clause of manuscript Theorem 3.80, and one manuscript system is distinguished from a concert-dependent dock. Serre1981 §1.4, Proposition 6, printed p. 130, supplies the root-discriminant estimate used through ExplicitNumberFields §0.7; §1.3, Proposition 5, provides its discriminant background. The source header identifies *Publications mathématiques de l'IHÉS* 54 (1981), pp. 123–201. No extracted page index was substituted for a printed page.

### Adversarial computations

Rows use ordinary finite specialisations where the construction is transferred, and symbolic ratios for genuinely infinite scales. A finite toy calculation of the deck formula is not asserted to be an adequate elliptic environment. “Retain” means no change warranted by that computation, not a proof by finite testing. Algebraic inverse calculations and the cited scale inequalities were also read. Each of the 52 plan targets is represented below.

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, testability | ℕˢ, ℤ/0, [0], [1], [H] | Infinite examples: cardinality 0 ≤ H^0 = 1 but finite = false. Finite examples: 0 ≤ 1, 1 ≤ 1, H ≤ H^1 | Revised criterion excludes junk cardinalities | Retain F02 repair |
| 1.1.a residues/grids | n = 0,1,2,3 | n > 0: residue counts 1,2,3; grid counts 1,4,9 = n². At 0 both internal cardinalities are 0 but both carriers infinite | Nonzero condition necessary | Retain |
| 1.1.b matrices | Empty square matrix; [[1,2],[3,4]] | det(empty) = 1; 1·4 − 2·3 = −2. GL on empty index has one element | Empty-index and sign conventions agree | Retain |
| 1.2 constants | i = 0,3; columnBase, S | log(expU 0) = U; log(expJ 3) = J^4; log(columnBase) = U^6144; log S = J^4 | Distinguishes the two exponential families | Retain |
| 1.2.a exponential gap | x=0,y=1; x=1/2,y infinite | exp(0)=1, exp(1)=e finite: gap fails. exp(1/2)=1.6487<2: capped base is 2 and exp(y) infinite | Infinite-y assumption excludes failure | Retain |
| 1.2.b successive gaps | j=i+1; j=i | Log ratio U^(i+2)/U^(i+1)=U infinite; at equality ratio=1. J analogue has ratio J | Strict index condition necessary | Retain |
| 1.2.c horizon/cloud | Any standard i | log(expJ 10^6)=J^1000001; log Cloud_i=Slack_i. Slack_i/J^(N·1000001) is infinite for every standard N; log H≥L₀ with the same domination | Stated inequalities follow from C2–C3 | Retain |
| 1.2.d separated sizes | Fixed bases in the statement | log S/log(columnBase)=J^4/U^6144 infinite; m/W^N=Q_500^1000/U^(1024N) infinite; pencilWidth/Q_1000000^N infinite; log(expU 1024)=U^1025<L₀ | Different scales retain the required strict gaps | Retain |
| 1.3.a rack | All ordinary dimensions 1; zero levels | Row count 2, Bit count 8, Col count 9, Axis count 18; zero levels gives Row count 0 | Sum/product types and row bijection agree | Retain |
| 1.3.b fixed rack counts | Fixed infinite dimensions | Row/Q_451=2JQ_450/Q_451 tiny; Col/Q_501=(m+(2W+2)·breadth·Q_500·2)/Q_501 tiny; both numerators positive | Internal finiteness plus bounds gives testability | Retain |
| 1.3.c master | ℓ=11; depth J^8 | log master=J^8log11; divided by J^7 gives Jlog11 infinite, divided by J^9 gives log11/J tiny | Sits strictly between the two claimed exponential levels | Retain |
| 1.3.d deck | k=24, width=1, ℓ=11, levels=2 or 3 | At 2: stride=1, side(1)cut(1)=11^12·11^12=11^24. At 3: stride=0, side=d and cut=1 | Clamp prevents truncated subtraction error | Retain |
| 1.3.e radius/tiles | d=0,1,2; infinite m | radius(0)=12288, length(0)=1; radius(1)=16384; radius(2)=2621440≤2^22=4194304. For infinite m, 20m³+8m≤m^4 | Zero/log conventions and coarse bound agree | Retain |
| 1.4.a packet types | All components singleton, then one binary coordinate | Product counts 1, then 2; an added dummy bit doubles count, not the grid modulus | Product retains each independent component | Retain |
| 1.4.b block action | #S=2,#P=9,B=3; empty S,B>0; B=0 | copies=⌊9/8⌋=1; 8 occupied points and 1 fixed point. Empty S gives divisor 0 and copies 0; B=0 gives a singleton word and trivial coordinate action | Floor, junk division and complement action agree | Retain |
| 1.4.c ordinary cells | Additive model mod 5, ρ=2,w=4 | pack(2,4)=(2,2); observe=2+2=4. Shift by 1 changes observation to 0=4+1 mod 5 | Sign in pack and covariance agree | Retain |
| 1.4.d internal cells/radio | Standard lift of preceding model | Lifted register 2, observation 4, shifted observation 0 on both sides; standard singleton packet has information 0 | Transfer preserves the two cell laws | Retain |
| 1.5.a information | Counts 2,3; empty factor; empty domain | log6=log2+log3; log9=2log3. Empty product: log0=0 differs from 0+log3; empty-domain function count 1 has log1=0 | Nonempty-factor hypothesis prevents false logarithm law | Retain |
| 1.5.b information bounds | Bank with slips=2,flips=1; fixed hierarchy | Bank count=2^8=256, info=8log2=2·1·4log2. Letters' leading degree J^8 is below Q_451; registry has log bounded at Q_502; pod and cell logarithms lie below the stated larger Slack bounds | Coefficients and hierarchy agree | Retain |
| 1.5.c testability via info | A singleton; empty A; an infinite type | Singleton: info=0, count=1=exp0. Empty: info=0 but count=0≠exp0. Infinite: Nat.card=0 but finite=false | Both finiteness and nonemptiness are used | Retain |
| 2.6.a block inverse | [[2,1],[0,3]] over ℚ; zero ring | Product with [[1/2,−1/6],[0,1/3]] has diagonal (1,1), off-diagonal −1/3+1/3=0. Zero ring has 0=1 and its sole matrix is a unit | Sign, order and zero-ring case hold | Retain |
| 2.6.b payload | s=(−1,3),t=(1,5) | st=(−1,−2); matrix product has top-right −5+3=−2. Wrong reversed action gives 8. s²=(1,0) | Semidirect-product order distinguished | Retain |
| 2.6.c image over a ring | [[2,0],[0,1]] over ℤ and ℚ; empty I | Over ℤ det=2 is not a unit, hence not an image point. Over ℚ it is mat(2,0). Empty I gives only the identity on K | Image is taken inside GL, as required | Retain |
| 2.7.a stir | A=[2],B=[3], x=1 mod5; empty sum | stir(AB)(1)=6 mod5=1=stir(A)(3); empty contracted sum=0 | Composition and congruence agree | Retain |
| 2.7.b paint/tug | s=(1,1),t=(−1,0), row=(1,2) | tug(st)row=(−1,3)=tug(t)(tug(s)row); opposite order=(−1,1) | Contravariance is essential | Retain |
| 2.7.c moves/wreath | Tile swap; x=(01),y=(12) in S₃ | Square's source-indexed labels=(yx,xy); as permutations xy=(1,2,0), yx=(2,0,1) | Nonabelian test fixes label and factor order | Retain |
| 2.7.d actors | Swap tiles, identity paints; stroke values 2,5; cell register 7 at tile0 | Pulled stroke at tile0=5; left and right sides both end at tile1, register12. Unpulled stroke would give9 | Intertwining direction correct | Retain |
| 3.8.a field degree | Depth k=C, then J^8 | log degree≤log C+C²logℓ; internally (log C+CJ^8logℓ)/J^8=log C/J^8+C logℓ, bounded | Degree estimate has the needed standard coefficient | Retain |
| 3.8.b staff | Moderate kit cost Q_200^d, rd=Q_200^8 | Both are bounded by standard powers of Q_200; a ramified p outside ★𝔅 makes the staff predicate false | Staff includes all three requirements | Retain |
| 3.8.c PlaceAPI unramified clause | K=ℚ(i), p=2,3,5 | disc=−4; inertia orders 2,1,1. Divisibility true,false,false; trivial inertia false,true,true | (I) supplies the correct equivalence | Retain |
| 3.8.d PlaceAPI bounds | Degree bound at J^8; fixed bad set | rd≤log C+CJ^8logℓ+Σ_𝔅log p≤A·Q_200^8 for standard A; outside ★𝔅 the ramification indicator is 0 | Moderate bound and support follow | Retain |
| 3.8.e staffed under PlaceAPI | Calibrates exponent d₀ | Base≤Q_200^a gives cost≤(Q_200^a)^d₀=Q_200^(ad₀); d₀=0 gives cost≤1 | Standard exponent suffices | Retain |
| 3.8.g under (I) | ℚ(i), p=3 versus p=2 | At 3, nontrivial decomposition may have order2 but inertia has order1 and 3∤4; at 2 inertia order2 and 2 divides4 | Uses inertia, not decomposition | Retain |
| 3.8.h under (I),(R) | ℚ(√−7), with s={7} or ∅ | R=0.972955; RHS with {7}=2.639057. RHS with ∅=0.693147, false but excluded by ramification hypothesis | Support condition necessary | Retain |
| 3.8.i under (I),(R),Calibrates | Same power estimate without the other class fields | (2+log dg+rd)^d₀≤Q_200^(ad₀); the seven unused class fields contribute no factor | Added weaker-hypothesis form follows | Retain |
| 3.8.c′ discharged inertia | ℚ(i), p=5 | 5∤−4 and inertia={1}, so both sides of the imported equivalence are true | RSS-III §0.14 supplies (I) | Retain |
| 3.8.d′ discharged discriminant bound | ℚ; ℚ(i); ℚ(ζ₈) | 0≤0; 0.693147≤1.039721≤1.386294; 1.386294≤1.906155≤2.079442 | Serre's stronger bound implies (R) | Retain |
| 3.8.e′ staffed with Calibrates | Q_200-power base; any fixed exponent | cost exponent ad₀ remains standard; rd exponent8 and ramification support unchanged | No extra class premise is used | Retain |
| 3.8 added approximation synopsis | ℚ(i), arch divisor300, targets0 and10^131 | deg300>cost287.3678846843692, but N/exp300=5.148200222412302>2 | Simultaneous bounds impossible without compatibility | R01 |
| 3.9.a camp | Standard prime2; prime above roof | 2≤roof gives membership; num(p)>roof gives nonmembership. Menu count≤roof+1, moderate at Q_200000000 | Menu is bounded and contains each standard prime | Retain |
| 3.9.b stamp/high slot | a=1,l=1/2,t=1; invalid l=1 | b=exp(1/2)=1.6487≤2; log(b/a)=1/2. Invalid l uses default, not b=e. High slot has 1/t=Q_10000000^(1/2), 1/l=Q_3000000 | Domain branch and Good scale agree | Retain |
| 3.9.c lane definitions | #Active=2,#Facade=3,addrPow=8 | extra=ceil(8/6)=2; #Addr=2·3·2=12; EPR count1 leaves #Active=#Actor | Ceiling factor is in the correct place | Retain |
| 3.9.d lane bounds | Same counts; addrPow=12; real floor at5 | 8≤12≤14; 12≤12≤18; floor5=5 and 4<5≤5. Symbolically log Pack≤Slack_680000000+2Slack_649999996+Slack_649999989≤Slack_649999988 | Bounds include exact-divisibility boundary | Retain |
| 3.10.a filing | #Spect=0,1,2; K0=0,1 | 0 fails nonempty; 1 fails even; 2 passes both and log2 is moderate. K0=0 fails1≤K0; K0=1 passes | Excludes vacuous spectrum and zero scale constant | Retain |
| 3.10.b parameter fits | Staff exponent d at QS_200 | Q_200^d≤Q_200000000; hence each staff bound is moderate at u. Ram⊆★𝔅⊆menu | Widening the scale preserves the supplied fits | Retain |
| 3.10.c lane cutoff | Spect,Active,Pack bounds | log lanes≤2Slack_680000000+Slack_649999988≤Slack_640000000; product of three positive counts≥1 | Bound survives product and keeps finiteness | Retain |
| 3.11.a shell/mooring/dock | Listed station data | Shell has3 components; mooring has6 conditions/data, giving the station's9 components | No station condition lost in rebundling | Retain |
| 3.11.b station recovery | Arbitrary station's9 components | projection after reconstruction returns the same9 entries; params=q on both sides | Fieldwise inverse, no existence premise hidden | Retain |
| 3.11.c pocket/archive | v(G) equivalent to Slack_600000000; negative control with only log H=L₀ and v(G)=L₀ | In the actual hierarchy v(G)^N/L₀ is tiny for each standard N and log H≥L₀. In the negative control v(G)^2/log H=L₀ is infinite, so the pocket condition fails | The stronger C3 gap is genuinely used; the negative control is outside that hierarchy | Retain |
| 4.12.a joint rank | Two identities k→k; two projections k²→k; empty I | Joint ranks1,2,0; sums of individual ranks2,2,0 respectively | Joint rank is not replaced by a sum | Retain C01 repair |
| 4.12.b scan predicate | Empty I; hypothetical rank tuple(1,1,1;2) | Empty tuple:0+0+0≤0. Proposed nonempty tuple:3≤2 is false | Predicate rejects an unsound rank allocation; no existence is inferred from empty I | Retain |
| 4.13 stage | K0=1 or10^12; finished settings | Threshold false at1, true at10^12; finish gives (G,sharp,roomy)=(SlackS_600000000,EjS_54,false) on both sides | Extra threshold is required and equality exact | Retain |
| 4.14.a history | L_s=h; witness missing sound scan | h<h is false; deleting the scan changes a required conjunction from true to false when scan=false | Strict scope and scan are retained | Retain |
| 4.14.b Arranges statement | Filing K0=★k or★(k+1); two concerts | Equality guard true then false; dock variables d₁,d₂ are separately bound, with no equation d₁=d₂ | One k is uniform, docks need not be | Retain |

### Ownership, libraries and suppliers

The object search covered the pinned libraries, roadmaps on main, the supplied open heads and board designs. The three main-roadmap comparisons read were ExplicitNumberFields §0.7, ArithmeticDynamics §§5.36 and 5.36c, and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1. The last has a non-Galois bound with log lcm(1,…,n), not the sharper Galois bound reused here. No dropped cited id, conflicting second head or second copy was confirmed.

The following pinned declarations were opened to check representations and generality. Paths in this table are within the indicated library repository, at the pins above.

| Library file and line | Declaration/object | Consequence for this design |
| --- | --- | --- |
| Mathlib/Data/ZMod/Defs.lean:138,162 | ZMod; cardinality | ZMod 0 is ℤ; positive modulus uses a finite carrier. |
| Mathlib/Data/ZMod/Basic.lean:56 | value at zero modulus | Value is total; it does not make ZMod 0 finite. |
| Mathlib/SetTheory/Cardinal/Finite.lean:42,230,249 | Nat.card, card_prod, card_fun | Infinite cardinality has junk value0; function count uses a finite domain. |
| Mathlib/Data/Matrix/Mul.lean:77,733 | dotProduct, Matrix.mulVec | Contracted sums use finite indices. |
| Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:62 | Matrix.det | Empty determinant convention is1. |
| Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean:43 | Matrix.GeneralLinearGroup | Units of square matrices, with finite index data. |
| Mathlib/Data/Matrix/Block.lean:45,123,229,314 | fromBlocks, fromBlocks_inj, fromBlocks_multiply, fromBlocks_one | Supplies the block calculations and injectivity argument. |
| Mathlib/LinearAlgebra/Matrix/SchurComplement.lean:76,94 | fromBlocksZero₂₁Invertible, invOf_fromBlocks_zero₂₁_eq | Commutative-ring inverse is imported; the README separately proves the arbitrary-ring formula. |
| Mathlib/GroupTheory/SemidirectProduct.lean:50 | SemidirectProduct | Delta is the normal additive factor, despite writing bend first. |
| Mathlib/GroupTheory/Perm/ViaEmbedding.lean:35,45 | viaEmbedding_apply, viaEmbeddingHom | Supplies extension by the identity off the placed blocks. |
| Mathlib/Logic/Equiv/Prod.lean:321 | Equiv.prodShear | Supplies shears; the design specialises their action. |
| Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:61,77,135,290 | exp_log, log_exp, log_mul, log_pow | Positivity/nonzero requirements explain the information hypotheses. |
| Mathlib/Data/Nat/Log.lean:336 | Nat.clog | Zero and one arguments have the total-function convention used by radius. |
| Mathlib/Algebra/Order/Floor/Defs.lean:125,129 | Nat.floor, Nat.ceil | Floor/ceiling use nonnegative real arguments in the layout. |
| Mathlib/Algebra/Group/Action/Hom.lean:47 | MulAction.compHom | Pullback along the declared action homomorphism. |
| Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean:40 | NumberField.discr | Integral discriminant with its sign; R uses its absolute value. |
| Mathlib/NumberTheory/NumberField/Discriminant/Different.lean:191 | not_dvd_discr_iff_isUnramifiedIn | Requires a prime and the integral-closure setup; used for the ring of integers. |
| Mathlib/FieldTheory/Galois/Basic.lean:54 | IsGalois | Normality and separability are retained. |
| Mathlib/FieldTheory/IsAlgClosed/Basic.lean:365 | IsAlgClosed.lift | Supplies a field embedding into the algebraically closed target. |
| Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61 | NumberField.Embeddings.card | Counts embeddings, not conjugacy classes of archimedean places. |
| Mathlib/NumberTheory/Padics/Complex.lean:141 | PadicComplex | The target of the finite-place embeddings. |
| Mathlib/NumberTheory/LSeries/RiemannZeta.lean:186 | RiemannHypothesis | Merely named in the effective-prime-count discussion; not used as a proved input. |
| TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean:90,98,104,122,464,469 | PermutationWreathProduct, mul_left, inv_left, WreathProduct, imprimitiveToPerm and its application | Native coordinates use destination indices; reindexing by π⁻¹ yields the source-indexed product of §2.7. |
| TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Block/Basic.lean:242,315,321 | blockUpperGL, coe_blockUpperGL | Existing construction assumes CommRing; it does not already supply §2.6(c)'s arbitrary-ring semidirect-product image theorem. |

The generic semidirect product, wreath product, imprimitive action, embedding-extension homomorphism, commutative block inverse and scale hierarchy remain imports. Their specialised actions and the arbitrary-ring image theorem are the new work. The design's source names are explicitly source locators, not claims that declarations already exist in a nonexistent design-stage Lean file.

Supplier sections were resolved at the following heads or board-main designs. For open roadmaps the file is `TauCetiRoadmap/<name>/README.md`; for board designs it is `packages/<name>/design/README.md`. Section identifiers below are the actual headings, not remembered short numbers.

| Supplier and head | Sections opened | What they supply |
| --- | --- | --- |
| HyperfiniteLengthCategories, board design | 2.4,2.5,3.6,3.7,3.8,4.9,4.11 | Internal carriers and quotation, finite cardinality, arithmetic, testability and legality; internal finiteness is an independent condition. |
| HyperfiniteLengthCategoriesPartII, board design | 1.1,1.2,2.6,2.7,4.12,5.14 | Growth, scales, small types, light sets, fixed sequences and internal permutations. |
| HyperfiniteLengthCategoriesPartIII, board design | 3.12,4.15 | Rank of legal maps and the common-domain product map. |
| HyperfiniteLengthCategoriesPartVI, board design | 4.13(e) | Packets, lanes and relay, distinct from the specialised Packet product. |
| RestrictionSpacesOfStations, PR 9131, cbeab32 | 1.4–1.7, lines135,159,181,212 | Kits/Calibrates, station fields, slots and parameter fits. |
| RestrictionSpacesOfStationsPartII, PR 9230, c369113 | 1.1,1.2,1.4,1.6,2.7,3.13,3.16,4.18, lines52,83,138,194,230,424,501,559 | Live slots, local families, plates/printings, pages, factories and Gauges. |
| RestrictionSpacesOfStationsPartIII, PR 9112, cd41dea | 0.14,2.7,2.12,2.13, lines71,332,465,506 | Inertia criterion, grid actions, rooted spans and rolling families. Rebased sheets are not plain, as Part I's rendering interface requires; their scale G is unchanged. |
| EllipticCurveEnvironments, PR 9292, 597216f | 1.1,4.12,4.13, lines44,354,384 | Grid cardinalities for positive n; auxiliary prime≥11; adequate fields, jobs, degree divisibility, unramifiedness and i²=−1. |
| RestrictionToSynchronizedIntervals, accepted board-main design | 4.12,5.15,6.17,6.18, lines467,539,595,615 | Stations and pockets, scopes/renders, rendering contract, albums. The parent no longer has the missing-section defect. |
| InterpolationAtRetainedPlacesPartII, PR 9347, a2333eb | 1.1, line71 | Soundstage, exact camp constants and finish. |
| ExtractionOfGaussianFlags, PR 9330, 33b19a5 | 2.9,3.14, lines298 and following | Concert, book and the separately identified stackable-test assertion. |
| RankAndOrderOfVanishing, PR 7620, 12317da | 4.1, line590 | P(σ), used at σ=1/2 as filing data, not discharged here. |
| ExplicitNumberFields, main | 0.7, line730 | Relative Galois discriminant bound; its ℚ-specialisation implies (R). |
| ArithmeticDynamics, main | 5.36,5.36c, lines7229,7288 | Wreath coordinate convention and its reindexing equivalence. |

The delivery explanation also resolves: InterpolationAtRetainedPlacesPartIII §3.11(f), line392, defines Delivered, and InterpolationAtRetainedPlacesPartV, PR 9376, §5.27, line853, proves it with explicitly listed hypotheses. These are descriptions of the later arrangement proof, not upward prerequisites of a definition in this design. The source proof ER/Desk/Finale.lean, arranges, confirms this separation of statement and proof.

Overlap check: read RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIV. Shared station objects are owned by RestrictionSpacesOfStationsPartII (sheets, printings, pages, Gauges) and PartIII (inertia, grid actions, rooted spans, rolling); soundstages and finish by InterpolationAtRetainedPlacesPartII; Delivered and its playhouse objects by PartIII; zone quotients and strip/cold-printing interfaces by PartIV. This design owns the specialised cells/actions, filing, scan and history. Similarly named racks, panels and concerts in the interpolation roadmap have different carriers. The other two closest-roadmap lists were empty; no competing owner was found.

### Mechanical dependency results

The requested dependency command returned:

```text
candidate: RestrictionToSynchronizedIntervalsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartII (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 936 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The local order predates Part I's insertion; board main lists the accepted Part I before InterpolationAtRetainedPlacesPartII. This is not an absent supplier or an upward dependency.

The section command emitted 74 instances of the same diagnostic. Representative exact output and the final count were:

```text
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §3.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §3.7: no roadmap has that name
sections: 74 finding(s) against 81bee10436f0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

For completeness, the repeated messages have this distribution; every message ends “no roadmap has that name”. Their referenced sections were opened in the board designs listed above.

| Roadmap in diagnostic | Count | Distinct cited sections |
| --- | --- | --- |
| HyperfiniteLengthCategories | 33 | 2.4,2.5,3.6,3.7,3.8,4.9,4.11 |
| HyperfiniteLengthCategoriesPartII | 35 | 1.1,1.2,2.6,2.7,4.12,5.14 |
| HyperfiniteLengthCategoriesPartIII | 2 | 3.12,4.15 |
| HyperfiniteLengthCategoriesPartVI | 1 | 4.13 |
| RestrictionToSynchronizedIntervals | 3 | 4.12,5.15,6.18 |

There was no actual CYCLE, HELD, NO-NEEDS or UNSECTIONED diagnostic. The output also reports resolution at the seven open heads EllipticCurveEnvironments 597216f, RestrictionSpacesOfStations cbeab32, RestrictionSpacesOfStationsPartIII cd41dea, RankAndOrderOfVanishing 12317da, RestrictionSpacesOfStationsPartII c369113, InterpolationAtRetainedPlacesPartII a2333eb and ExtractionOfGaussianFlags 33b19a5.

### Headline statements and downstream use

The opening and formal-statements plan name the payload embedding/image over every ring (§2.6), block action and matrix functoriality (§§1.4,2.7), the station-field bounds and staff (§3.8), testability of filing lanes (§3.10), the stage/finish comparison (§4.13), and the history and arrangement proposition (§4.14). The first group is statable with native finite matrices, groups and function types. The internal objects in the second group require the cited unpinned frameworks. The plan preserves their names for the package module docstring instead of proposing free predicates or sorry-defined carriers. The arrangement is a statement to be proved in Part VIII, not an unconditional theorem claimed proved in this Part.

There is no design-stage Lean file to run a one-tactic probe on: zero sorried declarations, zero omitted Lean declarations claimed checked. At package stage the native block action's homomorphism laws and matrix functoriality need the ordinary padding check; neither a placeholder for Arranges nor a replacement for its quantifier order is authorised by this design. No finding is based on the absence of a package-stage file.

Downstream use: staff for an environment, 6 clauses: adequate job and Galois field → EllipticCurveEnvironments §4.13 and §3.8(a); degree bound → §3.8(a); ramification support → §3.8(c′), RSS-III §0.14; root-discriminant moderation → §3.8(d′), ExplicitNumberFields §0.7; kit with moderate cost → Calibrates in RSS §1.4 and §3.8(e′); assembled staff → §3.8(b). Calibrates remains an explicit hypothesis.

Downstream use: stage of a filing and equality of finish, 7 clauses: field/complexity → §3.8(a); kit and K0 → §3.10(a), with 10^12≤K0 explicitly added in §4.13; fixed n and bar → §3.9(a); lane bound → §3.10(c); prime menu/q/lightness → §3.9(a); fits → §3.10(b); target soundstage and finished parameters → InterpolationAtRetainedPlacesPartII §1.1 and §4.13. The scale tuple agrees component by component.

Downstream use: arrangement proposition, 9 clauses: one real k≥10^12 → §4.14(b); all filings with K0=★k → §3.10 and §4.14(b); every concert → ExtractionOfGaussianFlags §2.9(b); dock on those exact parameters → §3.11(a); its station → §3.11(a)–(b); album → Part I §6.18; rooted rolling/span/render witnesses → §4.14(a), RSS-III §§2.12–2.13 and Part I §5.15; Gauges and sound scan → RSS-II §4.18 and §4.12; logarithmic lane moderation/testability → the final conjuncts of §4.14(a). Every clause has a provider. The proposition does not claim existence of its witnesses before Part VIII's hypotheses are supplied.

### Filed-text fidelity

The comparison is with board issue 42328. All statuses, constants and quantifier orders were compared, as well as the statements. The approved correction to the filed testability convention remains a correction, not a new departure.

| Filed section, board issue 42328 | Design location | Result |
| --- | --- | --- |
| §1 | 1.1 | Reworded; residues, grids, matrices, zero-modulus convention and statuses retained. |
| §2 | 1.2 | Reworded; constants and gap inequalities retained. |
| §3 | 1.3 | Reworded; rack, job, clamped deck, tiles and testability retained. |
| §4 | 1.4 | Reworded; packet types, action, cells and transfer laws retained. |
| §5 | 1.5 | Reworded; information formulas and every cutoff retained. |
| §6 | 2.6(a)–(b) | Reworded; native block and semidirect-product facts cited; arbitrary-ring image theorem added as (c). |
| §7 | 2.7 | Reworded; stir, contravariant tug, moves and actors retained; wreath product cited from its owner. |
| §8 | 3.8 | Same filed PlaceAPI hypotheses restored in (c)–(e), including Calibrates in (e); original status retained. The class is identified at its source rather than attributed to RSS-III's excluded scope. |
| §9 | 3.9 | Reworded; camp, high slot, layout and all bounds retained. |
| §10 | 3.10 | Reworded; effective-prime-count hypothesis, even nonempty Spect, staff and bounded K0 remain data. |
| §11 | 3.11 | Reworded; Part I citations follow its actual §§4.12 and 6.18 numbering where relevant; station reconstruction and pocket consequences retained. |
| §12 | 4.12 | Reworded; joint rank, universal span condition and quantifier order retained. |
| §13 | 4.13 | Reworded; threshold and exact finish equality retained. |
| §14 | 4.14 | Reworded; history fields and ∃k ∀z ∀p ∃d retained; statement retains definition status and proof remains in Part VIII. |
| §15, items1–8 | Relation to the manuscript | Reworded; all eight comparisons retained, with printed locators. |

The unnumbered testability convention is `corrected: F02`: it formerly covered every type and now requires internal finiteness. Supplier short numbers follow their actual family headings rather than being repointed to different mathematics. The filed §8 pointer to PlaceAPI in RSS-III is resolved as the source class, while the existing owner of the full class is identified separately; this does not replace the filed class by its two fields. End goals in the opening retain the named zeros, rank and Tate–Shafarevich finiteness goals through Part VIII.

Filed text: 15 sections compared; departures: none.

## Beyond the filed text

The additions are the arbitrary-ring payload image theorem 2.6(c); the weaker-hypothesis forms 3.8(g)–(i) and discharged forms (c′)–(e′); the PlaceAPI synopsis; explicit torsion-point and convention witnesses; numerical Checks and supplier specialisations. The new synopsis is the subject of R01. The discarded duplicate 3.8(f) is not reinstated. No source or supplier theorem is silently strengthened to discharge Calibrates.

### Wording, arrangement and scope

Compared the fourteen sampled section passages and five further passages: the exponential-gap explanation, the deck clamp, the block inverse route, the source-indexed wreath explanation and the manuscript's one-system versus concert-dependent comparison. Shared formulas and required names are mathematical notation; no source prose or clause-by-clause paraphrase requiring a copying finding was found. The formal source has a module/import structure rather than a book table of contents. The design combines modules from RC/Igneous, RC/Marker, RC/Archive, ER/Oscillator, ER/XTR, ER/Down and ER/Desk. Its layers are forced by types/counts → actions → filing parameters → scan/stage/history, as the needs lines state. It is not a renamed consecutive run of manuscript sections.

Source independence: 19 passages compared with 2 sources, OAI26lib and OAI26BSD; no copied prose found. Largest share OAI26lib, 52 of 52 plan-target locators. Its module/import organisation and OAI26BSD's contents were compared with the four layers: independent grouping with dependency-forced order. Serre1981 was additionally checked for the discriminant formula, not counted as a prose-comparison passage.

Research link: OpenAI (2026), OAI26lib ER/Desk/Result and Finale, uses the arrangement in its elliptic-curve programme; OAI26BSD Theorem 3.82 supplies the manuscript comparison. The README connects this interface through Part VIII to zeros, rank and Tate–Shafarevich finiteness. Serre (1981), Proposition 6, supplies the imported discriminant estimate.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection's formal statements here and their role in the new-results programme. The objects are algebra, number theory and nonstandard rank geometry; source declarations carry the central notions. Native matrix/group carriers and named earlier frameworks supply the library connection. No uncovered subject extension was found.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; design stage has no `Suggested.lean`). No build, `#check` or executable one-tactic probe was run. Reading the pinned types is not a claimed passing build.
- The external OpenAI formal development was read at its recorded source revision, not compiled. Closed source terms establish the claimed source status for this review; this report does not certify its complete build or every dependency's soundness.
- Automatic checks set aside as false positives: all 74 section-check lines ending “no roadmap has that name”, distributed above. They concern five available board designs outside the content check's main/open-PR lookup. Every cited heading and its needed content was opened; none was dismissed solely on the repair report's assurance. The citation resolver's five leads are the same board-supplier lookup limitation.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f617a27acc1f1e5d2937db817bd74705e72a75a8", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
