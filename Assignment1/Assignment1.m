n = 10000; % Number of random numbers to generate

% Custom random numbers
custom_rand = custom_random(n);

% Inbuilt random numbers
inbuilt_rand = rand(1, n);

% Theoretical CDF
x = linspace(0, 1, n); % x-axis values for theoretical CDF
theoretical_cdf = x; % For uniform distribution [0,1], CDF = x

% Empirical CDF of custom random numbers
[custom_sorted, ~] = sort(custom_rand);
custom_cdf = (1:n) / n;

% Empirical CDF of inbuilt random numbers
[inbuilt_sorted, ~] = sort(inbuilt_rand);
inbuilt_cdf = (1:n) / n;

% Plotting
figure;
hold on;
plot(x, theoretical_cdf, 'k--', 'LineWidth', 2, 'DisplayName', 'Theoretical CDF');
plot(custom_sorted, custom_cdf, 'r-', 'LineWidth', 2, 'DisplayName', 'CDF using custom random function');
plot(inbuilt_sorted, inbuilt_cdf, 'b-', 'LineWidth', 2, 'DisplayName', 'CDF using inbuilt random function');
xlabel('x');
ylabel('CDF');
legend show;
title('Comparison of CDFs: Custom RNG vs Inbuilt RNG vs Theoretical');
grid on;
hold off;

% Performance Stats
[func_mean_val, func_variance_val, func_corr_val] = performanceIndicators(custom_rand);
[inbuilt_mean_val, inbuilt_variance_val, inbuilt_corr_val] = performanceIndicators(inbuilt_rand);
disp('Performance Stats:');
disp('Using made function:');
fprintf("Mean: %.2f; Variance: %.2f\n", func_mean_val, func_variance_val);
disp('Using inbuilt function:');
fprintf("Mean: %.2f; Variance: %.2f\n", inbuilt_mean_val, inbuilt_variance_val);

% Step (1) - Custom random numbers from earlier
custom_rand = custom_random(n);

% Exponential Distribution (lambda = 1)
lambda = 1;
exp_rand = -log(1 - custom_rand) / lambda;

% Pareto Distribution (alpha = 2, xm = 1)
alpha = 2;
xm = 1;
pareto_rand = xm * (1 - custom_rand).^(-1/alpha);

% Gaussian (Normal) Distribution using Box-Muller
U1 = custom_random(n);
U2 = custom_random(n);
gaussian_rand = sqrt(-2 * log(U1)) .* cos(2 * pi * U2);

% Theoretical CDF for Exponential, Pareto, and Gaussian
x_exp = linspace(0, max(exp_rand), n);
exp_theoretical_cdf = 1 - exp(-lambda * x_exp);

x_pareto = linspace(min(pareto_rand), max(pareto_rand), n);
pareto_theoretical_cdf = 1 - (xm ./ x_pareto).^alpha;

x_gaussian = linspace(min(gaussian_rand), max(gaussian_rand), n);
gaussian_theoretical_cdf = 0.5 * (1 + erf(x_gaussian / sqrt(2)));

% Plot the CDFs
figure;

% Exponential CDF
subplot(3,1,1);
hold on;
[cdf_exp_sorted, ~] = sort(exp_rand);
cdf_exp_empirical = (1:n) / n;
plot(x_exp, exp_theoretical_cdf, 'k--', 'LineWidth', 2, 'DisplayName', 'Theoretical Exp CDF');
plot(cdf_exp_sorted, cdf_exp_empirical, 'r-', 'LineWidth', 2, 'DisplayName', 'Empirical Exp CDF');
xlabel('x'); ylabel('CDF');
legend show;
title('Exponential Distribution CDF');
hold off;

% Pareto CDF
subplot(3,1,2);
hold on;
[cdf_pareto_sorted, ~] = sort(pareto_rand);
cdf_pareto_empirical = (1:n) / n;
plot(x_pareto, pareto_theoretical_cdf, 'k--', 'LineWidth', 2, 'DisplayName', 'Theoretical Pareto CDF');
plot(cdf_pareto_sorted, cdf_pareto_empirical, 'b-', 'LineWidth', 2, 'DisplayName', 'Empirical Pareto CDF');
xlabel('x'); ylabel('CDF');
legend show;
title('Pareto Distribution CDF');
hold off;

% Gaussian (Normal) CDF
subplot(3,1,3);
hold on;
[cdf_gaussian_sorted, ~] = sort(gaussian_rand);
cdf_gaussian_empirical = (1:n) / n;
plot(x_gaussian, gaussian_theoretical_cdf, 'k--', 'LineWidth', 2, 'DisplayName', 'Theoretical Gaussian CDF');
plot(cdf_gaussian_sorted, cdf_gaussian_empirical, 'g-', 'LineWidth', 2, 'DisplayName', 'Empirical Gaussian CDF');
xlabel('x'); ylabel('CDF');
legend show;
title('Gaussian (Normal) Distribution CDF');
hold off;

% Lognormal Distribution
mu = 0; % Mean of the underlying normal distribution
sigma = 1; % Standard deviation of the underlying normal distribution
lognormal_rand = exp(mu + sigma * gaussian_rand);

% Plotting Lognormal Distribution CDF
x_lognormal = linspace(min(lognormal_rand), max(lognormal_rand), n);
lognormal_theoretical_cdf = 0.5 * (1 + erf((log(x_lognormal) - mu) / (sigma * sqrt(2))));

figure;
hold on;
[cdf_lognormal_sorted, ~] = sort(lognormal_rand);
cdf_lognormal_empirical = (1:n) / n;
plot(x_lognormal, lognormal_theoretical_cdf, 'k--', 'LineWidth', 2, 'DisplayName', 'Theoretical Lognormal CDF');
plot(cdf_lognormal_sorted, cdf_lognormal_empirical, 'm-', 'LineWidth', 2, 'DisplayName', 'Empirical Lognormal CDF');
xlabel('x'); ylabel('CDF');
legend show;
title('Lognormal Distribution CDF');
hold off;


function rand_nums = custom_random(n)
    % Generates 'n' uniform random numbers between 0 and 1 using LCG
    % Parameters
    a = 1664525; % Multiplier
    c = 1013904223; % Increment
    m = 2^32; % Modulus
    seed = 123456789; % Initial seed value
    
    rand_nums = zeros(1, n); % Pre-allocate space for random numbers
    rand_nums(1) = seed; % Initialize the first value with the seed
    
    for i = 2:n
        rand_nums(i) = mod(a * rand_nums(i-1) + c, m);
    end
    
    % Normalize to [0,1]
    rand_nums = rand_nums / m;
end

% Performance Indicators of various random number generators
function [mean_val, variance_val, corr_val] = performanceIndicators(rand_nums)
    % Compute mean
    mean_val = mean(rand_nums);
    
    % Compute variance
    variance_val = var(rand_nums);
    
    % Check independence using autocorrelation (lag-1)
    corr_val = corr(rand_nums(1:end-1), rand_nums(2:end));
end
