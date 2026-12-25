# FIX-PKG-SimultaneousArithmeticRealizationPartII~2

Repair of the review REV-PKG-SimultaneousArithmeticRealizationPartII (one finding F01, P2; three small corrections C01–C03; no format note). Only `packages/SimultaneousArithmeticRealizationPartII/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P2) — not actionable in this package: it asks that this roadmap be ordered after SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII, a merge-order decision; the signed form it proposes gives 102 UNRESOLVED lines that the section check refuses while those three have no text in the repository

The finding is true as a description: those three suppliers are cited by name and id with no `§` on the *Needs:* lines and in the Dependencies, and no check reads them as edges. Its repair cannot be made in this package. The finding itself says the package "cannot pass both" and leaves the hold to the maintainers.

Evidence (this round, on a scratch copy `v1` with `§` put before every bare id of the four bare-cited suppliers, nothing else changed):

    sections: 105 finding(s) against a6590a295928 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Of these lines, 36 are SimultaneousArithmeticRealization, 23 ActivationOfProjectedProducts, 43 ActivationOfProjectedProductsPartII and 3 SimultaneousFeasibilityOfPricesPartIII. A typical line: `UNRESOLVED: …/README.md:174: SimultaneousArithmeticRealization §2.8: no roadmap has that name`. The brief counts every UNRESOLVED line as a defect of the README.

Status of the three, checked this round:
- none is on main, none is among the 126 open roadmap pull requests the brief lists, and none is in `ORDER.txt`;
- on the board each is a design with `needs_changes`: SimultaneousArithmeticRealization REV-DESIGN~2, ActivationOfProjectedProducts REV-DESIGN, ActivationOfProjectedProductsPartII REV-DESIGN~2.

No edit in this folder can put them in the merge order. Moving their notions down here would plan again what their filed texts plan, which the reviewer also rejects.

What changed, so that a reader is not misled by the bare form: one sentence at the end of the Conventions paragraph "The family and the numbering of its suppliers". It says that on the needs lines and in the Dependencies these three roadmaps and SimultaneousFeasibilityOfPricesPartIII are written as name plus id, with no section sign and the name repeated before each id, and that each citation is that roadmap's section of that id, as listed below the sentence. The ids and the statements are unchanged.

## C01 (small correction) — disputed

The facts in C01 are right. SimultaneousFeasibilityOfPricesPartIII is in `ORDER.txt` (line 547, before this roadmap at 599), and its §1.3 and §2.4 state what 3.6, 3.7 and 4.13 use; I checked this at its package head on the board, branch FIX-RT r2, 9dccbd6. But it has no content pull request and no folder on main. Restoring the sign on those three citations alone (scratch copy `v3`) gives:

    UNRESOLVED: …/README.md:301: SimultaneousFeasibilityOfPricesPartIII §1.3: no roadmap has that name
    UNRESOLVED: …/README.md:330: SimultaneousFeasibilityOfPricesPartIII §1.3: no roadmap has that name
    UNRESOLVED: …/README.md:499: SimultaneousFeasibilityOfPricesPartIII §2.4: no roadmap has that name
    sections: 3 finding(s)

The bare form gives 0 findings. So the bare form stays until that roadmap has a content pull request. The new Conventions sentence (F01) now names it among the bare-cited suppliers.

## C02 (small correction) — applied

In the remark closing 4.13, the old text said the reverse estimate is "for the machines of ready expeditions and at its own fee, … that roadmap's theorem". The new text cites SimultaneousFeasibilityOfPricesPartIII §4.13(f), the reverse estimate for every working machine with Forward(α, φ), φ ≥ 0, and Active(α, ψ), with error ψ + 6φ. With 4.13(a) and (d) it gives H_τ(U; f) ≤ H_(τ+{w})(U + w@0; T_w f) + 2·vol(a)/N + 6·s^8·vol a.

The same claim was repaired in two more places, and the contracts gained one entry:
- comparison item 3 now cites "SimultaneousFeasibilityOfPricesPartIII §4.13(f)";
- Scope and ownership: "§§1.3 and 2.4 and its own theorems" became "§§1.3, 2.4 and 4.13(f)";
- the contracts under SimultaneousFeasibilityOfPricesPartIII gained a bullet for §4.13(f).

The feet bullet of the Conventions now lists 4.13 among the places where feet are written U.

## C03 (small correction) — applied

The filed gloss line is now in the Notation bullet of the Conventions:
- W(a) = RowLabel(r) × slots(a), the set of wires, from SimultaneousArithmeticRealization §2.10(c);
- air(ξ) = site(row ξ, cell ξ);
- see_a : Label(a) ≅ (W(a) → R), the additive bijection of that section;
- cap(r, K) = mass(K)·log #R/E(r), from §2.10(d);
- core(ξ) = trimSite(row ξ, cell ξ), the trimmed site of a wire (§2.11), kept apart from the core of a cell.

I checked against the draft (FIX-DESIGN r3 branch): §2.10(c) and §2.11 have these objects but not the names air, see_a or core(ξ).

The rest of the pattern:
- 3.9 now takes these names from the Notation, and only cen, span, hop, trimSite, fuelSite and burner from §2.11.
- The contract line under SimultaneousArithmeticRealization now says "written W(a), air and see_a here" and "written core here".

The gloss sits in the Conventions, not in 3.9, so that 4.10 and 6.19 (which use the names but do not need 3.9) gain no needs edge.

## Checks

- **Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartII/Suggested.lean` from the content checkout: exit status 0, no message. The file is unchanged and declares nothing, so there was no `#check @name` comparison to run.
- **Dependency check** (edited README):

      depcheck: 121 roadmaps, 556 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line. The counts differ from the review's 124/567 because the open-head index changes between runs. The README before the edits gave 124/567 earlier in this round, and the scratch copy `v3` gave 120/547 minutes later.
- **Section check** (edited README):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580)
      sections: 0 finding(s) against a6590a295928 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Gate failures listed in the brief: none.

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (Notation), 3.9 | SimultaneousArithmeticRealization §2.10(c) | draft only (FIX-DESIGN r3) | yes | wires of a shape, site of a wire, additive reading of labels on wires |
| Conventions (Notation), 3.9 | SimultaneousArithmeticRealization §2.10(d) | draft only | yes | cap_r(K) = mass(K)·log #R/E(r) |
| Conventions (Notation), 3.9 | SimultaneousArithmeticRealization §2.11 | draft only | yes | trimSite(i, c) and the trimmed site of a wire; core of a cell used to build trimSite |
| 4.13 (remark) | SimultaneousFeasibilityOfPricesPartIII §4.13(f) | yes, package head on the board | yes | (i) trampoline with ℓ = ψ, ε = 2φ; (ii) error ψ + 6φ, needs the machine to work, φ ≥ 0 |
| 4.13 (remark) | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, package head on the board | yes | (b): bounce with error ℓ + 3ε |

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.13 remark: error 2·vol(a)/N + 6·s^8·vol a | vol a = 0 | φ = ψ = 0, error 0; 4.12(b) also gives 2·0/N = 0 | consistent | none |
| same | vol a = 1, N = 10^6, s = 10^(−6) (arithmetic only) | ψ = 2·10^(−6), 6φ = 6·10^(−48); ψ + 6φ ≈ 2.000…·10^(−6) > 2·vol(a)/N of 4.12(b) | "smaller loss" of 4.12(b) holds when vol a > 0 | none |
| same, hypotheses of SimultaneousFeasibilityOfPricesPartIII §4.13(f) | φ = s^8·vol a | φ ≥ 0 as vol a ≥ 0; machine works by 4.13(a); Forward for every shape, Active needs the activation inequality and vol a ≤ H² (4.13(d)); b = 0 in (f)(ii) | all supplied | the remark states the activation inequality and vol a ≤ H² |
| ℓ + 3ε = ψ + 6φ | ℓ = ψ, ε = 2φ | ψ + 3·2φ = ψ + 6φ | holds | none |
| W(a) = RowLabel(r) × slots(a) | count of wires; the empty shape | Σ over wires of mass(air ξ) = #r·Σ_z Σ_i mass(site(i, cell z)) = #r·2N·μ(a) = #(r × rows)·μ(a), as §2.10(c) says; no slots gives W(a) = ∅ and Label(a) ≅ (∅ → R), a point | agrees with the 3.9 Check on the empty shape | none |
| core(ξ) ⊆ air(ξ) | trimSite(i, c) = rect(cen, (1 − s^5)·span) inside site(i, c) = rect(cen, span) | widths (1 − s^5)·span ≤ span | holds, as 6.19 uses | none |
| core(ξ): wrong variant | the core of a cell core(node(i, c), s^5) | a cell, not a sector, so no signal is typed on it | excluded by the sentence added | added the distinction |
| cap(r, K) | 4.12(a) form mass(K)·log #R·n/Z(r) | n/Z(r) = 1/E(r), so the two forms agree | consistent | none |

## Beyond the filed text

- The remark closing 4.13 now states the bound that SimultaneousFeasibilityOfPricesPartIII §4.13(f) gives for machine(t, r), and the contracts list §4.13(f). These are a comparison and a consequence, not targets.
- A Conventions sentence states how the four bare-cited suppliers are written on the needs lines and in the Dependencies.

## Doubts about the filed text

None.

## For the maintainer

- F01 is for a human. SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII supply Layers 2–6 and are in no merge order (their designs are `needs_changes`). Nothing mechanical holds this roadmap behind them. When their designs are accepted they must be placed before this roadmap in `ORDER.txt`. When each gains a content pull request, its bare citations here should be signed (`Name §id`) and the section check rerun.
- SimultaneousFeasibilityOfPricesPartIII is ordered correctly. Its citations here can be signed once it has a content pull request.
- No name or id that other roadmaps cite changed.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Owned elsewhere (the Part I gloss: W(a), air(ξ), see_a, cap(r, K), core(ξ)) | Conventions, "Notation"; Exact supplier contracts (SimultaneousArithmeticRealization §2.10, §2.11) | reworded; moved into the Notation (C03); citations of SF-III, AP, AP-II and Part I unchanged in roadmap and id |
| §9 The hop problem, warm tables and the table fee | 3.9, opening sentence | reworded (names now from the Notation); statements (a)–(e) same |
| §13 The translation machine | 4.13 | same; only the closing remark, which the filed text does not have, changed (C02) |
