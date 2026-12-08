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

(defclass TimeIntervalActionScriptConditionJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_timeIntervalActionScriptConditionInterface :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_okJButton :initform nil)
   (f_timeIntervalActionJButton :initform nil)
   (f_timeIntervalActionJDialog :initform nil)
   (f_timeIntervalJTextField :initform nil)
   (f_titleJLabel :initform nil)))

    
(defun TimeIntervalActionScriptConditionJPanel.jnew_1 (l_timeIntervalActionScriptConditionInterface)
  (let ((this (make-instance 'TimeIntervalActionScriptConditionJPanel)))
    (TimeIntervalActionScriptConditionJPanel.jinit_1 this l_timeIntervalActionScriptConditionInterface)
    this))

(defun TimeIntervalActionScriptConditionJPanel.jinit_1 (this l_timeIntervalActionScriptConditionInterface)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_timeIntervalActionScriptConditionInterface) l_timeIntervalActionScriptConditionInterface)
        (jm_set_0 this)))
  this)

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this TimeIntervalActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (jm_setText_1 (jm_getTimeIntervalJTextField_0 this) (JR.str (slot-value (jm_getTimeDelayHelper_0 (JR.lexicalField this 'f_timeIntervalActionScriptConditionInterface)) 'f_delay)))
        (jm_log_0 (JR.lexicalField this 'f_timeIntervalActionScriptConditionInterface)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this TimeIntervalActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (setf (slot-value (jm_getTimeDelayHelper_0 (JR.lexicalField this 'f_timeIntervalActionScriptConditionInterface)) 'f_delay) (JR.str (jm_getText_0 (jm_getTimeIntervalJTextField_0 this))))
        (jm_log_0 (JR.lexicalField this 'f_timeIntervalActionScriptConditionInterface)))))

    
(unless (fboundp 'jm_getTimeIntervalJTextField_0) (cl-defgeneric jm_getTimeIntervalJTextField_0 (this)))
(cl-defmethod jm_getTimeIntervalJTextField_0 ((this TimeIntervalActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeIntervalJTextField)))))

    
(unless (fboundp 'jm_setTimeIntervalJTextField_1) (cl-defgeneric jm_setTimeIntervalJTextField_1 (this p1)))
(cl-defmethod jm_setTimeIntervalJTextField_1 ((this TimeIntervalActionScriptConditionJPanel) l_timeIntervalJTextField)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeIntervalJTextField) l_timeIntervalJTextField))))

    
(unless (fboundp 'jm_getTimeIntervalActionJDialog_0) (cl-defgeneric jm_getTimeIntervalActionJDialog_0 (this)))
(cl-defmethod jm_getTimeIntervalActionJDialog_0 ((this TimeIntervalActionScriptConditionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeIntervalActionJDialog)))))

    
(unless (fboundp 'jm_setTimeIntervalActionJDialog_1) (cl-defgeneric jm_setTimeIntervalActionJDialog_1 (this p1)))
(cl-defmethod jm_setTimeIntervalActionJDialog_1 ((this TimeIntervalActionScriptConditionJPanel) l_timeIntervalActionJDialog)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeIntervalActionJDialog) l_timeIntervalActionJDialog))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this TimeIntervalActionScriptConditionJPanel))
  (let (l_timeIntervalActionJDialogLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeIntervalActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_titleJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_okJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_timeIntervalJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_timeIntervalActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_timeIntervalActionJDialog) (Dimension.jnew_2 250 150))
        (jm_setText_1 (JR.lexicalField this 'f_titleJLabel) "Time Interval Condition Options")
        (jm_setText_1 (JR.lexicalField this 'f_okJButton) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Time (ms):")
        (setf l_timeIntervalActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_timeIntervalActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_timeIntervalActionJDialog)) l_timeIntervalActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_timeIntervalActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_timeIntervalActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_createSequentialGroup_0 l_timeIntervalActionJDialogLayout) (jm_addGroup_2 (jm_addGroup_2 (jm_createParallelGroup_1 l_timeIntervalActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_timeIntervalActionJDialogLayout) 82 82 82) (JR.lexicalField this 'f_okJButton))) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (jm_addGroup_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_timeIntervalActionJDialogLayout) 32 32 32) (jm_addComponent_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_timeIntervalActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_timeIntervalActionJDialogLayout) (JR.lexicalField this 'f_jLabel2)) 16 16 16) (JR.lexicalField this 'f_timeIntervalJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 85 (Short.jstatic_MAX_VALUE))) (JR.lexicalField this 'f_titleJLabel))))) 36 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_timeIntervalActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_timeIntervalActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addComponent_1 (jm_addGap_3 (jm_addGroup_1 (jm_addGap_3 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_timeIntervalActionJDialogLayout)) (JR.lexicalField this 'f_titleJLabel)) 20 20 20) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_timeIntervalActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_timeIntervalJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) 15 15 15) (JR.lexicalField this 'f_okJButton)))))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 100 0))
        (jm_setText_1 (JR.lexicalField this 'f_timeIntervalActionJButton) "Edit")
        (jm_addActionListener_1 (JR.lexicalField this 'f_timeIntervalActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_timeIntervalActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Time Interval:")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_timeIntervalActionJButton))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_timeIntervalActionJButton)))))))

    
(unless (fboundp 'jm_okJButtonActionPerformed_1) (cl-defgeneric jm_okJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okJButtonActionPerformed_1 ((this TimeIntervalActionScriptConditionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_update_0 this)
        (jm_setVisible_1 (jm_getTimeIntervalActionJDialog_0 this) nil))))

    
(unless (fboundp 'jm_timeIntervalActionJButtonActionPerformed_1) (cl-defgeneric jm_timeIntervalActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_timeIntervalActionJButtonActionPerformed_1 ((this TimeIntervalActionScriptConditionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getTimeIntervalActionJDialog_0 this) t))))
(JR.inheritStatics "TimeIntervalActionScriptConditionJPanel" "JPanel")


(JR.classPackage "TimeIntervalActionScriptConditionJPanel" "org.allbinary.input.automation.actions.script.condition")

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_TimeIntervalActionScriptConditionJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

