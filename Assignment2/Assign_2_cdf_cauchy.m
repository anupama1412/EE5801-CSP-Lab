% Parameters
N = 1e5; % Number of samples
num_vars = 10; % Number of Cauchy random variables to sum

% Generate N samples of Y = (1/10) * sum(X_i), where X_i ~ Cauchy(0,1)
X = tan(pi * (rand(N, num_vars) - 0.5)); % Generate Cauchy random variables using inverse transform method
Y = sum(X, 2) / num_vars; % Sum the variables and divide by 10

% Empirical CDF
[sorted_Y, sorted_idx] = sort(Y); % Sort Y values
empirical_cdf = (1:N) / N; % Empirical CDF values

% Plot the empirical CDF
figure;
plot(sorted_Y, empirical_cdf, 'b', 'LineWidth', 2);
xlabel('Y');
ylabel('CDF');
title('Empirical CDF of Y = (1/10) * sum_{i=1}^{10} X_i where X_i ~ Cauchy(0,1)');
grid on;
