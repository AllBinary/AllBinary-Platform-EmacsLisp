;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass ResizeImageJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageProcessorInput :initform nil)
   (f_aboveJButton :initform nil)
   (f_adjustFor16AboveJButton :initform nil)
   (f_adjustFor16BelowJButton :initform nil)
   (f_floatPercentJTextField :initform nil)
   (f_jComboBox1 :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jLabel3 :initform nil)
   (f_jTextField1 :initform nil)
   (f_jTextField2 :initform nil)
   (f_updateJButton :initform nil)))

(JR.registerInterfaces (quote ResizeImageJPanel) (quote (ImageProcessorInputCompositeInterface )))

    
(defun ResizeImageJPanel.jnew_1 (l_imageProcessorInput)
  (let ((this (make-instance 'ResizeImageJPanel)))
    (ResizeImageJPanel.jinit_1 this l_imageProcessorInput)
    this))

(defun ResizeImageJPanel.jinit_1 (this l_imageProcessorInput)
  (let (l_numberStringArray l_index l_araster)
    (cl-block jreturn
        (progn (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
     nil)
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput)
        (setf l_numberStringArray (JR.newArray nil 101))
        (setf (aref l_numberStringArray 0) (JR.str (JR.i32 (- 1))))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index 100)
                (cl-block jcontinue
            (setf (aref l_numberStringArray l_index) (JR.str l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setModel_1 (JR.lexicalField this 'f_jComboBox1) (DefaultComboBoxModel.jnew_1 l_numberStringArray))
        (setf l_araster (jm_getAlphaRaster_0 (aref (jm_getBufferedImageArray_0 (JR.lexicalField this 'f_imageProcessorInput)) 0)))
        (if (null l_araster)
            (progn
            (JR.println "there is no Alpha channel!!!!!!!!!"))
            (progn
            (JR.println "Alpha channel found !")))))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this ResizeImageJPanel))
  (let (l_logUtil l_imageUtil l_percent l_percentAsFloat l_imageProcessorInput l_files l_generatedBufferedImageArray l_width l_height l_araster l_imagePersistanceUtil l_index)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_imageUtil l_percent l_percentAsFloat l_imageProcessorInput l_files l_generatedBufferedImageArray l_width l_height l_araster l_imagePersistanceUtil l_index)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_imageUtil (ImageUtil.jm_getInstance_0))
                    (setf l_percent (JR.str (jm_getSelectedItem_0 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jComboBox1))))
                    (setf l_percentAsFloat (Float.jm_parseFloat_1 (jm_getText_0 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_floatPercentJTextField))))
                    (setf l_imageProcessorInput (jm_getImageProcessorInput_0 (JR.enclosing this 'ResizeImageJPanel)))
                    (setf l_files (jm_getFiles_0 l_imageProcessorInput))
                    (setf l_generatedBufferedImageArray nil)
                    (if (/= (jm_intValue_0 l_percentAsFloat) (JR.i32 (- 1)))
                        (progn
                        (setf l_generatedBufferedImageArray (jm_createBufferedImage2_3 l_imageUtil (jm_getBufferedImageArray_0 l_imageProcessorInput) l_percentAsFloat t)))
                        (if (/= (jm_intValue_0 l_percent) (JR.i32 (- 1)))
                        (progn
                        (setf l_generatedBufferedImageArray (jm_createBufferedImageForResize_3 l_imageUtil (jm_getBufferedImageArray_0 l_imageProcessorInput) l_percent t)))
                        (progn
                        (setf l_width (JR.str (jm_getText_0 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField1))))
                        (setf l_height (JR.str (jm_getText_0 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField2))))
                        (setf l_generatedBufferedImageArray (jm_createBufferedImage3_4 l_imageUtil (jm_getBufferedImageArray_0 l_imageProcessorInput) l_width l_height t)))))
                    (setf l_araster (jm_getAlphaRaster_0 (aref l_generatedBufferedImageArray 0)))
                    (if (null l_araster)
                        (progn
                        (JR.println "No Alpha Channel In Result"))
                        (progn
                        (JR.println "Found Alpha Channel In Result")))
                    (setf l_imagePersistanceUtil (ImagePersistanceUtil.jm_getInstance_0))
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index (length l_generatedBufferedImageArray))
                            (cl-block jcontinue
                        (jm_saveWithBatik_2 l_imagePersistanceUtil (FileWrapperUtil.jm_wrapFile_1 (aref l_files l_index)) (aref l_generatedBufferedImageArray l_index)))
                            (setf l_index (JR.i32 (+ l_index 1))))))
                    (jm_repaint_0 (jm_getParent_0 (JR.enclosing this 'ResizeImageJPanel)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this ResizeImageJPanel))
  (let (l_logUtil l_imageProcessorInput l_size l_bufferedImageArray l_bufferedImage l_index)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_imageProcessorInput l_size l_bufferedImageArray l_bufferedImage l_index)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_imageProcessorInput (jm_getImageProcessorInput_0 (JR.enclosing this 'ResizeImageJPanel)))
                    (setf l_size (length (jm_getBufferedImageArray_0 l_imageProcessorInput)))
                    (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
                    (setf l_bufferedImage nil)
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index l_size)
                            (cl-block jcontinue
                        (setf l_bufferedImage (aref l_bufferedImageArray 0))
                        (jm_setText_1 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField1) (JR.str (jm_getWidth_0 l_bufferedImage)))
                        (jm_setText_1 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField2) (JR.str (jm_getHeight_0 l_bufferedImage))))
                            (setf l_index (JR.i32 (+ l_index 1))))))
                    (jm_repaint_0 (jm_getParent_0 (JR.enclosing this 'ResizeImageJPanel)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_updateFor16Above_0) (cl-defgeneric jm_updateFor16Above_0 (this)))
(cl-defmethod jm_updateFor16Above_0 ((this ResizeImageJPanel))
  (let (l_logUtil l_imageProcessorInput l_size l_bufferedImageArray l_bufferedImage l_index)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_imageProcessorInput l_size l_bufferedImageArray l_bufferedImage l_index)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_imageProcessorInput (jm_getImageProcessorInput_0 (JR.enclosing this 'ResizeImageJPanel)))
                    (setf l_size (length (jm_getBufferedImageArray_0 l_imageProcessorInput)))
                    (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
                    (setf l_bufferedImage nil)
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index l_size)
                            (cl-block jcontinue
                        (setf l_bufferedImage (aref l_bufferedImageArray 0))
                        (jm_setText_1 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField1) (JR.str (JR.i32 (* (JR.idiv (jm_getWidth_0 l_bufferedImage) 16) 16))))
                        (jm_setText_1 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField2) (JR.str (JR.i32 (* (JR.idiv (jm_getHeight_0 l_bufferedImage) 16) 16)))))
                            (setf l_index (JR.i32 (+ l_index 1))))))
                    (jm_repaint_0 (jm_getParent_0 (JR.enclosing this 'ResizeImageJPanel)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_updateFor16Below_0) (cl-defgeneric jm_updateFor16Below_0 (this)))
(cl-defmethod jm_updateFor16Below_0 ((this ResizeImageJPanel))
  (let (l_logUtil l_imageProcessorInput l_size l_bufferedImageArray l_bufferedImage l_index)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_imageProcessorInput l_size l_bufferedImageArray l_bufferedImage l_index)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_imageProcessorInput (jm_getImageProcessorInput_0 (JR.enclosing this 'ResizeImageJPanel)))
                    (setf l_size (length (jm_getBufferedImageArray_0 l_imageProcessorInput)))
                    (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
                    (setf l_bufferedImage nil)
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index l_size)
                            (cl-block jcontinue
                        (setf l_bufferedImage (aref l_bufferedImageArray 0))
                        (jm_setText_1 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField1) (JR.str (JR.i32 (* (JR.i32 (+ (JR.idiv (jm_getWidth_0 l_bufferedImage) 16) 1)) 16))))
                        (jm_setText_1 (slot-value (JR.enclosing this 'ResizeImageJPanel) 'f_jTextField2) (JR.str (JR.i32 (* (JR.i32 (+ (JR.idiv (jm_getHeight_0 l_bufferedImage) 16) 1)) 16)))))
                            (setf l_index (JR.i32 (+ l_index 1))))))
                    (jm_repaint_0 (jm_getParent_0 (JR.enclosing this 'ResizeImageJPanel)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_getImageProcessorInput_0) (cl-defgeneric jm_getImageProcessorInput_0 (this)))
(cl-defmethod jm_getImageProcessorInput_0 ((this ResizeImageJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageProcessorInput)))))

    
(unless (fboundp 'jm_setImageProcessorInput_1) (cl-defgeneric jm_setImageProcessorInput_1 (this p1)))
(cl-defmethod jm_setImageProcessorInput_1 ((this ResizeImageJPanel) l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ResizeImageJPanel))
  (let (l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jComboBox1) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_aboveJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jTextField1) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel3) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jTextField2) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_updateJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_floatPercentJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_adjustFor16AboveJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_adjustFor16BelowJButton) (JButton.jnew_0))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Percent:")
        (jm_setModel_1 (JR.lexicalField this 'f_jComboBox1) (DefaultComboBoxModel.jnew_1 (vector "Item 1" "Item 2" "Item 3" "Item 4")))
        (jm_setText_1 (JR.lexicalField this 'f_aboveJButton) "Process")
        (jm_addActionListener_1 (JR.lexicalField this 'f_aboveJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_aboveJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Width:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel3) "Height:")
        (jm_setText_1 (JR.lexicalField this 'f_updateJButton) "Update")
        (jm_addActionListener_1 (JR.lexicalField this 'f_updateJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_updateJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_floatPercentJTextField) "-1.000000")
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_floatPercentJTextField) (Dimension.jnew_2 120 22))
        (jm_setText_1 (JR.lexicalField this 'f_adjustFor16AboveJButton) "Adjust for 16 Above")
        (jm_addActionListener_1 (JR.lexicalField this 'f_adjustFor16AboveJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_adjustFor16AboveJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_adjustFor16BelowJButton) "Adjust for 16 Below")
        (jm_addActionListener_1 (JR.lexicalField this 'f_adjustFor16BelowJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_adjustFor16BelowJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_jLabel3))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_2 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) nil) (JR.lexicalField this 'f_jComboBox1) 0 (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jTextField1)) (JR.lexicalField this 'f_jTextField2))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_UNRELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_floatPercentJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_adjustFor16AboveJButton)) (JR.lexicalField this 'f_adjustFor16BelowJButton))) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))) (jm_addGap_3 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_updateJButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_aboveJButton)) 0 250 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_addGap_3 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_jComboBox1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_floatPercentJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jTextField1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_adjustFor16AboveJButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel3)) (JR.lexicalField this 'f_jTextField2) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_adjustFor16BelowJButton))) 18 18 18) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_aboveJButton)) (JR.lexicalField this 'f_updateJButton))) 175 (Short.jstatic_MAX_VALUE)))))))

    
(unless (fboundp 'jm_aboveJButtonActionPerformed_1) (cl-defgeneric jm_aboveJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_aboveJButtonActionPerformed_1 ((this ResizeImageJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_process_0 this))))

    
(unless (fboundp 'jm_updateJButtonActionPerformed_1) (cl-defgeneric jm_updateJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_updateJButtonActionPerformed_1 ((this ResizeImageJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_update_0 this))))

    
(unless (fboundp 'jm_adjustFor16AboveJButtonActionPerformed_1) (cl-defgeneric jm_adjustFor16AboveJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_adjustFor16AboveJButtonActionPerformed_1 ((this ResizeImageJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateFor16Above_0 this))))

    
(unless (fboundp 'jm_adjustFor16BelowJButtonActionPerformed_1) (cl-defgeneric jm_adjustFor16BelowJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_adjustFor16BelowJButtonActionPerformed_1 ((this ResizeImageJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_updateFor16Below_0 this))))
(JR.inheritStatics "ResizeImageJPanel" "JPanel")
(JR.inheritStatics "ResizeImageJPanel" "ImageProcessorInputCompositeInterface")


(JR.classPackage "ResizeImageJPanel" "org.allbinary.image.gui")

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_1 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_2 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_3 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_4 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_4)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_6 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_7 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_8 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_ResizeImageJPanel_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

