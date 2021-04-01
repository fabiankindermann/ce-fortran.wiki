<pre>
<span class="fsub">function</span> grid_Inv_Grow(<span class="inp">x</span>, <span class="inp">left</span>, <span class="inp">right</span>, <span class="inp">growth</span>, <span class="inp">n</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Inverts the formula<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=x = a + \frac{b-a}{(1+g)^n-1} \cdot \big[(1+g)^i &#8211; 1\big]"></p>
for <img src="https://render.githubusercontent.com/render/math?math=n+1"> gridpoints with growing distance on the interval <img src="https://render.githubusercontent.com/render/math?math=[a, b]">, such that<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=i = \frac{\log\left(1 + \frac{x-a}{b-a}\cdot [(1+g)^n-1]\right)}{\log\left(1+g\right)}."></p>
If <img src="https://render.githubusercontent.com/render/math?math=x"> is equal to a particular gridpoint <img src="https://render.githubusercontent.com/render/math?math=x_i"> created by the subroutine <a href="https://www.ce-fortran.com/grid_cons_grow/">grid_Cons_Grow</a>, then the return value of this function is the integer index <img src="https://render.githubusercontent.com/render/math?math=i">. If <img src="https://render.githubusercontent.com/render/math?math=x"> lies in between two gridpoints values, the function will return a value in between the two integer indices of the gridpoints according to the above formula.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:)</span></code><br />
The gridpoint of which to calculate the index, corresponds to <img src="https://render.githubusercontent.com/render/math?math=x">. This can be either a scalar or a one-dimensional array containing many different gridpoints.</li>
<li><code><span class="inp">real*8 :: left</span></code><br />
The left interval endpoint, corresponds to <img src="https://render.githubusercontent.com/render/math?math=a">.</li>
<li><code><span class="inp">real*8 :: right</span></code><br />
The right interval endpoint, corresponds to <img src="https://render.githubusercontent.com/render/math?math=b">.</li>
<li><code><span class="inp">real*8 :: growth</span></code><br />
The growth rate of gridpoints, corresponds to <img src="https://render.githubusercontent.com/render/math?math=g">.</li>
<li><code><span class="inp">integer :: n</span></code><br />
The number of gridpoints to use, corresponds to <img src="https://render.githubusercontent.com/render/math?math=n">.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: grid_Inv_Grow</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: grid_Inv_Grow(:)</code><br />
The index of the gridpoint <code>i</code>. This is a scalar if <code>x</code> is a scalar and a one-dimensional array if <code>x</code> is an array.</li>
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
