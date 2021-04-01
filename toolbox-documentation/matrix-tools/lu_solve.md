
<pre>
<span class="fsub">subroutine</span> lu_solve(<span class="inp">a</span>, b)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Solves a linear equation system of the form <img src="https://render.githubusercontent.com/render/math?math=A \cdot x = b">, with a matrix <img src="https://render.githubusercontent.com/render/math?math=A \in \mathbb{R}^{n \times n}"> and vectors <img src="https://render.githubusercontent.com/render/math?math=b \in \mathbb{R}^n"> and <img src="https://render.githubusercontent.com/render/math?math=x \in \mathbb{R}^n">. Note that in order for the subroutine to work, the matrix <img src="https://render.githubusercontent.com/render/math?math=A"> needs to have full rank.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: a(:, :)</span></code><br />
A two-dimensional array defining the matrix ofthe linear equation system.</li>
<li><code><span class="inp">real*8 :: b(:)</span></code><br />
An array defining the right-hand-side vector of the equation system. Note that <code>b</code> needs to have the same length as the matrix <code>a</code></li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: b(:)</span></code><br />
Having successfully solved the linear equation system, the resulting vector <img src="https://render.githubusercontent.com/render/math?math=x"> will again be stored in the array <code>b</code>, such that no additional output argument is needed. The array <code>b</code> is hence of the type <code>inout</code>.</li>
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
<li>Golub, G.H. &#038; Van Loan, C.F. (2013). <span style="font-style: italic">Matrix Computations</span>, 4th ed. Baltimore: Johns Hopkins University Press.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_02.f90</code></li>
<li><code>prog03_06m.f90</code></li>
<li><code>prog03_07m.f90</code></li>
</ul>
</li>
</ul>
