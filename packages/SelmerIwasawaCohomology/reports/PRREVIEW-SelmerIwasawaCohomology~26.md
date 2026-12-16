# Review of SelmerIwasawaCohomology (pull request #6636 at b8ec3cd)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 12 changed lines since `36dba3e`. The six replaced lines (the route and *Needs* line of §2.14, the *Needs* lines of §§3.5 and 3.15, the route of the stalk statement in §3.15, and the Dependencies of Layer 3) were read against the pinned Tau Ceti: the five declarations now cited exist there and give the tame quotient, the pro-`ℓ` wild inertia and `Gal(K^ur/K) ≅ Ẑ` that the routes use, and no statement changes. One finding blocks, and it is not in this folder: the pull request also commits three generated files under `goals/`, which now conflict with `main`. There are two small corrections and no format note; one question about the `goals/` files is left for a human.

## R01 (P2) — The pull request rewrites three generated files under `goals/`, and two of them now conflict with `main`

Besides its 20 roadmap folders the pull request changes `goals/DIAGNOSTICS.md` (10 lines removed), `goals/GRH-items.md` (58 lines changed) and `goals/LMFDB-items.md` (12 lines changed). These lie outside every roadmap folder, and `goals/README.md`, under "Pull requests that change a roadmap", says that the author of a roadmap change does not regenerate the items files: the workflow that writes the umbrellas on `main` does. The consequence is already visible: `git merge-tree --write-tree origin/main HEAD`, with `main` at `fd432a3`, reports content conflicts in `goals/DIAGNOSTICS.md` and `goals/GRH-items.md`, because `main` has regenerated them since the branch last merged it, and it will do so again after every merge.

The smallest change: restore the three files to their state on `main` (`git checkout origin/main -- goals/DIAGNOSTICS.md goals/GRH-items.md goals/LMFDB-items.md`). The held-item counts stay in the description, where they already are; its sentence "The generated GRH and LMFDB lists reflect the repairs shared with those goals" then goes, or says that `main` regenerates the lists after the merge.

## C01 — The *Needs* line of §3.5 no longer names the tame quotient its route uses

The route of §3.5 (i) rests on `H¹(I, T)` being finitely generated over `ℤ_p`, and the paragraph `### From TauCetiRoadmap.LocalFieldsRamification` (line 3252) says this finite generation is derived in §§2.14 and 3.5 from the tame quotient `I_K/P_K`. Before the change the *Needs* line (line 1925) covered that input by "LocalFieldsRamification Layer 4"; it now names only `TauCeti.inertiaSubgroup` and `TauCeti.maximalUnramifiedGaloisGroupEquivZHat`, neither of which gives the structure of `I`. Add `TauCeti.inertiaTameCharacter` and `TauCeti.isProP_wildInertiaSubgroup`, as the *Needs* lines of §§2.14 and 3.15 now do.

## C02 — The summary lists were not brought into step with the three changed *Needs* lines

Three lists still describe the citations as they were, so a reader who starts from them is sent to the wrong place. The Dependencies of Layer 2 (line 1044) keep "TauCetiRoadmap.LocalFieldsRamification Layer 4", which no section of Layer 2 cites any more: §2.14 was its only user. The Dependencies of Layer 3 (line 2397) now name `TauCeti.inertiaSubgroup` and `TauCeti.restrictMaximalUnramifiedHom`, while the sections of that layer name `TauCeti.inertiaTameCharacter`, `TauCeti.isProP_wildInertiaSubgroup` and `TauCeti.maximalUnramifiedGaloisGroupEquivZHat` and none names `restrictMaximalUnramifiedHom`. And `### From Tau Ceti` (line 3234) lists none of the five declarations, while `### From TauCetiRoadmap.LocalFieldsRamification` still gives Layer 4 as the source of the tame quotient for §§2.14 and 3.5.

One clause in each would do: replace the Layer 4 entry of line 1044 by the three declarations of §2.14; make line 2397 the union of what §§3.5 and 3.15 name; add the five declarations to `### From Tau Ceti`, with their files under `TauCeti/NumberTheory/LocalField/`. The isomorphism `I_K/P_K ≅ ℤ̂^{(ℓ′)}(1)` itself is `TauCeti.quotientWildInertiaSubgroupEquiv` in `TauCeti/NumberTheory/LocalField/Tame/Character.lean`, if you would rather cite the statement than the character and its kernel.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.14, `dim H¹_ur = dim V^{G_K}`, `dim H¹/H¹_ur = dim H²` (`ℓ ≠ p`); route through `I′ ⊆ I` with `I/I′ ≅ ℤ_p(1)` | `V = ℚ_p`; `V = ℚ_p(1)`; `K = ℚ_ℓ` | `ℚ_p`: `H¹ = Hom(Ẑ × 𝒪^×, ℚ_p)`, dim 1 = `H¹_ur`, `H² = 0`. `ℚ_p(1)`: `V^G = 0`, `H¹ = K^× ⊗̂ ℚ_p` dim 1, `H² = ℚ_p` dim 1; `H¹(I, V)^{Fr=1} = Hom(ℤ_p(1), ℚ_p(1))` dim 1 | both identities hold; statement unchanged | none |
| §2.14 route, "closed normal `I′` of pro-order prime to `p`" from the new declarations | kernel of `I → ℤ̂^{(ℓ′)}(1) → ℤ_p(1)` | extension of `∏_{ℓ′ ≠ ℓ, p} ℤ_{ℓ′}(1)` by `P`; `P` pro-`ℓ` by `isProP_wildInertiaSubgroup` with residue characteristic `ℓ ≠ p` | pro-order prime to `p`; the two declarations with `ker_inertiaTameCharacter`, `inertiaTameCharacter_surjective` give it | none |
| §3.5 (i), norm-compatible classes are unramified | `T = ℤ_p`, `T = ℤ_p(1)`, `K = ℚ_ℓ` | `ℤ_p`: `H¹ = H¹_ur = ℤ_p`. `ℤ_p(1)`: `H¹(F) = ℤ_p × μ_{p^∞}(F)`, `H¹_ur = ℤ_p/(q_F − 1)`; norms multiply the valuation part by `p` per step, so universal norms lie in the torsion | holds; route uses finite generation of `H¹(I, T)`, hence the tame quotient | C01 |
| §3.15 stalks, `R^q j_* = 0` for `q ≥ 2`, `v ∈ Σ`, `v ∤ p` | `M = ℤ/p` | `H¹(I_v, ℤ/p) = Hom(ℤ_p(1), ℤ/p) ≅ ℤ/p(−1) ≠ 0`; `H²(I_v, ℤ/p) = H²(ℤ_p, ℤ/p) = 0`; `Σ` excludes places above `p` in the statement | holds; `ℓ ≠ char k(v)` is exactly the index set of `PrimeToPTateModule` | none |
| Layer 3 Dependencies | the declarations named in §§3.5, 3.15 against line 2397 | sections: `inertiaSubgroup`, `maximalUnramifiedGaloisGroupEquivZHat`, `inertiaTameCharacter`, `isProP_wildInertiaSubgroup`; list: `inertiaSubgroup`, `restrictMaximalUnramifiedHom` | lists differ | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.14 | ArithmeticGaloisDuality §R02.2.1 | yes, *The Hochschild–Serre spectral sequence* | yes | unchanged citation |
| §2.14 | ProfiniteCohomology Layer 11 | yes, *cohomological dimension* | yes (`cd_p`, `ℤ_p` of dimension 1) | unchanged citation |
| §3.5 | ArithmeticGaloisDuality §R02.3.1 | yes, *The group `G_{K,S}`, finiteness and localisation* | yes | unchanged citation |
| §3.15 | PerfectoidTowers §P9.0 | yes, *Continuous cochains into an inverse limit* | yes | unchanged citation |
| §3.15 | ArithmeticGaloisDuality §§R02.3.1, R02.3.3, R02.4.4 | yes; the four named statements are bold labels there | yes | unchanged citation |
| §3.15 | SchemeAndStackFoundations §§1.1, 2.1, 2.2, 2.11, 2.15 | yes, at this head (the pull request changes that folder elsewhere) | yes (`higherDirectImage_iso_sheafify`, `etale_cohomology_limits`, `etale_galois_comparison` named there) | unchanged citation |
| §3.15 | ClassFieldTheory (global Brauer group) | yes, Layer 10 | yes | unchanged citation |
| §3.15 | ProfiniteCohomology Layer 11 | yes | yes | unchanged citation |
| §3.15 | NoncommutativeAndEquivariantIwasawa §F.4 | yes, *Selmer mapping fibres, Iwasawa cochains and control* | yes | unchanged citation |
| §§2.14, 3.5, 3.15 (before the change) | LocalFieldsRamification Layer 4 | the archived roadmap has Layers 0–2 and a table "Former layer numbers" sending Layer 4 to *Absolute Galois group*; *Profinite groups* | yes | replaced by the declarations; the Layer 1, 3 and 4 citations that remain still resolve through that table |

- Library declarations opened at the Tau Ceti pin `f98bd9c` and confirmed with `#check` in a probe file: `TauCeti.inertiaTameCharacter` (with `inertiaTameCharacter_surjective`, `ker_inertiaTameCharacter`, `quotientWildInertiaSubgroupEquiv`; `TauCeti/NumberTheory/LocalField/Tame/Character.lean`), `TauCeti.isProP_wildInertiaSubgroup` (`.../WildInertia/Basic.lean`), `TauCeti.maximalUnramifiedGaloisGroupEquivZHat` (`.../Unramified/ZHat.lean`), `TauCeti.inertiaSubgroup` and `TauCeti.restrictMaximalUnramifiedHom` (`.../Unramified/Inertia/Basic.lean`): five cited, all present, all in namespace `TauCeti`, all for `[IsNonarchimedeanLocalField K]`.
- Cross-roadmap citations resolved: the 15 sections of the table, at this head.
- Source locators: the change adds none and touches no cited statement; none of the fifteen sampled targets (§§0.8, 0.11, 0.13, 2.6, 2.12a, 2.13, 2.23a, 3.9, 4.9, 4.10, 4.12, 4.17, 4.20, 4.25, 4.32) lies in a changed or affected passage, and the README flags no locator as unverified; none was read again.
- Record: against the merge base no heading, layer, item or Lean declaration is removed, retitled or renumbered.
- Dependency check: `depcheck: 36 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- `Suggested.lean` is unchanged; `lake env lean` gives six `declaration uses sorry` warnings and nothing else. The signature comparison and the one-tactic probe were not repeated, since no declaration changed.
- Title and description against this head: the folder's change is what the description says (retired LocalFieldsRamification layer citations replaced by native declarations; no target and no statement added); it does not name `goals/DIAGNOSTICS.md` among the files it regenerates (R01).
- Downstream use: not repeated; a review of the change, and the change alters no statement.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsAndKolyvaginSystems and ModularIwasawaMainConjecturesPartII; nothing shared by this change, which moves no object: the tame quotient and inertia are Tau Ceti's (recorded by the archived LocalFieldsRamification), and this roadmap only cites them. Open pull request #3403 conflicts with this one in this README; neither states an order, and the later of the two to merge rebases.

Source independence: changed passages only; 6 changed passages compared with 0 sources (they are citation lists and one parenthesis naming library declarations, with no source wording); no layer is added, removed or reordered, so the arrangement was not compared.

Research link: the Selmer complexes and Iwasawa cohomology are those of Nekovář (2006), Rubin (*Euler Systems*, 1999 draft) and Mazur–Rubin (2013); §3.15 carries Kato's (2004) `j_*` convention, which the Kato Euler-system goal named in the description reaches through these sections. Rests on the README's references.

## Not verifiable

- none

Automatic checks set aside as false positives: none. The check that a pull request changes nothing outside its roadmap folders named the three `goals/` files; that is real and is R01.

## Source issues

- none

## For the human reviewers

- **Scope of the change.** The pull request regenerates `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`, which `goals/README.md` says the workflow on `main` writes; two now conflict with `main` (R01). Whether a citation-repair pull request may carry them is yours to decide.
