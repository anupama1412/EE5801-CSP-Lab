% Parameters
N = 1e5; % Number of random variables
n = 100; % Number of points for plotting
x_vals = linspace(0, 5, n); % Range for plotting Q-function and its bounds

% Generate Gaussian random variables using Box-Muller transform
U1 = rand(1, N); % or replace this with custom_random(N)
U2 = rand(1, N); % or replace this with custom_random(N)
gaussian_rand = sqrt(-2 * log(U1)) .* cos(2 * pi * U2);
x_gaussian = linspace(min(gaussian_rand), max(gaussian_rand), n);

% Gaussian theoretical CDF
gaussian_theoretical_cdf = 0.5 * (1 + erf(x_gaussian / sqrt(2)));

% Q-function from Gaussian CDF
Q_func_empirical = 1 - gaussian_theoretical_cdf;

% Approximation of Q-function
Q_func_approximation = (1/12) * exp(-x_vals.^2 / 2) + (1/4) * exp(-2 * x_vals.^2 / 3);

% Upper bound 1 for Q-function
Q_func_upper_bound1 = 0.5 * exp(-x_vals.^2 / 2);

% Upper bound 2 for Q-function
Q_func_upper_bound2 = exp(-x_vals.^2 / 2) ./ (sqrt(2 * pi) * x_vals);

% Lower bound for Q-function
Q_func_lower_bound = exp(-x_vals.^2 / 2) .* x_vals ./ (sqrt(2 * pi) * (x_vals.^2 + 1));

% In-built Q-function
Q_func_builtin = qfunc(x_vals);

% Plot all 6 curves
figure;
hold on;
plot(x_gaussian, Q_func_empirical, 'b', 'LineWidth', 2, 'DisplayName', 'Empirical Q-function (Gaussian CDF)');
plot(x_vals, Q_func_approximation, 'g-.', 'LineWidth', 2, 'DisplayName', 'Q-function Approximation');
plot(x_vals, Q_func_upper_bound1, 'm:', 'LineWidth', 2, 'DisplayName', 'Upper Bound 1');
plot(x_vals, Q_func_upper_bound2, 'k--', 'LineWidth', 2, 'DisplayName', 'Upper Bound 2');
plot(x_vals, Q_func_lower_bound, 'c-.', 'LineWidth', 2, 'DisplayName', 'Lower Bound');
plot(x_vals, Q_func_builtin, 'y', 'LineWidth', 2, 'DisplayName', 'In-built Q-function (qfunc)');

% Labels and legend
xlabel('x');
ylabel('Q(x)');
title('Q-function and its bounds/approximations');
legend('Location', 'northeast');
ylim([0 2]);
grid on;
hold off;
