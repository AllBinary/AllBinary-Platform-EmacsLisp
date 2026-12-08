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

(defclass CustomTreeNodeInterface (JObject)
  ())

(JR.registerInterfaces (quote CustomTreeNodeInterface) (quote (MutableTreeNode )))

(defun CustomTreeNodeInterface.jnew_0 ()
  (let ((this (make-instance 'CustomTreeNodeInterface)))
    (CustomTreeNodeInterface.jinit_0 this)
    this))

(defun CustomTreeNodeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getJPopupMenu_0) (cl-defgeneric jm_getJPopupMenu_0 (this)))
(cl-defmethod jm_getJPopupMenu_0 ((this CustomTreeNodeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getJPopupMenu")))
(JR.inheritStatics "CustomTreeNodeInterface" "MutableTreeNode")


(JR.classPackage "CustomTreeNodeInterface" "org.allbinary.input.automation.actions.script.condition")

