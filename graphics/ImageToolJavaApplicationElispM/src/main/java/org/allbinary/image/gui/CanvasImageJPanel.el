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

(defclass CanvasImageJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_imageStrings :initform nil)
   (f_imageProcessorInput :initform nil)
   (f_result :initform nil)
   (f_generateJButton :initform nil)
   (f_heightReductionTextField :initform nil)
   (f_heightReductionTextField1 :initform nil)
   (f_jLabel4 :initform nil)
   (f_jLabel5 :initform nil)
   (f_jLabel6 :initform nil)
   (f_jLabel7 :initform nil)
   (f_jLabel8 :initform nil)
   (f_jPanel1 :initform nil)
   (f_jPanel2 :initform nil)
   (f_widthReductionTextField :initform nil)
   (f_widthReductionTextField1 :initform nil)
   (f_writeOverOriginalJCheckBox :initform nil)))

(JR.registerInterfaces (quote CanvasImageJPanel) (quote (ImageProcessedVisitor )))

    
(defun CanvasImageJPanel.jnew_1 (l_imageProcessorInput)
  (let ((this (make-instance 'CanvasImageJPanel)))
    (CanvasImageJPanel.jinit_1 this l_imageProcessorInput)
    this))

(defun CanvasImageJPanel.jinit_1 (this l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_imageStrings) (ImageStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
     nil)
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this CanvasImageJPanel))
  (let (l_logUtil l_canvasTrimUtil l_canvasExpandUtil l_leftReduction l_topReduction l_widthReduction l_heightReduction)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_canvasTrimUtil l_canvasExpandUtil l_leftReduction l_topReduction l_widthReduction l_heightReduction)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_canvasTrimUtil (CanvasTrimUtil.jm_getInstance_0))
                    (setf l_canvasExpandUtil (CanvasExpandUtil.jm_getInstance_0))
                    (setf l_leftReduction (JR.str (jm_getText_0 (JR.lexicalField this 'f_widthReductionTextField1))))
                    (setf l_topReduction (JR.str (jm_getText_0 (JR.lexicalField this 'f_heightReductionTextField1))))
                    (setf l_widthReduction (JR.str (jm_getText_0 (JR.lexicalField this 'f_widthReductionTextField))))
                    (setf l_heightReduction (JR.str (jm_getText_0 (JR.lexicalField this 'f_heightReductionTextField))))
                    (if (or (or (or (<= l_leftReduction 0) (<= l_topReduction 0)) (<= l_widthReduction 0)) (<= l_heightReduction 0))
                        (progn
                        (jm_process_6 l_canvasTrimUtil (jm_getImageProcessorInput_0 (JR.enclosing this 'CanvasImageJPanel)) (JR.i32 (- l_leftReduction)) (JR.i32 (- l_topReduction)) (JR.i32 (- l_widthReduction)) (JR.i32 (- l_heightReduction)) (JR.enclosing this (quote CanvasImageJPanel))))
                        (progn
                        (jm_process_4 l_canvasExpandUtil (jm_getImageProcessorInput_0 (JR.enclosing this 'CanvasImageJPanel)) l_leftReduction l_topReduction (JR.enclosing this (quote CanvasImageJPanel)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this CanvasImageJPanel))
  (let (l_jPanel1Layout l_jPanel2Layout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_writeOverOriginalJCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_graphics) 
  (let ()
    (cl-block jreturn
                (if (not (null (slot-value (JR.enclosing this 'CanvasImageJPanel) 'f_result)))
                    (progn
                    (jm_drawImage_6 l_graphics (slot-value (JR.enclosing this 'CanvasImageJPanel) 'f_result) 0 0 (jm_getWidth_1 (slot-value (JR.enclosing this 'CanvasImageJPanel) 'f_result) nil) (jm_getHeight_1 (slot-value (JR.enclosing this 'CanvasImageJPanel) 'f_result) nil) nil)))))))) (JR.superInit "JPanel" 0 janon ) janon))
        (setf (JR.lexicalField this 'f_generateJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel4) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel2) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel5) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_widthReductionTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel6) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_heightReductionTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_widthReductionTextField1) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel7) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel8) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_heightReductionTextField1) (JTextField.jnew_0))
        (jm_setSelected_1 (JR.lexicalField this 'f_writeOverOriginalJCheckBox) t)
        (jm_setText_1 (JR.lexicalField this 'f_writeOverOriginalJCheckBox) "Write Over Original")
        (jm_addActionListener_1 (JR.lexicalField this 'f_writeOverOriginalJCheckBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_writeOverOriginalJCheckBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_jPanel1Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel1)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) l_jPanel1Layout)
        (jm_setHorizontalGroup_1 l_jPanel1Layout (jm_addGap_3 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 0 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_jPanel1Layout (jm_addGap_3 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 196 (Short.jstatic_MAX_VALUE)))
        (jm_setText_1 (JR.lexicalField this 'f_generateJButton) "Generate")
        (jm_addActionListener_1 (JR.lexicalField this 'f_generateJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_generateJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel4) "Results:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel5) "Right:")
        (jm_setText_1 (JR.lexicalField this 'f_widthReductionTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_addActionListener_1 (JR.lexicalField this 'f_widthReductionTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_widthReductionTextFieldActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel6) "Bottom")
        (jm_setText_1 (JR.lexicalField this 'f_heightReductionTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setText_1 (JR.lexicalField this 'f_widthReductionTextField1) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_addActionListener_1 (JR.lexicalField this 'f_widthReductionTextField1) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_widthReductionTextField1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel7) "Top")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel8) "Left:")
        (jm_setText_1 (JR.lexicalField this 'f_heightReductionTextField1) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (setf l_jPanel2Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel2)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel2) l_jPanel2Layout)
        (jm_setHorizontalGroup_1 l_jPanel2Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_jPanel2Layout)) (JR.lexicalField this 'f_jLabel8)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_widthReductionTextField1) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel5)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_widthReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel7)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_heightReductionTextField1) (GroupLayout.jstatic_PREFERRED_SIZE) 46 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel6)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_heightReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 46 (GroupLayout.jstatic_PREFERRED_SIZE)) 140 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_jPanel2Layout (jm_addGroup_2 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addGroup_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_jPanel2Layout) 0 16 (Short.jstatic_MAX_VALUE)) (jm_addGroup_1 (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel6)) (JR.lexicalField this 'f_heightReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel8)) (JR.lexicalField this 'f_widthReductionTextField1) (GroupLayout.jstatic_PREFERRED_SIZE) 22 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel7)) (JR.lexicalField this 'f_heightReductionTextField1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel5)) (JR.lexicalField this 'f_widthReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 22 (GroupLayout.jstatic_PREFERRED_SIZE))))))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGap_3 (jm_addComponent_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jPanel2) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) 78 78 78)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))) (jm_addGap_3 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addGroup_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jLabel4)) (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_writeOverOriginalJCheckBox)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_generateJButton)))) 0 0 (Short.jstatic_MAX_VALUE)))))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jPanel2) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_generateJButton)) (JR.lexicalField this 'f_writeOverOriginalJCheckBox))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel4)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))))))

    
(unless (fboundp 'jm_writeOverOriginalJCheckBoxActionPerformed_1) (cl-defgeneric jm_writeOverOriginalJCheckBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_writeOverOriginalJCheckBoxActionPerformed_1 ((this CanvasImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_generateJButtonActionPerformed_1) (cl-defgeneric jm_generateJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_generateJButtonActionPerformed_1 ((this CanvasImageJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_process_0 this))))

    
(unless (fboundp 'jm_widthReductionTextFieldActionPerformed_1) (cl-defgeneric jm_widthReductionTextFieldActionPerformed_1 (this p1)))
(cl-defmethod jm_widthReductionTextFieldActionPerformed_1 ((this CanvasImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_widthReductionTextField1ActionPerformed_1) (cl-defgeneric jm_widthReductionTextField1ActionPerformed_1 (this p1)))
(cl-defmethod jm_widthReductionTextField1ActionPerformed_1 ((this CanvasImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getImageProcessorInput_0) (cl-defgeneric jm_getImageProcessorInput_0 (this)))
(cl-defmethod jm_getImageProcessorInput_0 ((this CanvasImageJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageProcessorInput)))))

    
(unless (fboundp 'jm_setImageProcessorInput_1) (cl-defgeneric jm_setImageProcessorInput_1 (this p1)))
(cl-defmethod jm_setImageProcessorInput_1 ((this CanvasImageJPanel) l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput))))

    
(unless (fboundp 'jm_visit_3) (cl-defgeneric jm_visit_3 (this p1 p2 p3)))
(cl-defmethod jm_visit_3 ((this CanvasImageJPanel) l_generatedBufferedImage l_name l_index)
  (let (l_file l_filePath l_extensionIndex l_isWritten)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_VISIT) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_VISIT))
        (setf (JR.lexicalField this 'f_result) l_generatedBufferedImage)
        (jm_repaint_0 (jm_getParent_0 this))
        (setf l_file (aref (jm_getFiles_0 (JR.lexicalField this 'f_imageProcessorInput)) l_index))
        (if (not (jm_isSelected_0 (JR.lexicalField this 'f_writeOverOriginalJCheckBox)))
            (progn
            (setf l_filePath (jm_getAbsolutePath_0 l_file))
            (setf l_extensionIndex (JR.indexOf l_filePath (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG_EXTENSION)))
            (setf l_filePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.substring l_filePath 0 l_extensionIndex)) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_UNDERSCORE)) l_name) (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG_EXTENSION))))
            (setf l_file (File.jnew_1 l_filePath))))
        (setf l_isWritten (ImageIO.jm_write_3 (slot-value (JR.enclosing this 'CanvasImageJPanel) 'f_result) (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG) l_file))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "File: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_file)) " Wrote: ") l_isWritten)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))
(JR.inheritStatics "CanvasImageJPanel" "JPanel")
(JR.inheritStatics "CanvasImageJPanel" "ImageProcessedVisitor")


(JR.classPackage "CanvasImageJPanel" "org.allbinary.image.gui")

(defclass JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_1 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_2 (JPanel) ((jcallbacks :initform [])))
(JR.defmethod jm_paint_1 ((this JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_2) l_graphics) (funcall (aref (slot-value this 'jcallbacks) 0) this l_graphics))

(defclass JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_6 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_CanvasImageJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

