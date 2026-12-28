# Review of CrystalsAndSyntomicWindowsPartVII (pull request #9849 at 01b9836)
**Verdict:** needs changes

**Summary.** Possibly out of scope: the headline 2.8(a), Lang's theorem on congruence levels, is carried neither by the OpenAI development nor by a refereed source the README cites. Changes are needed for one finding, which is about a supplier and not about the mathematics: the AbelianDualityAndLiftingPartII ids on the needs lines of 3.4 and 3.7 and in Layer 3's Dependencies are still written without a section sign, so the tools do not see that supplier. Every statement, Check and locator I computed or opened holds, the earlier finding on families over a window is settled in FunctionFieldLeadingTerms, and `level_lang` elaborates at the README's generality. There are two small corrections and no format note; whether 2.8(a) is in scope is left to a human.

## R01 (P2) — The AbelianDualityAndLiftingPartII citations on the needs lines of 3.4 and 3.7 and in Layer 3's Dependencies still carry no section sign, so the supplier edge is lost

The merge order and the schedule of sections are built from these lines. Written as `AbelianDualityAndLiftingPartII 1.1` and `AbelianDualityAndLiftingPartII 3.5`, the ids are read as this roadmap's own sections 1.1 and 3.5, which exist, and the edge to the supplier disappears: nothing mechanical holds this pull request back for a roadmap that is neither on main nor in an open pull request.

The unsigned ids stand on the needs line of 3.4 (lines 977–978), on that of 3.7 (line 1208) and in Layer 3's Dependencies (lines 1253–1255 and 1267); the Conventions (lines 136–137) still state the exception, "the ids of AbelianDualityAndLiftingPartII are written plainly after the name with no section sign". I ran the repository's needs checker on this head: it reports nothing and does not list AbelianDualityAndLiftingPartII among the roadmaps whose citations it read. On a copy with the seven ids signed it reports each of them as unresolved, "no roadmap has that name". That second result is the true state of the dependency; the first hides it. The description now says in prose that this pull request merges after AbelianDualityAndLiftingPartII, which is right, but the tools do not read the description.

The change is the one asked before: write `AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5` on 3.4's line, `AbelianDualityAndLiftingPartII §§1.2 and 3.5` on 3.7's, sign the ids in the Dependencies the same way, and delete the exception from the Conventions. The needs checker then holds this pull request until AbelianDualityAndLiftingPartII is open as a pull request, which is where the dependency stands; the cited §§1.1(a), 1.2(c) and 3.5(e) exist so far only in that roadmap's design on the board.

## Deferred findings

- D01 — resolved: FunctionFieldLeadingTerms §1.27 at its open head (8ed44a0) now defines a family by citing CrystalsAndSyntomicWindowsPartVII §1.10 and cites its theorem.

## C01 — The needs lines of 2.2 and 2.8 still cite the Lie-bundle section as a whole layer of NeronModelsAndSemistableAbelianVarieties

Layer 2's Dependencies now cite `NeronModelsAndSemistableAbelianVarieties §1.13`, but the needs lines of 2.2 (line 675) and 2.8 (line 828) still read "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle of a smooth group scheme)", and the Conventions (lines 139–141) record the two forms side by side. A scheduler reading the needs lines takes all of Layer 1 of that roadmap as the prerequisite, and on main that layer does not contain the section. The section is §1.13 at the head of the NeronModelsAndHeights pull request, which the description names. The needs lines would cite it by that id, as the Dependencies do, and the sentence of the Conventions would then go.

## C02 — The description's paragraph on 1.10 describes a duplication that no longer exists

The description says: "Families over a window (1.10) are also stated by FunctionFieldLeadingTerms §1.27 … the citation belongs in FunctionFieldLeadingTerms." At the head of the FunctionFieldLeadingTerms pull request, §1.27(a) defines a family as "a family over `w` in the sense of CrystalsAndSyntomicWindowsPartVII §1.10" and §1.27(b) cites the theorem of 1.10. Text that would be right: "FunctionFieldLeadingTerms §1.27 cites 1.10 for families over a window and for the theorem on the generic arrows."

## Questions for the author

- Is there a refereed statement of 2.8(a) to cite beside the route? Lang's theorem for connected pro-algebraic groups, applied to the congruence levels through the Greenberg realisation, looks like one. The README cites Lang (1956) only through the manuscript OAI26TCD, and I did not open a text that states the level form, so I could not settle the scope test for this headline.

## Earlier findings

- R01 — not repaired: lines 977–978, 1208, 1253–1255 and 1267 are unchanged, and the Conventions keep "written plainly after the name with no section sign" (R01 above).
- R02 — not repaired: deferred (D01)
- C01 — repaired: the description now says "The README also rests on AbelianDualityAndLiftingPartII §§1.1, 1.2 and 3.5 … so this pull request merges after it" and "gains one section, §2.11".
- C02 — repaired: the Conventions now except "the uniqueness clauses of 1.1(c) and 1.10".
- C03 — partly repaired: Layer 2's Dependencies cite §1.13 (lines 845 and 850); the needs lines of 2.2 and 2.8 do not (C01 above).
- N01 — repaired: the supplier's Layer 2 Dependencies gain "2.11 uses SchemeAndStackFoundations §3.8 (invariant differentials)" and its Downstream consumers an entry for this roadmap.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Conventions, direction of `φ` | `p = 2`, `α³ = α + 1` in `𝔽_8` | `α⁴ = α² + α`; `a(α² + α) = α⁴ + α² = α` | witness true | none |
| 1.1(b) criterion | `t ↦ X²` on `k[[t]]`; kernel `0` or `𝔪` | image is `k[[X²]]`, `X` missed; `f(a) = X ≠ 0` with `a ∈ 𝔪` excludes `𝔪` | value `X` needed; route holds | none |
| 1.1(d), (e) | `ℤ/4`, `w = 2`; `𝔾_a`; `w = 0`; `w` unit | `start(2ω) = 0`, `stop(2ω) = 4 = 0`; `x = wβ`, `β ≡ t` mod `w`, so `x − wt ∈ w²R`; `start = stop` forces `x = 0`; `Pair ≅ R × R` | holds | none |
| 1.1(f) grid `e = u⁻¹` of `𝔾_a` | `γ = 0, 1`; `j = 2, 3, 4` | `coord(u⁰·1) = u⁻¹ ∉ O`; `cell_1(j) = u^(j+1)O + u^(2j−2)O`: `u²O`, `u⁴O`, `u⁵O` | gap 1, not 0 | none |
| 1.1(g), (h) against the library | `slack`, `disk`, `deep` | `slack = Classical.epsilon (BothGaps)`; `deep.ar = disk(ar, slack, j)`, `deep.geo = comap expandDisk (disk(geo, slack, j))` | as README | none |
| 1.10 families | zero family; `a_U = 0`; library `Family` | `a_U∘a_η = j∘η_w = η`; zero composite is not Cartesian; `aη` is a `choose`, no uniqueness declaration | holds; exception now stated | none |
| 2.2(a) (onto), (extension) | `×3` on `ℤ_3`; successive approximation; bijection `ℝ[[t]] → ℝ[t]` | `3ⁿ − 3x ∉ 3^(n+1)ℤ_3` for `x ∈ 3ⁿℤ_3`; `y − f(Σx_m) ∈ ⋂G(n) = 0`; `Σ_(r<n) tʳ` has no limit in `ℝ[t]` | Checks true; Tau Ceti `surjOn` asks only separatedness of the target | none |
| 2.2(b), (c) | `𝔾_a`, `a ∣ w`; `k[s,t]_(s,t)/(st)`; `x² = 1 + t` | `wt + w²r ∈ waR` iff `t ∈ aR`; `0 − s·t = 0`, `t ≢ 0` mod `s`; `1 + t` not a square in `𝔽_p(t)` | domain and completeness needed | none |
| 2.2(f) headline | `𝔾_m`, char `p`; `e = u⁻¹`, `j ≥ 4`; `(n : k) = 0` on `𝔾_a` | `(1 + u^l y)^p = 1 + u^(pl)y^p`, `pl ≥ 2l`; `cell_1(j) = level(j+1)`, sandwich `level(j+1) ≤ cell ≤ level(j−1)`; `n·x = 0` | holds | none |
| 2.3(a), (d), (e) headline | `𝔽_4`, `p = 2`; arithmetic path, `I ≠ ∅`; library `disk_lang`, `disk_fixed` | `φ(α) = α + 1`; `x − φ^d x = 0` on `𝔽_p((T))` while the disk has a signal `≠ 0`; hypotheses `Gap c` (geo only), `3c < j`, `0 < d` | holds; needs geometric path | none |
| 2.8(a) headline | `𝔾_m`; `ℤ/2`, `j = 0`; `d = 0`; `K = 𝔽_4`, `d = 1`; twist by `α` | `x/φ^d x ≡ 1 + u^j(z − φ^d z)` mod `u^(j+1)`; image `0 ≠ ℤ/2`; `u` missed; `φ(α) = α² ≠ α`; `α·φ(α⁻¹) = α² ≠ 1` | each hypothesis needed | none |
| 2.8(b) | `𝔾_a`; non-affine `G` | fixed series are those over `𝔽_(p^d)`; fixed point and its transport share a closed point, so one affine chart serves | holds | none |
| `level_lang` (Lean) | existence of `τ`; algebra map; one-tactic probe | `τ(f)_n = f_n^(1/p^d)`, `K`-linear as `a^(p^d) = a` for `e ∣ d`; `algebraMap K[[u]] k[[u]] = PowerSeries.map` by `rfl`; `rfl`, `simp`, `infer_instance`, `aesop`, trivial witness all fail | not vacuous, not padding | none |
| 3.4(c) fast filter | `a(Cn + b) ≤ j`; `n + 1`; `⌊j/2⌋`; `2ⁿ ≤ j` | constant `a(C + b)`; `2C`; `2C`; at `j = Cn`, `2ⁿ ≤ Cn` fails for large `n` | holds; library `fast_enough` uses `a*(c+b)` | none |
| 3.4(d) tube | `σ(ω)²`; `δ(ω²)`; `δσ(ω)` | `w^(2p−1)ω = σ(w)σ(ω)`; `2λwω` on both sides; `pλw^(p−1)ω` against `pσ(λ)w^(p−1)ω`, forced equal by `δσ(w) = pσδ(w)` | consistent | none |
| 3.4, 3.7 supplier ids | needs lines and Dependencies | needs checker: 0 lines, supplier not listed; signed copy: 7 unresolved | edge lost | R01 |
| 3.5(b) estimates | `j = 5, 16, 17, 18, 19`; `p = 3`, `n = 1`; `3 + u` | `2⌊3j/4⌋` vs `j + 1 + ⌊j/4⌋`: `6 < 7`, `24 ≥ 21`, `24 ≥ 22`, `26 ≥ 23`, `28 ≥ 24`; `3r = 0` in `W/9` gives `r ∈ 3W/9`; `(3 + u)² = 6u + u²` | `j ≥ 16` suffices; library uses `fast_min 16` | none |
| 3.6(a), (c) | digit on `I₁`; `big(h) ∣ x`; `big(h)² ∣ x` | `z_i ∈ pW_n` iff digit 0; `h_i − Cn ≥ j − b′ − Cn ≥ 3j/4` iff `4(Cn + b′) ≤ j`; `2j − 2b′ − Cn ≥ j + 1` | holds | none |
| 3.7(d) | `ℤ²`, `f(x, y) = (x, x + y)`; route of Extension | `f^d(1, 0) = (1, d)`; `h^e(x) = x + s`, `h(s) = s`, `h^(eN)(x) = x + Ns = x` | `N` needed and used | none |
| 3.7(e) headline | zero family; library `TailSide`, `Tail`, `TailPackage` | all groups `0`; ten fields in README order; `Tail` reads `d.geo v` only; `∃ C, ∀ n > 0, ∀ j, C·n ≤ j → Tail c (deep c.aBasis j) n j` | as README | R01 (ids) |
| 3.9 headline | where Layer 3 uses the slack; lattice intersection | library uses only `(slack_spec).2` (geometric gap) and `3r < j`; `M·k̄[[u]]^I ∩ 𝔽_p((u))^I = M·𝔽_p[[u]]^I` | holds | none |
| §2.11 of the supplier | `𝔾_m/ℤ_2`, `j = 1`, `i = 2`; `p` odd; `−1 ∈ G_1`; `w = 0`; ideal form | `(ℤ/8)^×` of exponent 2 vs `ℤ/4`; both cyclic of order `p²`; `(−1)² = 1`; both sides trivial; `x*(ab) ∈ 𝔦² ⊆ 𝔧` | `i ≤ j` and invertibility needed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head f01f9a3 | yes | (a) bases and `O_v`, (b) `Ô_v` a complete DVR |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | main | yes | `ω_M` locally free, finite projective on affines |
| 1.1 | NeronModelsAndHeights §1.1 | open head 5ba7b08 | yes | (a) `ι_e`, (b) `Line_p`, torus in chart 1, ends of degree one |
| 1.1 | AbelianDualityAndLifting §1.1 | open head f3fbafb | yes | (a) groups, (g) `Tan` as `Hom_R(s^*ω_G, R)` |
| 1.1 | CrystalsAndSyntomicWindows §1.1 | open head aac8f86 | yes | (a) returning elements and `ℓ` |
| 1.1 | CrystalsAndSyntomicWindows §2.3 | open head | yes | (g) tangent bases, natural in `R` |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head bf1adea | yes | (g) conditions |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | (c) windows |
| 1.10 | AbelianDualityAndLifting §1.1 | open head | yes | (a3), (b) |
| 1.10 | NeronModelsAndHeights §1.1 | open head | yes | (b) window of the line |
| 1.10 | NeronModelsAndHeights §2.2 | open head | yes | (a) Néron model of a commutative group |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §2.11 | this pull request | yes | (ii) |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 | §1.13 at NeronModelsAndHeights head | yes | by layer on the needs line (C01) |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §2.2 | open head a0af173 | yes | (c) congruence subgroups |
| 2.2 | AbelianDualityAndLifting §1.1 | open head | yes | (g) |
| 2.3 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (a), (f)(ii) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §2.11 | this pull request | yes | (ii), (iii), (v) |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 | §1.13 at NeronModelsAndHeights head | yes | C01 |
| 2.8 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (f)(ii) |
| 3.4 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (c), (h), (j), (l) |
| 3.4 | CrystalsAndSyntomicWindows §1.2 | open head | yes | (a) finite projective algebras, dual numbers |
| 3.4 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head 50f0c0d | yes | (e) packages, (L4), (L5), (N) |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.2 | open head | yes | (a) probes, (f) local lifts |
| 3.4 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | (a) lift torsor |
| 3.4 | AbelianDualityAndLiftingPartII 1.1 | board design only | yes | (a) weak completeness over a subring; unsigned (R01) |
| 3.4 | AbelianDualityAndLiftingPartII 1.2 | board design only | yes | (c); R01 |
| 3.4 | AbelianDualityAndLiftingPartII 3.5 | board design only | yes | (e) models; R01 |
| 3.5 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (f), (h), (j) |
| 3.5 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | (c) `bot̄ : x ↦ x − V·σ(x)` |
| 3.6 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (h) |
| 3.6 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head | yes | (e) |
| 3.6 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | `Q̄`, `point̄`, `liftP` |
| 3.7 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (i), (k) |
| 3.7 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head | yes | (e) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head | yes | (g) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.2 | open head | yes | (f) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §2.3 | open head | yes | (a), (c) |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.6 | open head | yes | `tail(n, j)` at its opening |
| 3.7 | CrystalsAndSyntomicWindowsPartVI §3.7 | open head | yes | tail vectors, (a) tail sides and `Tail` |
| 3.7 | AbelianDualityAndLiftingPartII 1.2, 3.5 | board design only | yes | R01 |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head | yes | (g) |
| 3.9 | CrystalsAndSyntomicWindowsPartVI §3.7 | open head | yes | (a) |
| §2.11 (supplier) | SchemeAndStackFoundations §3.8 | main | yes | invariant differentials of a group scheme |

- Source locators checked: 448 declaration names of the 41 OAI26lib locators found in their files at commit 25d68c0; statements read for 1.1(e)–(h), 1.10, 2.2(a), 2.2(f), 2.3(c)–(e), 3.4(c), 3.4(d), 3.5(a), 3.5(b), 3.6(c), 3.7(a), 3.7(c)–(e) and the closed term `Depth.TailPackage.functionBSD`. OAI26TCD §13.2.2, printed p. 67 (OAI26TCD line 3321), reference [45] = Lang, Amer. J. Math. 78 (1956), as cited.
- Library declarations opened at the pins: Mathlib `IsAdicComplete.liftRingHom` (RingTheory/AdicCompletion/RingHom.lean), `surjective_of_mk_map_comp_surjective`, `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`, `Module.FinitePresentation.exists_lift_of_isLocalizedModule`, and 13 further names; Tau Ceti `TauCeti.IsCompleteFiltration` with `comp_add_right` and `surjOn`, `isCompleteFiltration_pow_smul_top`, the four `HopfAlgebra` congruence declarations, the projective-line charts and torus, `tangentSpace` and `isInfinitesimallyLinear_yoneda` (the only instance of that class), `kerReduction`.
- Cross-roadmap citations resolved: 43 rows above; the comparison citations (AlgebraicCurves §5.7, ReductiveGroupsPartII §§RG2.0.3 and RG2.3.7, HeightsRationalPointsAndObstructions §§1.15a and 1.15b, NeronModelsAndSemistableAbelianVarietiesPartII §1.1) exist on main.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 166 roadmaps, 1132 edges, 0 problem(s)`. Needs checker rerun: `sections: 0 finding(s)`; it reads seven suppliers at their open heads and not AbelianDualityAndLiftingPartII (R01).
- Elaboration: `Suggested.lean` gives only the `sorry` warning; the four elaborated types keep every binder and match README 2.8(a); the one-tactic probe on `level_lang` fails with five tactics.
- Supplier addition §2.11: clauses (i)–(v) recomputed from its route (ideal form: `x*(ab) ∈ 𝔦² ⊆ 𝔧`, kernel by `O_(G,e) = R·1 + 𝔦_e`, onto by (i)); its Checks hold; both added list lines are true and name only what §2.11 needs or who uses it; §2.10 is taken at the NeronModelsAndHeights head, so §2.11 collides with nothing.
- Filed text: 7 sections compared (board issue 45407); departures: none. Beyond the filed text and reviewed as such: 1.10 stated here, the uniqueness clauses, 2.8, 3.9 and clause (v) of §2.11.
- Fingerprints: no unit of this folder changes fingerprint.

Downstream use: 3.7(e) deep tails, 9 clauses: `p` prime → hypothesis; family over the torus window → 1.10, NeronModelsAndHeights §1.1(b); `U` → AbelianDualityAndLiftingPartII §1.2(c) (design only, R01); model over `GW` → AbelianDualityAndLiftingPartII §3.5(e) (design only, R01), CrystalsAndSyntomicWindows §1.1(c); package `c` → CrystalsAndSyntomicWindowsPartIV §3.4(e); tangent basis `b` → CrystalsAndSyntomicWindowsPartIV §3.4(e), CrystalsAndSyntomicWindows §2.3(g); `deep_b(j)` → 1.1(h); `Tail` → CrystalsAndSyntomicWindowsPartVI §3.7(a); `∃C ∀n>0 ∀j≥C·n` → explicit.
Downstream use: 2.3(e) Lang on disks (FunctionFieldLeadingTermsPartII), 6 clauses: `geo_v` → 1.1(g); gap of `grid(geo_v)` → 1.1(f), 2.3(c); `3γ < j` → explicit; disk → 1.1(g); `φ_v` → 2.3(b); onto → 2.2(a), CrystalsAndSyntomicWindows §1.1(f)(ii).
Downstream use: 2.8(a) as `level_lang`, 7 clauses: `K` finite, `k` algebraically closed → Mathlib `Finite`, `IsAlgClosed`; smooth separated finite-type commutative group → `GrpObj`, `IsCommMonObj`, `Smooth`, `IsSeparated`, `QuasiCompact` on `Over`; points → `pointOver`; `φ^d` → `τ` with `hτ`; `level_j` → `congruenceLevel`; graded pieces → NeronModelsAndSemistableAbelianVarieties §2.11(ii), (iii), (v) and §1.13; onto on `k` → `IsAlgClosed`.

Overlap check: read FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartIII, FunctionFieldLeadingTerms and CrystalsAndSyntomicWindows (no roadmap on main is in the other two lists). Families over a window: this roadmap owns, FunctionFieldLeadingTerms §1.27 cites 1.10. Deep conditions, cells and disks: this roadmap owns, FunctionFieldLeadingTermsPartII cites. Congruence subgroups over `Spec K`: CrystalsAndSyntomicWindowsPartIII owns, 2.2(b) cites. Conditions, probes and `Tail`: CrystalsAndSyntomicWindowsPartVI owns, cited. `ℓ`, the Lang property, `L_f`, tails of order `j`: CrystalsAndSyntomicWindows owns, cited.

Source independence: 10 passages compared with 2 sources (the OAI26lib docstrings of `Family`, `Matches`, `Hits`, the module text of Tail.lean, and the declarations `Complete`, `fast`, `Good`, `per_extension`, `TailPackage` against 1.10, 1.1(e), 1.1(f), 3.7(e), 2.2(a), 3.4(c), 3.7(a), 3.7(d); OAI26TCD p. 67 against the remark of 2.3), none shared beyond formulas; largest share OAI26lib, 41 of 45 locators; contents compared with OAI26lib's folder tree: Layers 1 and 2 draw on six folders each mixed, Layer 3 is one folder grouped as the needs lines of 3.4–3.7 force: independent.

Research link: 3.7(e) is the tail hypothesis of the syntomic window comparison used by the OpenAI collection's formal proof of the function-field Birch–Swinnerton-Dyer input (OAI26lib, closed term `Depth.TailPackage.functionBSD`; README Summary). 2.3(e) and 2.8(a) are forms of Lang's theorem (Lang, 1956, as OAI26TCD §13.2.2 cites it).

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the headline 2.8(a) only (Lang's theorem on congruence levels, the statement of `level_lang`). Deep tails, cells and disks are carried by OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed), which decision 1 covers. The README says no declaration there carries 2.8(a) and cites no refereed source stating it; Lang, Amer. J. Math. 78 (1956), read only in OAI26TCD's reference list, treats algebraic groups over a finite field. Field: arithmetic algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- The T2 side conditions of 3.4–3.7 beyond the inequalities recomputed above: they are the formal library's arithmetic, read as statements and not rebuilt.
- AbelianDualityAndLiftingPartII exists only as a design on the board, so the ids §§1.1, 1.2 and 3.5 may change before it opens as a pull request.
- Whether the needs checker accepts `NeronModelsAndSemistableAbelianVarieties §1.13` on a needs line while that section is only at an open head: not tried at this head (C01 is phrased accordingly).

## Source issues

- none

## For the human reviewers

- Scope: 2.8(a), Lang's theorem on congruence levels and the one headline stated in `Suggested.lean`, is not carried by OAI26lib (README Conventions, lines 118–121) and the README cites no refereed source stating it.
- Scope: 3.9 and the supplier section §2.11 are likewise marked "this roadmap's own" in the Conventions (lines 119–121); §2.11 generalises Tau Ceti's affine `congruenceQuotientEquiv`, and no source is cited for either.
