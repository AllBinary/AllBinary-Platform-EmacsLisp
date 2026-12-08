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

(defclass RotationSpriteImageJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_imageStrings :initform nil)
   (f_imageProcessorInput :initform nil)
   (f_result :initform nil)
   (f_generateJButton :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jLabel3 :initform nil)
   (f_jPanel1 :initform nil)
   (f_jPanel2 :initform nil)
   (f_jPanel3 :initform nil)
   (f_totalAngleJComboBox :initform nil)
   (f_totalFramesJComboBox :initform nil)
   (f_writeOverOriginalJCheckBox :initform nil)))

(JR.registerInterfaces (quote RotationSpriteImageJPanel) (quote (ImageProcessorInputCompositeInterface )))

    
(defun RotationSpriteImageJPanel.jnew_1 (l_imageProcessorInput)
  (let ((this (make-instance 'RotationSpriteImageJPanel)))
    (RotationSpriteImageJPanel.jinit_1 this l_imageProcessorInput)
    this))

(defun RotationSpriteImageJPanel.jinit_1 (this l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_imageStrings) (ImageStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
     nil)
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this RotationSpriteImageJPanel))
  (let (l_logUtil l_generatedBufferedImageArray l_imageProcessorInput l_bufferedImageArray l_totalFrames l_totalAngle l_file l_filePath l_extensionIndex l_isWritten l_index)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_generatedBufferedImageArray l_imageProcessorInput l_bufferedImageArray l_totalFrames l_totalAngle l_file l_filePath l_extensionIndex l_isWritten l_index)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_generatedBufferedImageArray nil)
                    (setf l_imageProcessorInput (jm_getImageProcessorInput_0 (JR.enclosing this 'RotationSpriteImageJPanel)))
                    (setf l_bufferedImageArray (jm_getBufferedImageArray_0 l_imageProcessorInput))
                    (progn
                        (setf l_index 0)
                        (cl-block jbreak (while (< l_index (length l_bufferedImageArray))
                            (cl-block jcontinue
                        (setf l_totalFrames (JR.str (jm_getSelectedItem_0 (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_totalFramesJComboBox))))
                        (setf l_totalAngle (JR.str (jm_getSelectedItem_0 (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_totalAngleJComboBox))))
                        (setf l_generatedBufferedImageArray (jm_getRotatedImages_3 (ImageJ2SERotationUtil.jm_getInstance_0) (aref l_bufferedImageArray l_index) l_totalFrames l_totalAngle))
                        (setf (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_result) (jm_createSpriteImage_1 (ImageJ2SERotationUtil.jm_getInstance_0) l_generatedBufferedImageArray))
                        (jm_repaint_0 (jm_getParent_0 (JR.enclosing this 'RotationSpriteImageJPanel)))
                        (setf l_file (aref (jm_getFiles_0 l_imageProcessorInput) l_index))
                        (if (not (jm_isSelected_0 (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_writeOverOriginalJCheckBox)))
                            (progn
                            (setf l_filePath (jm_getAbsolutePath_0 l_file))
                            (setf l_extensionIndex (JR.indexOf l_filePath (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG_EXTENSION)))
                            (setf l_filePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.substring l_filePath 0 l_extensionIndex)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) "sprite") (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG_EXTENSION))))
                            (jm_putF_3 l_logUtil (JR.concat "New File Path: " l_filePath) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
                            (setf l_file (File.jnew_1 l_filePath))))
                        (setf l_isWritten (ImageIO.jm_write_3 (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_result) (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG) l_file))
                        (jm_putF_3 l_logUtil (JR.concat (JR.concat (JR.concat "File: " (JR.str l_file)) " Wrote: ") (JR.boolean l_isWritten)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))
                            (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this RotationSpriteImageJPanel))
  (let (l_jPanel1Layout l_jPanel2Layout l_jPanel3Layout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jPanel1) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_graphics) 
  (let ()
    (cl-block jreturn
                (if (not (null (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_result)))
                    (progn
                    (jm_drawImage_6 l_graphics (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_result) 0 0 (jm_getWidth_1 (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_result) nil) (jm_getHeight_1 (slot-value (JR.enclosing this 'RotationSpriteImageJPanel) 'f_result) nil) nil)))))))) (JR.superInit "JPanel" 0 janon ) janon))
        (setf (JR.lexicalField this 'f_jPanel2) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_totalFramesJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_generateJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_totalAngleJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel3) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_writeOverOriginalJCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel3) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf l_jPanel1Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel1)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) l_jPanel1Layout)
        (jm_setHorizontalGroup_1 l_jPanel1Layout (jm_add_3 (jm_createParallelGroup_1 l_jPanel1Layout (GroupLayout.jstatic_LEADING)) 0 436 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_jPanel1Layout (jm_add_3 (jm_createParallelGroup_1 l_jPanel1Layout (GroupLayout.jstatic_LEADING)) 0 227 (Short.jstatic_MAX_VALUE)))
        (jm_setModel_1 (JR.lexicalField this 'f_totalFramesJComboBox) (DefaultComboBoxModel.jnew_1 (vector (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_FOUR) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_NINE) "18" "20" "36")))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Total Frames:")
        (jm_setText_1 (JR.lexicalField this 'f_generateJButton) "Generate")
        (jm_addActionListener_1 (JR.lexicalField this 'f_generateJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_generateJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setModel_1 (JR.lexicalField this 'f_totalAngleJComboBox) (DefaultComboBoxModel.jnew_1 (vector "360" "90")))
        (jm_addActionListener_1 (JR.lexicalField this 'f_totalAngleJComboBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_totalAngleJComboBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel3) "Total Angle:")
        (jm_setText_1 (JR.lexicalField this 'f_writeOverOriginalJCheckBox) "Write Over Original")
        (setf l_jPanel2Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel2)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel2) l_jPanel2Layout)
        (jm_setHorizontalGroup_1 l_jPanel2Layout (jm_add_1 (jm_createParallelGroup_1 l_jPanel2Layout (GroupLayout.jstatic_LEADING)) (jm_addContainerGap_2 (jm_add_1 (jm_addPreferredGap_1 (jm_add_1 (jm_addPreferredGap_1 (jm_add_4 (jm_addPreferredGap_1 (jm_add_1 (jm_addPreferredGap_1 (jm_add_4 (jm_addPreferredGap_1 (jm_add_1 (jm_add_3 (jm_createSequentialGroup_0 l_jPanel2Layout) 8 8 8) (JR.lexicalField this 'f_jLabel1)) (LayoutStyle.jstatic_RELATED)) (JR.lexicalField this 'f_totalFramesJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (LayoutStyle.jstatic_RELATED)) (JR.lexicalField this 'f_jLabel3)) (LayoutStyle.jstatic_RELATED)) (JR.lexicalField this 'f_totalAngleJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (LayoutStyle.jstatic_RELATED)) (JR.lexicalField this 'f_writeOverOriginalJCheckBox)) (LayoutStyle.jstatic_RELATED)) (JR.lexicalField this 'f_generateJButton)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_jPanel2Layout (jm_add_1 (jm_createParallelGroup_1 l_jPanel2Layout (GroupLayout.jstatic_LEADING)) (jm_add_1 (jm_add_1 (jm_add_4 (jm_add_1 (jm_add_4 (jm_add_1 (jm_createParallelGroup_1 l_jPanel2Layout (GroupLayout.jstatic_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_totalFramesJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_generateJButton)) (JR.lexicalField this 'f_totalAngleJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel3)) (JR.lexicalField this 'f_writeOverOriginalJCheckBox))))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Results:")
        (setf l_jPanel3Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel3)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel3) l_jPanel3Layout)
        (jm_setHorizontalGroup_1 l_jPanel3Layout (jm_add_1 (jm_createParallelGroup_1 l_jPanel3Layout (GroupLayout.jstatic_LEADING)) (jm_addContainerGap_2 (jm_add_1 (jm_createSequentialGroup_0 l_jPanel3Layout) (JR.lexicalField this 'f_jLabel2)) 377 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_jPanel3Layout (jm_add_1 (jm_createParallelGroup_1 l_jPanel3Layout (GroupLayout.jstatic_LEADING)) (JR.lexicalField this 'f_jLabel2)))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_add_4 (jm_add_1 (jm_add_5 (jm_createParallelGroup_1 l_layout (GroupLayout.jstatic_LEADING)) (GroupLayout.jstatic_TRAILING) (JR.lexicalField this 'f_jPanel2) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (jm_addContainerGap_0 (jm_add_4 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (JR.lexicalField this 'f_jPanel3) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_layout (jm_add_1 (jm_createParallelGroup_1 l_layout (GroupLayout.jstatic_LEADING)) (jm_add_4 (jm_addPreferredGap_1 (jm_add_4 (jm_addPreferredGap_1 (jm_add_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jPanel2) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (LayoutStyle.jstatic_UNRELATED)) (JR.lexicalField this 'f_jPanel3) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (LayoutStyle.jstatic_RELATED)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))))))

    
(unless (fboundp 'jm_generateJButtonActionPerformed_1) (cl-defgeneric jm_generateJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_generateJButtonActionPerformed_1 ((this RotationSpriteImageJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_process_0 this))))

    
(unless (fboundp 'jm_totalAngleJComboBoxActionPerformed_1) (cl-defgeneric jm_totalAngleJComboBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_totalAngleJComboBoxActionPerformed_1 ((this RotationSpriteImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getImageProcessorInput_0) (cl-defgeneric jm_getImageProcessorInput_0 (this)))
(cl-defmethod jm_getImageProcessorInput_0 ((this RotationSpriteImageJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageProcessorInput)))))

    
(unless (fboundp 'jm_setImageProcessorInput_1) (cl-defgeneric jm_setImageProcessorInput_1 (this p1)))
(cl-defmethod jm_setImageProcessorInput_1 ((this RotationSpriteImageJPanel) l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput))))
(JR.inheritStatics "RotationSpriteImageJPanel" "JPanel")
(JR.inheritStatics "RotationSpriteImageJPanel" "ImageProcessorInputCompositeInterface")


(JR.classPackage "RotationSpriteImageJPanel" "org.allbinary.image.gui")

(defclass JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_1 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_2 (JPanel) ((jcallbacks :initform [])))
(JR.defmethod jm_paint_1 ((this JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_2) l_graphics) (funcall (aref (slot-value this 'jcallbacks) 0) this l_graphics))

(defclass JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_RotationSpriteImageJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

