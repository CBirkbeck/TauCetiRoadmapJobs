# FIX-PKG-AbelianDualityOnToriPartII~2

Repair of the package after the review REV-PKG-AbelianDualityOnToriPartII (four findings, one small correction).

## F01 (P1) — applied

Part I is now available and placed before this part. Its design was accepted on the board's main branch (REV-DESIGN-AbelianDualityOnTori~2, verdict "accepted", commit f07ae9003). The merge order on board main lists `AbelianDualityOnTori` directly above `AbelianDualityOnToriPartII` (lines 561 and 562). I resolved every Part I citation against `packages/AbelianDualityOnTori/design/README.md` at that commit, clause by clause. The rows are in the citation table below.

Old → new, the two places where the text did not match Part I:
- "called a skein in AbelianDualityOnTori 3.9(a)" → "recalled in AbelianDualityOnTori 3.9(a)". Part I's 3.9(a) has "extension of `P` at `y`" and never says "skein".
- "generisation maps of AbelianDualityOnTori 1.2(b)" → "specialization maps". That is Part I's word, and the direction is the same: stalk at `x` → stalk at `y`, with `y` generalising `x`.

The same two words are repaired in Scope and ownership and in `### From TauCetiRoadmap.AbelianDualityOnTori` ("skeins" → "extensions at a point"; "generisation maps" → "specialization maps").

The three statements the review singled out, checked against their text:
- §2.14 proves Top(p, ℓ) for all primes `ℓ ≠ p`, hence the top class.
- §3.11(e) gives, for every `p` and every proof `h` that the compact frame of `GM_p` is good, a trace calibrated for `h` with no further hypothesis, and says it is rich.
- §3.12(d) says the test at `ℓ ≠ p` of (c) holds with none of its four class hypotheses. Its route discharges the tame class by 1.3(d), the top class by §2.14, the extension criteria by AbelianDualityAndLifting §3.6(e), and the isogeny use by AbelianSchemesAndArithmeticModuli §A3.2.

These are exactly what 3.12(b) uses. Ownership stays in Part I; nothing of Part I is restated here.

## F02 (P2) — applied

Old: "(a) The laws are modeled (1.1(e))".

New: `power` is modeled; `dlog`, `wild` and `scale z` are made from their leads, which commute with `move`. One sentence shows why `dlog` cannot be modeled: a homomorphism `𝔾_m → 𝔾_a` over `U_p` is a Laurent polynomial `h` with `h(XY) = h(X) + h(Y)`, so `h = 0`, while `dlog₁ T = 1`.

This matches OAI26lib, CSD/Scalar.lean, where `power` is `Law.modeled` and `dlog`, `wild`, `scale` are `Law.make` (file lines 37–62, extraction lines 41–66). It also matches the filed route of §2(a), "the modeled laws and make". "modeled" occurs nowhere else in a route: the other laws of 2.4 and 3.7 are either `raw` of homomorphisms or laws made by 1.1(e).

## F03 (P1) — disputed

No statement changed. I added one Conventions sentence. It records that OAI26lib works on its own étale site (stalks and germs, Godement cohomology), identifies that cohomology with Mathlib's `Sheaf.H` naturally in maps, pull-backs and connecting maps, and that any library statement a section records is about that site.

Evidence that the filed statements are carried, not replaced:

1. **The filed site is named by a citation, and the citation leads to Mathlib's site.** The filed Notation says "Sheaves are on the collection's étale site (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1–2)". At that roadmap's head (pull request 8864, f01f9a3):
   - its Conventions put every sheaf on Mathlib's `smallEtaleTopology` with `Sheaf.H`;
   - its §1.2 ends by saying that the formal library's own site is carried to Mathlib's by StatementComparison/EtalePullback.lean, and that the roadmap states everything on Mathlib's site, so no transport enters;
   - its §2.1 is "Ш as classes trivial at the closed points"; it has no clause (e) and no bridge.

   Following the citation as filed, which is what the brief asks, gives Mathlib's site. The triage (target.md, C1), the design and the accepted design review all read it this way; the design review recorded "departures: none".
2. **The headline is an instance of Part I's class, and that class is stated on Mathlib's site.** The filed §9 is "the instance of Part I's duality class (Part I §9(e))". Part I's accepted design states the class in 3.9(e). Its Conventions say: "every statement here is made on Mathlib's site, so no bridge enters." An instance of that class is a statement on Mathlib's site. A "collection-site" second theorem would be an instance of a class no roadmap states.
3. **There is no second mathematical object.** The library's `EtSite X` is a Lean encoding of the étale sheaves of `X` through stalks at geometric points and germs (EtalePullback.lean file lines 25–62: `Obj X := AbSh (EtSite X)`, `sh A := (E X).obj (big A)`). Its Godement cohomology is identified with Mathlib's `Sheaf.H` by the library's own `isoH`, together with:
   - `isoH_map` for naturality in maps;
   - `isoH_pull` for pull-backs;
   - `isoH_conn` for connecting maps, carried to the Ext-class composition (file lines 109–187, extraction 113–191).

   So the comparison the review asks for already exists, in the formal library that the README reads as text. Restated as mathematics, the "collection-site theorem" is 3.9 word for word. Planning the library's encoding as a target of the tree would plan a formalisation artefact, not mathematics.
4. **No sign can be lost in a transport, because there is none.** Every connecting map here uses the fibre convention of CrystalsAndSyntomicWindowsPartVI §1.1 and Part I's Conventions (`y ↦ (0, −y)`). The signs are pinned by Checks on Mathlib's site: 0.11 (the sign at `∞`), 3.7 (the integral grid, `1 = −(−1)`) and 3.8 (the cancelling signs). The review's example of a boundary changed by `−1` concerns a transport that this roadmap never makes.
5. **Statuses are carried.** The filed §3 status cites "the bridge of DIV-III §2(e) (a remark there …)", which resolves to nothing at that roadmap's head. The remaining filed clause, "the Lean's term uses no bridge and takes (QC) and the Cartier class", is kept in 1.3. The filed §2(b) says the transport of (QC) "the files of this part do not do": (QC) stays a hypothesis, and 1.2(b) adds that it holds on Mathlib's site.

If this is raised again, it is a disagreement with the board's triage C1 and the accepted design, and a person decides it.

## F04 (P2) — applied

3.10(d) and (e) now carry every filed clause, each checked in the source:

- **Milne III, 9.4** (exact-annihilator subgroups of the component groups): (a) the kernels of the degree-one pairing are exactly the divisible subgroups; (b) if `Ш` is finite, the completion `H⁰(U, A)^` is dual to `H²_c(U, B)`.
- **Milne III, 9.5**: the Cassels–Tate pairing annihilates only the divisible subgroups.
- **Milne III, 9.7**: one `ℓ`-primary part of `Ш` finite (`ℓ = p` allowed) is equivalent to finiteness of `Ш` with the formula, for the Jacobian of a fibred surface.
- **Milne II, 5.1–5.2**: the same away from `p`, with `H^r_c(U, A)(m) = 0` for `r ≥ 3`, and `D¹` in 5.2(c).
- **Suzuki 3.1.3**: `RΓ(U, N^CD) ≅ RΓ_c(U, N)^SD[−1]`, with the explicit shift.
- **Suzuki Theorem A / 3.4.1**: a triangle whose third term is the rational Tate module of the maximal divisible part of `H¹(X, A∨0)`.
- **Suzuki 4.1.4**: the same over `U`.
- **Suzuki 4.2.2–4.2.10**: Pontryagin duality, the sequence for `H²`, finiteness of `Ш` through a Tate term, Cassels–Tate, and a Weil-étale triangle.

Witnesses:

| Statement | Source text (worker's extraction lines) | Printed page |
|---|---|---|
| Milne III 9.4(a), (b) | MilneADT lines 10639–10644 | 297 |
| Milne III 9.5 | MilneADT lines 10648–10650 | 297 |
| Milne III 9.7 | MilneADT lines 10675–10682 | 298 |
| Milne II 5.1(b) | MilneADT line 7251 | 197 |
| Milne II 5.2(c) | MilneADT line 7303 | 199 |
| Suzuki 3.1.3 | Suz20 lines 1856–1863 | 40 |
| Suzuki Theorem A | Suz20 lines 117–123 | 3 |
| Suzuki 3.4.1(5) | Suz20 lines 2744–2745 | 61 |
| Suzuki 4.1.4 | Suz20 lines 2900–2905 | 65 |
| Suzuki 4.2.2, 4.2.3 | Suz20 lines 3004–3021 | 67 |
| Suzuki 4.2.5 | Suz20 lines 3106–3108 | 69 |
| Suzuki 4.2.8 | Suz20 line 3269 | 72 |
| Suzuki 4.2.10 | Suz20 lines 3315–3318 | 73 |
| Suzuki Remark 4.2.11 | Suz20 lines 3339–3341 | 73 |

Pattern: 3.10(a)–(c) and (f) already carry every filed clause of §10(a)–(c) and the manuscript paragraph; I compared them clause by clause.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 route (a): `dlog` is not modeled | `h = Σ h_i X^i ∈ G_p[X^±]` with `h(XY) = h(X) + h(Y)` | Coefficient of `X¹Y¹`: `h_1` on the left, `0` on the right. Constant term: `h_0 = 2h_0`. So `h = 0` and the modeled act is `0`. At the identity seed, `dlog₁ T = T⁻¹·δT = 1` (Check of 1.1). | `0 ≠ 1`: not modeled | sentence added |
| `wild` cannot be modeled either | An additive polynomial `P = Σ c_i X^(p^i)` with `π = 1 + P` on `L_p` | `π(a^p) = a·π(1) = a` for every `a`. But `a^p + P(a^p) − a` has linear coefficient `−1 ≠ 0`, so it is a nonzero polynomial, which cannot vanish on the infinite `L_p`. | Not modeled; the text says made | covered by "made" |
| `power` is modeled | `X ↦ X^p` on `𝔾_m` | `(XY)^p = X^p·Y^p`, a homomorphism; act `a ↦ a^p` (Check "Plain albums" of 1.1) | Holds | none |
| `scale z` is made | `x ↦ z·x` on `𝔾_a` | This is a homomorphism of group schemes, so it could also be modeled. make applies to every lead; `move` holds because `φ(s(z)·a) = t(z)·φ(a)`. | True as written | none |
| Conventions: the library's site comparison | EtalePullback.lean at commit 25d68c0 | `isoH` (file line 110), `isoH_map` (117), `isoH_pull` (123), `isoH_conn` (183) | Names and content as described | sentence added |
| Contracts: "extension at a point" | Part I 3.9(a) with `P = B^t`, a biextension of `(Y, X)`, at `y ∈ Y(U_p)` | Gives `0 → 𝔾_m → G → X → 0` and `cap(tr, B)(x)(y) = tr(δ_E x)` (Part I 3.10(c)), the same as Conventions here. With `P = B`, at `x ∈ X(U_p)`, it gives the extension of `Y`. | Consistent | wording |
| 1.1(f): "specialization maps" | Part I 1.2(b): a specialization of `y` to `x`, map stalk at `x` → stalk at `y` | Here: `F_x → F_y`, `y` generalising `x`: the same direction | Consistent | wording |
| 3.10(e): the shift `[−1]` | `C` with `H⁰ = ℤ` and all other cohomology `0` | `H¹(C[−1]) = H⁰(C) = ℤ`, `H¹(C) = 0` | The explicit shift is a real assertion, now stated | restored |
| 3.10(d): the completion in III 9.4(b) and II 5.2(c) | `H⁰(U, A) = A(K) = ℤ`, `m = ℓ` | `m`-adic completion `ℤ_ℓ ≠ ℤ`: the dual of a torsion group is profinite, so the completion is what is dual | Completion needed, now stated | restored |

Statements and Checks that use `dlog`, `wild`, `scale` (1.2(a)–(e), 2.5, 3.7) are unchanged: only the route of their construction changed, and their `act`s are as before.

## Supplier citations of the changed sections

The changed units are 1.1 (one word) and 1.2 (its route). For F01, the table also lists every Part I citation in the README.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open PR 8864 head f01f9a3, §1.2 (a)–(c) | yes | sheaf of points, stalks over strict localisations, pull-back |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | board main design, heading line 220 | yes | (PB), `δ`, `π`, passage to strict localisations, *Laurent examples*; unchanged |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | board main design, heading line 296; (e) and (f) present | yes | pockets and the pocket of a group; unchanged |
| 1.1 | AbelianDualityAndLifting §1.1 | board main design, heading line 130 | yes | commutative groups over a base; unchanged |
| 1.1 | NeronModelsAndHeights §1.1 | board main design, heading line 131 | yes | end maps; unchanged |
| 1.1 | AbelianDualityOnTori §1.1 | board main accepted design, line 123 | yes | torus, pockets, frames, `endPair` (a)–(e) |
| 1.1 | AbelianDualityOnTori §1.2 | line 174, clause (b) | yes | specialization maps (word repaired) |
| 1.1 | AbelianDualityOnTori §1.5 | line 344, clause (b) | yes | `K[T, T⁻¹]` a principal ideal domain |
| 1.1 | AbelianDualityOnTori §2.8 | line 575, clause (c) | yes | `endPair` kernel and onto-ness |
| 1.2 | SchemeAndStackFoundations §2.6 | main eb0509922, line 4982 | yes | quasi-coherent cohomology; affine vanishing through the Tau Ceti declaration |
| 1.2 | SchemeAndStackFoundations §2.10 | main, line 5390 | yes | `quasiCoherent_topology_comparison` |
| 1.2 | SchemeAndStackFoundations Layer 2 | open PR 7685 head, §2.27 "Godement cochains on the small étale site" | yes | `etaleGodement_cohomology` computes `Sheaf.H` |
| 1.2 | CrystalsAndSyntomicWindowsPartII §2.4 | board main design, line 519 | yes | (Cart), clauses (6)–(10); unchanged |
| 1.2 | CrystalsAndSyntomicWindowsPartII §2.7 | board main design, line 600 | yes | the étale Cartier sequence; unchanged |
| 1.2 | AbelianDualityOnTori §2.6 | line 457, clause (a) | yes | characters extend and factor |
| 1.2 | AbelianDualityOnTori §2.7 | line 535, clause (c) | yes | `C(f + g) = C(f) + C(g)` |
| 1.2 | AbelianDualityOnTori §2.8 | clauses (b), (c), (d) | yes | `HC(n·id) = n`, `endPair`, four-term splitting |
| 1.2 | AbelianDualityOnTori §3.10 | line 710, clause (d) | yes | `f ∘ u` bijection for `Y` killed by `n` (source clause) |
| 1.3 | AbelianDualityOnTori §3.11 | line 752, clause (b) | yes | (W_p) |
| 2.5 | AbelianDualityOnTori §2.6 | clause (a) | yes | factorisation of characters |
| 3.7 | AbelianDualityOnTori §§1.1, 2.8 and 3.10 | 1.1; 2.8(b); 3.10(c) | yes | fibre, naturality, `cap` |
| 3.8 | AbelianDualityOnTori §2.6 | clauses (a), (c) | yes | lock criterion |
| 3.8 | AbelianDualityOnTori §2.8 | clauses (b), (d) | yes | naturality, four-term splitting |
| 3.8 | AbelianDualityOnTori §3.10 | clauses (c), (e) | yes | `cap` along bends; watches and the test at `n` |
| 3.9 | AbelianDualityOnTori §1.1 | clauses (c), (d) | yes | compact frame of `GM_p`, good frames |
| 3.9 | AbelianDualityOnTori §1.3 | clause (c) | yes | tame class |
| 3.9 | AbelianDualityOnTori §1.4 | clause (b) | yes | top class |
| 3.9 | AbelianDualityOnTori §1.5 | clause (b) | yes | PID |
| 3.9 | AbelianDualityOnTori §2.6 | clauses (b), (d) | yes | `Splits`, assembly |
| 3.9 | AbelianDualityOnTori §2.8 | clause (e) | yes | torsion under (RE) |
| 3.9 | AbelianDualityOnTori §3.9 | clauses (b)–(e) | yes | calibration, compatibility, duality, the class |
| 3.9 | AbelianDualityOnTori §3.10 | clauses (c), (e) | yes | `cap`, watches |
| 3.9 | AbelianDualityOnTori §3.11 | clauses (c), (d) | yes | calibrated trace under (RE), (Top), (Tame); richness |
| 3.9 | AbelianDualityOnTori §3.12 | clause (c) | yes | test at `ℓ ≠ p` under four classes |
| 3.12 | AbelianDualityOnTori §2.6 | clause (d) | yes | assembly |
| 3.12 | AbelianDualityOnTori §2.8 | clause (e) | yes | torsion |
| 3.12 | AbelianDualityOnTori §3.10 | clause (c) | yes | compatibility |
| 3.12 | AbelianDualityOnTori §3.11 | clause (e) | yes | calibrated, rich, no hypothesis |
| 3.12 | AbelianDualityOnTori §3.12 | clause (d) | yes | test at `ℓ ≠ p`, no class (route via §2.14, 1.3(d)) |

## Checks

- **Elaboration.** `lake env lean packages/AbelianDualityOnToriPartII/Suggested.lean` from the content checkout: exit 0, 8.7 s. The only output is six warnings `declaration uses 'sorry'` (lines 76, 82, 88, 95, 114, 121). The file is unchanged in this round.
- **`#check @`.** I put all ten declarations in one scratch file and elaborated it (exit 0). Each type matches its README statement in 0.11:
  - the seven ring declarations carry `(R : Type u_1) [CommRing R]`;
  - the three prime declarations carry `(p : ℕ) [Fact (Nat.Prime p)]`;
  - no binder was lost, and nothing changed.
- **Dependency check** (with the brief's merge order):

  ```text
  depcheck: 179 roadmaps, 1075 edges, 0 problem(s)
  ```

  The local `merge-order/ORDER.txt` predates Part I's insertion. With board main's merge order, where `AbelianDualityOnTori` sits directly above this roadmap, the same check gives `depcheck: 179 roadmaps, 1076 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line in either run.
- **Section check:**

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
  sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Worker checks run locally:** `depgraph.sign_problems` 0; `additions.package_problems` 0. `citation_table_problems` lists the changed citing units 1.1 and 1.2, and both have rows above.
- **Supplier addition.** SchemeAndStackFoundations Layer 3 on main still ends at §3.8, so §3.9 is still the next free id. The unit and `additions.json` are unchanged.

## Sources

- I read OAI26lib StatementComparison/EtalePullback.lean and CSD/Scalar.lean at commit 25d68c0 from the worker's cache, as text.
- `sources.toml`: the OAI26lib entry's locator and version note now name EtalePullback.lean, and `cited_for` adds "Conventions". The README's reference for OAI26lib lists the file.
- MilneADT and Suz20 were re-read at the locators above. No new work was cited, and no `needs-references.toml` was written.

## Maintainer notes

- **C01 (small correction): no edit now.** Pull requests 8224, 8268 and 8864 also add a SchemeAndStackFoundations §3.9, with different subjects. So do the board packages DivisorClassesOnSurfacesOverFiniteFieldsPartIII and TwistedBundlesAndHermitianPencilsPartIV/V. The second to merge renumbers its addition and its citations. Here those citations are 0.13, 1.2 and the contracts.
- **Part I.** Part I's accepted design lists this part's uses in its Downstream consumers. That list omits 1.2(b), 1.3(d), 2.7(c), 2.14, 3.9(c), 3.11(a), 3.11(e) and 3.12(d), which this roadmap also cites. Part I's package may want to add them; nothing here depends on that list. If Part I's package renumbers a cited clause, these citations follow it.
- **Needs lines of family suppliers.** The Needs lines name the family's board-only suppliers without ids and point to each layer's Dependencies, which list the ids. That is why `gate --sections` gives 0. Signing those ids on the Needs lines would give UNRESOLVED lines until those roadmaps are content pull requests. No finding of this round asks for it, and I left the form as the package wrote it.
- **F03.** If it is re-raised, it is a disagreement with triage C1 and the accepted design (Mathlib's site throughout, following the filed citation of DivisorClassesOnSurfacesOverFiniteFieldsPartIII), not a mathematical error. A person decides it.
- **Names.** No Lean name and no section id changed; other roadmaps' citations of this one are unaffected.
- No passage in the inputs asked for an action outside the job.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Notation (the site), Scope | Conventions, "Groups, sheaves and the site" | reworded. The site is cited as that of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, which is Mathlib's (F03, disputed). One sentence records that the formal library's statements concern its own site and its own comparison file. |
| §1 (f) | 1.1 (f) | reworded: "specialization maps", Part I's word (F01) |
| §2 (a), route | 1.2 route (a) | same as the filed route ("the modeled laws and make"): `power` modeled; `dlog`, `wild`, `scale` made (F02) |
| §10 (d), (e) | 3.10 (d), (e) | restored to the filed clauses: degree-one kernels divisible, completed `H⁰`, `D¹` in II 5.2, the content of 9.7, `H^r_c(U, A)(m) = 0` for `r ≥ 3`, the shift `[−1]`, the rational Tate-module term, 4.1.4 over `U`, the 4.2.x descriptions (F04) |

## Beyond the filed text

- In 1.2 route (a), the one-line reason why `dlog` is not modeled.
- In the Conventions, the sentence on the formal library's own site and its comparison file.
- In 3.10, small glosses: the exact-annihilator hypothesis of Milne III, 9.4; the index-one fibres of 9.7; what `N^CD` and `SD` denote; `A∨0`. Each was read in the source at the locators above.
