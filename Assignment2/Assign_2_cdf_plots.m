% Parameters
n = 2; % Degrees of freedom for Chi-Square distributions
sigma = 1; % Standard deviation for Rayleigh and Rician
mu = 1; % Mean for Non-central and Rician distribution
N = 1e5; % Number of samples

% 1. Central Chi-Square distribution (sum of squares of 2 Gaussian RVs)
U1 = rand(N, 1);
U2 = rand(N, 1);
central_chi2 = chi2inv(U1, n); % Inverse CDF for Chi-Square

% 2. Non-central Chi-Square distribution (shifted Gaussian RVs)
U_nc = rand(N, 1);
non_central_chi2 = ncx2inv(U_nc, n, mu^2); % Inverse CDF for Non-central Chi-Square

% 3. Rayleigh distribution
U_r = rand(N, 1);
rayleigh_rv = sigma * sqrt(-2 * log(1 - U_r)); % Inverse CDF for Rayleigh

% 4. Rician distribution
U_rician = rand(N, 1);
% Using the relationship with the non-central Chi-Square
rician_rv = sqrt(ncx2inv(U_rician, 2, (mu / sigma)^2)); % Approximate Rician CDF

% Generate empirical CDF plots with distinct colors
figure;

% Central Chi-Square CDF
subplot(2, 2, 1);
cdfplot(central_chi2);
hold on;
x_vals = linspace(0, max(central_chi2), 100);
plot(x_vals, chi2cdf(x_vals, n), 'r', 'LineWidth', 2, 'LineStyle', '--');
title('Central Chi-Square CDF (n=2)');
legend('Empirical CDF (Blue)', 'Theoretical CDF (Red)');
hold off;

% Non-central Chi-Square CDF
subplot(2, 2, 2);
cdfplot(non_central_chi2);
hold on;
plot(x_vals, ncx2cdf(x_vals, n, mu^2), 'g', 'LineWidth', 2, 'LineStyle', '--');
title('Non-central Chi-Square CDF (n=2, \lambda=1)');
legend('Empirical CDF (Blue)', 'Theoretical CDF (Green)');
hold off;

% Rayleigh CDF
subplot(2, 2, 3);
cdfplot(rayleigh_rv);
hold on;
plot(x_vals, raylcdf(x_vals, sigma), 'm', 'LineWidth', 2, 'LineStyle', '--');
title('Rayleigh CDF (\sigma=1)');
legend('Empirical CDF (Blue)', 'Theoretical CDF (Magenta)');
hold off;

% Rician CDF (using non-central chi square with 2 degrees of freedom)
subplot(2, 2, 4);
cdfplot(rician_rv);
hold on;
rician_cdf = ncx2cdf((x_vals / sigma).^2, 2, (mu / sigma)^2);  % Approximate Rician CDF
plot(x_vals, rician_cdf, 'k', 'LineWidth', 2, 'LineStyle', '--');
title('Rician CDF (\sigma=1, \nu=1)');
legend('Empirical CDF (Blue)', 'Theoretical CDF (Black)');
hold off;
