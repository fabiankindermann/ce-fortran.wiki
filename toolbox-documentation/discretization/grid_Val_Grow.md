<pre>
<span class="fsub">function</span> grid_Val_Grow(<span class="inp">x</span>, <span class="inp">left</span>, <span class="inp">right</span>, <span class="inp">growth</span>, <span class="inp">n</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Applies the gridpoint formula<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=a + \frac{b-a}{(1+g)^n-1} \cdot \big[(1+g)^x &#8211; 1\big] \quad \text{for} \quad x \in [0; n]"></p>
for <img src="https://render.githubusercontent.com/render/math?math=n+1"> nodes with growing distance on the interval <img src="https://render.githubusercontent.com/render/math?math=[a, b]">. If <img src="https://render.githubusercontent.com/render/math?math=x"> is equal to an integer value in the interval <img src="https://render.githubusercontent.com/render/math?math=[0; n]">, the function returns the values of the respective gridpoints that the subroutine <a href="https://www.ce-fortran.com/grid_cons_grow/">grid_Cons_Grow</a> would create. If <img src="https://render.githubusercontent.com/render/math?math=x"> lies in between integer values, the function will return a value in between two gridpoints according to the above formula.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the gridpoint formula, corresponds to <img src="https://render.githubusercontent.com/render/math?math=x">.</li>
<li><code><span class="inp">real*8 :: left</span></code><br />
The left interval endpoint, corresponds to <img src="https://render.githubusercontent.com/render/math?math=a">.</li>
<li><code><span class="inp">real*8 :: right</span></code><br />
The right interval endpoint, corresponds to <img src="https://render.githubusercontent.com/render/math?math=b">.</li>
<li><code><span class="inp">real*8 :: growth</span></code><br />
The growth rate of gridpoints, corresponds to <img src="https://render.githubusercontent.com/render/math?math=g">.</li>
<li><code><span class="inp">integer :: n</span></code><br />
The number of gridpoints to use, corresponds to <img src="https://render.githubusercontent.com/render/math?math=n"> and defines the interval <img src="https://render.githubusercontent.com/render/math?math=[0; n]">.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: grid_Val_Grow </code><br />
The value of the gridpoint formula at point <code>x</code>.</li>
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
