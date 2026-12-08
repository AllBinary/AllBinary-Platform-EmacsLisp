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

(defclass ForcedLogUtil (JObject)
  ())

(defun ForcedLogUtil.jnew_0 ()
  (let ((this (make-instance 'ForcedLogUtil)))
    (ForcedLogUtil.jinit_0 this)
    this))

(defun ForcedLogUtil.jinit_0 (this)
  this)

    
(defun ForcedLogUtil.jm_log_2 (l_message l_anyType)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.throw (JR.newException "Exception" l_message))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (CommonStrings.jm_getInstance_0) 'f_EXCEPTION) l_anyType "log" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "ForcedLogUtil" "org.allbinary.logic.communication.log")

