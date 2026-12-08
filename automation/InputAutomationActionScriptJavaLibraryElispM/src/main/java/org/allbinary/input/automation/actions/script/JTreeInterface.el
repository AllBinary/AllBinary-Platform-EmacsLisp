;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.automation.actions.script

(defclass JTreeInterface (JObject)
  ())

(defun JTreeInterface.jnew_0 ()
  (let ((this (make-instance 'JTreeInterface)))
    (JTreeInterface.jinit_0 this)
    this))

(defun JTreeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_updateJTree_0) (cl-defgeneric jm_updateJTree_0 (this)))
(cl-defmethod jm_updateJTree_0 ((this JTreeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "updateJTree")))

    
(unless (fboundp 'jm_getActionScriptJTree_0) (cl-defgeneric jm_getActionScriptJTree_0 (this)))
(cl-defmethod jm_getActionScriptJTree_0 ((this JTreeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getActionScriptJTree")))


(JR.classPackage "JTreeInterface" "org.allbinary.input.automation.actions.script")

