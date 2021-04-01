
<pre>
<span class="fsub">subroutine</span> fminsearch(xmin, <span class="out">fret</span>, <span class="inp">minimum</span>, <span class="inp">maximum</span>, <span class="inp">func</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine finds the minimum of a one or multi-dimensional function <img src="https://render.githubusercontent.com/render/math?math=f: \mathbb{R}^n \rightarrow \mathbb{R}">, meaning that it searches for a value <img src="https://render.githubusercontent.com/render/math?math=x_{min} \in \mathbb{R}^n"> such that $$f(x_{min}) = \min_{x \in \mathbb{R}^n}\enspace f(x).$$ Note that in order to find the maximum of a function, you can just search for the minimum of <img src="https://render.githubusercontent.com/render/math?math=-f(x)">. Note further that if the function <img src="https://render.githubusercontent.com/render/math?math=f"> has multiple local minima, there is no guarantee that <code>fminsearch</code> will find the global minimum of this function. For solving global minima problems, more sophisticated methods are needed.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: xmin</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: xmin(:)</span></code><br />
<code>xmin</code> can be either a scalar or a one-dimensional array, indicating whether <code>fminsearch</code> should find the minimum of a one or multi-dimensional function. The subroutine will use the values provided in <code>xmin</code> as starting guess for finding the minimum. Hence, the closer <code>xmin</code> is to the actual minimum of the function <img src="https://render.githubusercontent.com/render/math?math=f">, the faster and the more reliable will be the minimization process.</li>
<li><code><span class="inp">real*8 :: minimum</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: minimum(:)</span></code><br />
<code>minimum</code> defines the lower bound of the interval in $\mathbb{R}^n$ on which <code>fminsearch</code> should search for the minimum of <img src="https://render.githubusercontent.com/render/math?math=f">. If <img src="https://render.githubusercontent.com/render/math?math=n = 1">, then <code>minimum</code> is just the scalar lower bound of the search interval. If <img src="https://render.githubusercontent.com/render/math?math=n > 1">, <code>minimum</code> contains the lower bounds in each search dimension of <img src="https://render.githubusercontent.com/render/math?math=f"> and therefore marks the lower corner of an <img src="https://render.githubusercontent.com/render/math?math=n">-dimensional hypercube. Note that <code>minimum</code> needs to have exactly the same size as <code>xmin</code>.</li>
<li><code><span class="inp">real*8 :: maximum</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: maximum(:)</span></code><br />
<code>maximum</code> defines the upper bound of the interval in $\mathbb{R}^n$ on which <code>fminsearch</code> should search for the minimum of <img src="https://render.githubusercontent.com/render/math?math=f">. If <img src="https://render.githubusercontent.com/render/math?math=n = 1">, then <code> maximum </code> is just the scalar upper bound of the search interval. If <img src="https://render.githubusercontent.com/render/math?math=n > 1">, <code> maximum </code> contains the upper bounds in each search dimension of <img src="https://render.githubusercontent.com/render/math?math=f"> and therefore marks the upper corner of an <img src="https://render.githubusercontent.com/render/math?math=n">-dimensional hypercube. Note that <code>maximum</code> needs to have exactly the same size as <code>xmin</code>.</li>
<li><code><span class="inp">function :: func</span></code><br />
The input <code>func</code> is the name of a Fortran function that provides the function that <code>fminsearch</code> should find a minimum of. Note that this function needs to be stored somewhere in a module and can not be an element of the <code>contains</code> statement the main program. If <code>xmin</code> is a scalar, this function must follow exactly the calling conventions:</p>
<pre>
function func(p)
implicit none
real*8, intent(in) :: p
real*8 :: func
[......]
end function func 
</pre>
<p>If <code>xmin(:)</code> is a one-dimensional array we have</p>
<pre>
function func(p)
implicit none
real*8, intent(in) :: p(:)
real*8 :: func
[......]
end function func 
</pre>
</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: xmin</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">real*8 :: xmin(:)</span></code><br />
Having successfully found the minimum of <img src="https://render.githubusercontent.com/render/math?math=f">, the resulting solution <img src="https://render.githubusercontent.com/render/math?math=x_{min}"> will again be stored in the scalar or array <code>xmin</code>, such that no additional output argument is needed. <code>xmin</code> is hence of the type <code>inout</code>.</p>
<li><code><span class="out">real*8 :: fret</span></code><br />
After the subroutine <code>fminsearch</code> has finished its iteration process, it stores the function value <img src="https://render.githubusercontent.com/render/math?math=f(x_{min})"> in the scalar variable <code>fret</code>.
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>Press, W.H., Teukolsky, S.A., Vetterling, W.T. &#038; Flannery, B.P. (1992). <span style="font-style: italic">Numerical Recipes in Fortran 90: The Art of Parallel Scientific Computing</span>, 2nd edition. Cambridge: Cambridge Univeristy Press.</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Brent, R.P. (2003). <span style="font-style: italic">Algorithms for Minimization without Derivatives</span>. Mineola: Dover Books on Mathematics.</li>
<li>Acton, F.S. (1997). <span style="font-style: italic">Numerical Methods that Work</span>. The Mathematical Association of America.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_11.f90</code></li>
<li><code>prog03_01.f90</code></li>
<li><code>prog05_01.f90</code></li>
<li><code>prog05_02.f90</code></li>
<li><code>prog05_03.f90</code></li>
<li><code>prog05_04.f90</code></li>
<li><code>prog05_05.f90</code></li>
<li><code>prog08_05.f90</code></li>
</ul>
</li>
</ul>
