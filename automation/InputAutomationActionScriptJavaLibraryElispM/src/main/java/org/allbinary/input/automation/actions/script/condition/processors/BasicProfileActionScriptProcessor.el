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
;;;; package org.allbinary.input.automation.actions.script.condition.processors

(defclass BasicProfileActionScriptProcessor (ProfileActionScriptItem)
  ())

(JR.registerInterfaces (quote BasicProfileActionScriptProcessor) (quote (ProfileActionScriptProcessorInterface )))

    
(defun BasicProfileActionScriptProcessor.jnew_2 (l_label l_node)
  (let ((this (make-instance 'BasicProfileActionScriptProcessor)))
    (BasicProfileActionScriptProcessor.jinit_2 this l_label l_node)
    this))

(defun BasicProfileActionScriptProcessor.jinit_2 (this l_label l_node)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ProfileActionScriptItem" 2 this l_label l_node) nil)))
  this)

    
(defun BasicProfileActionScriptProcessor.jnew_1 (l_label)
  (let ((this (make-instance 'BasicProfileActionScriptProcessor)))
    (BasicProfileActionScriptProcessor.jinit_1 this l_label)
    this))

(defun BasicProfileActionScriptProcessor.jinit_1 (this l_label)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ProfileActionScriptItem" 1 this l_label) nil)))
  this)

    
(unless (fboundp 'jm_actionPerformed_1) (cl-defgeneric jm_actionPerformed_1 (this p1)))
(cl-defmethod jm_actionPerformed_1 ((this BasicProfileActionScriptProcessor) l_actionEvent)
  (let (l_profileActionScriptConditionInterface)
    (cl-block jreturn
        (JR.superCall (quote ProfileActionScriptItem) (function jm_actionPerformed_1) this l_actionEvent)
        (if (= (jm_compareTo_1 (jm_getActionCommand_0 l_actionEvent) (ProfileActionScriptItem.jstatic_DELETE)) 0)
            (progn
            (if (JR.instanceOf (jm_getParent_0 this) 'ProfileActionScriptConditionInterface)
                (progn
                (setf l_profileActionScriptConditionInterface (jm_getParent_0 this))
                (jm_removeProcessor_1 l_profileActionScriptConditionInterface this)
                (jm_updateJTree_0 (jm_getJTreeInterface_0 (JTreeInterfaceFactory.jm_getInstance_0))))))))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicProfileActionScriptProcessor) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GenericProfileActionScriptProcessorData.jstatic_NAME)))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "BasicProfileActionScriptProcessor" "ProfileActionScriptItem")
(JR.inheritStatics "BasicProfileActionScriptProcessor" "ProfileActionScriptProcessorInterface")


(JR.classPackage "BasicProfileActionScriptProcessor" "org.allbinary.input.automation.actions.script.condition.processors")

