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

(defclass ImageUnifierJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageStrings :initform nil)
   (f_imagesRatioUtil :initform nil)
   (f_imageProcessorInput :initform nil)
   (f_icon :initform nil)
   (f_imageUnifierProperties :initform nil)
   (f_result :initform nil)
   (f_isImageFillIn :initform nil)
   (f_avgRatioJTextField :initform nil)
   (f_cellHeightJTextField :initform nil)
   (f_cellRatioJTextField :initform nil)
   (f_cellWidthJTextField :initform nil)
   (f_columnsJTextField :initform nil)
   (f_downJButton :initform nil)
   (f_fudgeItJButton :initform nil)
   (f_imageJList :initform nil)
   (f_jButton1 :initform nil)
   (f_jButton2 :initform nil)
   (f_jButtonOrder :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jLabel3 :initform nil)
   (f_jLabel4 :initform nil)
   (f_jLabel5 :initform nil)
   (f_jLabel6 :initform nil)
   (f_jPanel1 :initform nil)
   (f_jScrollPane1 :initform nil)
   (f_jScrollPane2 :initform nil)
   (f_rowsJTextField :initform nil)
   (f_upJButton :initform nil)))

(JR.registerInterfaces (quote ImageUnifierJPanel) (quote (ImageProcessorInputCompositeInterface )))

    
(defun ImageUnifierJPanel.jnew_1 (l_imageProcessorInput)
  (let ((this (make-instance 'ImageUnifierJPanel)))
    (ImageUnifierJPanel.jinit_1 this l_imageProcessorInput)
    this))

(defun ImageUnifierJPanel.jinit_1 (this l_imageProcessorInput)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imageStrings) (ImageStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imagesRatioUtil) (ImagesRatioUtil.jm_getInstance_0))
    
    
    
    
    (setf (slot-value this 'f_isImageFillIn) t)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)
        (jm_setImageProcessorInput_1 this l_imageProcessorInput)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ImageUnifierJPanel))
  (let (l_imageProcessorInput l_bufferedImageArray l_defaultListModel l_width l_height l_newWidth l_oldRatio l_newHeight l_iconBufferedImage l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_imageProcessorInput (jm_getImageProcessorInput_0 this))
            (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
            (setf (JR.lexicalField this 'f_icon) (JR.newArray nil (length l_bufferedImageArray)))
            (setf l_defaultListModel (DefaultListModel.jnew_0))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                    (cl-block jcontinue
                (setf l_width (jm_getWidth_0 (aref l_bufferedImageArray l_index)))
                (setf l_height (jm_getHeight_0 (aref l_bufferedImageArray l_index)))
                (setf l_newWidth 52)
                (setf l_oldRatio (/ l_width l_height))
                (setf l_newHeight (JR.i32 (/ (float l_newWidth) l_oldRatio)))
                (setf l_iconBufferedImage (jm_createBufferedImage_4 (ImageUtil.jm_getInstance_0) (aref l_bufferedImageArray l_index) l_newWidth l_newHeight t))
                (setf (aref (JR.lexicalField this 'f_icon) l_index) (ImageIconUnique.jnew_2 l_iconBufferedImage l_index))
                (jm_addElement_1 l_defaultListModel (aref (JR.lexicalField this 'f_icon) l_index)))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_setModel_1 (JR.lexicalField this 'f_imageJList) l_defaultListModel)
            (jm_updateOnPropertiesChange_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateImage_0) (cl-defgeneric jm_updateImage_0 (this)))
(cl-defmethod jm_updateImage_0 ((this ImageUnifierJPanel))
  (let (l_bufferedImageArray l_tempBufferedImageArray l_indexedImageIcon l_bufferedImage l_index l_totalImages l_averageRatio l_averageRatioString)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_bufferedImageArray (jm_getBufferedImageArray_0 (jm_getImageProcessorInput_0 this)))
            (setf l_tempBufferedImageArray (JR.newArray nil (length l_bufferedImageArray)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                    (cl-block jcontinue
                (setf l_indexedImageIcon (jm_getElementAt_1 (jm_getModel_0 (JR.lexicalField this 'f_imageJList)) l_index))
                (setf l_bufferedImage (jm_createBufferedImage_4 (ImageUtil.jm_getInstance_0) (aref l_bufferedImageArray (jm_getId_0 l_indexedImageIcon)) (jm_getWidth_0 (jm_getImageUnifierCell_0 (JR.lexicalField this 'f_imageUnifierProperties))) (jm_getHeight_0 (jm_getImageUnifierCell_0 (JR.lexicalField this 'f_imageUnifierProperties))) nil))
                (setf (aref l_tempBufferedImageArray l_index) l_bufferedImage))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_totalImages (JR.i32 (* (jm_getRows_0 (JR.lexicalField this 'f_imageUnifierProperties)) (jm_getColumns_0 (JR.lexicalField this 'f_imageUnifierProperties)))))
            (setf l_averageRatio (jm_getAverage_2 (JR.lexicalField this 'f_imagesRatioUtil) l_tempBufferedImageArray l_totalImages))
            (setf l_averageRatioString (jm_toString_0 l_averageRatio))
            (if (> (length l_averageRatioString) 4)
                (progn
                (setf l_averageRatioString (JR.substring l_averageRatioString 0 4))))
            (jm_setText_1 (JR.lexicalField this 'f_avgRatioJTextField) l_averageRatioString)
            (jm_setEnabled_1 (JR.lexicalField this 'f_fudgeItJButton) nil)
            (if (not (jm_isEqual_2 (JR.lexicalField this 'f_imagesRatioUtil) l_tempBufferedImageArray l_totalImages))
                (progn
                (if (JR.lexicalField this 'f_isImageFillIn)
                    (progn
                    (jm_setEnabled_1 (JR.lexicalField this 'f_fudgeItJButton) t)))))
            (jm_updateImage_1 this l_tempBufferedImageArray)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "updateImage" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateImageWithFudgedImages_0) (cl-defgeneric jm_updateImageWithFudgedImages_0 (this)))
(cl-defmethod jm_updateImageWithFudgedImages_0 ((this ImageUnifierJPanel))
  (let (l_bufferedImageArray l_tempBufferedImageArray l_indexedImageIcon l_bufferedImage l_index l_totalImages l_averageRatio l_fudgedBufferedImageArray)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_bufferedImageArray (jm_getBufferedImageArray_0 (jm_getImageProcessorInput_0 this)))
            (setf l_tempBufferedImageArray (JR.newArray nil (length l_bufferedImageArray)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                    (cl-block jcontinue
                (setf l_indexedImageIcon (jm_getElementAt_1 (jm_getModel_0 (JR.lexicalField this 'f_imageJList)) l_index))
                (setf l_bufferedImage (jm_createBufferedImage_4 (ImageUtil.jm_getInstance_0) (aref l_bufferedImageArray (jm_getId_0 l_indexedImageIcon)) (jm_getWidth_0 (jm_getImageUnifierCell_0 (JR.lexicalField this 'f_imageUnifierProperties))) (jm_getHeight_0 (jm_getImageUnifierCell_0 (JR.lexicalField this 'f_imageUnifierProperties))) nil))
                (setf (aref l_tempBufferedImageArray l_index) l_bufferedImage))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_totalImages (JR.i32 (* (jm_getRows_0 (JR.lexicalField this 'f_imageUnifierProperties)) (jm_getColumns_0 (JR.lexicalField this 'f_imageUnifierProperties)))))
            (setf l_averageRatio (jm_getAverage_2 (JR.lexicalField this 'f_imagesRatioUtil) l_tempBufferedImageArray l_totalImages))
            (setf l_fudgedBufferedImageArray (jm_fudge_3 (JR.lexicalField this 'f_imagesRatioUtil) l_tempBufferedImageArray l_totalImages l_averageRatio))
            (jm_updateImage_1 this l_fudgedBufferedImageArray)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "updateImageWithFudgedImages" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateImage_1) (cl-defgeneric jm_updateImage_1 (this p1)))
(cl-defmethod jm_updateImage_1 ((this ImageUnifierJPanel) l_tempBufferedImageArray)
  (let (l_image l_label)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_result) (jm_getImage_2 (ImageUnifierUtil.jm_getInstance_0) l_tempBufferedImageArray (JR.lexicalField this 'f_imageUnifierProperties)))
        (setf l_image (ImageIcon.jnew_1 (JR.lexicalField this 'f_result)))
        (setf l_label (JLabel.jnew_1 l_image))
        (jm_add_1 (jm_getViewport_0 (JR.lexicalField this 'f_jScrollPane2)) l_label)
        (jm_updateUI_0 this))))

    
(unless (fboundp 'jm_updateOnPropertiesChange_0) (cl-defgeneric jm_updateOnPropertiesChange_0 (this)))
(cl-defmethod jm_updateOnPropertiesChange_0 ((this ImageUnifierJPanel))
  (let (l_imageUnifierCell l_cellRatio l_cellRatioString)
    (cl-block jreturn
        (if (and (and (and (> (jm_length_0 (jm_getText_0 (JR.lexicalField this 'f_rowsJTextField))) 0) (> (jm_length_0 (jm_getText_0 (JR.lexicalField this 'f_columnsJTextField))) 0)) (> (jm_length_0 (jm_getText_0 (JR.lexicalField this 'f_cellWidthJTextField))) 0)) (> (jm_length_0 (jm_getText_0 (JR.lexicalField this 'f_cellHeightJTextField))) 0))
            (progn
            (setf (JR.lexicalField this 'f_imageUnifierProperties) (ImageUnifierProperties.jnew_0))
            (jm_setRows_1 (JR.lexicalField this 'f_imageUnifierProperties) (jm_getText_0 (JR.lexicalField this 'f_rowsJTextField)))
            (jm_setColumns_1 (JR.lexicalField this 'f_imageUnifierProperties) (jm_getText_0 (JR.lexicalField this 'f_columnsJTextField)))
            (setf l_imageUnifierCell (ImageUnifierCell.jnew_2 (jm_getText_0 (JR.lexicalField this 'f_cellWidthJTextField)) (jm_getText_0 (JR.lexicalField this 'f_cellHeightJTextField))))
            (jm_setImageUnifierCell_1 (JR.lexicalField this 'f_imageUnifierProperties) l_imageUnifierCell)
            (setf l_cellRatio (/ (float (jm_getWidth_0 l_imageUnifierCell)) (jm_getHeight_0 l_imageUnifierCell)))
            (setf l_cellRatioString (jm_toString_0 l_cellRatio))
            (if (> (length l_cellRatioString) 4)
                (progn
                (setf l_cellRatioString (JR.substring l_cellRatioString 0 4))))
            (jm_setText_1 (JR.lexicalField this 'f_cellRatioJTextField) l_cellRatioString)
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ImageUnifierJPanel))
  (let (l_commonPhoneStrings l_jPanel1Layout l_layout)
    (cl-block jreturn
        (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_jScrollPane1) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_imageJList) (JList.jnew_0))
        (setf (JR.lexicalField this 'f_jScrollPane2) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_jButton1) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_upJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_downJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_fudgeItJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_columnsJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_rowsJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel3) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_cellWidthJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel4) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_cellHeightJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel5) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_cellRatioJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel6) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_avgRatioJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jButton2) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jButtonOrder) (JButton.jnew_0))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 500 375))
        (jm_setPreferredSize_1 this (Dimension.jnew_2 0 0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_imageJList) (Dimension.jnew_2 50 0))
        (jm_setViewportView_1 (JR.lexicalField this 'f_jScrollPane1) (JR.lexicalField this 'f_imageJList))
        (jm_setText_1 (JR.lexicalField this 'f_jButton1) "Save")
        (jm_addActionListener_1 (JR.lexicalField this 'f_jButton1) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jButton1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_upJButton) "Up")
        (jm_addActionListener_1 (JR.lexicalField this 'f_upJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_upJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_downJButton) "Down")
        (jm_addActionListener_1 (JR.lexicalField this 'f_downJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_downJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_fudgeItJButton) "Fudge It!")
        (jm_addActionListener_1 (JR.lexicalField this 'f_fudgeItJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_fudgeItJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Columns:")
        (jm_setText_1 (JR.lexicalField this 'f_columnsJTextField) (slot-value l_commonPhoneStrings 'f_TWO))
        (jm_addActionListener_1 (JR.lexicalField this 'f_columnsJTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_columnsJTextFieldActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_addPropertyChangeListener_1 (JR.lexicalField this 'f_columnsJTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_columnsJTextFieldPropertyChange_1 this l_evt)))))) (JR.superInit "PropertyChangeListener" 0 janon ) janon))
        (jm_addKeyListener_1 (JR.lexicalField this 'f_columnsJTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_columnsJTextFieldKeyPressed_1 this l_evt)))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_columnsJTextFieldKeyTyped_1 this l_evt)))))) (JR.superInit "KeyAdapter" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Rows:")
        (jm_setText_1 (JR.lexicalField this 'f_rowsJTextField) (slot-value l_commonPhoneStrings 'f_TWO))
        (jm_addActionListener_1 (JR.lexicalField this 'f_rowsJTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_rowsJTextFieldActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel3) "Cell Width:")
        (jm_setText_1 (JR.lexicalField this 'f_cellWidthJTextField) "200")
        (jm_addActionListener_1 (JR.lexicalField this 'f_cellWidthJTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_9))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_cellWidthJTextFieldActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel4) "Cell Height:")
        (jm_setText_1 (JR.lexicalField this 'f_cellHeightJTextField) "150")
        (jm_addActionListener_1 (JR.lexicalField this 'f_cellHeightJTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_10))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_cellHeightJTextFieldActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel5) "Cell Ratio:")
        (jm_setEditable_1 (JR.lexicalField this 'f_cellRatioJTextField) nil)
        (jm_setText_1 (JR.lexicalField this 'f_jLabel6) "Avg Image Ratio:")
        (jm_setEditable_1 (JR.lexicalField this 'f_avgRatioJTextField) nil)
        (jm_setText_1 (JR.lexicalField this 'f_jButton2) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
        (jm_addActionListener_1 (JR.lexicalField this 'f_jButton2) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_11))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jButton2ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jButtonOrder) "Order")
        (jm_addActionListener_1 (JR.lexicalField this 'f_jButtonOrder) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_12))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jButtonOrderActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_jPanel1Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel1)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) l_jPanel1Layout)
        (jm_setHorizontalGroup_1 l_jPanel1Layout (jm_addGroup_2 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addContainerGap_0 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_jPanel1Layout)) (jm_addComponent_4 (jm_addGroup_2 (jm_addComponent_5 (jm_addComponent_5 (jm_addComponent_5 (jm_addComponent_5 (jm_addComponent_5 (jm_addComponent_5 (jm_addComponent_5 (jm_addGroup_2 (jm_addGroup_2 (jm_addComponent_5 (jm_addGroup_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (JR.lexicalField this 'f_jButton1) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (jm_addComponent_4 (jm_addPreferredGap_3 (jm_addComponent_4 (jm_createSequentialGroup_0 l_jPanel1Layout) (JR.lexicalField this 'f_upJButton) (GroupLayout.jstatic_PREFERRED_SIZE) 71 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 10 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_downJButton) (GroupLayout.jstatic_PREFERRED_SIZE) 70 (GroupLayout.jstatic_PREFERRED_SIZE))) (JR.lexicalField this 'f_fudgeItJButton) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_jPanel1Layout) (JR.lexicalField this 'f_jLabel3)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 99 (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_jPanel1Layout) (JR.lexicalField this 'f_jLabel4)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 96 (GroupLayout.jstatic_PREFERRED_SIZE))) (JR.lexicalField this 'f_avgRatioJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jLabel6) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_cellRatioJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jLabel5) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_cellHeightJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_cellWidthJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jButton2) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE)) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_jPanel1Layout) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_jLabel1))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addGroup_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_rowsJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 103 (Short.jstatic_MAX_VALUE)) (jm_addGap_3 (jm_addComponent_4 (jm_createSequentialGroup_0 l_jPanel1Layout) (JR.lexicalField this 'f_columnsJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 102 (Short.jstatic_MAX_VALUE)) 1 1 1)))) (JR.lexicalField this 'f_jButtonOrder) (GroupLayout.jstatic_DEFAULT_SIZE) 151 (Short.jstatic_MAX_VALUE))))))
        (jm_setVerticalGroup_1 l_jPanel1Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGap_3 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addGap_3 (jm_addComponent_4 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_jPanel1Layout)) (JR.lexicalField this 'f_jButton1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_upJButton)) (JR.lexicalField this 'f_downJButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jButtonOrder)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_fudgeItJButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_columnsJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_rowsJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel3)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_cellWidthJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel4)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_cellHeightJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jButton2)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel5)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_cellRatioJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) 7 7 7) (JR.lexicalField this 'f_jLabel6)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_avgRatioJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) 66 66 66)))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jScrollPane1) (GroupLayout.jstatic_PREFERRED_SIZE) 84 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jScrollPane2) (GroupLayout.jstatic_DEFAULT_SIZE) 527 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_2 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addContainerGap_0 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addComponent_5 (jm_addComponent_5 (jm_addComponent_5 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (JR.lexicalField this 'f_jPanel1) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) 0 445 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jScrollPane2) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 445 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jScrollPane1) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 445 (Short.jstatic_MAX_VALUE)))))))))

    
(unless (fboundp 'jm_jButton2ActionPerformed_1) (cl-defgeneric jm_jButton2ActionPerformed_1 (this p1)))
(cl-defmethod jm_jButton2ActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateOnPropertiesChange_0 this))))

    
(unless (fboundp 'jm_columnsJTextFieldKeyPressed_1) (cl-defgeneric jm_columnsJTextFieldKeyPressed_1 (this p1)))
(cl-defmethod jm_columnsJTextFieldKeyPressed_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_columnsJTextFieldKeyTyped_1) (cl-defgeneric jm_columnsJTextFieldKeyTyped_1 (this p1)))
(cl-defmethod jm_columnsJTextFieldKeyTyped_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_columnsJTextFieldPropertyChange_1) (cl-defgeneric jm_columnsJTextFieldPropertyChange_1 (this p1)))
(cl-defmethod jm_columnsJTextFieldPropertyChange_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fudgeItJButtonActionPerformed_1) (cl-defgeneric jm_fudgeItJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_fudgeItJButtonActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateImageWithFudgedImages_0 this))))

    
(unless (fboundp 'jm_cellHeightJTextFieldActionPerformed_1) (cl-defgeneric jm_cellHeightJTextFieldActionPerformed_1 (this p1)))
(cl-defmethod jm_cellHeightJTextFieldActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateOnPropertiesChange_0 this))))

    
(unless (fboundp 'jm_cellWidthJTextFieldActionPerformed_1) (cl-defgeneric jm_cellWidthJTextFieldActionPerformed_1 (this p1)))
(cl-defmethod jm_cellWidthJTextFieldActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateOnPropertiesChange_0 this))))

    
(unless (fboundp 'jm_columnsJTextFieldActionPerformed_1) (cl-defgeneric jm_columnsJTextFieldActionPerformed_1 (this p1)))
(cl-defmethod jm_columnsJTextFieldActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateOnPropertiesChange_0 this))))

    
(unless (fboundp 'jm_rowsJTextFieldActionPerformed_1) (cl-defgeneric jm_rowsJTextFieldActionPerformed_1 (this p1)))
(cl-defmethod jm_rowsJTextFieldActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateOnPropertiesChange_0 this))))

    
(unless (fboundp 'jm_jButton1ActionPerformed_1) (cl-defgeneric jm_jButton1ActionPerformed_1 (this p1)))
(cl-defmethod jm_jButton1ActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let (l_fileArray l_file l_filePath l_extensionIndex l_outputFile)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_fileArray (jm_getFiles_0 (JR.lexicalField this 'f_imageProcessorInput)))
            (setf l_file (aref l_fileArray 0))
            (setf l_filePath (jm_getAbsolutePath_0 l_file))
            (setf l_extensionIndex (JR.indexOf l_filePath (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG_EXTENSION)))
            (setf l_filePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.substring l_filePath 0 l_extensionIndex)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) (JR.i32 (jm_getColumns_0 (JR.lexicalField this 'f_imageUnifierProperties)))) "_By_") (JR.i32 (jm_getRows_0 (JR.lexicalField this 'f_imageUnifierProperties)))) "_Unified") (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG_EXTENSION))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "New File Path: " l_filePath) this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (setf l_outputFile (File.jnew_1 l_filePath))
            (jm_saveWithBatik_2 (ImagePersistanceUtil.jm_getInstance_0) (FileWrapperUtil.jm_wrapFile_1 l_outputFile) (JR.lexicalField this 'f_result))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "jButton1ActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_downJButtonActionPerformed_1) (cl-defgeneric jm_downJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_downJButtonActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let (l_index l_defaultListModel l_indexedImageIcon)
    (cl-block jreturn
        (setf l_index (jm_getSelectedIndex_0 (JR.lexicalField this 'f_imageJList)))
        (setf l_defaultListModel (jm_getModel_0 (JR.lexicalField this 'f_imageJList)))
        (if (and (>= l_index 0) (< (JR.i32 (+ l_index 1)) (jm_size_0 l_defaultListModel)))
            (progn
            (setf l_indexedImageIcon (jm_remove_1 l_defaultListModel l_index))
            (jm_insertElementAt_2 l_defaultListModel l_indexedImageIcon (JR.i32 (+ l_index 1)))
            (jm_setSelectedIndex_1 (JR.lexicalField this 'f_imageJList) (JR.i32 (+ l_index 1)))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_upJButtonActionPerformed_1) (cl-defgeneric jm_upJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_upJButtonActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let (l_index l_defaultListModel l_indexedImageIcon)
    (cl-block jreturn
        (setf l_index (jm_getSelectedIndex_0 (JR.lexicalField this 'f_imageJList)))
        (if (> l_index 0)
            (progn
            (setf l_defaultListModel (jm_getModel_0 (JR.lexicalField this 'f_imageJList)))
            (setf l_indexedImageIcon (jm_remove_1 l_defaultListModel l_index))
            (jm_insertElementAt_2 l_defaultListModel l_indexedImageIcon (JR.i32 (- l_index 1)))
            (jm_setSelectedIndex_1 (JR.lexicalField this 'f_imageJList) (JR.i32 (- l_index 1)))
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_jButtonOrderActionPerformed_1) (cl-defgeneric jm_jButtonOrderActionPerformed_1 (this p1)))
(cl-defmethod jm_jButtonOrderActionPerformed_1 ((this ImageUnifierJPanel) l_evt)
  (let (l_defaultListModel l_size l_last l_indexedImageIcon l_index)
    (cl-block jreturn
        (setf l_defaultListModel (jm_getModel_0 (JR.lexicalField this 'f_imageJList)))
        (setf l_size (jm_size_0 l_defaultListModel))
        (setf l_last (JR.i32 (- l_size 1)))
        (progn
            (setf l_index l_last)
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_indexedImageIcon (jm_remove_1 l_defaultListModel l_last))
            (jm_insertElementAt_2 l_defaultListModel l_indexedImageIcon (JR.i32 (- l_last l_index))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (if (> l_size 0)
            (progn
            (jm_setSelectedIndex_1 (JR.lexicalField this 'f_imageJList) 0)
            (jm_updateImage_0 this))))))

    
(unless (fboundp 'jm_getImageProcessorInput_0) (cl-defgeneric jm_getImageProcessorInput_0 (this)))
(cl-defmethod jm_getImageProcessorInput_0 ((this ImageUnifierJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageProcessorInput)))))

    
(unless (fboundp 'jm_setImageProcessorInput_1) (cl-defgeneric jm_setImageProcessorInput_1 (this p1)))
(cl-defmethod jm_setImageProcessorInput_1 ((this ImageUnifierJPanel) l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput)
        (jm_init_0 this))))
(JR.inheritStatics "ImageUnifierJPanel" "JPanel")
(JR.inheritStatics "ImageUnifierJPanel" "ImageProcessorInputCompositeInterface")


(JR.classPackage "ImageUnifierJPanel" "org.allbinary.image.gui")

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_6 (PropertyChangeListener) ((jcallbacks :initform [])))
(JR.defmethod jm_propertyChange_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_7 (KeyAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_keyPressed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(JR.defmethod jm_keyTyped_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 1) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_8 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_9 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_9) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_10 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_10) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_11 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_11) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_12 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ImageUnifierJPanel_12) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

