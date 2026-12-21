Verdict: design
Name: NoPatchRuleByDiagonalization
Base: none
Owner: none

## Scope

This is Part I of a ten-part roadmap. The roadmap proves that the patch rule fails in each of two readings:

- the dyadic reading, where powers 2^e weight the terms and nearness is taken modulo 2;
- the residue reading modulo an integer m ≥ 2, where only exponent 0 counts and nearness is taken modulo m.

The method is a diagonal argument. Parts II–X are filed as separate targets: TARGET-NoPatchRuleByDiagonalizationPartII (#40722), PartIII (#40844), PartIV (#40748), PartV (#40750), PartVI (#40782), PartVII (#40785), PartVIII (#40846), PartIX (#40917) and PartX (#40922). They cite this part as "Part I §n".

Part I is their hub. It holds:

- the reading as a parameter;
- the formats on which the reading acts;
- the four inputs and the seven classes as named statements, each with the Part that proves it;
- the conditional assembly: given the named statements, the patch rule fails in reading φ.

### Decisions for the design (binding)

**D1. A design, not a duplicate, not a Part II, not a merge.**

- *Not a duplicate.* Two open roadmap pull requests already state most of the dyadic and residue forms of what Part I lists:
  - ArithmeticTensorPricesPartII (AP2, #6991, merge order 517) §8.1. It states the definitions of the argument, the inputs (a)–(e) (locators only) and the assembly route in three steps. Its headline is `not_crossingRule`.
  - PlanarPricesInPositiveCharacteristic (PP, #7654, merge order 520), Layer 2. It states:
    - the residue reading at m (§2.1);
    - local certificates on port maps, with the seven classes as its statements (a)–(g) (§2.2);
    - polygons (§2.3);
    - the four inputs at m (§2.4);
    - the failure of the patch rule at every m (§2.5).

  Neither of them owns any of the following:
  - the reading as one parameter of one set of definitions;
  - the nearness calculus in every reading beyond PP §2.1's API;
  - sockets with the balance–realisation lemma, decks and their full kits, looms, and the regrouping of soup values by pins;
  - the inputs as conditional named statements carrying the class hypotheses that the Lean's terms take;
  - the failure of the patch rule in the dyadic reading as a statement (AP2 §8.1 uses it only inside the route to its crossing-rule headline);
  - the map of which Part proves which named statement.

  The nine filed Parts also need a base.
- *Not a Part II.* The target continues two roadmaps at once (AP2 §8.1 and PP Layer 2), and neither in its own direction. Its subject is the combinatorics of the diagonal argument: bit language, port maps, certificates, soups, compression. Tensor prices consume its conclusion through a reduction (AP2 §8.1(b); PP §3.2). Nine filed Parts already carry the name.
- *Not a merge.*
  - No open target or design plans the diagonal argument.
  - Parts II–X are later parts of this roadmap and consume it.
  - Three general suppliers were filed for this family and share single definitions with Part I, but plan none of the argument. They are suppliers or comparisons (D5):
    - BooleanCircuitsAndBitArithmetic (#41163);
    - EdgeSeparatorsOfMinorSparseGraphs (#41036);
    - LocalCertificationOfGraphProperties (#40836).
  - ControlledPermutationNetworks (#41520) serves other assemblies.
  - The ArithmeticTensorProductFormula parts run another diagonal (feedback and speed) and share no object with this one.

**D2. Direction of supply: a consumer of AP2 §8.1 and PP Layer 2, placed after PP in the merge order.**

- The filed text says that the definitions of AP2 §8.1 and PP §2.1 are "stated there and here". That is overruled. What AP2 §8.1 and PP §§2.1, 2.2, 2.4 and 2.5 state, Part I cites by section and does not restate.
- Where the filed text differs from the cited section in a clause, the design states the difference in a comparison line and shows it is immaterial (the filed text already does so at its §§5, 6(c) and 7(f)). The clauses concerned:
  - the soup's nonempty set of coordinates;
  - the heat of records;
  - the weight bound placed in smallness;
  - Δ finite in a compression.

  It writes no second definition.
- The opposite direction (this family supplying AP2 and PP) is recorded under Risks as a decision for the maintainers; this design does not take it.

What Part I imports and does not restate:

- From AP2 §8.1:
  - scales;
  - derivability and fast presentations;
  - hosts, wirings and fast hosts;
  - soups: validity, group sparsity, smallness and fastness of types A and B (the point-charge clause of fastness is what the filed §3(c) calls emission);
  - nearness modulo 2;
  - maps with darts, ports, stubs, connectedness and the area identity ("disk");
  - local rules and their smallness, partition functions at legs, patches, and the patch rule with the bounds on its pieces;
  - kits, configurations, cost gates and bundle values; slabs and their values;
  - compressions and the compression property;
  - inputs (a)–(e) and route steps 1–3.
- From PP §2.1: the residue reading at m with its five changes (i)–(v) and its nearness API.
- From PP §2.2:
  - tests and environments, flows exposed on a list, open lifts;
  - limited and sparse maps, the crossing number (the filed "cut size"), panels and cuts;
  - amounts at grades;
  - its statements (a)–(g), which are the seven classes: (OL) = (a), (SR) = (b), (NS) = (c), (PC) = (d), (CS) = (e), (GA) = (f), (MS) = (g).
- From PP §2.4: the inputs at m, (a_m), (c_m), (d_m) and (e_m).
- From PP §2.5: the failure of the patch rule at every m ≥ 2.

**D3. What Part I owns.**

1. *Readings* (filed §1).
   - The readings are dyadic and residue m for an integer m ≥ 2.
   - Each reading has three definitions: the exponent weight ω_φ, the modulus μ_φ, and expansion.
   - Nearness in reading φ, with the calculus (i)–(iv) and the comparison with the norm of Mathlib's `AddCircle μ_φ`.
   - The list of places where the reading enters (filed §1(d)).
   - The specialisations: in the dyadic reading, nearness and expansion are AP2 §8.1's; in residue m they are PP §2.1(iv)–(v).
2. *Semantics that depend on the reading, over imported data.* These are:
   - the soup value S_φ and the host value F_φ;
   - the gate coefficient κ_φ and the bundle value;
   - the patch rule PR_φ (the identity read as an expansion in φ);
   - the compression property CP_φ.

   Each is one definition with φ as a parameter, which is how the Lean has it (one declaration for both readings), and it is the generality the library needs. AP2 §8.1 and PP §2.1(i)–(v) are its two instances, and the design proves that in a Check or a lemma.
3. *Formats neither supplier states.*
   - Emissions as a named notion, if AP2's clause is not already it word for word; otherwise a name for that clause.
   - "Easy" functions, unless the bridge of D5 gives them.
   - Sockets, balance and realisation, with the lemma of filed §7(a).
   - Decks and their full kits, with the lemma of filed §7(d).
   - The heat of records.
   - Looms and their values (filed §8).
   - The regrouping of soup and host values by pins (filed §5(d)).
   - The existence of large scales (filed §2), which AP2 has only as a route step.
4. *Named statements.*
   - (I1_φ)–(I4_φ) for every reading, with the class hypotheses of the Lean's terms (filed §11). Each names its Part: V, VIII, IX, X.
   - Their identification with AP2 §8.1(a), (c), (d), (e) and with PP §2.4 once the classes hold.
   - A table of the classes: each class by its PP §2.2 citation, with the Part that writes its complete route (II: OL, SR; III: NS, PC, CS; IX: GA, MS).
5. *The assembly.*
   - Filed §12(a), the conditional failure in every reading, with its route in full.
   - Filed §12(b) as a pointer only. The unconditional theorem is Part X's final target (Part X §10, per its filing). Its instances in Part I:
     - at residue m it is PP §2.5, which is cited;
     - in the dyadic reading it is new;
     - with AP2 §8.1(b) (route: Part VI) and route step 1 of AP2 §8.1, it gives AP2 §8.1's headline, which is cited.
6. *Filed §13.* The comparison with the manuscript's §16; no statement rests on it.

**D4. Locators.**

- *PP locators are stale.* The filed text uses an earlier numbering of PP. At the head of #7654 (and in the board's package) the sections map as follows:

  | Filed | PP at #7654 |
  |---|---|
  | §1(a), the five changes; §1(a)(3); §1(a)(5) | §2.1 (i)–(v); §2.1(iii); §2.1(v) |
  | §1(b), the inputs (a_m), (c_m), (d_m), (e_m) | §2.4 |
  | §1(c), the failure at m | §2.5 |
  | §2, exact resolutions modulo m | Layer 3, §§3.1–3.3 |
  | §2(a), an exact resolution gives the patch rule | §3.2 |
  | §2(b), no exact resolution | §3.3 |
  | §3 | Layer 4 (through §3.3; §4.3 needs it) |
  | (not cited by the filing) the seven classes | §2.2 (a)–(g) |
  | (not cited by the filing) polygons | §2.3 |

- *AP2 locators are current.* The AP2 §8.1 locators (inputs (a)–(e), route steps 1–3, the bounds of the patch rule) match the head of #6991.
- Both pull requests are still under revision. Run `roadmaps overlaps` on both before submitting.
- *Lean locators.* The Lean locators of the filed Source lines were checked at openai/math commit 25d68c0 and agree there:
  - Flavor 11–43;
  - Near 22–25, 73, 81, 107, 112;
  - Final 24–55;
  - SpectralPrices/NoPatch 19–31;
  - Soup 70–203;
  - SoupFast 57–115;
  - Host 39–69;
  - GrammarSpec 36–123;
  - PatchSpec 32–83.

  Cite them, as PP does, by module and declaration at that commit; line numbers move.

**D5. General suppliers that are not yet in the merge order.** Cite one as a supplier only if it precedes this roadmap in the merge order; otherwise it is a comparison.

- BooleanCircuitsAndBitArithmetic §1(c) (derivations: circuit size relative to signals on any set) and §7(b) (fixed-width encodings and their validity tests). Its triage asks Part I to state the bridge: "derivable with width w and cost k" is §1(c) over the basis of all Boolean functions of at most max(4, w) arguments.
- LocalCertificationOfGraphProperties:
  - §1(c), (e), (f): port maps with k ports, the induced map, environments and coverings; this roadmap uses k = 4;
  - §12: sum and name schemes with a unique accepted labelling, against PP §2.2(c).
- EdgeSeparatorsOfMinorSparseGraphs §1: k-sparsity is (100, k)-minor-sparsity of the simple graph, and the arcs counted are ordered pairs. This is a comparison.
- PlanarMaps §1.1 and LaplacianSpectraAndSpanningTrees §11.3 (both on main): comparisons, as filed.

**D6. Layers.** Keep the filed five layers, named by their mathematics:

1. readings, scales, bits;
2. maps;
3. formats;
4. named statements;
5. assembly.

They are thin where the content is imported. No layer is named after a source.

**D7. Generality.**

- *Readings.* The sources support exactly the two kinds of reading. Two proofs in Part VIII split by case (a product of expansions, and the one-term expansion), so no axiomatic class of readings is to be introduced.
- *The modulus.* m is any integer ≥ 2, not only a prime. Residue 2 is not the dyadic reading; the Check of PP §2.1 shows this, and the design repeats it as a Check of §1.
- *Ports.* Port maps have four ports because the argument needs four; the general k belongs to LocalCertificationOfGraphProperties.

## Final targets

Notation: φ is a reading, ω_φ(e) is 2^e (dyadic) or [e = 0] (residue m), and μ_φ is 2 or m.

1. **Nearness in every reading** (filed §1(c)).

   For reals u, u′ and ε, u is ε-near u′ when |u − u′ − μ_φ·z| ≤ ε for some z ∈ ℤ. Put err(n) = 2^(−n). Then:
   - (i) ε-nearness followed by δ-nearness gives (ε + δ)-nearness;
   - (ii) if each of at most 2^k pairs is err(n)-near and k + l ≤ n, then the two sums are err(l)-near;
   - (iii) err(a)- and err(b)-nearness give err(c)-nearness for every c < min(a, b);
   - (iv) if u is ε-near u′ and u = 1 + u′, then ε ≥ 1.

   Comparison: u is ε-near u′ iff the norm of the class of u − u′ in `AddCircle μ_φ` is at most ε (Mathlib `AddCircle.norm_eq`). Lean form: D/Near.lean (`Near`, `trans`, `trans_budget`, `sum_budget`, `diag`). Status T1.
2. **Large scales** (filed §2). For every t ∈ ℕ there is a scale (AP2 §8.1) with T ≥ t. Lean form: D/Scale.lean (`exists_large`). Status T1.
3. **Regrouping by pins** (filed §5(d)).

   For a soup (AP2 §8.1), let c_i(x) be the signed count of the multisets valid at x with exponent sum −i. Then S_φ(x) = Σ_{i=0}^{D} ω_φ(−i)·c_i(x). If a host's pin counts are C_i(x) = [i = 0] + c_i(x) for every i, then F_φ(x) = 1 + S_φ(x), in both readings.

   Lean form: D/Soup.lean (`val_by_pin`, `val_eq_one_add`). Status T1.
4. **Balance and realisation** (filed §7(a)).
   - Records with a socket at each of four ports, placed at the vertices of a finite set, are realised by some port map iff their multiset of sockets is balanced.
   - If distinct darts carry distinct sockets, at most one map realises them.

   Lean form: D/GrammarSocket.lean. Status T1.
5. **Full kits** (filed §7(d)). The full kit of a deck satisfies the assembly condition. Lean form: D/GrammarProject.lean. Status T1.
6. **The two instances** (filed §§1(d), 5–7).
   - In the dyadic reading, these are AP2 §8.1's: S_φ and F_φ, the bundle value, PR_φ and CP_φ, and nearness.
   - In residue m, they are PP §2.1(i)–(v).
   - At m = 2 the residue reading differs from the dyadic one: a host with pin counts 0 at pin 0 and 1 at pin 1 has value 1/2 in the dyadic reading and 0 in residue 2.
7. **Conditional failure of the patch rule** (filed §12(a); the headline of this part).

   Let φ be a reading. Suppose (I1_φ) host diagonal, (I2_φ), (I3_φ) and (I4_φ) of filed §11 hold, and so do the classes (OL), (SR), (PC), (CS) and (MS), which are PP §2.2(a), (b), (d), (e) and (g). Then PR_φ fails.

   Route, in full: compression; then phases A and B at a scale beyond both thresholds; then two 1/4-nearnesses compose by target 1(i); then the host's diagonal input contradicts target 1(iv).

   Lean form: D/Final.lean (`diagonal_impossible`); SpectralPrices/NoPatch.lean (`no_patch`, which supplies the eleven terms). Status T1 given the named statements.
8. **Pointer, owned by Part X.** For every reading φ, PR_φ fails (filed §12(b)). Part I states it only as the consequence of targets 7 and the Parts that prove the named statements. The theorem itself, with its closing terms, is Part X's final target and is not owned twice. Its residue instance is PP §2.5 and is cited.

The named statements (not final targets of this part) are:

- the four inputs, written for every reading, with their hypotheses: (I1_φ) HD_φ; (I2_φ) given (PC), (OL), (SR) and (CS), PR_φ implies CP_φ; (I3_φ) given (SR) and (MS), CP_φ implies PA_φ; (I4_φ) CP_φ implies PB_φ;
- the seven classes, by PP §2.2.

`Suggested.lean` states targets 1–5 and 7. It restates under their names there only the supplier definitions those statements use (a roadmap file cannot import another). It has no sorry'd data.

## Suppliers

- **Earlier in the merge order (open roadmap pull requests):**
  - ArithmeticTensorPricesPartII (#6991, position 517) §8.1: the definitions and the dyadic inputs listed in D2.
  - PlanarPricesInPositiveCharacteristic (#7654, position 520): §2.1 (residue reading), §2.2 (port-map vocabulary and the seven classes), §2.4 (inputs at m), §2.5 (failure at m). This roadmap goes after position 520.
- **On main, comparison only:** PlanarMaps §1.1 (combinatorial maps); LaplacianSpectraAndSpanningTrees §11.3 (minors).
- **Designs and targets on the board, to precede if cited (D5):**
  - BooleanCircuitsAndBitArithmetic (#41163) §§1(c), 7(b);
  - LocalCertificationOfGraphProperties (#40836, needs references) §§1(c), (e), (f) and 12;
  - EdgeSeparatorsOfMinorSparseGraphs (#41036) §1, comparison.
- **Mathlib, all confirmed at the pin:**
  - `ZMod`, `AddCircle` with `AddCircle.norm_eq`;
  - `Int.testBit`, `Nat.clog`;
  - `Multiset`, `finsum`, `finprod`;
  - ℚ-linear maps (`LinearMap`), `Filter.atTop`.
- **Tau Ceti:** nothing found at the pin (no port maps, soups, patch rule or derivations).

## Consumers

- **Parts II–X of this roadmap**, which cite Part I by section:
  - II: discs, (OL) and (SR);
  - III: local certificates, (NS), (PC) and (CS);
  - IV: the calculus of the bit language and slabs;
  - V: the host diagonal (I1_φ);
  - VI: crossing implies patch, dyadic, AP2 §8.1(b);
  - VII: grammars;
  - VIII: (I2_φ);
  - IX: (GA), (MS) and (I3_φ);
  - X: (I4_φ) and the unconditional theorem.
- **AP2 §8.1 and PP §§2.2 and 2.4.** These state the inputs and classes with locators or outlines; the Parts write their complete routes, organised by Part I. Under the alternative in Risks 2 they would cite Part I instead.
- **Downstream (from the filing).**
  - DivisorClassesOnSurfacesOverFiniteFields (#40552), through PP §6.3.
  - RankTestsAndBlockApproximation, through PP §6.4(c).
  - The roadmaps the filing reaches dyadically through ArithmeticTensorProductFormula.

  PP's Conventions ("Two routes") note that PP §3.3 and everything after it also hold through a second route that avoids the diagonal argument. Only PP §2.5 needs it. So these end goals do not rest on this roadmap alone.

## Sources

Both sources are recorded in `packages/NoPatchRuleByDiagonalization/sources.toml`, fetched through the sources service and certified (licence class author-page, the publisher's own public repository, Apache-2.0). No text is missing, and no `needs-references.toml` is written.

- `OAI26lib`: the collection's Lean development, openai/math at commit 25d68c0, folder lean/OAI, chiefly NumberTheory/Transcendence/Tensor/Diagonal and AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/NoPatch.lean. It is machine-written and unrefereed, read as text, and cited only as locators of forms, by module and declaration.
- `OAI26`: OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, November 24, 2026 edition, §16 "A diagonal argument on the external wires" (begins p. 77). Comparison only, for filed §13: its diagonal (spectral flats over a finite field, tensors on external wire ends) is not this one.
- Roadmaps cited:
  - ArithmeticTensorPricesPartII §8.1;
  - PlanarPricesInPositiveCharacteristic §§2.1, 2.2, 2.4, 2.5 (and §§3.2, 3.3 in comparisons);
  - PlanarMaps §1.1;
  - LaplacianSpectraAndSpanningTrees §11.3;
  - BooleanCircuitsAndBitArithmetic, LocalCertificationOfGraphProperties and EdgeSeparatorsOfMinorSparseGraphs, as in D5.
- Not cited: the two further write-ups that the Lean docstrings name. Neither is in the repository's catalogue, and no statement here needs them.

## Risks

1. **Second home for AP2 §8.1 and PP Layer 2.** Most of the filed text (§§3–7 and 9–12 in their dyadic and residue forms) restates sections of two open pull requests, and a review will flag every restated definition. The design must cite them and own only what D3 lists. If AP2 or PP drops or renumbers §8.1 or §§2.1–2.5 while this design is in progress, the citations must follow; run `roadmaps overlaps` before submitting.
2. **Direction of supply.**
   - AP2 §8.1 states its inputs (a)–(e) with locators only, and PP states §§2.2 and 2.4 with outlines; their complete routes are planned in this family, which comes later. The README citation graph has no cycle (this family cites AP2 and PP, never the reverse). But AP2's headline `not_crossingRule` and PP §2.5 can only be formalised after the Parts are.
   - The alternative is to move ownership of the diagonal argument into this family, placed before AP2 (position 517), and have AP2 §8.1 and PP Layer 2 cite it. It matches the filing's remark that they "could cite" Part I. It would take revisions of #6991 and #7654, and Part VI would then need SpectralPointsOfPlacedTensors §9.1 and ArithmeticTensorPrices §§3.1 and 5.1 to precede it. That is a decision for the maintainers, not for this design.
3. **General suppliers not in the merge order.** BooleanCircuitsAndBitArithmetic, LocalCertificationOfGraphProperties (still waiting on references) and EdgeSeparatorsOfMinorSparseGraphs are designs or targets. Citing one before it is ordered ahead of this roadmap would break the supply rule, so the design either waits for the order or uses comparisons.
4. **`Suggested.lean` size.** Target 7 needs PR_φ, which needs patches, pieces, the area identity, local rules, partition functions and expansions. Its hypotheses need hosts, soups, smallness, fastness, derivability, presentations, emissions, kits, cost gates, panels, slabs and compressions, and the classes need certificates and cuts. All of it must be restated as simple definitions with no sorry'd data, so elaboration cost and fidelity to AP2's and PP's wording are the main formalisation risks. The constants (10^5000 and the like) are natural-number literals and must stay unevaluated.
5. **Source quality.** The Lean development is machine-written, unrefereed and not pinned; only the commit fixes it. The filed text notes that a Lean header calls the (CS) constant "polynomial", although the term gives K = 1025^(32768a)·(8a + 1). The threshold of (I2_φ) is not explicit. Nothing in this part depends on unrefereed claims beyond what the cited sections already accept.
