# Review of SmallRamificationAndAbelianVarietyBaseCasesPartII (pull request #5289 at 59bc19d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `95512ee`, together with the pull request's title and description. The one changed sentence, in "Scope and ownership", now lists FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22 and R07.6.11 among the sections that own the general Fontaine–Laffaille and ramification statements; all four exist at this head with the statements the roadmap consumes, and the description's row for `fl-acris-truncation` now agrees with the README. No finding. Accepted with two small corrections, both carried from the previous review and about text the change does not alter, and one format note, none blocking. One bookkeeping fact is left for the human reviewers.

## C01 — Two supplier gaps inherited from `main` remain declared

`gap:fl-acris-truncation` (§1.4 and its needs line, the Layer 1 dependencies, the contract under "From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheory", line 628) and `gap:completed-unramified-inertia` (§0.2, the Layer 0 dependencies, the contract at line 660) are on `main` already; this change introduces neither, and neither blocks. For the first, would state the killed-p `A_cris` realization in FiniteFlatGroupsAndIntegralPadicHodgeTheory as a new section at the end of Layer R07.3 (after §R07.3.22), with the locator Fontaine93 §3.1, and cite it. For the second, LocalFieldsRamification is a completed roadmap, so would state the identification of the absolute Galois group of Frac W(F̄ₚ) with inertia in G_ℚₚ as a section of this roadmap, with a sentence saying that it belongs with that roadmap's unramified extensions.

## C02 — The ownership paragraph lists ArithmeticGaloisRepresentations without §1.16

In "Scope and ownership", line 586, the sentence "Continuous representation operations, restrictions and global unramifiedness belong to ArithmeticGaloisRepresentations §§1.1–1.3, 1.6, 1.9 and 2.2" leaves out §1.16 (kernel fields of finite torsion representations), which the needs lines of §§1.5, 2.1 and 2.4, both dependency paragraphs and the supplier contract cite. A reader who looks there for the owner of the kernel-field dictionary does not find it. The repair of this round changed the first sentence of the same paragraph and left this one as it was. Would add "and kernel fields of finite torsion representations (§1.16)".

## N01 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, by #4856 and by #3027

The second and third to merge renumber their addition and its citations. The description says so in its note on other open pull requests; this roadmap's README does not cite that section.

## Previous findings

The review of `95512ee` had no finding (R01, …). Its small corrections and format note, one by one:

- C01 — repaired: line 586 now reads "FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.4–R07.3.17, R07.3.20–R07.3.22, R07.6.2–R07.6.5 and R07.6.11".
- C02 — repaired: the description's row now reads "Neither README states the divided-power presentation of `A_cris/p`, which Fontaine 1993, §3.1 gives; its identification with the supplier's `U_S` on objects killed by `p` has no locator."
- C03 — not repaired (inherited, not blocking): both tokens and both "must provide" contracts stand at lines 628 and 660. Written again as C01.
- C04 — not repaired: "ArithmeticGaloisRepresentations §§1.1–1.3, 1.6, 1.9 and 2.2" stands. Written again as C02.
- N01 — unchanged: the shared id stands, now with #3027 as a third adder. Written again as N01.

## Verified sound

Supplier citations of the changed passage:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, line 586 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.4–R07.3.17 | yes | yes | Fontaine–Laffaille modules through stable lattices; citation unchanged |
| Scope and ownership, line 586 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22 | yes (added by this pull request) | yes | weight zero unramified; rank-one inertia χₚⁱ mod pⁿ; lower-weight subobject splits; untouched since `95512ee` |
| Scope and ownership, line 586 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.6.2–R07.6.5 | yes | yes | Fontaine's numbering, Pₘ, lifting bound, finite-flat bound; citation unchanged |
| Scope and ownership, line 586 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.11 | yes (added by this pull request) | yes | c≥1, (p−1)c∈ℤ, Pₘ for all m>c ⇒ u≤c; untouched since `95512ee` |

Adversarial pass (the diff changes no statement; rows for statements the changed sentence cites):

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.6.11 as used by §1.7 | p=7, r=3, wild e=42 | c=1+3/6=3/2, (p−1)c=9∈ℤ; 252u≤252·(3/2+1/42)=384; 252u∈7ℤ, 378=7·54, 385>384 ⇒ u≤3/2 | holds | none |
| §R07.6.11, boundary of c≥1 | p=2, r=0; tame e>1 | c=1, (p−1)c=1∈ℤ; tame u=1≤c exactly at c=1 | holds; c≥1 needed | none |
| §R07.3.22 as used by §2.5 | p=7, r=3 | admissible pairs 0≤j<i≤3: 6 pairs; sub 𝔽₇(j), quotient 𝔽₇(i) as in §2.5; p=2 gives no pair | holds | none |
| Scope sentence, "generic ramification criteria … R07.6.11" | §R07.6.11 hypotheses | any complete K, perfect residue field, any finite Galois L/K: no weight or crystalline hypothesis, so generic | sentence true | none |

The rows for untouched statements stand as in the previous review, of `95512ee`.

- Changed passage: 1 sentence (line 586); 4 section ranges resolved in FiniteFlatGroupsAndIntegralPadicHodgeTheory at this head (headings of §§R07.3.4, R07.3.17, R07.3.20–R07.3.22, R07.6.2–R07.6.5, R07.6.11 opened). That README changed since `95512ee` in three hunks (§R07.4.15, §R07.6.12, its lists), none in a cited section; PadicPeriodRings §0.3 is untouched.
- Seeded sample: none of the fifteen targets falls in the changed passage; their check stands as in the earlier reviews.
- Pull request text against this head: title count 46 = 32+2+2+5+4+1 as the bullets give; 19 rows of declarations not closed counted; 24 README files and 4 `Suggested.lean` files changed, as stated; table row "§§R07.3.20–R07.3.22, R07.6.11" for this roadmap agrees with lines 244, 344, 382, 400; EnriquesSurfacesAndIntegralNonexistence does cite this roadmap's §§3.3 and 4.2 (its line 1053 and its supplier list). No sentence about this folder is contradicted; the folder's change against the base (24 lines, no heading or declaration removed) is covered by the first two bullets and the table.
- Record kept: 0 headings, layers or Lean declarations removed, retitled or added against the merge base.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration with `lake env lean`: two `declaration uses sorry` warnings (lines 62 and 76) and nothing else; no `set_option`, no sorry'd data.
- Overlap check: read SmallRamificationAndAbelianVarietyBaseCases, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicHodgeTheory; the local weight-zero, rank-one, oriented-splitting and refined-break statements are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22 and R07.6.11 and cited here; nothing else shared. #5417 also changes this roadmap; the two heads merge cleanly.
- Source independence: changed passages only; 1 changed sentence, a list of section numbers of another roadmap, compared with 1 source (Fontaine93), none shared; largest share Fontaine93, 32 of 37 source mentions; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layer 3 is Fontaine's 1993 vanishing of hⁱʲ for i≠j, i+j≤3 on smooth proper schemes over ℤ; Layer 4 is its K3 consequence, which Schröer (2023) uses to show that no Enriques surface exists over ℤ. Rests on the README and on Fontaine93, which was read.

## Not verifiable

- none: the changed sentence was checked against the supplier at this head. The description beyond the point where its quoted copy is cut was read only for what it says about this roadmap and about §7.10.3.

## Source issues

- none

## For the human reviewers

- **Declared gap bookkeeping.** The design plan for this roadmap still lists `gap:fl-weight-zero-unramified`, `gap:fl-rank-one-inertia`, `gap:fl-oriented-mod-p-splitting` and `gap:pm-remove-inverse-e`; at this head the README cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20, R07.3.21, R07.3.22 and R07.6.11 instead.
