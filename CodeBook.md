# CodeBook

## Data
Data from Samsung Galaxy S smartphone accelerometer, 30 subjects, 6 activities.
Source: UCI HAR Dataset.

## Variables in tidy_data.txt - 180 rows, 68 columns

- subject: 1 to 30, ID of the volunteer
- activity: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING
- Other 66 variables: average of each measurement
    - tBodyAcc_mean_X, tBodyAcc_std_X, etc.
    - t = time domain, f = frequency domain
    - BodyAcc = body acceleration, GravityAcc = gravity acceleration, Gyro = gyroscope
    - mean = average, std = standard deviation
    - X, Y, Z = 3 axes
    - Units: acceleration in g, gyroscope in rad/sec

## Transformations done in run_analysis.R
1. Merged train + test with rbind()
2. Kept only mean() and std() - 66 columns, excluded meanFreq()
3. Replaced activity numbers with names
4. Cleaned variable names - removed () and replaced - with _
5. Created tidy_data.txt with average of each variable for each subject and activity using aggregate()
