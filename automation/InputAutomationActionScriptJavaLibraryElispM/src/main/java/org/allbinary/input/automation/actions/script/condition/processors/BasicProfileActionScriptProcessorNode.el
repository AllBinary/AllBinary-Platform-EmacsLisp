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

(defclass BasicProfileActionScriptProcessorNode (JObject)
  ())

    
(defun BasicProfileActionScriptProcessorNode.jnew_1 (l_node)
  (let ((this (make-instance 'BasicProfileActionScriptProcessorNode)))
    (BasicProfileActionScriptProcessorNode.jinit_1 this l_node)
    this))

(defun BasicProfileActionScriptProcessorNode.jinit_1 (this l_node)
  (let (l_actionNode)
    (cl-block jreturn
        (setf l_actionNode (DomSearchHelper.jm_getNode_2 (GenericProfileActionScriptProcessorData.jstatic_NAME) (jm_getChildNodes_0 l_node)))))
  this)

    
(defun BasicProfileActionScriptProcessorNode.jnew_0 ()
  (let ((this (make-instance 'BasicProfileActionScriptProcessorNode)))
    (BasicProfileActionScriptProcessorNode.jinit_0 this)
    this))

(defun BasicProfileActionScriptProcessorNode.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicProfileActionScriptProcessorNode) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GenericProfileActionScriptProcessorData.jstatic_NAME)))
        (cl-return-from jreturn l_node))))


(JR.classPackage "BasicProfileActionScriptProcessorNode" "org.allbinary.input.automation.actions.script.condition.processors")

