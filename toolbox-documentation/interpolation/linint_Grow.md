<pre>
<span class="fsub">subroutine</span> linint_Grow(<span class="inp">x</span>, <span class="inp">left</span>, <span class="inp">right</span>, <span class="inp">growth</span>, <span class="inp">n</span>, <span class="out">il</span>, <span class="out">ir</span>, <span class="out">phi</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine calculates nodes and weights for the linear interpolation of data <img src="https://render.githubusercontent.com/render/math?math=\{y_i\}_{i=0}^n"> that is located on an grid of nodes with growing distance <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">, see <a href="https://www.ce-fortran.com/grid_cons_grow/">grid_Cons_Grow</a>. It therefore calculates the indices of a left and right gridpoints <img src="https://render.githubusercontent.com/render/math?math=i_l"> and <img src="https://render.githubusercontent.com/render/math?math=i_r"> as well as an interpolation weight <img src="https://render.githubusercontent.com/render/math?math=\varphi">, so that we can calculate the linear interpolant as<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=y = \varphi\cdot y_{i_l} + (1-\varphi) \cdot y_{i_r}."></p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:)</span></code><br />
The point(s) where to evaluate the interpolating polynomial. This can be either a scalar or a one-dimensional array of arbitrary size. In the latter case, the polynomial is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: left</span></code><br />
The left interval endpoint of the growing grid of points <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">.</li>
<li><code><span class="inp">real*8 :: right</span></code><br />
The right interval endpoint of the growing grid of points <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">.</li>
<li><code><span class="inp">real*8 :: growth</span></code><br />
The growth rate of gridpoints of the growing grid of points <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">.</li>
<li><code><span class="inp">integer :: n</span></code><br />
The number of gridpoints the growing grid of points is made up of.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">integer :: il</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">integer :: il(:)</span></code><br />
The left interpolation node(s) <img src="https://render.githubusercontent.com/render/math?math=i_l">. If the input value <code>x</code> is a scalar, this needs to be a scalar. If <code>x</code> is a one-dimensional array, this also needs to be a one-dimensional array with exactly the same length.</li>
<li><code><span class="out">integer :: ir</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">integer :: ir(:)</span></code><br />
The right interpolation node(s) <img src="https://render.githubusercontent.com/render/math?math=i_r">. If the input value <code>x</code> is a scalar, this needs to be a scalar. If <code>x</code> is a one-dimensional array, this also needs to be a one-dimensional array with exactly the same length.</li>
<li><code><span class="out">real*8 :: phi</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">real*8 :: phi(:)</span></code><br />
The interpolation weight(s) <img src="https://render.githubusercontent.com/render/math?math=\phi">. If the input value <code>x</code> is a scalar, this needs to be a scalar. If <code>x</code> is a one-dimensional array, this also needs to be a one-dimensional array with exactly the same length.</li>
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
<li><code>prog09_08m.f90</code></li>
<li><code>prog09_09m.f90</code></li>
<li><code>prog09_10.f90</code></li>
<li><code>prog09_10m.f90</code></li>
<li><code>prog10_01.f90</code></li>
<li><code>prog10_01m.f90</code></li>
<li><code>prog10_02.f90</code></li>
<li><code>prog10_02m.f90</code></li>
<li><code>prog10_03.f90</code></li>
<li><code>prog10_03m.f90</code></li>
<li><code>prog10_04.f90</code></li>
<li><code>prog10_04m.f90</code></li>
<li><code>prog10_05.f90</code></li>
<li><code>prog10_05m.f90</code></li>
<li><code>prog10_06.f90</code></li>
<li><code>prog10_06m.f90</code></li>
<li><code>prog11_01.f90</code></li>
<li><code>prog11_01m.f90</code></li>
<li><code>prog11_02.f90</code></li>
<li><code>prog11_02m.f90</code></li>
<li><code>prog11_03.f90</code></li>
<li><code>prog11_03m.f90</code></li>
</ul>
</li>
</ul>
