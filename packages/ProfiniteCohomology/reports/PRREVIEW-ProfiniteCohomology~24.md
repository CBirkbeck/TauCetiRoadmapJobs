# Review of ProfiniteCohomology (pull request #7247 at 9bb12c3)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 78 changed lines since `c41578b`. The new Layer 14 (§§14.1–14.3), its scope entry and its sentence in the overview were read in full, each statement and Check recomputed, its supplier citations opened, and its use in StableSetsOfPrimes and ArithmeticGaloisDuality read. Two findings: the dimension formula `cd_p(∗_X 𝒢) = sup_x cd_p G_x` of 14.2 is false for a general class `c` when the supremum is `0` (and contradicts the exact sequence stated just before it), and Layer 14 makes ProfiniteProPGroups, a declared consumer of this roadmap, one of its suppliers. There are three small corrections and one format note, none blocking; the text of the one source the layer cites could not be read, which is left to the human reviewers.

## R01 (P2) — For a class `c` other than the `p`-groups, `cd_p(∗_X 𝒢) = sup_x cd_p G_x` fails when the supremum is `0`

In 14.2 (lines 3689–3690) the text concludes "Consequently `cd_p(∗_X 𝒢) = sup_x cd_p G_x` and `scd_p(∗_X 𝒢) = sup_x scd_p G_x`", for the full class `c` of the layer's opening, which names "all finite groups" as an instance in use. Take `c` all finite groups, `X` two points, `G_x = ℤ/2` at both, `p = 3`. The free profinite product is `Ẑ ⋊ ℤ/2`, which contains `ℤ₃`, so `cd_3 = 1` and `scd_3 = 2`, while `cd_3(ℤ/2) = scd_3(ℤ/2) = 0`. The section's own exact sequence shows it: for `A = ℤ/3` with both generators acting by `−1`, `A^G = 0`, `A/A^{G_x} = A` and `H¹(G_x, A) = 0`, so `0 → 0 → A → A ⊕ A → H¹(G, A) → 0` gives `H¹(G, A) ≅ ℤ/3 ≠ 0` on a `3`-primary module. ArithmeticGaloisDuality §R02.3.1a takes free products for a general `c`, so a reader there can meet this case.

What the sequence does give: `cd_p G_x ≤ cd_p(∗_X 𝒢) ≤ max(1, sup_x cd_p G_x)`, hence equality when the supremum is at least `1`; and equality without proviso for `c` the finite `p`-groups, where `cd_p G_x = 0` forces `G_x = 1`. For `scd_p` the same argument needs the supremum to be at least `2` (degree `2` on a torsion-free module is degree `1` on a torsion one, where the kernel term appears), which again is automatic for `c` the `p`-groups. The smallest repair is to state the two equalities for `c` the finite `p`-groups (the case StableSetsOfPrimes §4.6 uses) and, for a general class, with these provisos; the example above would serve as the negative-control Check.

## R02 (P2) — Layer 14 takes ProfiniteProPGroups as a supplier, and ProfiniteProPGroups is a consumer of this roadmap

The needs lines of 14.1 and 14.3 (lines 3671 and 3708) cite "ProfiniteProPGroups Layers 3 and 10" and "ProfiniteProPGroups Layer 3". The same README lists that roadmap under Downstream consumers ("Completed/ProfiniteProPGroups, Layers 5–7, consumes the five-term sequence, dimension theory and cup pairing", line 3825), and `Completed/ProfiniteProPGroups/README.md` has a contract "From TauCetiRoadmap.ProfiniteCohomology" for Layers 1–3, 5, 7 and 10–12; its Layer 10 rests on its Layer 6, which needs Layers 5, 7, 10 and 11 here. No section-level cycle arises, since nothing in Layers 0–13 needs Layer 14, but the two roadmaps now supply each other, and before this change the supply ran one way. No line of the README at the merge base names ProfiniteProPGroups in a needs line.

What Layer 14 uses of it is in the pinned Tau Ceti, so the edge can be dropped without losing anything: cite `TauCeti.FiniteGroupClass` (`TauCeti/GroupTheory/FiniteGroupClass.lean`), `TauCeti.freeProCPointed` with `TauCeti.isProC_freeProCPointed` (`TauCeti/Topology/Algebra/Group/Profinite/Free/Pointed/Basic.lean`) in 14.1, and for the surjectivity step of 14.3 `TauCeti.IsProP.surjective_iff_surjective_frattiniQuotient` (`TauCeti/Topology/Algebra/Group/Profinite/ProP/Surjective.lean`), in place of the two roadmap citations. If the citations are kept instead, the description should say that this roadmap gains ProfiniteProPGroups as a supplier.

## C01 — In 14.2 the restricted sum `⊕'_x A/A^{G_x}` and the "`c`-parts" are not defined

The restricted sum is defined (lines 3683–3685) only for the groups `Hⁿ(G_x, A)`, but the exact sequence uses `⊕'_x A/A^{G_x}`, which is not `H⁰`; and "the terms `A`, `A^G` and `A/A^{G_x}` are replaced by their `c`-parts as in the source" (line 3689) uses a term the README does not define, for a text a reader may not hold. The replacement matters: for `c` the `2`-groups, `G = ℤ/2 ∗ ℤ/2` and `A = ℤ/3` with sign action, the sequence as displayed would read `0 → 0 → ℤ/3 → (ℤ/3)² → 0`, which is not exact. One sentence each would do: the restricted sum of the `A/A^{G_x}` (the same finite-level condition), and the `c`-part of `A` as the sum of its `p`-primary components over the primes `p` with `ℤ/p` in `c`.

## C02 — "The layer follows [NSW, Ch. IV §3]" (line 3649)

The roadmap's layers are named by their mathematics and cite sources by locator; this sentence presents the layer as a source's section, and it is not accurate for 14.3, whose source is NSW Ch. I §6. "Sources: [NSW, Ch. IV §3] for 14.1–14.2 and [NSW, Prop. 1.6.15] for 14.3", or dropping the sentence (each statement already has its locator), would be right.

## C03 — Untouched text: `README.md`, §3.4, line 945, "so that it replaces them"

The sentence asks that the cochain-induced `R`-module structure replace the two pinned `ZMod n` instances, but the structure of 3.4 is introduced for discrete `M` with `[SMulCommClass G R M]`, while the pinned instance on `H²` (`TauCeti/RepresentationTheory/Homological/ContCohomology/H2ZMod.lean`) is stated for every topological module with no such hypotheses. Replacing as written would lose it on non-discrete coefficients. Ending the sentence at "is theirs" (where both are defined) would be right. The change does not touch or affect this passage; it is a remark for a separate pull request.

## N01 — Whole layers on the needs lines of 14.2 and 14.3

"Layers 4–6, 10 and 11" and "Layer 5" name whole layers where a few sections are used (§5.5 for the five-term sequence of 14.3; §11.1 for `cd_p` and `scd_p`); naming the sections lets 14.3 be scheduled after §5.5 alone.

## Previous findings

The previous report on this folder was of another revision (pull request #3177, accepted, no finding). Its C01 (§3.4, "replaces them") stands in untouched text at this head: C03 above. Its C02 concerned that pull request's description and does not apply here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 14.1 Check: constant bundle `ℤ_p × X`, `c` = `p`-groups | morphisms to pro-`p` `H` | fibrewise homs `(a, x) ↦ f(x)^a` ↔ continuous `f : X → H`; pointed maps `(X ⊔ ∗, ∗) → H` ↔ same | true | none |
| 14.1: `X` a point; `X` finite | `X = {x}`; two points | universal property is that of `G_x`; of the finite free pro-`c` product | true | none |
| 14.1 discrete family over `I ∪ {∗}` | `I = ℕ`, `G_i = ℤ/p` | morphisms to `H` = families of homs tending to `1`; total space is the one-point compactification of `⊔ G_i` | consistent | none |
| 14.2 exact sequence | two factors, trivial action; two factors `ℤ/p`, `A^{G_i} = 0`, `c` ∋ `p` | trivial: `0 → A → A → 0 → Hom(G,A) → ⊕Hom(G_i,A) → 0`; second: `Z¹(G) = ∏Z¹(G_i)`, kernel `Aⁿ/A` = coker(`A → ⊕A/A^{G_i}`) | true for `c`-torsion `A` | none |
| 14.2 sequence, `A` not `c`-torsion | `c` = `2`-groups, `ℤ/2 ∗ ℤ/2`, `A = ℤ/3` sign | displayed: `0 → 0 → ℤ/3 → (ℤ/3)² → 0 → 0`, not exact; with `c`-parts (`0`): exact | needs the `c`-part clause, undefined | C01 |
| 14.2 `cd_p = sup`, `scd_p = sup` | `c` all finite, `ℤ/2 ∗ ℤ/2`, `p = 3`; pro-`p`, `ℤ_p ∗ ℤ_p` | left `cd_3 = 1`, `scd_3 = 2`; right `0`, `0`. Pro-`p`: `1 = 1`, `2 = 2` | false for general `c` at sup `0` | R01 |
| 14.2 Check: `H¹(∗_i G_i, ℤ/p) = ⊕_i Hom(G_i, ℤ/p)` | `I` infinite, trivial action | `A/A^{G_x} = 0`; homs tending to `1` into finite `ℤ/p` have finite support | true | none |
| 14.2 Check: `cd_p` of products of `ℤ_p`, of one with `ℤ/p` | `ℤ_p ∗ ℤ_p`; `ℤ/p ∗ ℤ_p` | free pro-`p`, `cd_p = 1`; contains `ℤ/p`, `cd_p = ∞` | true | none |
| 14.3 criterion | `ℤ_p → ℤ/p`; identity; `1 → ℤ/p` | inflation `ℤ/p → ℤ/p` bijective, `H²`: `ℤ/p → 0` not injective; identity both hold; `H¹`: `ℤ/p → 0` not injective | true, Check discriminates | none |
| 14.3 route | five-term for `N = ker φ` | `H¹(G) ≅ H¹(G')` and `H²(G) ↪ H²(G')` give `H¹(N)^{G'} = 0`; pro-`p` group on a nonzero `p`-primary module has fixed points, so `H¹(N) = 0`, `N = 1` | sound; §5.5 covers closed normal `N` | none |
| Opening of Layer 14: `FiniteGroupClass` "with these closure properties" | fields at the pin | trivial group, isomorphism, subgroups, quotients, extensions; finite products follow from extensions | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | ProfiniteProPGroups Layer 3 | yes (`Completed/ProfiniteProPGroups`, Layer 3: pro-`p` groups, Frattini theory) | yes | consumer of this roadmap: R02 |
| 14.1 | ProfiniteProPGroups Layer 10 | yes (free pro-`C` groups on profinite spaces, `TauCeti.freeProCPointed`) | yes, the object of the first Check | R02 |
| 14.3 | ProfiniteProPGroups Layer 3 | yes (Burnside surjectivity) | yes | R02 |

- Source locators checked against the text: 0 of 10 (all NSW, text not readable); the mathematics of each was recomputed instead. No section of the seeded sample falls in the change; §5.5 and §0.3, which the change cites, were read for what 14.3 and 14.1 use.
- Library declarations opened at the pin: `TauCeti.FiniteGroupClass` (`GroupTheory/FiniteGroupClass.lean`), `TauCeti.freeProCPointed`, `TauCeti.isProC_freeProCPointed` (`Free/Pointed/Basic.lean`), `TauCeti.IsProP.surjective_iff_surjective_frattiniQuotient` (`ProP/Surjective.lean`), the `ZMod n` instance of `ContCohomology/H2ZMod.lean`.
- Cross-roadmap citations resolved: 3 outgoing (table); incoming uses read in StableSetsOfPrimes §§4.5, 4.6 (pro-`p` case of 14.2 and 14.3) and ArithmeticGaloisDuality §R02.3.1a (14.1, general `c`).
- Record: 14 layers at the merge base, all kept with their titles; one layer added; no heading or Lean declaration removed.
- Duplication: no free product over a profinite space, no `H¹`/`H²` isomorphism criterion and no NSW 4.3 or 1.6.15 statement in the pinned Tau Ceti, on main, or at the open heads searched; the free pro-`C` group on a pointed space is Tau Ceti's and is cited, not restated.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c41578b4ba04 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, `sorry` the only warning (two declarations); the file is unchanged, so signatures and the padding probe stand as on main.
- Changes outside the folder: only the two sibling roadmap folders the pull request owns.

Overlap check: read ProfiniteProPGroups (Completed, on main), ArithmeticGaloisDuality and StableSetsOfPrimes (this pull request), LocalGaloisGroups and QuadraticFormInvariants scope lines; free pro-`C` groups on pointed profinite spaces are owned by ProfiniteProPGroups Layer 10 and Tau Ceti and are cited; free products of bundles and their cohomology are owned here alone; nothing shared.

Source independence: changed passages only; 0 passages could be set beside a source text (the 10 added locators are all to NSW, not readable); largest share NSW, text and table of contents not read; by the README's own locators the new layer pairs 14.1 ↔ 4.3.1–4.3.12, 14.2 ↔ 4.3.13–4.3.15, 14.3 ↔ 1.6.15, an order the needs lines force (14.2 needs 14.1).

Research link: Layer 14 supplies the free products and the isomorphism criterion in which Riemann's existence theorem for stable sets (Ivanov 2016, Thm. 5.1(B)) is stated and proved in StableSetsOfPrimes; the roadmap as a whole is the Galois-cohomology language of Neukirch–Schmidt–Wingberg (2008). Rests on the READMEs.

Scope: mainstream mathematics — the added statements are attributed to Neukirch–Schmidt–Wingberg, Cohomology of Number Fields, 2nd ed., Springer Grundlehren 323, 2008 (§4.3 and Prop. 1.6.15); venue from the publisher's catalogue, text not read; no statement is the contributor's own, and StableSetsOfPrimes uses each.

## Not verifiable

- NSW Defs. 4.3.1, 4.3.2, 4.3.4, 4.3.5, 4.3.13, Lemma 4.3.3, Prop. 4.3.6, Thms. 4.3.12, 4.3.14, Cor. 4.3.15, Prop. 1.6.15: the text is recorded as uncertified and is not in the sources cache; numbers and hypotheses were not compared, in particular whether Cor. 4.3.15 carries a proviso and how Thm. 4.3.14 treats modules that are not `c`-torsion.
- Ownership against open pull requests whose files were not provided (for instance a roadmap on decomposition groups of number fields that the description mentions) was not checked beyond the search of the open heads.

## Source issues

- none

## For the human reviewers

- Not tested: every locator the change adds is to NSW, whose text could not be read; wording and arrangement of Layer 14 were not compared with NSW §4.3.
- Placement: the description says Layer 14 would belong to ProfiniteProPGroups, which is archived, and puts it here; 14.1 is group theory with no cohomology (`TauCetiRoadmap/ProfiniteCohomology/README.md`, scope item 13).
