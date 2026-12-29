# Review of AbelianSchemesAndArithmeticModuli (pull request #9836 at 4e128d6)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the title and description, read against this head and against the heads of the three overlapping pull requests, state nothing the files contradict; the earlier correction about #9941 is repaired in the prose and in the generated blocks. There are no findings and no small corrections; two format notes are carried, neither blocking. The uncertified SGA 7 source remains for a human to weigh.

## N01 — The notation for the classes in §A2.12 could identify the Picard group

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 1215, saying that `(1 × g)^*[B] = (f × 1)^*[C]` is an equality in `Pic(X ×_S Y′)` would identify the classes explicitly. Carried unchanged.

## N02 — The SGA 7 reference still ends with bookkeeping wording

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 5614, “cited by its locator” could be omitted: it adds no bibliographic information. Carried unchanged.

## Deferred findings

- D01 — resolved: the `depends-on` block lists #9941 and the shared-folder order reads #9810 → #9941 → this pull request → #9835 → #9838.

## Previous findings

- C01 — repaired: the description now says AbelianDualityAndLiftingPartII “is supplied by #9941, which must merge first” and that rebasing keeps its addition beside §A2.12; the generated blocks name #9941 (D01).
- N01 — not repaired: the ambient Picard group remains implicit at line 1215; retained as N01.
- N02 — not repaired: the bibliography entry still ends “cited by its locator”; retained as N02.

## Verified sound

| statement | instances tried | values computed on the construction side | values required by the statement | result; change |
|---|---|---|---|---|
| §A2.12, last Check (the description names it: “the last Check stated over a connected base”) | `Y = 𝔾_m`, trivial biextension; `S` connected; `S = Spec(k × k)` | Splittings at `0` are `Hom(𝔾_m, 𝔾_m)` = locally constant `ℤ`-valued functions: `ℤ` when connected; `ℤ²` on `Spec(k × k)`, e.g. `(y^1, y^2)` | “one for each `a ∈ ℤ`” over a connected `S` | Agrees; without connectedness the count `ℤ` is false, so the hypothesis the description reports is the one needed. No change. |
| §A2.12, Mumford-bundle Check (the description names it: “the normalized Mumford-bundle example”) | `L = O(e)` on an elliptic scheme `π : E → S`; restriction to the axis `E × e` | `m^*L ↦ L`, `p₁^*L^(−1) ↦ L^(−1)`, `p₂^*L^(−1) ↦ π^*(e^*L)^(−1)`, `q^*e^*L ↦ π^*e^*L`; product `O` | Trivial on the axes; without the last factor `π^*(e^*L)^(−1)` remains | Agrees. No change. |

Rows for untouched statements stand as in the previous review, of `4e128d6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A2.12 | SchemeAndStackFoundations §1.15 | yes, main | yes | Torsors, torsor classes and the multiplicative group. |
| A2.12 | SchemeAndStackFoundations §1.16 | yes, main | yes | Contracted products and twisting. |
| A4.15 | SchemeAndStackFoundations §1.15 | yes, main | yes | Torsors and their local trivialisations. |
| A4.15 | SchemeAndStackFoundations §1.16 | yes, main | yes | Contracted products for the row operations. |
| A4.15 | JetSchemesAndArcSpaces §5.2 | yes, main | yes | Kernels of truncation: the Lie functor at level zero. |

- Description against the head: the folder's change is 127 inserted lines, no deletion, three added headings (§A2.12, §A4.15, `From JetSchemesAndArcSpaces`), the Layer A4 Dependencies entry and the SGA 7 bibliography entry, as the description lists; outside the four folders the pull request changes only its own fingerprint record.
- Description against the sibling heads: #9810 (`f7d698f`) has §A2.12 differing from this head in exactly the citation key, the needs line and two Checks; #9941 (`f94006c`) adds “Polarized abelian schemes over directed colimits of rings” before the Layer A2 Examples; #9835 (`0cb9f20`) adds an §A4.15 on first étale cohomology over a separably closed field. Each is as the description says.
- Supplier sections the description names exist at this head: GaussManinAndKatzPCurvature §2.5, ReductiveGroupsPartII §RG2.3.11 and its one consumer line under Downstream consumers.
- Library: `CategoryTheory.ShortComplex.baerSum` and `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum` are declared in `TauCeti/Algebra/Homology/Ext/BaerSum.lean` at the pin.
- Fingerprints: eighteen transitions in this folder (Layer A4 and its seventeen sections A4.1–A4.14), all recorded and read as editorial; the only change is the Dependencies sentence scoped to the new §A4.15, which requires nothing more of the existing sections. The description's count is right.
- Automatic checks: every worker check passed (targeted build, dependency, section and supplier-gap checks); none set aside. `lake env lean` on `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` exited 0 with 21 warnings, all `sorry`. `metadata.toml` has `core = true`.
- Seeded sample: none of the sampled targets lies in a changed passage (zero lines changed since `4e128d6`); no external locator changed.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 169 roadmaps, 1171 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 9839cf057eb4 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared. The two ids added twice (§A2.12 with #9810, §A4.15 with #9835) and the conflicting heads of #9810, #9835 and #9941 each have a stated order in the description: one §A2.12 with this pull request's text, and the second to merge of #9835 and this one renumbers its §A4.15 and its citations.

Source independence: changed passages only; no passage of the folder changed since `4e128d6`, so zero passages compared with zero sources; no layer added, removed or reordered, and the earlier arrangement assessment stands. SGA7VII remains uncertified.

Research link: README A4.2 relates vector extensions to Mazur–Messing (1974), through Maculan and Illusie, and to degree-one de Rham cohomology. CrystalsAndSyntomicWindowsPartII §3.5 uses A4.15 to construct notes and pulses on its stated route toward function-field Birch–Swinnerton-Dyer comparisons. This connection is recorded from the two READMEs.

Scope: mainstream mathematics — the added §A2.12 is the repair the previous review asked for; biextensions by `𝔾_m` are those of Grothendieck, SGA 7 I, Exposé VII (Springer LNM 288, 1972; venue as the bibliography gives it, text not opened). §A4.15 and the roadmap stand as in the previous review; a maintainer ruled the pull request in scope.

## Filed text

Filed text: none found.

## Not verifiable

- SGA7VII, Exposé VII: settled as uncertified; its text and wording comparison remain unverified.
- Mazur–Messing, Springer LNM 370 (1974): not read; carried from the previous review.
- The description's phrase “module-system warnings” for this folder's targeted build: direct elaboration of the file shows `sorry` warnings only; the build's own output was not rerun.

## Source issues

- none

## For the human reviewers

- Not tested: SGA 7 I Exposé VII (`SGA7VII`, cited in §A2.12, `README.md` line 1200) remains uncertified; its wording and arrangement were not compared with that previously reviewed addition.
