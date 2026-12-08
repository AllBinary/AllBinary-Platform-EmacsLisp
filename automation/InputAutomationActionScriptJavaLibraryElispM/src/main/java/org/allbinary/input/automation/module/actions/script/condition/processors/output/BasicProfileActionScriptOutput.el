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

(defclass BasicProfileActionScriptOutput (BasicProfileActionScriptProcessor)
  ())

(JR.registerInterfaces (quote BasicProfileActionScriptOutput) (quote (ProfileActionScriptOutputInterface )))

    
(defun BasicProfileActionScriptOutput.jnew_2 (l_label l_node)
  (let ((this (make-instance 'BasicProfileActionScriptOutput)))
    (BasicProfileActionScriptOutput.jinit_2 this l_label l_node)
    this))

(defun BasicProfileActionScriptOutput.jinit_2 (this l_label l_node)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptProcessor" 2 this l_label l_node) nil)))
  this)

    
(defun BasicProfileActionScriptOutput.jnew_1 (l_label)
  (let ((this (make-instance 'BasicProfileActionScriptOutput)))
    (BasicProfileActionScriptOutput.jinit_1 this l_label)
    this))

(defun BasicProfileActionScriptOutput.jinit_1 (this l_label)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicProfileActionScriptProcessor" 1 this l_label) nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicProfileActionScriptOutput) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GenericProfileActionScriptOutputData.jstatic_NAME)))
        (cl-return-from jreturn l_node)))))
(JR.inheritStatics "BasicProfileActionScriptOutput" "BasicProfileActionScriptProcessor")
(JR.inheritStatics "BasicProfileActionScriptOutput" "ProfileActionScriptOutputInterface")


(JR.classPackage "BasicProfileActionScriptOutput" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

