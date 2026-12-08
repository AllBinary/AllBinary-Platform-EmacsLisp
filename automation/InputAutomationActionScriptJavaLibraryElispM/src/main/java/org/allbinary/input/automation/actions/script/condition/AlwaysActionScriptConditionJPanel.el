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
;;;; package org.allbinary.input.automation.actions.script.condition

(defclass AlwaysActionScriptConditionJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_alwaysActionScriptConditionInterface :initform nil)
   (f_alwaysActionJButton :initform nil)
   (f_alwaysActionJDialog :initform nil)
   (f_alwaysJComboBox :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_okJButton :initform nil)
   (f_titleJLabel :initform nil)))

    
(defun AlwaysActionScriptConditionJPanel.jnew_1 (l_alwaysActionScriptConditionInterface)
  (let ((this (make-instance 'AlwaysActionScriptConditionJPanel)))
    (AlwaysActionScriptConditionJPanel.jinit_1 this l_alwaysActionScriptConditionInterface)
    this))

(defun AlwaysActionScriptConditionJPanel.jinit_1 (this l_alwaysActionScriptConditionInterface)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_alwaysActionScriptConditionInterface) l_alwaysActionScriptConditionInterface)
        (jm_set_0 this)))
  this)

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this AlwaysActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (if (jm_isIsOn_0 (JR.lexicalField this 'f_alwaysActionScriptConditionInterface))
            (progn
            (jm_setSelectedIndex_1 (JR.lexicalField this 'f_alwaysJComboBox) 0))
            (progn
            (jm_setSelectedIndex_1 (JR.lexicalField this 'f_alwaysJComboBox) 1)))
        (jm_log_0 (JR.lexicalField this 'f_alwaysActionScriptConditionInterface)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this AlwaysActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (if (eq (jm_getSelectedIndex_0 (JR.lexicalField this 'f_alwaysJComboBox)) 0)
            (progn
            (jm_setIsOn_1 (JR.lexicalField this 'f_alwaysActionScriptConditionInterface) t))
            (progn
            (jm_setIsOn_1 (JR.lexicalField this 'f_alwaysActionScriptConditionInterface) nil)))
        (jm_log_0 (JR.lexicalField this 'f_alwaysActionScriptConditionInterface)))))

    
(unless (fboundp 'jm_getAlwaysActionJDialog_0) (cl-defgeneric jm_getAlwaysActionJDialog_0 (this)))
(cl-defmethod jm_getAlwaysActionJDialog_0 ((this AlwaysActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_alwaysActionJDialog)))))

    
(unless (fboundp 'jm_setAlwaysActionJDialog_1) (cl-defgeneric jm_setAlwaysActionJDialog_1 (this p1)))
(cl-defmethod jm_setAlwaysActionJDialog_1 ((this AlwaysActionScriptConditionJPanel) l_alwaysActionJDialog)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_alwaysActionJDialog) l_alwaysActionJDialog))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this AlwaysActionScriptConditionJPanel))
  (let (l_alwaysActionJDialogLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_alwaysActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_titleJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_okJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_alwaysJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_alwaysActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_alwaysActionJDialog) (Dimension.jnew_2 250 150))
        (jm_setText_1 (JR.lexicalField this 'f_titleJLabel) "Always Condition Options")
        (jm_setText_1 (JR.lexicalField this 'f_okJButton) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "On:")
        (jm_setModel_1 (JR.lexicalField this 'f_alwaysJComboBox) (DefaultComboBoxModel.jnew_1 (vector "true" "false")))
        (setf l_alwaysActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_alwaysActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_alwaysActionJDialog)) l_alwaysActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_alwaysActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_alwaysActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_createSequentialGroup_0 l_alwaysActionJDialogLayout) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_alwaysActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGroup_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_alwaysActionJDialogLayout) 47 47 47) (jm_addComponent_1 (jm_addGroup_2 (jm_createParallelGroup_2 l_alwaysActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) nil) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addComponent_4 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_alwaysActionJDialogLayout) (JR.lexicalField this 'f_jLabel2)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_alwaysJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (JR.lexicalField this 'f_titleJLabel)))) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_alwaysActionJDialogLayout) 79 79 79) (JR.lexicalField this 'f_okJButton)))) 45 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_alwaysActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_alwaysActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addComponent_1 (jm_addGap_3 (jm_addGroup_1 (jm_addGap_3 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_alwaysActionJDialogLayout)) (JR.lexicalField this 'f_titleJLabel)) 20 20 20) (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_alwaysActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_alwaysJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel2))) 15 15 15) (JR.lexicalField this 'f_okJButton)))))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 100 0))
        (jm_setText_1 (JR.lexicalField this 'f_alwaysActionJButton) "Edit")
        (jm_addActionListener_1 (JR.lexicalField this 'f_alwaysActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_alwaysActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Always:")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 33 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_alwaysActionJButton))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_alwaysActionJButton)))))))

    
(unless (fboundp 'jm_okJButtonActionPerformed_1) (cl-defgeneric jm_okJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okJButtonActionPerformed_1 ((this AlwaysActionScriptConditionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_update_0 this)
        (jm_setVisible_1 (jm_getAlwaysActionJDialog_0 this) nil))))

    
(unless (fboundp 'jm_alwaysActionJButtonActionPerformed_1) (cl-defgeneric jm_alwaysActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_alwaysActionJButtonActionPerformed_1 ((this AlwaysActionScriptConditionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getAlwaysActionJDialog_0 this) t))))
(JR.inheritStatics "AlwaysActionScriptConditionJPanel" "JPanel")


(JR.classPackage "AlwaysActionScriptConditionJPanel" "org.allbinary.input.automation.actions.script.condition")

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_AlwaysActionScriptConditionJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

