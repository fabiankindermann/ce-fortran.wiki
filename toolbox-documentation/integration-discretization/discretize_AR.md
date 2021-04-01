
<pre>
<span class="fsub">subroutine</span> discretize_AR(<span class="inp">rho</span>, <span class="inp">mu</span>, <span class="inp">sigma_eps</span>, <span class="out">z</span>, <span class="out">pi</span>, <span class="opt">w</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine calculates the nodes <img src="https://render.githubusercontent.com/render/math?math=\{\hat z_i\}_{i=0}^n">, transition matrix <img src="https://render.githubusercontent.com/render/math?math=\pi = (\hat \pi_{ik})_{i,k=0}^n">, and weights <img src="https://render.githubusercontent.com/render/math?math=\{\hat w_i\}_{i=0}^n"> for an approximation of an AR(1) process with normally distributed innovations of the type<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=z_t = (1-\rho)\mu + \rho z_{t-1} + \epsilon_{t} \quad \text{with} \quad \epsilon_t \sim N(0, \sigma_\epsilon^2)."></p>
The process features an autocorrelation coefficient <img src="https://render.githubusercontent.com/render/math?math=\rho">, an unconditional mean of <img src="https://render.githubusercontent.com/render/math?math=\mu"> and a variance of the innovation of <img src="https://render.githubusercontent.com/render/math?math=\sigma_\epsilon^2">. The unconditional variance of <img src="https://render.githubusercontent.com/render/math?math=z"> is <img src="https://render.githubusercontent.com/render/math?math=\sigma^2 = \frac{\sigma_\epsilon^2}{1-\rho^2}">.</p>
<p>We can use the nodes and weights, for example, to calculate unconditional moments as<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=E\big[f(z_t)\big] = \int_{-\infty}^\infty\ \frac{1}{\sqrt{2\pi\sigma^2}} \cdot \exp\left[-\frac{1}{2}\cdot \left(\frac{z_t-\mu}{\sigma}\right)^2\right] \cdot f(z_t)\ dz_t\ \approx\ \sum_{i=0}^n \hat w_i \cdot f(\hat z_i)."></p>
The conditional moments can be calculated from<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=E\big[f(z_t)\ |\ z_{t-1} = \hat z_k\big] = \int_{-\infty}^\infty\ \frac{1}{\sqrt{2\pi\sigma_\epsilon^2}} \cdot \exp\left[-\frac{1}{2}\cdot \left(\frac{z_t-[(1-\rho)\mu + \rho z_{t-1}]}{\sigma_\epsilon}\right)^2\right] \cdot f(z_t)\ dz_t\ \approx\ \sum_{i=0}^n \hat \pi_{ki} \cdot f(\hat z_i)."></p>
This subroutine uses the Rouwenhorst method to discretize the stochastic process.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: rho</span></code><br />
A scalar indicating the autocorrelation coefficient <img src="https://render.githubusercontent.com/render/math?math=\rho">. This input value needs to be an element of the interval <img src="https://render.githubusercontent.com/render/math?math=[-1; 1]">.</li>
<li><code><span class="inp">real*8 :: mu</span></code><br />
A scalar indicating the unconditional mean <img src="https://render.githubusercontent.com/render/math?math=\mu">.</li>
<li><code><span class="inp">real*8 :: sigma_eps</span></code><br />
A scalar indicating the variance of the innovation term <img src="https://render.githubusercontent.com/render/math?math=\sigma_\epsilon^2">. This input value can not be smaller than zero.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: z(:)</span></code><br />
A one-dimensional array into which the subroutine stores the approximation nodes <img src="https://render.githubusercontent.com/render/math?math=\{\hat z_i\}_{i=0}^n">.</li>
<li><code><span class="out">real*8 :: pi(:, :)</span></code><br />
A two-dimensional array into which the subroutine stores the transition matrix <img src="https://render.githubusercontent.com/render/math?math=\pi = (\hat \pi_{ik})_{i,k=0}^n">. Note that along each dimension, <code>pi</code> needs to have the same length as <code>z</code>.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: w(:)</span></code><br />
A one-dimensional array into which the subroutine stores the weights <img src="https://render.githubusercontent.com/render/math?math=\{\hat w_i\}_{i=0}^n"> of the unconditional distribution. Note that <code>w</code> needs to have the same length as <code>z</code>.</li>
</ul>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Kopecky, K.A. &#038; Suen, R.M.H. (2010). Finite state Markov-chain approximations to highly persistent processes. <span style="font-style: italic">Review of Economic Dynamics</span>, 13(3), 701-714.</li>
<li>Rouwenhorst, K.G. (1995). Asset pricing implications of equilibrium business cycle models. in: Cooley, T.F. (Ed.), <span style="font-style: italic">Frontiers in Business Cycle Research</span>, Princeton: Princeton University Press, 294-330.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog09_03.f90</code></li>
<li><code>prog09_04.f90</code></li>
<li><code>prog09_05.f90</code></li>
<li><code>prog09_06.f90</code></li>
<li><code>prog09_07.f90</code></li>
<li><code>prog09_08.f90</code></li>
<li><code>prog09_09.f90</code></li>
<li><code>prog09_10.f90</code></li>
<li><code>prog10_01.f90</code></li>
<li><code>prog10_02.f90</code></li>
<li><code>prog10_03.f90</code></li>
<li><code>prog10_01.f90</code></li>
<li><code>prog11_02.f90</code></li>
<li><code>prog11_03.f90</code></li>
</ul>
</li>
</ul>
