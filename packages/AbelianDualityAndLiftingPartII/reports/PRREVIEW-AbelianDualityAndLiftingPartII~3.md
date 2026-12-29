# Review of AbelianDualityAndLiftingPartII (pull request #9941 at 6c4f0aa)
**Verdict:** accepted

**Summary.** Possibly out of scope: the general headlines 1.6, 3.7, 3.8 and 3.9 are in neither covered formal library, and no refereed source states them. On the mathematics the folder is accepted with no finding: this is an incremental re-review of the 12 lines changed since e1bce95, and both changes (the sentence in 3.9 on what 2.4(c1) uses, and 3.9 in the Downstream consumers entry) are correct against the suppliers at their heads. The title and description were read against this head: two small corrections, both on the description's account of renumbered supplier ids; two format notes are carried over. None blocks. Whether the general headlines are in scope is left to the maintainers.

## C01 — The description gives the merge order for the colliding ids §§4.27 and 5.14 of SchemeAndStackFoundations, and says nothing of the three other ids this pull request shares with open pull requests.

A reader of the description cannot tell that three more citations of this roadmap will change. AbelianSchemesAndArithmeticModuli §§A1.10 and A2.11 are also added by #9810 (there the isomorphism locus of a homomorphism and the duality locus, with §A2.12 after them), and AdicSpacesPartIV §F1.19 is also added by #9802 (Čech cochains on projective schemes over dagger-finite rings). #9810 carries this roadmap's supplier AbelianDualityAndLifting and merges first, so the renumbering of §§A1.10 and A2.11 falls here: the next free ids at its head are §A1.11 and §A2.13, and the citations in 2.4, 3.7, the Dependencies of Layers 2 and 3, Scope and ownership and the supplier contracts follow. #9802 merges after this pull request and renumbers its own §F1.19.

One sentence in the description for these three ids, like the paragraph for §§4.27 and 5.14, would be enough. (Carried from the previous review; the description is unchanged on this point.)

## C02 — The description's list of the citations that follow this pull request's §§4.27 and 4.28 omits the new AbelianSchemesAndArithmeticModuli §A1.10.

The sentence beginning "The citations that follow this pull request's ids are, in SchemeAndStackFoundations, …; and in AbelianDualityAndLiftingPartII, …" names two folders. The section this pull request adds to AbelianSchemesAndArithmeticModuli, §A1.10, also cites them: its route uses "SchemeAndStackFoundations §4.27(c)" and "§4.28(b)", and its Needs line lists "SchemeAndStackFoundations §§3.8, 4.1, 4.27 and 4.28". When §§4.27 and 4.28 are renumbered after #7915 merges, those two places change as well; add "and, in AbelianSchemesAndArithmeticModuli, the route and the *Needs:* line of §A1.10" to the list.

## N01 — "Test ring at `p`" shares its name with Tau Ceti's `TauCeti.IsTestRing`, a different notion.

`TauCeti.IsTestRing` (file `TauCeti/RingTheory/TestRing.lean`) is a reduced absolutely integrally closed ring with an idempotent divisibility condition. A clause in 1.1(a) saying that the two differ would keep a reader from citing the wrong one. (Unchanged from the previous review.)

## N02 — The Needs line of 2.4 omits DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1.

2.4(c) and (d) are stated with `Pic`, `H¹` and `Lie A`, which the Conventions take from that section; 1.1 and 1.2 list it, 2.4 reaches it only through AbelianDualityAndLifting §1.1. (Unchanged from the previous review.)

## Previous findings

- The previous review, of e1bce95, had no finding (no R01). Its small corrections and format notes:
- C01 — not repaired: the description still names only §§4.27 and 5.14; §§A1.10, A2.11 and F1.19 are unmentioned (C01 above).
- C02 — repaired: SchemeAndStackFoundations now has the two Dependencies sentences ("…are also used by §4.28", "…is used by §5.14") and a Downstream consumers paragraph for this roadmap, as the description says.
- C03 — repaired: "FunctionFieldLeadingTermsPartIII uses 1.2(e), 3.5(e) and 3.9".
- C04 — repaired: 3.9 now says that what (c1) uses "are statements that AbelianDualityAndLifting proves for abelian varieties over a field, not named classes"; true at that roadmap's head (table below).
- N01, N02 — unchanged (above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.9, field case through 2.4(c1) (changed sentence) | `x = (a, d)`, `z = (z₁, z₂)`; `E × E` with `P`, `0`, `2P` | `P(a+z₁, d+z₂) − P(a, d) − P(z₁, z₂) = P(a, z₂) + P(z₁, d)`; `K(P) = 0`; `K(0) = E × E`; `K(2P) = E[2] × E[2]`, `[2]`-part nonzero | holds; `0`, `2P` are not dualities, as the supplier's Checks say | none |
| 3.9, "proves …, not named classes" | AbelianDualityAndLifting §2.4 (pair), (swap); §1.1 (f) at #9810 head | §2.4: "Prove the other fourteen", routes for (pair) (biadditivity, field extension) and (swap) (biduality); §1.1 (f): "Prove: `P` is faithful", over a field | sentence true | none |
| Downstream consumers, FunctionFieldLeadingTermsPartIII | that roadmap's README at #9939 head | cites §1.2(e), §3.5(e) and §3.9; "(Mod) follows from … §3.9" | entry now complete | none |

The rows for the statements the change does not touch stand as in the previous review, of `e1bce95`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.9 | AbelianSchemesAndArithmeticModuli §A2.2 | yes (main) | yes | dual and Poincaré bundle |
| 3.9 | AbelianSchemesAndArithmeticModuli §A4.4 | yes (main) | yes | (1), `R¹π_*O` finite locally free |
| 3.9 | SchemeAndStackFoundations §2.6 | yes (main) | yes | quasi-coherent higher direct images |
| 3.9 (changed prose) | AbelianDualityAndLifting §2.4 | yes (#9810 head) | yes | (pair), (swap): targets with routes, for abelian varieties over a field |
| 3.9 (changed prose) | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | (f): faithfulness of a representing class over a field |

- Changed passages: 2 (the sentence in 3.9; the consumer entry), both read against the cited roadmaps at their open heads.
- Cross-roadmap citations resolved: the 5 rows above; AbelianDualityAndLifting read at the head of #9810, FunctionFieldLeadingTermsPartIII at the head of #9939.
- Colliding ids rechecked at the heads: #9810 has §A1.10 (isomorphism locus), §A2.11 (duality locus), §A2.12; #9802 has §F1.19 (Čech cochains).
- Library declarations opened at the pin: the four Tau Ceti declarations the AdicSpacesPartIV file now pins (`algHom_ext` in `RingTheory/Dagger/WeakCompletion/Quotient.lean`, `isUnit_one_sub_algebraMap_mul` and `algebraMap_mem_jacobson` in `…/Jacobson.lean`, `faithfullyFlat_piAdicCompletion` in `…/FaithfullyFlat.lean`); all exist.
- Automatic checks: `depcheck: 168 roadmaps, 1166 edges, 0 problem(s)`; `sections: 0 finding(s)`; `Suggested.lean` (unchanged since e1bce95) elaborates with `sorry` as the only warning (three theorems). No unit of this folder changes a fingerprint.
- Title and description against the head: the change outside the folder is six files in the four named supplier folders and one fingerprint-change record, as the description says; the summary block's statements match the README's Summary; remarks C01 and C02.
- Filed text: 0 sections compared (the changed passages lie in 3.9 and the Downstream consumers, both beyond the filed text); departures: none.
- Overlap check: read CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindows, AbelianDualityAndLifting, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartII, TateShafarevichFiniteness, SchemeAndStackFoundations (as in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only; 2 passages compared with 1 source (AbelianDualityAndLifting's README, a roadmap, not a cited text), none shared; no source locator added; largest share OAI26lib, 38 of 51 file and tag locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.
Research link: the headlines are the lifting and model inputs of the formal function-field Birch–Swinnerton-Dyer route (OAI26lib, OpenAI 2026, files read), reached through DivisorClassesOnSurfacesOverFiniteFields §10.7; 3.7 combines the Siegel moduli of Lan (2013) with the henselian lifting of Bouthier–Česnavičius (2022), as the supplier READMEs cite them. Rests on the README and supplier READMEs.
Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the general headlines. Field: algebraic geometry. (H1), (H2) and the central notions are carried by OAI26lib (unrefereed formal library, files read), which maintainers' decision 1 covers. 1.6, 3.7, 3.8, 3.9 are by the README's References not in it; no refereed source cited or found by web search states them. They derive from Bouthier–Česnavičius (Ann. Sci. ÉNS 55, 2022, venue verified) and Lan (2013, as suppliers cite). No cited author matches the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder reported four `#check` lines added to AdicSpacesPartIV's `Suggested.lean`; that folder is one this pull request carries as its own and has its own review, the lines pin four library declarations that exist at the pin, and nothing in this roadmap's folder is involved.

## Source issues

- none

## For the human reviewers

- Scope: the headlines 1.6, 3.7, 3.8 and 3.9 are general forms the OpenAI library does not contain (README, References, last line of the OAI26lib entry); the README cites no refereed source that states them, deriving them from supplier sections.
