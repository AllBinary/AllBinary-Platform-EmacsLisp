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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass ImageActionScriptOutputJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_capturedImageActionScriptOutputInterface :initform nil)
   (f_capturedImageActionJButton :initform nil)
   (f_capturedImageActionJDialog :initform nil)
   (f_displayJCheckBox :initform nil)
   (f_itemTypesJList :initform nil)
   (f_jLabel1 :initform nil)
   (f_jScrollPane1 :initform nil)
   (f_okJButton :initform nil)
   (f_saveJCheckBox :initform nil)
   (f_titleJLabel :initform nil)))

    
(defun ImageActionScriptOutputJPanel.jnew_1 (l_capturedImageActionScriptOutputInterface)
  (let ((this (make-instance 'ImageActionScriptOutputJPanel)))
    (ImageActionScriptOutputJPanel.jinit_1 this l_capturedImageActionScriptOutputInterface)
    this))

(defun ImageActionScriptOutputJPanel.jinit_1 (this l_capturedImageActionScriptOutputInterface)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface) l_capturedImageActionScriptOutputInterface)
        (jm_set_0 this)))
  this)

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this ImageActionScriptOutputJPanel))
  (let (l_imageTypes l_vector l_selectedArray l_size l_imageType l_index)
    (cl-block jreturn
        (jm_setImageTypeJlistModel_0 this)
        (setf l_imageTypes (jm_getImageTypes_0 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface)))
        (setf l_vector (jm_getVector_0 l_imageTypes))
        (setf l_selectedArray (JR.tagArray "I" (JR.newArray 0 (jm_size_0 l_vector))))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_imageType (jm_get_1 l_vector l_index))
            (setf (aref l_selectedArray (prog1 l_index (setf l_index (JR.i32 (+ l_index 1))))) (jm_getIndex_0 l_imageType)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setSelectedIndices_1 (JR.lexicalField this 'f_itemTypesJList) l_selectedArray)
        (if (jm_isSaved_0 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_saveJCheckBox) t)))
        (if (jm_isSaved_0 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_displayJCheckBox) t)))
        (jm_log_0 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this ImageActionScriptOutputJPanel))
  (let (l_anyType l_imageTypes)
    (cl-block jreturn
        (setf l_anyType (jm_getSelectedValues_0 (JR.lexicalField this 'f_itemTypesJList)))
        (setf l_imageTypes (ImageTypes.jm_valueOf_1 l_anyType))
        (jm_setImageTypes_1 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface) l_imageTypes)
        (if (jm_isSelected_0 (JR.lexicalField this 'f_saveJCheckBox))
            (progn
            (jm_setSaved_1 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface) t))
            (progn
            (jm_setSaved_1 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface) nil)))
        (if (jm_isSelected_0 (JR.lexicalField this 'f_displayJCheckBox))
            (progn
            (jm_setDisplay_1 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface) t))
            (progn
            (jm_setDisplay_1 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface) nil)))
        (jm_log_0 (JR.lexicalField this 'f_capturedImageActionScriptOutputInterface)))))

    
(unless (fboundp 'jm_setImageTypeJlistModel_0) (cl-defgeneric jm_setImageTypeJlistModel_0 (this)))
(cl-defmethod jm_setImageTypeJlistModel_0 ((this ImageActionScriptOutputJPanel))
  (let (l_defaultListModel l_vector l_size l_imageType l_index)
    (cl-block jreturn
        (setf l_defaultListModel (DefaultListModel.jnew_0))
        (setf l_vector (InputImageType.jm_getAllAsVector_0))
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_imageType (jm_get_1 l_vector l_index))
            (jm_addElement_1 l_defaultListModel (jm_getName_0 l_imageType)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_setModel_1 (JR.lexicalField this 'f_itemTypesJList) l_defaultListModel))))

    
(unless (fboundp 'jm_getCapturedImageActionJDialog_0) (cl-defgeneric jm_getCapturedImageActionJDialog_0 (this)))
(cl-defmethod jm_getCapturedImageActionJDialog_0 ((this ImageActionScriptOutputJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_capturedImageActionJDialog)))))

    
(unless (fboundp 'jm_setCapturedImageActionJDialog_1) (cl-defgeneric jm_setCapturedImageActionJDialog_1 (this p1)))
(cl-defmethod jm_setCapturedImageActionJDialog_1 ((this ImageActionScriptOutputJPanel) l_capturedImageActionJDialog)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_capturedImageActionJDialog) l_capturedImageActionJDialog))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ImageActionScriptOutputJPanel))
  (let (l_capturedImageActionJDialogLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_capturedImageActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_titleJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_okJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_saveJCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_displayJCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_jScrollPane1) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_itemTypesJList) (JList.jnew_0))
        (setf (JR.lexicalField this 'f_capturedImageActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_capturedImageActionJDialog) (Dimension.jnew_2 250 250))
        (jm_setText_1 (JR.lexicalField this 'f_titleJLabel) "Image Output Options")
        (jm_setText_1 (JR.lexicalField this 'f_okJButton) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_saveJCheckBox) "Save To File")
        (jm_setBorder_1 (JR.lexicalField this 'f_saveJCheckBox) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_saveJCheckBox) (Insets.jnew_4 0 0 0 0))
        (jm_setText_1 (JR.lexicalField this 'f_displayJCheckBox) "Display")
        (jm_setBorder_1 (JR.lexicalField this 'f_displayJCheckBox) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_displayJCheckBox) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_displayJCheckBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_displayJCheckBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setModel_1 (JR.lexicalField this 'f_itemTypesJList) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_3))) (setf (slot-value janon 'f_strings) (vector "Item 1" "Item 2" "Item 3" "Item 4" "Item 5")) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (let ((JR.anonymousSelf janonSelf)) 
  (let ()
    (cl-block jreturn
                (cl-return-from jreturn (length l_strings)))))) (lambda (janonSelf l_i) (let ((JR.anonymousSelf janonSelf)) 
  (let ()
    (cl-block jreturn
                (cl-return-from jreturn (aref l_strings l_i)))))))) (JR.superInit "AbstractListModel" 0 janon ) janon))
        (jm_setViewportView_1 (JR.lexicalField this 'f_jScrollPane1) (JR.lexicalField this 'f_itemTypesJList))
        (setf l_capturedImageActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_capturedImageActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_capturedImageActionJDialog)) l_capturedImageActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_capturedImageActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_capturedImageActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_createSequentialGroup_0 l_capturedImageActionJDialogLayout) (jm_addGroup_1 (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_capturedImageActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_capturedImageActionJDialogLayout) 61 61 61) (JR.lexicalField this 'f_titleJLabel))) (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_capturedImageActionJDialogLayout)) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_capturedImageActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_2 (jm_addComponent_1 (jm_createParallelGroup_1 l_capturedImageActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_displayJCheckBox)) (JR.lexicalField this 'f_saveJCheckBox) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING))) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_capturedImageActionJDialogLayout) 84 84 84) (JR.lexicalField this 'f_okJButton))))) (jm_addComponent_4 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_capturedImageActionJDialogLayout)) (JR.lexicalField this 'f_jScrollPane1) (GroupLayout.jstatic_DEFAULT_SIZE) 216 (Short.jstatic_MAX_VALUE)))))))
        (jm_setVerticalGroup_1 l_capturedImageActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_capturedImageActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addComponent_1 (jm_addGap_3 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_capturedImageActionJDialogLayout) (JR.lexicalField this 'f_titleJLabel)) 5 5 5) (JR.lexicalField this 'f_jScrollPane1) (GroupLayout.jstatic_DEFAULT_SIZE) 105 (Short.jstatic_MAX_VALUE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_saveJCheckBox)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_displayJCheckBox)) 9 9 9) (JR.lexicalField this 'f_okJButton)))))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 100 0))
        (jm_setText_1 (JR.lexicalField this 'f_capturedImageActionJButton) "Edit")
        (jm_addActionListener_1 (JR.lexicalField this 'f_capturedImageActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_capturedImageActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Capture Image:")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_capturedImageActionJButton))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_capturedImageActionJButton)))))))

    
(unless (fboundp 'jm_displayJCheckBoxActionPerformed_1) (cl-defgeneric jm_displayJCheckBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_displayJCheckBoxActionPerformed_1 ((this ImageActionScriptOutputJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_okJButtonActionPerformed_1) (cl-defgeneric jm_okJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okJButtonActionPerformed_1 ((this ImageActionScriptOutputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_update_0 this)
        (jm_setVisible_1 (jm_getCapturedImageActionJDialog_0 this) nil))))

    
(unless (fboundp 'jm_capturedImageActionJButtonActionPerformed_1) (cl-defgeneric jm_capturedImageActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_capturedImageActionJButtonActionPerformed_1 ((this ImageActionScriptOutputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getCapturedImageActionJDialog_0 this) t))))
(JR.inheritStatics "ImageActionScriptOutputJPanel" "JPanel")


(JR.classPackage "ImageActionScriptOutputJPanel" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

(defclass JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_3 (AbstractListModel) ((jcallbacks :initform []) (f_strings :initform nil)))
(JR.defmethod jm_getSize_0 ((this JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(JR.defmethod jm_getElementAt_1 ((this JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_3) l_i) (funcall (aref (slot-value this 'jcallbacks) 1) this l_i))

(defclass JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_actions_script_condition_processors_output_ImageActionScriptOutputJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

