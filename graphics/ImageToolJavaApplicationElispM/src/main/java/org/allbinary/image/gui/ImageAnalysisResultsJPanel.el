;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.image.gui

(defclass ImageAnalysisResultsJPanel (JPanel)
  ((f_avgBlueJTextField :initform nil)
   (f_avgGreenJTextField :initform nil)
   (f_avgRedJTextField :initform nil)
   (f_jComboBox1 :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel10 :initform nil)
   (f_jLabel11 :initform nil)
   (f_jLabel12 :initform nil)
   (f_jLabel13 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jLabel3 :initform nil)
   (f_jLabel4 :initform nil)
   (f_jLabel5 :initform nil)
   (f_jLabel6 :initform nil)
   (f_jLabel7 :initform nil)
   (f_jLabel8 :initform nil)
   (f_jLabel9 :initform nil)
   (f_matchingPixelsJTextField :initform nil)
   (f_maxBlueJTextField :initform nil)
   (f_maxGreenJTextField :initform nil)
   (f_maxRedJTextField :initform nil)
   (f_minBlueJTextField :initform nil)
   (f_minGreenJTextField :initform nil)
   (f_minRedJTextField :initform nil)
   (f_percentMatchingJTextField :initform nil)
   (f_totalPixelsJTextField :initform nil)))

    
(defun ImageAnalysisResultsJPanel.jnew_1 (l_imageAnalysisResultsArray)
  (let ((this (make-instance 'ImageAnalysisResultsJPanel)))
    (ImageAnalysisResultsJPanel.jinit_1 this l_imageAnalysisResultsArray)
    this))

(defun ImageAnalysisResultsJPanel.jinit_1 (this l_imageAnalysisResultsArray)
  (JR.superInit "JPanel" 0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_imageAnalysisResults)
    (cl-block jreturn
        (jm_initComponents_0 this)
        (setf l_imageAnalysisResults (aref l_imageAnalysisResultsArray 0))
        (jm_updateImageColorRangeResults_1 this l_imageAnalysisResults)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ImageAnalysisResultsJPanel))
  (let (l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel3) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_percentMatchingJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_totalPixelsJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_matchingPixelsJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jComboBox1) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel4) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel5) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel6) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel7) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_avgRedJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_avgGreenJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_avgBlueJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_minGreenJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel8) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel9) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel10) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_minRedJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_minBlueJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel11) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel12) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel13) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_maxRedJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxGreenJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_maxBlueJTextField) (JTextField.jnew_0))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Matching Pixels:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Total Pixels:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel3) "Percent Matching:")
        (jm_setEditable_1 (JR.lexicalField this 'f_percentMatchingJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_totalPixelsJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_matchingPixelsJTextField) nil)
        (jm_setModel_1 (JR.lexicalField this 'f_jComboBox1) (DefaultComboBoxModel.jnew_1 (vector (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ONE))))
        (jm_setEnabled_1 (JR.lexicalField this 'f_jComboBox1) nil)
        (jm_setText_1 (JR.lexicalField this 'f_jLabel4) "Image:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel5) "Average Red:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel6) "Average Green:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel7) "Average Blue:")
        (jm_setEditable_1 (JR.lexicalField this 'f_avgRedJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_avgGreenJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_avgBlueJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_minGreenJTextField) nil)
        (jm_setText_1 (JR.lexicalField this 'f_jLabel8) "Min Red:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel9) "Min Green:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel10) "Min Blue:")
        (jm_setEditable_1 (JR.lexicalField this 'f_minRedJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_minBlueJTextField) nil)
        (jm_setText_1 (JR.lexicalField this 'f_jLabel11) "Max Red:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel12) "Max Green:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel13) "Max Blue:")
        (jm_setEditable_1 (JR.lexicalField this 'f_maxRedJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_maxGreenJTextField) nil)
        (jm_setEditable_1 (JR.lexicalField this 'f_maxBlueJTextField) nil)
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jLabel3)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_jLabel5)) (JR.lexicalField this 'f_jLabel6)) (JR.lexicalField this 'f_jLabel7)) (JR.lexicalField this 'f_jLabel4))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jComboBox1) (GroupLayout.jstatic_PREFERRED_SIZE) 81 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_avgBlueJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_avgGreenJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_avgRedJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_totalPixelsJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_percentMatchingJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_matchingPixelsJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 81 (Short.jstatic_MAX_VALUE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jLabel12)) (JR.lexicalField this 'f_jLabel13)) (JR.lexicalField this 'f_jLabel8)) (JR.lexicalField this 'f_jLabel9)) (JR.lexicalField this 'f_jLabel10)) (JR.lexicalField this 'f_jLabel11))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_minRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_maxGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_minGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_minBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_maxRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_maxBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 82 (GroupLayout.jstatic_PREFERRED_SIZE))) 18 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel4)) (JR.lexicalField this 'f_jComboBox1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_matchingPixelsJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel8)) (JR.lexicalField this 'f_minRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_totalPixelsJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel9)) (JR.lexicalField this 'f_minGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel3)) (JR.lexicalField this 'f_percentMatchingJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel10)) (JR.lexicalField this 'f_minBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel5)) (JR.lexicalField this 'f_avgRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel11)) (JR.lexicalField this 'f_maxRedJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel6)) (JR.lexicalField this 'f_avgGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_maxGreenJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel12))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel7)) (JR.lexicalField this 'f_avgBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel13)) (JR.lexicalField this 'f_maxBlueJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))))))))

    
(unless (fboundp 'jm_updateImageColorRangeResults_1) (cl-defgeneric jm_updateImageColorRangeResults_1 (this p1)))
(cl-defmethod jm_updateImageColorRangeResults_1 ((this ImageAnalysisResultsJPanel) l_imageAnalysisResults)
  (let (l_imageColorRangeResults l_imageColorResults)
    (cl-block jreturn
        (setf l_imageColorRangeResults (jm_getImageColorRangeResults_0 l_imageAnalysisResults))
        (jm_setText_1 (JR.lexicalField this 'f_matchingPixelsJTextField) (jm_toString_0 (jm_getMatchingPixelsChecked_0 l_imageColorRangeResults)))
        (jm_setText_1 (JR.lexicalField this 'f_totalPixelsJTextField) (jm_toString_0 (jm_getTotalPixelsChecked_0 l_imageColorRangeResults)))
        (jm_setText_1 (JR.lexicalField this 'f_percentMatchingJTextField) (jm_toString_0 (jm_getPercent_0 l_imageColorRangeResults)))
        (setf l_imageColorResults (jm_getImageColorResults_0 l_imageAnalysisResults))
        (jm_setText_1 (JR.lexicalField this 'f_avgRedJTextField) (jm_toString_0 (jm_getAvgRed_0 (jm_getColorAverage_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_avgGreenJTextField) (jm_toString_0 (jm_getAvgGreen_0 (jm_getColorAverage_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_avgBlueJTextField) (jm_toString_0 (jm_getAvgBlue_0 (jm_getColorAverage_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_minRedJTextField) (jm_toString_0 (jm_getMinRed_0 (jm_getColorRange_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_minGreenJTextField) (jm_toString_0 (jm_getMinGreen_0 (jm_getColorRange_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_minBlueJTextField) (jm_toString_0 (jm_getMinBlue_0 (jm_getColorRange_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_maxRedJTextField) (jm_toString_0 (jm_getMaxRed_0 (jm_getColorRange_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_maxGreenJTextField) (jm_toString_0 (jm_getMaxGreen_0 (jm_getColorRange_0 l_imageColorResults))))
        (jm_setText_1 (JR.lexicalField this 'f_maxBlueJTextField) (jm_toString_0 (jm_getMaxBlue_0 (jm_getColorRange_0 l_imageColorResults)))))))
(JR.inheritStatics "ImageAnalysisResultsJPanel" "JPanel")


(JR.classPackage "ImageAnalysisResultsJPanel" "org.allbinary.image.gui")

