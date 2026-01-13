
% Remove all files in the current directory
delete('*');


% The following code opens a dialog for selecting a single file for uploading
[fileName1, filePath1] = uigetfile('.xlsx;.csv', 'Upload Share 1%');
[fileName2, filePath2] = uigetfile('.xlsx;.csv', 'Upload Rate');


% Get the full path of the two uploaded files
file1 = fullfile(filePath1, fileName1);
file2 = fullfile(filePath2, fileName2);


% Read the content of the first uploaded file as a data frame
if endsWith(fileName1, '.xlsx')
data1 = readtable(file1, 'Sheet', 'Sheet1');
elseif endsWith(fileName1, '.csv')
data1 = readtable(file1);
end


% Get the values of the second column of the first data frame
data_sh = table2array(data1(:,2));


% Read the content of the second uploaded file as a data frame
if endsWith(fileName2, '.xlsx')
data2 = readtable(file2, 'Sheet', 'Sheet1');
elseif endsWith(fileName2, '.csv')
data2 = readtable(file2);
end


% Get the values of the second column of the second data frame
rs = table2array(data2(:,2));


% Download the estimated_share1.xlsx file
url = 'https://docs.google.com/spreadsheets/d/1_bpH7cIN2ZV2z-m5ExcL34DLTVxeNqrJv5fLmgx8Jak/export?format=xlsx';
websave('estimated_share1.xlsx', url);


% Read the content of the estimated_share1.xlsx file as a data frame
estimated_share_data = readtable('estimated_share1.xlsx');
%We need to remove the first row from this file because MatLab doesn't like
%non numerical things in matrixes. This should be done for any other excel
%files.

% Get the values of the first column of the estimated_share_data data frame
vec_rate_min = table2array(estimated_share_data(:,1));


% Get the values of the absolute difference between the third column and the first value of the data_sh array
vec_share_min = abs(table2array(estimated_share_data(:,3)) - data_sh(1));


% Get the location of the minimum value in vec_share_min
sigma_share_locs = find(vec_share_min == min(vec_share_min));


% Get the values of the third column of the estimated_share_data data frame
xx = table2array(estimated_share_data(:,3));


% Get the value of the third column at the location where vec_share_min is minimum
sig0 = xx(sigma_share_locs);


%gets the minimum values of each 2 columns
minvalues = min(data1);
%sets year column min as the min
start_year = minvalues(1);
%repeated steps for the max
maxvalues = max(data1);
end_year = maxvalues(1);

mu0 = .02; %initial given mu

%estimate initial data
%10 random numbers
rand(10);
t = 500;
people = 10000;
dt = 0.1;
% creates an array of ones
XX = ones([people,1]);

choice_ = [[0,1],[1-rs(0).*dt, rs(0).*dt]];

%Finish this part then do srGBM parameters part next

%MFPT in srGBM
