# 3-automatic-recursion · Recursive function with `automatic` variables

Book reference: **§3.7 Static and automatic variables**, p. 57.

A `function automatic` gives each call its own copies of the local
variables, which is what makes recursion work. The balance-adder here
splits the array in half on each call until the recursion bottoms out and
sums two scalar elements.

Static functions would share their locals across calls — fine for modeling
a fixed piece of hardware that isn't re-entered, dangerous for re-entrant or
recursive code.

[← back to chapter 3 README](../README.md)
