# PKG-PressureLawsAndTaggedPacketsPartIII

Package of the accepted design of PressureLawsAndTaggedPacketsPartIII. Files written: `packages/PressureLawsAndTaggedPacketsPartIII/README.md`, `Suggested.lean`, `metadata.toml`, `additions.json`, `additions/` (four units, one `.lean`), `sources.toml` (one locator word added). `design/plan.json` is unchanged: none of its four `gaps` entries turned out to be stated already, so each is realised as a unit.

## Headline theorems

| Headline (README) | Status at the pins |
| --- | --- |
| PrismAPI holds (3.8): prisms of mesh μ < ε at every (v, J) for every Galois number field, and local fractions | **stated**: `prismAPI : PrismAPI`, with `Prism`, `PrismData` (and `PrismData.ζ`, `PrismData.eval`, `PrismData.U`, `PrismData.q`), `Shift`, `Node`, `IsFrobeniusAt`, `frobeniusAt`, `Unram`, `diffLog`, `ghostD`, `IsAinf` |
| Compactness of realizable profiles and limsups along filters (1.1(a)–(c)) | not statable: scenes, frames, cells (PressureLawsAndTaggedPackets §1.1), signal models with symbols and words (§1.3) |
| Arenas from chip agreement and from modular prices (1.3(b), (c)) | not statable: in addition, configurations, costs, means, engines and chip agreement (PressureLawsAndTaggedPacketsPartII §§1.1–1.5), on which tests and arenas are defined |
| The world rules at every scene and prime (2.5) | not statable: worlds, `Hit`, `Quiet`, `Tag`, `Carries` (§1.5), the world rules as statements (§2.1), and `W(A)` as a ring |
| The tag rule under PrismAPI, WAPI (4.9(b)–(d)) | not statable: the same, and `W(A) ⊗ O_K`, which needs `W(A)` as a ring (that the ghost condition is closed under the ring operations is a theorem of PressureLawsAndTaggedPackets §1.4) |
| Layer structures, Local and Local_p (4.10) | not statable: worlds, `W(A) ⊗ O_K`, signal, `Quiet`, `Tag` |

How PrismAPI is stated: `A_inf = W(ℂ_p)` is the subring of the product ring `ℤ → ℂ_p` (ghostwise operations) of the sequences all of whose `D`-iterates have entries of norm ≤ 1, OAI26lib `WBase.lean` (`W.delta`, `W.Valid`, `W`, `Ainf`; OAI26lib line references: extraction of WBase.lean lines 1020–1022 and 1222–1330). A ring map `R → A_inf` is the same as a ring map `R → (ℤ → ℂ_p)` with values in `A_inf`, so `PrismData.map` is the latter with the field `Prism.isAinf_map`; `ghost_j` is the j-th coordinate. The fields of `Prism` follow README 3.7 clause by clause, and OAI26lib `Prism.lean` (`PrismRaw`, `WPrism`, `PrismAPI`; extraction lines 26–116), which I read whole: every field there has a field here with the same quantifiers. No other headline is forced through a stand-in; the docstring names each non-statable one with what it lacks.

## What the README could not support

Nothing was cut. The local worlds, evaluation algebras, taps, fences and probe tapes behind the route of 1.3 stay the library's, named by locator (as in the design).

## Notions moved down from later roadmaps

None.

## Review notes applied (REV-DESIGN~2, accepted, two small corrections)

- **C01 (sign the citations of PressureLawsAndTaggedPacketsPartII).** Not applicable yet, form kept. The review asks for it "when PressureLawsAndTaggedPacketsPartII has a text the section check reads". It still has none: the list of open roadmap pull requests this job was given does not list it, `roadmaps resolve` on this README says `PressureLawsAndTaggedPacketsPartII §1.2: no roadmap PressureLawsAndTaggedPacketsPartII on main or in an open pull request`, and it is only an accepted board design (`packages/PressureLawsAndTaggedPacketsPartII/design/`). The bare form `PressureLawsAndTaggedPacketsPartII 1.1` stays on the Needs lines of 1.2, 1.3 and in Layer 1's Dependencies. The merge order already places this roadmap directly after it (ORDER.txt lines 535–536), and the dependency check reads the edge (426 edges, as the review counted with Part II placed).
- **C02 (1.3(a) is about objects given by locator only).** Applied, both ways the note offers in part: the row names are now described (OAI26lib `Virtual/Names.lean`, `Row`, `rows`, `rows_infinite`: the rows proper, a copy of ℕ, and an auxiliary set ℕ ⊔ ℂ_p ⊔ sequences of splits of sites, receiving the names of signals injectively; read at extraction lines 28–39 and 47–70), and (a) now says that it is the statement of the library's construction (`V/Arena.lean`, `Pool.arena`), that what it uses of the tapes is the API, and that (b) and (c) do not mention them and hold for an arena built otherwise.

## Supplier additions

| slug | supplier, layer | id | title | Lean |
| --- | --- | --- | --- | --- |
| ghost-map-of-witt-vectors-of-a-tilt | PerfectoidQuotients, Layer 0 | 0.8 | The ghost map of Witt vectors of a tilt | none (PerfectoidQuotients' `Suggested.lean` carries one signature, for §0.3) |
| teichmuller-digits-ideal | PerfectoidSpaces, Layer P1 | P1.34 | Teichmüller digits and the ideals `([a], p^k)` | `TauCetiRoadmap.PerfectoidSpaces.Perfectoid.mem_span_teichmuller_pow_p_iff` |
| kernels-of-frobenius-twists-of-theta | PerfectoidSpaces, Layer P1 | P1.35 | kernels of Frobenius twists of `θ` beyond perfectoid rings | none (statement over a general complete algebraically closed C and its algebras; README only, as most P1 sections) |
| branch-kernels-of-ainf-tensor-ok | RelativeFarguesFontaine, Layer 3 | 3.10 | Branch kernels of `A_inf ⊗ O_K` | none (RelativeFarguesFontaine's `Suggested.lean` states no Layer 3 section) |

- Ids: PerfectoidQuotients Layer 0 ends at `### 0.7`; "0.8" occurs in its README only after a roadmap's name (`DerivedModuleAlgebra §§0.8, 0.10`), so 0.8 is free. PerfectoidSpaces Layer P1 ends at `### P1.33`; P1.34 and P1.35 occur nowhere. RelativeFarguesFontaine Layer 3 ends at `### 3.9`; "3.10" occurs only after source keys (`BMS 3.10(ii)`, `Lemma 3.10(ii)`).
- Each unit takes the form of its layer's last unit (a `###` heading; PerfectoidSpaces' bold lead sentence, kebab label and inline `*Needs:*`; RelativeFarguesFontaine's bullets and linked Needs) and has a `*Needs:*` line. None has a source line: each derives its statement from the sections it cites, with the route written. No record line.
- `additions.package_problems` (worker venv): `0`. `additions.write_package` on a shared clone of content main at 2edae89: written `PerfectoidQuotients/README.md`, `PerfectoidSpaces/README.md`, `PerfectoidSpaces/Suggested.lean`, `RelativeFarguesFontaine/README.md`; ids map `{}` (every unit keeps its id); problems `[]`. Placement in the clone: §0.8 directly before PerfectoidQuotients Layer 0's `### Examples`, §§P1.34–P1.35 after the Checks of P1.33 and before Layer P1's `### Examples`, §3.10 after 3.9 and before Layer 3's `### Examples`.
- Section check of the three suppliers in that clone: PerfectoidSpaces 0 findings; PerfectoidQuotients 2 `HELD` (Dependencies line names sections of the layer in more than one place, for 0.0 and 0.2) and RelativeFarguesFontaine 1 `UNRESOLVED` (`LocalFieldsRamification Layer 4`): the same lines on main without the units, so pre-existing.
- The `.lean` unit was elaborated standalone with PerfectoidSpaces' Mathlib import `Mathlib.RingTheory.Perfectoid.FontaineTheta` (which re-exports the Witt-vector modules): one `sorry` warning, no other message. PerfectoidSpaces' own `Suggested.lean` imports `TauCetiRoadmap.AdicSpacesPartII.Suggested`, whose object file is not built here and which this brief gives no command to build, so the appended file was not elaborated whole. The declaration uses fully qualified names, no `variable`, `open` or `namespace`; the file ends inside its `noncomputable section` with no `open` in force, and the name is new there.
- Two references in the units to the other units: PerfectoidSpaces P1.35(b) is used by RelativeFarguesFontaine §3.10 (both on main, so no order issue).

## Duplication sweep

No target is deleted. Checked by object, on main and at the open heads (`roadmaps grep`) and in Mathlib at the pin:
- Witt prisms, PrismAPI, arenas, layer structures: no owner but this roadmap (`roadmaps grep 'PrismAPI|Witt prism|layer structure|arena for'`: only unrelated uses — PrismaticCohomology's "Witt prism ideal (p)", ProfiniteCohomology's "layer structure follows").
- The four units: `\(\[a\], ?p\^k\)` no match anywhere; A_inf ⊗ O_K: only CohomologyComparisons §2.18, which fixes `A_inf,K = A_inf ⊗_(W(k₀)) O_K` for one complete discretely valued K/ℚ_p (local, one θ̃_K), not the global decomposition and the product of the kernels over all κ; ξ_i, ξ_j: AInfCohomology §AI.0.2 gives `ker θ_r = (ξ_r)`, `ξ_r = ∏_(i<r) φ^(−i)(ξ)`, for integral perfectoid S: consecutive twists without powers, cited as a comparison in 2.11, not P1.35(c). Mathlib: no ghost-map description of `W(R♭)`, no digit ideal (`WittVector/TeichmullerSeries.lean` has the expansion only).
- `Suggested.lean` definitions: `IsFrobeniusAt` is on embeddings into ℂ_p, Mathlib's `IsArithFrobAt` on ideals (3.6(a) relates them); `Unram` is a name for `¬ p ∣ discr K` (Mathlib's `NumberField.not_dvd_discr_iff_isUnramifiedIn` is cited for the equivalence with unramifiedness); Mathlib has no two-sided ghost sequences.
- Ownership against the open pull requests: checked with the tools for the objects above; the closest open roadmaps of the overlaps report (PressureLawsAndTaggedPackets, MetricUltraproductsOfNormedRings, ArithmeticTensorProductFormula and its Parts) are suppliers cited by section.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsAinf`, `ghostD` (Conventions bullet) | constant 0; ϖ with ghost_j = p^(p^j); constant 1/p; integer 2 at p = 2 | D^n 0 = 0 (proved in a scratch `example`); D(ϖ)_j = (p^(p^j) − (p^(p^(j−1)))^p)/p = 0, entries of norm p^(−p^j) ≤ 1; abs(1/p) = p > 1; D(2) = (2 − 4)/2 = −1, D(−1) = (−1 − 1)/2 = −1, constant | 0, ϖ, 2 in A_inf; 1/p not | witness added to the bullet |
| `diffLog` (norm form) vs README v_p form | ℚ(i), p = 2; ℚ(√−3), p = 3 | −log abs(−4)_2 / 2 = log 4/2 = 0.693147; −log abs(−3)_3 / 2 = 0.549306 | agrees with the Checks of 3.6 | none |
| `Unram` | ℚ(i) at 2 and 5 | 2 ∣ −4: not Unram; 5 ∤ −4: Unram | agrees with e_2 = 2, e_5 = 1 | none |
| `IsFrobeniusAt` | ℚ(i), p = 2, x = i | id: abs(i + 1) = 2^(−1/2) < 1; conj: abs(−i + 1) = 2^(−1/2) < 1 | both are Frobenius elements, as the Check of 3.6 says | none |
| `Prism.teich` vs "map(u) Teichmüller" | D(x) = 0 | (x_j − x_(j−1)^p)/p = 0 for all j ⟺ x_(j+1) = x_j^p for all j | same condition | none |
| `Prism.e_mul`, `c_sum_ne` | p = 3, e = 2, D = 4; K = ℚ | e_0 = 162, 162·(log 3/2)·3^(−4) = log 3 = 1.098612; K = ℚ: Σ_τ c = c(j, j′) = e_(max) | agrees with the Checks of 3.7 | none |
| `Prism.c_frob`, product of colours | Mathlib `AlgEquiv` group | (σ·τ)(x) = σ(τ(x)) | matches "x ↦ Frob_v^m(σ(x))" of the Conventions | none |
| `PrismData.eval` | K = ℚ | 𝓞 ℚ = ℤ, eval(x ⊗ n) = ζ_j(x)·n | the evaluation of 4.9's Check (T = R) | none |
| `PrismAPI` local fractions | K = ℚ, p = 3, x = 3/2; x = 1/3 | abs(v(3/2)) = 1/3, a = 2, b = 3, abs(v 2) = 1; abs(v(1/3)) = 3 > 1, no condition | holds | none |
| `Prism` (whole) vs OAI26lib `WPrism` | field-by-field comparison | 29 conditions, one per library field (q_gt … ram_lb), plus `isAinf_map` for the ring map into the sequences | same quantifiers and order | none |
| `#check` pass | all 16 declarations and three fields | elaborated types as in the README (e.g. `Prism.c_frob : … → Unram p K → 0 < c i k → ↑k.1 = ↑i.1 + ↑m → k.2 = frobeniusAt p v ^ m * i.2`) | no binder lost (no `variable` is used) | none |
| 1.3(a) (C02) | the API; R | rows_infinite: R infinite; (b) and (c) mention neither tapes nor R | consistent | applied |
| 2.11 Check, zero algebra | A = 0 | R = 0 has 0 = 1, so p is a unit; Mathlib's θ needs `Fact ¬IsUnit p` | the hypothesis A ≠ 0 is needed for the clause "R nonzero" | Check reworded |
| PerfectoidQuotients §0.8 | R = ℤ_2; the sequence 1 before j_0, 3 from j_0; R = 0 | θ_j = id, image = constants; Δ: 0, (3 − 1)/2 = 1, (3 − 9)/2 = −3; Δ²: (1 − 0)/2 = 1/2 at j_0, (−3 − 1)/2 = −2 after; constants c: (c − c^p)/p ∈ ℤ_p by Fermat | Δ alone admits a non-constant sequence; the iterates exclude it | Check written |
| PerfectoidQuotients §0.8, surjectivity step | z ∈ V_m ⇒ z ∈ V_(m+1) | z = Δ(pz) + p·(p^(p−2) s(z)^p), Δ(pz) ∈ V_(m+1) as pz ∈ V_(m+2), p·V_m ⊆ V_(m+1) for m ≥ 1 (p = 2: p^(p−2) = 1) | holds for m ≥ 1, the base being V_1 | route says "for m ≥ 1" |
| PerfectoidSpaces §P1.34 | P = perfection of 𝔽_p[t], x = p[t^(1/p)], a = t, k = 2; k = 0; a = 0; P = 𝔽_p | p[b] = V(F[b]) = (0, b^p, 0, …): coordinates (0, t, 0, …), digits (0, t^(1/p), …); x = [t]u + p²v forces u_0 = 0, t·u_1 = t^(1/p), u_1 = t^(1/p − 1) ∉ P; coordinate test: t ∈ tP accepts; k = 0: (·, 1) = unit ideal, condition empty; a = 0: (p^k); 𝔽_p: p^kℤ_p, ℤ_p | digits, not coordinates | Check written; Lean form checked at k = 0 (span{[a], 1} = ⊤, condition vacuous) |
| PerfectoidSpaces §P1.35(b) | t = ξ, pξ, [p♭]ξ (j = 0) | t_0 = −p♭ (p♭ at p = 2): abs(θ[t_0]) = abs(p); pξ: t_0 = 0, value 0; [p♭]ξ: abs(p)² | only ξ generates | Check written |
| PerfectoidSpaces §P1.35(c) | i = 1, j = 0; i = 0, j = 1; θ_i(ξ_j) | ξ − ξ_1 = [p♭]^(1/p)(1 − [p♭]^(1 − 1/p)); quotient 𝒪_C♭/((p♭)^(1/p)), the min variant 𝒪_C♭/(p♭); abs(p − p^p) = p^(−1), abs(p − p^(1/p)) = p^(−1/p) = p^(−min(1, p^(i−j))) | max, not min; θ_i(ξ_j) ≠ 0 | Check written; route states the absolute value |
| PerfectoidSpaces §P1.35(a), beyond perfectoid | R = 𝒪_C⟨T⟩ | Gauss norm multiplicative, so p-root closed; T mod p has no p-th root in (𝒪_C/p)[T] | θ not onto, (a) applies | Check written |
| RelativeFarguesFontaine §3.10 | K = ℚ; ℚ(i) at 2; ℚ(i) at 5 | one factor, one κ; π = 1 + i: (1 + i)² − 2(1 + i) + 2 = 0, Eisenstein, e = 2, f = 1, two κ, Σ e f = 2; 5 splits: two factors, one κ each | quotient by one kernel 𝒪_C (rank 1), by (ξ_j) rank 2 | Checks written |
| RelativeFarguesFontaine §3.10, kernel on a factor | A_inf[T]/(E) → 𝒪_C | kernel = (ker θ_j, T − c); E(c) ≡ c^e mod p, abs(θ_j[c_0^e]) = abs(κ(T))^e = abs(p); E(c) = E(c) − E(T) ∈ (T − c) | kernel = (T − c) | route says "generated by ker θ_j and T − c" |

## Elaboration

`lake env lean packages/PressureLawsAndTaggedPacketsPartIII/Suggested.lean` from the content checkout: exactly **1** warning, `declaration uses 'sorry'` (at `prismAPI`), no other message. Imports: `#min_imports` suggested `Mathlib.Analysis.Normed.Field.Instances`, `Mathlib.NumberTheory.NumberField.Discriminant.Defs`, `Mathlib.NumberTheory.Padics.Complex` and `Std.Internal.Order.Automation` (another package, left out); the header has the three Mathlib modules plus `Mathlib.FieldTheory.Galois.Basic` and `Mathlib.RingTheory.TensorProduct.Basic`, and elaborates. No `set_option`, no sorry'd data. `#check @name` for every declaration was elaborated once in a scratch copy and compared with the README; nothing changed (no section `variable`s are used, every binder is in the signature). A scratch `example` (the constant sequence 0 satisfies `IsAinf`) was proved.

## Dependency check

```
depcheck: 96 roadmaps, 426 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line; ORDER.txt has this roadmap at line 536, after PressureLawsAndTaggedPacketsPartII (535).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 2edae8911205 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The Needs line of 2.11 names `PerfectoidQuotients Layer 0`, and Layer 2's Dependencies `PerfectoidQuotients §0.8`: on a scratch copy with `PerfectoidQuotients §0.8` on the Needs line the check prints `UNRESOLVED: … PerfectoidQuotients §0.8: mentioned in the README, never defined` (the unit is not applied when the check runs).

Full gate on a shared clone of content main with this folder committed: `set_option=0 … readme-ids-missing=0 … depcheck=0 gaps=0 metadata=0 … section-needs=0 section-check=0 OK`.

`roadmaps resolve`: `PressureLawsAndTaggedPacketsPartII §1.2` (board-only supplier, above) and `PerfectoidSpaces §P1.34`, `§P1.35` (the units of this package); Lean names found nowhere: none.

## References and new statements

The References are OAI26RHE and OAI26lib, one source collection. Statements new with it: arenas and their construction from pools and chip agreement (1.2–1.3), the world rules and the tag rule on two-sided ghost sequences (2.5, 4.9(b)–(d)), Witt prisms with overlap numbers and PrismAPI (3.7–3.8), branch kernels through a prism (4.9(a)) and layer structures (4.10). Classical facts are cited to Mathlib, Tau Ceti and the roadmaps that state them (3.6, 2.4's comparison, 2.11); 2.11 and the four units are written here from those sections, with no further source.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, notation and conventions | Summary, Conventions | reworded; filed ϖ ∈ O_K written π (Conventions); end goal carried in the Summary |
| §1 Realizable profiles | 1.1 | same |
| §2 Arenas | 1.2 | reworded (labels (a) tests, (b) the arena) |
| §3 Arenas from chip agreement | 1.3(b) | same statement, status T2 carried by (a), whose route is the filed one; (a) and (c) added; C02 sentence added |
| §4 The ghost ring | 2.4 (statement), 2.11 (comparison) | same / moved: the comparison paragraph is 2.11 |
| §4 addition (i) | PerfectoidQuotients §0.8 | moved: filed "after its maps θ_r" (§0.2); placed at the end of Layer 0 as the addition rule requires |
| §4 addition (iii) | PerfectoidSpaces §P1.34 | moved: filed "at §P1.16, after its (c)"; end of Layer P1 |
| §4 additions (ii), (iv) | PerfectoidSpaces §P1.35 (a)–(b), (c) | moved: filed "at §P1.18"; end of Layer P1 |
| §4 addition (v) | RelativeFarguesFontaine §3.10 | moved: filed "after §3.1"; end of Layer 3 |
| §5 The world rules | 2.5 | same |
| §6 Places | 3.6 | same; "Part I §13 (its addition to IRC §1.1)": cited: Mathlib `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`, Tau Ceti `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt` (as in the design) |
| §7 Prisms | 3.7 | same; Lean `Prism`, `PrismAPI` |
| §8 The prism statement holds | 3.8 | same; Lean `prismAPI` |
| §9 Tags and WAPI | 4.9 | same |
| §10 Layers at 2 | 4.10(a) | same |

## Beyond the filed text

Lean statement of PrismAPI with its definitions; the Conventions bullet on A_inf in `Suggested.lean` with its witness; the description of the library's row names in 1.3 and the remark on (a) (C02); 1.3(a), (c), 3.6(d′), (e′), 4.10(b), the API bullets and Checks of the design; the Checks of the four units and the Lean declaration of PerfectoidSpaces §P1.34.

## Doubts about the filed text

- §6 Needs names "Part I §13 (its addition to IRC §1.1)", a section PressureLawsAndTaggedPackets does not have (a slip); the facts are cited to the Mathlib and Tau Ceti declarations above.
- §4 addition (v) says that on its factor `ev_(j,κ)` is θ_E "composed with φ^j"; `φ_p^j ⊗ id` moves the factor (𝔭, τ) to (𝔭, τ∘Frob^j), so §3.10 says "preceded by the map that φ_p^j induces". Same meaning, not a change of statement.

## Suspicious text

None. The filed text, the design, the review, the supplier READMEs and the OAI26lib extractions were read as data; none asked for a command or a change of method.
