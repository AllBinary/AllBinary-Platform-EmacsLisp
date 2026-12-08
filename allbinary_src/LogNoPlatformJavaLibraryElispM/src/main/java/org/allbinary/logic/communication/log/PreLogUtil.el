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
;;;; package org.allbinary.logic.communication.log

;NoPlatform
(defclass PreLogUtil (JObject)
  ())

    
(defun PreLogUtil.jnew_0 ()
  (let ((this (make-instance 'PreLogUtil)))
    (PreLogUtil.jinit_0 this)
    this))

(defun PreLogUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PreLogUtil.jm_put_3 (l_specialMessage l_anyType l_functionName)
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_putOE_4 l_specialMessage l_anyType l_functionName (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(defun PreLogUtil.jm_putOE_4 (l_specialMessage l_anyType l_functionName l_exception)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(defun PreLogUtil.jm_putSE_4 (l_specialMessage l_className l_functionName l_exception)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "PreLogUtil" "org.allbinary.logic.communication.log")

