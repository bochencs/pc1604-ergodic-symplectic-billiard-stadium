import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# A symplectic stadium: tangent dynamics

The two indicator parameters in the arc step refer to the preceding and
following vertices. A zero means that the corresponding point lies on a
straight edge. The list estimate treats either time direction, since each
inverse shear conjugated by (u,v) ↦ (u,-v) is the original shear.

This file proves the tangent identities and expansion estimates. The
geometric classification of trajectories, singularities and the application
of the local ergodic theorem are in the accompanying mathematical argument.
-/

namespace PC1604

/-- Projection on the middle tangent splits the kick into three nonnegative
contributions, namely the horizontal displacement of the centers and the omitted
sine terms for the two possible flat neighbors. -/
theorem projection_gap (L a c b e h : ℝ)
    (hL : L = h + b + e) (hb : 0 < b) (he : 0 < e)
    (ha : a ≤ 1) (hc : c ≤ 1) (hh : 0 ≤ h) :
    0 ≤ L - a * b - c * e ∧
    (L - a * b - c * e = 0 ↔ h = 0 ∧ a = 1 ∧ c = 1) := by
  have h₁ := mul_nonneg (sub_nonneg.mpr ha) hb.le
  have h₂ := mul_nonneg (sub_nonneg.mpr hc) he.le
  refine ⟨by nlinarith, ?_⟩
  constructor
  · intro hz
    have ha' : (1 - a) * b = 0 := by nlinarith
    have hc' : (1 - c) * e = 0 := by nlinarith
    have ha₀ := (mul_eq_zero.mp ha').resolve_right hb.ne'
    have hc₀ := (mul_eq_zero.mp hc').resolve_right he.ne'
    exact ⟨by nlinarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩
    linarith

/-- Differentiating the chord constraint gives hJ. The outgoing adapted
coordinates equal a lower shear followed by an upper shear. -/
theorem arc_transfer (x y z b e L a c : ℝ) (he : 0 < e)
    (hc : c = 0 ∨ c = 1) (hJ : b * x + e * z = L * y) :
    let v := b * (a * y - x)
    let k := L - a * b - c * e
    let v' := e * (z - c * y)
    v' = v + k * y ∧ (1 - c) * y + c * z = y + (c / e) * v' := by
  dsimp
  refine ⟨by linarith, ?_⟩
  rcases hc with rfl | rfl
  · simp
  · field_simp
    ring

/-- The equal-sine chord through the two caps gives minus the identity. -/
theorem flat_transfer (x y z b : ℝ) (hb : 0 < b)
    (hJ : b * x + b * z = 0) :
    (z, -(b * y)) = (-x, -(b * y)) := by
  have h : b * (x + z) = 0 := by linarith
  have hx := (mul_eq_zero.mp h).resolve_left hb.ne'
  exact Prod.ext (by dsimp; linarith) rfl

theorem shear_area (u v s t k d : ℝ) :
    (u + d * (v + k * u)) * (t + k * s) -
    (v + k * u) * (s + d * (t + k * s)) = u * t - v * s := by
  ring

/-- The quadratic form increases even outside the cone. -/
theorem quadratic_increment (u v k d : ℝ) (hk : 0 ≤ k) (hd : 0 ≤ d) :
    u * v ≤ (u + d * (v + k * u)) * (v + k * u) := by
  nlinarith only [mul_nonneg hk (sq_nonneg u), mul_nonneg hd (sq_nonneg (v + k * u))]

/-- Signed reversal of the individual elementary steps. -/
theorem reverse_step (u v k d : ℝ) :
    let w := v + k * u
    let t := u + d * w
    (t + d * (-w), -w + k * (t + d * (-w))) = (u, -v) := by
  dsimp
  apply Prod.ext <;> dsimp <;> ring

/-- The signs of the two tangent products at a join are strictly separated
before the final nonnegative drift on the output side. -/
theorem cut_signs (L b e a c x : ℝ) (hb : 0 < b) (he : 0 < e)
    (hL : b + e ≤ L) (ha : a ≤ 1) (hc : c ≤ 1) (hx : x ≠ 0) :
    x * ((a * b - L) * x) < 0 ∧ 0 < x * ((L - c * e) * x) := by
  have h₁ : a * b - L < 0 := by nlinarith
  have h₂ : 0 < L - c * e := by nlinarith
  constructor
  · nlinarith only [mul_neg_of_neg_of_pos h₁ (sq_pos_of_ne_zero hx)]
  · nlinarith only [mul_pos h₂ (sq_pos_of_ne_zero hx)]

structure Step where
  k : ℝ
  d : ℝ
  hk : 0 ≤ k
  hd : 0 ≤ d

def run : List Step → ℝ → ℝ → ℝ × ℝ
  | [], u, v => (u, v)
  | s :: ss, u, v => run ss (u + s.d * (v + s.k * u)) (v + s.k * u)

def drift : List Step → ℝ
  | [] => 0
  | s :: ss => s.d + drift ss

theorem drift_nonneg (ss : List Step) : 0 ≤ drift ss := by
  induction ss with
  | nil => exact le_refl _
  | cons s ss ih => exact add_nonneg s.hd ih

/-- Uniform bounds for an arbitrary finite itinerary in the positive quadrant. -/
theorem itinerary (ss : List Step) (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    u + drift ss * v ≤ (run ss u v).1 ∧ v ≤ (run ss u v).2 := by
  induction ss generalizing u v with
  | nil => simp [run, drift]
  | cons s ss ih =>
    have ht : 0 ≤ s.k * u := mul_nonneg s.hk hu
    have hw : 0 ≤ v + s.k * u := add_nonneg hv ht
    obtain ⟨hx, hy⟩ := ih _ _ (add_nonneg hu (mul_nonneg s.hd hw)) hw
    simp only [run, drift]
    constructor
    · nlinarith only [hx, mul_nonneg s.hd ht, mul_nonneg (drift_nonneg ss) ht]
    · linarith

/-- Once a strictly positive kick has occurred, the subsequent total drift
gives a lower bound on the *least* expansion, including both cone edges. -/
theorem uniform_growth (ss : List Step) (u v k r : ℝ)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hr : 0 < r) (hrk : r ≤ k) (hr1 : r ≤ 1) :
    let z := run ss u (v + k * u)
    drift ss * r ^ 2 * (u ^ 2 + v ^ 2) ≤ z.1 * z.2 := by
  dsimp
  have hw : r * (u + v) ≤ v + k * u := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hrk) hu, mul_nonneg (sub_nonneg.mpr hr1) hv]
  have hw0 := mul_nonneg hr.le (add_nonneg hu hv)
  have hw' := hw0.trans hw
  obtain ⟨hx, hy⟩ := itinerary ss u _ hu hw'
  have hd := drift_nonneg ss
  have ha : drift ss * (v + k * u) ≤ (run ss u (v + k * u)).1 := by linarith
  have hb := mul_le_mul ha hy hw' ((mul_nonneg hd hw').trans ha)
  have hc := mul_le_mul hw hw hw0 hw'
  have hq : r ^ 2 * (u ^ 2 + v ^ 2) ≤ (v + k * u) * (v + k * u) := by
    nlinarith only [hc, mul_nonneg (sq_nonneg r) (mul_nonneg hu hv)]
  rw [mul_assoc] at hb ⊢
  exact (mul_le_mul_of_nonneg_left hq hd).trans hb

/-- At a cap the absolute derivative cannot decrease when pulling
a first-join branch back one step from a nonincreasing pair. -/
theorem grazing_order (x y z b e L : ℝ) (hb : 0 < b) (he : 0 < e)
    (hL : b + e ≤ L) (hJ : b*x + e*z = L*y) (hy : |z| ≤ |y|) :
    |y| ≤ |x| := by
  have hL0 : 0 ≤ L := by linarith
  have h := abs_add_le (b*x) (e*z)
  rw [hJ, abs_mul, abs_mul, abs_mul, abs_of_nonneg hL0,
      abs_of_pos hb, abs_of_pos he] at h
  apply le_of_mul_le_mul_left _ hb
  nlinarith only [h, mul_le_mul_of_nonneg_right hL (abs_nonneg y),
    mul_le_mul_of_nonneg_left hy he.le]

/-- The inverse matrix on the complementary cone after sign reversal has
the diagonal entries interchanged. Rescaling the test vector transfers
the local ergodicity threshold from backward to forward time. -/
theorem forward_threshold (a b c d : ℝ) (ha : 0 < a) (hd : 0 < d)
    (back : ∀ s t : ℝ, 0 < s*t → 9*(s*t) < (d*s+b*t)*(c*s+a*t))
    (u v : ℝ) (huv : 0 < u*v) :
    9*(u*v) < (a*u+b*v)*(c*u+d*v) := by
  have had := mul_pos ha hd
  have h : 0 < (a*u)*(d*v) := by
    rw [mul_mul_mul_comm]
    exact mul_pos had huv
  apply lt_of_mul_lt_mul_left _ had.le
  linarith only [back (a*u) (d*v) h]

#print axioms grazing_order
#print axioms forward_threshold
#print axioms projection_gap
#print axioms arc_transfer
#print axioms flat_transfer
#print axioms shear_area
#print axioms quadratic_increment
#print axioms reverse_step
#print axioms cut_signs
#print axioms drift_nonneg
#print axioms itinerary
#print axioms uniform_growth

end PC1604
