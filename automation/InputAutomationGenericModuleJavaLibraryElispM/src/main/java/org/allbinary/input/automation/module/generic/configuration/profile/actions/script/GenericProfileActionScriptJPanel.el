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

(defclass GenericProfileActionScriptJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_defaultMutableTreeNode :initform nil)
   (f_genericProfileActionScript :initform nil)
   (f_actionScriptJTree :initform nil)
   (f_jScrollPane1 :initform nil)))

(JR.registerInterfaces (quote GenericProfileActionScriptJPanel) (quote (JTreeInterface )))

    
(defun GenericProfileActionScriptJPanel.jnew_0 ()
  (let ((this (make-instance 'GenericProfileActionScriptJPanel)))
    (GenericProfileActionScriptJPanel.jinit_0 this)
    this))

(defun GenericProfileActionScriptJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_defaultMutableTreeNode) (DefaultMutableTreeNode.jnew_1 "Root"))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_updateJTree_0) (cl-defgeneric jm_updateJTree_0 (this)))
(cl-defmethod jm_updateJTree_0 ((this GenericProfileActionScriptJPanel))
  (let (l_defaultTreeModel)
    (cl-block jreturn
        (setf l_defaultTreeModel (DefaultTreeModel.jnew_1 (jm_getGenericProfileActionScript_0 this)))
        (jm_setModel_1 (jm_getActionScriptJTree_0 this) l_defaultTreeModel)
        (jm_repaint_0 this)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Updated UI" this "updateJTree"))))

    
(unless (fboundp 'jm_getGenericProfileActionScript_0) (cl-defgeneric jm_getGenericProfileActionScript_0 (this)))
(cl-defmethod jm_getGenericProfileActionScript_0 ((this GenericProfileActionScriptJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfileActionScript)))))

    
(unless (fboundp 'jm_setGenericProfileActionScript_1) (cl-defgeneric jm_setGenericProfileActionScript_1 (this p1)))
(cl-defmethod jm_setGenericProfileActionScript_1 ((this GenericProfileActionScriptJPanel) l_genericProfileActionScript)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfileActionScript) l_genericProfileActionScript))))

    
(unless (fboundp 'jm_getActionScriptJTree_0) (cl-defgeneric jm_getActionScriptJTree_0 (this)))
(cl-defmethod jm_getActionScriptJTree_0 ((this GenericProfileActionScriptJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_actionScriptJTree)))))

    
(unless (fboundp 'jm_setActionScriptJTree_1) (cl-defgeneric jm_setActionScriptJTree_1 (this p1)))
(cl-defmethod jm_setActionScriptJTree_1 ((this GenericProfileActionScriptJPanel) l_actionScriptJTree)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_actionScriptJTree) l_actionScriptJTree))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this GenericProfileActionScriptJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jScrollPane1) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_actionScriptJTree) (JTree.jnew_0))
        (jm_setLayout_1 this (GridLayout.jnew_2 1 0))
        (jm_setPreferredSize_1 (JR.lexicalField this 'f_actionScriptJTree) (Dimension.jnew_2 500 500))
        (jm_addMouseListener_1 (JR.lexicalField this 'f_actionScriptJTree) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_GenericProfileActionScriptJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_actionScriptJTreeMouseClicked_1 this l_evt)))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_actionScriptJTreeMouseReleased_1 this l_evt)))))) (JR.superInit "MouseAdapter" 0 janon ) janon))
        (jm_setViewportView_1 (JR.lexicalField this 'f_jScrollPane1) (JR.lexicalField this 'f_actionScriptJTree))
        (jm_add_1 this (JR.lexicalField this 'f_jScrollPane1)))))

    
(unless (fboundp 'jm_actionScriptJTreeMouseReleased_1) (cl-defgeneric jm_actionScriptJTreeMouseReleased_1 (this p1)))
(cl-defmethod jm_actionScriptJTreeMouseReleased_1 ((this GenericProfileActionScriptJPanel) l_evt)
  (let (l_button l_treePath l_anyType l_customTreeNodeInterface l_jPopupMenu)
    (cl-block jreturn
        (setf l_button (jm_getButton_0 l_evt))
        (if (= l_button (MouseEvent.jstatic_BUTTON3))
            (progn
            (setf l_treePath (jm_getSelectionPath_0 (jm_getActionScriptJTree_0 this)))
            (if (not (null l_treePath))
                (progn
                (setf l_anyType (jm_getLastPathComponent_0 l_treePath))
                (if (JR.instanceOf l_anyType 'CustomTreeNodeInterface)
                    (progn
                    (setf l_customTreeNodeInterface l_anyType)
                    (setf l_jPopupMenu (jm_getJPopupMenu_0 l_customTreeNodeInterface))
                    (jm_show_3 l_jPopupMenu (jm_getSource_0 l_evt) (jm_getX_0 l_evt) (jm_getY_0 l_evt)))))))))))

    
(unless (fboundp 'jm_actionScriptJTreeMouseClicked_1) (cl-defgeneric jm_actionScriptJTreeMouseClicked_1 (this p1)))
(cl-defmethod jm_actionScriptJTreeMouseClicked_1 ((this GenericProfileActionScriptJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "GenericProfileActionScriptJPanel" "JPanel")
(JR.inheritStatics "GenericProfileActionScriptJPanel" "JTreeInterface")


(JR.classPackage "GenericProfileActionScriptJPanel" "org.allbinary.input.automation.module.generic.configuration.profile.actions.script")

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_GenericProfileActionScriptJPanel_1 (MouseAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_mouseClicked_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_GenericProfileActionScriptJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(JR.defmethod jm_mouseReleased_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_profile_actions_script_GenericProfileActionScriptJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 1) this l_evt))

