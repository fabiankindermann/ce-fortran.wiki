<pre>
<span class="fsub">function</span> grid_Inv_Cheb(<span class="inp">x</span>, <span class="inp">left</span>, <span class="inp">right</span>, <span class="inp">n</span>)
</pre>
<h4><span class="fsub2">Description:</span></h4>
<p>Inverts the formula<br />
$$<br />
x = frac{a+b}{2} + frac{b-a}{2} cdot cosleft(frac{2(n-i) + 1}{2n+2}cdotpiright)<br />
$$<br />
for (n+1) Chebychev gridpoints on the interval ([a, b]), such that<br />
$$<br />
i = n &#8211; frac{n+1}{pi}cdot arccosleft(frac{2x-(a+b)}{b-a}right).<br />
$$<br />
If (x) is equal to a particular gridpoint (x_i) created by the subroutine <a href="https://www.ce-fortran.com/grid_cons_cheb/">grid_Cons_Cheb</a>, then the return value of this function is the integer index (i). If (x) lies in between two gridpoints values, the function will return a value in between the two integer indices of the gridpoints according to the above formula.</p>
<h4><span class="inp">Input arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:)</span></code><br />
The gridpoint of which to calculate the index, corresponds to (x). This can be either a scalar or a one-dimensional array containing many different gridpoints.</li>
<li><code><span class="inp">real*8 :: left</span></code><br />
The left interval endpoint, corresponds to (a).</li>
<li><code><span class="inp">real*8 :: right</span></code><br />
The right interval endpoint, corresponds to (b).</li>
<li><code><span class="inp">integer :: n</span></code><br />
The number of gridpoints to use, corresponds to (n).</li>
</ul>
<h4><span style="color: #eeeeee">Return Value:</span></h4>
<ul style="list-style: none;">
<li><code>real*8 :: grid_Inv_Cheb</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: grid_Inv_Cheb(:)</code><br />
The index of the Chebychev gridpoint <code>i</code>. This is a scalar if <code>x</code> is a scalar and a one-dimensional array if <code>x</code> is an array.</li>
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
