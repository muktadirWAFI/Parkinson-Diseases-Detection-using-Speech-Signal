function [cost weight bias] = graddes(X, Y)

X = [ones(size(X,1),1) X];

% Initialize parameters
theta = zeros(size(X,2),1); % Initialize parameters to zeros
alpha = 0.09; % Learning rate
num_iters = 6000; % Number of iterations

% Gradient descent
for iter = 1:num_iters

    h = sigmoid(X * theta);

    % computing gradient for weights except the bias term
    gradient_weights = (1/length(Y)) * X(:,2:end)' * (h - Y);

    % computing gradient for bias term 
    gradient_bias = (1/length(Y)) * sum(h - Y);

    % updating the weights
    theta(2:end) = theta(2:end) - alpha * gradient_weights;

    % updating the bias term
    theta(1) = theta(1) - alpha * gradient_bias;
    cost = -(1/length(Y)) * sum(Y .* log(h) + (1 - Y) .* log(1 - h))
end
cost = -(1/length(Y)) * sum(Y .* log(h) + (1 - Y) .* log(1 - h));
weight = theta(2:end);
bias = theta(1);

end
