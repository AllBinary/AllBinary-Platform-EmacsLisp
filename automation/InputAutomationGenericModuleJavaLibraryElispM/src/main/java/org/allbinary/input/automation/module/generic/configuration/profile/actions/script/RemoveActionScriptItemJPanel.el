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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

(defclass RemoveActionScriptItemJPanel (Panel)
  ((f_logUtil :initform nil)
   (f_genericProfileActionJPanel :initform nil)
   (f_profileActionScriptConditionInterface :initform nil)
   (f_removeJButton :initform nil)))

    
(defun RemoveActionScriptItemJPanel.jnew_2 (l_genericProfileActionJPanel l_profileActionScriptConditionInterface)
  (let ((this (make-instance 'RemoveActionScriptItemJPanel)))
    (RemoveActionScriptItemJPanel.jinit_2 this l_genericProfileActionJPanel l_profileActionScriptConditionInterface)
    this))

(defun RemoveActionScriptItemJPanel.jinit_2 (this l_genericProfileActionJPanel l_profileActionScriptConditionInterface)
  (JR.superInit "Panel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_genericProfileActionJPanel) l_genericProfileActionJPanel)
        (setf (JR.lexicalField this 'f_profileActionScriptConditionInterface) l_profileActionScriptConditionInterface)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this RemoveActionScriptItemJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_removeJButton) (JButton.jnew_0))
        (jm_setLayout_1 this (GridLayout.jnew_0))
        (jm_setText_1 (JR.lexicalField this 'f_removeJButton) "Remove")
        (jm_addActionListener_1 (JR.lexicalField this 'f_removeJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_RemoveActionScriptItemJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_removeJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 this (JR.lexicalField this 'f_removeJButton)))))

    
(unless (fboundp 'jm_removeJButtonActionPerformed_1) (cl-defgeneric jm_removeJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_removeJButtonActionPerformed_1 ((this RemoveActionScriptItemJPanel) l_evt)
  (let (l_genericProfileAction)
    (cl-block jreturn
        (setf l_genericProfileAction (jm_getGenericProfileAction_0 (JR.lexicalField this 'f_genericProfileActionJPanel)))
        (if (null l_genericProfileAction)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "GenericProfileAction was null" this "removeJButtonActionPerformed")
            (cl-return-from jreturn)))
        (jm_removeCondition_1 (jm_getGenericProfileActionScript_0 l_genericProfileAction) (JR.lexicalField this 'f_profileActionScriptConditionInterface))
        (jm_updateProfileActionUI_0 (JR.lexicalField this 'f_genericProfileActionJPanel)))))
(JR.inheritStatics "RemoveActionScriptItemJPanel" "Panel")


(JR.classPackage "RemoveActionScriptItemJPanel" "org.allbinary.input.automation.module.generic.configuration.profile.actions.script")

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_RemoveActionScriptItemJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_RemoveActionScriptItemJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

