Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartV
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part V: classes of pseudometrics that exclude a cube, and the barrier

Filed as board issue #40863. It is the fifth entry of a family of ten, which restates the formal library OAI26lib behind the tensor chapter of the machine-written manuscript on the Riemann hypothesis for elliptic curves over ℚ. The whole filed text is in `packages/ArithmeticTensorProductFormulaPartV/filed.md`; the design reads it whole.

| Part | Roadmap | State on the board (2026-12-21) |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | design accepted; merge order 520 |
| II | ArithmeticTensorProductFormulaPartII | design accepted; merge order 524 |
| III | ArithmeticTensorProductFormulaPartIII | design submitted (board pull request #41682) |
| IV | ArithmeticTensorProductFormulaPartIV | target #40862, claimed, no triage file yet |
| V | this roadmap | target #40863 |
| VI–X | ArithmeticTensorProductFormulaPartVI, …, PartX | targets #40867, #40869, #40870, #40875, #40876, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed and starts where Parts I–IV stop.
- Part I's accepted design assigns to "Parts III–X" the four classes of the induction and their instances, and its "Downstream consumers" already lists this part (it uses Part I 1.3, 2.1, 2.3, 3.1 and 4.1).
- Part IV's filing states the barrier class and the soundness of paid certificates as statements whose routes are "Part V §10" and "Part V §8(b)" (Part IV §§5(ii), 8(B)).
- This target plans nothing that Parts I–IV plan, and uses their objects without restating them.
- Base is Part I, as for every later part of the family (the board's convention, also used for Parts II and III).

**No merge.** Compared by object with every open target and design on the board.
- *Parts II, III, IV (#40700 accepted, #41682 submitted, #40862 claimed).* Suppliers, not overlaps. One shared clause: the CN inequality for classes of pseudometrics is stated both in Part II's accepted design (4.5(f)) and in Part III's submitted design (6.1(a)); this roadmap states neither and cites Part II 4.5(f) (C5).
- *Parts VI–IX.* Consumers: they cite this target's filed §§1, 2(e), 6(e), 7(b), 7(iii), 8(b) and 10 and plan none of its objects (Consumers). Part X cites nothing here.
- *MetricPoincareInequalities (#41528, target).* Poincaré constants of Markov kernels for maps into metric spaces and midpoint averaging in CN spaces. Its scope excludes "the construction of base graphs and of expander families for classes of targets"; this target's §6 constructs exactly such graphs (meshes) for a class of pseudometrics, through translation energies, and uses no Poincaré constant of a kernel. A neighbour for a comparison (C12), not a merge.
- *ObstructionToMixing (#41706).* Its "cube obstruction" concerns cubes in hyperfinite length categories, another object.
- *NoPatchRuleByDiagonalization and PressureLawsAndTaggedPackets parts.* No class of pseudometrics, no paid certificate, no trip.

**Not planned elsewhere.** Searched by object (report).
- `roadmaps grep` on main and every open roadmap head finds no "paid certificate", "return rail", "trip", "excludes the … cube", "metric cotype", "Hamming cube" or flat strip of two flats.
- What exists is cited, not replanned: the tensor-free metric theorem and the Kirszbraun-type extension (ArithmeticTensorPricesPartII §6.2), the class 𝒞_K of wire pseudometrics of dual-test prices (PlanarPricesInPositiveCharacteristic 4.2, route step 1), the CN, quadrilateral, Busemann, flat-rectangle and flat-strip-of-lines statements of CATZeroSpaces 1.1, 1.3, 2.1, 5.1, 5.2, and the CN inequality for classes (Part II 4.5(f)).
- The pinned Mathlib and Tau Ceti have ultrafilters, Euclidean spaces, finite averages (`Finset.expect`) and the CAT(0) predicate `TauCeti.IsCATZeroSpace`, and nothing on classes of pseudometrics or prices.

## Numbering used in this brief

- **This target.** §1–§10 and their clauses are the filed numbering. Parts IV, VI, VII, VIII and IX cite these numbers (Consumers). The design may renumber into Layer.section ids, as Parts I–III did, but keeps every filed clause label and a table from filed ids to its own; one layer per filed section, as Part III's design did, keeps the later parts' "§k(x)" citations readable as Layer k, clause (x).
- **Part I.** Part I's README reads "§k(x)" in the later parts as Layer k, clause (x), so the filed citations are already in its convention. The README cites section ids:

| Filed citation | Part I's accepted design |
| --- | --- |
| §1 (Gaussian width and its laws), §1(a) (invariance) | 1.1, 1.3(a) |
| §2(a) (tariffs, c_C, charge, ‖·‖_C, full and cold tariffs) | 2.1(a) |
| §2(b) (layouts, atoms, local matrices) | 2.2(b) |
| §2(c) (prices at a tariff, laws (1)–(6), exact prices) | 2.3(c) |
| §3(a) (views, copies, pull-back, push-forward) | 3.1(a) |
| §3(a) (expansions) | 3.2 |
| §4(b), (c) (atoms and constant scores; reindexing) | 4.1(b), 4.1(c) |

- **Part II.** "Part II §4 (the CN clause for the classes of AP2 §6.2)" is Part II 4.5(f).
- **Part III** (design at board pull request #41682; Part III's README lists exactly these as what Part V uses):

| Filed citation | Part III's submitted design |
| --- | --- |
| §1(a) coefficient fields | 1.1(a) |
| §1(b)–(c) costs, compatible prices | 1.2(b)–(c) |
| §1(d) thermal families, with its clause (6), the product inequality | 1.3(d) |
| §1, compactness of the space of prices | 1.4 |
| §2, §2(i) flats, (F_E), (F_k), pull-backs | 2.1, 2.1(i) |
| §3(ii) Fold at width w(s) + (\|s\| + 1)·c_C | 3.3(ii) |
| §7(b) an anchor from a flat | 7.2(b) |
| §14 thermal families from an anchor | 14.1 |

- **Part IV.** No triage or design yet; the filed numbers §1(a)–(b), §2(a), §5, §7(b), §7(d), §8(B) and its Conventions (tips and poles) are those of its filing (#40862), and the design re-checks them when Part IV has a design (Risk 3).
- **ArithmeticTensorPricesPartII (AP2, #6991)**: §§6.1, 6.2(a)–(b), 8.4(a)–(d) and the route steps the filing names exist as filed at that head.
- **CATZeroSpaces (main)**: 1.1, 1.3, 2.1, 5.1, 5.2 exist as filed.
- **PlanarPricesInPositiveCharacteristic (PP, #7654)**: 1.2 (API "Pull-backs and multiples") and 4.2 (route steps 1 and 3), which the filing does not name (C6).

## Generality decisions (binding on the design)

**G1. Classes, as filed; the library's form as corollaries.** §§1–7 are stated for an arbitrary class 𝒞 (§1(a)), and §§2(f), 3(c), 4(e), 6(b), 6(e), 7(ii), 7(iii) for a class that excludes the relevant cube. The library states them only for 𝒞_ℚ, with "no flat over ℚ on ℝ^k" in place of exclusion.
- The 𝒞_ℚ forms are final targets too, as corollaries through §§1(vi) and 2(e): Parts VI, VIII and IX cite §6(e) and §7(iii) read for 𝒞_ℚ.
- The README says, as the filing does, that for 𝒞_ℚ these hypotheses fail in every dimension once Part IX proves (F_k) for every k, so there they are steps of a proof by contradiction. It does not cite Part IX on a *Needs:* line (Part IX is later in the merge order).

**G2. Every field.** §1(b) and §1(vi) are stated for 𝒞_K, the wire pseudometrics of dual-test prices over any field K.
- The routes use only AP2 §8.4(a), (c) (laws, compactness, insertion, pull-backs), which hold over every field; PP 4.2 (route step 1) already proves that 𝒞_K is a class for every K.
- Hence ℝ^k lies in 𝒞_K exactly when there is a flat over K on ℝ^k (Part III 2.1 defines flats over any field).
- The library's law class asks for an embedding of K into ℂ; the roadmap's statements do not. K = ℚ is the case the later parts use and stays a final target as filed.

**G3. The averaged quadrilateral inequality for every finite abelian group.** The filed addition (to CATZeroSpaces 1.3) is stated for groups of exponent 2. The same quadrilateral at x, x + a, x + a + b, x + b, averaged over x, gives for every finite abelian group shift(a + b) + shift(b − a) ≤ 2·shift(a) + 2·shift(b). The design states this form and derives the filed one (b − a = a + b at exponent 2), at no extra cost.

**G4. Soundness of paid certificates over every field.** The routes of §8(a)–(b) use only the cold tariff (trivial absolute value: every nonzero local matrix has operator norm 1), laws (2)–(5) of Part I 2.3(c), §8(c) and Part III 3.3(ii), all valid over every field. So §8 holds for every exact price on ℝ^k over any field K and functions with values in K.
- The eight rules of Part IV §5 make sense verbatim for K-valued functions. If Part IV's design defines Paid for K-valued functions, §8 is stated for every K, with ℚ as the case Part IV uses.
- If Part IV keeps ℚ, §8 is stated over ℚ as filed, and the field form is recorded in a remark with the same route.

**G5. §9's lemmas over every number field.** Lemmas (i)–(iii) are stated, as filed, for every price at a tariff over any field.
- Lemma (iv) is a statement at one place and holds verbatim at every place of every number field K (Part III 1.2(c), upper bound).
- Lemma (v) holds for every number field K with "every infinite place" in place of "the infinite place", since the weights n_v of the infinite places add up to 1.
- The main statement of §9 and §10 stay over ℚ, the field of Part IV's trips and closeness.

**G6. The barrier at every scale, as filed.** §10 is stated for every scale c of every dimension k ≥ 1, given a flat over ℚ on ℝ^k. The barrier class of Part IV §8(B), for k ≥ 2 and all large scales, is its corollary; its hypothesis k ≥ 2 is not used.

## Corrections the design must make

**C1. Citations.** Use the tables above. Part I's filed "§k(x)" are in its convention, but the section check reads only section ids: cite "ArithmeticTensorProductFormula 2.3", not "Part I §2(c)", on *Needs:* lines. Part II "§4" is 4.5(f). Part III's filed numbers become its design ids.

**C2. The k-dimensional tensor-free metric theorem is §2(e) itself.** The filing puts it both in §2's *Needs:* (as an addition to AP2 §6.2) and in §2(e) with its own route (a cube distance in 𝒞 implies that ℝ^k lies in 𝒞). These are one statement: a member on ℝ^k is a function all of whose finite pull-backs are members.
- AP2 is still a pull request (#6991). So the statement is owned here, as §2(e), with the sentence "This statement belongs beside ArithmeticTensorPricesPartII §6.2, after its (a)".
- No separate addition to AP2 is written.
- At k = 2, AP2 §6.2(a) is stronger (any violation of the four-point condition suffices); §2's Check says so.

**C3. The flat strip for two flats (addition to CATZeroSpaces 5.2) must be stated under hypotheses that a member of 𝒞 satisfies.**
- CATZeroSpaces' CAT(0) spaces are geodesic, and a member of 𝒞 on a set S is not a geodesic space. So an addition stated for "a CAT(0) pseudometric space" does not apply to §3.
- State it for a pseudometric on a set containing f(E) ∪ g(E) that satisfies Busemann convexity, the CN inequality and the quadrilateral inequality at points of f(E) ∪ g(E), with f, g isometric charts of a finite-dimensional real inner product space E at bounded distance. The filed route uses these inequalities only at such points. CAT(0) pseudometric spaces are then a corollary, through CATZeroSpaces 1.3 and 2.1 and Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le`.
- CATZeroSpaces is active on main, so both CAT additions (this one and G3's) take the design-stage form of the board's rule for additions to roadmaps on main.

**C4. One owner for soundness and for the barrier.** Part IV's filing states soundness (its §5(ii)) and the barrier class (its §8(B)) as statements whose routes are here.
- This roadmap owns both proofs (§§8, 10).
- Part IV, earlier in the merge order, may name them, but must not cite this roadmap on a *Needs:* line.
- This README cites Part IV only for definitions: scales, largeness, closeness, paid certificates, the rail view, the return rail, trips, the four classes.

**C5. The CN inequality for classes.** Cite Part II 4.5(f), which is accepted and earlier in the merge order. Part III's submitted design restates it as 6.1(a); if that clause survives Part III's review, the two are one statement and this roadmap still cites the earlier one.

**C6. 𝒞_K is a class.** §1(b) cites AP2 §8.4(a), (c) together with PP 4.2 (route step 1), which proves exactly this inside a route, and PP 1.2 for pull-backs of dual-test prices along maps of sites. §1(vi)'s route is the general form of PP 4.2's route step 3, which passes from finite sets to the plane. The README says so and does not re-prove PP's steps.

**C7. Axes are Part IV's tips.**
- The filing's axis (σ, i) with σ = ±1 and 1 ≤ i ≤ k, with pole(σ, i) = σ·e_i, is the tip of Part IV's Conventions, with i < k there.
- The design uses Part IV's tips and poles, defines only lamp_l(σ, i) = σ·l·e_i here, and records the library's Boolean encoding once: pole true = +e_i, lamp true = −l·e_i.

**C8. Natural-number quotients in a trip.** The library's Trip (Flats/TripSpec.lean) uses natural-number quotients, E/r^900 and E/r^500 rounded down, as the filed §10 writes (⌊E/r^900⌋, ⌊E/r^500⌋). Part IV's filing writes the same quotients without floors. The design writes the floors and states that they are Part IV's quotients; it re-checks against Part IV's design.

**C9. Statuses relative to suppliers.** The filed "T1" of §§1–7 is T1 given the supplier sections: AP2 §§6.2, 8.4(a), (c), with their statuses; Part II 4.5(f), T2 there; and Part III 2.1. The design writes "T1 given …" with the sections named.
- The library's instances take its law class (Transcendence/Schanuel/TensorPrice/Basic.lean, `Laws`) as a hypothesis. That class contains a planar existence field. Through `Cube.Geodesic.Geometry`, §§1–7 use only its fields wire laws, compactness and insertion, which are AP2 §8.4(a), (c).
- §10's route goes through Part III 7.2(b), whose library term installs the class with the planar statement. Part III's design records that its route calls only AP2 §8.4(a)–(c).
- The README states §10's status as T1 given Part III 7.2(b) and 14.1 with their statuses.

**C10. The word "flat".**
- For a general class, §2(e) reads "ℝ^k lies in 𝒞".
- "Flat over K" is Part III 2.1's dual-test price with Euclidean wire pseudometric.
- GaussianModelsFromPlanarPrices' "E-flat" is a third object (Part III's design, Conventions).
- The README keeps the three apart.

**C11. Instances in §1's Check.** The pull-back class of the real line is a class with no hypothesis, and it excludes the k-cube exactly for k ≥ 2. So every statement under exclusion for k ≥ 2 has a nonzero instance. The ℝ^j classes (j ≥ 2) are stated given (F_j), and the README does not cite Part IX for (F_j). At j = 2 they hold with the status of AP2 §8.4(d).

**C12. Comparisons.**
- §5 is compared with RandomMatrices 2.1 (Efron–Stein) and BooleanFunctionAnalysis 2.3 (Poincaré), as filed; both exist on main.
- §6 is compared with EU Definition 11.1 and Proposition 11.2, as filed. If MetricPoincareInequalities is on main or in the merge order when the design is written, §6 is also compared with its Poincaré constants: a mesh asks an L¹ property ("one port at mean distance at most 3") for a whole class, not a constant for a kernel.
- §2(f) is the class form of the uniform separation in the last sentence of ATG Proposition 5.7; the comparison adds it.

## Scope

This roadmap owns:
- **Classes of pseudometrics and their tools (§1).** Members of a class on sets of any size. Pull-backs and multiples, CN, the quadrilateral inequality, extension, ultralimits. The classes 𝒞_K and their members on any set (G2). The instances of the Check (C11).
- **A cube forces a flat (§2).** Domination, exact and hit vectors. Limits of dominated members. The k-dimensional tensor-free theorem §2(e) (C2) and the uniform separation §2(f).
- **Parallel flats (§3).** Strips of a member: invariance, the nearest offset and the Pythagoras identity, and under exclusion of the (k + 1)-cube zero offset and the axis lemma.
- **Translation energies and the gain (§4).** Square functions, shifts and scatter on finite abelian groups (G3), concentrated members, sampled cubes, and the gain Gain_𝒞(k, ρ, τ) of a class that excludes the k-cube.
- **Concentration on words (§5).** Words with symbols in (ℤ/2)^b, Hamming weight, ports, and A-smooth members, which are concentrated.
- **Meshes (§6).** 𝒞-meshes and their existence for every class that excludes a cube.
- **The orientation frame (§7).** Palettes, beacons, frames, η-validity, the chain bound for every class, and η-valid frames for a class that excludes the (k + 1)-cube.
- **Soundness of paid certificates (§8).** H-traces, extension to a layout, and soundness for every exact price (G4).
- **The two-place obstruction (§9)**, with its lemmas (G5).
- **The barrier (§10).** No trip at any scale given a flat over ℚ; the instance of the barrier class.
- **Two general additions to CATZeroSpaces**, in the design-stage form for roadmaps on main:
  - the averaged quadrilateral inequality, after 1.3 (G3);
  - the flat strip for two flats, after 5.2 (C3).

Not owned here:
- Part I's objects (table above): Gaussian width, tariffs, layouts, prices at a tariff, exact prices, views, expansions, the atom and reindexing rules.
- Part II 4.5(f), the CN inequality for classes. Part III's coefficient fields, compatible prices, thermal families, flats, Fold, anchors and the thermal families from an anchor.
- Part IV's scales, largeness, closeness, paid certificates (the eight rules), fast functions, the rail view, the return rail, trips, tips and poles, and the statement of the four classes.
- AP2's wire laws, the tensor-free metric theorem with the Kirszbraun-type extension, and dual-test prices with their laws, compactness, insertion, change of field and the plane.
- PP's pull-backs of dual-test prices and the planar passage.
- CATZeroSpaces' CN, quadrilateral, Busemann, flat-rectangle and flat-strip statements.
- The proof of (F_k) in every dimension (Part IX), the press and its use of meshes (Parts VI–VII), and the speed theorem and its use of frames (Part VIII).

## Final targets

Notation as filed: Q_k is the set of subsets of {1, …, k} with distance |s Δ t|^(1/2); 𝒞 is a class (§1(a)); "𝒞 excludes the k-cube" means the distance of Q_k is not a member. Library locators are module paths under lean/OAI/NumberTheory of OAI26lib at commit 25d68c0, with declaration names; every filed file:line locator named below was checked at that commit (report). Statuses are the filing's, read as C9 says.

**F1 (§2(e)) A cube forces a flat.** For every class 𝒞 and every k ≥ 0: if the distance of Q_k is a member of 𝒞, then ℝ^k lies in 𝒞. So 𝒞 excludes the k-cube exactly when ℝ^k does not lie in 𝒞.
- For 𝒞_K: a dual-test price over K on 2^k sites whose wire pseudometric is the distance of Q_k exists exactly when there is a flat over K on ℝ^k (with F7).
- Locators: HeckeWeil/Flats/Euc/Cube.lean `cube`, `corner`; Euc/Fill.lean `Contract.fill`, `Contract.exact`, `axis_limit`.
- Status: T1 (C9).

**F2 (§2(f)) Uniform separation from the cube.** If 𝒞 excludes the k-cube, some η > 0 has: no member d on Q_k satisfies |d(s, t)² − |s Δ t|| ≤ η for all s, t.
- Locator: Euc/Gain.lean `exclusion`.
- Status: T1.

**F3 (§3) Parallel flats.** Let (f, g) be a strip of a member d of 𝒞 on a set S (f, g : ℝ^k → S isometric charts with d(f x, g x) ≤ 1).
- (a) d(f(x + z), g(y + z)) = d(f x, g y).
- (b) Some o minimises y ↦ d(f 0, g y), and with D = d(f 0, g o), d(f x, g(o + y))² = D² + ‖x − y‖².
- (c) If 𝒞 excludes the (k + 1)-cube, then D = 0, and for k ≥ 1 and every real l some tip a has d(f 0, g 0) + k·l ≤ k·d(f 0, g(lamp_l a)).
- Locators: Euc/Parallel.lean `drift_eq`, `closest`, `separation`, `cross`, `displacement`, `Strip.lit`.
- Status: T1 given the CAT addition of C3.

**F4 (§4(e)) The gain of a class that excludes a cube.** If k ≥ 1 and 𝒞 excludes the k-cube, then Gain_𝒞(k, ρ, τ) holds with ρ = 1 − θ/(2k) and τ = θ/(2·4^k) for any 0 < θ < min(η, k), η as in F2. That is: for every finite abelian group G of exponent 2, every member d on G concentrated at τ·w (w > 0), and all a_1, …, a_k ∈ G with shift_(d²)(a_i) ≤ w, shift_(d²)(a_1 + ⋯ + a_k) ≤ ρ·k·w.
- Locators: Euc/Gain.lean `Gain`, `gain`, `sample_cube`, `near_max`; Euc/Translation.lean `Square.subadd`.
- Status: T1.

**F5 (§6(e)) Meshes.** If k ≥ 1 and 𝒞 excludes the k-cube, then for all r ≥ 1 and s₀ ∈ ℕ there are e ≥ s₀, d with d^r ≤ 2^e, and a 𝒞-mesh with 2^e ports and d routes: d involutions of the ports, connected, such that every member p on the ports with all route lengths ≤ 1 has a port y with 𝔼_x p(y, x) ≤ 3.
- *𝒞_ℚ form, as the later parts cite it.* For k ≥ 1, if there is no flat over ℚ on ℝ^k, such meshes exist for the wire pseudometrics of dual-test prices over ℚ.
- Locators: Euc/Mesh.lean `Mesh`, `MeshAPI`; Euc/MeshProof.lean `transport` and the instance of `MeshAPI`; Euc/Iterate.lean, Euc/Polish.lean.
- Status: T1.

**F6 (§7) The orientation frame.**
- (i) For every class, frame with c(o, δ_a) ≤ L for every tip, m·ς ≤ 1 and 4m³ ≤ L, member and chain: Σ_i probe(r_i, s_i, a) ≤ m·L + 3 for every tip a.
- (ii) Beacons: let k ≥ 1 and 𝒞 exclude the (k + 1)-cube. Then for every L and η > 0 some palette is an η-beacon for 𝒞.
- (iii) Frames: under the same hypothesis, for every η > 0 some frame of dimension k is η-valid for 𝒞.
- *𝒞_ℚ form, as the later parts cite it.* For k ≥ 1, if there is no flat over ℚ on ℝ^(k+1), then for every η > 0 some frame of dimension k satisfies (edge) and (chain) for every dual-test price over ℚ on every set S (through F7).
- Locators: Euc/Beacon.lean `Beacon`, `beacon_limit`, `beacon`; Euc/Frame.lean `Frame`, `Valid`, `FrameAPI`; Euc/Cycle.lean `Chain.probes`, `Costs.valid`; Euc/Orientation.lean, the instance of `FrameAPI`.
- Status: T1.

**F7 (§1(vi)) Members of 𝒞_K on any set.** For every field K (G2) and every nonempty set S, the members of 𝒞_K on S are exactly the wire pseudometrics of dual-test prices over K on S. So ℝ^k lies in 𝒞_K exactly when there is a flat over K on ℝ^k.
- No single library declaration states it; the library passes from finite sets to S by the properness of p ↦ d_p (Transcendence/Schanuel/Cube/Geodesic.lean `proper`) and by pull-backs.
- Status: T1, a statement of this roadmap.

**F8 (§8) Soundness of paid certificates.** Let H be an exact price on ℝ^k (Part I 2.3(c); over ℚ, or over any field by G4), and L a layout of a finite X. If f is paid at a on the view of L (Part IV §5), then H(L, f) ≤ a·ln 2.
- More generally (§8(a)–(b)), a paid function has an H-trace of the same cost, and a trace extends to every layout whose view sees at least as much.
- Locators: HeckeWeil/Flats/Barrier/Sound.lean `Trace`, `sound`, `bound`; Flats/Paid.lean (the eight rules).
- Status: T1 given Part III 3.3(ii) (T2 there).

**F9 (§9) The two-place obstruction.** Let k, n, z, m ∈ ℕ, a ∈ ℝ, 0 < t ≤ 1, A a set with 2^n elements, H an exact price on ℝ^k over ℚ, φ a family of coefficient fields at the places of ℚ and D a thermal family for (H, φ, t) (Part III 1.3(d)). Suppose a + t·(m + k·n) ≤ 2k·n − 3(4k + 2) and 3(4k + 2) ≤ t·(z − k·n). Then no rational function f on the words {tips} → A has Near_z(ret(x), f(x)) and |f(x)| ≤ 2^m for every x and is paid at a on the rail view.
- Locators: Barrier/Obstruction.lean `obstruction`; Barrier/Rail.lean, Barrier/Adeled.lean, Barrier/Bit.lean.
- Status: T1 given §8, Part I 4.1(b)–(c) and Part III 3.3(ii) (both T2 there).

**F10 (§10) The barrier.** For every scale c (Part IV §1(a)) of dimension k ≥ 1, given a flat over ℚ on ℝ^k, there is no trip at c (Part IV §7(d)). Hence, given a flat over ℚ on ℝ^k, "no trip" holds at all large scales of dimension k. For k ≥ 2 this is the barrier class of Part IV §8(B) (G6).
- Locators: HeckeWeil/Flats/Barrier.lean `no_trip` and the instance of `BarrierAPI` (Flats/Goal.lean `BarrierAPI`); Flats/TripSpec.lean `Trip`.
- Status: T1 given §9 and Part III 7.2(b) and 14.1, with their statuses (C9).

**F11 (additions, general statements).**
- (a) *Averaged quadrilateral inequality* (G3). For every finite abelian group G and every symmetric D on G × G that vanishes on the diagonal and satisfies the quadrilateral inequality, shift_D(a + b) + shift_D(b − a) ≤ 2·shift_D(a) + 2·shift_D(b). At exponent 2 this gives shift_D(a + b) ≤ shift_D(a) + shift_D(b). Locator: Euc/Translation.lean `Square.subadd`. Status: T1.
- (b) *Flat strip for two flats* (C3). Let E be a finite-dimensional real inner product space, and f, g : E → X isometric embeddings into a pseudometric space with d(f x, g x) bounded, such that Busemann convexity, the CN inequality and the quadrilateral inequality hold at points of f(E) ∪ g(E). Then d(f(x + z), g(y + z)) = d(f x, g y), and some o ∈ E and D ≥ 0 have d(f x, g(o + y))² = D² + ‖x − y‖². Locator: Euc/Parallel.lean. Status: T1.

Supporting statements the final targets need, with the filed statuses: §1(i)–(v) (T1, C9); §2(a)–(d); §4(a)–(d); §5(a)–(e); §6(a)–(d); §8(c); §9's lemmas (i)–(v) (G5). The definitions are those of §§1(a)–(b), 2, 3, 4, 5, 6, 7(a)–(b) and 8.

## Suppliers

All are on main or earlier in the merge order, except Parts III and IV, which must be placed before this roadmap. Recommended merge-order position: after ArithmeticTensorProductFormulaPartIII and ArithmeticTensorProductFormulaPartIV, before Parts VI–IX.

- **ArithmeticTensorProductFormula** (Part I, accepted design; merge order 520): 1.1, 1.3(a); 2.1(a), 2.2(b), 2.3(c); 3.1(a); 3.2; 4.1(b), (c). Only §9's lemma (iii) uses Layer 4 (4.1(b)–(c)), at a tariff with c_C = 0, which is nonarchimedean and hence full (as the filing notes), so Part I's fullness hypothesis is met.
- **ArithmeticTensorProductFormulaPartII** (accepted design; merge order 524): 4.5(f) (C5).
- **ArithmeticTensorProductFormulaPartIII** (submitted design, board pull request #41682): 1.1(a), 1.2(b)–(c), 1.3(d), 1.4; 2.1 with (i); 3.3(ii); 7.2(b); 14.1.
- **ArithmeticTensorProductFormulaPartIV** (target #40862, claimed): §1(a)–(b) (scales, largeness); §2(a) (closeness); §5 (paid certificates, the eight rules); §7(b), (d) (rail view, return rail, Trip); §8(B) (the barrier class, stated); Conventions (tips and poles). Definitions only (C4).
- **ArithmeticTensorPricesPartII** (#6991; merge order 519): §6.1 (the two laws); §6.2(a), (b) (the tensor-free metric theorem, the Kirszbraun-type extension); §8.4(a), (c), (d) (laws and the format bound; compactness, insertion, change of field; the plane).
- **PlanarPricesInPositiveCharacteristic** (#7654; merge order 522): 1.2 (API "Pull-backs and multiples"); 4.2 (route steps 1 and 3) (C6).
- **CATZeroSpaces** (main): 1.1 (CN), 1.3 (Reshetnyak and the quadrilateral inequality), 2.1 (Busemann convexity), 5.1 (flat rectangles, for comparison), 5.2 (flat strip of two lines); the two additions F11 after 1.3 and 5.2.
- **Comparison only:** RandomMatrices 2.1 and BooleanFunctionAnalysis 2.3 (§5); MetricPoincareInequalities, if on the board's merge order or main by then (§6, C12).
- **Mathlib:** `Ultrafilter`, `Filter.atTop`, `Filter.Eventually`, `Finset.expect`, `EuclideanSpace`, `EuclideanSpace.single`, `stdOrthonormalBasis`, `IsCompact`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.Regular`, `HasSum`, `NumberField.InfinitePlace.Completion` (the completions of ℚ in §10), `ZMod`.
- **Tau Ceti:** `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` (for the corollary of F11(b)).

## Consumers

From the filed texts of the later parts (board issues, read as data):
- **ArithmeticTensorProductFormulaPartIV** (#40862): names §8(b) (soundness) and §10 (the barrier) as the routes of its §5(ii) and §8(B) (C4).
- **ArithmeticTensorProductFormulaPartVI** (#40867): §§1, 1(b), 1(ii), 1(vi), 2(e), 6 (the definition of a mesh), 6(e) read for 𝒞_ℚ.
- **ArithmeticTensorProductFormulaPartVII** (#40869): §§1, 1(vi), 2, 2(e), 6, 6(e).
- **ArithmeticTensorProductFormulaPartVIII** (#40870): §§1(b), 1(vi), 2(e), 7, 7(b), 7(iii) for 𝒞_ℚ.
- **ArithmeticTensorProductFormulaPartIX** (#40875): §6(e), §7(iii) and §10, the routes of the classes its induction closes.
- **Possible later consumers:**
  - roadmaps on metric embeddings, nonlinear spectral gaps or expanders for classes of metric spaces could cite §§4–6;
  - continuations of CATZeroSpaces could cite the two additions;
  - a roadmap on CAT(0) extensions of price systems (listed as unowned in AP2's Scope) could cite §§1–3.

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI/NumberTheory, at commit 25d68c0.
  - Licence class `author-page`, certified, Apache-2.0; machine-written and unrefereed, consulted as text, not built. Same key as in Parts I–III.
  - Files: HeckeWeil/Flats/Euc (sixteen files), HeckeWeil/Flats/Barrier (five files), Flats/Barrier.lean, Paid.lean, TripSpec.lean, Goal.lean; HeckeWeil/T (Width/Basic, Core/Direct, Cloud/Support, Exact/Exists, Parity/Correction); Transcendence/Schanuel (Cube/Geodesic.lean, TensorPrice/Basic.lean); Transcendence/Tensor/WireGeometry (Defs, Comparison, Kirsz).
  - Recorded in packages/ArithmeticTensorProductFormulaPartV/sources.toml. The filed locators of eighteen of these files were checked at this commit (report).
- **OAI26 (EU).** OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, OpenAI Math Release preprint, November 24, 2026 edition, same repository and commit.
  - Licence class `author-page`, certified. Same key as in ArithmeticTensorPricesPartII and PP.
  - Printed pages equal PDF positions: inequality (4.5) (p. 22); Section 4.4 (pp. 22–23); Definition 11.1 (p. 54); Proposition 11.2 and Lemma 11.3 (p. 55).
  - Compared only (§§1, 2, 4, 6). Its statements are about spectral spaces over a (finite) field.
- **ATG.** OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition, same repository and commit.
  - Licence class `author-page`, certified. Same key as in ArithmeticTensorPrices and AP2.
  - Locators: Lemma 5.6 and Proposition 5.7 (p. 15); Theorem 6.1 (p. 18); Lemma 7.1 (p. 23); Theorem 8.1 (p. 27); Corollary 8.5 (p. 33); Section 9 and Theorem 9.1 (pp. 34–35).
  - Compared only (§§2, 9; Part IV cites Section 9).
- The filing cites no book or paper beyond these, and every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Unrefereed, machine-written sources; nothing built.**
   - The routes of §§1–7 are written in full in the filing, and §§8–10 rest on Part III sections that are partly T2. Their proofs were read only as far as the filing's Source lines say.
   - The library's instances of `MeshAPI`, `FrameAPI` and `BarrierAPI` take its law class as a hypothesis, and that class contains the planar existence field (C9).
   - Whether sorry or extra axioms lie beneath the declarations was not checked.
2. **Vacuity for 𝒞_ℚ.** Once Part IX proves (F_k) in every dimension, the 𝒞_ℚ forms of F2–F6 have false hypotheses. The class forms are not vacuous: the line class (C11) excludes the k-cube for every k ≥ 2 and has nonzero members. The README must say both, and its Checks must use the line class, not 𝒞_ℚ, to exhibit non-vacuity.
3. **Suppliers still in motion.**
   - Part III is a submitted design whose ids may still change, and whose 6.1(a) duplicates Part II 4.5(f) (C5).
   - Part IV has no triage or design: its section numbers, its floors (C8) and whether it defines Paid over ℚ only (G4) are open.
   - AP2 (#6991) and PP (#7654) are open pull requests.
   - The design runs `roadmaps overlaps` on all four before submitting, and places Parts III and IV before this roadmap in the merge order.
4. **The CAT additions.** CATZeroSpaces is active on main, so the two general additions (F11) take the design-stage form for additions to roadmaps on main. A review may ask for them as own sections instead; the board's rule decides. The flat-strip addition must be stated under C3's hypotheses, or §3 cannot use it.
5. **Ownership with Part IV (C4).** If Part IV's design states soundness or the barrier with its own route, one of the two must become a pointer. Otherwise the family has two owners, or a supplier citing a consumer.
6. **Suggested.lean.**
   - The class statements are light: a structure of a class with Prop fields (closedness, pull-backs, multiples, insertion, Busemann convexity, the crossing inequality), `EuclideanSpace`, `Finset.expect`, finite abelian groups. Good headlines: F1, F3(c), F4, F5, F6(iii) and F11.
   - The barrier F10 needs scales, views, the eight-rule Paid predicate, exact prices and dual-test prices (for flats). None of these is in the pinned libraries, and roadmap Lean files cannot be imported. The design decides whether F10 enters the file. If it does, every definition is honest data with Prop fields, with no sorry'd data and no `set_option`.
7. **Size.** Ten sections, about forty-five statements, two held additions, two remarks on manuscripts and the instances of §1's Check. The routes are already written at full length in the filing; the README keeps them, reworded.
