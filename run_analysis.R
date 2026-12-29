# Step 2 - Read files

features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")

# Train
x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

# Test
x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")
# Step 3 - Merge train + test
x_all <- rbind(x_train, x_test)
y_all <- rbind(y_train, y_test)
subject_all <- rbind(subject_train, subject_test)

dim(x_all)
# Step 4 - Mean and std only
mean_std_cols <- grep("mean\\(\\)|std\\(\\)", features[,2])
x_mean_std <- x_all[, mean_std_cols]

length(mean_std_cols)
dim(x_mean_std)
# Step 5 - Descriptive activity names
y_all[,1] <- activity_labels[y_all[,1], 2]

# Step 6 - Descriptive variable names
names(x_mean_std) <- features[mean_std_cols, 2]
names(x_mean_std) <- gsub("\\(\\)", "", names(x_mean_std))
names(x_mean_std) <- gsub("-", "_", names(x_mean_std))
# Step 7 - Combine into one clean data set
clean_data <- cbind(subject_all, y_all, x_mean_std)
names(clean_data)[1:2] <- c("subject", "activity")

# Step 8 - Average for each subject + activity
tidy_data <- aggregate(. ~ subject + activity, data = clean_data, mean)

# Save it
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)