<pre>
<span class="fsub">function</span> grid_Val_Cheb(<span class="inp">x</span>, <span class="inp">left</span>, <span class="inp">right</span>, <span class="inp">n</span>)
</pre>
<h4><span class="fsub2">Description:</span></h4>
<p>Applies the gridpoint formula<br />
$$<br />
frac{a+b}{2} + frac{b-a}{2} cdot cosleft(frac{2(n-x) + 1}{2n+2}cdotpiright) quad text{for} quad x in [0; n]<br />
$$<br />
for (n+1) Chebychev nodes on the interval ([a, b]). If (x) is equal to an integer value in the interval ([0; n]), the function returns the values of the respective gridpoints that the subroutine <a href="https://www.ce-fortran.com/grid_cons_cheb/">grid_Cons_Cheb</a> would create. If (x) lies in between integer values, the function will return a value in between two gridpoints according to the above formula.</p>
<h4><span class="inp">Input arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the gridpoint formula, corresponds to (x).</li>
<li><code><span class="inp">real*8 :: left</span></code><br />
The left interval endpoint, corresponds to (a).</li>
<li><code><span class="inp">real*8 :: right</span></code><br />
The right interval endpoint, corresponds to (b).</li>
<li><code><span class="inp">integer :: n</span></code><br />
The number of gridpoints to use, corresponds to (n) and defines the interval ([0; n]).</li>
</ul>
<h4><span style="color: #eeeeee">Return Value:</span></h4>
<ul style="list-style: none;">
<li><code>real*8 :: grid_Val_Cheb </code><br />
The value of the Chebychev gridpoint formula at point <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Süli, E. &#038; Mayers, D. F. (2003). <span style="font-style: italic">An Introduction to Numerical Analysis</span>. Cambridge: Cambridge University Press.</li>
<li>Powell, M.J.D. (1996). <span style="font-style: italic">Approximation Theory and Methods</span>. Cambridge: Cambridge University Press.</li>
</ul>
</li>
</ul>
