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

(defclass SpriteSplitterImageJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_imageStrings :initform nil)
   (f_imageProcessorInput :initform nil)
   (f_result :initform nil)
   (f_generateJButton :initform nil)
   (f_heightReductionTextField :initform nil)
   (f_increaseHeightTextField :initform nil)
   (f_increaseWidthTextField :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jLabel3 :initform nil)
   (f_jLabel4 :initform nil)
   (f_jLabel5 :initform nil)
   (f_jLabel6 :initform nil)
   (f_jLabel7 :initform nil)
   (f_jLabel8 :initform nil)
   (f_jPanel1 :initform nil)
   (f_jPanel2 :initform nil)
   (f_spriteTypeJComboBox :initform nil)
   (f_totalAnimationsJComboBox :initform nil)
   (f_totalFramesJComboBox :initform nil)
   (f_widthReductionTextField :initform nil)
   (f_writeOverOriginalJCheckBox :initform nil)))

(JR.registerInterfaces (quote SpriteSplitterImageJPanel) (quote (ImageProcessedVisitor )))

    
(defun SpriteSplitterImageJPanel.jnew_1 (l_imageProcessorInput)
  (let ((this (make-instance 'SpriteSplitterImageJPanel)))
    (SpriteSplitterImageJPanel.jinit_1 this l_imageProcessorInput)
    this))

(defun SpriteSplitterImageJPanel.jinit_1 (this l_imageProcessorInput)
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
(cl-defmethod jm_process_0 ((this SpriteSplitterImageJPanel))
  (let (l_logUtil l_spriteSplitterUtil l_spriteType l_totalFrames l_totalAnimations l_widthReduction l_heightReduction l_increaseWidth l_increaseHeight)
    (cl-block jreturn
        (jm_start_0 (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_spriteSplitterUtil l_spriteType l_totalFrames l_totalAnimations l_widthReduction l_heightReduction l_increaseWidth l_increaseHeight)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (setf l_spriteSplitterUtil (SpriteSplitterUtil.jm_getInstance_0))
                    (setf l_spriteType (jm_getSelectedItem_0 (JR.lexicalField this 'f_spriteTypeJComboBox)))
                    (setf l_totalFrames (JR.str (jm_getSelectedItem_0 (JR.lexicalField this 'f_totalFramesJComboBox))))
                    (setf l_totalAnimations (JR.str (jm_getSelectedItem_0 (JR.lexicalField this 'f_totalAnimationsJComboBox))))
                    (setf l_widthReduction (JR.str (jm_getText_0 (JR.lexicalField this 'f_widthReductionTextField))))
                    (setf l_heightReduction (JR.str (jm_getText_0 (JR.lexicalField this 'f_heightReductionTextField))))
                    (setf l_increaseWidth (JR.str (jm_getText_0 (JR.lexicalField this 'f_increaseWidthTextField))))
                    (setf l_increaseHeight (JR.str (jm_getText_0 (JR.lexicalField this 'f_increaseHeightTextField))))
                    (jm_process_9 l_spriteSplitterUtil (jm_getImageProcessorInput_0 (JR.enclosing this 'SpriteSplitterImageJPanel)) l_totalFrames l_totalAnimations l_widthReduction l_heightReduction l_increaseWidth l_increaseHeight l_spriteType (JR.enclosing this (quote SpriteSplitterImageJPanel)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "Thread" 0 janon ) janon)))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this SpriteSplitterImageJPanel))
  (let (l_size l_animationStringArray2 l_index l_animationStringArray l_jPanel1Layout l_jPanel2Layout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_writeOverOriginalJCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_widthReductionTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel5) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_graphics) 
  (let ()
    (cl-block jreturn
                (if (not (null (slot-value (JR.enclosing this 'SpriteSplitterImageJPanel) 'f_result)))
                    (progn
                    (jm_drawImage_6 l_graphics (slot-value (JR.enclosing this 'SpriteSplitterImageJPanel) 'f_result) 0 0 (jm_getWidth_1 (slot-value (JR.enclosing this 'SpriteSplitterImageJPanel) 'f_result) nil) (jm_getHeight_1 (slot-value (JR.enclosing this 'SpriteSplitterImageJPanel) 'f_result) nil) nil)))))))) (JR.superInit "JPanel" 0 janon ) janon))
        (setf (JR.lexicalField this 'f_jLabel4) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel6) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_heightReductionTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_generateJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel2) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_totalFramesJComboBox) (JComboBox.jnew_0))
        (setf l_size 70)
        (setf l_animationStringArray2 (JR.newArray nil (JR.i32 (- l_size 1))))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_animationStringArray2 (JR.i32 (- l_index 1))) (JR.str l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setModel_1 (JR.lexicalField this 'f_totalFramesJComboBox) (DefaultComboBoxModel.jnew_1 l_animationStringArray2))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_totalAnimationsJComboBox) (JComboBox.jnew_0))
        (setf l_animationStringArray (JR.newArray nil (JR.i32 (- l_size 1))))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_animationStringArray (JR.i32 (- l_index 1))) (JR.str l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setModel_1 (JR.lexicalField this 'f_totalAnimationsJComboBox) (DefaultComboBoxModel.jnew_1 l_animationStringArray))
        (setf (JR.lexicalField this 'f_jLabel3) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_spriteTypeJComboBox) (JComboBox.jnew_0))
        (jm_setModel_1 (JR.lexicalField this 'f_spriteTypeJComboBox) (DefaultComboBoxModel.jnew_1 (vector (slot-value (SpriteSplitterUtil.jm_getInstance_0) 'f_DIRECTIONAL_ANIMATIONS) (slot-value (SpriteSplitterUtil.jm_getInstance_0) 'f_HORIZONTAL_ANIMATIONS) (slot-value (SpriteSplitterUtil.jm_getInstance_0) 'f_HORIZONTAL_SPRITE))))
        (setf (JR.lexicalField this 'f_jLabel7) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_increaseWidthTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel8) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_increaseHeightTextField) (JTextField.jnew_0))
        (jm_setText_1 (JR.lexicalField this 'f_writeOverOriginalJCheckBox) "Write Over Original")
        (jm_addActionListener_1 (JR.lexicalField this 'f_writeOverOriginalJCheckBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_writeOverOriginalJCheckBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_widthReductionTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_addActionListener_1 (JR.lexicalField this 'f_widthReductionTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_widthReductionTextFieldActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel5) "Less Width:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel4) "Results:")
        (setf l_jPanel1Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel1)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) l_jPanel1Layout)
        (jm_setHorizontalGroup_1 l_jPanel1Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_jPanel1Layout) (JR.lexicalField this 'f_jLabel4)) 0 0 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_jPanel1Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_jPanel1Layout) (JR.lexicalField this 'f_jLabel4)) 0 184 (Short.jstatic_MAX_VALUE))))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel6) "Less Height:")
        (jm_setText_1 (JR.lexicalField this 'f_heightReductionTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setText_1 (JR.lexicalField this 'f_generateJButton) "Generate")
        (jm_addActionListener_1 (JR.lexicalField this 'f_generateJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_generateJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Row Total:")
        (jm_setSelectedIndex_1 (JR.lexicalField this 'f_totalFramesJComboBox) 1)
        (jm_addActionListener_1 (JR.lexicalField this 'f_totalFramesJComboBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_totalFramesJComboBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Column Total :")
        (jm_setSelectedIndex_1 (JR.lexicalField this 'f_totalAnimationsJComboBox) 3)
        (jm_addActionListener_1 (JR.lexicalField this 'f_totalAnimationsJComboBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_totalAnimationsJComboBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel3) "Type:")
        (jm_addActionListener_1 (JR.lexicalField this 'f_spriteTypeJComboBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_spriteTypeJComboBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_jPanel2Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel2)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel2) l_jPanel2Layout)
        (jm_setHorizontalGroup_1 l_jPanel2Layout (jm_addGroup_2 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addContainerGap_2 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_jPanel2Layout)) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_totalFramesJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) 48 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel2)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_totalAnimationsJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) 39 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel3)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_spriteTypeJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) 172 (GroupLayout.jstatic_PREFERRED_SIZE)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_jPanel2Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGroup_1 (jm_addContainerGap_2 (jm_createSequentialGroup_0 l_jPanel2Layout) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel2Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_totalFramesJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_totalAnimationsJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel3)) (JR.lexicalField this 'f_spriteTypeJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel7) "More Width:")
        (jm_setText_1 (JR.lexicalField this 'f_increaseWidthTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_addActionListener_1 (JR.lexicalField this 'f_increaseWidthTextField) (let ((janon (make-instance 'JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_9))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_increaseWidthTextFieldActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel8) "More Height:")
        (jm_setText_1 (JR.lexicalField this 'f_increaseHeightTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGap_3 (jm_addComponent_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jPanel2) (GroupLayout.jstatic_PREFERRED_SIZE) 415 (Short.jstatic_MAX_VALUE)) 78 78 78)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (jm_addGroup_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (jm_addGap_3 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_writeOverOriginalJCheckBox)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_generateJButton))) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel5)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_widthReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel6)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_heightReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 46 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel7)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_increaseWidthTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel8)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_increaseHeightTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 46 (GroupLayout.jstatic_PREFERRED_SIZE)))) 0 0 (Short.jstatic_MAX_VALUE)))))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jPanel2) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel7)) (JR.lexicalField this 'f_increaseWidthTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 22 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel8)) (JR.lexicalField this 'f_increaseHeightTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel5)) (JR.lexicalField this 'f_widthReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 22 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel6)) (JR.lexicalField this 'f_heightReductionTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_writeOverOriginalJCheckBox)) (JR.lexicalField this 'f_generateJButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))))))

    
(unless (fboundp 'jm_writeOverOriginalJCheckBoxActionPerformed_1) (cl-defgeneric jm_writeOverOriginalJCheckBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_writeOverOriginalJCheckBoxActionPerformed_1 ((this SpriteSplitterImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_generateJButtonActionPerformed_1) (cl-defgeneric jm_generateJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_generateJButtonActionPerformed_1 ((this SpriteSplitterImageJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_process_0 this))))

    
(unless (fboundp 'jm_spriteTypeJComboBoxActionPerformed_1) (cl-defgeneric jm_spriteTypeJComboBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_spriteTypeJComboBoxActionPerformed_1 ((this SpriteSplitterImageJPanel) l_evt)
  (let (l_spriteSplitterUtil)
    (cl-block jreturn
        (setf l_spriteSplitterUtil (SpriteSplitterUtil.jm_getInstance_0))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) (aref (slot-value l_spriteSplitterUtil 'f_ANIMATIONS_LABELS) (jm_getSelectedIndex_0 (JR.lexicalField this 'f_spriteTypeJComboBox))))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) (aref (slot-value l_spriteSplitterUtil 'f_ANIMATIONS_LABELS) (JR.i32 (+ (jm_getSelectedIndex_0 (JR.lexicalField this 'f_spriteTypeJComboBox)) 1)))))))

    
(unless (fboundp 'jm_totalAnimationsJComboBoxActionPerformed_1) (cl-defgeneric jm_totalAnimationsJComboBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_totalAnimationsJComboBoxActionPerformed_1 ((this SpriteSplitterImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_totalFramesJComboBoxActionPerformed_1) (cl-defgeneric jm_totalFramesJComboBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_totalFramesJComboBoxActionPerformed_1 ((this SpriteSplitterImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_widthReductionTextFieldActionPerformed_1) (cl-defgeneric jm_widthReductionTextFieldActionPerformed_1 (this p1)))
(cl-defmethod jm_widthReductionTextFieldActionPerformed_1 ((this SpriteSplitterImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_increaseWidthTextFieldActionPerformed_1) (cl-defgeneric jm_increaseWidthTextFieldActionPerformed_1 (this p1)))
(cl-defmethod jm_increaseWidthTextFieldActionPerformed_1 ((this SpriteSplitterImageJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getImageProcessorInput_0) (cl-defgeneric jm_getImageProcessorInput_0 (this)))
(cl-defmethod jm_getImageProcessorInput_0 ((this SpriteSplitterImageJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageProcessorInput)))))

    
(unless (fboundp 'jm_setImageProcessorInput_1) (cl-defgeneric jm_setImageProcessorInput_1 (this p1)))
(cl-defmethod jm_setImageProcessorInput_1 ((this SpriteSplitterImageJPanel) l_imageProcessorInput)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageProcessorInput) l_imageProcessorInput))))

    
(unless (fboundp 'jm_visit_3) (cl-defgeneric jm_visit_3 (this p1 p2 p3)))
(cl-defmethod jm_visit_3 ((this SpriteSplitterImageJPanel) l_generatedBufferedImage l_name l_index)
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
        (setf l_isWritten (ImageIO.jm_write_3 (slot-value (JR.enclosing this 'SpriteSplitterImageJPanel) 'f_result) (slot-value (JR.lexicalField this 'f_imageStrings) 'f_PNG) l_file))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "File: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_file)) " Wrote: ") l_isWritten)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))
(JR.inheritStatics "SpriteSplitterImageJPanel" "JPanel")
(JR.inheritStatics "SpriteSplitterImageJPanel" "ImageProcessedVisitor")


(JR.classPackage "SpriteSplitterImageJPanel" "org.allbinary.image.gui")

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_1 (Thread) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_2 (JPanel) ((jcallbacks :initform [])))
(JR.defmethod jm_paint_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_2) l_graphics) (funcall (aref (slot-value this 'jcallbacks) 0) this l_graphics))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_6 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_7 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_8 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_9 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_image_gui_SpriteSplitterImageJPanel_9) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

