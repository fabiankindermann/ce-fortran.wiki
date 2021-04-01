
<pre>
<span class="fsub">subroutine</span> fzero(x, <span class="inp">funcv</span>, <span class="opt">check_return</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine solves a non-linear equation or equation system, meaning that it searches for a value <img src="https://render.githubusercontent.com/render/math?math=x \in \mathbb{R}^n"> such that <img src="https://render.githubusercontent.com/render/math?math=f(x) = 0">, with <img src="https://render.githubusercontent.com/render/math?math=f: \mathbb{R}^n \rightarrow \mathbb{R}^n">. <img src="https://render.githubusercontent.com/render/math?math=n"> can be either 1 or greater than one, in which case <img src="https://render.githubusercontent.com/render/math?math=x"> is either a scalar or a vector.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:)</span></code><br />
<code>x</code> can be either a scalar or a one-dimensional array, indicating whether <code>fzero</code> should solve a single equation or an equation system. The subroutine will use the values provided in <code>x</code> as starting guess for solving the equation system. Hence, the closer <code>x</code> is to the actual root of the function <img src="https://render.githubusercontent.com/render/math?math=f">, the faster and the more reliable will be the rootfinding process.</li>
<li><code><span class="inp">function :: funcv</span></code><br />
The input <code>funcv</code> is the name of a function that provides the non-linear equation or equation system that should be solved by <code>fzero</code>. Note that this function needs to be stored somewhere in a module and can not be an element of the <code>contains</code> statement the main program. If <code>x</code> is a scalar, this function must follow exactly the calling conventions:</p>
<pre>
function funcv(p)
implicit none
real*8, intent(in) :: p
real*8 :: funcv
[......]
end function funcv
</pre>
<p>If <code>x(:)</code> is a one-dimensional array we have</p>
<pre>
function funcv(p)
implicit none
real*8, intent(in) :: p(:)
real*8 :: funcv(size(p, 1))
[......]
end function funcv
</pre>
</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">real*8 :: x(:)</span></code><br />
Having successfully solved the non-linear equation or equation system, the resulting solution <img src="https://render.githubusercontent.com/render/math?math=x"> will again be stored in the scalar or array <code>x</code>, such that no additional output argument is needed. <code>x</code> is hence of the type <code>inout</code>.
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">logical :: check_return</span></code><br />
The optional logical scalar <code>check_return</code> can be used as an indicator for whether the root-finding process was successful. If everything went smoothly, then <code>check_return</code> is assigned a value of <code>.false.</code>. If, however, an error occurred throughout the iteration process within the subroutine <code>fzero</code>, <code>check_return</code> is assigned a value of <code>.true.</code>.</li>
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
<li>Broydn, C.G. (1967). Quasi-Newton methods and their application to function minimisation. <span style="font-style: italic">Mathematics of Computation</span>, 19, 577-593.</li>
<li>Allen, M.B. &#038; Isaacson, E.L. (1998). <span style="font-style: italic">Numerical Analysis for Applied Science</span>. Wiley Series in Pure and Applied Mathematics, New York: Wiley.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_08.f90</code></li>
<li><code>prog02_14.f90</code></li>
<li><code>prog03_02.f90</code></li>
<li><code>prog03_03.f90</code></li>
<li><code>prog03_04.f90</code></li>
<li><code>prog03_05.f90</code></li>
<li><code>prog03_06.f90</code></li>
<li><code>prog03_07.f90</code></li>
<li><code>prog04_02.f90</code></li>
<li><code>prog04_09.f90</code></li>
<li><code>prog06_01.f90</code></li>
<li><code>prog06_02.f90</code></li>
<li><code>prog08_06.f90</code></li>
<li><code>prog09_01.f90</code></li>
<li><code>prog09_02.f90</code></li>
<li><code>prog09_03.f90</code></li>
<li><code>prog09_04.f90</code></li>
<li><code>prog09_05.f90</code></li>
<li><code>prog09_06.f90</code></li>
<li><code>prog09_07.f90</code></li>
<li><code>prog09_08.f90</code></li>
<li><code>prog09_08m.f90</code></li>
<li><code>prog09_09.f90</code></li>
<li><code>prog09_09m.f90</code></li>
<li><code>prog09_10.f90</code></li>
<li><code>prog09_10m.f90</code></li>
<li><code>prog10_01.f90</code></li>
<li><code>prog10_02.f90</code></li>
<li><code>prog10_03.f90</code></li>
<li><code>prog10_04.f90</code></li>
<li><code>prog10_05.f90</code></li>
<li><code>prog10_06.f90</code></li>
<li><code>prog11_01.f90</code></li>
<li><code>prog11_02.f90</code></li>
<li><code>prog11_03.f90</code></li>
</ul>
</li>
</ul>
