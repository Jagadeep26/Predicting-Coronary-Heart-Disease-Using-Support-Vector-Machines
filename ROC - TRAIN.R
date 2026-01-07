# Load the pROC package
library(pROC)

# Assuming you have predicted probabilities and true labels
# Replace pred_probs and true_labels with your actual data
true_labels_svm2 <- c(-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, -1, 1, 1, 1)
#svm2 - 1000
svm2_1000 <- c(-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, 1, 1, -1, 1, 1, 1, 1, 1, 1, -1, 1, 1, 1, 1, -1, 1, -1, -1, -1)


true_labels_svm3 <- c(-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
#TRAINING
svm3_10 <- c(-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, 1, 1, -1, 1, 1, 1, 1, 1, 1, 1, -1, 1, 1, 1)
length(svm3_10)
svm3_50 <- c(-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, 1, 1, -1, 1, 1, 1, 1, 1, 1, 1, -1, 1, 1, 1)
length(svm3_50)
#svm3_1000 <- c(-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, -1, 1, -1, 1, 1, 1, 1, 1, 1, -1, 1, 1, 1, 1)
length(svm3_1000)

# Create an ROC curve
roc_curve <- roc(true_labels_svm2, svm2_1000)
roc_curve1 <- roc(true_labels_svm3, svm3_10)
roc_curve2 <- roc(true_labels_svm3, svm3_50)
#roc_curve3 <- roc(true_labels_svm3, svm3_1000)


# Plot the ROC curve
plot(roc_curve, main = "ROC Curve Training Dataset", col = "blue", lwd = 2)
lines(roc_curve2, main = "ROC Curve", col = "red", lwd = 2)
lines(roc_curve1, main = "ROC Curve", col = "green", lwd = 2,lty=3)
#lines(roc_curve3, main = "ROC Curve", col = "purple", lwd = 2)



# Add AUC value to the plot
text(0.10, 0.6, paste("AUC =", round(auc(roc_curve), 4)), col = "blue")
text(0.10, 0.5, paste("AUC =", round(auc(roc_curve1), 4)), col = "green")
text(0.10, 0.4, paste("AUC =", round(auc(roc_curve2), 4)), col = "red")
#text(0.10, 0.7, paste("AUC =", round(auc(roc_curve2), 4)), col = "purple")

# Add legend
legend("bottomright", legend = c("SVM2 - 1000","SVM3 - 10","SVM3 - 50"), col = c("blue","green","red"), lty = c(1,3, 1), lwd = c(2, 2, 2))
