
<pre>
<span class="fsub">function</span> lu_invert(a)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Determines the inverse <img src="https://render.githubusercontent.com/render/math?math=A^{-1} \in \mathbb{R}^{n \times n}"> of a matrix <img src="https://render.githubusercontent.com/render/math?math=A \in \mathbb{R}^{n \times n}">, such that <img src="https://render.githubusercontent.com/render/math?math=A \cdot A^{-1} = A^{-1} \cdot A = I">. Note that <img src="https://render.githubusercontent.com/render/math?math=A"> needs to be a square matrix of full rank for this subroutine to work.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: a(:, :)</span></code><br />
A two-dimensional array representing the matrix that should be inverted.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: a(:, :)</span></code><br />
Having successfully inverted the input matrix, the resulting matrix <img src="https://render.githubusercontent.com/render/math?math=A^{-1}"> will again be stored in the array <code>a</code>, such that no additional output argument is needed. The array <code>a</code> is hence of the type <code>inout</code>./li>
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
<li><code>prog02_03.f90</code></li>
<li><code>prog04_01.f90</code></li>
</ul>
</li>
</ul>
