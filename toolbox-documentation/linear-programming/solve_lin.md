
<pre>
<span class="fsub">subroutine</span> solve_lin(<span class="out">x</span>, <span class="inp">c</span>, <span class="inp">A</span>, <span class="inp">b</span>, <span class="inp">numle</span>, <span class="inp">numge</span>, <span class="inp">numeq</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine applies the simplex algorithm to solve a linear programming problem of the form<br />
<p align="center"><img src="https://latex.codecogs.com/svg.latex?\min_{x \in \mathbb{R}^{n}} \enspace c^T \cdot x\\"/><br/>
<img src="https://latex.codecogs.com/svg.latex?\text{s.t.}\enspace A_1 \cdot x \leq b_1 \enspace , \enspace A_2 \cdot x \geq b_2 \enspace , \enspace A_3 \cdot x = b_3."/></p>
We thereby have<br />
<p align="center"><img src="https://latex.codecogs.com/svg.latex?c \in \mathbb{R}^n ,\ A_1 \in \mathbb{R}^{m_1\times n} ,\ b_1 \in \mathbb{R}^{m_1} ,"/><br>
<img src="https://latex.codecogs.com/svg.latex?A_2 \in \mathbb{R}^{m_2\times n} ,\ b_2 \in \mathbb{R}^{m_2} ,\ A_3 \in \mathbb{R}^{m_3\times n} ,\ b_3 \in \mathbb{R}^{m_3}."/></p>
Next to the coefficient vector <img src="https://latex.codecogs.com/svg.latex?c"/>, the input to this subroutine is a stacked matrix and a stacked vector<br />
<p align="center"><img src="https://latex.codecogs.com/svg.latex?A = \begin{bmatrix} A_1\\ A_2\\ A_3\end{bmatrix} \quad \text{and} \quad b = \begin{bmatrix} b_1\\ b_2\\ b_3\end{bmatrix}."/></p>
Note that the matrix and vector need to be stacked in exactly this order, meaning first the set of lower than or equality constraints, then the set of greater than or equality constraints and last the strict equality constraints.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: c(:)</span></code><br />
The coefficients <img src="https://latex.codecogs.com/svg.latex?c"/> of the linear program. Note that this one-dimensional array needs to have exactly the same length as the array <code>x</code>.</li>
<li><code><span class="inp">real*8 :: A(:, :)</span></code><br />
The stacked coefficient matrix for the total set of constraints. Note that this two-dimensional array needs to have the length <img src="https://latex.codecogs.com/svg.latex?m_1 + m_2 + m_3"/> in the first dimension and the same length as the array <code>x</code> in the second dimension.</li>
<li><code><span class="inp">real*8 :: b(:)</span></code><br />
The stacked vector for the total set of constraints. Note that this one-dimensional array needs to have the length <img src="https://latex.codecogs.com/svg.latex?m_1 + m_2 + m_3"/>.</li>
<li><code><span class="inp">integer :: numle </span></code><br />
This integer scalar tells the subroutine how many lower than or equality constraints <img src="https://latex.codecogs.com/svg.latex?m_1"/> the linear program has.</li>
<li><code><span class="inp">integer :: numge </span></code><br />
This integer scalar tells the subroutine how many greater than or equality constraints <img src="https://latex.codecogs.com/svg.latex?m_2"/> the linear program has.</li>
<li><code><span class="inp">integer :: numeq </span></code><br />
This integer scalar tells the subroutine how many strict equality constraints <img src="https://latex.codecogs.com/svg.latex?m_3"/> the linear program has.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: x(:)</span></code><br />
A one-dimensional array into which the subroutine stores the solution vector of the linear program.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Dantzig, G.B. &#038; Thapa, M. N. (1997). <span style="font-style: italic">Linear Programming 1: Introduction</span>. New York: Springer Series in Operations Research and Financial Engineering.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_20.f90</code></li>
</ul>
</li>
</ul>
