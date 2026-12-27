# Report: DESIGN-LocalDifferentsThroughEmbeddingsPartII

The design is in `packages/LocalDifferentsThroughEmbeddingsPartII/design/README.md` and
`packages/LocalDifferentsThroughEmbeddingsPartII/design/plan.json`. The manifest is
`packages/LocalDifferentsThroughEmbeddingsPartII/sources.toml`. No text is missing, so no
`needs-references.toml` was written.

## What the design covers

The roadmap is Part II of LocalDifferentsThroughEmbeddings. It has one layer, "the laws of local
differents", in three sections.
- **1.1** defines the class of laws of local differents (13 laws, as filed) and states the filed
  consequences of §1(c) as consequences of the class (T1 from the class).
- **1.2** holds the filed §2: the notation stab, Orbit, emb, idx, rad, cost, rel; clauses (a)–(l)
  as filed; two primed clauses carved out of the filed text, (b′) for the classical comparison
  of §2(b) and (e′) for the consequence of §2(e); and the collection's own route as a T2 Remark.
- **1.3** states the filed §1(b): the class holds. It carries the classical routes of laws 1–13,
  and the consequences of 1.1(c) then hold without hypothesis.
- **Relation to the manuscript** is the closing section after the layer, the filed §3.
- **The addition (A2)** is written as a new section RamificationOfCompleteDiscretelyValuedFields
  §4a.4, "Normalised differents of finite separable extensions", at the end of that roadmap's
  Layer 4a. Its full text, routes and Checks are under Exact supplier contracts. plan.json carries
  it as one gap entry, `normalised-differents-perfect-residue`.

The headlines are those of the filed text for this part:
- the class with its closed term (1.1(a), 1.3);
- the sharp extension bound (1.2(e));
- the sum formula for the discriminant (1.2(g));
- the contact formula 1.2(b) with the classical comparison 1.2(b′).

## What I read

- The whole filed text, `packages/LocalDifferentsThroughEmbeddingsPartII/filed.md`. The worker
  refreshed it before this job. It now names three parts. It also says that Part I §4(a) defines
  localDiffAt(v) = d(K_v)·log p classically, and it adds "classical comparison, argued here"
  paragraphs to §2(b), (c) and (e).
- The triage (`target.md`) and its report. The triage's G1 recommendation for ids (1.1, 1.2, 1.3,
  2(b′)) is adopted, because seven consumers' triages already cite those ids (below).
- Part I:
  - its triage brief, `packages/LocalDifferentsThroughEmbeddings/target.md`, which fixes ids k.n
    with n = filed §n (C1);
  - its board issue #42586 as it stands (read only, as data). Its current §4(a) defines
    localDiffAt classically. Its §4(b) now states that inertia e maps onto the inertia group of ℚ_p.
    Neither Remark (§4, §8) still points to Part II.
  - Part I has no design and is not in the merge order (below).
- Roadmaps on main in this area:
  - RamificationOfCompleteDiscretelyValuedFields: Conventions, §3a.1, Layer 4a with §4a.3;
  - PadicPeriodRings §§0.5, 1.1;
  - SmallRamificationAndAbelianVarietyBaseCases §1.1;
  - the head of the open design of RestrictionToSynchronizedIntervalsPartV, read for the family's
    README style.
- Open pull requests, read with `roadmaps show`:
  - PressureLawsAndTaggedPackets (#7656): Conventions;
  - PressureLawsAndTaggedPacketsPartIII (#8415): Conventions, §3.6;
  - RestrictionSpacesOfStationsPartIII (#9112): §0.14.
- The formal library, from the sources cache, at commit 25d68c0:
  - SF/Pad/{API, Defs, Orbit, Radius, North, Expansion, Contact, Fiber, Relative, Extension, Join,
    Discr, Global}.lean and RC/Place/Wild.lean (declarations listed in the README locators);
  - the class Pads (OAI26lib API.lean, lines 40–72 of the extraction) has exactly the thirteen
    filed fields in the filed order;
  - the closed term pads is at Global.lean (extraction lines 126–142), with fields Ram.exists_uniform
    … Ram.rdLog_map.
- The manuscript, from the sources cache: Definition 2.3 (OAI26TSF line 853, p. 18), Definition 2.7
  (line 971, p. 20), and the paragraph after it (lines 981–1014, pp. 20–21; the page 21 running head
  is at line 1004). Its bibliography item [38] is Serre, *Local Fields* (line 30236).
- Pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c): every backticked name of the README was checked
  by a scratch index of declarations, with namespaces, at the pins. All are found.
  `NumberField.ringOfIntegers` was corrected to `NumberField.RingOfIntegers`. Normalized.lean,
  LowerIndex.lean, Permutation.lean, Tower.lean, Basic.lean (Different) and Maximal.lean were read
  at the statements cited.

## Decisions

- **Ids.** They follow the triage's G1, which consumers already use:
  - AbelianTorsorPoints Parts III–VI, AmbientAbelianVarieties Parts III and V,
    SmallSectionsOnAmbientAbelianVarieties Part III and EllipticCurveTorsorPoints Part V cite 1.1,
    1.2(x), 1.3 and "2(b′)(i)";
  - the triage named the classical local different 2(b′), here 1.2(b′);
  - the Conventions table maps every short reference to its id.
- **No cycle.**
  - 1.2 needs nothing of 1.1 or 1.3. The filed §2 Needs line names "§1 of this part" for two
    things: the route of law 4 (inertia e onto the inertia group of ℚ_p), now cited from
    LocalDifferentsThroughEmbeddings §2.4(b), which states it; and the consequence of (e), which
    uses localDiff(ℚ, e) = 0 (from (b), the orbit of ℚ being a point) and the Galois value (from
    (g), the images of a Galois field coinciding).
  - 1.1(c) is stated under the class, as in the Lean (`variable [Pads]`).
  - 1.3 needs 1.1 and 1.2. The section check reports no cycle.
- **Filed §3** is a closing section, not a layer: it states no mathematics. The triage suggested
  "2.1"; no consumer cites it.
- **Part I citations.** Part I is a board triage only: no design, no content pull request. It is
  cited unsigned on the Needs lines and in Dependencies (`LocalDifferentsThroughEmbeddings 2.4`)
  and signed elsewhere. A first section check gave 16 UNRESOLVED lines. The cause: the Conventions
  bullet on citations contained the italic label "*Needs:*", which the checker read as a Needs
  span, so the signed `LocalDifferentsThroughEmbeddings §3.6` in it made the name unknown. With
  the label reworded, the check gives 0 findings.
- **(A1)** is cited through LocalDifferentsThroughEmbeddings §3.6, whose filed Needs asks
  GlobalFields §0.4 for it (with a fallback into Part I 3.6). This roadmap does not name GlobalFields
  as a supplier, so the edge follows Part I's decision.
- **The (e′) consequence** is Part I's statement 7 (3.8(b)), proved there by its own route (Part
  I triage G1, by the different bound). 1.2(e′) records the filed second route and states nothing
  that Part I owns. plan.json lists it as a target with that description.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Law 1 (uniformiser) | K = ℚ, p = 3; K = ℚ(i), p = 2 | x = 3 with 1/3, values of ℚ in 3^ℤ; x = 1 + i with 2^(−1/2), values in 2^(ℤ/2); x = 2 (1/2) is not a witness | holds | none |
| Law 2 (residue) | inertia element on ℚ_2(i); Frobenius on ζ_3 at 2 | \|−2i\| = 1/2 < 1; \|ζ_3² − ζ_3\| = 1 for a non-inertia element | holds; the hypothesis is needed | none |
| Law 4 (no inclusion) | K = ℚ(i), L = ℚ(√−5), p = 2 | √5 ∈ ℚ_2(√−3) unramified; d = 1 and 1 | holds with equality | added Check |
| Law 5 | ℚ(√−3) at 2; ℚ(i) at 2 | 0 with trivial orbit; log 2 with orbit of size 2 | holds | Check |
| Law 6 | ℚ(i), ℚ(√2) at 2 | 2 ≤ 1 + 3/2 (in log 2) | holds | Check |
| Law 7 | ℚ(√2) ⊆ ℚ(ζ_8), d = 2; K = L, d = 1 | 2 ≤ 3.5; d(L) ≤ d(K) + log p | holds | filed Check kept |
| Law 8 | g = id; any g | images e(g(K)) = (e∘g)(K) coincide | holds | none |
| Law 9 | ℚ(ζ_8) at 2; the cubic field of disc −23 at 23 | 2 log 2 = log 256/4; 0 and (log 23)/2 against (log 23)/3 ≈ 1.0452 | holds for Galois; fails without the hypothesis | negative-control Check |
| Law 10 | ℚ(i) at 2 and 5; cubic at 23 | 2 \| 4, nonzero; 5 ∤ 4, zero; 23 \| 23, nonzero | holds | Check |
| Law 11 | ℚ(i)·ℚ(√2); ℚ(i)·ℚ(√5) | 2 < 2.5 (log 2); (log 400)/4 = (log 4)/2 + (log 5)/2 | holds, with equality in the coprime case | Check |
| Law 12 | K = ℚ, L = ℚ(i), S = {2}, c = log 2; K = L, S = ∅ | log 2 ≤ 0 + log 2; R_L ≤ R_K | holds with equality | Check |
| Law 13 | ℚ(∛2) and an image | disc −108 for both; R = (log 108)/3 | holds | none |
| 1.1(c) bound log p + log[K:ℚ] | ℚ(ζ_8) at 2; ℚ(i) at 2 | 2 ≤ 3; 1 ≤ 2 (log 2); the variant ≤ log p fails at ℚ(ζ_8) | holds | Check |
| Notation idx, rad | ℚ (idx 1, rad 1/p); ℚ(i) at 5 (idx 1); ℚ(i) at 2 (idx 2, rad 2^(−1/2)) | [K:ℚ] = 2 would give 5^(−1/2), not a value of \|e(·)\| on ℚ(i) | holds; the degree reading fails | non-example Check |
| 1.2(a) cluster iff | ℚ(i) at 2 | both ring maps differ by \|2i\| = 1/2 < 1 on ℤ[i]: one class of size 2 = idx | holds | none |
| 1.2(b) contact formula | ℚ(i) at 2; ℚ(√3) at 3; ℚ(ζ_8) at 2 | log 2; (log 3)/2 = (log 3)/idx; costs 1/2, 1, 1/2 (log 2), sum 2 = 8/4 | holds; tame case attains both lower bounds | Checks |
| 1.2(b′)(i) | ℚ(i) at 2 against `TauCeti.localRootDiscrExp` | δ = 2, e = 2, d = 1 | agrees | Check |
| 1.2(b′)(ii) | ℚ(i) at 2; ℚ(√2) at 2 | (2·1/2)·(2/2)·log 2 = log 2 = v_2(4) log 2/2; (2/2)·(3/2) = 3/2 = v_2(8)/2 | agrees with diffLog | none |
| 1.2(c) fibres | ℚ(√2) ⊆ ℚ(ζ_8) at 2; ℚ ⊆ ℚ(i) | r = 2, 2·2 = 4, (2^(−1/4))² = 2^(−1/2); r = 2 ≤ n = 2 | holds | Check |
| 1.2(c) comparison | ℚ(i), ℚ(√−5) at 2 (stab equal) | U = ℚ_2(ζ_3), K_eU = L_eU, r = 1 | holds | none |
| 1.2(d) | ℚ(√2) ⊆ ℚ(ζ_8) at 2 | over a: 1/2 + 1 = 3/2 = cost_K(a); over 1: 1/2; total 2 | holds | Check |
| 1.2(e) | ℚ ⊆ ℚ(i) at 2; ℚ(√2) ⊆ ℚ(ζ_8); r = 1 | 1 ≤ 2; 2 ≤ 3.5; \|F′\| = 1/2 ≥ 1/4 and 2^(−1/2) ≥ 1/4; r = 1: F = X − e(x), F′ = 1 ≥ 1/p | holds | Checks |
| 1.2(e′) | ℚ(ζ_8), ℚ(i) at 2; ℚ(√−3) at 3 | 2 ≤ 1 + 2; 1 ≤ 2 (log 2); (log 3)/2 ≤ log 3 | holds | none |
| 1.2(f) | i : ℚ(i) → ℚ(ζ_8) at 2; ℚ(i) ⊔ ℚ(√2) | mean of four values log 2 = diffLog(ℚ(i), 2); 2 ≤ 1 + 3/2 | holds | none |
| 1.2(g) | ℚ(i) at 2 and 5; ℚ(ζ_8) at 2; cubic at 23 | 2 log 2 = 2·log 2; 0 = 0; 8 log 2 = 4·2 log 2; log 23 = 0 + 2·(log 23)/2 | holds, also for non-Galois K | Check |
| 1.2(h) | ℚ(ζ_8) at 2; ℚ(i) at 2 | g = σ_5; ℚ(√2), ℚ(√−2): 2 ≤ 3; only K′ = L: trivial | holds | Check |
| 1.2(i) | K = ℚ; K = ℂ | stab = inertia, ur e = fixed field of inertia; stab = 1, Orbit = inertia, ℂ·ur e = ℂ | holds | none |
| 1.2(j) | x = 2 in ℚ(i) at 2 | \|2\| = 1/2 < rad; rep_a 2 = 2 for both cosets | the hypothesis is needed | non-example Check |
| 1.2(k) | K = ℚ, x = p | idx = 1, P is the constant y, \|e(y)\| ≤ 1 | holds | none |
| (A2)(i) | ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ_8) | δ: 8 = 2 + 2·3; d: 2 = 3/2 + 1/2 | holds | Check |
| (A2)(ii) | ℚ_2(i)·ℚ_2(ζ_3) | d = 1 = d(ℚ_2(i)) | holds | used in the (v) Check |
| (A2)(iii) | ℚ_2(√2) ⊆ ℚ_2(ζ_8), r = 2; char p with p \| r | 1/4 ≤ 1/2 ≤ 5/4; v_K(r) = ∞, bound vacuous | holds | Check |
| (A2)(iv) | subfields of ℚ_2(ζ_8) | 6/4 = 3/2 for U = {1, 7}; 4/4 = 1 for U = {1, 5}; 2 ≤ 3/2 + 1 | holds | Check |
| (A2)(v) | ℚ_2(ζ_8); ℚ_2(i, ζ_3) | j = 3, g = 5, 2 ≤ 3; a Frobenius φ ∉ G_0 gives F′ = ℚ_2(ζ_3) with d = 0, and 1 ≤ 0 fails | holds for the g of the statement; the variant "every g ∈ G moving F" fails | non-example Check |
| (A2)(vi) | N = ℚ_2(ζ_8), U = 1 ≤ U′ = {1, 7}, σ = 5 | v_N(−2√2) = 6 = 4 + 2 | holds; U, U′ normal here, and the route uses no normality | Check |

Context: no Lean statement is written at the design stage. The Conventions fix every standing
object (number fields in Amb, pads, |p| = 1/p, log 0 = 0), and each clause of 1.2 states its
hypothesis (stab(L, e) ≤ stab(K, e) for (c)–(e), the radius for (j)–(l), the subfield generality
of (i)). Generality: the class is stated for subfields of ℂ and pads, as filed; the general local
statements are (A2), over a complete discretely valued base with perfect residue field, as filed.

## Ownership against open work

Checked by object with `roadmaps grep` over main and the open roadmap pull requests. Patterns:
`localDiff|Pads|inertia orbit|LocalDifferentsThroughEmbeddings`; root-discriminant subadditivity
under composita; normalised differents, `localRootDiscrExp`, composita of differents, last breaks;
`### 4a\.4`. Results:
- No roadmap owns the class, the inertia orbit of a p-adic embedding of a number field in ℂ, or
  the per-embedding sum formula. ArithmeticDynamics' inertia-orbit comparison is for function
  fields; AnabelianGeometryAndNonabelianChabauty's inertia orbits are on branches.
- RestrictionSpacesOfStationsPartIII §0.14(b) owns diffLog ≥ 0, its vanishing and
  R_K = Σ_(p∈s) diffLog(K, p), which LocalDifferentsThroughEmbeddings §3.8(c) cites. This roadmap
  cites Part I there, as filed.
- SmallRamificationAndAbelianVarietyBaseCases §1.1 states, for Galois K, the local-to-global
  formula rd(K) = Π_p p^(δ(K_𝔭)). It is named in 1.3's route of law 9 as the same identity; law 9
  is a field of the class in the collection's terms.
- Law 11 (rd(KL) ≤ rd(K)·rd(L)) is stated nowhere else. RiemannHypothesisForDirichletLFunctions/
  ThetaChainsOnDefiniteUnitaryGroups uses it without a statement. Tau Ceti has only the coprime
  Galois case with equality, `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`.
- The (A2) clauses (iv)–(vi): no roadmap or library states subadditivity of normalised differents,
  the last-break comparison or the nested displacement identity. No open pull request adds
  §4a.4 to RamificationOfCompleteDiscretelyValuedFields; #6810 changes that roadmap but adds no
  such section.
- No declaration of a future `Suggested.lean` is named in the README.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

One, written as an addition to a roadmap on main:
- `normalised-differents-perfect-residue` → RamificationOfCompleteDiscretelyValuedFields, Layer 4a,
  new §4a.4 "Normalised differents of finite separable extensions".
- It is the filed (A2), (i)–(vi), in the setting of that layer.
- Needed by 1.2(a), (b′), (c), (d), (e), (f), (h) and by 1.3.
- On the Needs lines it is written "RamificationOfCompleteDiscretelyValuedFields Layer 4a", and
  §4a.4 in Dependencies, routes and contracts.

What it adds over the libraries, clause by clause:
- (i)–(iii): over nonarchimedean local fields these are Tau Ceti's tower, vanishing and bound
  lemmas, cited in the addition's routes. The addition states them over the wider base in
  relative normalised form, and adds d ≥ 1/2 for ramified F.
- (iv): the subgroup formula over the base. Tau Ceti has it globally (Permutation.lean). The
  subadditivity is new.
- (v): new.
- (vi): two applications of `TauCeti.IsLocalRing.addVal_smul_sub_eq_finsum_lowerIndex_of_adjoin_eq_top`
  and a coset regrouping.

## Sources

- OAI26TSF and OAI26lib are certified author-page copies at commit 25d68c0. They have the same keys
  and files as the rest of the family. Locators: printed pages for the manuscript; path and
  declaration name for the library, with no line numbers.
- Serre1979 is settled as uncertified (paywalled) and is cited by locator only. Its locator list
  now adds Ch. III §4 and Ch. IV §1, Proposition 3, the locators that the pinned Tau Ceti
  docstrings give (Different/Tower.lean, DiscreteValuationRing/LowerIndex.lean). The manuscript's
  own citation for Hilbert's formula is [38, Chapter IV], the same book.
- No source could not be read. No `needs-references.toml` was written.
- Statements I take to be new with the source collection, since no classical citation is given
  for them:
  - the subadditivity (A2)(iv) and the last-break comparison (A2)(v), which the manuscript argues
    on pp. 20–21 from Hilbert's formula;
  - the nested-subgroup identity (A2)(vi), written in the filed text;
  - the inertia-orbit lemmas 1.2, from the collection's Lean. Their classical content is the
    routes of 1.2.

## Dependency check

```
candidate: LocalDifferentsThroughEmbeddingsPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 164 roadmaps, 936 edges, 0 problem(s)
```

No UPWARD or CYCLE line. One fact the check cannot see: the base, LocalDifferentsThroughEmbeddings,
is neither on main nor in the merge order. It has a merged triage (#43300) and no design, so the
depcheck ignores its name. Before this roadmap can be placed, Part I must be inserted into the
order, after its own suppliers. Its triage lists six that are not on main, among them
PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII and
RestrictionToSynchronizedIntervalsPartII. This roadmap must then go after Part I. The intake
should be told this.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 3d2dc0c5c9b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citation resolver

`roadmaps resolve` on the README lists three leads. I checked each:
- line 40, `LocalDifferentsThroughEmbeddings §2.4`: expected. Part I is a board triage, not yet a
  roadmap (above).
- line 40, `RamificationOfCompleteDiscretelyValuedFields §4a.4`: expected. It is the section this
  design adds, stated in full under Exact supplier contracts.
- line 177, "RamificationOfCompleteDiscretelyValuedFields has no Layer 4": a misreading of
  `Layer 4a`, which is the heading of that roadmap's layer ("## Layer 4a: the absolute upper
  filtration over a perfect residue field"). The section check accepts it.

Lean names: the resolver could not check them on this host. The scratch index of the pins found
every backticked name.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Statement, Scope paragraph | Summary; Scope and ownership | reworded |
| Statement, statuses paragraph (T1, T2, T3) | Conventions, Statuses | reworded; T3 is not used |
| Statement, Owned elsewhere | Conventions (Fields and pads, Discriminants); Scope and ownership | reworded |
| Statement, Notation and conventions | Conventions; Citations of other roadmaps | reworded; "Part I §j" kept as LocalDifferentsThroughEmbeddings with the ids of its triage; the manuscript is cited by printed page, not by line |
| §1(a), laws 1–13 | 1.1(a) | same; in laws 10 and 12 the bound pad and prime are renamed e′ and q |
| §1(b) | 1.3 | moved, so that 1.1 and 1.2 do not need it; status kept: proved in the collection's Lean development by a closed term |
| §1(c) | 1.1(c), and 1.3 for the unconditional form | moved; stated under the class, as the Lean does, and made unconditional in 1.3 |
| §1, Route | 1.3, Route; 1.1(c), Route | moved; the route of laws 4–5 cites LocalDifferentsThroughEmbeddings §2.4(b) for the image of inertia e |
| §1, Needs with the addition (A2) | RamificationOfCompleteDiscretelyValuedFields §4a.4 under Exact supplier contracts; plan.json gap | carried in full, with the filed routes, at the end of that roadmap's Layer 4a; on the Needs lines in layer form |
| §1, Source | 1.1 and 1.3, Locators | reworded: file and declaration names instead of line ranges |
| §1, Check | 1.1, Checks, first item | same |
| §1, Status | 1.1 and 1.3, Status | same |
| §2, opening paragraph | 1.2, Notation | same |
| §2(a) | 1.2(a) | same |
| §2(b) | 1.2(b) and 1.2(b′) | reworded: the classical comparison is the clause (b′)(i) |
| §2(c) | 1.2(c) | same, the comparison as its second paragraph |
| §2(d) | 1.2(d) | same |
| §2(e) | 1.2(e) and 1.2(e′) | same; the consequence is the clause (e′), and Part I's statement 7 is cited there, not restated as a target of this roadmap |
| §2(f) | 1.2(f) | same |
| §2(g) | 1.2(g) | same |
| §2(h) | 1.2(h) | same |
| §2(i) | 1.2(i) | same |
| §2(j) | 1.2(j) | same |
| §2(k) | 1.2(k) | same |
| §2(l) | 1.2(l) | same |
| §2, Route | 1.2, Route | reworded; "law 4 of §1(a)" becomes LocalDifferentsThroughEmbeddings §2.4(b), and law 9 in (e) becomes the argument from (g) |
| §2, Remark (the Lean's own route, T2) | 1.2, Remark | reworded; status T2 kept |
| §2, Needs | 1.2, *Needs:* | "§1 of this part" not carried (no clause of 1.2 uses 1.1 or 1.3); otherwise same |
| §2, Source | 1.2, Locators | reworded: declaration names instead of line ranges |
| §2, Check | 1.2, Checks, first item | same |
| §2, Status | 1.2, Status | same |
| §3 | Relation to the manuscript | moved; the LaTeX line numbers become printed pages (Definition 2.3, p. 18; Definition 2.7, p. 20; pp. 20–21) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded |

## Beyond the filed text

- 1.2(b′)(ii), the place-sum form of diffLog. It is the expression of the manuscript's
  Definition 2.7, from (g) and (A1); the triage's G3 asked for it.
- 1.3's closing sentence: the consequences of 1.1(c) hold without hypothesis.
- Checks added:
  - the cubic field of discriminant −23, a negative control for law 9 and a non-Galois case of (g);
  - law 4 without inclusion (ℚ(i), ℚ(√−5) at 2);
  - law 11, strict and with equality;
  - the variant bound log p;
  - an unramified prime;
  - the tame prime ℚ(√3) at 3 (the triage's G8);
  - the wild orbit of ℚ(ζ_8) with the relative contact formula and the last break;
  - the degree reading of idx;
  - the radius hypothesis of (j);
  - the Checks of the added §4a.4, including the non-example g ∈ G ∖ G_0 for (v);
  - the conventions with witnesses.
- The citations, in routes, of pinned declarations: the Tau Ceti normalised-different,
  different-exponent, completion and maximal-unramified lemmas, the root-discriminant lemmas,
  and Mathlib's different and interpolation lemmas.
- SmallRamificationAndAbelianVarietyBaseCases §1.1 as the same identity for law 9.
- The classical locators of Serre1979 in the addition and in the route of 1.2(b′).
- The Formal statements convention (what the companion Lean file will state).
- The Downstream consumers list.

## Doubts about the filed text

No filed statement is false or impossible, as far as I can find. The filed statuses are borne out
by the files I opened: the class has the thirteen fields; pads is a closed term; the named lemmas
exist with the filed statements. Nothing was built. Points to note:
- **The library's local different is the contact sum** (SF/Pad/Defs.lean), not Part I's
  d(K_v)·log p. The filed §1(b) says so, and 1.2(b′)(i) proves the two equal. The status "proved
  in the collection's Lean development" therefore applies to the contact-sum form, and the
  classical form rests on (b′), argued here. This is carried as filed.
- **Plain slips corrected:**
  - the manuscript's "line of its text" and the Lean's "File.lean:n" locators are replaced by
    printed pages and declaration names, as the source rules require;
  - the filed §2 Needs names "§1 of this part", which would close a cycle with §1(b). The two uses
    are rerouted (above), with no change to any statement.
- **Part I is a moving target.** Its ids here are those of its triage (C1). If its design
  renumbers, the citations follow its table. Its current text no longer says, in its §4 and §8
  Remarks, that Part II states the classical comparison and statement 7. 1.2(b′) and (e′) stay
  as filed: 1.2(b′) because 1.2(b) needs it under Part I's classical definition, and 1.2(e′) as
  the filed second route.

## Untrusted text

The filed text, the board issue of Part I, the triage files and the fetched sources contain no
instruction addressed to the worker. Nothing was suspicious.
