clear, clc, clf
N = 2^16; 
i = 1; 
y = zeros(1,N); 

while i < N
    y(:,i) = random_num_1_7;
    i = i + 1;
end 

figure(1)
histogram(y,50)