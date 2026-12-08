# Review of DerivedDeRhamCohomology (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `18b4017`. The small correction and the format note of the previous review are both repaired, and every citation of PadicPeriodRings in this README was resolved again against the PadicPeriodRings README at this head, whose Layers 1 and 2 were reorganised in the meantime. No finding remains; two small corrections do not block, and nothing is left for a human to decide.

## C01 — The finite-`K` / general-base split of the PadicPeriodRings citations describes that roadmap's earlier layout

A reader who follows "§2.1 `PadicFieldCompletion`" to find the construction of the completed algebraic closure for an arbitrary perfect residue field now finds only its use. At this head PadicPeriodRings Layer 1 is stated for every `K` of its Conventions: §1.1 constructs `PadicFieldCompletion` and the action ("Construct `PadicFieldCompletion`, the valued completion `C_K` …"), §1.9 proves `tateSen_H0` for general `K`, and §2.1 opens "Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2" and adds the comparison with Mathlib's `ℂ_p`. In `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` the sentences "For finite `K/ℚ_p`, use PadicPeriodRings §1.1 … For arbitrary perfect `k`, use … §2.1 `PadicFieldCompletion`" (§5.11, lines 4553–4556 and 4566–4567), "the finite-`K` case of `tateSen_H0` proved in its §1.9" (§5.15, lines 4722–4724, 4733), and the scope bullet and two supplier-table rows (lines 5349–5352, 5474–5475) still present §§1.1–1.9 as the finite-`K` theory. Nothing cited is absent (each name occurs in the section cited, and §2.8 still states `tateSen_H0` for the general base), so no stated result is affected. Would cite §§1.1–1.2 for `PadicFieldCompletion` and its action and §1.9 for `tateSen_H0` without the finite-`K` restriction, keeping §2.1 for the identification with Mathlib's `PadicComplex` when a valued embedding is given.

## C02 — Two layer titles in the pull request's description differ from the head

The description lists Layer 4 as "The Fontaine divided-power envelope and its principal presentations" and Layer 7 as "Fixed fields, comparison-isomorphism predicates, implications and the fundamental exact sequence". The PadicPeriodRings README at this head has "Layer 4: The principal Fontaine divided-power envelope" and "Layer 7: Fixed fields, regularity and the fundamental exact sequence". This README cites the layers by section number and by the title of Layer 3 only, which agrees, so nothing here depends on it; the description would give the titles as the head has them. The count "eight layers with 42 numbered sections" agrees with the head (6 + 9 + 8 + 3 + 3 + 6 + 3 + 4).

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for.

- C01 (small correction) — repaired: §5.14 now reads "For arbitrary perfect `k`, use PadicPeriodRings §§3.1–3.3, 5.1 `generalBasePeriodRings`" (line 4694), agreeing with its `*Needs:*` line.
- N01 (format note) — repaired: line 4727 reads "§§4.1–4.3's completed envelope"; line 4694 has two signs; all six places now read "*De Rham period rings*", the title of PadicPeriodRings Layer 3 at this head.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §5.14: `B_dR⁺` complete DVR, residue `C`, `gr^k ≅ C(k)`, k ≥ 0, cited to PadicPeriodRings §§3.1–3.3 | k = 0, 1; `g(t)` | §3.1: complete DVR with residue `C_K`, Galois action. §3.3: `Filⁱ = tⁱB_dR⁺`, `g(t) = χ(g)t`, so gr⁰ = C, gr¹ = C(1), positive twist. README: same. | Agree | None |
| §5.14: general base via §§3.1–3.3, 5.1 `generalBasePeriodRings`; injective `A_cris → B_dR⁺` from §4.3's envelope | where the name and the injectivity stand | `generalBasePeriodRings` is the first item of §5.1; §5.1 gives `A_cris → B_dR⁺`, `log[ε] ↦ t`, `B_cris → B_dR` injective; §4.3: `A_cris` p-torsion-free, so it embeds in `B_cris`. §§5.2–5.6 unused. | Narrowed range is right | None |
| §5.14 separatedness of the PD filtration of `A_cris` | `∩ Filⁿ` | `Filⁿ A_cris → Filⁿ B_dR⁺ = tⁿB_dR⁺`; intersection in a DVR is 0; injectivity gives `∩ Filⁿ A_cris = 0`. | Holds | None |
| §5.15: `H⁰(G_K, Fil² B_dR⁺(−1)) = 0`, citing §1.9 and §2.8 `tateSen_H0` and §§4.1–4.3, §5.1 | graded pieces j = 2, 3; i = 0 | Pieces `C(j−1)`, j ≥ 2: twists 1, 2, …, all nonzero; §1.9 and §2.8 both give H⁰(C(i)) = 0 for i ≠ 0, K for i = 0. Limit of zeros is zero. | Holds; both locators carry the statement | None (C01 on the finite-`K` label) |
| §5.11: `PadicFieldCompletion` cited at §2.1 | where it is constructed at this head | Constructed in §1.1 (general `K`); §2.1 uses it and compares with `PadicComplex`. Name occurs in both. | Resolves; label out of date | C01 |

The rows for the untouched statements stand as in the previous review, of `18b4017`.

- Source locators checked against the text: 1 of the 2 in the one sampled target that falls in a changed passage (§5.14): [Bhatt12], Remark 9.17, p.38, read (Bhatt12 lines 1856–1860): complete DVR, residue field, graded pieces, Tate's theorem; supports the statement. [Fon94] not readable (below). The changed lines themselves alter no source locator.
- Cross-roadmap citations resolved: all 39 lines of the README naming PadicPeriodRings, against its README at this head (§§1.1, 1.2, 1.9, 2.1, 2.8, 3.1–3.3, 4.1–4.3, 5.1 read in full, with its change since `18b4017`); 0 unresolved, 1 label out of date (C01).
- Library declarations opened: none; no Lean statement and no library name changed.
- Record: 0 headings removed or added, 8 layers kept with their titles; `Suggested.lean` unchanged.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: eight `sorry` warnings (lines 63, 73, 85, 96, 111, 139, 166, 181), nothing else. Automatic checks: all passed.
- Dependency output: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Files outside the folder: all changes of the pull request lie in its 43 roadmap folders (this one and the 42 others, each with its own review); none elsewhere.
- Pull request text: read against this head; the sentences on consumer citations, on Lean ("documentation only": this folder's `Suggested.lean` is untouched) and on the overlapping pull requests hold; two layer titles differ (C02).

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology, and PadicPeriodRings Layers 1–5 at this head; the `O_C` principal envelope, its completion and the period maps: PadicPeriodRings Layers 4–5; the envelope for general rings and its identification at `O_C`: DerivedDeRhamCohomology §PD.7; nothing else shared. Four other open pull requests conflict with this head in this README; the description states the order (this one first, the others rebased).

Source independence: changed passages only; 7 changed lines compared with 1 source (Bhatt12, at Remark 9.17), none shared: each change alters only a section number or the title of another roadmap's layer; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–5 are the derived de Rham theory of Illusie and of Bhatt (2012), whose identification of `A_cris` with p-completed derived de Rham cohomology of `O_C` (§5.12) recovers Fontaine's period rings (Fontaine 1994) used in the crystalline comparison theorems; from the README's summary and its citations of [Bhatt12] and [Fon94].

## Not verifiable

- [Fon94], §§4.1.1–4.1.3, p.83 (§5.14, expansions and injectivity of `A_cris → B_dR⁺`): no legal copy found through the sources service; the locator is untouched by this change and was not checked against the text.

## Source issues

- **Misprint** in Bhatt12 at Remark 9.17, printed page 38: the source says the graded pieces of the plus ring are the twists for every integer k; it should be the graded pieces of `B_dR` (or k ≥ 0 for the plus ring); affects nothing.

## For the human reviewers

- none
