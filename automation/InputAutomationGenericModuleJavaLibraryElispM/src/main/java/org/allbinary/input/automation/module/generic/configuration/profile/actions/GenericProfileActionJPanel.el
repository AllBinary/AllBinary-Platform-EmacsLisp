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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile.actions

(defclass GenericProfileActionJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_genericProfileAction :initform nil)
   (f_genericProfileActionScriptJPanel :initform nil)
   (f_blankProfileActionScriptJPanel :initform nil)
   (f_genericProfileActionScriptJScrollPane :initform nil)
   (f_ifJLabel :initform nil)
   (f_newAlwaysJButton :initform nil)
   (f_newColorAtJButton :initform nil)
   (f_newTimeIntervalJButton :initform nil)))

    
(defun GenericProfileActionJPanel.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionJPanel)))
    (GenericProfileActionJPanel.jinit_0 this)
    this))

(defun GenericProfileActionJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_updateProfileActionUI_0) (cl-defgeneric jm_updateProfileActionUI_0 (this)))
(cl-defmethod jm_updateProfileActionUI_0 ((this GenericProfileActionJPanel))
  (let (l_genericProfileActionScriptJPanel l_layout)
    (cl-block jreturn
        (jm_removeAll_0 (JR.lexicalField this 'f_blankProfileActionScriptJPanel))
        (setf l_genericProfileActionScriptJPanel (GenericProfileActionScriptJPanel.jnew_0))
        (jm_set_1 (JTreeInterfaceFactory.jm_getInstance_0) l_genericProfileActionScriptJPanel)
        (jm_setGenericProfileActionScriptJPanel_1 this l_genericProfileActionScriptJPanel)
        (jm_setGenericProfileActionScript_1 (jm_getGenericProfileActionScriptJPanel_0 this) (jm_getGenericProfileActionScript_0 (jm_getGenericProfileAction_0 this)))
        (jm_updateJTree_0 (jm_getGenericProfileActionScriptJPanel_0 this))
        (setf l_layout (jm_getLayout_0 (JR.lexicalField this 'f_blankProfileActionScriptJPanel)))
        (jm_setHorizontalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 395 (Short.jstatic_MAX_VALUE)) (jm_getGenericProfileActionScriptJPanel_0 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
        (jm_setVerticalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 256 (Short.jstatic_MAX_VALUE)) (jm_getGenericProfileActionScriptJPanel_0 this) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Updated UI" this "updateUI"))))

    
(unless (fboundp 'jm_getGenericProfileAction_0) (cl-defgeneric jm_getGenericProfileAction_0 (this)))
(cl-defmethod jm_getGenericProfileAction_0 ((this GenericProfileActionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileAction)))))

    
(unless (fboundp 'jm_setGenericProfileAction_1) (cl-defgeneric jm_setGenericProfileAction_1 (this p1)))
(cl-defmethod jm_setGenericProfileAction_1 ((this GenericProfileActionJPanel) l_genericProfileAction)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileAction) l_genericProfileAction))))

    
(unless (fboundp 'jm_getGenericProfileActionScriptJPanel_0) (cl-defgeneric jm_getGenericProfileActionScriptJPanel_0 (this)))
(cl-defmethod jm_getGenericProfileActionScriptJPanel_0 ((this GenericProfileActionJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActionScriptJPanel)))))

    
(unless (fboundp 'jm_setGenericProfileActionScriptJPanel_1) (cl-defgeneric jm_setGenericProfileActionScriptJPanel_1 (this p1)))
(cl-defmethod jm_setGenericProfileActionScriptJPanel_1 ((this GenericProfileActionJPanel) l_genericProfileActionScriptJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActionScriptJPanel) l_genericProfileActionScriptJPanel))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this GenericProfileActionJPanel))
  (let (l_blankProfileActionScriptJPanelLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActionScriptJScrollPane) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_blankProfileActionScriptJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_ifJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_newColorAtJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_newTimeIntervalJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_newAlwaysJButton) (JButton.jnew_0))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 440 275))
        (jm_setPreferredSize_1 this (Dimension.jnew_2 440 275))
        (jm_setPreferredSize_1 (JR.lexicalField this 'f_genericProfileActionScriptJScrollPane) (Dimension.jnew_2 474 270))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_blankProfileActionScriptJPanel) (Dimension.jnew_2 400 200))
        (setf l_blankProfileActionScriptJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_blankProfileActionScriptJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_blankProfileActionScriptJPanel) l_blankProfileActionScriptJPanelLayout)
        (jm_setHorizontalGroup_1 l_blankProfileActionScriptJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_blankProfileActionScriptJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 9996 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_blankProfileActionScriptJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_blankProfileActionScriptJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 9967 (Short.jstatic_MAX_VALUE)))
        (jm_setViewportView_1 (JR.lexicalField this 'f_genericProfileActionScriptJScrollPane) (JR.lexicalField this 'f_blankProfileActionScriptJPanel))
        (jm_setText_1 (JR.lexicalField this 'f_ifJLabel) "Conditions:")
        (jm_setText_1 (JR.lexicalField this 'f_newColorAtJButton) "Color Range At")
        (jm_addActionListener_1 (JR.lexicalField this 'f_newColorAtJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_newColorAtJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_newTimeIntervalJButton) "Time Interval")
        (jm_addActionListener_1 (JR.lexicalField this 'f_newTimeIntervalJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_newTimeIntervalJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_newAlwaysJButton) "Always On/Off")
        (jm_addActionListener_1 (JR.lexicalField this 'f_newAlwaysJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_newAlwaysJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addComponent_4 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_ifJLabel)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_newColorAtJButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_newTimeIntervalJButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_newAlwaysJButton)) 61 (Short.jstatic_MAX_VALUE))) (JR.lexicalField this 'f_genericProfileActionScriptJScrollPane) (GroupLayout.jstatic_DEFAULT_SIZE) 440 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_ifJLabel) (GroupLayout.jstatic_PREFERRED_SIZE) 14 (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_newColorAtJButton)) (JR.lexicalField this 'f_newTimeIntervalJButton)) (JR.lexicalField this 'f_newAlwaysJButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_genericProfileActionScriptJScrollPane) (GroupLayout.jstatic_DEFAULT_SIZE) 246 (Short.jstatic_MAX_VALUE)))))))

    
(unless (fboundp 'jm_newTimeIntervalJButtonActionPerformed_1) (cl-defgeneric jm_newTimeIntervalJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_newTimeIntervalJButtonActionPerformed_1 ((this GenericProfileActionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New Time Interval Action Condition" this "newTimeIntervalJButtonActionPerformed")
        (jm_addCondition_1 (jm_getGenericProfileActionScript_0 (jm_getGenericProfileAction_0 this)) (TimeIntervalActionScriptCondition.jnew_0))
        (jm_updateProfileActionUI_0 this))))

    
(unless (fboundp 'jm_newAlwaysJButtonActionPerformed_1) (cl-defgeneric jm_newAlwaysJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_newAlwaysJButtonActionPerformed_1 ((this GenericProfileActionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New EveryTime Action Condition" this "newEveryTimeJButtonActionPerformed")
        (jm_addCondition_1 (jm_getGenericProfileActionScript_0 (jm_getGenericProfileAction_0 this)) (AlwaysActionScriptCondition.jnew_0))
        (jm_updateProfileActionUI_0 this))))

    
(unless (fboundp 'jm_newColorAtJButtonActionPerformed_1) (cl-defgeneric jm_newColorAtJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_newColorAtJButtonActionPerformed_1 ((this GenericProfileActionJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New Color At Action Condition" this "newColorAtJButtonActionPerformed")
        (jm_addCondition_1 (jm_getGenericProfileActionScript_0 (jm_getGenericProfileAction_0 this)) (ColorAtActionScriptCondition.jnew_0))
        (jm_updateProfileActionUI_0 this))))
(JR.inheritStatics "GenericProfileActionJPanel" "JPanel")


(JR.classPackage "GenericProfileActionJPanel" "org.allbinary.input.automation.module.generic.configuration.profile.actions")

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_GenericProfileActionJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

