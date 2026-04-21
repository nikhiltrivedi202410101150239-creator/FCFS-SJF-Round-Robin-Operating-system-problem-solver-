clc;
clear;

// Input
n = input("Enter number of processes: ");
bt = zeros(1,n); // burst time

for i=1:n
    bt(i) = input("Enter burst time for process "+string(i)+": ");
end

// -------- FCFS --------
wt_fcfs = zeros(1,n);
tat_fcfs = zeros(1,n);

wt_fcfs(1) = 0;
for i=2:n
    wt_fcfs(i) = wt_fcfs(i-1) + bt(i-1);
end

for i=1:n
    tat_fcfs(i) = wt_fcfs(i) + bt(i);
end

disp("FCFS Waiting Time:", wt_fcfs);
disp("FCFS Turnaround Time:", tat_fcfs);
disp("Average WT (FCFS):", mean(wt_fcfs));
disp("Average TAT (FCFS):", mean(tat_fcfs));


// -------- SJF --------
[bt_sorted, index] = gsort(bt, "g", "i");

wt_sjf = zeros(1,n);
tat_sjf = zeros(1,n);

wt_sjf(1) = 0;
for i=2:n
    wt_sjf(i) = wt_sjf(i-1) + bt_sorted(i-1);
end

for i=1:n
    tat_sjf(i) = wt_sjf(i) + bt_sorted(i);
end

disp("SJF Waiting Time:", wt_sjf);
disp("SJF Turnaround Time:", tat_sjf);
disp("Average WT (SJF):", mean(wt_sjf));
disp("Average TAT (SJF):", mean(tat_sjf));


// -------- Round Robin --------
quantum = input("Enter Time Quantum: ");

rem_bt = bt;
wt_rr = zeros(1,n);
t = 0;

while %t
    done = %t;
    for i=1:n
        if rem_bt(i) > 0 then
            done = %f;
            if rem_bt(i) > quantum then
                t = t + quantum;
                rem_bt(i) = rem_bt(i) - quantum;
            else
                t = t + rem_bt(i);
                wt_rr(i) = t - bt(i);
                rem_bt(i) = 0;
            end
        end
    end
    if done then
        break;
    end
end

tat_rr = wt_rr + bt;

disp("RR Waiting Time:", wt_rr);
disp("RR Turnaround Time:", tat_rr);
disp("Average WT (RR):", mean(wt_rr));
disp("Average TAT (RR):", mean(tat_rr));


