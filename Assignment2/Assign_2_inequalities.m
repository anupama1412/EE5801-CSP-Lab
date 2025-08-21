% Parameters
N = 1e5; % Number of random variables
Y_values = [2, 3, 4, 5]; % Values for Y
mean_half_normal = sqrt(2/pi); % Mean of half-normal distribution
variance_half_normal = 1 - 2/pi; % Variance of half-normal distribution

% Generate half-normal random variables (abs of normal distribution)
Z = abs(randn(1, N));
X = Z; % Half-normal RV X

% Calculate theoretical probabilities Pr{X > Y}
P_X_greater_Y = arrayfun(@(Y) 2 * qfunc(Y), Y_values);

% Calculate bounds using inequalities

% 1. Markov inequality: P(X > Y) <= E[X]/Y
P_markov_bound = mean_half_normal ./ Y_values;

% 2. Chebyshev inequality: P(X > Y) <= Var(X) / Y^2
P_chebyshev_bound = variance_half_normal ./ (Y_values .^ 2);

% 3. Chernov bound: P(X > Y) <= exp(-Y^2 / 2)
P_chernov_bound = exp(-Y_values.^2 / 2);

% Plotting the probabilities and bounds
figure;
hold on;

% Plot theoretical probabilities
plot(Y_values, P_X_greater_Y, 'b', 'LineWidth', 2, 'DisplayName', 'Theoretical P(X > Y)');

% Plot Markov bound
plot(Y_values, P_markov_bound, 'r--', 'LineWidth', 2, 'DisplayName', 'Markov Bound');

% Plot Chebyshev bound
plot(Y_values, P_chebyshev_bound, 'g-.', 'LineWidth', 2, 'DisplayName', 'Chebyshev Bound');

% Plot Chernov bound
plot(Y_values, P_chernov_bound, 'm:', 'LineWidth', 2, 'DisplayName', 'Chernov Bound');

% Labels and legend
xlabel('Y');
ylabel('P(X > Y)');
title('Comparison of Theoretical Pr{X > Y} and Bounds');
legend('Location', 'northeast');
grid on;
hold off;
