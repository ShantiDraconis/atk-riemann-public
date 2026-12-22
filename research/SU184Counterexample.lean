import Mathlib

namespace SU184

-- Taylor coefficients of (2 + cos(sqrt z))/3 through degree 3.
def a1 : ℚ := -1 / 6
def a2 : ℚ := 1 / 72
def a3 : ℚ := -1 / 2160

-- Coefficient matching in F * G = -F', G = -F'/F.
def m0 : ℚ := -a1
def m1 : ℚ := -2*a2 - a1*m0
def m2 : ℚ := -3*a3 - a1*m1 - a2*m0

theorem coefficients : m0 = 1/6 ∧ m1 = 0 ∧ m2 = -1/1080 := by
  norm_num [m0, m1, m2, a1, a2, a3]

theorem hankel_det_negative : m0*m2 - m1^2 < 0 := by
  norm_num [m0, m1, m2, a1, a2, a3]

-- A Gaussian convolution shifts only the constant logarithmic coefficient.
theorem shifted_det_negative (c : ℚ) (hc : 0 ≤ c) :
    (m0+c)*m2 - m1^2 < 0 := by
  have h : 0 < (1/6 : ℚ) + c := by linarith
  have hn := mul_neg_of_pos_of_neg h (show (-1/1080 : ℚ) < 0 by norm_num)
  rcases coefficients with ⟨h0,h1,h2⟩
  rw [h0,h1,h2]
  simpa using hn

end SU184
