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

(defclass ActionScriptItemJPanel (JPanel)
  ((f_childActionScriptConditionJPanel :initform nil)
   (f_newActionScriptConditionJPanel :initform nil)
   (f_newActionScriptInputJPanel :initform nil)
   (f_removeJPanel :initform nil)
   (f_scriptItemJPanel :initform nil)))

    
(defun ActionScriptItemJPanel.jnew_0 ()
  (let ((this (make-instance 'ActionScriptItemJPanel)))
    (ActionScriptItemJPanel.jinit_0 this)
    this))

(defun ActionScriptItemJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_getNewActionScriptInputJPanel_0) (cl-defgeneric jm_getNewActionScriptInputJPanel_0 (this)))
(cl-defmethod jm_getNewActionScriptInputJPanel_0 ((this ActionScriptItemJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_newActionScriptInputJPanel)))))

    
(unless (fboundp 'jm_setNewActionScriptInputJPanel_1) (cl-defgeneric jm_setNewActionScriptInputJPanel_1 (this p1)))
(cl-defmethod jm_setNewActionScriptInputJPanel_1 ((this ActionScriptItemJPanel) l_newActionScriptInputJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newActionScriptInputJPanel) l_newActionScriptInputJPanel))))

    
(unless (fboundp 'jm_getRemoveJPanel_0) (cl-defgeneric jm_getRemoveJPanel_0 (this)))
(cl-defmethod jm_getRemoveJPanel_0 ((this ActionScriptItemJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_removeJPanel)))))

    
(unless (fboundp 'jm_setRemoveJPanel_1) (cl-defgeneric jm_setRemoveJPanel_1 (this p1)))
(cl-defmethod jm_setRemoveJPanel_1 ((this ActionScriptItemJPanel) l_removeJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_removeJPanel) l_removeJPanel))))

    
(unless (fboundp 'jm_getScriptItemJPanel_0) (cl-defgeneric jm_getScriptItemJPanel_0 (this)))
(cl-defmethod jm_getScriptItemJPanel_0 ((this ActionScriptItemJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scriptItemJPanel)))))

    
(unless (fboundp 'jm_setScriptItemJPanel_1) (cl-defgeneric jm_setScriptItemJPanel_1 (this p1)))
(cl-defmethod jm_setScriptItemJPanel_1 ((this ActionScriptItemJPanel) l_scriptItemJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scriptItemJPanel) l_scriptItemJPanel))))

    
(unless (fboundp 'jm_getNewActionScriptConditionJPanel_0) (cl-defgeneric jm_getNewActionScriptConditionJPanel_0 (this)))
(cl-defmethod jm_getNewActionScriptConditionJPanel_0 ((this ActionScriptItemJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_newActionScriptConditionJPanel)))))

    
(unless (fboundp 'jm_setNewActionScriptConditionJPanel_1) (cl-defgeneric jm_setNewActionScriptConditionJPanel_1 (this p1)))
(cl-defmethod jm_setNewActionScriptConditionJPanel_1 ((this ActionScriptItemJPanel) l_newActionScriptConditionJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newActionScriptConditionJPanel) l_newActionScriptConditionJPanel))))

    
(unless (fboundp 'jm_getChildActionScriptConditionJPanel_0) (cl-defgeneric jm_getChildActionScriptConditionJPanel_0 (this)))
(cl-defmethod jm_getChildActionScriptConditionJPanel_0 ((this ActionScriptItemJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_childActionScriptConditionJPanel)))))

    
(unless (fboundp 'jm_setChildActionScriptConditionJPanel_1) (cl-defgeneric jm_setChildActionScriptConditionJPanel_1 (this p1)))
(cl-defmethod jm_setChildActionScriptConditionJPanel_1 ((this ActionScriptItemJPanel) l_childActionScriptConditionJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_childActionScriptConditionJPanel) l_childActionScriptConditionJPanel))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this ActionScriptItemJPanel))
  (let (l_childActionScriptConditionJPanelLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newActionScriptInputJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_childActionScriptConditionJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_newActionScriptConditionJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_scriptItemJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_removeJPanel) (JPanel.jnew_0))
        (jm_setLayout_1 (JR.lexicalField this 'f_newActionScriptInputJPanel) (GridLayout.jnew_2 1 0))
        (setf l_childActionScriptConditionJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_childActionScriptConditionJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_childActionScriptConditionJPanel) l_childActionScriptConditionJPanelLayout)
        (jm_setHorizontalGroup_1 l_childActionScriptConditionJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_childActionScriptConditionJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 229 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_childActionScriptConditionJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_childActionScriptConditionJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 8 (Short.jstatic_MAX_VALUE)))
        (jm_setLayout_1 (JR.lexicalField this 'f_newActionScriptConditionJPanel) (GridLayout.jnew_2 1 0))
        (jm_setLayout_1 (JR.lexicalField this 'f_scriptItemJPanel) (GridLayout.jnew_2 1 1))
        (jm_setLayout_1 (JR.lexicalField this 'f_removeJPanel) (GridLayout.jnew_2 1 1))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_removeJPanel) (Dimension.jnew_2 30 20))
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_4 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_scriptItemJPanel) (GroupLayout.jstatic_PREFERRED_SIZE) 167 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_removeJPanel) (GroupLayout.jstatic_DEFAULT_SIZE) 56 (Short.jstatic_MAX_VALUE))) (JR.lexicalField this 'f_newActionScriptInputJPanel) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_newActionScriptConditionJPanel) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_childActionScriptConditionJPanel) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addComponent_5 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_scriptItemJPanel) (GroupLayout.jstatic_DEFAULT_SIZE) 31 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_removeJPanel) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 31 (Short.jstatic_MAX_VALUE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_childActionScriptConditionJPanel) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_newActionScriptConditionJPanel) (GroupLayout.jstatic_PREFERRED_SIZE) 28 (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_newActionScriptInputJPanel) (GroupLayout.jstatic_PREFERRED_SIZE) 30 (GroupLayout.jstatic_PREFERRED_SIZE)))))))
(JR.inheritStatics "ActionScriptItemJPanel" "JPanel")


(JR.classPackage "ActionScriptItemJPanel" "org.allbinary.input.automation.module.generic.configuration.profile.actions.script")

