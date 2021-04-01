<pre>
<span class="fsub">function</span> linint_Gen(<span class="inp">x</span>, <span class="inp">xi</span>, <span class="inp">yi</span>, <span class="opt">istart_in</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Interpolates the (arbitrary) data pairs <img src="https://render.githubusercontent.com/render/math?math=\{(x_i, y_i)\}_{i=0}^n"> with a piecewise linear function. The interpolant is evaluated at the supplied value <img src="https://render.githubusercontent.com/render/math?math=x">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the interpolating piecewise linear function.</p>
<li><code><span class="inp">real*8 :: xi(:)</span></code><br />
A one-dimensional array containing the nodes at which the interpolation data is supplied. Note that the data can be arbitrary, but needs to be supplied in ascending order, otherwise the subroutine does not work.</li>
<li><code><span class="inp">real*8 :: yi(:)</span></code><br />
A one-dimensional array containing the interpolation data at the nodes <code>xi</code>. This input variable needs to have the same length as <code>xi</code>.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">integer :: istart_in</span></code><br />
If you have a good guess of a gridpoint <img src="https://render.githubusercontent.com/render/math?math=x_i"> that is very closely located to the interpolation point <code>x</code>, you can supply its index <img src="https://render.githubusercontent.com/render/math?math=i"> through this optional input variable. By doing so, you can speed up the process of interpolation significantly.
</ul>
<h2><span style="color: #eeeeee">Return Value:</span> </h2>
<ul style="list-style: none;">
<li><code>real*8 :: linint_Gen</code><br />
The value of the interpolating piecewise linear function at the point supplied in <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Süli, E. &#038; Mayers, D. F. (2003). <span style="font-style: italic">An Introduction to Numerical Analysis</span>. Cambridge: Cambridge University Press.</li>
<li>Powell, M.J.D. (1996). <span style="font-style: italic">Approximation Theory and Methods</span>. Cambridge: Cambridge University Press.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog08_07.f90</code></li>
</ul>
</li>
</ul>
