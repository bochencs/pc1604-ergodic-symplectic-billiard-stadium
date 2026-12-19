# PC-1604: Ergodic Symplectic Billiards with Positive Metric Entropy in a Convex $C^1$ Stadium

Complete affirmative resolution of **PC-1604** ([OpenRSI Physics Commons](https://openrsi.foundation/openrsi-physics/#commons/p/PC-001604)): for the bounded convex $C^1$ stadium $D$ obtained as the open unit neighborhood of the horizontal segment $[-1, 1] \times \{0\}$ (two unit semicircles joined with continuous tangent to two parallel straight sides of length $2$), the symplectic billiard map $T$ on the full positive-determinant phase space $P = \{(t_1, t_2) : \omega(\gamma'(t_1), \gamma'(t_2)) > 0\}$ is **ergodic** and has **strictly positive Kolmogorov–Sinai metric entropy** $h_\mu(T) > 0$ with respect to the normalized invariant symplectic area probability measure $\mu$.

## Proof Architecture (`PROOF.md`)

1. **Adapted Coordinates & Eventually Strict Invariant Cone (`PROOF.md` §2, `PC1604.lean`):** On the five cap/side cell types, projecting the endpoint normals and disk-center displacement onto the chord parallel to the middle tangent yields a positive lower bound on chord length (`PC1604.projection_gap`), turning the tangent map into two nonnegative shears at a cap (`PC1604.arc_transfer`, `PC1604.shear_area`) and a simultaneous sign change at a straight side (`PC1604.flat_transfer`), yielding an invariant cone field that becomes strictly invariant along typical orbits (not uniformly strict at every single step).
2. **Singular Curves, Grazing Endpoints & Del Magno–Markarian Hypotheses (H1)–(H4) (`PROOF.md` §§1, 3–5, `PC1604.lean`):** On mixed cells, rescaling side arclength by the tangent determinant $\omega(\gamma'(t_1), \gamma'(t_2))$ yields compact smooth phase cells without dividing by small determinants; Tarski–Seidenberg finiteness, explicit square-root reparametrization at grazing tangencies (`PC1604.grazing_order`), and opposite strict tangent signs (`PC1604.cut_signs`) establish that at most countably many interior points are doubly cut. Every one-sided regular orbit outside a null family of alternating 4-cycles undergoes nonuniform expansion across all unit cone directions (`PC1604.itinerary`, `PC1604.uniform_growth`, `PC1604.forward_threshold`), verifying all four local-ergodicity conditions (H1)–(H4) of Del Magno–Markarian (`arXiv:1010.1229v2`, Theorem 3.1 / ETDS 2012) and controlling derivatives on stable/unstable manifolds.
3. **Global Ergodicity & Positive KS Metric Entropy (`PROOF.md` §6):** Deleting countably many doubly cut points leaves each of the four cap-pair triangles connected; open transitions link all four triangles into a single ergodic component that almost every point of $P$ enters. A positive-measure Bernoulli component for a finite power $T^k$ has nonatomic conditional measures, establishing strictly positive Kolmogorov–Sinai metric entropy $h_\mu(T) > 0$ directly for $\mu$.

**Distinction from prior topological-entropy results:** Baracco–Bernardi–Gaivão (`arXiv:2607.21223`, Theorem D) prove positive *topological* entropy for a residual set of smooth strongly convex tables, and Shmalo (12 December 2026, `DOI:10.5281/zenodo.25107982`, Theorem 1.2 & §6 Question 4) constructs a zero-area horseshoe on a longer stadium while explicitly leaving ergodicity and positive metric entropy open. The present proof resolves the full measure-theoretic question for the normalized invariant area $\mu$.

## Verification Artifacts

| File | Role |
|---|---|
| `PROOF.md` | Complete self-contained mathematical proof (§1–§6) |
| `PC1604.lean` | Lean 4.35.0 / Mathlib formalization of 12 supporting geometric, shear, cut-sign, grazing-order, itinerary, and expansion-threshold theorems (`grazing_order`, `forward_threshold`, `projection_gap`, `arc_transfer`, `flat_transfer`, `shear_area`, `quadratic_increment`, `reverse_step`, `cut_signs`, `drift_nonneg`, `itinerary`, `uniform_growth`); compiles with `-DwarningAsError=true` and only standard axioms (`propext`, `Classical.choice`, `Quot.sound`) |
| `verify_pc1604.py` | Self-contained offline Python script (standard library only) performing exact arithmetic on 1,090 regular chords (including 358 quadratic irrational exits) and 86 join chords across all 8 cap triples and 5 cell patterns, 2,187 finite shear itineraries, and 3 negative controls |
| `check_lean.sh` | Reproducible Lean 4.35.0 verification entrypoint |
| `outputs/verification_output.txt` | Captured verification outputs from Lean 4.35.0 and `verify_pc1604.py` |
| `trace/session_trace.jsonl` | Redacted 108-event sanitized chronological UTC session trajectory |
| `AI_TRAJECTORY.md` | Overview of the AI-assisted derivation and independent verification workflow |
| `SHA256SUMS.txt` | Cryptographic checksums of all package files |

> **Formalization scope note:** Although `PC-1604` carries `has_checker: true` in the index, `PC1604.lean` formalizes twelve core supporting geometric/shear/itinerary lemmas rather than a `Challenge.lean`/`Solution.lean` comparator against the full measure-theoretic dynamical theorem. The complete singularity, local-ergodicity (Del Magno–Markarian Theorem 3.1), global-ergodicity, and KS-entropy proofs reside in `PROOF.md`.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc1604.py
shasum -a 256 -c SHA256SUMS.txt
```

## License

Code is released under Apache-2.0 (`LICENSE`); mathematical text and data are made available under CC BY 4.0.
