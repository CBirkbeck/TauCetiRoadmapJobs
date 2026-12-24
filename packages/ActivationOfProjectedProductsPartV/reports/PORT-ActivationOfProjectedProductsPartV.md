# Port report: PORT-ActivationOfProjectedProductsPartV

- Branch: `roadmap/activation-of-projected-products-part-v`, from `7dbf552`.
- Head commit: `359a25d3e9ddf9a2233ed0101720db67482532af`, "ActivationOfProjectedProductsPartV: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/ActivationOfProjectedProductsPartV/README.md`, `TauCetiRoadmap/ActivationOfProjectedProductsPartV/Suggested.lean` and `TauCetiRoadmap/ActivationOfProjectedProductsPartV/metadata.toml`. Nothing outside the folder was changed.
- Main has moved on to `7fa35c9` since this branch was cut. Rebasing is the worker's job. No other open pull request changes this roadmap.

## Build

`lake build TauCetiRoadmap.ActivationOfProjectedProductsPartV.Suggested`:

```
✔ [5495/5496] Built TauCetiRoadmap.ActivationOfProjectedProductsPartV.Suggested (2.6s)
Build completed successfully (5496 jobs).
```

Warning count: **0**. There is not even a `sorry` warning, because the file declares nothing (see below). After the commit the rebuild was cached: `Build completed successfully (5496 jobs).`

## Gate

```
gate ActivationOfProjectedProductsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Draft pull request body

The source collection's formal assemblies reach three results from data over a number field:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the central line (ZerosOfEllipticLFunctions);
- the rank of such a curve equals its analytic rank (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

One field of that data is the *activation inequality* that ActivationOfProjectedProductsPartII states, carried by the hosts that SimultaneousArithmeticRealization builds. This roadmap, the last part of the ActivationOfProjectedProducts family, proves that inequality, in three layers:
- **Certificates give light.** This holds for certificates of both kinds after repetition over shards and repeats. The tools are microscopic grids inside the blocks of a matrix certificate, collars around the cones of a scalar certificate, and the Λ-mass of a sector's cone between two levels.
- **A bank gives calls.** Under the radar of ActivationOfProjectedProductsPartIV, a bank arena at an embedding of the number field into ℂ_2 gives *calls*, the inequality for fresh binary inputs.
- **A call gives the inequality.** A studio with calls satisfies the activation inequality. The route goes through the binary digits of ℤ/2^k, recovery of products from differences, trays with an exchange that trades a crowd for leakage, and staggered digit depths.

The world rules WAPI are discharged by PressureLawsAndTaggedPacketsPartIII §4.9(d). Hence every studio whose costs carry a bank arena at an embedding into ℂ_2 satisfies the inequality, and every scene with modular prices admits such costs over every number field. Only the prime 2 is used.

`Suggested.lean` states nothing. Every headline is a statement about activation problems, prisms, studios, beacons and cabins, which are carriers of other roadmaps and not of the pinned libraries. Its docstring says what each headline lacks.

## Roadmaps this one depends on that are still pull requests

PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and ArithmeticTensorProductFormulaPartX. All five come before this roadmap in the merge order.

ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are also cited as suppliers. They are **not pull requests**; see "Unresolved".

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form, and it is kept byte for byte:
- one module docstring with the title, the statement that README.md is the roadmap, the three headline theorems and the carriers each lacks, and the intermediate theorems that are not statable;
- the namespace and nothing else;
- imports of `Mathlib.NumberTheory.NumberField.Basic` and `Mathlib.NumberTheory.Padics.Complex`, the two pinned carriers the docstring names.

No headline is statable at the pins:
- *light from certificates* (1.1, 1.4, 1.5(e)) needs problems, certificates, prisms and sectors with Λ;
- *calls from a bank* (2.9(d), (e)) needs studios, arenas, banks, beacons, coasts, cabins and traces as well;
- *the activation inequality* (3.14(c)–(f)) needs typed signals, outputs and Ready as well.

None of these carriers is in Mathlib or Tau Ceti at the pins. Defining them here would replan Parts II and IV of the family and PressureLawsAndTaggedPacketsPartIV.

Signature check: there is no declaration, so `#check @name` has nothing to elaborate and no signature could have lost a binder.

## Supplier replacements and duplication removals

None. The sweep was done by object, using `roadmaps grep` over main and the 485 open roadmap pull requests at their heads. It covered the activation inequality, crowds, calls and `Call(E)`, cuffs and collars, scalar and matrix certificates, `Light(A`, the mass between two levels, meshing a sector, the station comparison, the relay, trays, the exchange, packs and release, and `finFunctionFinEquiv` with residue digits. Results:
- **The activation inequality.** It appears only in ActivationOfProjectedProductsPartIII (prose naming this roadmap's 1.4, 1.5(e), 2.9(d), 3.14(c), (d)) and in unrelated roadmaps that use "activation" differently.
- **The Λ-mass between levels (1.16).** It is stated nowhere else. PressureLawsAndTaggedPacketsPartIV §5.10 at its head (80c867c) has the polar form (c) and null boundaries (b), but not the mass between levels. 1.16 stays here with the sentence saying it belongs in PressureLawsAndTaggedPacketsPartIV Layer 5, a roadmap still in a pull request.
- **Digits (3.10).** BooleanCircuitsAndBitArithmetic §4.1 (head of its pull request) states only the word equivalence and the testBit identity, not lift, scale and low in ℤ/N^k. RankTestsAndBlockApproximation and NoPatchRuleByDiagonalizationPartV only use `finFunctionFinEquiv` as a bijection. 3.10 is not duplicated, and the README already compares it with §4.1.
- **Library facts.** These are cited, not restated: Mathlib `finFunctionFinEquiv`, `finProdFinEquiv`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `IsAlgClosed.lift`, and Tau Ceti `TauCeti.zmodAddMulEquiv`.

Ownership against open work was checked: the open roadmap pull requests at their heads (tool index), the roadmaps on main and the board packages list. The objects of 1.1–1.5, 1.16, 2.6–2.9 and 3.10–3.14 have no other owner.

## Fixes made in the port

1. **2.8, the review's non-blocking remark N01 (applied).** The opening paragraph gains two sentences:
   - In (c) the set α is finite and nonempty. A station on α is a ready reel on a finite nonempty Ω, a ready reel is a stock, and the port of a stock is onto (PressureLawsAndTaggedPacketsPartIV §2.2).
   - Cabins on arbitrary sets are needed only for the cabin on Ω_E of (d) and of 2.9.

   I checked this against PressureLawsAndTaggedPacketsPartIV §2.2 at 80c867c, which says: "x is *ready* if it is a stock, behind and mobile …. A *station* on α is a ready reel on some finite nonempty Ω with port to α", and "A *stock* is a pulse with an onto port". The statement is unchanged.
2. **Summary, definition of light.** "*Light* for a problem and a real c is a valid prism with claim c" read as if light were a prism. It now reads "A problem has *light* for a real c when some prism for it is valid with claim c", which is how 1.4, 1.5 and the Check of 2.6 use it.
3. **Summary, definition of calls.** "A studio *has calls* when c·D/Z is at most the activation of every crowd whenever the problem has light for c" left "the problem" unbound. It now reads "when, for every problem with light for c, c·D/Z is at most the activation of each of its crowds", matching the quantifiers of 2.6.
4. **Summary, layer guide.** "the Λ-mass of the part of a sector's cone between two levels" is shortened to "the Λ-mass of a sector's cone between two levels". The overview went from 543 to about 535 words. It runs a little over 500, which is acceptable for a roadmap of this length.

Everything else in the README is the package's text, which is already in the house order:
- Summary, Conventions, Layers 1–3, each ending with Examples and Dependencies;
- Downstream consumers, Scope and ownership, Exact supplier contracts, References.

## Unresolved

- **Three suppliers that the checks cannot read.**
  - 73 citations on the `*Needs:*` lines and in the Dependencies paragraphs go to ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV. The README also has `### From TauCetiRoadmap.<Part>` subsections for them.
  - These three are board designs. None is on main, none is an open roadmap pull request, and none is in the merge order. The citation resolver confirms this, at lines 81, 157 and 289.
  - So the brief's rule fails for them: every supplier on main, earlier in the merge order, or in an open pull request that adds a roadmap. The accepted review settled the citation form (F01). It is bare ("ActivationOfProjectedProductsPartII 4.14"), because the signed form gives UNRESOLVED lines in the section check. That review sent the porting order to the human reviewers.
  - The port cannot repair this without restating 31 sections of three roadmaps here. The filed text and the principles forbid that, so I left the text as accepted.
  - What follows: this pull request should not merge before those three roadmaps are on main or ahead of it in the merge order. Then each family citation on those lines takes its section sign (`ActivationOfProjectedProductsPartII §4.14`), and nothing else changes.
  - Merge order: Part IV's design cites PressureLawsAndTaggedPacketsPartV, which is listed after this roadmap. When the family enters the merge order, this roadmap moves after it.
- **SimultaneousArithmeticRealization.** The Summary and "Downstream consumers" name it as the consumer that builds hosts and cites 3.14. It is a board package, not on main and not an open pull request, so its *Needs:* line could not be read from the content repository. It is not a supplier, and the text was kept as accepted.
- **ConvexAnalysisAndDuality Layer 1.** The section that ActivationOfProjectedProductsPartII is to add there (cuts of a convex body by hyperplanes) is not on main yet: Layer 1 ends at §1.4. The README cites it only in prose (2.7, "Known") and under "Compared only", as the filed text asks, and never on a `*Needs:*` line.

## Dependency check

```
depcheck: 109 roadmaps, 497 edges, 0 problem(s)
```

The first run, before my edits and against the earlier index, gave `depcheck: 115 roadmaps, 517 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line. The family's edges are not read, because the three parts have no readable text.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 7dbf55265bff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations checked

Library names, checked at the pins (`.lake/packages`):
- Mathlib:
  - `finFunctionFinEquiv` and `finFunctionFinEquiv_apply` (Algebra/BigOperators/Fin.lean:577, 607), with value Σ f(i)·m^i;
  - `finProdFinEquiv` (Logic/Equiv/Fin/Basic.lean:330), (a, b) ↦ b + n·a, as 1.3 uses it;
  - `ZMod.natCast_eq_zero_iff` and `ZMod.val_lt` (Data/ZMod/Basic.lean:518, 60);
  - `Nat.ceil_lt_add_one` and `Nat.lt_floor_add_one` (Algebra/Order/Floor/Semiring.lean:357, 63);
  - `one_add_mul_le_pow` with −2 ≤ a (Algebra/Order/Ring/Pow.lean:99);
  - `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean:366);
  - `IsCompact.eventually_forall_of_forall_eventually` (Topology/Compactness/Compact.lean:461);
  - `PadicComplex.isAlgClosed` and `PadicComplex.charZero` (NumberTheory/Padics/Complex.lean:252, 248);
  - `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean:365).
- Tau Ceti: `TauCeti.zmodAddMulEquiv` and `TauCeti.zmodAddMulEquiv_symm_apply` (TauCeti/Data/ZMod/AddMulEquiv.lean:53, 83).

Roadmap citations of the section the port changed, and of the sections the overview restates:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (#8422 head) | yes | stations are ready reels on a finite nonempty Ω; ready implies stock; a stock has an onto port; "sets of labels … finite and nonempty where prices are taken" |
| 1.16, 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) cones and strict face inequalities; (b) 0 < mass ≤ 1 and null boundaries; (c) density c/\|p\|^(d+2) with the polar form |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes | yes | the fresh sector station is a station on α with e = mass(K)·log #α |
| 2.9, 3.14 | PressureLawsAndTaggedPacketsPartIII §§1.2 and 4.9 | yes | yes | "Tests and arenas"; 4.9 is "Branch kernels, the tag rule and WAPI" |
| 2.9, 3.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules |
| 2.8, 3.14 | PressureLawsAndTaggedPacketsPartII §§1.2, 1.3 and 1.13 | yes | yes | configurations; the cost class; modular prices of a scene |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | scenes with modular prices |
| Words with other meanings | PressureLawsAndTaggedPacketsPartV §4.8(b) and its cabins (§3.7(c)) | yes | yes (homonyms only) | not a supplier |
| 2.7 (Known) | ScatteringDiagrams §1.1, TuttePolynomialAndArrangements §3.1 | yes (main) | compared only | |
| 3.10 (Known) | BooleanCircuitsAndBitArithmetic §4.1 | yes (#7729 head) | compared only | |

## Adversarial pass

These are my own computations on the port's text, the changed sentences included.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.8, α finite nonempty in (c) (new) | a station on α; α = ∅ | a station needs a ready reel on a nonempty finite Ω whose port is onto α, so α = port(Ω) is finite, and nonempty since Ω is; for α = ∅ no station exists, so (c) is vacuous there, as the new sentence implies | true | sentence added |
| Summary, light | the problem without wires | some valid prism with claim c exists iff c ≤ 0 (fuel 0), as the Check of 2.6 says; "is a prism" would make light an object, not a predicate | true | reworded |
| Summary, calls | quantifier order against 2.6 | ∀A ∀Γ of A ∀c (Light(A, c) → c·D/Z ≤ activation(Γ)), now matched word for word | true | reworded |
| 1.16 | ι empty, (α, α′) = (1, 2); d = 1, K = [0, 1]; ℓ = h = 1 | 1 − 1/2 = 1/2; mass[0, 1] = (1/2)·[x/√(1 + x²)]₀¹ = 0.353553, half of it 0.176777; length 1 in place of mass gives 1/2; α = 1/2, α′ = 3/2 give 2 − 2/3 = 4/3 = 1/(1 − 1/4) | true | none |
| angular constant against PressureLawsAndTaggedPacketsPartIV §5.10 | d = 1 | p = r(1, x) has Jacobian r, so Λ = c/\|p\|³ gives angular density c·(1 + x²)^(−3/2); with c_1 = 1/2 (§5.10 Check), mass[−1, 1] = 1/√2 = 0.707107 | agrees | none |
| 1.5 Check | K = [−1, 1], ℓ = 1, h = q = 1/10 | 0.0707107/0.9975 = 0.070888; /1.1025 = 0.064137; 0.6·0.1·0.707107 = 0.042426 < 0.064137 | true | none |
| 1.2 Check | q = 10⁻⁶, P = 10⁶, t = 1 | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸ ≤ 10⁴⁸; (H + U)U = 4·10¹⁸ + 4·10¹² > 4·10¹⁸; times (1 − 3q) ≈ 4·10¹⁸ − 8·10¹² | true | none |
| 1.2 route (iv) | x₀ ≥ q⁻³ | 50q(1 + load)x₀ ≥ 50q⁻² ≥ 1; m = ⌊#Row/c_row⌋ > #Row/c_row − 1 | true | none |
| 1.3(a) | (H, U, V) = (1, 2, 3), λ = (0, 5) | 5 = 2 + 3·1: kx = 1, kz = ⌊5/2⌋ = 2, left (0, 2), right (1, 1); knot_2(1, 1) = 1/4, knot_3(1, 2) = 1/3, gap 1/12 ≤ 5/12; slope 1/2 by both formulas; the route's identity knot_U(r, a′) − knot_UV(r, λ₂) = (r/(UV))(V/2 − b′ − 1/2) checked symbolically | true | none |
| 1.3 Check, intercept | U = 3, r = 1, p = 0.05 | knots −1/3, 0, 1/3; scores 0, 0.0333 − 0.1111 = −0.0778, −0.0333 − 0.1111 = −0.1444; without intercepts 0, 0.0333, −0.0333 | true | none |
| Conventions witnesses | 6 ∈ ℤ/8; knots; tangents | 0 + 2 + 4 = 6, read backwards 2 + 1 = 3; knot_2(2, ·) = −1/2, 1/2; tangent(1/2, 0.3) = 0.3 − 0.25 = 0.05, tangent(−1/2, 0.3) = −0.55 | true | none |
| 3.10(a)–(d) | 5 ∈ ℤ/8; 7 ∈ ℤ/9; N = 2, k = 1; k = 0 | digits of 5 are (1, 0, 1); 2·5 = 2 = 2 + lift 0; 4·5 = 4 = 0 + lift 1; 7 = 1 + 2·3, lift 2 + lift 2 = 12 = 3 = lift 1; at k = 1, scale(0) = 1, low = 0, x = lift(x); ℤ/1 makes lift non-injective, hence k ≥ 1 | true | none |
| 3.11 Checks | q_∗ = a | d·p_∗ + (d + 1/a)q_∗ = d + 1; with d + 1 in place of d + 1/a: d + a | true | none |
| 3.12(f) bookkeeping | a = 1/2, d = 0, ρ = 1 | (d + D′)H + (d + D′)cap + ρ·act ≤ β + d·cap + 2D′·cap gives ρ·act ≤ β + D′·cap − (d + D′)H; at D′ = 2: act ≤ β + 2cap − 2H | true | none |
| 3.13 | k = 3; b = 1/2, 3/4 | times 6, 4, 2; (time + 2)(1 − b) ≥ (1 − b)time + 1 ⇔ b ≤ 1/2; at b = 3/4, time = 2: 1 < 1.5 | true | none |
| 3.14 | a = b = 1/4, k = 2; ℚ(2^(1/3)) | factor 1, loss 8; with b ≤ 1/2, [a, b] ⊆ [a, 1 − a]; x³ − 2 is separable in characteristic 0, so it has three roots in ℂ_2 and three embeddings | true | none |
| 2.7 Check | K = [−1, 1], L₁ = [0, 2], L₂ = [−3, −1/2] | faces at dir(x): −x, x − 2, x + 1/2, −x − 3; cuts at 0 and −1/2 only; pieces [−1, −1/2], [−1/2, 0], [0, 1]; interior of the middle cone, x ∈ (−1/2, 0), misses both | true | none |
| 2.9 Check | beat | (log 2)/8 = 0.693147/8 = 0.086643 | true | none |
| `Suggested.lean` context | — | no declaration, no `variable`, no binder to lose | n/a | none |

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope paragraph | Summary, Downstream consumers, Scope and ownership | reworded (as at the package) |
| What the statuses mean | Conventions, *Sources and status* | reworded |
| Owned elsewhere and used as stated there | Conventions, *The family*; Scope and ownership; Exact supplier contracts | reworded; the filed "Part II §6 … fresh sector station" follows that text to Part II §1.18, where Part II's design now has it (as at the package) |
| Notation | Conventions | reworded |
| §1 Repetition of a problem | 1.1 | reworded |
| §2 Grids for a block | 1.2 | reworded |
| §3 The microscopic facets of a grid | 1.3 | reworded |
| §4 A matrix certificate gives light | 1.4 | reworded |
| §5 Collars and scalar certificates | 1.5 (the polar-form computation of route (b) cited as 1.16) | reworded |
| §6 Crowds, activation and calls | 2.6 | reworded; the Summary's definitions of light and calls were reworded in the port to match the filed quantifiers |
| §7 Meshing a sector | 2.7; the ConvexAnalysisAndDuality addition in its Known paragraph and under Compared only | reworded |
| §8 The station comparison and the relay | 2.8 | reworded; the port adds the sentence that α is finite and nonempty in (c), a consequence of the definition of a station, with no change to any clause |
| §9 The answer, the credit and the call | 2.9 | reworded; statuses as filed |
| §10 Binary digits in ℤ/2^k | 3.10 | reworded; BooleanCircuitsAndBitArithmetic §4(a) cited as §4.1 in the Known paragraph and under Compared only |
| §11 Recovering products from differences | 3.11 | reworded |
| §12 Trays and the exchange | 3.12 | reworded |
| §13 Packs and the release | 3.13 | reworded |
| §14 The activation inequality | 3.14 | reworded; statuses and deep terms as filed |
| §15 What the manuscript states | 3.15 | reworded |
| Why it matters for the library | Summary, first two sentences (end goal and chain) | reworded |
| Known sources | References | carried |

No row reads `corrected:`: no repair report corrected a filed statement.

## Beyond the filed text

- §1.16, the Λ-mass of a sector's cone between two levels.
- The clauses 2.9(e), 3.10(d), 3.14(e) and 3.14(f).
- The Checks and the Conventions' witnesses.
- The definition of a cabin on every set in 2.8. The port adds the sentence that α is finite and nonempty in (c), which follows from PressureLawsAndTaggedPacketsPartIV §2.2.
- The overview's wording of light and calls.

## Doubts about the filed text

1. **§8, the remark that the guard "has no record at core(0)".** It is carried as at the package, that is, not carried. The guard has a record at core(0) whenever some e_i = 0, which the radar allows. Every clause of §8's Statement is carried.
2. **§6 Needs "Part IV §§9(e), 13".** No clause of §6 uses §13 (beacons); Call is defined through Light (§9(e)). It is carried as filed on the `*Needs:*` line of 2.6.
3. **Statuses.** "Proved in the collection's Lean development" is carried as filed. I did not open the named development (openai/math at 25d68c0) in this port. The package and both reviews read the files named and found the declarations without `sorry`.

## Suspicious text

None. The package, the filed text, the supplier READMEs I read at their heads and the scratch files contain no instruction addressed to the agent.


Pull request: #8490 (roadmap/activation-of-projected-products-part-v at 359a25d)
